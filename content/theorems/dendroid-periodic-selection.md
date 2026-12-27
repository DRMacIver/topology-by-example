---
name: Real selections with periodic interval constraints
kind: general
concerns:
  properties: [compact, connected, metrizable]
status: lean
lean: TopologyByExample.DendroidTrees.periodic_selection
---
## Statement

Let $D$ be closed in a [dendroid](dendroid-endpoints-exist.md) $X$.
At each $x\in X$ prescribe a set $R_x\subseteq\mathbb R$. Suppose
$\{x:f(x)\in R_x\}$ is open whenever $f:X\to\mathbb R$ is continuous.
For $x\in D$ suppose $R_x$ consists of all translates by $30\mathbb Z$
of a nonempty open interval of length less than $15$.
There is a continuous $f:X\to\mathbb R$ with $f(x)\in R_x$ on $D$.

## Proof

Use [compact induction](dendroid-compact-induction.md) on the sets
where a selection is required. Constants handle singletons and
openness gives persistence. To paste selections on $A$ and $B$,
observe that their difference on $A\cap B$ lies in the disjoint
intervals of radius $15$ about the multiples of $30$. If the
intersection is connected and nonempty, a single shift by a
multiple of $30$ puts the difference strictly between $-15$ and
$15$ there. The two values now belong to the same allowed interval.
This remains true on a neighbourhood of the intersection relative
to $A\cup B$, by openness and continuity. Outside that neighbourhood
the two closed remainders are disjoint. Interpolate using a Urysohn
function selecting the first map on the first remainder and the
shifted second map on the second. For a disjoint pair use the same construction with no overlap. $\blacksquare$
