---
name: Strongly locally homogeneous spaces have connected quasicomponents
kind: implication
hypotheses: [strongly-locally-homogeneous]
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.StronglyLocallyHomogeneousSpace.connectedQuasicomponents
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space has [connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

Suppose a quasicomponent $Q$ meets two different components.
For any $a\in Q$ choose $b\in Q$ outside the component of $a$.
The complement of the component of $b$ is an open neighbourhood of
$a$. By strong local homogeneity it contains an open neighbourhood
$U$ of $a$ such that homeomorphisms fixing the complement of $U$
can take $a$ to any point of $U$.

Each such homeomorphism fixes $b$, so preserves $Q$. Indeed, pulling
back a clopen set separating the image of $a$ from $b$ would separate
$a$ from $b$. Hence $U\subseteq Q$.

Thus $Q$ is open, and it is closed as an intersection of clopen sets.
A separation of $Q$ would now separate two of its points by a clopen
set of the whole space. So $Q$ is connected, contrary to the assumption.
$\blacksquare$
