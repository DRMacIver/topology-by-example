---
name: Closed branches of a $\lambda'$-set
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LambdaBranches.Point
  module: TopologyByExample.Spaces.LambdaBranches
forms:
  subject: the space of closed branches of a $\lambda'$-set
---
## Definition

Fix an [uncountable $\lambda'$-set](../../theorems/uncountable-lambda-prime-set.md)
$H\subseteq 2^{\mathbb N}$. This means that for each countable
$C\subseteq 2^{\mathbb N}$, countably many closed sets disjoint from $C$
cover $H\setminus C$.

Let $X$ consist of the finite binary words. For a branch
$b\in 2^{\mathbb N}$ let $P_b$ be the set of its finite initial words.
Basic open sets are obtained from $X$ by removing finitely many
words and finitely many paths $P_b$ with $b\in H$.
They include $X$ and are closed under finite intersections.
