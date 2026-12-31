---
name: 'Compact neighbourhoods isolate filter limits in locally compact finite-dimensional $R_0$ spaces'
kind: general
concerns:
  properties: [r0, finite-dimensional, locally-compact]
status: lean
lean: TopologyByExample.Alpha.CapturesLimits.isolate
---
## Statement

Let $X$ be a [locally compact](../properties/locally-compact.md)
[finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space.
For every [proper filter](../glossary/filter-and-ultrafilter.md) $p$ on $X$
and every $x\in X$ there is a compact neighbourhood of $x$ in which
every limit of $p$ is topologically indistinguishable from $x$.

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
$q:X\to Y$ is [$T_1$](kolmogorov-quotient-r0.md) and
[finite-dimensional](kolmogorov-quotient-finite-dimensional.md).
Let $d$ bound its covering dimension.

The image filter of $p$ has at most $d+1$ distinct limits. Otherwise
choose $d+2$ of them. For each chosen point delete all the other
chosen points from $Y$. The resulting finite open cover has an open
shrinking of multiplicity at most $d+1$. Each chosen point must remain
in its corresponding member. The image filter contains every member
of the shrinking, yet their intersection is empty.

Delete the finitely many limits other than $q(x)$ from $Y$. The
preimage of what remains is an open neighbourhood of $x$. Take a
compact neighbourhood inside it. The image of each limit of $p$
in that neighbourhood is $q(x)$, as required. $\blacksquare$
