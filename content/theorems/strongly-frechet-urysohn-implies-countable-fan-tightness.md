---
name: Countable fan tightness from strong Fréchet–Urysohn selection
kind: implication
hypotheses: [strongly-frechet-urysohn]
conclusion: countable-fan-tightness
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.fan
---
## Statement

Every [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md) space
has [countable fan tightness](../properties/countable-fan-tightness.md).

## Proof

Let $x\in\bigcap_n\overline{A_n}$. Apply strong selection to the decreasing
sets $B_n=\bigcup_{i\ge n}A_i$ to obtain $b_n\in B_n$ converging to $x$.
Choose $k(n)\ge n$ with $b_n\in A_{k(n)}$. For each $i$ put
$F_i=\{b_n:k(n)=i\}$. This is a finite subset of $A_i$ since only $n\le i$
can contribute. The union of the $F_i$ contains the entire sequence, so its
closure contains $x$. $\blacksquare$
