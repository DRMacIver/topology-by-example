---
name: Point-finite families extend to the limit
status: lean
lean: TopologyByExample.MisraAllPairs.finite_limitSet_support
---
## Statement

For any $n \in \mathbb{N}$ and any point-finite indexed family $(U_\kappa)_{\kappa \in K}$ of subsets of $X_n$, the family of canonical apex-tail extensions $(\widetilde{U}_\kappa)_{\kappa \in K}$ to $X_\omega$ is point-finite.

Here the *canonical apex-tail extension* $\widetilde{U} \subseteq X_\omega$ of a subset $U \subseteq X_n$ is defined as follows. Put $U_n = U$. For $k \ge n$, given $U_k \subseteq X_k$, define $U_{k+1} \subseteq X_{k+1}$ to agree with $U_k$ on $X_k$ and, in the copy of $E_0$ attached along $(x, y)$, to include $A(0)$ if $x \in U_k$ and $B(0)$ if $y \in U_k$ (adding no row points). For $k < n$, let $U_k$ be the preimage of $U$ under the composite bonding map $X_k \to X_n$. Since $i_k^{-1}(U_{k+1}) = U_k$ for every $k \in \mathbb{N}$, these sets descend to a unique subset $\widetilde{U} \subseteq X_\omega$ with $j_k^{-1}(\widetilde{U}) = U_k$ for all $k$.

## Proof

We show by induction on $k \ge n$ that the extended family $(U_{\kappa, k})_{\kappa \in K}$ is point-finite in $X_k$. For $k = n$ this is the hypothesis. Assume it holds at stage $k$. At stage $k + 1$, a point $i_k(x)$ from $X_k$ belongs to $U_{\kappa, k+1}$ if and only if $x \in U_{\kappa, k}$, which holds for only finitely many $\kappa$. A non-apex point in the copy of $E_0$ attached along $(x, y)$ can belong to $U_{\kappa, k+1}$ only if $x \in U_{\kappa, k}$ or $y \in U_{\kappa, k}$; the indices $\kappa$ for which this holds lie in the union of two finite sets and hence form a finite set.

For $k < n$, a point $x \in X_k$ belongs to $U_{\kappa, k}$ if and only if its image in $X_n$ belongs to $U_\kappa$, which again holds for only finitely many $\kappa$. Since every point of $X_\omega$ is of the form $j_k(x)$ for some $k \in \mathbb{N}$ and $x \in X_k$, it belongs to $\widetilde{U}_\kappa$ for only finitely many $\kappa \in K$. $\blacksquare$

Moreover, if $U \subseteq X_n$ is open, then $\widetilde{U}$ is open in $X_\omega$: at each step $k \ge n$, adding $A(0)$ or $B(0)$ according to endpoint membership produces an open set in each attached copy, so $U_{k+1}$ is open in $X_{k+1}$ whenever $U_k$ is open in $X_k$; for $k < n$, $U_k$ is open by continuity of the bonding maps; and hence $\widetilde{U}$ is open in the quotient topology on $X_\omega$.
