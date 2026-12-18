---
name: Asymmetric suspension
arity: 1
lean: TopologyByExample.DecoratedSuspension.AsymmetricSuspension {arg1}
notation: 'S_{\mathrm{asym}}({arg1})'
phrase: the asymmetric suspension of {arg1}
---
## Definition

The **asymmetric suspension** $S_{\mathrm{asym}}(X)$ is obtained from $X$ by adjoining
three new points $p$, $q_0$ and $q_1$, ordered so that $q_0 < q_1$ while $p$ is
incomparable with $q_0$ and $q_1$. A subset $U \subseteq S_{\mathrm{asym}}(X)$ is open
if and only if $U \cap X$ is open in $X$, $U \cap \{p, q_0, q_1\}$ is an upper set
(meaning $q_0 \in U$ implies $q_1 \in U$), and whenever $U$ meets $\{p, q_0, q_1\}$ it
contains all of $X$.

Equivalently, $S_{\mathrm{asym}}(X)$ is the left ordinal sum of $X$ with the disjoint
union of a one-point poset $\{p\}$ and a two-element chain $\{q_0 < q_1\}$.

## Notes

Collapsing $\{q_0, q_1\}$ to a single pole gives a strong deformation retraction onto
the [two-pole extension](two-pole-extension.md) $S(X)$, so $S_{\mathrm{asym}}(X)$ has
the same singular homology and homotopy type as $S(X)$: it is
[simply connected](../theorems/asymmetric-suspension-simply-connected.md) whenever $X$ is
nonempty and path connected, and preserves
[acyclicity](../theorems/asymmetric-suspension-acyclic.md).

Because $p$ and $q_0$ are the only closed points, and $q_1$ specialises to $q_0$ but not
to $p$, every self-homeomorphism fixes each of $p$, $q_0$ and $q_1$ individually. Hence
$S_{\mathrm{asym}}(X)$ always has the
[homeomorphism fixed-point property](../theorems/asymmetric-suspension-homeomorphism-fixed-point-property.md),
and restriction to $X$ gives $\operatorname{Homeo}(S_{\mathrm{asym}}(X)) \cong \operatorname{Homeo}(X)$,
so $S_{\mathrm{asym}}(X)$ is [rigid](../theorems/asymmetric-suspension-rigid.md) if and
only if $X$ is rigid.
