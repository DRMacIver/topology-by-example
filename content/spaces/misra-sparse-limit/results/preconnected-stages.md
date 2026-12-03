---
name: Preconnected subsets stay in finite stages
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.preconnected_subset_stage
---
## Statement

If $C \subseteq X_\omega$ is preconnected (not the union of two disjoint nonempty sets open in $C$) and contains $j_n(x)$ for some $n \in \mathbb{N}$ and $x \in X_n$, then $C \subseteq j_n(X_n)$.

## Proof

*Invariant clopen neighbourhoods in $E_0$.* For any $\gamma < \omega_1$, let $S(\gamma) \subseteq \omega_1$ be the smallest subset containing $\gamma$ that is closed under the successor map $\beta \mapsto \beta + 1$, the map $e$, and their partial inverses (taking preimages of elements in the image of each map). Since both successor and $e$ are injective, each closure step adds at most countably many ordinals, so $S(\gamma)$ is countable, and membership in $S(\gamma)$ agrees on every pair $(\beta, \beta + 1)$ and $(e(\beta), \beta)$.

Every non-apex point $p \in E_0$ has a clopen neighbourhood $N \subseteq E_0$ avoiding both apices $a$ and $b$ such that every attachment pair $(d_\beta, d_{\beta+1})$ or $(d_{e(\beta)}, d_\beta)$ in every strand of $E_0$ lies either entirely inside $N$ or entirely outside $N$:

- If $p = a_{\alpha\gamma}$ is a cell, put $N = \{a_{\alpha\beta} : \beta \in S(\gamma)\}$. Then $N$ is open (a union of isolated singletons) and closed because it is countable in the [Hausdorff](../../misra-e0/t2.md) [P-space](../../misra-e0/p-space.md) $E_0$ (as [countable subsets of T₁ P-spaces are closed](../../../theorems/p-space-countable-closed.md)). It avoids $a$ and $b$, agrees on all pairs in the strand $(a_{\alpha\beta})_{\beta < \omega_1}$ by invariance of $S(\gamma)$, and misses every other strand. The same applies if $p = b_{\alpha\gamma}$.
- If $p = c_\gamma$ is a row point, put $N = \bigcup_{\alpha \in S(\gamma)} R_\alpha$. Each $R_\alpha$ is clopen in $E_0$ (as shown in the proof that [$E_0$ is semiregular](../../misra-e0/semiregular.md)), so $N$ is open; its complement is a countable intersection of open sets and hence open because $E_0$ is a P-space. Thus $N$ is clopen and avoids $a$ and $b$. In the row strand $(c_\beta)_{\beta < \omega_1}$ it agrees on all attachment pairs by invariance of $S(\gamma)$, and each cell strand lies either wholly inside $N$ or wholly outside $N$.

*Separating newly added points.* Let $w \in X_\omega \setminus j_n(X_n)$, and let $m > n$ be the least stage with $w \in j_m(X_m)$. Then $w = j_m(y)$, where $y$ is the image of a non-apex point $p$ in a newly attached copy of $E_0$ in $X_m$. Choose a clopen invariant neighbourhood $N \subseteq E_0$ of $p$ as above. Since $N$ avoids both apices, its image $W \subseteq X_m$ is clopen in $X_m$, contains $y$, and is disjoint from $i_{m-1}(X_{m-1})$.

Define $f_m : X_m \to \{0, 1\}$ (with the discrete topology on $\{0, 1\}$) to be $1$ on $W$ and $0$ outside $W$. Then $f_m$ is continuous and agrees on every pair of attachment endpoints in every designated copy of $X_m$ (by invariance of $N$ in the copy containing $p$, and because $f_m$ is identically $0$ on all other copies). For $k \ge m$, inductively extend $f_k : X_k \to \{0, 1\}$ to $f_{k+1} : X_{k+1} \to \{0, 1\}$ by setting it equal to the common endpoint value on each newly attached copy; each $f_{k+1}$ is continuous on the quotient $X_{k+1}$ and is constant on every designated copy of $X_{k+1}$, so the induction continues. For $k < m$, define $f_k$ by pulling $f_m$ back along the composite bonding map $X_k \to X_m$ (in fact $f_k \equiv 0$, since $W$ misses $i_{m-1}(X_{m-1})$). These compatible continuous maps descend to a continuous map $f : X_\omega \to \{0, 1\}$ with $f(w) = 1$ and $f(j_n(x)) = 0$.

*Conclusion.* If $w \in C$, then $f^{-1}(\{0\}) \cap C$ and $f^{-1}(\{1\}) \cap C$ would partition $C$ into two disjoint nonempty open subsets of $C$, contradicting preconnectedness of $C$. Hence $C \subseteq j_n(X_n)$. $\blacksquare$
