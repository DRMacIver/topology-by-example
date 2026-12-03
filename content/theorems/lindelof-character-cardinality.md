---
name: Cardinality bounded by Lindelöf degree and character
kind: general
status: lean
lean: TopologyByExample.CardinalFunctions.cardinal_le_two_power_lindelofDegree_mul_character
references:
  - {source: juhasz-1980-cardinal, locator: 'p. 6, Definition 1.8; p. 7, Definition 1.14; p. 31, corollary after Theorem 2.27', note: 'The proof here directly closes off small neighbourhood families.'}
---
## Statement

The *Lindelöf degree* $L(X)$ is the least infinite cardinal $\lambda$ such
that every open cover of $X$ has a subcover of cardinality at most $\lambda$.
Write $\chi(X)$ for the [character](local-character-bases.md) of $X$.

Every [Hausdorff](../properties/t2.md) space satisfies
$$|X|\le 2^{L(X)\cdot\chi(X)}.$$

## Proof

If $X$ is empty, the inequality holds. Otherwise put
$\kappa=L(X)\cdot\chi(X)$ and $\mu=2^\kappa$. Local bases are nonempty,
so $\kappa$ is infinite and bounds both $L(X)$ and $\chi(X)$.
Fix a point $x_0$ and an open local base $\mathcal B_x$ of size at most
$\kappa$ at each $x\in X$.

*Construction of a small closed set.* Recursively, for $\alpha<\kappa^+$,
let $P_\alpha=\bigcup_{\beta<\alpha}H_\beta$. For every family of at most
$\kappa$ members of $\bigcup_{x\in P_\alpha}\mathcal B_x$ whose union is
not $X$, select one point outside that union. Let $H_\alpha$ be the closure
of $P_\alpha$, $x_0$ and these selected points together.

Inductively $|P_\alpha|\le\mu$: there are at most $\kappa$ earlier stages,
each of size at most $\mu$. There are at most $\mu$ available basic
neighbourhoods and at most $\mu^\kappa=\mu$ families to consider.
The [closure cardinality bound](closure-cardinality-character.md) gives
$|H_\alpha|\le\mu$. Thus $H=\bigcup_{\alpha<\kappa^+}H_\alpha$ also
has cardinality at most $\mu$.

The set $H$ is closed. If $x\in\overline H$, the
[small closure-subset theorem](character-small-closure-witness.md) gives
$A\subseteq H$ with $|A|\le\kappa$ and $x\in\overline A$.
The stages needed to contain $A$ have a strict upper bound below $\kappa^+$.
Indeed, the union of at most $\kappa$ initial segments, each of size at most
$\kappa$, cannot exhaust $\kappa^+$. Consequently $A$ is contained in
one $H_\alpha$, which is closed, and $x\in H_\alpha\subseteq H$.

*The construction exhausts $X$.* Suppose $q\notin H$. For each $x\in H$,
Hausdorffness allows us to choose $B_x\in\mathcal B_x$ with $q\notin B_x$. Since $H$ is closed,
its open covers have subcovers of size at most $L(X)$: add $X\setminus H$
to obtain a cover of $X$ and then discard it from the selected subcover.
Choose at most $\kappa$ of the sets $B_x$ covering $H$.

Their centres all occur before some stage $\alpha<\kappa^+$. Their union
misses $q$, so the construction places in $H_\alpha$ a point outside that
union. This contradicts its being a cover of $H$. Therefore $H=X$, proving
$|X|\le\mu$. $\blacksquare$
