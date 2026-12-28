---
name: Finite-support iterated random forcing model
kind: general
status: lean
lean: TopologyByExample.Forcing.exists_ctm_finiteSupportRandom
references:
  - source: blass-2003-combinatorial-cardinal
    locator: '§11.1 and §11.4, pp. 80–81 and 84–85'
    note: 'Finite-support iterations of ccc forcings add Cohen reals at limit stages of cofinality $\omega$, raising $\mathrm{cov}(\mathcal{M})$, while random reals preserve unbounded families and raise $\mathrm{non}(\mathcal{M})$.'
  - source: kunen-1980-independence-proofs
    locator: 'Chapter VII, §5 and Exercise H10; Chapter VIII, §5 and Exercise C2'
    note: 'Finite-support ccc iterations, cardinal preservation, nice-name counting, productive ccc, and preservation of Souslin trees.'
---
## Statement

There exists a countable transitive model $M$ of $\mathrm{ZFC}$ satisfying:

* the negation of the [continuum hypothesis](../axioms/ch.md);
* [$\mathfrak{c} = \aleph_2$](../axioms/continuum-aleph-two.md);
* [$2^{\aleph_1} = \mathfrak{c}$](../axioms/continuum-power-aleph-one.md);
* [$\neg(\aleph_\omega \le 2^{\mathfrak{c}})$](../axioms/power-continuum-at-least-aleph-omega.md);
* [$\mathrm{cov}(\mathcal{M}) > \aleph_1$](../axioms/meagre-covering-aleph-one.md);
* [$\mathfrak{d} > \aleph_1$](../axioms/dominating-number-aleph-one.md);
* [no Sierpiński set exists](../axioms/exists-sierpinski-set.md);
* [$\mathrm{non}(\mathcal{M}) > \aleph_1$](../axioms/meagre-uniformity-aleph-one.md);
* [no Luzin set exists](../axioms/exists-luzin-set.md);
* [$\mathfrak{b} = \aleph_1$](../axioms/bounding-number-aleph-one.md);
* [$\mathfrak{s} = \aleph_1$](../axioms/splitting-number-aleph-one.md);
* [$\mathfrak{t} = \aleph_1$](../axioms/tower-number-aleph-one.md);
* a [normal binary Souslin tree exists](../axioms/binary-souslin-tree.md).

## Proof

Start with a countable transitive model $M_0$ of $\mathrm{ZFC} + \mathrm{GCH} + \diamondsuit$ (for instance, a countable transitive model of $V = L$). By [$\diamondsuit$ implies a binary Souslin tree exists](diamond-implies-binary-souslin-tree.md), $M_0$ contains a normal binary Souslin tree $T$.

Let $(P_\alpha : \alpha \le \omega_2^{M_0})$ be the finite-support iteration of length $\omega_2^{M_0}$ in which, at each stage $\beta < \omega_2^{M_0}$, the iterand $\dot Q_\beta$ is single-real random forcing (pruned subtrees of $2^{<\omega}$ of positive Haar measure, ordered by inclusion) computed in the intermediate extension $M_0[G_\beta]$. Let $G$ be $P_{\omega_2}$-generic over $M_0$, write $G_\alpha = G \cap P_\alpha$, and put $M = M_0[G]$.

### Productive countable chain condition and Souslin tree preservation

We prove by transfinite induction on $\alpha \le \omega_2^{M_0}$ that for every ccc forcing poset $Q \in M_0$, the product $P_\alpha \times Q$ satisfies the countable chain condition in $M_0$.

At $\alpha = 0$, $P_0$ is trivial and therefore $\sigma$-centred, so $P_0 \times Q$ has the ccc. At a limit ordinal $\alpha$, the finite-support iteration $P_\alpha$ is the direct limit of $(P_\beta)_{\beta < \alpha}$; applying the $\Delta$-system lemma to the finite supports of an uncountable subset of $P_\alpha \times Q$ reduces any uncountable antichain to an earlier stage $\beta < \alpha$.

At a successor stage $\alpha = \beta + 1$, suppose for contradiction that $A \subseteq P_{\beta+1} \times Q$ is an uncountable antichain. The elements of $A$ whose first coordinate has $\beta$ outside its support form a countable subset by the induction hypothesis for $P_\beta \times Q$, so we may thin $A$ to an uncountable antichain $A_1 = \{(p_\xi, t_\xi) : \xi < \omega_1^{M_0}\}$ in which every $p_\xi$ has $\beta$ in its support. By the induction hypothesis, $P_\beta \times Q$ has the ccc and preserves $\omega_1$. In any generic extension $M_0[H]$ for $P_\beta \times Q$, let $G_\beta$ be the first projection of $H$, and consider the set of indices $\xi < \omega_1^{M_0}$ for which $(p_\xi \mathbin{\upharpoonright} \beta, t_\xi) \in H$. If two distinct indices $\xi_1 \ne \xi_2$ both lie in this set, then the stage-$\beta$ random trees $p_{\xi_1}(\beta)[G_\beta]$ and $p_{\xi_2}(\beta)[G_\beta]$ cannot have positive-measure intersection in $M_0[G_\beta]$: otherwise a pruned subtree of positive measure in the intersection would witness compatibility of $(p_{\xi_1}, t_{\xi_1})$ and $(p_{\xi_2}, t_{\xi_2})$ in $P_{\beta+1} \times Q$, contradicting that $A_1$ is an antichain. Because the Haar measure on $2^\omega$ is finite and countably additive, any family of positive-measure pruned trees with pairwise zero-measure intersections is countable. Thus only countably many indices have projections in $H$, so every generic extension $M_0[H]$ admits a bound $\gamma < \omega_1^{M_0}$ above all such indices. A maximal antichain of conditions in $P_\beta \times Q$ deciding such bounds would be countable by the ccc, giving a uniform bound $\gamma^* < \omega_1^{M_0}$. This excludes all indices $\xi>\gamma^*$ even though each projection $(p_\xi \mathbin{\upharpoonright} \beta, t_\xi)$ belongs to some generic filter $H$.

Taking $Q$ to be trivial shows that $P_{\omega_2}$ has the ccc and preserves all cardinals and cofinalities. Taking $Q$ to be the forcing poset of the ground-model binary Souslin tree $T$ (which has the ccc in $M_0$) shows that $P_{\omega_2} \times T$ has the ccc in $M_0$, whence $T$ remains a normal binary Souslin tree in $M$.

### Cardinal arithmetic

Because $P_{\omega_2}$ has the ccc and $|P_\alpha| \le \aleph_1$ for all $\alpha < \omega_2^{M_0}$ (by induction using nice names for trees and $\mathrm{CH}$ in $M_0$), counting nice names for subsets of $\omega$, $\omega_1$, and $\omega_2$ using $\mathrm{GCH}$ in $M_0$ gives $\mathfrak{c} \le \aleph_2$, $2^{\aleph_1} \le \aleph_2$, and $2^{\aleph_2} \le \aleph_3$ in $M$. At each stage $\alpha < \omega_2^{M_0}$, the generic random real $r_\alpha \in 2^\omega$ added by $\dot Q_\alpha$ does not belong to $M_0[G_\alpha]$ (the pruned trees missing any fixed real in $M_0[G_\alpha]$ are dense in $\dot Q_\alpha$), so the $\aleph_2$ reals $(r_\alpha)_{\alpha < \omega_2}$ are pairwise distinct in $M$. Hence $\mathfrak{c} = 2^{\aleph_1} = \aleph_2$, $\neg\mathrm{CH}$, and $2^{\mathfrak{c}} = 2^{\aleph_2} \le \aleph_3 < \aleph_\omega$.

### High category invariants and absence of Luzin and Sierpiński sets

By the ccc of $P_{\omega_2}$ and regularity of $\omega_2^{M_0}$, every subset of $2^\omega$ of cardinality at most $\aleph_1$ in $M$ — and every family of at most $\aleph_1$ codes for nowhere-dense subtrees of $2^{<\omega}$ — is coded by at most $\aleph_1$ countable antichains of $P_{\omega_2}$, whose supports all lie below some stage $\alpha < \omega_2^{M_0}$, so the entire family belongs to $M_0[G_\alpha]$.

To show $\mathrm{non}(\mathcal{M}) > \aleph_1$, let $X \subseteq 2^\omega$ have size at most $\aleph_1$ in $M$, and choose $\alpha < \omega_2^{M_0}$ with $X \subseteq M_0[G_\alpha]$. Partition $\omega$ into consecutive blocks $I_k$ of length $k + 1$, and for each $n \in \omega$ let $F_n = \{x \in 2^\omega : \forall k \ge n,\; x \mathbin{\upharpoonright} I_k \ne r_\alpha \mathbin{\upharpoonright} I_k\}$. Each $F_n$ is closed and nowhere dense in $2^\omega$. For any $x \in M_0[G_\alpha] \cap 2^\omega$, the set of $y \in 2^\omega$ agreeing with $x$ on infinitely many blocks $I_k$ has Haar measure zero (since $\sum_{k=0}^\infty 2^{-(k+1)} = 1 < \infty$), so the generic random real $r_\alpha$ disagrees with $x$ on all sufficiently large blocks, placing $x \in \bigcup_{n \in \omega} F_n$. Thus $X$ is meagre in $M$, giving $\mathrm{non}(\mathcal{M}) > \aleph_1$, and consequently no Luzin set exists since [a Luzin set implies $\mathrm{non}(\mathcal{M}) = \aleph_1$](exists-luzin-set-implies-meagre-uniformity-aleph-one.md).

To show $\mathrm{cov}(\mathcal{M}) > \aleph_1$, let $\mathcal{F}$ be a family of at most $\aleph_1$ meagre subsets of $2^\omega$ in $M$. Cover each by countably many closed nowhere dense sets. All their tree codes belong to $M_0[G_\alpha]$ for some $\alpha < \omega_2^{M_0}$. Consider the real $c \in 2^\omega$ formed from the $0$-th bits of the next $\omega$ random reals: $c(n) = r_{\alpha + n}(0)$. Given a nowhere-dense tree $S \in M_0[G_\alpha]$ (with a $P_\alpha$-name $\dot S$ forced to be such a tree) and an arbitrary condition $p \in P_{\omega_2}$, since $\mathrm{dom}(p)$ is finite we may choose $N \in \omega$ so that $\alpha + n \notin \mathrm{dom}(p)$ for all $n \ge N$. Strengthen $p \mathbin{\upharpoonright} (\alpha + N)$ in $P_{\alpha + N}$ to a condition $q_0$ deciding $s_0 = c \mathbin{\upharpoonright} N$, and further strengthen $q_0 \mathbin{\upharpoonright} \alpha$ in $P_\alpha$ (amalgamating back into $q_0$) to decide a finite binary extension $t \supseteq s_0$ of length $\ell \ge N$ with $t \notin \dot S$. Amalgamating this strengthening with $p$ leaves the coordinates $\alpha + N, \dots, \alpha + \ell - 1$ outside the support, where we insert the positive-measure half-space conditions fixing $r_{\alpha + n}(0) = t(n)$ for $N \le n < \ell$. Thus it is dense below every $p \in P_{\omega_2}$ to force $c \notin [S]$, so $c$ is Cohen-generic over $M_0[G_\alpha]$ and escapes every meagre set in $\mathcal{F}$. Therefore $\mathrm{cov}(\mathcal{M}) > \aleph_1$. Because [$\mathfrak{d} = \aleph_1$ implies $\mathrm{cov}(\mathcal{M}) = \aleph_1$](dominating-number-aleph-one-implies-meagre-covering-aleph-one.md) and [a Sierpiński set implies $\mathrm{cov}(\mathcal{M}) = \aleph_1$](exists-sierpinski-set-implies-meagre-covering-aleph-one.md), it follows that $\mathfrak{d} > \aleph_1$ and no Sierpiński set exists in $M$.

### A uniform bound for ground-model functions

Write $f\le^*g$ for eventual domination. For each $g\in\mathbb{N}^{\mathbb{N}}\cap M$ we shall find $b\in\mathbb{N}^{\mathbb{N}}\cap M_0$ such that
$$
f\in\mathbb{N}^{\mathbb{N}}\cap M_0,\quad f\le^*g
\quad\Longrightarrow\quad f\le^*b.
$$

Fix a $P_{\omega_2}$-name $\dot g$ for a function in $\mathbb{N}^{\mathbb{N}}$, represented by a globally predense countable name $U_0 \subseteq (\omega \times \omega) \times P_{\omega_2}$ in $M_0$ listing pairs $((n, k), p)$ with $p \Vdash \dot g(n) = k$.

In the induction we allow several possible labels for the same input. For each $n$ the conditions $r$ with $((n,k),r)\in U$ for some $k$ must form a predense set. A function $f$ *escapes* $U$ if for every $p\in P_\alpha$ and $m\in\omega$ there are $n\ge m$, a pair $((n,k),r)\in U$ with $k<f(n)$, and $q\le p,r$. For the original name $U_0$, escape implies $f\not\le^*g$ by density.

Using $\omega$-recursion in $M_0$, close $\{(\omega_2^{M_0}, U_0)\}$ to a countable set $\mathcal{C}$ of pairs $(\alpha, U)$ (with $\alpha \le \omega_2^{M_0}$ and $U$ a countable predense $P_\alpha$-name) under three operations, each adding at most countably many new pairs per element of $\mathcal{C}$:

1. *Limit support reduction:* if $\alpha$ is a limit ordinal and the union of supports $S(U) = \bigcup_{((n, k), r) \in U} \mathrm{supp}(r)$ is bounded by some $\beta < \alpha$, add $(\beta, U)$ for one such $\beta < \alpha$.
2. *Limit cofinal projection:* if $\alpha$ is a limit ordinal and $S(U)$ is unbounded in $\alpha$, then $S(U)$ is a countable cofinal subset of $\alpha$ (as $U$ is countable and each condition has finite support). For each $\beta \in S(U)$, add $(\beta, \pi_\beta(U))$, where $\pi_\beta(U) = \{((n, k), r \mathbin{\upharpoonright} \beta) : ((n, k), r) \in U\}$ is a countable predense $P_\beta$-name.
3. *Successor covering.* Suppose $\alpha=\beta+1$. In $M_0[G_\beta]$, for each $n$ consider the trees $r(\beta)[G_\beta]$ with $((n,k),r)\in U$ and $r\mathbin{\upharpoonright}\beta\in G_\beta$, using the full tree if $\beta$ is absent. Their branch sets have conull union by predensity. Otherwise a positive closed subset of the complement would give an incompatible random condition. For each finite binary string $s$ some finite selection therefore covers at least three quarters of the measure of the cylinder $[s]$. Choose an integer $K$ strictly above the labels of the selected trees. A strengthening in $P_\beta$ can decide these witnesses and extend all their restrictions. For each $n$ take a maximal antichain of such conditions labelled by their bounds $K$. The resulting $P_\beta$-name $V_s$ is countable by the ccc. Add $(\beta,V_s)$ to $\mathcal C$ for each $s$.

For each $(0,U)\in\mathcal C$ take the least label at each $n$. The resulting family of functions is countable in $M_0$, so choose $b$ there eventually strictly above each of them by diagonalisation. Fix any ground-model $f\not\le^* b$. We prove by induction that $f$ escapes each $(\alpha,U)\in\mathcal C$.

* At stage $0$ there are arbitrarily large $n$ with $f(n)>b(n)$, and eventually the least label is below $b(n)$.
* At a limit ordinal $\alpha$, if $S(U)$ is bounded below $\beta < \alpha$ then operation 1 reduces directly to $(\beta, U)$. If $S(U)$ is unbounded in $\alpha$, any condition $p \in P_\alpha$ has finite support bounded below some $\beta \in S(U)$, so $p \in P_\beta$; the induction hypothesis applied to $(\beta, \pi_\beta(U))$ yields $q_0 \le p$ in $P_\beta$, $n \ge m$, and $((n, k), r) \in U$ with $k < f(n)$ and $q_0 \le r \mathbin{\upharpoonright} \beta$, and the amalgamation $q = q_0 \cup (r \setminus (r \mathbin{\upharpoonright} \beta)) \in P_\alpha$ satisfies $q \le p$ and $q \le r$.
* At a successor stage $\beta+1$, work below $p\mathbin{\upharpoonright}\beta$. The tree $T=p(\beta)[G_\beta]$ has positive measure, with the same convention for an absent coordinate. Strengthen to decide a string $s$ with $\mu([T]\cap[s])>\frac14\mu([s])$, using dyadic density. Escape for $V_s$ gives a further strengthening and an $n\ge m$ with a bound $K<f(n)$. The corresponding finite collection covers at least $\frac34\mu([s])$ inside $[s]$. Thus one of its trees, with label $k<K$, intersects $[T]$ in positive measure. Strengthen again to decide this witness and use a common positive-measure subtree at coordinate $\beta$. This gives the required common extension.

In particular $f$ escapes $U_0$, which proves the displayed implication by contraposition. Taking $f(n)=b(n)+1$ shows that the ground-model functions remain unbounded. Their cardinality is $\aleph_1$, giving $\mathfrak b=\aleph_1$ and hence $\mathfrak t=\aleph_1$ by $\aleph_1\le\mathfrak t\le\mathfrak b$.

### Splitting

Let $Y\subseteq\mathbb{N}$ be infinite in $M$. Take $g(n)=\min(Y\setminus\{0,\ldots,n\})$ and choose $b$ as above. In $M_0$ put $a_0=0$ and $a_{i+1}=1+\max\{a_i,b(a_i)\}$. Colour the intervals $[a_i,a_{i+1})$ alternately red and blue.

Suppose all but finitely many points of $Y$ have one colour, say red. The ground-model function $f(n)$ giving the first red integer strictly above $n$ then satisfies $f\le^*g$, so $f\le^*b$. But at the start of each blue interval,
$$
f(a_i)\ge a_{i+1}>b(a_i).
$$
This is impossible, and the same argument applies with the colours exchanged. Thus the union of the even intervals splits $Y$. The family of all such unions as $b$ ranges over the ground-model functions is a splitting family of size at most $\aleph_1$, giving $\mathfrak s=\aleph_1$. $\blacksquare$
