---
value: true
status: lean
lean: instance
---
Say that a set $A$ is *way below* an open set $U$ if $A\subseteq U$ and every cover of $U$ by open
sets has a finite subfamily covering $A$. A finite union of sets way below $U$ is way below $U$. We
show that every point $p$ of an open set $U$ lies in an open set way below $U$.

*Claim 1.* Let $U\subseteq X$ be open, let $M,N\subseteq H$ be open with $M$ way below $N$ in $H$,
and let $0<s<1$ and $s<b$ be such that $(h,y)\in U$ whenever $h\in N$ and $y<b$. Then $R(M,s)$ is
way below $U$. Indeed $R(M,s)\subseteq U$. Given an open cover of $U$, for each $h\in N$ the point
$(h,s)$ lies in a member $W_h$. The first condition gives an open $P_h\ni h$ of $H$ with
$(h',y)\in W_h$ whenever $h'\in P_h$ and $y\le s$. The sets $P_h$ cover $N$, so finitely many of
them cover $M$, and the corresponding members $W_h$ cover $R(M,s)$.

*Claim 2.* If $(h,t)\in U$, there are an open $M\ni h$ of $H$ and a number $s>t$ such that $R(M,s)$
is way below $U$. The first condition gives an open $N\ni h$ and $a>t$ with $(h',y)\in U$ for
$h'\in N$ and $y<a$. Put $b=\min(a,1)$ and $s=(t+b)/2$, so that $0<t<s<b\le 1$. As $H$ is
[core-compact](../coded-cylinder-space/core-compact.md), there is an open $M\ni h$ way below $N$.
Apply Claim 1.

*Claim 3.* If $z_{F,t}\in U$, the set $D=\{z_{G,t'}:G\subseteq F,\ t'\le t\}$ is way below $U$. By
the second condition, $D\subseteq U$. Given an open cover of $U$, for each of the finitely many
nonempty $G\subseteq F$ choose a member containing $z_{G,t}$. By the second condition it contains
every $z_{G,t'}$ with $t'\le t$. These finitely many members cover $D$.

Now let $p\in U$. If $p=(h,y)$, Claim 2 gives an open rectangle $R(M,s)\ni p$ way below $U$. If
$p=z_{F,t}$, then $(h,t)\in U$ for every $h\in F$ by the second condition. Claim 2 gives, for each
$h\in F$, an open $M_h\ni h$ and $s_h>t$ with $R(M_h,s_h)$ way below $U$. Put
$V=\bigcup_{h\in F}R(M_h,s_h)\cup D$. It is a finite union of sets way below $U$, so it is way
below $U$, and it contains $p$. It is open. The first condition holds because the rectangles are
open and $D$ contains no point $(h,y)$. For the second condition at $z_{G,t'}\in D$, every $h\in G$
gives $(h,t')\in R(M_h,s_h)$, since $t'\le t<s_h$. Every $z_{G',t''}$ with $G'\subseteq G$ and
$t''\le t'$ lies in $D$. $\blacksquare$
