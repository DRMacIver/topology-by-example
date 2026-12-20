---
name: 'Inducing a group topology without nontrivial continuous characters on the integers'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.integer_topology
concerns:
  properties: [metrizable, admits-topological-group-structure]
  spaces: [circle]
references:
  - {source: pearl-2007-open-problems-ii, locator: 'Chapter 44, Question 1 and the integer formulation, pp. 439–440', note: 'The motivating question'}
---
## Statement

Let $t$ be an element of infinite order in a
[metrizable](../properties/metrizable.md) topological group $G$.
Suppose for each sequence $(\alpha_j)$ in the
[circle](../spaces/circle/index.md) $\mathbb T=\mathbb R/\mathbb Z$
there are integers $u_k$ with $t^{u_k}\to t$ and
$u_k\alpha_j\to0$ for all $j$. Then the topology induced on
$\mathbb Z$ by $n\mapsto t^n$ is a metrizable group topology and
admits only trivial continuous homomorphisms to $\mathbb T$.

## Proof

The given map identifies $\mathbb Z$ with a subgroup, so the topology
is metrizable and the group operations are continuous. For a continuous
character $\chi$ use the constant angle $\chi(1)$. The powers converge
to $t$ within that subgroup, hence $u_k\to1$ in the induced topology.
It follows that $\chi(1)=\lim_k u_k\chi(1)=0$. $\blacksquare$
