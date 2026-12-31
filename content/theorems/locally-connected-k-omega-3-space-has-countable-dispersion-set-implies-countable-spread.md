---
name: 'Locally connected $k_{\omega,3}$-spaces with a countable dispersion set have countable spread'
kind: implication
hypotheses:
  - locally-connected
  - has-countable-dispersion-set
  - k-omega-3-space
conclusion: countable-spread
status: lean
lean: TopologyByExample.countableSpread_of_locallyConnected_kOmega3_countableDispersionSet
---
## Statement

Every [locally connected](../properties/locally-connected.md) [$k_{\omega,3}$-space](../properties/k-omega-3-space.md) that [has a countable dispersion set](../properties/has-countable-dispersion-set.md) has [countable spread](../properties/countable-spread.md).

## Proof

Let $X$ be such a space. Let $K_0 \subseteq K_1 \subseteq \cdots$ be an increasing sequence of compact Hausdorff subspaces covering $X$ that determines closedness in $X$, and let $D \subseteq X$ be a countable subset such that $X \setminus D$ is totally disconnected. The space $X$ is T₁, since each singleton intersects every Hausdorff stage $K_n$ in a closed set.

*Step 1: The set $I$ of isolated points of $X$ is closed and countable.* If $y \in \overline{I}$, then the open connected component $C_y$ of $y$ meets $I$ at some isolated point $z$. Because $\{z\}$ is clopen and $C_y$ is connected, $C_y = \{z\}$, so $y = z \in I$. Thus $I$ is closed. For each $n$, $I \cap K_n$ is compact and discrete, hence finite, so $I = \bigcup_{n=0}^\infty (I \cap K_n)$ is countable.

*Step 2: Finding an escape point if $X$ fails to have countable spread.* Put
$$M = \bigcup_{n=0}^\infty \bigcup_{d \in D} C(K_n, d),$$
where $C(K_n, d)$ denotes the connected component of $d$ in $K_n$ (empty if $d \notin K_n$). Whenever $d \in K_n$, the subspace $C = C(K_n, d)$ is compact, Hausdorff, connected, and has countable dispersion set $D \cap C$, so $C$ is [second countable](locally-compact-sigma-compact-connected-t2-countable-dispersion-implies-second-countable.md). Hence for every discrete subspace $S \subseteq X$, each intersection $S \cap C(K_n, d)$ is second countable and discrete, and therefore countable. Because $I$ and $D$ are also countable, if $X = I \cup D \cup M$, then every discrete subspace $S \subseteq X$ is countable and $X$ has countable spread.

Suppose for a contradiction that $X$ does not have countable spread. Then there exists a point $x \in X \setminus (I \cup D \cup M)$. Shifting the sequence $(K_n)$, we may assume $x \in K_0$ (writing $K'_n = K_{n_0 + n}$ where $x \in K_{n_0}$). For every $n$, the connected component of $x$ in $K'_n$ misses $D$ (otherwise $x \in M$), so total disconnectedness of $X \setminus D$ forces the connected component of $x$ in $K'_n$ to be $\{x\}$. Enumerate $D$ injectively into $\mathbb{N}$ (or finitely) and set $E_n = \{y \in D \cap K'_n : \operatorname{index}(y) \le n\}$. Each $E_n$ is finite, $x \notin E_n$, and $\bigcup_{n=0}^\infty E_n = D$.

*Step 3: Inductive separation along the stages $K'_n$.* We build by induction on $n$ subsets $A_n \subseteq K'_n$ and $Q_{n,0}, \dots, Q_{n,n} \subseteq K'_n$ such that:
1. $A_n$ is clopen in $K'_n$, contains $x$, and is disjoint from $E_n$;
2. each $Q_{n,k}$ is open in $K'_n$, the closures $\overline{Q_{n,k}}^{K'_n}$ are pairwise disjoint and disjoint from $A_n$;
3. for every $k \le n$, $Q_{n+1, k} \cap K'_n = Q_{n, k}$, and $(Q_{n+1, n+1} \cup A_{n+1}) \cap K'_n = A_n$.

For $n = 0$, since the connected component of $x$ in the compact Hausdorff space $K'_0$ is $\{x\}$ ([the intersection of all clopen neighbourhoods](compact-t2-component-quasi-component.md) of $x$ in $K'_0$), there is a clopen neighbourhood $A_0$ of $x$ in $K'_0$ disjoint from the finite closed set $E_0$; put $Q_{0, 0} = \emptyset$.

Given stage $n$, the closed sets $\overline{Q_{n,0}}^{K'_n}, \dots, \overline{Q_{n,n}}^{K'_n}$ and $A_n$ are pairwise disjoint closed subsets of the compact Hausdorff (hence normal) space $K'_{n+1}$. Separate them by open sets $G_0, \dots, G_n, G_{\mathrm{top}}$ in $K'_{n+1}$ whose closures in $K'_{n+1}$ are pairwise disjoint. Subtracting the closed set $F = K'_n \setminus (A_n \cup \bigcup_{k=0}^n Q_{n,k})$ gives open sets $Q_{n+1,k} = G_k \setminus F$ ($k \le n$) and $G'_{\mathrm{top}} = G_{\mathrm{top}} \setminus F$ in $K'_{n+1}$ whose traces on $K'_n$ are $Q_{n,k}$ and $A_n$. Since the component of $x$ in $K'_{n+1}$ is $\{x\}$, choose a clopen neighbourhood $A_{n+1}$ of $x$ in $K'_{n+1}$ contained in $G'_{\mathrm{top}} \setminus E_{n+1}$, and set $Q_{n+1, n+1} = G'_{\mathrm{top}} \setminus A_{n+1}$. Such a clopen neighbourhood exists because the complement of the desired open set is compact. For each point of that complement there is a clopen neighbourhood of $x$ missing the point, so finitely many of these neighbourhoods have intersection disjoint from the complement. All three properties persist.

*Step 4: Contradicting that $x$ is not isolated.* For each $m \le n$, put
$$V_{m,n} = A_n \cup \bigcup_{m < k \le n} Q_{n,k}, \qquad W_{m,n} = \bigcup_{k \le m} Q_{n,k},$$
and define $V_m = \bigcup_{n \ge m} V_{m,n}$ and $W_m = \bigcup_{n \ge m} W_{m,n}$. By coherence property (3), $V_m \cap K'_r = V_{m,r}$ and $W_m \cap K'_r = W_{m,r}$ for all $r \ge m$ (and for $r < m$, $V_m \cap K'_r = V_{m,m} \cap K'_r$ and $W_m \cap K'_r = W_{m,m} \cap K'_r$), which are open in every $K'_r$. Because the sequence $(K'_r)$ determines the topology of $X$, every $V_m$ and $W_m$ is open in $X$.

By property (2), $V_m$ and $W_m$ are disjoint; by definition, $V_m \cup W_m = V_0 \cup W_0$ for every $m$, $x \in V_m$, and $V_m \cap E_m = V_{m,m} \cap E_m = A_m \cap E_m = \emptyset$. Let $U = V_0 \cup W_0$ and let $C$ be the connected component of $x$ in the open set $U$. By local connectedness, $C$ is open in $X$. For every $m$, $C \subseteq V_m \cup W_m$ is connected and meets $V_m$ at $x$, so $C \subseteq V_m$ and therefore $C \cap E_m = \emptyset$. Taking the union over all $m$ yields $C \subseteq X \setminus D$. Since $X \setminus D$ is totally disconnected, $C = \{x\}$. Thus $\{x\}$ is open in $X$, contradicting $x \notin I$. $\blacksquare$
