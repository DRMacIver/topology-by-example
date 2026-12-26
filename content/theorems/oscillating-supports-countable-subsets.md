---
name: "Countable subsets of the space of oscillating supports"
kind: general
concerns:
  spaces: [oscillating-supports]
  properties: [separable]
status: lean
lean: TopologyByExample.OscillatingSupports.nowhereDense_countable
---
## Statement

Every countable subset of the
[space of oscillating supports](../spaces/oscillating-supports/index.md)
is nowhere dense.

## Proof

Choose a representative label for each point in the countable set.
Its rows all vanish at every label above a common countable bound
on the ranks of the representatives. The same holds on the closure,
since evaluation at each label is continuous. Admitted labels occur
at every rank $\alpha$, by coding the baseline $b_\alpha$ with no
changes on earlier ranks. A nonempty open set would therefore fix
infinitely many bits at admitted labels, contradicting the
[free coordinate property](oscillating-supports-free-columns.md). $\blacksquare$
