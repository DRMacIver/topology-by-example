---
name: "Folded real lines over a discrete space of size 2^(2^𝔠)"
construction: base
lean:
  type: TopologyByExample.FoldedLines.Big
  module: TopologyByExample.Spaces.FoldedLines
forms:
  subject: the folded real lines over a discrete space of cardinality $2^{2^{\mathfrak{c}}}$
---
## Definition

Take the product $\mathbb{R} \times L$ where $L$ is a discrete space of cardinality $2^{2^{\mathfrak{c}}}$, and form the quotient identifying $(q, b) \sim (q, b')$ for every rational $q \in \mathbb{Q}$ and $(r, b) \sim (-r, b)$ for every irrational $r \in \mathbb{R} \setminus \mathbb{Q}$.

## Description

The space is [T₁](t1.md), [injectively path connected](injectively-path-connected.md), and [has a countable dispersion set](has-countable-dispersion-set.md), yet has [cardinality strictly greater than $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md) and is [not Lindelöf](lindelof.md).
