---
name: "Folded real lines over βℕ"
construction: base
lean:
  type: TopologyByExample.FoldedLines.Beta
  module: TopologyByExample.Spaces.FoldedLines
forms:
  subject: the folded real lines over $\beta\mathbb{N}$
---
## Definition

Take the product $\mathbb{R} \times \beta\mathbb{N}$ and form the quotient identifying $(q, b) \sim (q, b')$ for every rational $q \in \mathbb{Q}$ and identifying $(r, b) \sim (-r, b)$ for every irrational $r \in \mathbb{R} \setminus \mathbb{Q}$.

## Description

The space is [T₁](t1.md), [injectively path connected](injectively-path-connected.md), and [has a countable dispersion set](has-countable-dispersion-set.md), yet does [not have countable tightness](countable-tightness.md).
