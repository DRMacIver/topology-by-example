# Products and injective paths

Work in `Wip/LocalHomotopyProduct.lean` (split by imports if useful)
and `staging/theory/local-homotopy-product/theorems/`. Give transfer
records and check the original claims. The coordinator handles promotion.

Expected mathematics. If both factors have bases of contractible open
sets, so does their product. Likewise for simply connected open sets.
Use a rectangle inside the requested neighbourhood and the canonical
homeomorphism with the product of the two subspaces. For $LC$, choose
a smaller neighbourhood in each factor whose inclusion in the corresponding
side is nullhomotopic. Take the product of these homotopies, followed
by inclusion in the requested neighbourhood.

A stronger criterion for local injective path connectedness is also
needed. Assume $X$ is locally path connected and $Y$ locally injectively
path connected without isolated points. Shrink the sides of each basic
rectangle to open path connected and injectively path connected sets,
respectively. The second side contains two distinct points, hence
admits a nonconstant path. Apply the product theorem on injective
paths to the two subspaces. Record the two orders of the factors.

This brief was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
