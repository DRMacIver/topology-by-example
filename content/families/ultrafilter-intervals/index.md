---
name: Open sets with ultrafilter endpoints
parameters: 'a nonempty open subset $U$ of $\mathbb{R}$'
conditions:
  - {id: interval, statement: '$U$ is an interval', lean: '(Set.OrdConnected D.carrier)'}
  - {id: gap, statement: '$U$ omits a point between two of its members', lean: '¬ Set.OrdConnected D.carrier'}
  - id: finite
    statement: '$U$ is a finite union of bounded open intervals'
    lean: '(TopologyByExample.UltrafilterIntervals.FiniteIntervals D.carrier)'
  - id: other
    statement: '$U$ is not a finite union of bounded open intervals'
    lean: '¬ TopologyByExample.UltrafilterIntervals.FiniteIntervals D.carrier'
lean:
  binders: '(D : TopologyByExample.UltrafilterIntervals.Domain)'
  space: TopologyByExample.UltrafilterIntervals.Domain.Region D
  module: TopologyByExample.Spaces.UltrafilterIntervalExamples
references:
  - source: clontz-williams-2025-separation
    locator: 'Example 4.5, p. 5 of the preprint'
    note: 'The doubled free ultrafilters and the coincidence test motivate the two types of endpoint limit. The intervals and overlapping neighbourhoods here are a variation.'
forms:
  subject: an open set with ultrafilter endpoints
---
## Definition

Start with an ordinary real line in a space $Y$. Over each $x\in\mathbb{R}$
adjoin two copies $F^-(x),F^+(x)$ of the
[free ultrafilters](../../spaces/stone-cech-remainder/index.md)
$\mathbb{N}^*$. Write $(x,s,p)$ for the point labelled by $p$ in
$F^s(x)$, where $s=-$ denotes the left and $s=+$ the right.
The projection $\pi$ sends the ordinary point $x$ and both fibres to $x$.

For $a<b$ put
$$
K(a,b)=\pi^{-1}((a,b))\cup F^+(a)\cup F^-(b).
$$
This includes the two inward fibres and omits the ordinary endpoints.
At an ordinary point $x$ use the basic neighbourhoods
$$
O(x;a,b)=K(a,b)\setminus(F^-(x)\cup F^+(x)),\qquad a<x<b.
$$

Let $r_n=1/(n+1)$ for $n\in\mathbb{N}$. Define the *bands* by
$$
B_n^+(x)=K(x+r_{n+2},x+r_n),\qquad
B_n^-(x)=K(x-r_n,x-r_{n+2}).
$$
Consecutive bands overlap. At $(x,s,p)$ use the basic neighbourhoods
$$
W(x,s,A)=\{(x,s,q):A\in q\}\cup\bigcup_{n\in A}B_n^s(x),
\qquad A\in p.
$$
These [neighbourhoods](results/neighbourhoods.md) define the topology of $Y$.

For a nonempty open $U\subseteq\mathbb{R}$ take the subspace
$$
Y(U)=\bigcup_{a<b,\ (a,b)\subseteq U}K(a,b).
$$
Its ordinary points form $U$. It contains $F^+(x)$ exactly when
$(x,b)\subseteq U$ for some $b>x$, and $F^-(x)$ exactly when
$(a,x)\subseteq U$ for some $a<x$.

## Description

Every $Y(U)$ has a [basis of compact open sets](values/compact-open-basis.md)
and [unique sequential limits](values/unique-sequential-limits.md).
The ordinary intervals still give [nonconstant paths](values/not-totally-path-disconnected.md).
At an ultrafilter point every convergent sequence
[is eventually constant](results/sequences.md), although the ordinary
points are dense. Two continuous maps from $\beta\mathbb{N}$ can
[agree exactly on the natural numbers](results/extensions.md).

[Connectedness](results/connectedness.md) means that $U$ is an interval.
[Compactness](results/compactness.md) means that $U$ is a finite union
of bounded open intervals. Thus a [bounded open interval](../../spaces/ultrafilter-interval-bounded/index.md)
gives a compact connected example.
