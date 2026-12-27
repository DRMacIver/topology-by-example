---
name: 'Separation by the first differing coordinate'
kind: general
status: lean
lean: TopologyByExample.UrysohnSeparators.strong_of_code
---
## Statement

If $X$ has a continuous injection into $A^{\mathbb N}$ for a
discrete space $A$, then $X$ is
[continuously Urysohn](continuously-urysohn-weakly.md).

## Proof

Let $k$ be the injection. It separates distinct points by inverse
images of disjoint open sets, so $X$ is Hausdorff.
Given $x\ne y$, find the first $m$ with $k(x)_m\ne k(y)_m$.
The set of $z$ with $k(z)_m=k(x)_m$ is clopen. Fixing the first
$m+1$ entries of both images leaves this choice unchanged, so the
[clopen choice criterion](clopen-choices-continuously-urysohn.md)
applies. $\blacksquare$
