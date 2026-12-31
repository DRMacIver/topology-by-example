---
name: 'Bisequential spaces are strongly Fréchet–Urysohn'
kind: general
concerns:
  properties: [strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.BranchHedgehog.Bisequential.strong
references:
  - {source: gruenhage-products-frechet, locator: "Definition 2.9", note: "defines bisequential spaces and notes that they are Fréchet–Urysohn"}
---
## Statement

A space $X$ is **bisequential** if every
[ultrafilter](../glossary/filter-and-ultrafilter.md) on $X$ converging to a
point $x$ contains a countably generated filter converging to $x$.

Every bisequential space is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Let $A_0\supseteq A_1\supseteq\cdots$ and suppose $x$ belongs
to the closure of every $A_n$. The sets $A_n$ together with
the neighbourhoods of $x$ have the finite intersection property.
Extend them to an ultrafilter $\mathcal U$, which converges to $x$.
It contains a filter converging to $x$ with a countable base. Finite
intersections of the basic sets give $B_0\supseteq B_1\supseteq\cdots$
in $\mathcal U$ such that each neighbourhood of $x$ contains some $B_n$.
Choose $a_n\in A_n\cap B_n$. The decreasing sequence $B_n$
ensures $a_n\to x$. $\blacksquare$
