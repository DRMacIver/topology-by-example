---
name: A closed copy of the continuum power
status: lean
lean: TopologyByExample.NaturalsSupercontinuumPower.exists_isClosedEmbedding
---
## Statement

The [continuum power of the discrete naturals](../../naturals-continuum-power/index.md) $\mathbb{N}^I$ embeds as a closed subspace of $\mathbb{N}^{\mathcal{P}(I)}$.

## Proof

Define $\Phi : \mathbb{N}^I \to \mathbb{N}^{\mathcal{P}(I)}$ by setting $\Phi(f)(\{a\}) = f(a)$ for $a \in I$ and $\Phi(f)(A) = 0$ for every $A \in \mathcal{P}(I)$ that is not a singleton, and define the restriction map $r : \mathbb{N}^{\mathcal{P}(I)} \to \mathbb{N}^I$ by $r(g)(a) = g(\{a\})$. Both $\Phi$ and $r$ are continuous because each coordinate of the output is either a coordinate of the input or the constant $0$. Moreover, $r \circ \Phi = \mathrm{id}_{\mathbb{N}^I}$, so $\Phi$ is a topological embedding. Its image is
$$
\bigcap_{\substack{A \in \mathcal{P}(I) \\ |A| \ne 1}} \{g \in \mathbb{N}^{\mathcal{P}(I)} : g(A) = 0\},
$$
an intersection of closed sets (since $\{0\}$ is closed in discrete $\mathbb{N}$), and is therefore closed. $\blacksquare$
