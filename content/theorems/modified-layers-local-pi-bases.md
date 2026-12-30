---
name: Countable local π-bases stay local π-bases after layering and countable modification
kind: general
concerns: {properties: [countable-pi-character, countable-tightness]}
status: lean
lean: TopologyByExample.SpreadClosure.slice_local
---
## Statement

Let $X$ be regular Hausdorff without isolated points, with a
labelling $\ell:X\to P$ by a preordered set such that each infinite
subset accumulates in every layer $\ell^{-1}(p)$. Give $X$ the
[layered topology](../glossary/layered-topology.md), then take the
[countable modification](countable-modification-local-pi-bases.md).
For any countable
[local $\pi$-base](../properties/countable-pi-character.md) $\mathcal B$ at $x$ in the original
space, the sets
$$B_{\ge\ell(x)}=\{y\in B:\ell(x)\le\ell(y)\},\qquad B\in\mathcal B,$$
form a local $\pi$-base at $x$ in the resulting space.

## Proof

Each nonempty open set of $X$ contains a closed neighbourhood of
one of its points. This neighbourhood is infinite, so its accumulation
points realise all labels within the open set. Hence each displayed
set is nonempty. These sets are open in the layered topology, where
each neighbourhood of $x$ contains $V_{\ge\ell(x)}$ for some old open
neighbourhood $V$ of $x$. Choose $B\subseteq V$ in $\mathcal B$.
This gives the required local $\pi$-base before the countable
modification, which preserves it. $\blacksquare$
