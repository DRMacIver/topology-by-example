---
name: Incidence space of sequences with a fan vertex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SequenceIncidenceFan.Space
  module: TopologyByExample.Spaces.SequenceIncidenceFanCovers
forms:
  subject: the incidence space of sequences with a fan vertex
---
## Definition

Start with the [incidence space of real sequences](../sequence-incidence/index.md).
It has isolated points $d_t$ for $t\in\mathbb R$ and a point $p_s$
for each sequence $s:\mathbb N\to\mathbb R$, with least neighbourhood
$$N_s=\{p_s\}\cup\{d_{s(n)}:n\in\mathbb N\}.$$
Fix a bijection $e:\mathbb R\times\mathbb N\to\mathbb R$ and put
$q_{r,n}=d_{e(r,n)}$. Adjoin a point $v$, keeping the original
space open. A neighbourhood base at $v$ consists of the sets
$$T_g=\{v\}\cup\{q_{r,n}:n>g(r)\},\qquad g:\mathbb R\to\mathbb N.$$

## Description

Every sequence of nonempty open sets
[admits a convergent selection](selectively-sequentially-pseudocompact.md).
The vertex $v$ has [no Lindelöf neighbourhood](locally-lindelof.md),
and the sequences approaching it along distinct rows
[obstruct $\alpha_4$](alpha-4.md).
