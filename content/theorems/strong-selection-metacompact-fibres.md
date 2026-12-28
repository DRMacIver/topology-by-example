---
name: 'Strong Fréchet selection using a metacompact range'
kind: general
concerns: {properties: [strongly-frechet-urysohn, first-countable, locally-compact, t2, metacompact, compact]}
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.onePoint_of_metacompact_fibres
---
## Statement

Let $X$ be [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md),
[locally compact](../properties/locally-compact.md) and
[Hausdorff](../properties/t2.md). Suppose there is a continuous map
$f:X\to Y$ with [compact](../properties/compact.md) fibres into a
nonempty [first-countable](../properties/first-countable.md)
[metacompact](../properties/metacompact.md) Hausdorff space. Then the
[one-point compactification](../operators/one-point-compactification.md)
$X^*$ is strongly Fréchet–Urysohn.

## Proof

Only the point at infinity needs attention, since $X$ is open in $X^*$.
Take decreasing sets $A_n$ with $\infty\in\overline{A_n}$ for each $n$.
They and the neighbourhoods of $\infty$ generate a proper filter
$\mathcal F$. Extend $f$ arbitrarily to $\infty$.

If the image filter has a cluster point, the
[compact fibre argument](one-point-compactification-strongly-frechet-compact-fibres.md)
applies. Compactness of the range was used there only to obtain such
a point.

Otherwise each point of $Y$ has an open neighbourhood whose inverse
image has complement in $\mathcal F$. Take a point-finite open
refinement of this cover. The same condition holds for each member
of the refinement. Choose $a_n\in A_n$ so that $f(a_n)$ avoids every
member containing one of the earlier images. This is possible since
only finitely many members must be avoided and the allowable choices
form a set in $\mathcal F$.

Each member now contains at most one term of the image sequence.
Every compact subset of $Y$ is covered by finitely many members and
hence eventually missed by the sequence. In particular this holds
for $f[K]$ whenever $K$ is compact in $X$. Thus $a_n\to\infty$.
$\blacksquare$
