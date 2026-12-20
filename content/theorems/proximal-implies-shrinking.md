---
name: Proximal spaces have the shrinking property
kind: implication
hypotheses: [proximal]
conclusion: shrinking
status: lean
lean: TopologyByExample.ProximalSpace.shrinking
references:
  - {source: qagt-v32n2-p79-nyikos, locator: "Problems 11 and 12, p. 88"}
---
## Statement

Every [proximal space](../properties/proximal.md) has the
[shrinking property](../properties/shrinking.md).

## Proof

Fix a compatible uniformity on $X$ and a winning strategy in the
proximal game. Write $D_v$ for its move after a finite sequence $v$.
We first use the game to assign closed sets to finite sequences.
A second application of the strategy makes these sets cover $X$.

*One open set.* Fix an open $U\subseteq X$. We construct closed
sets $F_U(t)\subseteq U$, indexed by finite sequences in $X$, such
that every sequence $(x_n)$ converging to a point of $U$ satisfies
$$
x_n\in F_U(x_0,\ldots,x_{n-1})\quad\text{for some }n.
$$

Choose symmetric entourages $E_v$ with $E_v^2\subseteq D_v$, where
squares denote relational composition. Choose open symmetric entourages
$B_v$ with $B_v^2\subseteq E_v\cap E_{v^-}$, deleting the last term of
$v$ to obtain $v^-$ and leaving the empty sequence unchanged.
Put
$$
R_v=\{x:B_v[x]\subseteq U\}.
$$
Each $R_v$ lies in $U$ and is closed, since its complement is a union of
open balls centred outside $U$. Whenever $x\notin R_v$, fix
$w(v,x)\in B_v[x]\setminus U$.

Given a sequence $(x_n)$, start with $A_0=\varnothing$. At step $n$
let $H_n$ consist of all sequences of length at most $n$ with entries in
$A_n$, including the empty sequence. Set
$$
F_U(x_0,\ldots,x_{n-1})=\bigcup_{v\in H_n} R_v .
$$
Form $A_{n+1}$ by adjoining $x_n$ to $A_n$, together with every
$w(v,x_n)$ defined for $v\in H_n$. Thus $A_n$ and $H_n$ are finite,
and the closed set assigned at step $n$ depends only on the previous
terms.

Suppose $x_n\to p\in U$ and every $x_n$ misses its assigned set.
Choose a closed neighbourhood $K$ of $p$ in $X$ with $K\subseteq U$.
We play against the strategy using points of $\bigcup_n A_n$.
After a finite history $v$ of this play, choose $n$ so large that
$v\in H_n$ and $x_n\in K\cap B_v[p]$. In even rounds play $x_n$.
In odd rounds play $w(v,x_n)$, which exists by the assumption.

In either case the reply $y$ satisfies
$(p,y)\in B_v^2\subseteq E_v\cap E_{v^-}$. Thus $p$ is in every
prescribed ball, and successive replies after $v$ belong as a pair to
$E_v^2\subseteq D_v$. The play must converge. This is impossible
since the replies alternate between the disjoint closed sets $K$
and $X\setminus U$. This proves the required property of $F_U$.

*The whole cover.* For an open cover $(U_i)_{i\in I}$ use these
assignments independently for each $U_i$. Build a tree of closed
sets starting with $X$ and the empty history. At a node $C$ with
history $t$, record the closed pieces
$$
C\cap F_{U_i}(t)\qquad(i\in I).
$$
Take a locally finite closed cover of $X$ by sets $V$ with
$V\times V\subseteq D_t$, as in the
[proof of collectionwise normality](proximal-implies-collectionwise-normal.md).
The nonempty intersections $C\cap V$ are the children of $C$.
For each child choose a representative in it missing all the recorded
pieces at $C$ if possible, and otherwise any point of the child.
Append this representative to $t$ for the child's history.

Each level is locally finite. Indeed, given local finiteness at one
level, take a neighbourhood meeting only finitely many parents, then
restrict it to meet only finitely many children of each of them.
At level $n$ the union $G_{n,i}$ of the recorded pieces for index $i$
is therefore closed and lies in $U_i$.

Suppose $z$ misses every $G_{n,i}$. Follow a branch of sets containing
$z$. At every step $z$ itself is an available choice outside the
recorded pieces, so the representatives $x_n$ along the branch miss
all their assigned sets. Each $x_n$ belongs to the same child as
$z$ and $x_{n+1}$. Thus the play is legal and $z$ is in every ball.
Its limit belongs to some $U_i$, contradicting the property of
$F_{U_i}$.

*Combining the levels.* The space is
[collectionwise normal](proximal-implies-collectionwise-normal.md)
and hence [normal](collectionwise-normal-implies-normal.md).
Expand each $G_{n,i}$ to an open set $V_{n,i}$ with closure inside
$U_i$. Put $O_n=\bigcup_i V_{n,i}$. For each $i$ the set
$$
\bigcup_n\left(\overline{V_{n,i}}\setminus\bigcup_{k<n} O_k\right)
$$
is closed, since every point is in some $O_k$ and this neighbourhood
misses all terms with $n>k$. These closed sets cover $X$ by considering
the first $O_k$ containing each point. Expanding once more by
normality gives the required open shrinking. $\blacksquare$
