---
name: 'Failure of countable separation gives a labelled tree'
kind: general
concerns:
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Direct.tree_of_not_separated
---
## Statement

Let $a\mapsto A_a$ map [Baire space](../spaces/baire-space/index.md)
$P=\mathbb N^{\mathbb N}$ onto a
[Fréchet ideal](transversal-orthogonal-ideal.md) $\mathcal I$
on a countable set $D$. Suppose $\{a\in P:d\in A_a\}$ is clopen
for each $d\in D$.

If $\mathcal I$ and $\mathcal I^\perp$ fail to be
[countably separated](transversal-separated-pair.md), then
$\mathcal I$ has a [tree witness](transversal-orthogonal-labelling.md).
Thus one injective labelling puts all branches in $\mathcal I$
and detects well-founded trees by membership in $\mathcal I^\perp$.

## Proof

*Restricting the separation problem.* For $U\subseteq P$ and
$K\subseteq D$, say separation is possible on $(U,K)$ if there
is a countable list of subsets of $D$ such that for every
$a\in U$ and $B\in\mathcal I^\perp$ some $W$ on the list makes
both
$$
 (A_a\cap K)\setminus W
 \qquad\text{and}\qquad
 B\cap K\cap W
$$
finite. We verify the
[refinement condition](transversal-orthogonal-labelling.md)
for the pairs on which separation fails. One such pair is $(P,D)$,
and in every such pair $U$ is nonempty.

*Choosing a label and a digit.* Fix a pair $(U,K)$ where separation
fails, a finite $L\subseteq D$ and $n\in\mathbb N$. There are
$d\in K\setminus L$ and $k\in\mathbb N$ for which separation
still fails on $(U',K)$, where
$$
 U'=\{a\in U:a(n)=k,\ d\in A_a\}.
$$
Otherwise combine all the countable lists for the countably many
choices of $(d,k)$ and add $\emptyset$. Any $a\in U$ with
$A_a\cap K\subseteq L$ is handled by $\emptyset$. For every
other $a$ we can use the list for some $d\in(A_a\cap K)\setminus L$
and $k=a(n)$. This would give separation on $(U,K)$.

*Finding the supports of the children.* With this $U'$ fixed, let
$\mathcal H$ consist of the $E\subseteq D$ for which separation
is possible on $(U',K\cap E)$. This is an ideal. Finite sets
need only the separator $\emptyset$, and passing to a smaller
set preserves any given list. For $E_0,E_1\in\mathcal H$, take
all pairs $W_0,W_1$ from their two lists and use
$$
 (W_0\cap E_0)\cup(W_1\setminus E_0)
$$
on $E_0\cup E_1$. For a given $a,B$, choose a suitable separator
from each list. The errors for the combined separator are contained
in the union of the two finite sets of errors on each side.

There is no sequence $E_j\in\mathcal H$ such that every
$B\in\mathcal I^\perp$ is contained in some $E_j$. Otherwise
replace each $W$ in the list for $E_j$ by $W\cup(D\setminus E_j)$
and combine all the lists. Given $a\in U'$ and $B\in\mathcal I^\perp$,
use an index with $B\subseteq E_j$. Outside $E_j$ all points
of $A_a$ are included and there are no points of $B$. This
would give separation on $(U',K)$.

The [diagonal union criterion](transversal-diagonal-unions.md)
therefore gives an [ultrafilter](../glossary/filter-and-ultrafilter.md)
disjoint from $\mathcal H$ and decreasing sets $V_m$ in that
ultrafilter such that
$$
 B_m\in\mathcal I^\perp,\quad B_m\subseteq V_m\text{ for all }m
 \quad\Longrightarrow\quad
 \bigcup_m B_m\in\mathcal I^\perp.
$$
Put $K_m=K\cap V_m$. Separation fails on $(U',K_m)$ since
$V_m\notin\mathcal H$. The union property still holds for
$B_m\subseteq K_m$, and adjoining $d$ preserves membership in
$\mathcal I^\perp$. This is the required refinement. The
[tree labelling construction](transversal-orthogonal-labelling.md)
now gives the witness. $\blacksquare$
