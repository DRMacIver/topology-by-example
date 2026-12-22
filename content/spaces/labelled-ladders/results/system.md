---
name: Simultaneous construction of the labels and ladders
order: 1
status: lean
lean: TopologyByExample.LabelledLadders.exists_system
---
## Statement

Under [diamond](../../../axioms/diamond.md) there are a filter,
labels, ladders and endpoints with all the
[properties in the definition](../index.md).

## Proof

*Scheduling.* Fix an injection $e\colon\mathbb N\times\omega_1\to\omega_1$
and a diamond sequence $(D_\alpha)$. At stage $\alpha$ read an endpoint
$p_\alpha$ from a marker $e(0,x)\in D_\alpha$, using $x$ when unique
and otherwise choosing arbitrarily. Put
$$
S_\alpha=\{y<\alpha:e(1,y)\in D_\alpha\},\qquad
H_\alpha=\{n:e(n,0)\in D_\alpha\}.
$$
Given $x$, $S\subseteq\omega_1$ and $g\colon\omega_1\to\omega_1$,
there is a nonzero countable limit $\alpha>x$ with
$g[\alpha]\subseteq\alpha$, $p_\alpha=x$ and $S_\alpha=S\cap\alpha$.
Indeed, apply diamond to $\{e(0,x)\}\cup\{e(1,y):y\in S\}$,
requiring $\alpha$ also to exceed $e(0,x)$ and to be closed under
$y\mapsto e(1,y)$. These closure and lower bound conditions hold
on a club. They are preserved at increasing limits, and iterating
the countable bounds countably often gives such ordinals arbitrarily
high. Also each $H\subseteq\mathbb N$ occurs as $H_\alpha$ arbitrarily
late, by guessing $\{e(n,0):n\in H\}$ above its bound.

*Filter requirements.* Use the construction of a
[filter with gaps and single selections](../../../theorems/gap-filter-under-ch.md),
since [diamond implies the continuum hypothesis](../../../theorems/diamond-implies-ch.md).
At each countable stage take the union of the previous filters,
starting with the cofinite filter. Keep a countable list of families
$Q$ of finite sets, including the family of singletons. Each listed
family must remain *positive*, meaning that each filter member contains
a member of $Q$. The singletons ensure properness.

Schedule every pair of a gap function $f$ and a sequence $(P_n)$ of
families of finite sets. At its stage, if all $P_n$ are positive,
enumerate a countable filter basis as $(E_n)$ with repetitions and
choose $t_n\in P_n$ contained in $E_n$. Add $\{t_n:n\in\mathbb N\}$
to the list. As in the [gap construction](../../../theorems/gap-filter-under-ch.md),
adjoin a filter member missing $[n,f(n)]$ for arbitrarily large $n$,
retaining positivity of the entire list.

*Attaching the ladder.* Write $\mathcal G$ for the resulting filter
and $x=p_\alpha$. Use an empty ladder unless $\alpha$ is a nonzero
limit, $x<\alpha$, and for every finite $t\subseteq B_x$ the set
$S_\alpha\cap[t]$ is unbounded in $\alpha$. In the remaining case
choose a strictly increasing sequence $y_j$ cofinal in $\alpha$ from
$S_\alpha$ with $B_x\cap[0,j)\subseteq B_{y_j}$. At each step require
the point also to exceed the next term of a fixed sequence cofinal in
$\alpha$. Every earlier label belongs to $\mathcal G$.

Enumerate as $(Q_i,E_i)$ all pairs of a listed family and a member
of a countable basis of $\mathcal G$, with repetitions if needed.
Set $k_0=0$. Having chosen $k_i$, use positivity to choose
$$
W_i\in Q_i,\qquad W_i\subseteq E_i\cap B_x\cap
  \bigcap_{j\le k_i}B_{y_j}.
$$
Choose $k_{i+1}>k_i$ so large that $W_i\subseteq B_{y_j}$ for
all $j\ge k_{i+1}$. Put $C=\bigcup_i W_i$ and
$L_\alpha=\{y_{k_i}:i\in\mathbb N\}$. For each $m$, all $W_i$ with
$i\ge m$ lie in $B_{y_{k_m}}$ by their defining intersections.
The earlier $W_i$ lie there by the choice of $k_{i+1}$. Thus
$C\subseteq B_y$ on the entire ladder.

Adjoin $C$ to the filter. For every listed $Q$ and every old basis
member $E$ the new basis member $E\cap C$ contains some $W_i\in Q$.
Thus all listed families remain positive. The ladder meets each
bounded initial segment of $\alpha$ finitely and is eventually in
every $[t]$ containing $x$.

*Labels and limits.* Set $B_\alpha=H_\alpha$ if it belongs to the
current filter and $B_\alpha=\mathbb N$ otherwise. At a limit take
unions also of the lists. Every earlier filter member and every earlier
listed family occur together at some stage, so positivity persists.
The bases and lists stay countable at countable stages. In the final
union every filter member occurs as a label by the arbitrarily late
scheduling. Every gap persists. A sequence $(P_n)$ positive for the
final filter was positive at its stage, so the previously chosen
family $\{t_n:n\in\mathbb N\}$ still meets the selection requirement.

*Guesses.* Suppose that $S\cap[t]$ is uncountable for every finite
$t\subseteq B_x$. For each $\beta<\omega_1$ choose a point above
$\beta$ in each such $S\cap[t]$, and let $g(\beta)$ strictly bound
the countably many choices. At a correct guess of $x,S$ closed under
$g$, each $S_\alpha\cap[t]$ is unbounded in $\alpha$. The recursion
therefore gives an infinite ladder in $S$ with endpoint $x$.
Finally a guess of the empty set closed under any prescribed
function gives a nonzero limit with an empty ladder. $\blacksquare$
