---
name: Every nonempty open subset of the ultranormal ccc enlargement contains large closed discrete sets
kind: general
concerns: {properties: [countable-extent, locally-lindelof, countable-chain-condition]}
status: lean
lean: TopologyByExample.Independence.CccEnvelope.local_extent
---
## Statement

In the [ultranormal ccc enlargement](ultranormal-ccc-enlargement.md)
of a space of cardinality $\kappa$, each nonempty open set contains
a subset of any prescribed size below $\kappa$ that is closed and
discrete in the entire enlargement.

## Proof

A nonempty open set contains all but fewer than $\kappa$ of the rows
realizing a finite pattern. The free first coordinate gives $\kappa$
such rows. Select a set of the desired size. It and all its subsets
are closed by the small exceptional set argument, since their traces
on the original space are empty. Hence it is also discrete. $\blacksquare$
