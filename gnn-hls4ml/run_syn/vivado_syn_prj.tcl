set project_name "myproject"
set device "xcvu13p-flga2577-2-e"
set source_type "verilog"

set top_module "${project_name}"
set output_dir "./output_${project_name}"

create_project $project_name "${output_dir}/$project_name" -force -part $device

set_property DEFAULT_LIB work [current_project]

if { $source_type != "vhdl" && $source_type != "verilog" } {
    puts "Error: SOURCE_TYPE must be either 'vhdl' or 'verilog'."
    exit 1
}

if { $source_type == "vhdl" } {
    set_property TARGET_LANGUAGE VHDL [current_project]
    add_files ${project_name}_prj/solution1/syn/vhdl

} else {
    set_property TARGET_LANGUAGE Verilog [current_project]
    add_files ${project_name}_prj/solution1/syn/verilog
}

read_xdc "${project_name}.xdc" -mode out_of_context

set_property top $top_module [current_fileset]

file mkdir $output_dir
file mkdir "${output_dir}/reports"

# synth
synth_design -top $top_module -mode out_of_context -retiming \
    -flatten_hierarchy full -resource_sharing auto

write_checkpoint -force "${output_dir}/${project_name}_post_synth.dcp"

report_timing_summary -file "${output_dir}/reports/${project_name}_post_synth_timing.rpt"
report_power -file "${output_dir}/reports/${project_name}_post_synth_power.rpt"
report_utilization -file "${output_dir}/reports/${project_name}_post_synth_util.rpt"

