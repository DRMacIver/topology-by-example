---
name: A strategy for finite sets over a compact space up to countable sets
kind: general
concerns:
  properties: [strategically-k-menger, omega-menger, strategically-menger]
status: lean
lean: TopologyByExample.CountableErrors.strategies
---
## Statement

Let $K$ be a compact space and $Z$ a nonempty space. Let $\pi\colon Z\to K$ and $s\colon K\to Z$ be maps with
$\pi\circ s=\operatorname{id}$. Suppose that for every open $W\subseteq Z$ and every $y\in K$ with $s(y)\in W$ there are
an open neighbourhood $V$ of $y$ and a countable set $C\subseteq Z$ with $s(y)\notin C$ such that every $x\in Z$ with
$\pi(x)\in V$, $x\notin C$ and $s(\pi(x))\notin C$ belongs to $W$.

1. Consider the following game. In round $n$ the first player presents a family $\mathcal V_n$ of open subsets of $Z$
   such that every finite subset of $Z$ lies in a member of $\mathcal V_n$. The second player selects finitely many
   members of $\mathcal V_n$. She has a strategy such that every finite subset of $Z$ lies in a set selected in round
   $n$ for all but finitely many $n$.
2. If all compact subsets of $Z$ are finite, then $Z$ is
   [strategically $k$-Menger](../properties/strategically-k-menger.md).

## Proof

*Claim: finitely many members suffice for tuples outside a countable set.* Let $\mathcal V$ be a family of open sets such
that every finite set lies in a member. Let $E\subseteq Z$ be finite and $l\in\mathbb N$. We show that there are a finite
$\mathcal T\subseteq\mathcal V$ and a countable $C\subseteq Z$ with the following property. If $x_1,\dots,x_l\in Z$ satisfy
$x_i\notin C$ and $s(\pi(x_i))\in E\cup(Z\setminus C)$ for all $i$, then $E\cup\{x_1,\dots,x_l\}$ lies in a member of
$\mathcal T$.

For $p=(p_1,\dots,p_l)\in K^l$ choose $W_p\in\mathcal V$ containing $E$ and all $s(p_i)$. For each $y\in K$ with
$s(y)\in W_p$ choose $V_p(y)$ and $C_p(y)$ for the open set $W_p$ and $y$ as in the hypothesis. Since $K^l$ is compact,
there is a finite $P\subseteq K^l$ such that the sets $\prod_iV_p(p_i)$ with $p\in P$ cover $K^l$. Let
$\mathcal T=\{W_p:p\in P\}$. Let $C$ be the union of the sets $C_p(p_i)$ with $p\in P$ and $i\le l$ and the sets
$C_p(\pi(e))$ with $p\in P$, $e\in E$ and $s(\pi(e))\in E$.

Let $x_1,\dots,x_l$ be as above, and choose $p\in P$ with $\pi(x_i)\in V_p(p_i)$ for all $i$. We show that
$x_i\in W_p$. If $s(\pi(x_i))\notin C$, then this follows from the choice of $V_p(p_i)$ and $C_p(p_i)$. Otherwise
$e=s(\pi(x_i))$ belongs to $E$. For $y=\pi(x_i)$ we have $y=\pi(e)$ and $s(y)=e\in W_p$. Moreover $y\in V_p(y)$,
$x_i\notin C_p(y)$ and $s(y)\notin C_p(y)$. So $x_i\in W_p$. This proves the claim.

*Part 1.* During the game the second player builds finite sets $A_0\subseteq A_1\subseteq\cdots$ of points of $Z$,
beginning with $A_0=\varnothing$. In round $n$ she applies the claim to $\mathcal V_n$, to every $E\subseteq A_n$ and to
every $l\le n$, and selects the members of the resulting finitely many families $\mathcal T$. She also lists the
resulting countable sets $C$. The set $A_{n+1}$ consists of $A_n$ and the first $n+1$ terms of all the lists made so far.
Let $A=\bigcup_nA_n$. Then $A$ contains all the countable sets $C$ that occur.

Let $F\subseteq Z$ be finite. The set $E=(F\cup s(\pi(F)))\cap A$ lies in $A_n$ for all large $n$. Let $x_1,\dots,x_l$ be
the points of $F\setminus A$. If $n\ge l$ and $E\subseteq A_n$, let $\mathcal T$ and $C$ belong to $\mathcal V_n$, $E$
and $l$. As $C\subseteq A$, we have $x_i\notin C$, and if $s(\pi(x_i))\in C$, then $s(\pi(x_i))\in E$. So
$E\cup\{x_1,\dots,x_l\}\supseteq F$ lies in a member of $\mathcal T$, which was selected in round $n$.

*Part 2.* A $k$-cover of $Z$ is a family of proper open sets, and every finite set lies in one of them. So the second player
can use the strategy from part 1. As the compact sets are finite, each of them lies in a selected set, and the selected sets form a $k$-cover. $\blacksquare$
