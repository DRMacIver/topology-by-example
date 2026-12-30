---
name: 'Monotonically normal ccc spaces are hereditarily Lindelöf'
kind: implication
hypotheses: [monotonically-normal, countable-chain-condition]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.MonotoneContraction.hereditarilyLindelof
references:
  - {source: gartside-1997-monotonically-normal, locator: "Theorem A", note: "equality of cellularity and hereditary Lindelöf number for monotonically normal spaces"}
---
## Statement

Every [monotonically normal](../properties/monotonically-normal.md) space
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Write $m$ for the monotone normality operator. We use the following
consequence of the countable chain condition twice. In any family of open
sets, countably many members have union dense in the union of the family.
Indeed, take a maximal disjoint family of nonempty open sets each contained
in some given member. This family is countable. Its union is dense in the
original union by maximality, so choosing one containing member for each
of its sets suffices.

Let $S\subseteq X$ have a cover by open sets of $X$. For each $x\in S$
choose a member $O_x$ containing it. By regularity choose an open
neighbourhood $U_x$ of $x$ with $\overline{U_x}\subseteq O_x$. Put
$$
V_x=U_x\cap m(x,U_x),\qquad W_x=m(x,V_x).
$$
Choose a countable $T\subseteq S$ such that the $W_t$ for $t\in T$
have union dense in $\bigcup_{x\in S}W_x$. Each $W_x$ meets some
$W_t$, so either $x\in V_t\subseteq O_t$ or $t\in V_x\subseteq m(x,U_x)$.

It remains to cover, for each $t\in T$, the set
$S_t=\{x\in S:t\in m(x,U_x)\}$. Choose countable $A\subseteq S_t$
such that the $m(a,U_a)$ for $a\in A$ have union dense in the union of
these sets over $S_t$. If the $U_a$ for $a\in A$ cover $S_t$, we are
done. Otherwise choose $z\in S_t$ outside their union. Since
$m(z,U_z)$ and $m(a,U_a)$ both contain $t$, every $a\in A$ belongs to
$U_z$.

Now take $y\in S_t\setminus\overline{U_z}$. The neighbourhood
$m(y,X\setminus\overline{U_z})$ meets some $m(a,U_a)$ by density.
Since $a\in U_z$, this forces $y\in U_a$. Thus $O_z$ together with
the $O_a$ for $a\in A$ covers $S_t$. Combining the countably many
choices gives a countable subcover of $S$. $\blacksquare$
