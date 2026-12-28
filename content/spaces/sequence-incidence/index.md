---
name: Incidence space of real sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SequenceIncidence.Space
  module: TopologyByExample.Spaces.SequenceIncidence
forms:
  subject: the incidence space of real sequences
---
## Definition

Take one point $d_r$ for each real number $r$ and a separate point
$p_s$ for each sequence $s:\mathbb N\to\mathbb R$. A set is open
if, whenever it contains $p_s$, it contains $d_{s(n)}$ for every $n$.
Thus $d_r$ is isolated, and the least open neighbourhood of $p_s$ is
$$N_s=\{p_s\}\cup\{d_{s(n)}:n\in\mathbb N\}.$$

## Description

Every sequence of points in the [dense](dense-isolated-points.md)
copy of $\mathbb R$ [converges to its sequence point](selectively-sequentially-pseudocompact.md).
This gives a [compact set meeting any given sequence of nonempty open sets](compact-bounded.md).
Yet the neighbourhoods $N_s$ of the constant sequences obstruct
[star-Lindelöfness](star-lindelof.md).
