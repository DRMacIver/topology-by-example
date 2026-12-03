---
name: Normality of Novak's space in ZFC
origin: here
literature_search: "A search on 1 December 2026 for Novak normality in ZFC, the argument under the continuum hypothesis, and dense-subspace extension results located the nonnormality proof under the continuum hypothesis but no unconditional answer for the involution construction; this does not rule out an earlier answer."
status: solved-here
settled_by: Novak's space is not normal in ZFC, since two disjoint closed sets, the traces of the closure of a countable set of its points and of a closed set of ultrafilters, cannot be separated by a continuous function.
properties: [normal]
cells:
  - {space: novak-space, property: normal}
lean:
  - declaration: TopologyByExample.NovakSpace.not_normalSpace
    statement: Novak's space is not normal.
references:
  - {source: van-douwen-1993-normal-products, locator: 'Section 3, p. 512', note: 'A nonnormality argument under the continuum hypothesis.'}
---
## Statement

Is [Novak's space](../spaces/novak-space/index.md) provably not
[normal](../properties/normal.md) in ZFC?

## What is known

It is [not normal](../spaces/novak-space/normal.md), with no hypothesis beyond
ZFC. The proof uses only three properties of the points $p_\alpha$ chosen in the
construction: every countably infinite subset of $\beta\mathbb{N}$ has one of them
in its closure but not in the subset, none of them is principal, and the
involution maps none of them to another. From these one finds a countable set $C$
of chosen points and a closed set $F \subseteq \beta\mathbb{N}$ such that
$\overline{C} \cap F$ is a single point $q$ outside the space, with $q$ in the
closure of the chosen points belonging to $F$. The traces of $\overline{C}$ and $F$
on the space are disjoint closed sets, and a continuous function separating them
would extend over $\beta\mathbb{N}$ and take both values $0$ and $1$ at $q$.
