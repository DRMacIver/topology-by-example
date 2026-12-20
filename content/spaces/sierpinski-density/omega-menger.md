---
value: true
status: lean
lean: TopologyByExample.SierpinskiDensity.omega_menger
---
Fix $n\ge 1$. We first show that for each
[$\omega$-cover](../../properties/omega-menger.md) $\mathcal U$ and
each $\varepsilon>0$ we can choose a finite $\mathcal F\subseteq\mathcal U$
so that the tuples in $S^n$ outside $\bigcup_{U\in\mathcal F} U^n$
lie in a set of Lebesgue measure less than $\varepsilon$.

For each $z=(z_1,\ldots,z_n)\in S^n$ choose $U_z\in\mathcal U$
containing all its coordinates. Choose [basic neighbourhoods](index.md)
$S\cap D_i$ of $z_i$ contained in $U_z$. Form the ordinary open box
$B_z=\prod_i\operatorname{int}D_i$, so $B_z\cap S^n\subseteq U_z^n$.
Let $O=\bigcup_{z\in S^n}B_z$. Each $\operatorname{int}D_i$ meets
$[z_i-r,z_i+r]$ in length at least $r$ for sufficiently small $r>0$,
since it misses at most $C_i r^2$. Thus $O$ occupies at least the
fraction $2^{-n}$ of every sufficiently small cube centred at $z$ with
sides parallel to the coordinate axes.

By the Lebesgue differentiation theorem these fractions tend to zero
at almost every point outside $O$. Hence $S^n\setminus O$ is null.
By inner regularity choose a compact $K\subseteq O\cap[0,1]^n$
leaving measure less than $\varepsilon$ in $O\cap[0,1]^n$. Finitely
many of the boxes cover $K$. Taking their corresponding sets $U_z$
gives the desired finite family.

Now let $(\mathcal U_j)_{j\ge 0}$ be a sequence of $\omega$-covers.
We prove by induction on $n$ that finite selections suffice to cover
every $n$-element subset of $S$ in a single selected member. For $n=0$
choose any one member of the first cover. For $n\ge 1$, apply the
preceding argument to each $\mathcal U_j$ with $\varepsilon=2^{-j}$.
The tuples missed by every selection lie in the intersection of the
exceptional sets, which is null. By the [choice of $S$](index.md)
some countable ordinal $\beta$ therefore suffices to ensure that each
$n$-element subset of $\{x_\alpha:\alpha\ge\beta\}$ is covered.

For each $\alpha<\beta$ allocate a separate infinite subsequence of
the covers. On its subsequence restrict each cover to the members
containing $x_\alpha$. This still gives an $\omega$-cover since we can
adjoin $x_\alpha$ to any finite set before covering it. Apply the induction
hypothesis to cover the remaining $n-1$ points. Add these selections
to the previous ones. The subsequences are disjoint, so each cover
still contributes only finitely many members.

Finally partition the original sequence into infinite subsequences,
one for each positive integer $n$. On each use the result just proved
for that $n$. The selections together form an $\omega$-cover.
$\blacksquare$
