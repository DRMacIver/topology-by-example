---
name: 'Stability of real-factorizable P-groups through the first uncountable cardinal'
kind: general
status: lean
lean: TopologyByExample.TaggedRows.first_two
concerns: {properties: [admits-topological-group-structure, p-space, t2]}
references:
  - source: arhangelskii-tkachenko-2008-topological-groups
    locator: 'Theorem 8.6.12, pp. 555–556'
    note: 'The countable case.'
---
## Statement

Call a Hausdorff topological group *$\tau$-stable* if every
continuous homomorphic image $H$ that admits a continuous bijection
onto a Hausdorff space of weight at most $\tau$ has network
weight at most $\tau$. Here $H$ is a Hausdorff topological group.

Every Hausdorff [$\mathbb R$-factorizable](real-factorization-narrow.md)
P-group is $\tau$-stable for $\aleph_0\le\tau\le\aleph_1$.

## Proof

Write $\varphi:G\to H$ for the surjective homomorphism and
$\psi:H\to Y$ for the continuous bijection.

*Countable weight.* When $Y$ has a countable base, its points
are $G_\delta$. Thus $\psi\circ\varphi$ is locally constant and
has [countable range](real-factorizable-p-group-partition.md).
The singletons of $H$ give a countable network.

*Choosing tests for weight at most $\aleph_1$.* Take a base
of size at most $\aleph_1$ in $Y$. Index its members containing
$\psi(1)$ by ordinals $i<\omega_1$, allowing repetitions. The
preimage of each under $\psi\circ\varphi$ contains an open
normal subgroup $N_i$ of $G$. Indeed, choose a continuous
real function vanishing at $1$ and equal to one outside that
preimage, using complete regularity of topological groups.
The kernel from real factorisation is open as in the
[partition argument](real-factorizable-p-group-partition.md)
and lies inside the preimage. The intersection of the $N_i$
is contained in $\ker\varphi$, since $\psi$ is injective and
$Y$ is Hausdorff.

*The network.* Put $M_i=\bigcap_{j\le i}N_j$, open by the
P-space property. Take the images under $\varphi$ of all
left cosets of these subgroups. There are at most $\aleph_1$
such sets by [$\omega$-narrowness](real-factorization-narrow.md).

Given $\varphi(x)\in U$ with $U$ open in $H$, choose a continuous
real function on $H$ vanishing at $\varphi(x)$ and equal to one
off $U$. The preimage $C$ of its zero set under $\varphi$ is
clopen in $G$ and contains the whole fibre of $\varphi(x)$.

For $z\notin C$ let $i(z)$ be the first index for which
$x^{-1}z\notin N_{i(z)}$. Such an index exists by the
intersection property. This map is locally constant since
membership in the cosets up through index $i(z)$ is decided
on $zM_{i(z)}$. Extend the map by zero on $C$. It has
[countable range](real-factorizable-p-group-partition.md),
bounded by some $i<\omega_1$. Thus $xM_i\subseteq C$ and
$\varphi(xM_i)\subseteq U$, as required. $\blacksquare$
