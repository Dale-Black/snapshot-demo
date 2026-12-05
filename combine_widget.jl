### A Pluto.jl notebook ###
# v0.20.28

#> [frontmatter]
#> title = "Combined Widgets & Fallback"

using Markdown
using InteractiveUtils

# This Pluto notebook uses @bind for interactivity. When running this notebook outside of Pluto, the following 'mock version' of @bind gives bound variables a default value (instead of an error).
macro bind(def, element)
    #! format: off
    return quote
        local iv = try Base.loaded_modules[Base.PkgId(Base.UUID("6e696c72-6542-2067-7265-42206c756150"), "AbstractPlutoDingetjes")].Bonds.initial_value catch; b -> missing; end
        local el = $(esc(element))
        global $(esc(def)) = Core.applicable(Base.get, el) ? Base.get(el) : iv(el)
        el
    end
    #! format: on
end

# ╔═╡ bb000000-0000-4000-8000-000000000000
md"""
> ⚠️ **Live cells + an intentional fallback, side by side.**
>
> This notebook has **three** `@bind` widgets:
> 1. a plain **slider** that compiles to WebAssembly and recomputes live;
> 2. a `combine()`-shaped **multi-input widget** (color dropdown + slider → NamedTuple) that also compiles live to WebAssembly;
> 3. a **host-filesystem cell** (`readdir`) that cannot run in standalone browser WebAssembly, so it degrades cleanly to a static snapshot with a clear "Not interactive in this export" note.
>
> Interactivity is judged **per cell**, so one unsupported cell never sinks the rest. Because one cell fell back, the sidebar labels this notebook `limited`.
"""

# ╔═╡ bb000008-0000-4000-8000-000000000008
md"### ✅ A working slider (compiles to WebAssembly)"

# ╔═╡ bb000005-0000-4000-8000-000000000005
begin
	struct TinySlider
		max
	end
	Base.show(io::IO, ::MIME"text/html", s::TinySlider) = write(io, "<input type=range value=1 min=1 max=$(s.max)>")
	Bonds.initial_value(::TinySlider) = 1
	Bonds.possible_values(s::TinySlider) = 1:s.max
end

# ╔═╡ bb000006-0000-4000-8000-000000000006
@bind k TinySlider(12)

# ╔═╡ bb000007-0000-4000-8000-000000000007
md"`k` = **$(k)**, and `k²` = **$(k^2)** (updates live as you drag)."

# ╔═╡ bb000009-0000-4000-8000-000000000009
md"### ✅ A `combine()`-shaped widget (compiles to WebAssembly too)"

# ╔═╡ bb000001-0000-4000-8000-000000000001
import AbstractPlutoDingetjes.Bonds

# ╔═╡ bb000002-0000-4000-8000-000000000002
begin
	struct DuoWidget end
	function Base.show(io::IO, ::MIME"text/html", ::DuoWidget)
		write(io, "<span style=\"display:inline-flex;align-items:center;gap:0.75rem\"><select style=\"padding:0.3rem 0.6rem;border-radius:0.5rem;border:1px solid var(--color-base-300);background:var(--color-base-100);color:var(--color-base-content);font:inherit\"><option selected value=\"#6064eb\">Periwinkle (#6064eb)</option><option value=\"#e2648b\">Rose (#e2648b)</option><option value=\"#3aa374\">Emerald (#3aa374)</option><option value=\"#e09624\">Amber (#e09624)</option><option value=\"#1a2230\">Ink (#1a2230)</option></select><input type=range min=1 max=5 value=2></span>")
	end
	Bonds.initial_value(::DuoWidget) = missing
	Bonds.transform_value(::DuoWidget, raw) = raw === missing ? missing : (color=string(raw[1]), n=Int(raw[2]))
end

# ╔═╡ bb000003-0000-4000-8000-000000000003
@bind duo DuoWidget()

# ╔═╡ bb000004-0000-4000-8000-000000000004
duo === missing ? "color #6064eb n 2" : "color $(duo.color) n $(duo.n)"

# ╔═╡ bb000010-0000-4000-8000-000000000010
md"### ⚠️ Host filesystem I/O (intentional static fallback)"

# ╔═╡ bb000011-0000-4000-8000-000000000011
@bind n_files TinySlider(5)

# ╔═╡ bb000012-0000-4000-8000-000000000012
let
	entries = sort(filter(f -> !startswith(f, "."), readdir(pwd())))
	shown = entries[1:min(n_files, length(entries))]
	"Host repo files (first $(n_files)): " * join(shown, ", ")
end

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
AbstractPlutoDingetjes = "6e696c72-6542-2067-7265-42206c756150"

[compat]
AbstractPlutoDingetjes = "~1.4.0"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.12.6"
manifest_format = "2.0"
project_hash = "226dbf2d0529309bb65a3f38c0a4880a96939bce"

[[deps.AbstractPlutoDingetjes]]
git-tree-sha1 = "6c3913f4e9bdf6ba3c08041a446fb1332716cbc2"
uuid = "6e696c72-6542-2067-7265-42206c756150"
version = "1.4.0"
"""

# ╔═╡ Cell order:
# ╟─bb000000-0000-4000-8000-000000000000
# ╟─bb000008-0000-4000-8000-000000000008
# ╟─bb000005-0000-4000-8000-000000000005
# ╠═bb000006-0000-4000-8000-000000000006
# ╠═bb000007-0000-4000-8000-000000000007
# ╟─bb000009-0000-4000-8000-000000000009
# ╟─bb000001-0000-4000-8000-000000000001
# ╠═bb000002-0000-4000-8000-000000000002
# ╠═bb000003-0000-4000-8000-000000000003
# ╠═bb000004-0000-4000-8000-000000000004
# ╟─bb000010-0000-4000-8000-000000000010
# ╠═bb000011-0000-4000-8000-000000000011
# ╠═bb000012-0000-4000-8000-000000000012
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
