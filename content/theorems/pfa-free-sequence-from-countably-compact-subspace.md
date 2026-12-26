---
name: 'Under $\mathsf{PFA}$, noncompact countably compact subsets yield free sequences'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.freeSeq_of_pfa_countablyCompact
concerns:
  properties: [regular, countable-tightness, countably-compact, compact]
references:
  - source: dow-juhasz-2023
    locator: Theorem 3.1
    note: the selection argument used here with a maximal family of sets
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $X$ be
[regular](../properties/regular.md) with
[countable tightness](../properties/countable-tightness.md).
If $A\subseteq X$ is [countably compact](../properties/countably-compact.md)
and noncompact, then $A$ contains an $\omega_1$-sequence
[free in $X$](countably-compact-no-free-implies-countable-tightness.md).

## Proof

Choose a [noncompact countably compact subset](small-noncompact-countably-compact-subspace.md)
$Y\subseteq A$ of size at most $2^{\aleph_0}$. We apply the
[selection theorem for large sets](pfa-sequence-from-large-sets.md)
to the inclusion $Y\hookrightarrow X$. All closures below are taken in $X$.

*The large sets.* Fix a family $\mathcal V$ of open sets in $X$ covering
$Y$ without a finite subcover. Extend the family of sets $Y\setminus V$,
$V\in\mathcal V$, to a maximal family $\mathcal A$ of subsets of $Y$ such
that
$$
Y\cap\bigcap_{B\in\mathcal C}\overline B\ne\varnothing
\qquad(\mathcal C\subseteq\mathcal A\text{ finite}).
$$
The original family satisfies this condition, and unions of chains preserve
it because each finite test lies in one member of the chain. Zorn's lemma
therefore applies. Call members of $\mathcal A$ large and put
$B^*=Y\cap\overline B$. If $H\subseteq Y$ meets the intersection of the
$B^*$ for every countable subfamily, then it does so for every finite
subfamily. Adjoining $H$ preserves the condition, so $H$ itself is large.

*The samples.* For each finite $\mathcal C\subseteq\mathcal A$ choose a
point $y_\mathcal C$ of the displayed intersection. By countable tightness,
for each $B\in\mathcal C$ a countable subset of $B$ has this point in its
closure. Let $s(\mathcal C)$ be the union of these finitely many subsets.
For a countable subfamily $\mathcal B$, write it as an increasing union of
finite families $\mathcal C_n$ and put
$$
S=\bigcup\{s(\mathcal C):\mathcal C\subseteq\mathcal B
                         \text{ finite}\}.
$$
A cluster point $y\in Y$ of $(y_{\mathcal C_n})$ belongs to
$\overline{B\cap S}$ for every $B\in\mathcal B$, since all sufficiently
late terms belong to this closed set. In particular $y\in B^*$ for each
such $B$. This works also for the empty family, since $Y$ is nonempty.

*The cuts.* For each $s\in Y$ take $V_s\in\mathcal V$ containing $s$ and
choose an open $U_s$ with $s\in U_s\subseteq\overline{U_s}\subseteq V_s$.
Use the large set $Y\setminus V_s$ at $s$. The selection theorem gives an
$\omega_1$-sequence in $Y$ such that at each cut some $s$ has all earlier
terms in $U_s$ and all terms from the cut onwards in
$\overline{Y\setminus V_s}$. Thus the two closures lie in $V_s$ and
$X\setminus V_s$ respectively. $\blacksquare$
