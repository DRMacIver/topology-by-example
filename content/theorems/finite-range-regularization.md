---
name: Making a map continuous in norm off the principal evaluations
kind: general
concerns:
  properties: [metrizable, collectionwise-normal]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.regularize
---
## Statement

Every continuous $f:X_A\to X_B$ between
[finite-range function spaces](../spaces/finite-range-evaluations/index.md)
is homotopic to a map $g$ agreeing with $f$ on $D_A$ and
continuous into the uniform metric at each point outside $D_A$
and each point where $f$ was already continuous into that metric.

## Proof

*Round the inputs.* Let $r$ apply $t\mapsto\max(0,\min(1,2t-1/2))$
to each coordinate. This Lipschitz formula fixes all binary points.
Straight interpolation from the identity to $r$ is continuous
in norm off $D_A$ and coordinatewise at $D_A$, where it fixes the
value throughout. Thus $f$ is homotopic to $fr$.

*Work in the uniform metric on the source.* The map $fr$ is still
continuous with this finer source topology. The closed fibres
$F_b$ over $e_b$ form a discrete family. Take
[discrete open expansions](collectionwise-normal-discrete-open-expansions.md)
within uniform distance $1/8$ of the respective fibres, using
collectionwise normality of metric spaces. As in the
[contraction argument](finite-range-collectionwise.md), use a cutoff
to move $fr$ within each open set toward $e_b$. The deformation
is continuous for the uniform source topology and its last map
is continuous into the uniform metric. Each value at $x$ throughout
is on a segment from $f(r(x))$ to some $f(r(y))$ with
$\|y-x\|_\infty<1/8$, allowing $y=x$.

*Return to the actual topology.* When $x$ tends to $e_a$, on any
fixed finite set of coordinates all such $y$ eventually agree
with $e_a$ after rounding. Indeed, require $x$ to be within $1/8$
of $e_a$ on these coordinates. At $x=e_a$ the agreement holds
on every coordinate at once, so the deformation fixes $f(e_a)$.
By continuity of $f$, both ends of the segments approach $f(e_a)$
in every coordinate, uniformly over the available $y$. When
$f(e_a)$ is nonprincipal, or $f$ is continuous into the uniform
metric there, the same holds in norm. The entire segments satisfy
the corresponding bounds. This gives continuity of the deformation
and the asserted properties of its final map. $\blacksquare$
