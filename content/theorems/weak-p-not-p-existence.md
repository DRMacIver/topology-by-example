---
name: A weak P-point which is not a P-point
kind: general
status: lean
lean: TopologyByExample.SpecialPoints.exists_weakPPoint_not_pPoint
references:
- source: brian-verner-2016
  locator: §4, pp. 159–162, independent linked matrices and OK refinements
- source: handbook-set-theoretic-topology
  locator: Chapter 11, §4.1 and §4.3, pp. 549–556
concerns:
  spaces:
  - stone-cech-remainder
  - weak-p-point-deletion
---
## Statement

The [Stone–Čech remainder](../spaces/stone-cech-remainder/index.md) $\mathbb{N}^*$ contains a *weak P-point* (a point outside the closure of every countable subset of $\mathbb{N}^*$ omitting it) that is not a *P-point* (a point at which every countable intersection of neighbourhoods is again a neighbourhood).

## Proof

We construct a free ultrafilter on a countable ground set with an OK refinement property: for every sequence $(U_n)_{n \ge 1}$ of its members, there is a family $\{V_\xi : \xi < \mathfrak{c}\}$ of its members such that for every $n \ge 1$, the intersection of any $n$ distinct sets $V_\xi$ is contained in $U_n$ modulo a finite set.

*The independent linked matrix.* Consider the countable set of pairs $(k, g)$, where $k \in \mathbb{N}$ and $g$ assigns to each $s \in 2^k$ a subset $g(s) \subseteq 2^k$. For binary sequences $x, y \in 2^{\mathbb{N}}$ and $n \ge 1$, define
$$A^y_{x, n} = \{(k, g) : |g(y \mathbin{\upharpoonright} k)| \le n \text{ and } x \mathbin{\upharpoonright} k \in g(y \mathbin{\upharpoonright} k)\}.$$
For any fixed column $y$, the intersection of $n + 1$ distinct degree-$n$ entries $A^y_{x_0, n}, \dots, A^y_{x_n, n}$ is finite: once $k$ is large enough that $x_0 \mathbin{\upharpoonright} k, \dots, x_n \mathbin{\upharpoonright} k$ are pairwise distinct, no set $g(y \mathbin{\upharpoonright} k)$ of size at most $n$ can contain all of them. Conversely, any admissible finite pattern—finitely many distinct columns $y_1, \dots, y_m$ and, in each column $y_i$, at most $n_i$ rows of degree $n_i$—is realised at every sufficiently large level $k$, because once $k$ distinguishes the column prefixes $y_i \mathbin{\upharpoonright} k$, each $g(y_i \mathbin{\upharpoonright} k)$ can be assigned the required row prefixes independently.

Replace the ground set by the countable set of pairs $(r, (k, g))$ with $r \le k$, and lift $A^y_{x, n}$ to the set of pairs $(r, (k, g))$ whose second coordinate lies in $A^y_{x, n}$. Excess intersections remain finite (since $r \le k$ leaves only finitely many choices of $r$ for each $k$), and every admissible finite pattern is infinite in every row $r$. Let $\mathcal{F}_0$ be the filter of subsets of this ground set whose sections are cofinite in all but finitely many rows. Every admissible pattern meets every member of $\mathcal{F}_0$ infinitely often.

*Transfinite construction.* Enumerate all sequences of subsets of the ground set in $\mathfrak{c}$ stages, replacing each sequence $(W_n)_{n \ge 1}$ by its decreasing sequence of initial intersections $U_n = \bigcap_{1 \le j \le n} W_j$. Along the recursion we extend $\mathcal{F}_0$ to filters $\mathcal{F}_\alpha$ while maintaining a set of unused columns such that every admissible finite pattern on unused columns meets every member of $\mathcal{F}_\alpha$ infinitely often.

At a successor stage with decreasing sequence $(U_n)_{n \ge 1}$, if adjoining some $U_n$ destroys this independence, there is a finite admissible pattern $P$ on unused columns and a member $F \in \mathcal{F}_\alpha$ such that $P \cap F \cap U_n$ is finite; adjoin $P$ to the filter and discard the finitely many columns occurring in $P$, which puts the complement of $U_n$ (modulo a finite set, hence the complement itself since $\mathcal{F}_0$ contains all cofinite sets) into the filter while keeping all remaining columns independent.

Otherwise, every $U_n$ is compatible with every unused pattern, so adjoin all $U_n$, pick one unused column $y$, form
$$V_x = \bigcup_{n \ge 1} (A^y_{x, n} \cap U_n) \qquad (x \in 2^{\mathbb{N}}),$$
adjoin all sets $V_x$ to the filter, and discard column $y$. Any finite intersection of members of $\{U_k : k \ge 1\}$ and $\{V_x : x \in 2^{\mathbb{N}}\}$ (say with largest index $k$ and $m$ distinct $x$, setting $M = \max(k, m, 1)$) contains $U_M$ intersected with the admissible pattern $\bigcap A^y_{x, M}$ on column $y$ (since $m \le M$ and $(U_n)$ is decreasing), so independence on the remaining unused columns persists. Moreover, $V_x \subseteq U_1$, and for $n \ge 2$ any point of an $n$-fold intersection $\bigcap_{j=1}^n V_{x_j}$ outside $U_n$ cannot lie in any $U_m$ for $m \ge n$ (as $(U_m)$ is decreasing), so for each $j$ it lies in $A^y_{x_j, m_j} \subseteq A^y_{x_j, n-1}$ for some $m_j < n$; hence it lies in $\bigcap_{j=1}^n A^y_{x_j, n-1}$, which is finite.

At limit stages take the union of earlier filters; independence persists because it is a finite-intersection condition. Since only finitely many columns are discarded at each stage, fewer than $\mathfrak{c}$ columns are used before stage $\mathfrak{c}$, so unused columns remain at every stage. Let $\mathcal{U}$ be any ultrafilter extending $\bigcup_{\alpha < \mathfrak{c}} \mathcal{F}_\alpha$. Because no sequence of members of $\mathcal{U}$ can have had a term excluded, $\mathcal{U}$ has the OK refinement property.

*Failure to be a P-point.* The initial filter $\mathcal{F}_0 \subseteq \mathcal{U}$ contains every row tail $\{(r, (k, g)) : r \ge N\}$ as well as the complement of every set whose intersection with each row is finite. Any pseudointersection $H$ of all row tails must have finite intersection with every row $r$, so its complement belongs to $\mathcal{F}_0 \subseteq \mathcal{U}$, whence $H \notin \mathcal{U}$. Under a bijection between the ground set and $\mathbb{N}$, $\mathcal{U}$ transports to a free ultrafilter $p \in \mathbb{N}^*$; if $p$ were a P-point, the clopen neighbourhood base of $\mathbb{N}^*$ would yield a pseudointersection in $p$ for the transported row tails, a contradiction.

*Weak P-point property.* Let $C \subseteq \mathbb{N}^* \setminus \{p\}$ be countable. If $C$ is empty, its closure is empty and $p \notin \overline{C}$. Otherwise enumerate $C$ as $(p_k)_{k \in \mathbb{N}}$ (repeating entries if finite). Since $\mathbb{N}^*$ is Hausdorff, for each $n \ge 1$ choose a basic clopen neighbourhood $U_n^*$ of $p$ disjoint from $\{p_0, \dots, p_{n-1}\}$. The OK property yields members $\{V_\xi : \xi < \mathfrak{c}\}$ of $p$ such that for each $n \ge 1$, the intersection of any $n$ distinct sets $V_\xi^*$ is contained in $U_n^*$. For each $k \in \mathbb{N}$, since $p_k \notin U_{k+1}^*$, the point $p_k$ can belong to at most $k$ of the sets $V_\xi^*$. Thus only countably many indices $\xi < \mathfrak{c}$ satisfy $V_\xi^* \cap C \ne \emptyset$. Because $\mathfrak{c}$ is uncountable, some $V_\xi^*$ is a neighbourhood of $p$ disjoint from $C$, so $p \notin \overline{C}$. $\blacksquare$
