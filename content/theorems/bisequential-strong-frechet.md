---
name: 'Bisequential spaces have the strong Fréchet–Urysohn property'
kind: general
concerns:
  properties: [strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.BranchHedgehog.Bisequential.strong
---
## Statement

A space $X$ is **bisequential** if, whenever an ultrafilter
$\mathcal U$ converges to $x$, it contains a decreasing sequence
$B_0\supseteq B_1\supseteq\cdots$ such that each neighbourhood of
$x$ contains some $B_n$. Equivalently there is a countably
generated filter between the neighbourhood filter and
$\mathcal U$.

Every bisequential space is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Let $A_0\supseteq A_1\supseteq\cdots$ and suppose $x$ belongs
to the closure of every $A_n$. The sets $A_n$ together with
the neighbourhoods of $x$ have the finite intersection property.
Extend them to an ultrafilter $\mathcal U$ and take $B_n$ as above.
Choose $a_n\in A_n\cap B_n$. The decreasing sequence $B_n$
ensures $a_n\to x$. $\blacksquare$
