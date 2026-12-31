---
name: Groupable ω-subcovers of Hurewicz spaces in the Laver model
kind: implication
hypotheses: [hurewicz, omega-lindelof]
conclusion: omega-choose-groupable
axioms: [laver-intersections]
status: lean
lean: TopologyByExample.LaverMasks.Principles.groupable_of_hurewicz
---
## Statement

Assume the
[selection principles for finite intersections and Schreier sets](../axioms/laver-intersections.md).
Every [Hurewicz](../properties/hurewicz.md)
[ω-Lindelöf](../properties/omega-lindelof.md) space has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

*Bounds for a countable family of open sets.* Given open sets $V_i$
in $X$, put $a(x)=\{i:x\in V_i\}$ and
$\mathcal H=\{a(x):x\in X\}$. We verify the bound hypothesis of the
selection principle. Take any sequence $(A_n)$ of subsets of
$\mathbb N$. If some $a(x)$ is contained in $A_n$, set $f(n)=0$
and use the trivial cover $\{X\}$ in round $n$. In every other round
the sets $V_i$ with $i\notin A_n$ cover $X$. Use the
[indexed Hurewicz criterion](hurewicz-indexed-selections.md)
on these covers. In each round without a prescribed zero choose a positive integer
$f(n)$ larger than all indices selected in that round. For each
$x\in X$ and all sufficiently large $n$, either $f(n)=0$ or some
$i<f(n)$ lies in $a(x)\setminus A_n$, as required.

*Blocks.* Take an $\omega$-cover of $X$ and pass to a countable
$\omega$-subcover. Even after removing finitely many members it
remains an $\omega$-cover. Indeed, enlarge a given finite set by
one point outside each removed member and cover the enlarged set
by a single member. Thus the subcover is infinite. List it without
repetitions as $(V_i)$.

Every finite intersection of sets $a(x)$ meets each tail
$D_n=\{i:i>n\}$. The selection principle gives a function $d$ such
that for every finite $F\subseteq X$ and all sufficiently large $n$
some $V_i$ with $n<i<d(n)$ contains $F$. Put $t_0=0$ and
$t_{m+1}=\max\{t_m+1,d(t_m)\}$. The blocks
$\{V_i:t_m\le i<t_{m+1}\}$ are finite, nonempty and pairwise
disjoint. Applying the conclusion at $n=t_m$ gives the required
eventual coverage of every finite set. $\blacksquare$
