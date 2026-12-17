---
name: Infinite ascending specialisation chains
status: lean
lean: TopologyByExample.BabelCubeRefinement.connectedBabelCube_exists_infinite_specializes_chain
order: 20
---
## Statement

The connected Babel cube $\mathcal{C}$ contains an infinite strictly ascending specialisation chain,
that is, an injective sequence $(c_n)_{n \in \mathbb{N}}$ in $\mathcal{C}$ such that
$c_m \in \overline{\{c_n\}}$ whenever $m \le n$.

## Proof

Because $\mathcal{C}$ is [homeomorphic to its countable power](power.md) and has the
[Sierpiński space](../../sierpinski-space/index.md) as a factor, $\mathcal{C}$ is homeomorphic to
$S^{\mathbb{N}} \times Z$ for some nonempty space $Z$, where $S = \{0, 1\}$ has open sets
$\emptyset$, $\{1\}$, and $\{0, 1\}$ (so $0 \in \overline{\{1\}}$). Fix $z \in Z$ and define
$f_n \in S^{\mathbb{N}}$ by $f_n(k) = 1$ for $k < n$ and $f_n(k) = 0$ for $k \ge n$. The sequence
$(f_n, z)$ is injective because $f_m(m) = 0 \ne 1 = f_n(m)$ for $m < n$. For $m \le n$ we have
$f_m(k) \in \overline{\{f_n(k)\}}$ at every coordinate $k \in \mathbb{N}$, so
$(f_m, z) \in \overline{\{(f_n, z)\}}$ in the product topology. Transporting this sequence along
the homeomorphism $S^{\mathbb{N}} \times Z \cong \mathcal{C}$ gives the required chain. $\blacksquare$

This contrasts with the obstruction used in
[the Brouwer-type characterisation of $\mathcal{C}$](brouwer-characterisation.md): every totally
ordered specialisation *interval* $[x, y]$ in a product of finite T₀ spaces is finite, whereas
unbounded strictly ascending chains exist because the interval between $c_0$ and the pointwise
supremum $(1, 1, \dots)$ contains the whole cube $S^{\mathbb{N}}$ and is not totally ordered.
