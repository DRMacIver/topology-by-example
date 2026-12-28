---
name: Countable pracompactness from a countable base
kind: implication
hypotheses: [feebly-compact, second-countable]
conclusion: countably-pracompact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.pracompact_of_secondCountable
lean_proof: '@TopologyByExample.FeeblyCompactSpace.pracompact_of_secondCountable X _ h2 h1'
---
## Statement

Every [feebly compact](../properties/feebly-compact.md)
[second-countable](../properties/second-countable.md) space is
[countably pracompact](../properties/countably-pracompact.md).

## Proof

We may assume the space is nonempty. Enumerate the nonempty members
of a countable base as $B_n$, with repetitions if necessary. Inside
each $B_n$ choose a nonempty open set $W_n$ that is either contained
in or disjoint from each earlier $B_i$. To do this, start with $B_n$
and consider the earlier sets one at a time. Intersect the current
open set with $B_i$ whenever the intersection is nonempty.

Choose $x_n\in W_n$ for each $n$. These points form a dense set.
Consider any sequence $x_{f(k)}$ of them. If some index occurs
infinitely often, the corresponding point is a cluster point.
Otherwise $f(k)$ tends to infinity. By feeble compactness there is
a point $p$ each of whose neighbourhoods meets infinitely many
terms of the sequence of open sets $W_{f(k)}$. For each basic
neighbourhood $B_i$ of $p$, infinitely many of those terms meet
$B_i$ with $f(k)>i$, and hence lie inside $B_i$. Thus $p$ is a
cluster point of $x_{f(k)}$. $\blacksquare$
