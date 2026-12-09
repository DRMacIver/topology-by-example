---
name: Contractible compact connected one-dimensional CW-complexes have the fixed-point property
kind: implication
hypotheses:
- cw-complex
- connected
- compact
- dim-at-most-one
- contractible
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_contractible_fixedPointProperty
---
## Statement

Every [contractible](../properties/contractible.md) [compact](../properties/compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

A contractible finite connected multigraph has no cycles, so it is a finite tree. Proceeding by induction on the number of edges, a tree with zero edges is a singleton (which has the fixed-point property trivially), and a tree $T$ with at least one edge has a leaf edge $e \cong [0, 1]$ joining a degree-$1$ vertex $u$ to an internal vertex $v$. Letting $T'$ be the smaller tree obtained by deleting $e \setminus \{v\}$ and $\rho : T \to T'$ the retraction collapsing $e$ to $v$, any continuous $f : T \to T$ gives a continuous self-map $\rho \circ f|_{T'}$ of $T'$, which has a fixed point $x \in T'$ by the inductive hypothesis. If $f(x) \in T'$ then $f(x) = x$; otherwise $f(x) \in e \setminus \{v\}$ forces $x = v$, so projecting $f|_e$ back onto $e \cong [0, 1]$ (collapsing $T'$ to $0$) maps $0$ into $(0, 1]$ and $1$ into $[0, 1]$, whence the intermediate value theorem yields a fixed point of $f$ in $e \setminus \{v\}$. $\blacksquare$
