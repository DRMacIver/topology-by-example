---
name: A delayed enumeration of countable ordinal-strip subsets
kind: general
status: lean
lean: TopologyByExample.OrdinalCombinatorics.Diamond.stripEnumeration
references:
- {source: nyikos-1999-dowker, locator: "p. 265"}
---
## Statement

Assume [diamond](../axioms/diamond.md). There is a family $(A_\lambda)$ indexed by
nonzero countable limit ordinals such that every countable subset of
$\omega_1\times\mathbb N$ occurs, and each $A_\lambda$ is contained in
$\beta\times\mathbb N$ for some $\beta<\lambda$.

## Proof

Fix a bijection between $\omega_1\times\mathbb N$ and $\omega_1$.
At each limit stage decode the diamond guess and retain it if its first
coordinates have a strict bound below that stage; otherwise use the empty set.
For a countable set $A$, both its first-coordinate projection and its coded
image are bounded below $\omega_1$. The diamond sequence guesses the coded set
at a limit stage beyond both bounds, so the decoded set at that stage is $A$.
$\blacksquare$
