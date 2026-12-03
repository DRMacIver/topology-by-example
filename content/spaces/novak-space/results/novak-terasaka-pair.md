---
name: The Novák–Terasaka pair
status: lean
lean: TopologyByExample.NovakSpace.exists_countablyCompact_pair
references:
  - {source: vaughan-scarborough-stone-2007, locator: 'Example 2.2, p. 250'}
  - {source: gillman-jerison, locator: 'Example 9.15, pp. 135–136'}
---
## Statement

There are countably compact completely regular Hausdorff subspaces $X_0, X_1 \subseteq \beta\mathbb{N}$ with $X_0 \cap X_1 = D$ whose product $X_0 \times X_1$ is not countably compact.

## Proof

Take $X_0 = X = D \cup P$ and $X_1 = f(X) = D \cup f(P)$. Since $f$ is a self-homeomorphism of $\beta\mathbb{N}$, its restriction is a homeomorphism from $X_0$ onto $X_1$. Because $X_0$ is [countably compact](../countably-compact.md), so is $X_1$; both are completely regular Hausdorff as subspaces of the compact Hausdorff space $\beta\mathbb{N}$.

The involution $f$ maps $D$ onto $D$, while $P \cap f(P) = \emptyset$ and both $P$ and $f(P)$ are disjoint from $D$. Consequently,
$$
X_0 \cap X_1 = (D \cup P) \cap (D \cup f(P)) = D.
$$
The map $(x, y) \mapsto (x, f(y))$ is a homeomorphism from $X \times X$ onto $X_0 \times X_1$. Since [$X \times X$ is not pseudocompact](square-not-pseudocompact.md), $X_0 \times X_1$ is not pseudocompact, and hence is not countably compact because [countably compact spaces are pseudocompact](../../../theorems/countably-compact-implies-pseudocompact.md). $\blacksquare$
