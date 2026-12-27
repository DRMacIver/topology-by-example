---
name: Meagre families are exactly the Ramsey-null families
status: lean
lean: TopologyByExample.Ellentuck.isMeagre_iff_ramseyNull
order: 3
references:
  - {source: ellentuck-1974-analytic-ramsey, locator: 'pp. 164–165'}
---
## Statement

A family is meagre in the Ellentuck topology if and only if it is
[Ramsey null](ramsey-null.md).

## Proof

*From Ramsey nullity to meagreness.* A Ramsey-null family is
[nowhere dense](ramsey-null.md), hence meagre.

*From meagreness to Ramsey nullity.* Write a meagre family as a union
of nowhere dense families $N_n$ for $n\in\mathbb N$, using empty
families when necessary. Each $N_n$ is [Ramsey null](ramsey-null.md).
Fix a finite stem $s$ and an infinite reservoir $A$ above the stem,
discarding finitely many points of $A$ if necessary.

At stage $n$ let $F$ consist of the first $n$ chosen points. For each of
the finitely many $t\subseteq F$ in turn, thin the current reservoir $C$
so that $I(s\cup t,C)$ misses $N_n$. Thinning preserves the earlier
avoidances. Choose the next point in $C$ and continue in its tail
above that point.

Let $B$ be the set of all chosen points. For $X\in I(s,B)$ and each $n$,
take $t=X\cap F$ at stage $n$. All points of $X$ outside $s\cup t$ are
in the reservoir obtained after the thinnings at that stage. Hence
$X\notin N_n$. The whole interval $I(s,B)$ misses the union. $\blacksquare$
