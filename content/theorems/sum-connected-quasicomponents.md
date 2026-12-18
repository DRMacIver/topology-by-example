---
name: A disjoint sum has connected quasicomponents iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: connected-quasicomponents
status: lean
lean: TopologyByExample.SumExtendedTransfers.connectedQuasicomponents_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has [connected quasicomponents](../properties/connected-quasicomponents.md) if and only if both $X$ and $Y$ do.

## Proof

Every connected component of $X \sqcup Y$ lies inside one of the clopen summands $X$ or $Y$ and equals the connected component of its points in that summand.

*If $X$ and $Y$ have connected quasicomponents.* Let $a, b \in X \sqcup Y$ lie in different connected components. If $a$ and $b$ lie in different summands, the clopen summand containing $a$ separates them. If both lie in $X$, they lie in different connected components of $X$, so a clopen set $C \subseteq X$ separates them, and $C$ is clopen in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ handles $a, b \in Y$.

*If $X \sqcup Y$ has connected quasicomponents.* Two points $x, x' \in X$ in different connected components of $X$ lie in different connected components of $X \sqcup Y$, so a clopen set $C \subseteq X \sqcup Y$ separates them; its trace $C \cap X$ is clopen in $X$ and separates $x$ from $x'$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
