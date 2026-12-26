---
value: true
status: lean
lean: TopologyByExample.ScottCliqueIncidence.coherentSpace
---
The test space $S$ is [sober](sober.md) with a
[compact open basis](compact-open-basis.md). Two basic opens with
different words are disjoint, and
$$
[w;F]\cap[w;G]=[w;F\cup G].
$$
Since each compact open set is a finite union of basic opens, two
compact open subsets of $S$ have compact intersection.

For $i\ne j$ there are only finitely many common prefixes of $i$ and
$j$, since a common prefix must stop before their first difference.
Thus $P_{i,n}\cap P_{j,m}$ is a finite union of compact sets
$[w;\{i,j\}]$. Also, a compact open set $K$ in $S$ uses only finitely
many words, so $P_{i,n}\cap K$ is a finite union of compact sets
$[w;\{i\}]\cap K$. These are exactly the intersection conditions in the
[coherence criterion for incidence spaces](../../theorems/scott-incidence-spaces.md).
$\blacksquare$
