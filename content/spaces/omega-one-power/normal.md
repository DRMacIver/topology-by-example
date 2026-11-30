---
value: true
status: lean
lean: TopologyByExample.OmegaOnePower.instNormalSpace
---
Let $K = \omega_1 \cup \{\omega_1\}$, ordered so that $\omega_1$ is its greatest
element, with its order topology. Every subset of $K$ has a least upper bound,
the least element of its set of upper bounds, which contains $\omega_1$; and
likewise a greatest lower bound. So $K$ is the order topology of a complete linear
order, and it is compact, since
[completely linearly orderable spaces are compact](../../theorems/complete-linearly-orderable-implies-compact.md),
and Hausdorff, since
[linearly orderable spaces are Hausdorff](../../theorems/linearly-orderable-implies-t2.md).
The product $K^{\mathbb{N}}$ is compact by
[Tychonoff's theorem](../../theorems/tychonoff.md) and Hausdorff, since
[a countable power of a Hausdorff space is Hausdorff](../../theorems/countable-power-t2.md),
so it is normal, since
[compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md).

The inclusion $\omega_1 \to K$ is continuous: the trace on $\omega_1$ of a ray
$\{s : s < \beta\}$ or $\{s : s > \alpha\}$ of $K$ is a ray of $\omega_1$, all of
$\omega_1$ or empty. So the inclusion $\iota : \omega_1^{\mathbb{N}} \to K^{\mathbb{N}}$,
applied coordinatewise, is continuous. If $A$ and $B$ are disjoint closed subsets
of $\omega_1^{\mathbb{N}}$, the closures of $\iota(A)$ and $\iota(B)$ in
$K^{\mathbb{N}}$ are disjoint, since
[disjoint closed sets have disjoint closures in $K^{\mathbb{N}}$](results/closures-in-compactification-meet.md).
So $\omega_1^{\mathbb{N}}$ is normal, by the theorem that
[a space mapping continuously into a normal space so that disjoint closed sets have images with disjoint closures is normal](../../theorems/continuous-map-normal-criterion.md).
$\blacksquare$
