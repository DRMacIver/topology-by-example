---
value: true
status: lean
lean: instance
references:
- {source: nyikos-1999-dowker, locator: "Section 1, pp. 264–271"}
---
## Proof

A space is completely normal if and only if every open subspace is normal; we
show that every open subspace $U \subseteq X$ is normal. By the
[upper-right rectangle closure property](results/ladder-closure.md), if a
horizontal line $\omega_1 \times \{k\}$ meets $X \setminus U$ in an uncountable
set, then $X \setminus U$ (being closed) contains an upper-right rectangle
$R(\lambda, k)$, so $U \cap (\omega_1 \times \{k\})$ is countable. Thus the
intersection of $U$ with every horizontal line is either countable or
co-countable in that line.

*Case 1: Every horizontal line meets $U$ in an uncountable set.* Then every
horizontal line meets $X \setminus U$ in a countable set, so $X \setminus U$ is
countable and closed. By the
[countable clopen envelope theorem](results/countable-envelopes.md), $X$ is
normal and $X \setminus U$ is contained in a countable clopen set
$Z \subseteq X$. Then $U$ splits into two disjoint clopen subspaces: $U \cap Z$
and $X \setminus Z$. The piece $U \cap Z$ is countable, Hausdorff, and locally
compact (as an open subspace of a locally compact Hausdorff space), hence
$\sigma$-compact, Lindelöf, and regular, and therefore normal. The piece
$X \setminus Z$ is a closed subspace of the normal space $X$, hence normal. As
the disjoint union of two normal clopen subspaces, $U$ is normal.

*Case 2: Some horizontal line meets $U$ in a countable set.* Let $k \in \mathbb{N}$
be the least height such that $U \cap (\omega_1 \times \{k\})$ is countable.
Then $(X \setminus U) \cap (\omega_1 \times \{k\})$ is uncountable, so the
closed set $X \setminus U$ contains an upper-right rectangle $R(\lambda, k)$
for some nonzero countable limit ordinal $\lambda$. Every point of $U$ at height
at least $k$ therefore has ordinal coordinate below $\lambda$, and hence lies
in $G_{\lambda, k}$.

Since $G_{\lambda, k}$ is open in $X$, $U \cap G_{\lambda, k}$ is open in $U$.
Its complement $U \setminus G_{\lambda, k}$ lies in $H_k$, so
$U \setminus G_{\lambda, k} = U \cap (H_k \setminus G_{\lambda, k})$, which is
also open in $U$ because $H_k$ is open in $X$ and $G_{\lambda, k}$ has clopen
trace in $H_k$. Thus $U$ decomposes into the disjoint clopen subspaces
$U \cap G_{\lambda, k}$ and $U \setminus G_{\lambda, k}$. The first piece
$U \cap G_{\lambda, k}$ is countable, locally compact, and Hausdorff, hence
normal as in Case 1. The second piece $U \setminus G_{\lambda, k}$ is an open
subspace of $H_k$ whose complement in $H_k$ is countable, because
$G_{\lambda, k}$ is countable and every horizontal line of height below $k$
misses $U$ in only countably many points. By
[normality and countable clopen envelopes in $H_k$](results/finite-height-normality.md),
the clopen decomposition argument of Case 1 applied inside $H_k$ shows that
$U \setminus G_{\lambda, k}$ is normal. Hence $U$ is normal. $\blacksquare$
