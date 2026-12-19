---
name: Images of local homeomorphisms of discrete remainders
kind: general
concerns:
  operators: [discrete-remainder]
  properties: [compact, zero-dimensional, t2]
status: lean
lean: TopologyByExample.DiscreteRemainder.exists_localHomeomorph_range_iff
---
## Statement

Let $X$ be infinite, let $Y$ be any set and let $U\subseteq Y^*$.
A map is a *local homeomorphism* if every point has an open
neighbourhood mapped homeomorphically onto an open set.
There is a local homeomorphism of
[discrete remainders](../operators/discrete-remainder.md)
$X^*\to Y^*$ with image $U$ if and only if $U=B^*=\{q\in Y^*:B\in q\}$
for some $B\subseteq Y$ with $|B|=|X|$.

## Proof

*A representative of the right size suffices.* Take a bijection
from $X$ to $B$ followed by the inclusion into $Y$. This injection
[induces a homeomorphism onto $B^*$](discrete-remainder-injection.md).
Since $B^*$ is open this is a local homeomorphism.

*A local homeomorphism determines the size.* Let $f$ be such a map.
It is open and continuous since its restrictions to an open cover
are open and continuous. The image is compact since $X^*$ is
[compact](discrete-remainder-clopen-order.md), hence closed in $Y^*$,
which is Hausdorff by separation by complementary membership tests.
Being clopen, the image [has the form $B^*$](discrete-remainder-clopen-order.md).
The domain contains a [uniform ultrafilter](discrete-remainder-uniform.md)
since $X$ is infinite. Thus $B^*$ is nonempty and $B$ is infinite.

Write $m(p)=\min\{|A|:A\in p\}$. Local homeomorphisms
[preserve this minimum](discrete-remainder-local-invariance.md).
Using the [maximum on each clopen](discrete-remainder-maximum.md)
gives
$$
|X|=\max_{p\in X^*}m(p)=\max_{p\in X^*}m(f(p))
=\max_{q\in B^*}m(q)=|B|.
$$ $\blacksquare$
