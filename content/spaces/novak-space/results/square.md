---
name: The square is not countably compact
status: lean
lean: TopologyByExample.NovakSpace.not_countablyCompactSpace_square
---
## Statement

The product $X \times X$ is not countably compact.

## Proof

Because $f : \beta\mathbb{N} \to \beta\mathbb{N}$ is continuous and $\beta\mathbb{N}$ is Hausdorff, the graph $\{(u, f(u)) : u \in \beta\mathbb{N}\}$ is closed in $\beta\mathbb{N} \times \beta\mathbb{N}$. Its intersection with $X \times X$ is therefore closed in $X \times X$, and it equals $\{(\hat{n}, f(\hat{n})) : n \in \mathbb{N}\}$: $f$ maps $D$ onto $D$ and $\beta\mathbb{N} \setminus D$ onto $\beta\mathbb{N} \setminus D$, so any $u \in P$ with $f(u) \in X$ would satisfy $f(u) \in P$, contradicting $P \cap f(P) = \emptyset$.

If $X \times X$ were countably compact, this closed subset would be countably compact, and hence its continuous image $D$ under the first-coordinate projection would be countably compact. However, each point of $D$ is isolated, so the singletons $\{\hat{n}\}$ ($n \in \mathbb{N}$) form a countable open cover of $D$ with no finite subcover. $\blacksquare$
