---
name: 'The splitting number and sequential compactness'
status: lean
lean: TopologyByExample.DirectionalInterval.seqCompact_iff
order: 23
---
## Statement

The power $D^I$ is sequentially compact if and only if
$|I|<\mathfrak s$, where $\mathfrak s$ is the
[splitting number](../../../axioms/splitting-number-aleph-one.md).

## Proof

*If $|I|<\mathfrak s$.* Given a sequence, make two kinds of
tests in each coordinate. Test whether its level belongs to a given
element of a fixed countable base of $[0,1]$, and whether the label
equals the label at a given term of the sequence. There are at most
$\max(|I|,\aleph_0)<\mathfrak s$ tests. The sets of indices where
the tests hold cannot form a splitting family. Thus an infinite
subsequence makes every test eventually constant.

Consider one coordinate of that subsequence. Its levels have a
cluster point by compactness. They converge to it because the
membership tests for each basic neighbourhood of the cluster point
succeed infinitely often and must therefore succeed eventually.
If a fixed label occurs infinitely often, its equality test gives
eventual constancy. Otherwise the finitely many labels at the limit
level are eventually avoided. In that case the sequence converges
to the ordinary label of that level or the inward label at an endpoint.
Thus the subsequence converges coordinatewise.

*If $D^I$ is sequentially compact.* Encode an arbitrary sequence
in $\{0,1\}^I$ by the two endpoints of $D$ and extract a convergent
subsequence. Since each coordinate uses only two labels and $D$ is
[$T_1$](../values/t1.md), the coordinate is eventually constant.
The corresponding binary subsequence therefore converges. The
[Cantor cube criterion](../../../theorems/cantor-cube-splitting-number.md)
gives $|I|<\mathfrak s$. $\blacksquare$
