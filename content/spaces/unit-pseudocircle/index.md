---
name: Pseudocircle with isolated points and a unit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UnitPseudocircle.Space
  module: TopologyByExample.Spaces.UnitPseudocircle
forms:
  subject: the pseudocircle with isolated points and a unit
---
## Definition

Start with the [pseudocircle](../pseudocircle/index.md)
$C=\{a_0,a_1,b_0,b_1\}$, ordered by $a_i<b_j$ for all $i,j$.
Adjoin a point $t_\alpha$ for each countable ordinal $\alpha$ and one
more point $e$. Write $T=\{t_\alpha:\alpha<\omega_1\}$ and
$X=C\cup T\cup\{e\}$.

A subset $U$ of $X$ is open if it satisfies all three conditions.

* The trace $U\cap C$ is an upper set in $C$.
* If $a_0\in U$, then $T\subseteq U$.
* If $U$ meets $C\cup\{e\}$, then $U$ contains all $t_\alpha$ beyond
  some countable ordinal.

These conditions hold for the empty set and the whole space. They pass
to unions and to finite intersections, since finitely many tails of $T$
contain a common tail. Every point of $T$ is isolated.

## Description

This space has the [fixed-point property](fixed-point-property.md)
and an [H-space multiplication](h-space.md) with strict unit $e$.
Its [first integral homology is nonzero](trivial-first-homology.md).
The unit lies on [no nonconstant path](path-connected.md).
