---
value: true
status: lean
lean: instance
---
## Proof

**Binary functions on $M$.** Every sequentially continuous binary
function on $M$ is continuous. Indeed, the
[interval argument for the full cube](../../theorems/sequentially-continuous-binary-cube.md)
applies with all subsets of $J$ in the argument restricted to measurable
sets. Finite modifications, countable unions and intersections, and
pointwise limits of sequences of indicators preserve measurability.
In particular the subsequence limit in the overlap argument differs
from the lower endpoint by only a countable set. A discontinuity
would therefore give a countably complete ultrafilter on this
$\sigma$-algebra rejecting singletons.

Let $A$ consist of those $i$ for which the support of $e_i$ belongs
to this ultrafilter. Its image under $d_A$ is a countably complete
ultrafilter on all subsets of $I$, hence principal since
$|I|=\aleph_1$ is [below every measurable cardinal](../../theorems/cardinality-at-most-2-to-c-implies-below-measurable.md).
Intersect the selected fibre with the selected side of the evaluation
cut at its index. Only $A$ can belong to this intersection, a contradiction.

**Connectedness.** Retain any large set of roots with all their
descendants in the small tree. At a vertex in a nonempty clopen set,
pull back its indicator to the labels as in the
[fan test argument](../fan-test-tree/biconnected.md), assigning arbitrary
values to omitted marks. The function $f$ so obtained preserves limits
of sequences of defective points in $M$ at every defective point, the
centre and every surviving mark.

For $D\in J$ write $s_D$ for the operation of setting coordinates
$D,D^c$ to one. Each $f\circ s_D$ is sequentially continuous on $M$,
hence continuous. Fix distinct $D_n$. At each surviving mark and at
the centre, each $f\circ s_{D_n}$ is constant on some basic neighbourhood.
These neighbourhoods together mention at most $\aleph_1$ coordinates.
Choose $D$ with neither $D$ nor $D^c$ mentioned. At each of these points
$x$ we have $f(s_{D_n}(s_D(x)))=f(s_{D_n}(x))$. Taking limits gives
$f(s_D(x))=f(x)$.

The marks converge to the centre along $\mathcal F$. Applying the continuous
function $f\circ s_D$ shows that the clopen set contains a large set of
apexes. Two complementary nonempty clopen sets are impossible.

Finally every nontrivial connected set contains a large set of apexes
by the [ambient tree argument](../fan-test-tree/biconnected.md).
Hence any two such sets intersect. $\blacksquare$
