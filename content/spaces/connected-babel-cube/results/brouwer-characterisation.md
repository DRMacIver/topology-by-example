---
name: A Brouwer-type characterisation among second-countable connected spectral spaces
status: lean
lean: TopologyByExample.BabelCubeBrouwer.connectedBabelCube_nonempty_homeomorph_iff_brouwer
order: 17
---
## Statement

Let $X$ be a [second-countable](../../../properties/second-countable.md)
[spectral](../../../properties/spectral.md) space. Then $X$ is homeomorphic to the connected Babel
cube $\mathcal{C}$ if and only if:

1. $X$ is nonempty and [connected](../../../properties/connected.md);
2. every finite family of compact open subsets of $X$ depends on a finite T₀ direct factor of $X$,
   meaning that for every finite collection $S$ of compact open subsets of $X$ there exist a finite
   T₀ space $G$, a topological space $Y$, and a homeomorphism $e : X \to G \times Y$ such that
   every $U \in S$ has the form $e^{-1}(V \times Y)$ for some open subset $V \subseteq G$; and
3. every nonempty connected finite T₀ space is a direct factor of $X$, meaning that for every
   nonempty connected finite T₀ space $F$ there exists a topological space $Y$ with
   $X \cong F \times Y$.

## Proof

*If $X \cong \mathcal{C}$.* Connectedness passes along homeomorphisms, and the connected Babel cube
is [arc connected](../arc-connected.md), hence connected. Splitting off a coordinate homeomorphic
to a given nonempty connected finite T₀ space gives (3), and splitting off the finite union of the
coordinate sets on which a finite family of compact open subsets depends gives (2).

*If $X$ satisfies (1), (2), and (3).* As proved in
[the Brouwer-type characterisation of the Babel cube](../../babel-cube/results/brouwer-characterisation.md),
condition (2) implies that $X$ is homeomorphic to a countable product $\prod_{n \in \mathbb{N}}
G_n$ of nonempty finite T₀ spaces. Each $G_n$ is a continuous image of the connected space $X$ under
projection and is therefore connected.

Decompose each finite connected T₀ space $G_n$ into directly indecomposable finite connected T₀
factors, discarding singletons, to express $X \cong \prod_{i \in I} A_i$ as a countable product of
directly indecomposable nonempty connected finite T₀ spaces. Fix any directly indecomposable
nonempty connected finite T₀ space $D$ and any integer $r \ge 1$. By condition (3), $X \cong
D^r \times Y$ for some topological space $Y$, which is T₀ as a subspace of $X$. Restricting this
order isomorphism of specialisation orders to a component for finite zigzags of comparabilities and
applying Hashimoto's strict refinement theorem matches each of the $r$ copies of $D$ to a distinct
factor $A_i$ order-isomorphic to $D$. Because $r$ is arbitrary, every directly indecomposable
nonempty connected finite T₀ type occurs infinitely often among the $A_i$. The same holds for the
connected Babel cube $\mathcal{C}$. Pairing the countably infinite multiplicity classes of each
indecomposable type produces a homeomorphism $X \cong \mathcal{C}$. $\blacksquare$

Condition (2) is equivalent to requiring that every spectral map from $X$ to a finite T₀ space
factors through a projection $X \cong G \times Y \to G$ onto a finite T₀ direct factor.

Neither (2) nor (3) can be omitted or weakened to retractions. Taking $S_\omega = \mathbb{N} \cup
\{\infty\}$ with the Scott topology whose nonempty open sets are the rays $[n, \infty]$
($n \in \mathbb{N}$), the product $\mathcal{C} \times S_\omega$ is a nonempty connected
second-countable spectral space satisfying (3) in which every point has a base of open
neighbourhoods homeomorphic to $\mathcal{C} \times S_\omega$; yet it has an infinite totally
ordered specialisation interval $\{c\} \times S_\omega$ and so is not homeomorphic to any product
of finite T₀ spaces, in particular not to $\mathcal{C}$. Conversely, adjoining a two-point chain
$m_P < a_P < b_P$ above a chosen point $m_P$ of each factor $P$ of $\mathcal{C}^{\mathbb{N}}$
gives a countable product of nonempty connected finite T₀ spaces (satisfying (1) and (2)) in which
every nonempty connected finite T₀ space is a retract of every nonempty open subset, yet at the
maximal tuple $(b_P)$ every lower cover sits in the middle of a three-point interval ending at
$(b_P)$, ruling out a homeomorphism with $\mathcal{C}$.
