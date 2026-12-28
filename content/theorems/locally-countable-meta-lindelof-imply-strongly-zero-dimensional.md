---
name: Clopen separators in locally countable meta-Lindelöf spaces
kind: implication
hypotheses: [locally-countable, meta-lindelof]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.stronglyZeroDimensional_of_locallyCountable_metaLindelof
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Take a point-countable open refinement of a cover by countable
open neighbourhoods. Join members of the refinement when they
intersect. Each member meets only countably many others, since
it is countable and each of its points belongs to only countably
many members. Starting from one member, only countably many others
can be reached in finitely many steps. Taking the union within
each component of this graph gives a partition into countable
open sets.

Let $f$ and $g$ be continuous real functions with disjoint zero
sets. Then $h=|f|/(|f|+|g|)$ is continuous and takes the values
$0$ and $1$ on the respective zero sets. On each piece of the
partition choose a number in $(0,1)$ omitted by $h$ there. The
function $r$ assigning this number to each point of that piece
is locally constant, hence continuous. The disjoint open sets
$\{h<r\}$ and $\{h>r\}$ cover the space and separate the two
zero sets. $\blacksquare$
