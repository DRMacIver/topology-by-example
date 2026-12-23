---
name: "The countable indiscrete product reflects real vector space topologies"
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [~result.real-tvs-topology, arg1.real-tvs-topology]
status: lean
lean: TopologyByExample.IndiscreteProducts.realVectorTopology_of_countable
---
## Statement

If the [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$ has [a real TVS topology](../properties/real-tvs-topology.md), then so does $X$.

## Proof

Translations show that all classes of indistinguishable points of $X\times I$ have the same size, namely that of the closure $N$ of zero, which is a linear subspace. Since $I$ has at least two elements, $N$ is not zero, so $|N|\ge\mathfrak{c}$. The class of $(x,i)$ has size $m_x\cdot|I|$, where $m_x$ is the size of the class of $x$ in $X$. As $I$ is countable, $m_x$ is uncountable and $m_x\cdot|I|=m_x$. So all the $m_x$ are equal to one cardinal $m$, and $X$ and $X\times I$ are both homeomorphic to the product of the Kolmogorov quotient of $X$ with an indiscrete space of size $m$. Hence they are homeomorphic to each other. $\blacksquare$
