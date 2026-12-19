---
name: Prescribing countable labels in finite Boolean combinations
kind: general
concerns:
  properties: [cardinality-c]
status: lean
lean: TopologyByExample.Watson.exists_blocks
---
## Statement

Let $|X|=\kappa\ge\mathfrak c$ with $\kappa^{\aleph_0}=\kappa$.
Assign to each $x\in X$ a countably infinite subset $d_x$ of $X$
and choose sets $S_i\subseteq X$ for $i\subseteq\mathbb R$.
This can be done so that for every countably infinite $d\subseteq X$
and every $i$ and finite set $F$ of indices other than $i$, the set
$$
\{x:d_x=d,\ x\notin S_i,\ x\in S_j\text{ for every }j\in F\}
$$
is uncountable.

## Proof

Give distinct points the codes $(d,W,P,r)$ where $d$ is a label,
$W,P$ are finite subsets of $\mathbb R$ and $r\in X$. There are
at most $\kappa$ codes since every label is the range of a sequence.
Give any remaining points arbitrary codes. Read $d_x$ from the first
coordinate and put $x$ in $S_i$ when $i$ and $P$ differ on $W$.
Choose $W$ containing a point of disagreement between $i$ and
each $j\in F$, then take $P=i\cap W$. Varying $r$ gives the result. $\blacksquare$
