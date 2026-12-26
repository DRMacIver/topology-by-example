---
name: Increasing sequences through open sets in a coherent Scott dcpo
kind: general
concerns:
  properties: [coherent, core-compact, scott, d-space]
status: lean
lean: TopologyByExample.CoherentScott.exists_chain
references:
  - {source: he-zhang-2026-scott, locator: "Lemma 4.1 and the proof of Theorem 3.2, Claims 1 and 2"}
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[core-compact](../properties/core-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md). Write $V\ll U$ if $V\subseteq U$
and every open cover of $U$ has a finite subfamily covering $V$.

Suppose the open sets $U_0,U_1,\ldots$ satisfy $U_{i+1}\ll U_i$ and a
lower set $A$ meets each $U_i$. There are points
$$
d_0\le d_1\le\cdots,\qquad d_i\in A\cap U_i.
$$
Their supremum belongs to $\overline A\cap\bigcap_i U_i$. In particular,
if $A$ is closed then it meets the intersection.

## Proof

Use the specialisation order $x\le y$ if $x\in\overline{\{y\}}$.
Open sets are upper sets.

**Finite choices.** Suppose $V\ll U$ with $U$ open. Every sequence
$(x_n)$ in $V$ has a subsequence with a common lower bound in $U$.
Otherwise the sets
$$
O_k=\{x\in U:x\not\le x_n\text{ for every }n\ge k\}
$$
increase to $U$. They are Scott open. Indeed, if a directed set has
supremum in $O_k$, take a member $x$ in $U$. Only finitely many $n\ge k$
satisfy $x\le x_n$. For each such $n$ some member of the directed set is
not below $x_n$. A common upper bound in the directed set of these
finitely many members and $x$ belongs to $O_k$. Thus some $O_k$ contains
$V$, contradicting $x_k\in V$.

It follows that each $S\subseteq A\cap V$ has a finite subset $F(S)$
such that each $x\in S$ shares a lower bound in $A\cap U$ with some
$r\in F(S)$. Otherwise choose a sequence in $S$, each term sharing
no lower bound in $U$ with any earlier term. Any such lower bound
would automatically belong to $A$.

**Arranging the choices.** By interpolation in a core-compact space,
choose open sets
$$
U_{i+1}=V_{i,0}\ll V_{i,1}\ll V_{i,2}\ll\cdots\ll W_i\ll U_i.
$$
First interpolate $W_i$ between $U_{i+1}$ and $U_i$, then interpolate
repeatedly between the last $V_{i,k}$ and $W_i$. Write $F_{i,k}$ for
the preceding finite choice with $V=V_{i,k}$ and $U=V_{i,k+1}$.

We shall choose $r_{i,k}\in A\cap V_{i,k}$ satisfying
$$
r_{i,k+1}\le r_{i,k},\qquad r_{i,k+1}\le r_{i+1,k}.
$$
To give each position only finitely many possibilities, fix
$p_i\in A\cap V_{i,0}$ and put
$R_{i,0}=\{p_i\}\cup F_{i,0}(A\cap V_{i,0})$. Let $R_{i,k+1}$ consist of
$p_i$ and the union, over $a\in R_{i,k}$ and $b\in R_{i+1,k}$, of
$$
F_{i,k+1}(A\cap V_{i,k+1}\cap\downarrow a\cap\downarrow b).
$$
Every $R_{i,k}$ is finite and nonempty.

For $0\le i,k\le N$ start with the last column $r_{N,k}=p_N$.
Having constructed column $i+1$, put $x=r_{i+1,N}$. Then
$x\in A\cap V_{i,0}$ and $x\le r_{i+1,k}$ for every $k\le N$.
Choose $r_{i,0}\in R_{i,0}$ sharing a lower bound $w_0\in A\cap V_{i,1}$
with $x$. Given $w_k\in A\cap V_{i,k+1}$ below both $r_{i,k}$ and $x$,
it lies in the set used in the last display for
$a=r_{i,k}$ and $b=r_{i+1,k}$. Choose the corresponding representative
$r_{i,k+1}$ and its common lower bound $w_{k+1}$ with $w_k$ in
$A\cap V_{i,k+2}$. This proves both inequalities and continues the
construction.

Each inequality involves only finitely many positions. It defines a
closed condition on the compact product of the finite discrete $R_{i,k}$.
The finite squares therefore give a simultaneous choice for all $i,k$.

**Taking bounds.** Each decreasing column has a lower bound in $U_i$
by the subsequence assertion applied to $W_i\ll U_i$. Its set of
lower bounds is directed. Indeed, if $a,b$ are two lower bounds,
$\uparrow a\cap\uparrow b$ is compact by coherence. Inside it the
closed sets $\downarrow r_{i,k}$ are nested and nonempty, so they
have a common point. This is a lower bound above $a$ and $b$.

Directed completeness now gives a greatest lower bound $d_i$ of each
column. It lies in $U_i$ since this set is upper, and in $A$ since
$A$ is lower. The second inequality puts $d_i$ below every entry of
column $i+1$, so $d_i\le d_{i+1}$. The supremum of this increasing
sequence belongs to its closure by the $d$-space property and to every
$U_i$ by upperness. $\blacksquare$
