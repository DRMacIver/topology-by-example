---
name: Pseudocompactness from limit point compactness and countable dispersion
kind: implication
hypotheses: [has-countable-dispersion-set, limit-point-compact, connected]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.pseudocompact_of_connected_limitPointCompact_dispersion
---
## Statement

Every [connected](../properties/connected.md)
[limit point compact](../properties/limit-point-compact.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [pseudocompact](../properties/pseudocompact.md).

## Proof

Let $D$ be a countable dispersion set and let $f$ be a continuous
real-valued function. If $x$ is not closed, take $y\ne x$ in the closure
of its singleton. The pair $\{x,y\}$ is connected and $f(x)=f(y)$.
At least one of the two points lies in $D$. Thus every point with value
outside $f(D)$ is closed.

If $f$ were unbounded above, its image would be an interval unbounded
above. For each positive integer $n$ choose a value greater than $n$
outside the countable set $f(D)$ and take a point $x_n$ with that value.
The set of chosen points is infinite. Each point of the space has an
open neighbourhood on which $f$ is bounded above, meeting only finitely
many of the $x_n$. Since each $x_n$ is closed, deleting those different
from the given point yields a neighbourhood showing it is not an
accumulation point. This contradicts limit point compactness.
Applying the argument also to $-f$ gives boundedness. $\blacksquare$
