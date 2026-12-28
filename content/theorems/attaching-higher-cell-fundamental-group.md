---
name: Attaching a cell of dimension at least three preserves the fundamental group
kind: general
concerns: {properties: [cw-complex, t2, path-connected, simply-connected]}
status: lean
lean: TopologyByExample.CWComplexes.CellAttach.fundamentalGroup_inclusion
---
## Statement

Let $A$ be a nonempty path connected closed subspace of a
[Hausdorff space](../properties/t2.md) $X$. Suppose there is a
continuous map $\varphi:D^n\to X$ taking the boundary into $A$
and the open disk homeomorphically onto $X\setminus A$, where
$n\ge3$. For every $a\in A$ the inclusion induces an isomorphism
$$
\pi_1(A,a)\longrightarrow\pi_1(X,a).
$$

## Proof

Put $c=\varphi(0)$ and $U=X\setminus\{c\}$. The punctured
disk retracts by radial deformation onto its boundary, keeping
that boundary fixed. This gives a deformation retraction of $U$
onto $A$. Indeed, $A\sqcup D^n\to X$ is a closed surjection,
since $A$ is closed and $D^n$ compact. The same holds after
taking the product with $[0,1]$ and restricting over $U\times[0,1]$.
The radial homotopy and the identity on $A$ agree after applying
$\varphi$ to boundary points, so they descend continuously.

Thus $U$ is path connected and the inclusion of $A$ into $U$
induces an isomorphism. The other open set $X\setminus A$ is
contractible. Its intersection with $U$ is a punctured open
$n$-disk, homotopy equivalent to the simply connected sphere
$S^{n-1}$. Apply the [open attachment theorem](van-kampen-open-attachment.md)
to the inclusion of $U$ into $X$ and compose. $\blacksquare$
