---
name: Homeomorphisms have finitely many displacements
order: 2
status: lean
lean: TopologyByExample.RadialTopology.BooleanSum.finite_displacements
---
## Statement

Let $e$ be a homeomorphism of $X$. The set $\{e(x)+x:x\in X\}$ is finite.

## Proof

*Claim 1. Let $e$ be a homeomorphism of $X$, $y\in X$ and $j\in I$. Then $e(y+u_i)_j=e(y)_j$ for all but finitely many $i\in I$ with $y+u_i\in X$.* Otherwise there is a countably infinite set $A$ of indices $i$ with $y+u_i\in X$ for which this fails. By (C) in the
[definition](../index.md) there is a countable $D\subseteq I$ with $e(y+u_i)\in X_D$ for all $i\in A$. The set $F=\{x\in X_D:x_j\ne e(y)_j\}$ is closed in $X$. So $e^{-1}(F)$ is closed in $X$, and in particular in the product topology. It contains all $y+u_i$ with $i\in A$. Every
neighbourhood of $y$ in the product topology contains some of these points. So $y\in e^{-1}(F)$ and $e(y)\in F$, a contradiction.

*Claim 2 (mixed sums). Let $e:X\to X$ be injective and suppose that $\{e(x)+x:x\in X\}$ is infinite. There are distinct points $z_0,z_1,\dots$ of $X$ such that for every $v\in V$ and all but finitely many $n$ the element $e(z_n)+v$ is not one of the $z_m$, $m\in\mathbb N$.* Suppose that
$z_j$ has been chosen for $j<n$, and let $Q_n$ be the finite set of all $e(z_i)+z_j$ with $i,j<n$. Choose $z_n$ such that $e(z_n)+z_n\notin Q_n$ and, for all $j<n$, $e(z_n)+z_j\notin Q_n$ and $e(z_j)+z_n\notin Q_n$. This is possible: the last two conditions exclude finitely many points, since $e$ is
injective, and $e(x)+x$ takes infinitely many values on the remaining points. We have $z_n\ne z_m$ for $m<n$, since $e(z_m)+z_m\in Q_n$.

Let $v\in V$. If $e(z_n)+v=z_m$, then $v=e(z_n)+z_m$. So the claim holds if $v$ does not have the form $e(z_i)+z_j$. Suppose $v=e(z_i)+z_j$. If $n>\max(i,j)$ and $v=e(z_n)+z_m$, put $k=\max(n,m)$. Then $e(z_n)+z_m=e(z_i)+z_j\in Q_k$, contrary to the choice of $z_k$.

*Claim 3 (selection). Let $B\subseteq I$ be uncountable and $C\subseteq I$ with $|C|<|B|$. For $n\in\mathbb N$ and $i\in I$ let $E_n(i)\subseteq I$ be a finite set, and suppose that for all $n$ and $j$ there are only finitely many $i$ with $j\in E_n(i)$. Then there is an injective function
$a:\mathbb N\times B\to B\setminus C$ such that the sets $E_n(a(n,b))$ are pairwise disjoint and disjoint from $C$.* We may replace $E_n(i)$ by $E_n(i)\cup\{i\}$. Then the injectivity of $a$ and $a(n,b)\notin C$ follow from the other properties. Well-order $\mathbb N\times B$ such that every element has fewer than $|B|$
predecessors, and choose the values $a(n,b)$ by recursion. At the step $(n,b)$ let $A$ be the union of $C$ and of the sets that belong to the earlier values. This is a union of $C$ and of fewer than $|B|$ finite sets, so $|A|<|B|$. Hence there are fewer than $|B|$ elements $i$ such that $E_n(i)$ meets $A$, and we can choose $a(n,b)\in B$
outside this set.

*The set $F$.* Suppose now that $e$ is a homeomorphism for which $\{e(x)+x:x\in X\}$ is infinite. Let $z_n$ be as in Claim 2, and let $s_n=e(z_n)$. So $s=(s_n)$ is an injective sequence. Let $D\subseteq I$ be a countable set that contains the supports of all $z_n$ and $s_n$. For $i\in I\setminus D$ we have $s_n+u_i\ne0$, so $s_n+u_i\in X$. Let
$E_n(i)$ be the finite set of all $j\in I$ for which $e^{-1}(s_n+u_i)$ and $z_n$ have different $j$-th coordinates. For $i\in D$ let $E_n(i)=\varnothing$. By Claim 1 for $e^{-1}$ and $y=s_n$, each $j$ belongs to only finitely many of the sets $E_n(i)$, $i\in I$.

By (B1) we have $|D\cup P_s|<|B_s|$. Let $a$ be as in Claim 3 for $B=B_s$ and $C=D\cup P_s$. For $n\in\mathbb N$ and $b\in B_s$ let
$$
w(n,b)=e^{-1}(s_n+u_{a(n,b)}),\qquad F=X_D\cup\{w(n,b):n\in\mathbb N,\ b\in B_s\}.
$$
This set has the following properties.

- (i) $w(n,b)$ agrees with $z_n$ on $D\cup P_s$.
- (ii) For every $j\in I\setminus D$ there is at most one $x\in F$ with $x_j\ne0$. Indeed, $z_n$ vanishes at $j$, so $w(n,b)_j\ne0$ implies $j\in E_n(a(n,b))$, and these sets are pairwise disjoint.

*Claim 4. $F$ is closed in the product topology.* Let $x\in X\setminus F$. Then $x\notin X_D$, so $x_j\ne0$ for some $j\in I\setminus D$. By (ii) the neighbourhood $\{y\in X:y_j\ne0\}$ of $x$ contains at most one point of $F$. So some neighbourhood of $x$ does not meet $F$.

*Claim 5. $F$ has small traces.* Let $t$ be an injective sequence in $V$ and $c\in V$.

- *The case $t\ne s$ and $|B_t|\le|B_s|$.* By (B2) $B_t\subseteq P_s$. Let $i\in R_t(c,F)\setminus D$. The point $c+u_i\in F$ vanishes at $i$: this is clear if it belongs to $X_D$, and otherwise it follows from (i), since $z_n$ vanishes at $i$. So $c_i\ne0$. Hence $R_t(c,F)$ is contained in the union of $D$ and the support of $c$, and it is
  countable.
- *The case $|B_t|>|B_s|$.* We have $|R_t(c,F)|\le|F|\le|B_s|<|B_t|$.
- *The case $t=s$.* We show that $R_s(c,F)$ is countable if $c$ is not one of the $z_m$. By Claim 2 this holds for $c=s_n+v$, for all but finitely many $n$. First suppose that $c_j\ne0$ for some $j\notin D$. For $i\ne j$ the element $c+u_i$ is then nonzero at $j$. So by (ii) $R_s(c,F)$ has at most two elements. Now suppose that the support of
  $c$ is contained in $D$. Let $i\in R_s(c,F)\setminus D$. The point $c+u_i$ is nonzero at $i$, so it does not belong to $X_D$, and $c+u_i=w(m,b)$ for some $m$ and $b$. By (i) $c$ and $z_m$ agree on $D$. Both vanish outside $D$, so $c=z_m$. Hence $R_s(c,F)\subseteq D$ if $c$ is not one of the $z_m$.

*Conclusion.* By Claims 4 and 5 $F$ is closed in $X$, and so is $e(F)$. If $e(F)=X$, then $F=X$, which contradicts (X). So $e(F)$ has small traces. But $e(F)$ contains $s_n+u_{a(n,b)}$ for all $b\in B_s$. Since $a$ is injective with values in $B_s$, $|R_s(s_n,e(F))|=|B_s|$ for all $n$. This is a contradiction. $\blacksquare$
