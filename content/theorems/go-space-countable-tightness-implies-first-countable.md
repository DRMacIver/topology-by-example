---
name: 'GO-spaces of countable tightness are first countable'
kind: implication
hypotheses: [go-space, countable-tightness]
conclusion: first-countable
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.first_of_tight
cross_ids:
  pi-base: [T000236]
---
## Statement

Every GO-space of countable tightness is first countable.

## Proof

Fix $x$. If $x$ lies in the closure of the points below it, each
convex neighbourhood of $x$ contains a left tail $(a,x)$ with $a<x$.
The strict rays are open, since a point on one side of a given point
has a convex neighbourhood missing that point by $T_1$.

By countable tightness choose a countable set below $x$ with $x$
in its closure. The left endpoints $a$ can be chosen from this set.
If $x$ is not in the closure from below, a neighbourhood can avoid
the left side altogether. Make the same choices on the right. Joining
a left and a right tail to $\{x\}$ gives a neighbourhood, since each
tail is the trace of a neighbourhood on its side. These countably
many choices form a local base.
$\blacksquare$
