---
name: Separation axioms for Knaster–Kuratowski bouquets
kind: transfer
operator: knaster-bouquet
clauses:
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.normal, result.normal]
  - [~result.normal, arg1.normal]
  - [~arg1.perfectly-normal, result.perfectly-normal]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.not_regularSpace_of_not
lean_proof: "⟨fun _ ↦ inferInstance, fun _ ↦ by_contra fun h ↦ TopologyByExample.KnasterDowkerBouquet.not_regularSpace_of_not h inferInstance, fun _ ↦ inferInstance, fun _ ↦ by_contra fun h ↦ TopologyByExample.KnasterDowkerBouquet.not_completelyRegularSpace_of_not h inferInstance, fun _ ↦ inferInstance, fun _ ↦ by_contra fun h ↦ TopologyByExample.KnasterDowkerBouquet.not_functionallyHausdorffSpace_of_not h inferInstance, fun _ ↦ inferInstance, fun _ ↦ by_contra fun h ↦ TopologyByExample.KnasterDowkerBouquet.not_t25Space_of_not h inferInstance, fun _ ↦ inferInstance, fun _ ↦ by_contra fun h ↦ TopologyByExample.KnasterDowkerBouquet.not_normalSpace_of_not h inferInstance, fun _ ↦ TopologyByExample.KnasterDowkerBouquet.perfectlyNormalSpace⟩"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) $B_K(X)$ is
[regular](../properties/regular.md), [completely regular](../properties/completely-regular.md),
[functionally Hausdorff](../properties/functionally-hausdorff.md),
[Urysohn](../properties/urysohn.md) or [normal](../properties/normal.md) if and only if $X$ has the
same property. If $X$ is [perfectly normal](../properties/perfectly-normal.md), so is $B_K(X)$.

## Proof

The space $X$ is a closed subspace of $B=B_K(X)$, and all five properties pass to closed subspaces.
This proves the "only if" parts.

*Notation.* Let $K$ be the fan with apex $p$ and chosen foot $b$, let $P=K\setminus\{p,b\}$ and
$\delta=d(p,b)$, and let $a$ be the apex of $B$. Sending $a$ to $p$, all of $X$ to $b$ and $(x,z)$
to $z$ defines a continuous map $\kappa\colon B\to K$. Sending $x$ and $(x,z)$ to $x$ defines a
continuous map $\rho\colon B\setminus\{a\}\to X$. For $V$ open in $X$ and $0<r<\delta$ write
$$
N(V,r)=\{w\ne a:\rho(w)\in V,\ d(\kappa(w),b)<r\},
$$
which is a basic neighbourhood of the points of $V$. If $F\subseteq X$ is closed and $r<\delta$,
then $\overline N(F,r)=\{w\ne a:\rho(w)\in F,\ d(\kappa(w),b)\le r\}$ is closed in $B$, because it
is closed in $B\setminus\{a\}$ and misses a neighbourhood of $a$. A closed subset $C$ of $K$
contained in $P$ gives a closed set $\{x\}\times C$ of $B$, since $C$ has positive distance from $p$
and from $b$.

*Regularity.* The closed sets $\kappa^{-1}\{z:d(z,p)\le r\}$ form a neighbourhood base at $a$. The
sets $\{x\}\times C$, with $C\subseteq P$ a closed ball of $K$ about $z$, form one at $(x,z)$. A
neighbourhood $N(V,r)$ of $x\in X$ contains $\overline N(F,r/2)$, where $F\subseteq V$ is a closed
neighbourhood of $x$ in $X$.

*Complete regularity.* At $a$ use the functions $w\mapsto\min(1,d(\kappa(w),p)/r)$. At $(x,z)$ use a
continuous function on $K$ supported in a closed ball $C\subseteq P$, transferred to $\{x\}\times C$
and extended by zero. Given $x\in V$ and $r<\delta$, choose a continuous $f\colon X\to[0,1]$ with
$f(x)=1$ and $f=0$ off $V$. The function
$$
g(w)=f(\rho(w))\,\max\bigl(0,1-d(\kappa(w),b)/r\bigr)\quad(w\ne a),\qquad g(a)=0,
$$
is continuous, since it vanishes near $a$. It equals $1$ at $x$ and $0$ off $N(V,r)$.

*Functionally Hausdorff and Urysohn.* Two points with different images under $\kappa$ are separated
by a continuous real function on the metric space $K$, and hence also by closed neighbourhoods with
no common point. Two distinct points with the same image are both in $X$, or have the form $(x,z)$
and $(y,z)$ with $x\ne y$. In the second case a function supported in $\{x\}\times C$ separates
them, and so do the closed neighbourhoods $\{x\}\times C$ and $\{y\}\times C$. For $x\ne y$ in $X$,
a continuous $f\colon X\to[0,1]$ with $f(x)=1$ and $f(y)=0$ gives a function $g$ as above separating
them, and disjoint closed neighbourhoods $F\ni x$ and $G\ni y$ give the disjoint closed
neighbourhoods $\overline N(F,\delta/2)$ and $\overline N(G,\delta/2)$.

*Normality.* Let $E$ and $F$ be disjoint closed subsets of $B$. By normality of $X$ choose open sets
$U_E\supseteq E\cap X$ and $U_F\supseteq F\cap X$ in $X$ with disjoint closures, the closure of
$U_E$ missing $F$ and that of $U_F$ missing $E$. For $x\in E\cap X$ choose an open $V_x\ni x$ inside
$U_E$ and $0<r_x<\delta/3$ with $N(V_x,r_x)\cap F=\varnothing$, and let $O_E$ be the union of the
sets $N(V_x,r_x/2)$. We claim that $\overline{O_E}\cap F=\varnothing$. A point of $\overline{O_E}$
in $X$ lies in $\overline{U_E}$, and $a\notin\overline{O_E}$. If $(y,z)\in\overline{O_E}$, let $s$
be the supremum of the $r_x$ with $y\in V_x$. The petal of $y$ is open, so $s>0$ and $0<d(z,b)\le
s/2<s$. Thus $(y,z)\in N(V_x,r_x)$ for some $x$, and $(y,z)\notin F$. Define $O_F$ in the same way.
If $a\in E$, also add to $O_E$ a set $\{w:d(\kappa(w),p)<t\}$ with $t<\delta/3$ whose closure misses
$F$, and treat $F$ likewise if $a\in F$. The closures of $O_E$ and $O_F$ are then disjoint, those of
the parts near $X$ being separated by the closures of $U_E$ and $U_F$, and those near $a$ and near
$X$ by their distances from $b$.

Let $Q=B\setminus(X\cup\{a\})$, a topological sum of copies of the metrizable space $P$. The sets
$(E\cup\overline{O_E})\cap Q$ and $(F\cup\overline{O_F})\cap Q$ are disjoint and closed in $Q$, so
they lie in disjoint open subsets $G_E$ and $G_F$ of $Q$. Then $O_E\cup G_E$ and $O_F\cup G_F$ are
disjoint open sets containing $E$ and $F$.

*Perfect normality.* It remains to write a closed set $F\subseteq B$ as a $G_\delta$ set. Choose
decreasing open sets $U_n$ in $X$ with intersection $F\cap X$, and decreasing open sets $O_n$ in the
metrizable space $Q$ with intersection $F\cap Q$. For $n$ with $1/n<\delta$ let $W_n$ be the union
of $N(U_n,1/n)$, $O_n$ and, if $a\in F$, the set $\{w:d(\kappa(w),p)<1/n\}$. These are open sets
containing $F$. A point of $Q$ in all $W_n$ lies in $O_n$ for all large $n$, so it belongs to $F$.
The same is clear for points of $X$ and for $a$. Thus $F=\bigcap_n W_n$. $\blacksquare$
