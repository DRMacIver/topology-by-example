---
name: Closed shrinkings of increasing open covers in monotonically normal spaces
kind: general
concerns: {properties: [monotonically-normal, countably-metacompact]}
status: lean
lean: TopologyByExample.MonotonicallyNormalSpace.closed_shrinking
references:
  - {source: handbook-set-theoretic-topology, locator: "M. E. Rudin, Dowker spaces, Chapter 17, Theorem 2.3, pp. 766–767"}
---
## Statement

Let $G_0\subseteq G_1\subseteq\cdots$ be open sets covering a
[monotonically normal](../properties/monotonically-normal.md) space
$X$. There are closed sets $C_n\subseteq G_n$ covering $X$.

## Proof

Write $r(x)$ for the least $n$ with $x\in G_n$. We shall construct
open neighbourhoods $O(x)$ of $x$ so that for each $z$ the ranks
$r(x)$ of the points with $z\in O(x)$ are bounded.

Fix a monotone normality operator $H$. For $x\in U$ with $U$ open,
$\overline{H(x,U)}\subseteq U$. Indeed, for $y\notin U$ the operator
gives disjoint neighbourhoods $H(x,U)$ and $H(y,X\setminus\{x\})$.
Define decreasing neighbourhoods by
$$
V_0(x)=G_{r(x)},\qquad V_{k+1}(x)=H(x,V_k(x)).
$$

Well-order all sequences $p:\mathbb N\to X$. Say $p$ is admissible
at $x$ when $j<r(p_j)$ for every $j$ and
$$
x\in V_{r(p_j)-r(x)}(p_j)\qquad\text{whenever }r(p_j)>r(x).
$$
If there is an admissible sequence at $x$, take the first one, $p$,
and put
$$
B(x)=\bigcup_{\substack{j<r(x)\\ r(p_j)<r(x)}}
          \overline{V_1(p_j)}.
$$
Otherwise put $B(x)=\varnothing$. This is a finite union of closed
sets missing $x$, since $\overline{V_1(p_j)}\subseteq G_{r(p_j)}$.
Now put
$$
A(x)=V_{r(x)}(x)\setminus B(x),\qquad
W(x)=H(x,A(x)),\qquad O(x)=H(x,W(x)).
$$

Fix $z$ and let $S=\{x:z\in O(x)\}$. For $x,y\in S$ with
$r(x)<r(y)$, the intersection condition for $H$ gives $x\in W(y)$,
since $y\notin G_{r(x)}\supseteq W(x)$.

Suppose the ranks on $S$ were unbounded. Choose $q_j\in S$ with
$r(q_j)>j$ for each $j$. This sequence is admissible at every $x\in S$.
Indeed, if $r(q_j)>r(x)$ then
$$
x\in W(q_j)\subseteq V_{r(q_j)}(q_j)\subseteq V_{r(q_j)-r(x)}(q_j).
$$
Take the first sequence $p$ admissible at any point of $S$, and let
$x\in S$ be such a point for $p$.

If $y\in S$ has higher rank than $x$, the same sequence $p$ is
admissible at $y$. To see this, take $i$ with $r(p_i)>r(y)$ and
put $k=r(p_i)-r(x)$. Then
$$
x\in H(y,A(y))\cap H(p_i,V_{k-1}(p_i)).
$$
Since $p_i\notin A(y)$, we have $y\in V_{k-1}(p_i)$, which suffices
as $k-1\ge r(p_i)-r(y)$. Thus $p$ is the sequence used to define
$B(y)$.

Take $j=r(x)$ and choose $y\in S$ with $r(y)>r(p_j)>j$. Admissibility
at $x$ gives $x\in V_1(p_j)\subseteq B(y)$, contrary to
$x\in W(y)\subseteq A(y)$. This proves the desired bound.

Finally, put
$$
C_n=X\setminus\bigcup_{r(x)>n} O(x).
$$
These sets are closed, and $C_n\subseteq G_n$ since $x\in O(x)$.
The rank bound ensures that each $z$ belongs to some $C_n$.
$\blacksquare$
