---
value: true
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.separable
lean_proof: TopologyByExample.Alpha.CompactRamsey.System.separable (TopologyByExample.Alpha.CompactRamsey.system required_pos_ch)
---
Take the [unchanged graph](index.md) on all finitely supported
vectors of $K$. These vectors form a countable set since each is
determined by a finite subset of $D$.

We can prescribe the values of a graph point on any finite
$S\subseteq D$ and finite $T\subseteq\omega_1$. First set the
coordinates in $S$ as required, using zero elsewhere. Treat $T$ in
increasing order. At each $\alpha\in T$, if the current vector has
the wrong value under $\chi_\alpha$, use requirement 4 of the
[construction](results/construction.md). It supplies a unit vector
outside $S$ on which $\chi_\alpha$ is one and all previously treated
characters vanish. Add that vector. This corrects the current value,
leaves the earlier prescriptions unchanged and preserves finite
support. Hence the countable set meets every nonempty basic open
set. $\blacksquare$
