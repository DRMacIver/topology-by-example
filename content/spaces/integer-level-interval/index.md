---
name: Integer levels over the interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IntegerLevelInterval
  module: TopologyByExample.Spaces.IntegerLevelInterval
forms:
  subject: the space of integer levels over the interval
---
## Definition

Put $I=[0,1]$ and $X=I\times\mathbb Z$. A set $U\subseteq X$ is open
if, for every $(x,k)\in U$, there are a relatively open neighbourhood
$V$ of $x$ in the usual interval and a countable $C\subseteq I$ such that
$$
(V\setminus C)\times\{j\in\mathbb Z:j>k\}\subseteq U.
$$
The set $C$ may contain $x$. For a binary intersection, intersect the
two neighbourhoods and take the union of the two exceptional sets.
For an arbitrary union, use a single member containing the point.

## Description

Every [countable set is closed](results/countable-sets.md), and
[compact subsets are finite](anticompact.md). The
[levels are discrete](results/discrete-levels.md). The second player
can [win the $k$-Menger game](strategically-k-menger.md) by handling
increasingly many levels at each turn. Yet the [coordinate projection](results/projection.md)
maps the space continuously onto the interval, ruling out the
[Rothberger property](rothberger.md).
