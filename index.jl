### A Pluto.jl notebook ###
# v0.20.28

#> [frontmatter]
#> title = "Welcome"

using Markdown
using InteractiveUtils

# ╔═╡ aa000001-0000-4000-8000-000000000001
md"""
# Snapshot Demos

A handful of Pluto notebooks compiled to **WebAssembly** and running **live in your
browser** with no server and no kernel. Pick one from the sidebar:

- **Interactive Slider**: a working `@bind` slider that recomputes instantly as you drag.
- **Comparing Two Groups**: multiple interactive controls updating together.
- **Combined Widgets & Fallback**: live sliders and a `combine()`-shaped widget alongside an intentional host-filesystem cell (`readdir`) that degrades cleanly to a **static snapshot** and labels the notebook `limited`.
- **A static report**: a plain, read-only notebook. Not everything needs to be interactive.

Everything here is one GitHub repo of `.jl` files, published automatically by
[Snapshot.show](https://snapshot.show).

> This landing page is itself just a notebook named `index.jl`. Naming a notebook
> `index.jl` or `home.jl` (or setting `home = "..."` in `snapshot.toml`) makes it the
> collection homepage with no custom app required.
"""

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
# ╟─aa000001-0000-4000-8000-000000000001
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
