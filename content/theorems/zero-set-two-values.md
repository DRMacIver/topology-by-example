---
name: Prescribing two constant values and a zero set
kind: general
concerns:
  properties: [perfectly-normal]
status: lean
lean: TopologyByExample.exists_zero_set_with_two_values
---
## Statement

Let $H,A,B$ be closed subsets of a
[perfectly normal](../properties/perfectly-normal.md) space $X$ with
$A\cap B=\varnothing$. Let $a,b\in[0,1]$ satisfy
$$
x\in H\iff a=0\quad(x\in A),\qquad
x\in H\iff b=0\quad(x\in B).
$$
There is a continuous $f:X\to[0,1]$ with zero set $H$ equal to $a$ on
$A$ and to $b$ on $B$.

## Proof

Take a continuous $u:X\to[0,1]$ with zero set $H\cup A\cup B$.
If $a=0$ let $v=0$. Otherwise $A$ is disjoint from $H\cup B$,
so [Urysohn's lemma](urysohns-lemma.md) gives a continuous function
into $[0,1]$ equal to one on $A$ and zero on $H\cup B$. Multiply it by
$a$ to obtain $v$. Likewise obtain a continuous $w:X\to[0,1]$ equal
to $b$ on $B$ and zero on $H\cup A$.

The maximum of $u,v,w$ vanishes on $H$ and has the required constant
values. It is positive on $(A\cup B)\setminus H$ by the hypotheses on
those values, and positive outside $H\cup A\cup B$ by the choice of
$u$. $\blacksquare$
