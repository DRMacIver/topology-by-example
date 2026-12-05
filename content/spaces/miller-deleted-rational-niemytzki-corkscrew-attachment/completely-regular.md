---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.not_completelyRegularSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.not_completelyRegularSpace required_pos_ch
---
## Proof

Because $D$ embeds as a closed subspace of $X$ and complete regularity is hereditary (by [every subspace of a completely regular space is completely regular](../../theorems/subspace-completely-regular.md)), it suffices to show that $D$ is not completely regular.

Let $F \subseteq D$ be the image of layer $0$ in $D$, which is closed in $D$ and does not contain the ideal point $a^+$. Suppose for contradiction that there exists a continuous function $f : D \to [0, 1]$ with $f(a^+) = 1$ and $f|_F = 0$. For each layer $n \ge 0$, define $E_n = \{x \in \mathbb{R} : f(\iota_n(x, 0)) = 0\}$, where $\iota_n : P \to D$ is the $n$-th layer chart. We claim that for every $n \ge 0$, if $E_n$ contains a dense $G_\delta$ subset of $\mathbb{R}$, then so does $E_{n+1}$.

Indeed, on the open set $O_n = \{w \in P : |f(\iota_n(w))| < \varepsilon\}$, if $U \subseteq \mathbb{R}$ is an open set such that $B \cap U$ (or $(\mathbb{R} \setminus B) \cap U$) is contained in $E_n$, then every point of $B \cap U$ has a tangent disc of rational points in $P$ on which $|f \circ \iota_n| < \varepsilon$. By a Baire category argument on the real line, the set of real points whose tangent discs meet $\{w \in P : |f(\iota_n(w))| < \varepsilon\}$ arbitrarily closely contains a dense open subset of $\mathbb{R}$; intersecting over $\varepsilon = 1 / (m + 1)$ yields a dense $G_\delta$ subset of $\mathbb{R}$ on which $f \circ \iota_n$ vanishes. Because every point of $B$ (for even $n$) or $\mathbb{R} \setminus B$ (for odd $n$) is identified with layer $n + 1$, and both $B$ and $\mathbb{R} \setminus B$ meet every uncountable closed (hence every dense $G_\delta$) subset of $\mathbb{R}$ densely, $E_{n+1}$ contains a dense $G_\delta$ subset of $\mathbb{R}$ for every $n \ge 0$.

On the other hand, since $f(a^+) = 1$ and $f$ is continuous at $a^+$, there exists $N \ge 0$ such that $f(\iota_N(w)) > 1/2$ for all $w \in P$, forcing $E_N = \emptyset$ and contradicting that $E_N$ contains a dense $G_\delta$ subset of $\mathbb{R}$. Thus $D$ is not completely regular, and neither is $X$. $\blacksquare$
