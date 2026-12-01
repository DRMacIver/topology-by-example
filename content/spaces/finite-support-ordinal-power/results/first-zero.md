---
name: The first zero coordinate
order: 20
status: lean
lean: TopologyByExample.FiniteSupportOrdinalPower.continuous_surjective_firstZero
---
## Statement

The first zero coordinate defines a continuous surjection from $X$ onto the
discrete natural numbers.

## Proof

For $x\in X$ let $f(x)$ be the first index $i$ such that $x(i)=0$.
Such an index exists because $x$ has finite support. The singleton
$\{0\}$ is clopen in $[0,\omega_1]$, so $f(x)=n$ imposes only finitely
many clopen conditions. The entries before $n$ are nonzero and the
entry at $n$ is zero. Thus $f$ is continuous into the discrete natural
numbers. The sequence with its first $n$ entries equal to $\omega_1$ and
the rest zero maps to $n$. Composing $f$ with the inclusion of the
natural numbers in the reals gives an unbounded continuous function. $\blacksquare$
