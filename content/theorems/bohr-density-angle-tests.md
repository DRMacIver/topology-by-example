---
name: 'Testing Bohr density by countably many angles at a time'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.bohr_dense_of_limits
concerns:
  properties: [admits-topological-group-structure]
  spaces: [circle]
---
## Statement

For a set $B\subseteq\mathbb Z$, suppose that for each
$m\in\mathbb Z$ and each sequence $(\alpha_j)$ in the
[circle](../spaces/circle/index.md) $\mathbb T=\mathbb R/\mathbb Z$
there are integers $v_k$ eventually in $B$ such that
$v_k\alpha_j\to m\alpha_j$ for every $j$. Then $B$ is dense in
the Bohr topology, the weakest topology making all homomorphisms
$\mathbb Z\to\mathbb T$ continuous.

## Proof

Every homomorphism is $n\mapsto n\alpha$ with $\alpha$ its value at
one. A neighbourhood of $m$ contains a basic neighbourhood given
by finitely many open conditions on the values of such homomorphisms.
Include all their angles in the sequence. For sufficiently large $k$
the integer $v_k$ belongs to $B$ and satisfies all the conditions. $\blacksquare$
