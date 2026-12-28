---
value: false
status: lean
lean: TopologyByExample.LargeDiscreteTail.not_stronglyStarLindelof
---
Cover the space by $D$ and the open sets
$$
U_{C,r}=\{p_{C,r}\}\cup(D\setminus C).
$$
Given an at most countable set $A$ of points, let
$$
C=(A\cap D)\cup\{s\in D\mid p_{B,s}\in A\text{ for some }B\}.
$$
This set is at most countable, so choose $r\in D\setminus C$.
Then $p_{C,r}\notin A$, and the only cover member containing $p_{C,r}$
is $U_{C,r}$, which misses $A$. Thus the star of $A$ misses this
point. $\blacksquare$
