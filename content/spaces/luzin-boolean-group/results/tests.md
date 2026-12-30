---
name: All tests on countable sets of rows
status: lean
lean: TopologyByExample.LuzinBoolean.allTests
order: 2
---
## Statement

Given a countable $A\subseteq\omega_1$ and a function
$z:\omega_1\to\mathbb Z/2\mathbb Z$, there is a coordinate $i$ with
$r_\alpha(i)=z(\alpha)$ for all $\alpha\in A$.

## Proof

Take a code whose support is exactly
$\{\alpha\in A:z(\alpha)=1\}$, listing one requirement at a time,
with repetitions if needed. Use empty patterns for empty support.
The code [occurs](../index.md) at some $i$ above every element of $A$,
so condition 1 gives all the desired bits at once. $\blacksquare$
