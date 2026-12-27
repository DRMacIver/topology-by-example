---
name: 'Circle maps with continuous arguments form a clopen subgroup'
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.isClopen_argumentSubgroup
---
## Statement

For a compact space $X$, the maps $f:X\to S^1$ admitting a continuous
real argument form a clopen subgroup of $C(X,S^1)$ in the compact-open
topology. Here an argument is a continuous $u:X\to\mathbb R$ with
$f(x)=e^{iu(x)}$.

## Proof

Adding and negating arguments show that these maps form a subgroup.
The open set of maps whose images miss $-1$ contains the constant map
$1$. Openness uses compactness of $X$. Every map in this set has an
argument by composition with the principal argument on the punctured
circle. Translations by fixed maps are homeomorphisms in the compact-open
topology, so every coset of the subgroup is open. The complement of the
subgroup is the union of the other cosets. $\blacksquare$
