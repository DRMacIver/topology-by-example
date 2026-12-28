---
name: First-countable σ-closed-discrete spaces are developable
kind: implication
hypotheses: [first-countable, sigma-closed-discrete]
conclusion: developable
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.developable
---
## Statement

Every [first-countable](../properties/first-countable.md)
[σ-closed-discrete](../properties/sigma-closed-discrete.md) space is
[developable](../properties/developable.md).

## Proof

Let $(E_n)$ be a countable cover by closed discrete subspaces.
At each $x$, choose a countable local base $(B_k(x))$ of open
sets. For each pair $(n,k)$ take the cover
$$
\{B_k(x)\setminus(E_n\setminus\{x\}):x\in X\}.
$$
All its members are open since every subset of $E_n$ is closed.
If $x\in E_n$, only the set indexed by $x$ contains $x$. Thus
the star of $x$ in this cover lies in $B_k(x)$. Enumerating the
pairs gives a development. $\blacksquare$
