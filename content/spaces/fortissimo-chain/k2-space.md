---
value: false
status: lean
lean: TopologyByExample.FortissimoChain.not_generated
---
Put $A = F \setminus \{p\}$. Every neighbourhood of $p$ meets $A$, so
$A$ is not closed. Let $f : K \to X$ be continuous with $K$ compact
Hausdorff. The set $F \cap f(K)$ is compact since $F$ is closed, hence
finite since $F$ is [anticompact](../../families/fortissimo-spaces/values/anticompact.md).
Every singleton in $F$ is closed in $F$ and therefore in $X$.
Thus $A \cap f(K)$ is closed in $X$, and
$f^{-1}(A) = f^{-1}(A \cap f(K))$ is closed in $K$. $\blacksquare$
