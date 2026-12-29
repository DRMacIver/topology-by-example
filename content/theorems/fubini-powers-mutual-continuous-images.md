---
name: 'The Fubini square and cube of a free ultrafilter are mutual continuous images'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.FubiniPowers.fubini
references:
  - {source: hart-van-mill-2025, locator: "Question 47, pp. 14–15", note: "asks about ultrafilters as topological spaces"}
---
## Statement

Let $U$ be a free [ultrafilter](../glossary/filter-and-ultrafilter.md) on
$\mathbb N$. Its *Fubini square* is the ultrafilter $V=U\otimes U$ on
$\mathbb N^2$ that contains $A$ exactly when
$\{i:\{j:(i,j)\in A\}\in U\}\in U$. Its *Fubini cube* is the ultrafilter
$W=V\otimes U$ on $\mathbb N^2\times\mathbb N$ that contains $B$ exactly when
$\{s:\{k:(s,k)\in B\}\in U\}\in V$. View $V$ and $W$ as spaces of
characteristic functions, with the subspace topologies from
$2^{\mathbb N^2}$ and $2^{\mathbb N^2\times\mathbb N}$. Then $V$ and $W$ are
continuous images of each other and are not homeomorphic.

## Proof

Write $I=\mathbb N^2$ and $J=I\times\mathbb N$. For $A\subseteq I$
and $B\subseteq J$ write $A_i=\{j:(i,j)\in A\}$ and
$B_s=\{k:(s,k)\in B\}$ for their sections. In this notation
$$
 A\in V\iff \{i:A_i\in U\}\in U,\qquad
 B\in W\iff \{s:B_s\in U\}\in V.
$$
Because $U$ contains every cofinite subset of $\mathbb N$, $V$ and $W$
contain every cofinite subset of their respective ground sets: each
section of a cofinite subset is cofinite. Fix bijections
$e:I\to\mathbb N$ and $d:J\to\mathbb N$.

*The map from $W$ onto $V$.* For $B\subseteq J$ let
$T(B)=\{s:(s,0)\in B\}$. Set
$$
 R(B)=T(B)\cup\{s:\exists t\in J,\ d(t)<e(s),
   \ \mathbf 1_B(t)\ne\mathbf 1_B(t_1,0)\},
$$
where $t=(t_1,k)$ with $t_1\in I$. Each output bit uses only finitely many
input bits, so $R$ is continuous. If $B=C\times\mathbb N$ then $R(B)=C$
and $B\in W$ exactly when $C\in V$. Otherwise some $t$ witnesses a
disagreement and $R(B)$ contains every $s$ with $e(s)>d(t)$.
The latter set is cofinite and belongs to $V$. These two cases give
$R[W]=V$.

*The map from $V$ onto $W$.* Set
$$
 P(A)=\{(i,j,k):i<j<k,\ (i,j)\in A,\ (j,k)\in A\},\qquad
 F(A)=P(A)\cup\{t:(d(t),d(t))\in A\}.
$$
Each output bit depends on at most three input bits. If $A\in V$,
put $S=\{i:A_i\in U\}\in U$. For every $i\in S$ and every
$j\in A_i\cap S\cap (i,\infty)$, the section $P(A)_{ij}$ is
$A_j\cap(j,\infty)\in U$. Freeness of $U$ ensures that these tails
belong to $U$. Consequently $P(A)\in W$ and $F(A)\in W$.

Conversely, for any $B\in W$ write $J_i=\{j:B_{(i,j)}\in U\}$.
Define $A^0\subseteq I$ by its rows
$$
 A^0_j=(j,\infty)\cap J_j\cap
       \bigcap_{i<j,\,j\in J_i} B_{(i,j)}.
$$
For each $j$ with $J_j\in U$ the intersection has finitely many terms and all its
terms belong to $U$, so $A^0_j\in U$. As $B\in W$, these $j$ form
a member of $U$, and $A^0\in V$. If $(i,j,k)\in P(A^0)$, then
$j\in J_i$ and $k\in B_{(i,j)}$. Thus $P(A^0)\subseteq B$.
The set
$$
 A=A^0\cup\{(d(t),d(t)):t\in B\}
$$
belongs to $V$, has $P(A)=P(A^0)$, and encodes exactly $B$ on its
diagonal. Hence $F(A)=B$ and $F[V]=W$.

*Nonexistence of a closed embedding $W\to V$.* Suppose $h:W\to V$
is continuous. Put $B_0=J$ and enumerate $s_n=e^{-1}(n)$.
Given $B_n\in W$, set $a_n=\mathbf 1_{h(B_n)}(s_n)$.
Define $B_{n+1}$ by changing the tail of the section at $s_n$ to the
constant value $1-a_n$, leaving the other sections fixed.
Choose the cutoff of this tail far enough out that the first $n+1$
output bits of $h(B_{n+1})$ equal those of $h(B_n)$. Such a cutoff
exists: moving it to infinity gives convergence to $B_n$, each
modified input is still in $W$ because a single section has changed,
and $h$ is continuous. Each output bit then stays fixed after its
stage. The inputs converge in $2^J$ to a set $B$, whose section at
$s_n$ is eventually constant $1-a_n$. The outputs converge in $2^I$
to $A=\{s_n:a_n=1\}$. By freeness of $U$ and the definition of $W$,
$$
 B\in W\iff I\setminus A\in V\iff A\notin V .
$$
If $B\in W$, continuity would imply $A=h(B)\in V$, a contradiction.
It follows that $B\notin W$ and $A\in V$. If $h$ were a closed
embedding, $A$ would belong to its range, and continuity of the inverse
on that range would imply that $B_n$ converges to $h^{-1}(A)\in W$.
This contradicts the uniqueness of the limit in $2^J$.
In particular, $W$ and $V$ cannot be homeomorphic. $\blacksquare$
