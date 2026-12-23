---
name: A Lindelöf P-space times a Lindelöf space is Lindelöf
kind: transfer
exchange: true
status: lean
lean: TopologyByExample.PSpace.lindelofSpace_prod
references:
- source: misra-1972
  locator: Proposition 4.2(h); the proof only needs one factor to be a P-space
operator: product
clauses:
- - ~arg1.p-space
  - ~arg1.lindelof
  - ~arg2.lindelof
  - result.lindelof
lean_proof: fun _ _ _ ↦ TopologyByExample.PSpace.lindelofSpace_prod
---
## Statement

If $X$ is a [Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md) and $Y$ is Lindelöf, then $X \times Y$ is Lindelöf.

The same holds with the two factors exchanged.

## Proof

If $X$ or $Y$ is empty, then $X \times Y$ is empty and hence Lindelöf. Otherwise, let $\mathcal{W}$ be an open cover of $X \times Y$.

Fix $x \in X$. For each $y \in Y$, choose $W_{x, y} \in \mathcal{W}$ containing $(x, y)$ and open neighbourhoods $U_{x, y}$ of $x$ in $X$ and $V_{x, y}$ of $y$ in $Y$ such that $U_{x, y} \times V_{x, y} \subseteq W_{x, y}$. Because $Y$ is Lindelöf, there is a countable subset $C_x \subseteq Y$ with $Y = \bigcup_{y \in C_x} V_{x, y}$. Since $X$ is a P-space and $C_x$ is countable, the set $U_x = \bigcap_{y \in C_x} U_{x, y}$ is an open neighbourhood of $x$ in $X$, and
$$U_x \times Y \subseteq \bigcup_{y \in C_x} (U_{x, y} \times V_{x, y}) \subseteq \bigcup_{y \in C_x} W_{x, y}.$$

Because $X$ is Lindelöf, the open cover $\{U_x : x \in X\}$ of $X$ has a countable subcover $\{U_x : x \in D\}$ for some countable $D \subseteq X$. Then $\{W_{x, y} : x \in D,\ y \in C_x\}$ is a countable subcover of $\mathcal{W}$. Hence $X \times Y$ is Lindelöf.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
