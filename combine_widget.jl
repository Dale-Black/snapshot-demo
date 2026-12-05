### A Pluto.jl notebook ###
# v0.20.28

#> [frontmatter]
#> title = "Combined Controls & Fallback"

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
# Combined Controls & Graceful Fallback

Snapshot judges interactivity **per cell**, so one unsupported operation never breaks the rest of a notebook.

1. A single `@bind` slider compiles to WebAssembly and recomputes live.
2. A multi-input `combine()`-style control (two sliders bound to one `NamedTuple`) also compiles live to WebAssembly.
3. A host-filesystem cell (`readdir`) cannot run in standalone browser WebAssembly, so it degrades cleanly to a static snapshot and marks the notebook `limited` in the sidebar.
"""

# ╔═╡ bb000008-0000-4000-8000-000000000008
md"## Single slider"

# ╔═╡ bb000005-0000-4000-8000-000000000005
begin
	struct TinySlider
		max
	end
	Base.show(io::IO, ::MIME"text/html", s::TinySlider) = write(io, "<input type=range value=4 min=1 max=$(s.max)>")
	Bonds.initial_value(::TinySlider) = 4
	Bonds.possible_values(s::TinySlider) = 1:s.max
end

# ╔═╡ bb000006-0000-4000-8000-000000000006
@bind k TinySlider(12)

# ╔═╡ bb000007-0000-4000-8000-000000000007
md"`k` = **$(k)**, `k²` = **$(k^2)**, `k³` = **$(k^3)**"

# ╔═╡ bb000009-0000-4000-8000-000000000009
md"## Combined multi-input control"

# ╔═╡ bb000001-0000-4000-8000-000000000001
import AbstractPlutoDingetjes.Bonds

# ╔═╡ bb000002-0000-4000-8000-000000000002
begin
	struct PairSliders end
	function Base.show(io::IO, ::MIME"text/html", ::PairSliders)
		write(io, "<span style=\"display:inline-flex;flex-wrap:wrap;align-items:center;gap:1.25rem;font-size:.92rem\"><label style=\"display:inline-flex;align-items:center;gap:.5rem\"><strong>a</strong><input type=range min=1 max=12 value=3 style=\"width:9rem\"></label><label style=\"display:inline-flex;align-items:center;gap:.5rem\"><strong>b</strong><input type=range min=1 max=12 value=4 style=\"width:9rem\"></label></span>")
	end
	Bonds.initial_value(::PairSliders) = missing
	Bonds.transform_value(::PairSliders, raw) = raw === missing ? missing : (a=Int(raw[1]), b=Int(raw[2]))
end

# ╔═╡ bb000003-0000-4000-8000-000000000003
@bind pair PairSliders()

# ╔═╡ bb000004-0000-4000-8000-000000000004
let
	a, b = pair === missing ? (3, 4) : (pair.a, pair.b)
	h = floor(sqrt(Float64(a^2 + b^2)) * 100.0 + 0.5) / 100.0
	md"Legs **a = $(a)** and **b = $(b)**: `a² + b²` = **$(a^2 + b^2)**, hypotenuse **c = $(h)**."
end

# ╔═╡ bb000010-0000-4000-8000-000000000010
md"## Host filesystem I/O (intentional static fallback)"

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
# ╟─bb000002-0000-4000-8000-000000000002
# ╠═bb000003-0000-4000-8000-000000000003
# ╠═bb000004-0000-4000-8000-000000000004
# ╟─bb000010-0000-4000-8000-000000000010
# ╠═bb000011-0000-4000-8000-000000000011
# ╠═bb000012-0000-4000-8000-000000000012
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
