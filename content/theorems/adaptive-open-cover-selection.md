---
name: Selection from open covers depending on earlier choices
kind: general
concerns:
  properties: [menger, rothberger]
status: lean
lean: TopologyByExample.CoverGames.adaptive_selection
---
## Statement

Let $X$ be nonempty. For each state $s$ in a set $S$ let
$(A(s,j))_{j\in\mathbb N}$ be an open cover of $X$. Fix an initial
state $s_0$ and a function $T:S\times\mathbb N\to S$. At turn $n$
choose $j_n\in\mathbb N$ and pass to $s_{n+1}=T(s_n,j_n)$.

If $X$ is [Rothberger](../properties/rothberger.md), the choices can
be made so that $\bigcup_n A(s_n,j_n)=X$. The same holds if $X$ is
[Menger](../properties/menger.md) and each cover is increasing in $j$.

## Proof

In both cases $X$ is Menger. Starting with $E_0=\{s_0\}$, form
increasing finite sets of states by putting
$$E_{p+1}=E_p\cup\{T(s,j):s\in E_p,\ j\le p+1\}.$$
The open sets
$$V(p,q)=\bigcap_{s\in E_p}\bigcup_{j\le q} A(s,j)$$
decrease in $p$ and increase in $q$. For each $p$ they cover $X$
as $q$ varies, by finiteness of $E_p$.

We claim that some strictly increasing $g:\mathbb N\to\mathbb N$
makes each point belong to $V(g(n),g(n+1))$ for infinitely many $n$.
For each $N$ consider the open cover by the sets
$$\bigcap_{i=0}^{N} V(a_i,a_{i+1}),\qquad a_0=N.$$
Indeed, for any given point, choose successive $a_{i+1}$ to include
it in each factor. Partition $\mathbb N$ into infinitely many infinite
sets and apply the Menger property on each part. This selects finitely
many intersections at each $N$, with every point in selected
intersections for arbitrarily large $N$. For each selected intersection
fix its indices $a_i$. Choose $g$ strictly increasing with $g(N+1)$ at
least every selected endpoint $a_{N+1}$ at $N$.

Suppose $x$ misses $V(g(n),g(n+1))$ for all $n\ge m$. Choose a
selected intersection containing $x$ with $N\ge g(m)$. Starting from
$a_0\ge g(m)$, we have $a_{i+1}>g(m+i+1)$ whenever
$a_i\ge g(m+i)$, since otherwise
$V(a_i,a_{i+1})\subseteq V(g(m+i),g(m+i+1))$. Thus
$a_{N+1}>g(m+N+1)\ge g(N+1)$, a contradiction.

For increasing covers take $j_n=g(n+1)$. Then $s_n\in E_{g(n)}$
inductively, so the chosen sets contain the successive $V(g(n),g(n+1))$.

In the Rothberger case, let $\mathcal B_n$ consist of the intersections
$$\bigcap_{s\in E_{g(n)}} A(s,f(s)),\qquad f(s)\le g(n+1).$$
Their union is $V(g(n),g(n+1))$. At turn $k$ take the open cover by
intersections of members of $\mathcal B_n$ for $k+1$ distinct indices
$n$. This covers by the claim. Use the Rothberger property to select
one such intersection for each $k$, covering $X$. Assign each successive
intersection to one of its indices unused so far, possible since only
$k$ indices have been used. Keep the corresponding factor from that
family and fill unused families arbitrarily. The resulting choices
with functions $f_n$ still cover $X$. Taking $j_n=f_n(s_n)$ again gives
$s_n\in E_{g(n)}$, so $A(s_n,j_n)$ contains the chosen intersection
from $\mathcal B_n$. $\blacksquare$
