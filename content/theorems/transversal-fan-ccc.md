---
name: 'The thinning order has the countable chain condition'
kind: general
status: lean
lean: TopologyByExample.TransversalFans.Thinning.ccc
---
## Statement

Let $(C_i)_{i\in I}$ be countable subsets of a set $X$
with $C_i\cap C_j$ finite whenever $i\ne j$. A condition
$(F,H)$ consists of finite sets $F\subseteq X$ and
$H\subseteq I$. Extensions enlarge both sets, but newly
added points must avoid $\bigcup_{i\in H}C_i$. In this
order every antichain is countable.

## Proof

Suppose there is an uncountable antichain. By two
applications of the $\Delta$-system lemma, pass to an
uncountable subfamily where the point sets $F_p$ have a
common root $R$ and the index sets $H_p$ a common root $S$,
with the respective remainders pairwise disjoint. We can
also fix $|F_p|=k$.

Choose countably infinitely many conditions $p$ such that
$F_p\setminus R$ misses $\bigcup_{i\in S}C_i$. This excludes
at most countably many conditions since those remainders are
disjoint. Choose $k+1$ further conditions $q$ whose point
remainders miss every $\bigcup_{i\in H_p}C_i$ for the chosen
$p$. Again only countably many are excluded.

For each such $p,q$, some point in $F_p\setminus R$ must
belong to a $C_i$ with $i\in H_q\setminus S$. Otherwise the
coordinatewise union extends both conditions. Hence some
point of $F_p\setminus R$ works for two different $q$.
Their index remainders are disjoint, so this point belongs
to $C_i\cap C_j$ for distinct indices among the finitely
many in the $H_q$. These intersections have finite union.
They cannot meet all the disjoint point remainders of the
infinitely many $p$. $\blacksquare$
