---
name: The sequence converges to both limits
status: lean
lean: TopologyByExample.TwoLimitSequence.tendsto_nat
order: 1
---
## Statement

The sequence $0, 1, 2, \dots$ converges to $a$, and it converges to $b$.

## Proof

Every neighbourhood of $a$ contains an open set containing $a$, which contains
every $n \ge N$ for some $N$. So the sequence converges to $a$; the same argument
applies to $b$. $\blacksquare$
