---
name: Local homeomorphisms preserve the least size of a member
kind: general
concerns:
  operators: [discrete-remainder]
  properties: [compact, zero-dimensional, t2]
status: lean
lean: TopologyByExample.DiscreteRemainder.minMember_localHomeomorph
---
## Statement

For a free ultrafilter $p$ put $m(p)=\min\{|A|:A\in p\}$.
A map is a *local homeomorphism* if every point has an open
neighbourhood mapped homeomorphically onto an open set.
If $f:X^*\to Y^*$ is a local homeomorphism of
[discrete remainders](../operators/discrete-remainder.md), then
$m(f(p))=m(p)$ for every $p\in X^*$.

## Proof

Take $D\in p$ of minimum size, necessarily infinite since $p$ is
free. Choose an open neighbourhood $V$ of $p$ mapped homeomorphically
onto an open set. For any neighbourhood $W$ of $f(p)$, the set
$V\cap f^{-1}(W)$ is a neighbourhood of $p$. It contains a
[clopen neighbourhood](discrete-remainder-neighbourhoods.md) $C$
of $p$ homeomorphic to $D^*$.

Then $f[C]$ is open in $Y^*$ and compact since $C$ is closed in
the [compact remainder](discrete-remainder-clopen-order.md).
It is closed since $Y^*$ is Hausdorff, as distinct ultrafilters are
separated by complementary membership tests. Thus $f(p)$ has a basis
of clopen neighbourhoods homeomorphic to $D^*$. The
[basis criterion](discrete-remainder-neighbourhoods.md) gives
$m(f(p))=|D|=m(p)$. $\blacksquare$
