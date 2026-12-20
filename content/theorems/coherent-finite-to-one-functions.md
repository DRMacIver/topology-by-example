---
name: Coherent finite-to-one maps on countable ordinals
kind: general
concerns:
  properties: [countable]
status: lean
lean: TopologyByExample.OmegaOne.coherentSeq_spec
---
## Statement

For each countable ordinal $\alpha$ there is a function
$c_\alpha:\alpha\to\mathbb N$ with finite sublevel sets. These functions
can be chosen so that $c_\alpha$ and $c_\mu$ disagree only finitely
often below $\mu$ whenever $\mu<\alpha$.

## Proof

Extend each function by zero off its domain. Start with the empty
function. At each nonzero $\alpha$ list all ordinals below it as
$b_0,b_1,\ldots$, allowing repetitions. For $\gamma<\alpha$ take
the least $j$ with $\gamma\le b_j$ and put
$$c_\alpha(\gamma)=\max\{j,c_{b_j}(\gamma)\}.$$

Assume the assertions for all previous stages.
For $c_\alpha(\gamma)\le n$ only $j\le n$ matter. For each such
$j$ the possibilities are $b_j$ and a finite sublevel set of
$c_{b_j}$.

For $\mu=b_J$ and $\gamma<\mu$ we have $j\le J$. Discard the
finitely many $b_j$ for these indices. For each such $j$, discard
also the finitely many ordinals below $b_j$ with $c_{b_j}<j$ and
the finite set of disagreements of $c_{b_j}$ and $c_\mu$ below both
ordinals. At all remaining arguments the displayed maximum equals
$c_\mu(\gamma)$. $\blacksquare$
