---
name: 'A filter tree is sequentially discrete exactly when no sequence of letters converges along the filter'
kind: general
concerns: {properties: [sequentially-discrete, anticompact]}
status: lean
lean: TopologyByExample.FilterTree.sequentially_discrete_iff
---
## Statement

A [filter tree](filter-tree-monotonically-normal.md) is
[sequentially discrete](../properties/sequentially-discrete.md)
if and only if no sequence of letters is eventually in each filter
member.

## Proof

A sequence of letters eventually in each filter member gives a
sequence of children converging to their parent without ever equalling
it. Conversely, suppose a sequence converges to $s$ but is not
eventually equal to $s$. It eventually lies in $C(s)$. Pass to a
subsequence of proper extensions of $s$ and record the next letter
after $s$. Since the subsequence is eventually in $B(s,A)$ for every
filter member $A$, the recorded sequence meets the required test. $\blacksquare$
