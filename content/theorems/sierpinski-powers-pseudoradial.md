---
name: Powers of the Sierpiński space are pseudoradial
kind: general
concerns:
  properties: [pseudoradial]
status: lean
lean: TopologyByExample.pseudo_sierpinski_power
---
## Statement

Every power of the [Sierpiński space](../spaces/sierpinski-space/index.md)
is [pseudoradial](../properties/pseudoradial.md).

## Proof

Identify points of the power with subsets of the index set $I$. A basic
neighbourhood of $x$ consists of all supersets of a fixed finite subset of $x$.
Let $A$ be radially closed and let $x\in\overline A$.
Every finite subset $F$ of $x$ belongs to $A$. Indeed, some $y\in A$
contains $F$, and the constant sequence at $y$ converges to $F$.

Well-order $x$. We show by transfinite induction that for each initial
segment $s$ of this order and each finite $F\subseteq x$, the union
$s\cup F$ belongs to $A$. The empty segment is settled. For a nonempty
segment $s$, take the sequence indexed by $j\in s$ with terms
$$
\{i\in s:i<j\}\cup\{j\}\cup F.
$$
Each term belongs to $A$ by induction, using the finite set $F\cup\{j\}$.
The sequence converges to $s\cup F$ since each finite subset is eventually
included. Thus $s\cup F\in A$. In particular $x\in A$, proving that $A$
is closed. $\blacksquare$
