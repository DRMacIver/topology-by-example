---
name: The inclusion of an ultrafilter fibre preserves higher homotopy and the fundamental group
kind: general
concerns:
  properties: [aspherical, simply-connected, finite-fundamental-group]
status: lean
lean: TopologyByExample.UltrafilterFibre.homotopyMulEquiv_apply
---
## Statement

For a free ultrafilter $p$ on $\mathbb N$, any space $X$,
$x\in X$ and $n\ge1$, the inclusion of the fibre in the
[ultrafilter extension](ultrafilter-fibre.md) induces an isomorphism
$$\pi_n(X,x)\longrightarrow\pi_n(E_p(X),x).$$

## Proof

Factor the inclusion through the topological sum $X\sqcup\mathbb N$.
All based cubes of positive dimension and their based homotopies
in the sum stay in $X$ by connectedness. Thus the first inclusion
induces an isomorphism. The second map preserves
[convergent sequences and their limits](ultrafilter-fibre-sequences.md)
in both directions, hence also induces an
[isomorphism on homotopy groups](sequential-equivalence-homotopy-groups.md).
$\blacksquare$
