---
value: true
status: lean
lean: (TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_omegaGamma TopologyByExample.OrdinalThreshold.omegaGamma)
---
Let $\mathcal U$ be an open ω-cover. We find members $V_n$ of $\mathcal U$ such that each point lies in
$V_n$ for all sufficiently large $n$. No set equals $V_n$ for infinitely many $n$, since it would contain every point,
and the members of $\mathcal U$ are proper. So the sets $V_n$ form an infinite family, and each point lies in all but
finitely many of them. Every open ω-cover therefore contains a γ-cover, and the space
[has the groupable ω-subcover property](../../theorems/gamma-subcovers-imply-omega-choose-groupable.md).

*A closed bound.* For each finite set $D$ of points and $m\in\mathbb N$ choose $U(D,m)\in\mathcal U$ containing
$D\cup\{p_m\}$, and $\alpha(D,m)$ with $A(\alpha(D,m),m)\subseteq U(D,m)$. Let $g(D)<\omega_1$ be an
[upper bound](../omega-one/results/countable-sets-bounded.md) of the countable set
$\{\alpha(D,m):m\in\mathbb N\}$. For $a<\omega_1$ there are countably many finite subsets $D$ of
$\{p_m:m\in\mathbb N\}\cup\{x_\beta:\beta\le a\}$, so some $c(a)>a$ exceeds $g(D)$ for all of them. Put
$a_0=0$, $a_{k+1}=c(a_k)$ and $b=\sup_k a_k$. Then $g(D)<b$ for every finite subset $D$ of
$$
E=\{p_m:m\in\mathbb N\}\cup\{x_\beta:\beta<b\}.
$$

*The selection.* Enumerate $E$ as $y_0,y_1,\dots$ and put $D_n=\{y_i:i<n\}$,
$m_n=\max(n,e_b(g(D_n)))$ and $V_n=U(D_n,m_n)$. The point $y_i$ lies in $V_n$ for $n>i$. The point $x_b$ lies in
every $V_n$, since $\alpha(D_n,m_n)\le g(D_n)<b$ and $e_b(g(D_n))\le m_n$. Let $\beta>b$. Then
$\alpha(D_n,m_n)\le b<\beta$, so $x_\beta\in V_n$ whenever $n\ge e_\beta(b)$. This covers all points.
$\blacksquare$
