---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.not_functionallyHausdorffSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.not_functionallyHausdorffSpace required_pos_ch
---
## Proof

Because $D$ embeds as a closed subspace of $X$ and functional Hausdorffness is hereditary, it suffices to show that every continuous function $f : D \to \mathbb{R}$ satisfies $f(a^-) = f(a^+)$.

Suppose for contradiction that $f(a^-) \ne f(a^+)$; replacing $f$ by an affine rescaling if necessary, assume $f(a^-) < 0$ and $f(a^+) > 1$. Because $f$ is continuous at $a^-$, there exists $N_0 \in \mathbb{Z}$ such that $f(\iota_n(w)) \le 0$ for all $n \le N_0$ and all $w \in P$. By induction on $k \ge 0$, we show that for every $n = N_0 + k$, the set $E_n = \{x \in \mathbb{R} : f(\iota_n(x, 0)) \le 0\}$ contains a dense $G_\delta$ subset of $\mathbb{R}$. The case $k = 0$ holds because $E_{N_0} = \mathbb{R}$. For the step from $n$ to $n + 1$, every point of $B \cap E_n$ (for even $n$) or $(\mathbb{R} \setminus B) \cap E_n$ (for odd $n$) is identified with layer $n + 1$, and both $B$ and $\mathbb{R} \setminus B$ meet every dense $G_\delta$ subset of $\mathbb{R}$ densely; for each $m \in \mathbb{N}$, applying a Baire category argument on $\mathbb{R}$ to the tangent discs of rational points in $P$ where $f \circ \iota_{n+1} < 1 / (m + 1)$ yields a dense open subset of $\mathbb{R}$ whose points all satisfy $f(\iota_{n+1}(x, 0)) \le 1 / (m + 1)$, and intersecting over $m \in \mathbb{N}$ gives a dense $G_\delta$ subset of $\mathbb{R}$ contained in $E_{n+1}$.

On the other hand, continuity at $a^+$ yields $N_1 \ge N_0$ such that $f(\iota_{N_1}(w)) > 1/2$ for all $w \in P$, forcing $E_{N_1} = \emptyset$, a contradiction. Therefore $D$ is not functionally Hausdorff, and neither is $X$. $\blacksquare$
