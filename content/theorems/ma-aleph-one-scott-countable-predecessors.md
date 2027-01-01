---
name: 'Countable covers by upper cones in locally compact Scott spaces under Martin’s axiom'
kind: general
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.QuasiMartin.countable_predecessors
concerns:
  properties: [scott, locally-compact]
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
In a [locally compact](../properties/locally-compact.md)
[Scott space](../properties/scott.md), let $K\subseteq U$ with $K$
compact and $U$ open. For every family $(x_\alpha)_{\alpha<\omega_1}$
in $K$ there is a countable set $C\subseteq U$ such that each
$x_\alpha$ lies above some point of $C$ in the
[specialisation preorder](../glossary/specialisation-preorder.md).

## Proof

By local compactness choose a compact $L\subseteq U$ with
$K\subseteq\operatorname{int}L$. Starting at $K_0=K$, take compact
sets $K_{n+1}\subseteq\operatorname{int}L$ with
$K_n\subseteq\operatorname{int}K_{n+1}$. At each step finitely
many compact neighbourhoods suffice. Their union over all steps
$W=\bigcup_n K_n$ is open.

Order $W$ by reverse specialisation, so compatibility means having
a common predecessor in $W$. Every infinite subset of a single $K_n$
has two compatible points. Indeed, take a sequence of distinct points
in the subset and use the
[subsequence lower bound](scott-branching-lower-bound.md) in
$K_n\subseteq W$. By the [centred cover theorem](ma-aleph-one-centred-cover.md),
the given family is covered by countably many centred subsets of $W$.

For such a subset $D$, the closed sets $\overline{\{p\}}$ for $p\in D$
have the finite intersection property in $L$. Compactness gives a
common predecessor in $L$. One such choice for each centred set gives
$C$. $\blacksquare$
