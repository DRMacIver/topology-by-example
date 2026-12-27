---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.IsolatedTwins.Data.card_ch
    lean_proof: 'TopologyByExample.IsolatedTwins.Data.card_ch (TopologyByExample.IsolatedTwins.before TopologyByExample.IsolatedTwins.countable_sub)'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.IsolatedTwins.Data.card_not_ch
    lean_proof: 'TopologyByExample.IsolatedTwins.Data.card_not_ch (TopologyByExample.IsolatedTwins.before TopologyByExample.IsolatedTwins.countable_sub)'
---
The [size](../../families/isolated-twin-deletions/values/cardinality-c.md) is $\mathfrak c$.
This equals $\aleph_1$ precisely under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
