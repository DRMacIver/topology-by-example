---
value: true
status: lean
lean: instance
---
## Proof

As a closed subspace of the [completely normal space Bing's Example G](../bing-example-g/completely-normal.md), $Y$ is normal. It remains to show that every closed subset of $Y$ is a $G_\delta$ set.

The set $M$ of principal points is [closed and discrete](closed-discrete-continuum.md) in $Y$. For each $n \in \mathbb{N}$, let $D_n = \{x \in X_{\mathrm{fin}} : |\operatorname{supp}(x)| \le n\}$. Every point of $D_n$ is isolated in $Y$, so $D_n$ is discrete. Moreover $D_n$ is closed in $Y$: any $y \in X_{\mathrm{fin}} \setminus D_n$ has the open neighbourhood $\{y\}$ disjoint from $D_n$, and for any principal point $x_r \in M$, choosing $n + 1$ distinct coordinates $A_0, \dots, A_n \in \operatorname{supp}(x_r)$ gives an open neighbourhood $C(x_r, \{A_0, \dots, A_n\}) \cap Y$ of $x_r$ in which every point has support of size at least $n + 1$, hence disjoint from $D_n$.

Since $Y = M \cup \bigcup_{n \in \mathbb{N}} D_n$, every subset $E \subseteq Y$ decomposes as
$$
E = (E \cap M) \cup \bigcup_{n \in \mathbb{N}} (E \cap D_n).
$$
Because $M$ and each $D_n$ are closed and discrete in $Y$, every subset of $M$ or of $D_n$ is closed in $Y$. Thus every subset $E \subseteq Y$ is a countable union of closed sets. Taking complements, every subset of $Y$ — and in particular every closed subset — is a $G_\delta$ set. $\blacksquare$
