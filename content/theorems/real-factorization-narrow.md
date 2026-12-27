---
name: 'Real factorization gives countably many translates'
kind: general
concerns: {properties: [admits-topological-group-structure]}
status: lean
lean: TopologyByExample.NarrowP.narrow_of_factor
references:
  - source: reznichenko-sipacheva-2025-weird
    locator: 'p. 1 and Definition 1.2 with the following sentence, p. 6'
    note: 'The definition of real factorization, and the statement that every such group is ω-narrow.'
---
## Statement

Every $\mathbb R$-factorizable topological group is
$\omega$-narrow.

A topological group $G$ is *$\mathbb R$-factorizable* if every
continuous $f:G\to\mathbb R$ has the form $g\circ p$ for a
continuous homomorphism $p$ onto a second countable Hausdorff
group $H$ and a continuous $g:H\to\mathbb R$.
It is *$\omega$-narrow* if countably many left translates of
each open neighbourhood of the identity cover $G$.

## Proof

Given an open neighbourhood $U$ of the identity, use complete
regularity of topological groups to choose $f:G\to\mathbb R$
continuous, zero at the identity and one off $U$.
Factor $f=g\circ p$ as in the definition. The set
$V=\{y\in H:g(y)\ne 1\}$ is an open neighbourhood of the
identity in $H$ with $p^{-1}(V)\subseteq U$.

Since $H$ is second countable it is Lindelöf. Take countably
many left translates of $V$ covering $H$. For each translating
element $b$ choose $a$ with $p(a)=b$. Then $p^{-1}(bV)\subseteq aU$,
so the corresponding translates of $U$ cover $G$. $\blacksquare$
