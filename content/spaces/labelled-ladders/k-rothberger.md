---
value: true
status: lean
lean: TopologyByExample.LabelledLadders.kRothberger_of_diamond
lean_proof: "TopologyByExample.LabelledLadders.kRothberger_of_diamond required_pos_diamond"
---
Write $K_\alpha=L_\alpha\cup\{p_\alpha,\alpha\}$ as in the
[proof of compact coherence](k1-space.md).

*Compact sets.* Suppose that $D$ is contained in a compact set $K$
and meets every ladder in a finite set. Every subset of $D$ is closed
by the definition of the topology. Thus $D$ is compact and discrete,
hence finite.

It follows that $K$ is countable. Otherwise for each $\beta<\omega_1$
choose $f(\beta)\in K$ above $\beta$. Take a nonzero countable limit
ordinal $\delta$ with $f[\delta]\subseteq\delta$ and $L_\delta=\emptyset$.
There is a strictly increasing sequence in $K\cap\delta$ cofinal in
$\delta$, since this intersection is unbounded in $\delta$.
It meets each earlier ladder finitely by cofinality, and each later
ladder finitely by the first ladder condition. Its range contradicts
the preceding paragraph.

For *every* nonzero countable limit $\delta$ with $L_\delta=\emptyset$,
the set $K\cap\delta$ lies in a finite union of $K_\alpha$ with
$\alpha<\delta$. Otherwise enumerate the ordinals below $\delta$
and at step $n$ choose a point of $K\cap\delta$ outside the first
$n$ pieces and distinct from all previous choices. This is possible
since $x\in K_x$. The resulting infinite set again meets every ladder
finitely. Taking such a $\delta$ above all of $K$ by using a constant
function, we see that $K$ itself lies in finitely many pieces.
On each piece the labels have a common subset in $\mathcal F$,
by intersecting the one for the ladder with the labels of the two
additional points. Hence some $A\in\mathcal F$ satisfies $A\subseteq B_x$
for every $x\in K$.

*Choices for a fixed finite union.* Partition a sequence of
[$k$-covers](../../properties/k-rothberger.md) into infinitely many
infinite subsequences $(\mathcal U_{i,n})_{n\in\mathbb N}$ indexed by
$i\in\mathbb N$. Fix $i$ and a finite $s\subseteq\omega_1$.
Put $H_s=\bigcup_{\alpha\in s} K_\alpha$. Let $P_n$ consist of the
finite $t\subseteq\mathbb N$ for which some $U\in\mathcal U_{i,n}$
contains $H_s$ and $[t]\setminus U$ is countable.

For each $x$ take a member $U$ containing the compact set
$H_s\cup\{x\}$. If $[t]\setminus U$ were uncountable for all
$t\subseteq B_x$ finite, an infinite ladder in the complement of $U$
would have endpoint $x$, contradicting openness. Thus $B_x$ contains
some $t\in P_n$. Since every filter member occurs, the selection
property of the filter gives $t_n\in P_n$ such that every filter
member contains some $t_n$. Choose corresponding sets
$U_{i,s,n}\in\mathcal U_{i,n}$ and put
$$
D_{i,s}=\bigcup_n([t_n]\setminus U_{i,s,n}).
$$
This set is countable. For every $A\in\mathcal F$ some $U_{i,s,n}$
contains all $x\notin D_{i,s}$ with $A\subseteq B_x$.

*Combining the choices.* Make these choices for every $i,s$.
For each $\beta<\omega_1$ choose a countable ordinal $f(\beta)$
strictly bounding all points of all $D_{i,s}$ with $s\subseteq\beta+1$.
There are only countably many such pairs $i,s$. Take a nonzero
countable limit $\delta$ with $f[\delta]\subseteq\delta$ and
$L_\delta=\emptyset$. Then $D_{i,s}\subseteq\delta$ whenever
$s\subseteq\delta$. Enumerate all finite subsets of $\delta$ as
$(s_i)_{i\in\mathbb N}$ and select $U_{i,s_i,n}$ for each $i,n$.

Given compact $K$, choose $i$ such that $K\cap\delta\subseteq H_{s_i}$.
Choose $A\in\mathcal F$ contained in every label on $K$. Some
$U_{i,s_i,n}$ contains $K\setminus D_{i,s_i}$, and it also contains
$H_{s_i}$, hence all of $K$. $\blacksquare$
