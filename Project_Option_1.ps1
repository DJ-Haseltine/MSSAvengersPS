# Script made by Austin Hawkins

# Part A: System inventory
# Need to get the correct CIM objects for the report below:
$os = Get-CimInstance -ClassName CIM_OperatingSystem
$cs = Get-CimInstance -ClassName CIM_ComputerSystem
$proc = Get-CimInstance -ClassName CIM_Processor

# In the report, use what is above to write out what is needed.
$ComputerReport = [PSCustomObject]@{
    ComputerName = $os.CSName
    OSName = $os.Caption
    TotalMem = "$($cs.TotalPhysicalMemory / 1GB) GB"
    AvailMem = "$($os.FreePhysicalMemory / 1MB) GB"
    Uptime = "$(((Get-Date) - $os.LastBootUpTime).Days) Day(s)"
    ProcName = $proc.Name
    ProcCoreCount = "$($proc.NumberOfCores) Core(s)"
}
$ComputerReport

