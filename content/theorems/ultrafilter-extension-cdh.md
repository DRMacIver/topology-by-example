---
name: 'A free ultrafilter closed extension is countable dense homogeneous iff the original space is uncountable and discrete'
kind: general
concerns:
  operators: [ultrafilter-attachment]
  properties: [countable-dense-homogeneous, discrete, countable]
status: lean
lean: TopologyByExample.CantorUltrafilter.cdh_iff
---
## Statement

Let $E=R\sqcup\mathbb N$ be the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
with every point of $R$ marked and with a free ultrafilter $\mathcal U$
on $\mathbb N$. Then $E$ is
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
exactly when $R$ is uncountable and [discrete](../properties/discrete.md).

## Proof

*If $E$ is countable dense homogeneous.* The copy of $\mathbb N$
is countable, open and
[dense](ultrafilter-extension-density.md). Its complement $R$ is thus
[discrete](countable-dense-homogeneous-discrete-complement.md).
If $R$ were countable, $E$ and $E\setminus\{0\}$ would be countable
dense sets, and no homeomorphism could take the former onto the latter.

*If $R$ is uncountable and discrete.* The nonempty
open sets are exactly those with large trace on $\mathbb N$.
Let $A,B$ be countable dense subsets of $E$.
The set $A\cap B\cap\mathbb N$ is large, hence infinite by freeness.
Split it into two infinite parts.
Exactly one part $J$ is large. Both $A\setminus J$ and $B\setminus J$
are countably infinite. Match them by a bijection, fix $J$ pointwise
and match the complements of $A$ and $B$, both of cardinality $|R|$.
The resulting permutation takes $A$ to $B$. It preserves openness
in both directions since it fixes the large set $J$. $\blacksquare$
