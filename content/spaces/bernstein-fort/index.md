---
name: Bernstein–Fort space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.BernsteinFort
  module: TopologyByExample.Spaces.BernsteinFort
forms:
  subject: the Bernstein–Fort space
---
## Definition

Let $B$ be a Bernstein set in $\mathbb R$, so that both $B$ and its complement
meet every uncountable closed subset of $\mathbb R$. Isolate the points of
$B$ and adjoin a point $p$. A neighbourhood base at $p$ consists of the
sets $\{p\}\cup(B\setminus C)$ for $C\subseteq B$ closed in $\mathbb R$.
