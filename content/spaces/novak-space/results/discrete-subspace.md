---
name: A discrete subspace of cardinality continuum
status: lean
lean: TopologyByExample.NovakSpace.exists_discrete_continuum
---
## Statement

There is a discrete subspace $S\subseteq X$ of cardinality $\mathfrak c$.

## Proof

The set of all finite binary sequences is countable, so choose an injection encoding finite binary sequences as distinct natural numbers. For each infinite binary sequence $b \in \{0, 1\}^{\mathbb{N}}$, let $A_b \subseteq \mathbb{N}$ be the set of codes of all finite initial segments of $b$. Each $A_b$ is infinite, and whenever $b \ne d$ the sequences agree on only finitely many initial segments, so $A_b \cap A_d$ is finite.

For each $b \in \{0, 1\}^{\mathbb{N}}$, the set $B_b = \{\hat{n} : n \in A_b\}$ is a countably infinite subset of $\beta\mathbb{N}$, so the construction of $P$ selects a point $p_b \in P \cap \overline{B_b}$. Since $B_b \subseteq \widehat{A_b}$ and $\widehat{A_b}$ is closed in $\beta\mathbb{N}$, we have $p_b \in \widehat{A_b}$, meaning $A_b \in p_b$. Every point of $P$ is a nonprincipal ultrafilter and therefore contains no finite set; hence $A_b \notin p_d$ for $d \ne b$, because otherwise $p_d$ would contain the finite intersection $A_b \cap A_d$.

Thus the points $p_b$ are pairwise distinct, giving $|S| = \mathfrak{c}$ for $S = \{p_b : b \in \{0, 1\}^{\mathbb{N}}\} \subseteq X$, and for each $b$ the open set $\widehat{A_b} \cap X$ meets $S$ only at $p_b$. Hence $S$ is discrete. $\blacksquare$
