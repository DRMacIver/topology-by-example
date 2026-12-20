---
name: 'A test for triviality of all continuous circle characters'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.Simultaneous.trivial_characters
concerns:
  properties: [admits-topological-group-structure]
  spaces: [circle]
---
## Statement

Let $t$ generate a topological group $G$ densely. Suppose that for
every sequence $(\alpha_j)$ in the [circle](../spaces/circle/index.md)
$\mathbb T=\mathbb R/\mathbb Z$ there are integers $u_k$ with
$t^{u_k}\to t$ and $u_k\alpha_j\to0$ for all $j$. Then every
continuous homomorphism $G\to\mathbb T$ is trivial.

## Proof

For such a homomorphism $\chi$ use the constant sequence
$\alpha_j=\chi(t)$. Then
$$
   \chi(t)=\lim_k\chi(t^{u_k})=\lim_k u_k\chi(t)=0.
$$
The closed kernel contains every integer power of $t$, hence all of $G$. $\blacksquare$
