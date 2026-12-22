---
name: 'Powers at return times to identity neighbourhoods are dense'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.dense_return_powers
concerns:
  properties: [compact, admits-topological-group-structure]
  spaces: [circle]
---
## Statement

Suppose $t$ generates a topological group $G$ densely and every
continuous homomorphism from $G$ to the [circle](../spaces/circle/index.md)
is trivial. For a homomorphism $b$ from $\mathbb Z$ to a
[compact](../properties/compact.md) abelian topological group and
a neighbourhood $V$ of the identity in that group, the powers
$\{t^n:b(n)\in V\}$ are dense in $G$.

## Proof

If $U$ is a neighbourhood of $g\in G$, then $U\times V$ is a
neighbourhood of $(g,1)$. It [contains a pair](characterless-pairs.md)
$(t^n,b(n))$. Thus $U$ contains a power at a return time to $V$. $\blacksquare$
