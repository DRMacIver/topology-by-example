---
name: A continuous image of the unit interval
status: lean
lean: TopologyByExample.ConnectedBabelCube.exists_surjective_path
order: 3
---
## Statement

There is a continuous surjection $[0, 1] \to \mathcal{C}$.

## Proof

*Each factor is a continuous image of $[0,1]$.* Let $X$ be a nonempty connected finite space. It is
path connected, since [finite spaces are Alexandrov](../../../theorems/finite-implies-alexandrov.md),
[Alexandrov spaces are locally path connected](../../../theorems/alexandrov-implies-locally-path-connected.md)
and [connected locally path connected spaces are path connected](../../../theorems/connected-locally-path-connected-implies-path-connected.md); so we may list its points $x_0, \dots, x_m$ and join $x_{j-1}$ to $x_j$ by a path
for each $j$. Running these paths in turn, each on an interval of length $1/m$ (or the constant
path if $m = 0$), gives a continuous surjection $f_X : [0,1] \to X$.

*The Hilbert cube.* The product $Q = [0,1]^{\mathcal{K}}$ of countably many unit intervals is a
nonempty, compact, connected, locally connected metrizable space, so by
[the Hahn–Mazurkiewicz theorem](../../../theorems/hahn-mazurkiewicz.md) there
is a continuous surjection $g : [0, 1] \to Q$. The product map
$\prod_X f_X : Q \to \mathcal{C}$ is continuous and surjective, and composing it with $g$ gives
the required map. $\blacksquare$

