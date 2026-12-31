---
name: Complete covers of Lindelöf strongly Choquet groups
kind: general
concerns: {properties: [admits-topological-group-structure, lindelof, strongly-choquet, cech-complete]}
status: lean
lean: TopologyByExample.ChoquetGroup.complete_covers
---
## Statement

Let $G$ be a [Lindelöf](../properties/lindelof.md)
[strongly Choquet](../properties/strongly-choquet.md)
[topological group](../properties/admits-topological-group-structure.md).
There are neighbourhoods $N_n(x)$, for $n\in\mathbb N$ and $x\in G$,
such that any ultrafilter containing some $N_n(x_n)$ for every $n$
converges in $G$.

## Proof

Use the countable families of scales and the two simultaneous plays
from the [two-sided completeness proof](lindelof-strongly-choquet-groups-two-sided-complete.md).
For each family $\mathcal A$ satisfying those closure requirements,
the intersection $H=\bigcap\mathcal A$ is a normal subgroup by
halving and conjugation. Write $x\sim_{\mathcal A}y$ if
$xy^{-1}\in H$, equivalently $y^{-1}x\in H$.

### When the kernel is totally bounded

For any scale $V$, even one outside $\mathcal A$, some
$U\in\mathcal A$ satisfies $U\subseteq HV$. To see this choose
a ball $Ww\subseteq(V')^*$ with $W\in\mathcal A$. For $g\in W'$
both $W'w$ and $g^{-1}W'w$ lie in $(V')^*$. Use the two plays
inside $V',V'$ with the principal filter at $g$. They give $x,y\in V'$
with $xy^{-1}\sim_{\mathcal A}g$. Thus $g\in HV$ and we can take
$U=W'$.

Suppose some such $H$ can be covered by finitely many left translates
of each scale. Then for every $V$, some $U\in\mathcal A$ is covered
by finitely many left translates of $V$, by applying both assertions
to $V'$. Enumerate $\mathcal A$ as $(U_n)$ and take
$$
N_n(x)=xU_n\cap U_nx.
$$
An ultrafilter containing one member of each cover contains a left
translate of $V'$ for every $V$, since it must pick a member of any
finite cover of a filter member. The same holds for its inverse.
Thus it is Cauchy on both sides and converges.

### If every kernel fails total boundedness

For each $\mathcal A$ choose a scale $V$ such that no finite union
of left translates of $V$ covers $H$. Put $W=V'''$ and cover $G$
by countably many $g_iW$. In an enumeration of all pairs $(i,n)$,
choose $c_{in}\in g_iH$ outside $cV$ for each previously chosen $c$.
This is possible by translating the finite obstruction back to $H$.
The sets $c_{in}V'$ are pairwise disjoint. Put
$$
O_n=\bigcup_i c_{in}V',
\qquad S=\overline{\bigcup_{i,n}c_{in}V''}.
$$
The disjoint open sets $O_n$ cover $S$, since for $z\in S$ the
set $zV''$ meets some $c_{in}V''$. Given $x\in g_iW$ and any
$n$, the point $y=c_{in}g_i^{-1}x$ satisfies
$$
y\sim_{\mathcal A}x,\qquad yW\subseteq S\cap O_n.
$$

Repeat this construction at all countable ordinals. Start with a
family closed under the scale operations. At stage $\alpha$ use the
union of the starting family and all earlier families to obtain
$S_\alpha$, $O_{\alpha n}$ and $W_\alpha$. Include $W_\alpha$ and
close again to obtain $\mathcal A_\alpha$. The *label* at $\alpha$ of a
point of $S_\alpha$ is the unique $n$ for which $O_{\alpha n}$ contains it.

### Prescribing the labels

For any countable ordinal $b$ and any labels $n_\alpha$ for
$\alpha\le b$, a single point lies in every
$S_\alpha\cap O_{\alpha n_\alpha}$. Recursively choose $y_\alpha$
with $y_\alpha W_\alpha$ in that set and
$y_\alpha\sim_{\mathcal A_\beta}y_\beta$ for each $\beta<\alpha$.

Indeed, at a nonzero stage the filter of tails of the earlier points
is Cauchy on both sides at all preceding scales. Each scale belongs
to some earlier family, and the subsequent points agree modulo its
kernel. The two plays give a limit at those scales. This limit agrees
with each earlier point modulo its kernel, by testing convergence at
half of each scale. At the initial stage start anywhere. Now use the
choice of $y$ above to obtain the desired label while preserving
every earlier agreement. For $\alpha<b$, the relation
$y_b\sim_{\mathcal A_\alpha}y_\alpha$ and $W_\alpha\in\mathcal A_\alpha$ give
$y_b\in y_\alpha W_\alpha$. Thus $y_b$ meets all the requirements.

Finally each point has a neighbourhood and two distinct indices
$\alpha,\beta$ such that any point of the neighbourhood in
$S_\alpha\cap S_\beta$ has equal labels there. Either the neighbourhood
misses some $S_\alpha$, or the original point lies in every $S_\alpha$
and two of its uncountably many labels coincide. In the second case
intersect the corresponding open sets. Take a countable subcover
and bound all the selected indices by one countable ordinal $b$.
Prescribing distinct labels up to $b$ now gives a point in none of
these neighbourhoods. This contradiction proves that a totally
bounded kernel exists. $\blacksquare$
