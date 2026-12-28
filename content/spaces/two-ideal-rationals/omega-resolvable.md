---
value: false
status: lean
lean: TopologyByExample.TwoIdealRationals.not_omega
---
Write $I=\mathcal M_0$, $J=\mathcal M_1$. Every dense set $D$ in
the refinement satisfies $U\cap D\notin I\cap J$ for every nonempty
ordinary open $U$. Indeed, otherwise one could delete $U\cap D$ from
$U$ and obtain a basic open set disjoint from $D$, still nonempty by
codensity.

Suppose $A,B,C$ are three pairwise disjoint dense sets. Taking
$U=\mathbb Q$ and interchanging the ideals if necessary, we have
$A\notin I$. By maximality, some nonempty ordinary open $U$ has
$U\setminus A\in I$. Indeed, adjoining $A$ to $I$ generates an ideal
containing a nonempty ordinary open set, covered by $A$ and some
member of $I$.

Now $U\cap B\in I$, so $U\cap B\notin J$. Maximality of $J$ gives
a nonempty ordinary open $V$ with $V\setminus(U\cap B)\in J$.
Thus $W=U\cap V$ is nonempty by codensity of $J$. Yet $W\cap C$ lies
in both ideals, being contained in $U\setminus A$ and in
$V\setminus(U\cap B)$. This is impossible. $\blacksquare$
