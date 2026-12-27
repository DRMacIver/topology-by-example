---
property: open-orbits
value: false
status: lean
lean: TopologyByExample.BranchBox.not_open_orbits
lean_proof: 'TopologyByExample.BranchBox.not_open_orbits h_infinite'
when: [infinite]
---
Put $x(n)=(n,w_n,0)$ where $w_n$ is nonzero at $n$, so every
test fails. Consider a basic neighbourhood of $x$ with bound $N$
and finite test set $F$. Choose $b\in A\setminus F$. There is
an $M\ge N$ such that for $n\ge M$ the word $c_n(b)$ differs
from every $c_n(a)$ with $a\in F$. Indeed, a single coordinate
witnessing $a\ne b$ eventually distinguishes their words.

At each of these levels independently retain $w_n$ or replace
it by $c_n(b)$. All the resulting points lie in the neighbourhood.
Distinct patterns of answers to $b$ give disjoint open sets there,
since one test fixes all its answers simultaneously. Thus no
neighbourhood of $x$ is separable.

Now take the point with word $c_n(b)$ at every level $n\ge M$.
Its $E(M,\{b\})$ class fixes all words and the data below $M$.
This is a separable open neighbourhood, homeomorphic to
[Baire space](../results/baire.md) by reading the remaining data.
Consequently no homeomorphism takes $x$ to this point. Every
neighbourhood of $x$ therefore meets the complement of its orbit. $\blacksquare$
