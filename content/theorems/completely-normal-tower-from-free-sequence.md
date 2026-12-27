---
name: A completely normal tower space from an uncountable free sequence
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.exists_completelyNormal_gammaN_of_free
concerns:
  properties: [separable, countably-compact, completely-normal, t2]
references:
  - source: nyikos-soukup-velickovic-1995
    locator: Theorem 0.10, p. 12
    note: implication from (d) to (b), in contrapositive form
---
## Statement

Suppose a [separable](../properties/separable.md)
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space $X$ contains a
[free $\omega_1$-sequence](countably-compact-no-free-implies-countable-tightness.md).
Then some [increasing $\omega_1$-tower](oca-no-completely-normal-tower-space.md)
$A$ gives a completely normal space $\gamma(A)$.

## Proof

*Blocks and layers.* Divide the given sequence into successive blocks
$P_\alpha$ of order type $\omega$, for $\alpha<\omega_1$. For instance
use the indices $\omega\cdot\alpha+n$ for $n<\omega$. Write
$$
K_\alpha=\overline{\bigcup_{\beta\leq\alpha}P_\beta},
\qquad J_\alpha=\overline{\bigcup_{\beta>\alpha}P_\beta},
\qquad Z_\alpha=K_\alpha\cap\bigcap_{\beta<\alpha}J_\beta.
$$
The $K_\alpha$ increase and the $J_\alpha$ decrease. Freeness gives
$K_\alpha\cap J_\alpha=\varnothing$, and their union is the closure of the
whole sequence. Each closed layer $Z_\alpha$ contains $P_\alpha$, even
when $\alpha$ is a limit ordinal.

*Controlling cluster points.* Fix a dense sequence $(d_n)$ in $X$. Say
that $S\subseteq\mathbb N$ is *concentrated on* $C\subseteq X$ if every
point whose neighbourhoods all contain $d_n$ for infinitely many $n\in S$
belongs to $C$. Such points are called cluster points along $S$. If an
open set contains $C$, all but finitely many indices in $S$ give terms
in the open set. Otherwise countable compactness gives a cluster point
outside it. In particular every infinite index set has a cluster point.
Finite changes to $S$ do not affect its cluster points. The cluster
points along a finite union are the union of the corresponding sets of
cluster points, by intersecting finitely many neighbourhoods.

Construct the tower so that for all $\beta<\alpha$,
$$
\begin{aligned}
&A_\alpha\text{ is infinite and concentrated on }K_\alpha,\\
&A_\beta\subseteq^* A_\alpha,\qquad
 A_\alpha\setminus A_\beta\text{ is infinite and concentrated on }J_\beta.
\end{aligned}
$$
We require the first line also at $0$. The second line is transitive
through an intermediate stage $\gamma$. Indeed, almost inclusion is
transitive, the increment from $\beta$ to $\gamma$ survives up to finitely
many points, and the new increment is contained in the union of the two
successive increments, both concentrated on $J_\beta$.

*First and successor stages.* Each block is right-separated by freeness.
[Diagonal selection](completely-normal-diagonal-selection.md) thus gives
an infinite set of indices concentrated on $\overline{P_\alpha}\subseteq
Z_\alpha$. At $0$ take this set as $A_0$. At $\alpha=\beta+1$ adjoin it
to $A_\beta$. Its intersection with $A_\beta$ is finite, since a cluster
point of that intersection would belong to both $K_\beta$ and $J_\beta$.
This proves the requirements at the new stage.

*Limit stages.* At a nonzero limit $\alpha$ choose
$\beta_0<\beta_1<\cdots$ cofinal in $\alpha$. Form the pieces
$$
B_0=A_{\beta_0},\qquad
B_{i+1}=A_{\beta_{i+1}}\setminus A_{\beta_i}.
$$
Each $B_i$ is concentrated on $K_{\beta_i}$ and, for each $j<i$, also on
$J_{\beta_j}$. We shall remove finitely many indices from each $B_i$
before taking their union.

By normality choose an open $V_i$ containing $J_{\beta_i}$ whose closure
misses $K_{\beta_i}$. Put
$$
P=\bigcup_i K_{\beta_i},\qquad T=\bigcap_i\overline{V_i}.
$$
Since $T$ is closed and misses $P$, the sets $P$ and
$T\setminus\overline P$ are separated. Complete normality gives disjoint
open neighbourhoods of these sets. The first neighbourhood $U$ satisfies
$\overline U\cap T\subseteq\overline P$.

Retain in $B_i$ just those indices $n$ with
$d_n\in U\cap\bigcap_{j<i}V_j$, obtaining $B_i'$. Only finitely many
indices are removed by concentration. Put $A_\alpha=\bigcup_i B_i'$.
The union through $i$ agrees with $A_{\beta_i}$ up to finitely many
indices, by induction using almost inclusion. In particular $A_\alpha$
almost contains every $A_{\beta_i}$ and the difference is infinite since
it contains $B_{i+1}'$.

Every cluster point along $A_\alpha$ either is a cluster point along some
$B_i'$ or belongs to $\overline U\cap T$. Indeed a point of the second
kind is forced if no finite prefix contributes a cluster point, since
all terms from pieces beyond $j$ lie in $V_j$. In either case the point
lies in $K_\alpha$, which contains $\overline P$. For the difference
$A_\alpha\setminus A_{\beta_i}$ we can discard the prefix through $i$,
which contributes at most finitely many indices. Every later piece is
concentrated on $J_{\beta_i}$, and points of $\overline U\cap T$ lie in
$K_\alpha$ but outside $K_{\beta_i}$, hence in $J_{\beta_i}$. This gives
the requirements at every $\beta_i$, and transitivity gives them at every
$\beta<\alpha$.

*Lifting open sets.* For open $U\subseteq X$ put
$$
U^\sharp=\{n\in\mathbb N:d_n\in U\}
       \ \cup\ \{\alpha<\omega_1:Z_\alpha\subseteq U\}.
$$
Disjoint open sets give disjoint lifts since every layer is nonempty.
We show that $U^\sharp$ is open in $\gamma(A)$. Suppose
$Z_\alpha\subseteq U$. At $\alpha=0$ we have $K_0\subseteq U$, so all
but finitely many indices in $A_0$ belong to the lift. For $\alpha>0$,
countable compactness gives $\beta<\alpha$ with
$K_\alpha\cap J_\beta\subseteq U$. Otherwise the decreasing countable
family of nonempty closed sets
$(K_\alpha\cap J_\beta)\setminus U$ would have a common point outside
$U$ in $Z_\alpha$. Every layer $Z_\gamma$ with $\beta<\gamma\leq\alpha$
lies in $K_\alpha\cap J_\beta$. The difference
$A_\alpha\setminus A_\beta$ is concentrated on this intersection, so the
lift contains a basic neighbourhood of $\alpha$.

*Separation.* Let $E,F$ be separated in $\gamma(A)$ and set
$E'=\bigcup_{\alpha\in E\cap\omega_1} Z_\alpha$, and likewise for $F'$.
For each ordinal $\alpha\in E$ some interval $(\beta,\alpha]$ misses $F$,
allowing $\beta=-1$. Then $F'\subseteq K_\beta\cup J_\alpha$ with
$K_{-1}=\varnothing$. This closed set misses $Z_\alpha$, so $E'$ misses
$\overline{F'}$. Interchanging $E,F$ proves that $E',F'$ are separated.

Choose disjoint open neighbourhoods $U,V$ of $E',F'$ in $X$. In
$\gamma(A)$ the sets
$$
(U^\sharp\setminus\overline F)\cup(E\cap\mathbb N),\qquad
(V^\sharp\setminus\overline E)\cup(F\cap\mathbb N)
$$
are open because the natural numbers are isolated. They contain $E,F$
respectively by separation, and are disjoint since the lifts were
disjoint and each restored point was excluded on the other side. This
proves complete normality. $\blacksquare$
