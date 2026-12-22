---
name: Existence of the graphs
order: 1
status: lean
lean: TopologyByExample.CellLadders.exists_system
---
## Statement

Under [diamond](../../../axioms/diamond.md) there are selectors $g_\alpha$ and functions $h_\alpha:\mathbb N\to\mathbb
N$ for $\alpha<\omega_1$ satisfying conditions 1–3 of the [definition](../index.md).

## Proof

A set $v\subseteq\mathbb N^3$ is *thin* if there are $s,l\in\mathbb N$ such that $|v\cap C_{k,i}|\le s$ whenever $i\le
k$ and $k\ge l$. It is *$1$-thin* if this holds with $s=1$ and $l=0$. Finite unions of thin sets are thin. The graphs
$A_\alpha$ are $1$-thin.

*Good families.* Let $\mathcal S$ be a family of subsets of $\mathbb N^3$, let $K\subseteq\mathbb N^3$ and
$s\in\mathbb N$. Say that $\mathcal S$ is $(s,0)$-*good* for $K$ if some member of $\mathcal S$ is disjoint from $K$.
Say that $\mathcal S$ is $(s,r+1)$-good for $K$ if for every selector $g$ there are sets $P_k\subseteq C_{k,g(k)}$
with more than $s$ elements such that $\mathcal S$ is $(s,r)$-good for $K\cup\bigcup_kP_k$. By induction on $r$, goodness for $K$ is preserved when $\mathcal S$ is enlarged,
when $s$ is decreased, and when $K$ is replaced by a set $L$ with $L\cap\bigcup\mathcal S\subseteq K$. An $(s,r)$-good family for $K$ is also $(s,r')$-good for $K$ for all $r'\le r$.

*Prescribed data.* Diamond implies the [continuum hypothesis](../../../theorems/diamond-implies-ch.md). Enumerate as
$(g_\alpha,v_\alpha,K_\alpha)_{\alpha<\omega_1}$ all triples of a selector and two subsets of $\mathbb N^3$. Each
selector occurs as $g_\alpha$ for infinitely many $\alpha$, as $v_\alpha$ varies. For each $\alpha$ fix an increasing
sequence $(F^\alpha_n)$ of finite sets with union $\alpha$. There are $\aleph_1$ finite families of subsets of
$\mathbb N^3$. By diamond there are finite families $\mathcal S^\alpha_n$ such that, for every assignment of a finite
family $\mathcal T(n,F)$ to each $n\in\mathbb N$ and finite $F\subseteq\omega_1$, some $\alpha$ satisfies $\mathcal
S^\alpha_n=\mathcal T(n,F^\alpha_n)$ for all $n$. To see this, fix a diamond sequence $(G_\alpha)$ and an injection
from the triples $(n,F,\mathcal T)$ to $\omega_1$, and call its values codes. Let $\mathcal S^\alpha_n$ be the family
$\mathcal T$ such that the code of $(n,F^\alpha_n,\mathcal T)$ lies in $G_\alpha$, if there is exactly one, and
$\varnothing$ otherwise. Given an assignment, let $Z$ be the set of codes of the triples $(n,F,\mathcal T(n,F))$. The
limit ordinals $\alpha>0$ such that these codes lie below $\alpha$ for all $n$ and all finite $F\subseteq\alpha$ form
a closed unbounded set. So $G_\alpha=Z\cap\alpha$ for one of them, and this $\alpha$ is as required.

*Recursion.* We choose $h_\beta$ and $1$-thin sets $D_\beta\subseteq K_\beta$ by recursion on $\beta<\omega_1$. For
$\alpha\le\beta$ say that $\alpha$ is *active at* $\beta$ if all members of all $\mathcal S^\alpha_n$ are thin and for
all finite $F\subseteq\beta$ and $E\subseteq\mathbb N^3$ and all $r\in\mathbb N$ there is an $n$ such that $\mathcal
S^\alpha_n$ is $(r,r)$-good for $A(F)\cup E$. We arrange the following.

* (a) $D_\beta\cap A_\alpha$ is finite for all $\alpha,\beta$, and $A_\alpha\cap A_\beta$ is finite for
  $\alpha\ne\beta$.
* (b) If $K_\beta$ meets every block in a finite set and $K_\beta\setminus A(F)$ is infinite for every finite
  $F\subseteq\beta$, then $D_\beta$ is infinite.
* (c) If for every $s$ there are infinitely many $k$ with $|v_\beta\cap C_{k,g_\beta(k)}|>s$, then $v_\beta\cap
  A_\beta$ is infinite.
* (d) If $\alpha$ is active at $\beta$, $F\subseteq\beta$ and $E\subseteq\mathbb N^3$ are finite and $r\in\mathbb N$,
  then there is an $n$ such that $\mathcal S^\alpha_n$ is $(r,r)$-good for $A(F)\cup E\cup A_\beta$.

*The set $D_\beta$.* Under the hypothesis of (b), each $K_\beta\setminus A(F^\beta_n)$ is infinite and so has points
in arbitrarily late blocks. Choose $x_n\in K_\beta\setminus A(F^\beta_n)$ in strictly increasing blocks and let
$D_\beta$ be the set of these points. It is $1$-thin, and it meets $A_\alpha$ in a finite set for every
$\alpha<\beta$. In the other case let $D_\beta=\varnothing$.

*The function $h_\beta$.* We define $h_\beta$ on longer and longer initial segments of $\mathbb N$. After finitely
many steps we have $h_\beta$ on $\{0,\dots,l-1\}$, and a set $u$ and $s\in\mathbb N$ with $|u\cap C_{k,i}|\le s$ for
$i\le k$ and $k\ge l$. We demand that $(k,g_\beta(k),h_\beta(k))\notin u$ for all $k\ge l$. We start with $l=s=0$ and
$u=\varnothing$. In one step we treat one set, which is either $D_\alpha$ for some $\alpha\le\beta$ or
$A_\alpha$ for some $\alpha<\beta$, and one of the requirements $(\alpha,F,E,r)$ from (d) with $\alpha$ active at $\beta$. There are
countably many of each, and we arrange that each is treated at some step. If no $\alpha\le\beta$ is active at $\beta$,
omit $\mathcal S^\alpha_n$ below and take $P_k=C_{k,g_\beta(k)}$.

Let $a$ be the finite set of points already chosen, and let $t=\max(r,s)$. Since $\alpha$ is active at $\beta$, there
is an $n$ such that $\mathcal S^\alpha_n$ is $(t+1,t+1)$-good for $A(F)\cup E\cup a$. Applied to the selector
$g_\beta$ this gives sets $P_k\subseteq C_{k,g_\beta(k)}$ with more than $t+1$ elements such that $\mathcal
S^\alpha_n$ is $(t+1,t)$-good for $A(F)\cup E\cup a\cup\bigcup_kP_k$. Let $u'$ be the union of $u$, the treated set
and the members of $\mathcal S^\alpha_n$. It is thin, so there are $s'$ and $l'\ge l$ with $|u'\cap C_{k,i}|\le s'$
for $i\le k$ and $k\ge l'$. For $l\le k<l'$ choose the point of $A_\beta$ in $P_k\setminus u$, which is possible
because $|P_k|>s$. If the hypothesis of (c) holds, some $k'\ge l'$ satisfies $|v_\beta\cap C_{k',g_\beta(k')}|>s'$.
Then choose the point of $A_\beta$ in this cell in $v_\beta\setminus u'$. For the remaining $k$ with $l'\le k\le k'$
choose points outside $u'$. If the hypothesis of (c) fails, let $k'=l'$ and choose the point of $A_\beta$ in block
$k'$ outside $u'$. Replace $u,s,l$ by $u',s',k'+1$.

In the end $A_\beta$ has only finitely many points in each treated set. Together with the choice of $D_\beta$ this
gives (a) for the pairs of indices up to $\beta$. If the hypothesis of (c) holds, every step puts a point of $A_\beta$
in a new block into $v_\beta$, which gives (c). For (d), let $(\alpha,F,E,r)$ be treated at the step described. The
points of $A_\beta$ in $\bigcup\mathcal S^\alpha_n$ lie in $a\cup\bigcup_kP_k$. Hence $\mathcal S^\alpha_n$ is
$(r,r)$-good for $A(F)\cup E\cup A_\beta$.

*Activity persists.* If $\alpha$ is active at $\alpha$, it is active at every $\beta\ge\alpha$. This is shown by
induction on $\beta$. For $F=\varnothing$ use that $\alpha$ is active at $\alpha$. Let $F\subseteq\beta$ be a nonempty
finite set with largest element $\delta$. If $\delta<\alpha$, use that $\alpha$ is active at $\alpha$. Otherwise
$\alpha\le\delta<\beta$, so $\alpha$ is active at $\delta$ by the induction hypothesis, and (d) at $\delta$ with
$F\setminus\{\delta\}$ gives the claim.

*Conditions 1 and 2.* Condition 1 is clear. Let $K$ be as in condition 2. If $K$ meets some block in an infinite set,
this intersection meets each $A_\alpha$ in at most one point. Otherwise let $K=K_\beta$. By (b) the set $D_\beta$ is
infinite, and by (a) it meets each $A_\alpha$ in a finite set.

*Orthogonal sets are thin.* Suppose that $v\cap A_\alpha$ is finite for every $\alpha$ but $v$ is not thin. Then there
are $k_0<k_1<\cdots$ and $i_n\le k_n$ with $|v\cap C_{k_n,i_n}|>n$. Let $g$ be a selector with $g(k_n)=i_n$ for all
$n$, and let $(g,v)=(g_\beta,v_\beta)$. By (c) the set $v\cap A_\beta$ is infinite, a contradiction.

*Condition 3.* Let $\mathcal V_n$ be as in condition 3. Their members are thin. We claim that for all $n,r,s$ and all
finite $F\subseteq\omega_1$ and $E\subseteq\mathbb N^3$ some finite $\mathcal T\subseteq\mathcal V_n$ is $(s,r)$-good
for $A(F)\cup E$. For $r=0$ this is the hypothesis. Suppose that it holds for $r$, and let $g$ be a selector. Choose
$G\subseteq\omega_1$ with $s+1$ elements and $g_\alpha=g$ for $\alpha\in G$. By (a) there is an $l$ such that $A(G)$
has $s+1$ points in $C_{k,g(k)}$ for every $k\ge l$. Let $P_k=A(G)\cap C_{k,g(k)}$ for $k\ge l$, and let $P_k$ consist
of $s+1$ points of $C_{k,g(k)}$ for $k<l$. Then $A(F)\cup E\cup\bigcup_kP_k\subseteq A(F\cup G)\cup E'$ for a finite
set $E'$. By the induction hypothesis for $F\cup G$ and $E'$, some finite $\mathcal T_g\subseteq\mathcal V_n$ is
$(s,r)$-good for $A(F\cup G)\cup E'$, and hence for $A(F)\cup E\cup\bigcup_kP_k$.

As $\bigcup\mathcal T_g$ is thin, there is an $l_g$ such that $C_{k,i}\setminus\bigcup\mathcal T_g$ is infinite for
all $k\ge l_g$ and $i\le k$. Let $g'$ be a selector that agrees with $g$ on $\{0,\dots,l_g-1\}$. These $g'$ form a
neighbourhood of $g$ in the space of selectors. Let $P'_k=P_k$ for $k<l_g$ and
$P'_k=C_{k,g'(k)}\setminus\bigcup\mathcal T_g$ for $k\ge l_g$. Then $\mathcal T_g$ is $(s,r)$-good for $A(F)\cup
E\cup\bigcup_kP'_k$, because this set has no new points in $\bigcup\mathcal T_g$. The selectors form a compact
subspace of $\mathbb N^{\mathbb N}$, namely a product of finite sets. Hence finitely many of these neighbourhoods of
selectors $g$ cover it. The union of the corresponding families $\mathcal T_g$ is $(s,r+1)$-good for $A(F)\cup E$.
This proves the claim.

Let $E_0\subseteq E_1\subseteq\cdots$ be finite sets with union $\mathbb N^3$. For $n\in\mathbb N$ and finite
$F\subseteq\omega_1$ let $\mathcal T(n,F)\subseteq\mathcal V_n$ be a finite family that is $(n,n)$-good for $A(F)\cup
E_n$. Take $\alpha$ with $\mathcal S^\alpha_n=\mathcal T(n,F^\alpha_n)$ for all $n$. Then $\alpha$ is active at
$\alpha$: given $F\subseteq\alpha$, $E$ and $r$, use an $n\ge r$ with $F\subseteq F^\alpha_n$ and $E\subseteq E_n$. So
$\alpha$ is active at every $\beta\ge\alpha$. Given finite sets $F\subseteq\omega_1$ and $E$, choose $\beta\ge\alpha$
with $F\subseteq\beta$. Activity at $\beta$ with $r=0$ gives a member of some $\mathcal S^\alpha_n$ that is disjoint
from $A(F)\cup E$. Thus $\mathcal S_n=\mathcal S^\alpha_n$ is as required. $\blacksquare$
