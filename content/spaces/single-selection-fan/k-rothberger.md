---
value: true
status: lean
lean: TopologyByExample.Coloured.Single.kRothberger
---
Let $(\mathcal U_m)$ be a sequence of $k$-covers. For each $m$ let
$\mathcal E_m$ consist of $I\setminus U$ for $U\in\mathcal U_m$
containing $p_0,\ldots,p_m$. Each omission is countable, since
it meets each support of colour zero in only finitely many points.
By the [bound for colour zero](index.md) it is small.

Given finite $F,B\subseteq I$, take the compact set
$$
\{p_0,\ldots,p_m\}\cup B\cup\bigcup_{i\in F}(A_i\cup\{p_{t_i}\}).
$$
Indeed, each support together with its limit is compact by the
neighbourhood condition. Some member of $\mathcal U_m$ contains
this whole set. Its omission misses $A(F)\cup B$.

Use the [single selection property](index.md) to choose omissions
$S_m$ and pick a corresponding $U_m$ for each. A compact set $K$
has [only finitely many tips and countable trace on $I$](sigma-compact.md).
Pick $n$ above all its tip indices. Its trace meets each support of
colour $n$ in a finite set and thus lies in some $A(F)\cup B$ with
$F,B$ finite. Take $m\ge n$ with $S_m$ disjoint from $A(F)\cup B$.
Then $K\subseteq U_m$. $\blacksquare$
