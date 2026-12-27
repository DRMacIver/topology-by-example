---
name: Hurewicz finite powers from groupable ω-covers
kind: implication
hypotheses: [omega-choose-groupable, omega-menger]
conclusion: omega-hurewicz
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.omegaHurewicz
---
## Statement

An [ω-Menger](../properties/omega-menger.md) space $X$ with the
[groupable ω-subcover property](../properties/omega-choose-groupable.md)
is [Hurewicz in all finite powers](../properties/omega-hurewicz.md).

## Proof

*Decreasing covers.* Suppose $\mathcal W_0\supseteq\mathcal W_1\supseteq\cdots$
are $\omega$-covers of $X$. Choose finite $\mathcal V_n\subseteq\mathcal W_n$
whose union is an $\omega$-cover, and group a subcover of the union into
pairwise disjoint finite blocks $\mathcal B_j$. Each finite subset of $X$
lies in one member of every sufficiently late block.

For each $n$, choose $j(n)\ge n$ such that $\mathcal B_{j(n)}$ avoids
$\bigcup_{i<n}\mathcal V_i$. Only finitely many blocks meet this finite family.
Then $\mathcal B_{j(n)}\subseteq\mathcal W_n$ and the chosen blocks still
eventually catch each finite subset of $X$.

*Uniform boxes.* Let $(\mathcal U_n)$ be open covers of $X^k$ without finite
subcovers. Put an open $A\subseteq X$ in $\mathcal W_n$ if for every $m\le n$
a finite subfamily of $\mathcal U_m$ covers $A^k$. These families decrease
and omit $X$. To see that they are $\omega$-covers, take any finite $F\subseteq X$.
Cover $F^k$ by finitely many members of each of the first $n+1$ covers.
Intersect the resulting finite unions to get an open neighbourhood of $F^k$.
The [uniform box argument](gamma-finite-powers.md) gives an open $A\supseteq F$
whose $k$th power lies in this intersection.

Use the chosen blocks above. In round $n$ take finitely many members of
$\mathcal U_n$ covering $A^k$ for every $A\in\mathcal B_{j(n)}$.
The coordinate set of any tuple lies in some such $A$ in all sufficiently
late rounds. The [indexed criterion](hurewicz-indexed-selections.md)
now gives the Hurewicz property of $X^k$. $\blacksquare$
