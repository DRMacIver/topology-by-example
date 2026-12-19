---
name: Recovering the coordinates of matched pairs forces uncountable tightness
kind: general
concerns:
  properties: [countable-tightness]
status: lean
lean: TopologyByExample.FrechetGap.IsGap.obstruction
---
## Statement

Let $L_i,R_i\subseteq E$ for $i\in I$ satisfy the
[three gap conditions](coherent-graph-gap.md), with $i,j$ in place
of the ordinal indices. Form $X$ from two disjoint copies
$\{x_d:d\in E\}$ and $\{y_d:d\in E\}$ of the discrete set $E$ and
one more point $p$. All points other than $p$ are isolated.
An open neighbourhood of $p$ must, for each
$i$, contain all but finitely many $x_d$ with $d\in R_i$ and
all but finitely many $y_d$ with $d\in L_i$. These tests suffice
for openness.

Let $e:X\to M$ be an embedding and $F:X^2\to Z$ continuous at
$(p,p)$. Write $a=e(p)$, $u_d=e(x_d)$, $v_d=e(y_d)$, $z=F(p,p)$
and $w_d=F(x_d,y_d)$. Suppose $z\notin\overline{\{w_d\}}$ for all
$d$, and maps $g,k:M\times Z\to M$ continuous at $(a,z)$ satisfy
$$g(a,z)=k(a,z)=a,\quad g(v_d,w_d)=u_d,\quad k(u_d,w_d)=v_d.$$
Then $Z$ fails [countable tightness](../properties/countable-tightness.md).

## Proof

*Adherence.* For open neighbourhoods $U,V$ of $p$ apply the third
condition to $S=\{d:x_d\notin U\}$ and $T=\{d:y_d\notin V\}$.
Some pair belongs to $U\times V$. Continuity puts $z$ in the
closure of all the values $w_d$.

*Countable sets.* Choose one label for each selected value. A single
$L_i\cup R_i$ covers these labels. On $L_i$ the left points form
a closed subset of $X$ missing $p$, by the first gap condition.
An open neighbourhood of $a$ therefore misses the corresponding
$u_d$. By continuity, $g$ takes a product of neighbourhoods of $a,z$
into that open set. All but finitely many $v_d$ with $d\in L_i$
lie in the first neighbourhood, so their $w_d$ miss the second.
Exclude the exceptional values by intersecting with the open
complements of their singleton closures. On $R_i$ the right points
form a closed set missing $p$, and the same argument using $k$
excludes those values as well. Intersect the two neighbourhoods of
$z$ to exclude the selected set. $\blacksquare$
