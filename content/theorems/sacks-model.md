---
name: Iterated Sacks forcing model
kind: general
status: lean
lean: TopologyByExample.Forcing.exists_ctm_modelB_sacks
references:
  - source: blass-2003-combinatorial-cardinal
    locator: '§11.5, pp. 86–88, and §11.10, Table 4, pp. 91–92'
    note: 'Countable-support iteration of Sacks forcing of length $\omega_2$ over GCH, fusion, the Sacks property, and collapse of all Cichoń invariants to $\aleph_1$.'
  - source: halbeisen-2025-combinatorial-set-theory
    locator: 'Chapter 23, pp. 519–528'
    note: 'Sacks forcing, fusion, properness, and $\omega^\omega$-bounding.'
---
## Statement

There exists a countable transitive model $M$ of $\mathrm{ZFC}$ satisfying:

* the negation of the [continuum hypothesis](../axioms/ch.md);
* [$\mathfrak{c} = \aleph_2$](../axioms/continuum-aleph-two.md);
* [$2^{\aleph_1} = \mathfrak{c}$](../axioms/continuum-power-aleph-one.md);
* [$\neg(\aleph_\omega \le 2^{\mathfrak{c}})$](../axioms/power-continuum-at-least-aleph-omega.md);
* [$\mathfrak{d} = \aleph_1$](../axioms/dominating-number-aleph-one.md);
* [$\mathfrak{b} = \aleph_1$](../axioms/bounding-number-aleph-one.md);
* [$\mathfrak{s} = \aleph_1$](../axioms/splitting-number-aleph-one.md);
* [$\mathfrak{t} = \aleph_1$](../axioms/tower-number-aleph-one.md);
* [$\mathrm{cov}(\mathcal{M}) = \aleph_1$](../axioms/meagre-covering-aleph-one.md);
* [$\mathrm{non}(\mathcal{M}) = \aleph_1$](../axioms/meagre-uniformity-aleph-one.md);
* a [Luzin set exists](../axioms/exists-luzin-set.md);
* a [Sierpiński set exists](../axioms/exists-sierpinski-set.md);
* a [normal binary Souslin tree exists](../axioms/binary-souslin-tree.md).

## Proof

Start with a countable transitive model $M_0$ of $\mathrm{ZFC} + \mathrm{GCH} + \diamondsuit$. Since [the continuum hypothesis implies a Luzin set exists](ch-implies-exists-luzin-set.md) and [the continuum hypothesis implies a Sierpiński set exists](ch-implies-exists-sierpinski-set.md), and because $2^\omega$, $\mathbb{N}^{\mathbb{N}}$, and $\mathbb{R}$ are Borel-isomorphic outside countable sets (preserving meagre and null sets up to countable sets), $M_0$ contains a Luzin set $L_0 \subseteq 2^\omega$ and a Sierpiński set $S_0 \subseteq 2^\omega$. By [$\diamondsuit$ implies a binary Souslin tree exists](diamond-implies-binary-souslin-tree.md), $M_0$ also contains a normal binary Souslin tree $T$.

A *Sacks condition* is a perfect binary tree $p \subseteq 2^{<\omega}$ — a nonempty tree in which every node has two incompatible extensions — ordered by inclusion, with smaller trees stronger. Let $(P_\alpha : \alpha \le \omega_2^{M_0})$ be the countable-support iteration of Sacks forcing of length $\omega_2^{M_0}$ over $M_0$. Let $G$ be $P_{\omega_2}$-generic over $M_0$, write $G_\alpha = G \cap P_\alpha$, and put $M = M_0[G]$.

### Fusion, properness, and the Sacks slalom property

For a Sacks tree $p$ and $n \in \mathbb{N}$, the $n$-th splitting level consists of the splitting nodes of $p$ with exactly $n$ strict splitting predecessors (of which there are $2^n$); write $q \le_n p$ if $q \le p$ preserves all splitting nodes of $p$ of order strictly below $n$. If $(p_n)_{n \in \mathbb{N}}$ is a fusion sequence with $p_{n+1} \le_n p_n$, its intersection $\bigcap_n p_n$ is again a Sacks tree extending every $p_n$.

Along the countable-support iteration $P_\alpha$, given a condition $p \in P_\alpha$, a finite set $F \subseteq \mathrm{dom}(p)$ of active coordinates, and a fusion level $n \in \mathbb{N}$, write $q \le_{F,n} p$ if $q \le p$ and at every $\xi \in F$ the restriction $q \mathbin{\upharpoonright} \xi$ forces $q(\xi) \le_n p(\xi)$. At a single successor stage $\xi + 1$, partitioning a Sacks tree into the $2^n$ canonical cones rooted at its $n$-th splitting level allows any predense antichain $A$ below $p$ to be narrowed, below a strengthening $r \le_{\{\xi\}, n} p$, to a finite subset of size at most $2^n$. By induction on finite coordinate sets $F$, any predense set $D \in M_0$ in $P_{\omega_2}$ can be narrowed below some $q \le_{F,n} p$ to a finite predense subset of size at most $(2^n)^{|F|}$.

Running a scheduled fusion along $n \in \mathbb{N}$ in which step $n$ protects at most $n^2$ coordinates yields two consequences:

1. *Properness and $\aleph_2$-cc:* $P_{\omega_2}$ is proper (hence preserves $\omega_1$) and, since $\mathrm{CH}$ in $M_0$ gives each $P_\gamma$ with $\gamma < \omega_2^{M_0}$ a dense subset of size at most $\aleph_1$, a $\Delta$-system argument on countable supports shows that it satisfies the $\aleph_2$-chain condition (hence preserves all cardinals $\ge \aleph_2$).
2. *The Sacks slalom property:* for every set $A \in M_0$ and every function $f : \mathbb{N} \to A$ in $M$, there exists a ground-model slalom $S : \mathbb{N} \to \mathcal{P}^{M_0}(A)$ in $M_0$ such that $|S(k)| \le 2^{k^3}$ and $f(k) \in S(k)$ for every $k \in \mathbb{N}$.

### Cardinal arithmetic and low Cichoń invariants

By induction along $\gamma < \omega_2^{M_0}$ using $\mathrm{GCH}$ in $M_0$ and nice-name counting on countable supports, $|P_\gamma| \le \aleph_2$ for all $\gamma \le \omega_2^{M_0}$, and counting nice names in $M_0$ yields $\mathfrak{c} \le \aleph_2$, $2^{\aleph_1} \le \aleph_2$, and $2^{\aleph_2} \le \aleph_3$ in $M$. At each stage $\alpha < \omega_2^{M_0}$, the generic branch of the stage-$\alpha$ Sacks trees defines a new real $s_\alpha \in 2^\omega$ lying in $M_0[G_{\alpha+1}] \setminus M_0[G_\alpha]$ (splitting any tree avoids any prescribed branch in $M_0[G_\alpha]$). Hence the reals $(s_\alpha)_{\alpha < \omega_2}$ are pairwise distinct in $M$, giving $\mathfrak{c} = 2^{\aleph_1} = \aleph_2$, $\neg\mathrm{CH}$, and $\neg(\aleph_\omega \le 2^{\mathfrak{c}})$.

For every $f \in \mathbb{N}^{\mathbb{N}} \cap M$, the Sacks slalom property supplies a ground-model slalom $S \in M_0$ of finite subsets of $\mathbb{N}$ with $f(k) \in S(k)$ for all $k$. Setting $g(k) = \max S(k)$ yields a function $g \in \mathbb{N}^{\mathbb{N}} \cap M_0$ dominating $f$ everywhere. Thus $\mathbb{N}^{\mathbb{N}} \cap M_0$ is a dominating family of cardinality $\aleph_1$ in $M$, so $\mathfrak{d} = \aleph_1$. By the ZFC inequalities [$\mathfrak{d} = \aleph_1$ implies $\mathfrak{b} = \aleph_1$](dominating-number-aleph-one-implies-bounding-number-aleph-one.md), [$\mathfrak{d} = \aleph_1$ implies $\mathfrak{s} = \aleph_1$](dominating-number-aleph-one-implies-splitting-number-aleph-one.md), [$\mathfrak{d} = \aleph_1$ implies $\mathrm{cov}(\mathcal{M}) = \aleph_1$](dominating-number-aleph-one-implies-meagre-covering-aleph-one.md), and $\aleph_1 \le \mathfrak{t} \le \mathfrak{b}$, it follows that $\mathfrak{b} = \mathfrak{s} = \mathfrak{t} = \mathrm{cov}(\mathcal{M}) = \aleph_1$ in $M$.

### Preservation of Luzin and Sierpiński sets

We show that every nowhere-dense closed subset of $2^\omega$ in $M$ is covered by a ground-model nowhere-dense closed set, and every $G_\delta$ Lebesgue-null subset of $2^\omega$ in $M$ is covered by a ground-model $G_\delta$ null set.

*Luzin set.* Let $W \subseteq 2^{<\omega}$ be a nowhere-dense tree in $M$, and let $W' \subseteq W$ be its prefix-closed core (so $[W'] = [W]$). For each $m \in \mathbb{N}$, sequentially concatenating avoiding extensions for each of the $2^m$ nodes in $2^m$ yields $d(m) > m$ and a binary pattern on $[m, d(m))$ that no extension in $W'$ of any node of length $m$ can realise. Because $\mathbb{N}^{\mathbb{N}} \cap M_0$ is dominating in $M$, $d$ is bounded everywhere by a ground-model function, which recursively produces a strictly increasing ground-model sequence $0 = e_0 < e_1 < e_2 < \dots$ in $M_0$ such that every sub-block $[e_i, e_{i+1})$ carries a binary pattern $v_i \in 2^{e_{i+1} - e_i}$ avoided by every branch of $W$. Group these ground-model sub-blocks into mega-blocks $I_k = [e_{a_k}, e_{a_{k+1}})$ in $M_0$ with $a_0 = 0$ and $a_{k+1} - a_k = 2^{k^3}$. For each $k$, define $F(k) \in 2^{e_{a_{k+1}}}$ agreeing with $v_i$ on $[e_i, e_{i+1})$ for $a_k \le i < a_{k+1}$. Applying the Sacks slalom property to $k \mapsto F(k)$ produces a ground-model slalom $S \in M_0$ with $F(k) \in S(k) \subseteq 2^{e_{a_{k+1}}}$ and $|S(k)| \le 2^{k^3}$. Assigning each element of $S(k)$ to its own sub-block $[e_i, e_{i+1}) \subseteq I_k$ (and copying its restriction there) produces a single ground-model pattern $w_k$ on $I_k$ that agrees with $F(k)$ — and hence with $v_i$ — on at least one sub-block $[e_i, e_{i+1}) \subseteq I_k$. Therefore no branch of $W$ realises $w_k$ on $I_k$. The ground-model tree $W^* \in M_0$ obtained by forbidding $w_k$ on $I_k$ for every $k \in \mathbb{N}$ is nowhere dense and satisfies $[W] \subseteq [W^*]$. Now let $(W_n)_{n \in \mathbb{N}}$ be a sequence of nowhere-dense trees in $M$, and choose such a tree $W_n^* \in M_0$ for each $n$. The Sacks slalom property, applied to $n \mapsto W_n^*$, gives a countable family of nowhere-dense trees in $M_0$ that contains every $W_n^*$, and the union of their branch sets is a ground-model meagre set covering $\bigcup_n [W_n]$. Consequently every meagre subset of $2^\omega$ (and hence of $\mathbb{N}^{\mathbb{N}}$) in $M$ is contained in a ground-model meagre set. Since $\omega_1$ is preserved, the ground-model Luzin set $L_0$ remains uncountable and meets every meagre set in $M$ in a countable set, so $L_0$ is a Luzin set in $M$. By [a Luzin set implies $\mathrm{non}(\mathcal{M}) = \aleph_1$](exists-luzin-set-implies-meagre-uniformity-aleph-one.md), $\mathrm{non}(\mathcal{M}) = \aleph_1$.

*Sierpiński set.* Fix a ground-model pairing bijection $\iota : \mathbb{N} \times \mathbb{N} \to \mathbb{N}$. Let $(U_m)_{m \in \mathbb{N}}$ be a sequence of open subsets of $2^\omega$ in $M$ with Haar measure $\mu(U_m) \to 0$, representing a $G_\delta$ null set $\bigcap_m U_m$ (coded by pruned trees $T_m$ whose complements are $U_m$). For each $k \in \mathbb{N}$, pick $m_k$ so that $\mu(U_{m_k}) < \frac{1}{4(k+1) 2^{\iota(k,0)^3}}$, and slice the open set $U_{m_k}$ into disjoint basic clopen pieces across an increasing sequence of levels $0 = \ell_{k,0} < \ell_{k,1} < \dots$: at step $j$, choose $\ell_{k,j+1}$ large enough that the tail of $U_{m_k}$ beyond level $\ell_{k,j+1}$ has measure less than $\frac{1}{4(k+1) 2^{j+1} 2^{\iota(k,j+1)^3}}$, and let $S_{k,j} \subseteq 2^{\ell_{k,j+1}}$ be the finite set of nodes newly entering $U_{m_k}$ by level $\ell_{k,j+1}$. Each pair $(\ell_{k,j+1}, S_{k,j})$ has Haar measure $|S_{k,j}| \cdot 2^{-\ell_{k,j+1}} < \frac{1}{4(k+1) 2^j 2^{\iota(k,j)^3}}$. Applying the Sacks slalom property once to $\iota(k, j) \mapsto (\ell_{k,j+1}, S_{k,j})$ produces a ground-model slalom of width at most $2^{\iota(k,j)^3}$ at index $\iota(k, j)$. Filtering the slalom inside $M_0$ to retain only pairs satisfying the same measure bound and taking the union of their cylinder sets yields, for each $k$, a ground-model open set $V_k \supseteq U_{m_k}$ of Haar measure at most
$$\sum_{j=0}^\infty 2^{\iota(k,j)^3} \cdot \frac{1}{4(k+1) 2^j 2^{\iota(k,j)^3}} = \frac{1}{2(k+1)}.$$
Thus $\bigcap_{k \in \mathbb{N}} V_k$ is a ground-model $G_\delta$ null set covering $\bigcap_m U_m$. Every Lebesgue-null subset of $2^\omega$ in $M$ is therefore contained in a ground-model null set, so the ground-model Sierpiński set $S_0$ remains a Sierpiński set in $M$.

### Preservation of a binary Souslin tree

Let $T \in M_0$ be the ground-model normal binary Souslin tree. To show $T$ remains a Souslin tree in $M$, fix a condition $p \in P_{\omega_2}$ forcing a name $\dot A$ to be a maximal antichain of $T$.

First, working in $M_0$, we establish a local sealing lemma: for any condition $p' \le p$, any finite set $F \subseteq \mathrm{dom}(p')$, any fusion level $n \in \mathbb{N}$, and any node $x_0 \in T$, there exist an extension $x \supseteq x_0$ in $T$, a strengthening $q \le_{F,n} p'$, and a finite set $B \subseteq \{a \in T : a \subseteq x\}$ such that $\{w \in P_{\omega_2} : \exists a \in B,\; w \Vdash a \in \dot A\}$ is predense below $q$. Indeed, iterating along the coordinates of $F$, at each coordinate $\xi \in F$ partition the stage-$\xi$ Sacks tree into the $2^n$ canonical cones rooted at its $n$-th splitting level; processing these finitely many branch combinations one after another, extend the node $x_0$ along a single chain in $T$ so that each combination decides an element $a \in \dot A$ compatible with the current node (and hence below its extension along the chain), and mix the resulting continuations back into a single condition $q \le_{F,n} p'$.

Now let $N \prec H(\theta)^{M_0}$ be a countable elementary submodel (for a sufficiently large regular cardinal $\theta$) containing $P_{\omega_2}$, $T$, $p$, and $\dot A$, and set $\delta = N \cap \omega_1^{M_0}$. Enumerate all nodes of the $\delta$-th level $T_\delta$ of $T$ as $(z_m)_{m \in \mathbb{N}}$ (since $T_\delta$ is an antichain of the Souslin tree $T$, $T_\delta$ is countable in $M_0$). Construct a fusion sequence $(p_m)_{m \in \mathbb{N}}$ inside $N$ with $p_0 = p$ and $p_{m+1} \le_{F_m, m} p_m$ (where $(F_m)$ schedules all coordinates in $N \cap \omega_2^{M_0}$): at step $m$, by the local sealing lemma, the set $D_m \subseteq T$ of sealing witnesses $x$ (those admitting $q \le_{F_m, m} p_m$ and a finite $B \subseteq \{a \in T : a \subseteq x\}$ predensely forced into $\dot A$ below $q$) is dense in $T$ and definable in $N$, so $N$ contains a maximal antichain $E_m \subseteq D_m$ of $T$. Because $T$ is a Souslin tree in $M_0$, $E_m$ is countable and hence $E_m \subseteq T \cap N = T_{<\delta}$. Since $E_m$ is a maximal antichain of $T$ and $z_m \in T_\delta$, some $x_m \in E_m \subseteq D_m \cap N$ satisfies $x_m \subsetneq z_m$, and elementarity of $N$ provides a condition $p_{m+1} \le_{F_m, m} p_m$ in $N$ and a finite set $B_m \subseteq \{a \in T : a \subseteq x_m\} \subseteq T_{<\delta}$ predensely forced into $\dot A$ below $p_{m+1}$.

The fusion limit $q^* = \bigwedge_m p_m \in P_{\omega_2}$ extends $p$ and forces that every node $z \in T_\delta$ has a predecessor in $\dot A \cap T_{<\delta}$. Because $\dot A$ is forced to be a maximal antichain of $T$, $q^*$ forces $\dot A \subseteq T_{<\delta}$, which is countable. By density, every maximal antichain of $T$ in $M$ is countable; since every antichain extends to a maximal antichain and properness preserves $\omega_1$, $T$ remains a normal binary Souslin tree of height $\omega_1^M$ in $M$. $\blacksquare$
