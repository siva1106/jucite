using Pkg

println("🧹 Building clean, relocatable Project.toml & Manifest.toml...")
rm("Manifest.toml"; force=true)

write("Project.toml", """
name = "Jucite"
uuid = "d4e8a1b2-9c3f-4a5e-8b7d-2f1e3c4b5a6d"
authors = ["RectoPress"]
version = "1.0.15"
""")

pkgs = [
    "SQLite", "DataFrames", "HTTP", "JSON3", "Oxygen", "DBInterface",
    "Logging", "Dates", "Random", "Sockets", "UUIDs", "Base64", "SHA", "Printf",
    "Downloads", "TOML", "Serialization", "InteractiveUtils"
]

Pkg.activate(".")
Pkg.add(pkgs)
Pkg.resolve()
Pkg.instantiate()
Pkg.precompile()

Pkg.activate()
Pkg.add("PackageCompiler")
using PackageCompiler

if Sys.isapple()
    println("🍎 Fast-Compiling juCite for macOS (.dmg)...")
    create_app(".", "JuciteApp";
        executables = ["Jucite" => "julia_main"],
        force = true,
        incremental = true,
        include_transitive_dependencies = false,
        cpu_target = "generic",
        sysimage_build_args = `-O0 --threads=1`,
        include_lazy_artifacts = true
    )
else
    println("🚀 Fast-Compiling juCite Engine...")
    create_app(".", "JuciteApp";
        executables = ["Jucite" => "julia_main"],
        force = true,
        incremental = true,
        cpu_target = "generic",
        sysimage_build_args = `-O1 --threads=1`,
        include_lazy_artifacts = true
    )
end

println("📁 Bundling HTML UI and Official Logos into Executable...")
cp("src", joinpath("JuciteApp", "bin", "src"); force=true)

println("✅ Standalone Bundle Ready!")
