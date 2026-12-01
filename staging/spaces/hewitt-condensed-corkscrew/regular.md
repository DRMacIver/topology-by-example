---
value: true
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.regularSpace
references:
  - {source: steen-seebach-2e, locator: 'Example 92, item 3'}
---
Fix $x$ in an open set $U$. In the original copy containing $x$, choose
an open neighbourhood of its ordinary representative with closure inside
$q_i^{-1}(U)$ and avoiding both ends. This is possible by
[regularity of the original corkscrew](../tychonoff-corkscrew/regular.md).
Use this neighbourhood as the only nonempty seed.

For each end $e$ attached to a point of $U$, choose an open neighbourhood
in its own copy with closure inside $q_i^{-1}(U)$ and missing the
opposite end. At other ends choose an open neighbourhood whose closure
misses the opposite end. [Expand](results/neighbourhoods.md) first with
these open seeds and pieces, and then with their closures. The first
expansion is an open neighbourhood of $x$ contained in the second.
The second expansion is closed and stays inside $U$ at every step.
Thus $x$ has a closed neighbourhood inside $U$. $\blacksquare$
