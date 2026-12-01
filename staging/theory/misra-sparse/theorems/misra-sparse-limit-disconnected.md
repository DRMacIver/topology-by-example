---
name: Disconnectedness of the sparse Misra attachment limit
kind: general
status: lean
lean: TopologyByExample.MisraSparse.not_connectedSpace
concerns:
  spaces: [misra-e0]
references:
- source: misra-1972
  locator: Example 5.3 and Theorem 5.4, pp. 358–360
  note: The sparse attachment pattern described here admits a nonconstant continuous
    Boolean-valued function, contrary to the printed connectedness assertion.
---
## Statement

Let $e:\omega_1\to\omega_1$ be injective. In a copy of [Misra's $E_0$](../spaces/misra-e0/index.md), a *strand* is either the family $(c_\beta)_{\beta<\omega_1}$ or one of the families $(a_{\alpha\beta})_{\beta<\omega_1}$ and $(b_{\alpha\beta})_{\beta<\omega_1}$ for a fixed $\alpha$.

Start with one copy of $E_0$. Along each strand $(d_\beta)$, attach a fresh copy of $E_0$ with its first and second apices identified respectively with the two points of each ordered pair
$$
(d_\beta,d_{\beta+1})\qquad\text{and}\qquad(d_{e(\beta)},d_\beta).
$$
At each later step, apply this rule only to the strands in the copies added at the preceding step. Each attachment has the quotient topology. Take the quotient of the disjoint union of all finite stages by the successive bonding identifications, again with the quotient topology. This limit is not connected.

The increasing enumeration of the countable limit ordinals is one possible $e$. In that case the second pair is $(d_\gamma,d_{i(\gamma)})$, where $i$ is the inverse enumeration.

## Proof

There is a countable set $C\subseteq\omega_1$ containing $0$ such that membership in $C$ is preserved in both directions by successor and by $e$. To construct it, close $\{0\}$ under the two injections and chosen inverse functions. The set of values of finite words in these four functions is countable. Injectivity ensures that a chosen inverse recovers each point from its image, giving both directions of invariance.

In the initial copy, let $U=\{a_{0\beta}:\beta\in C\}$. This is open because its cells are isolated, and closed because it is countable in a Hausdorff P-space. Its Boolean indicator is continuous, takes value $1$ at $a_{00}$ and value $0$ at the first apex. The invariance of $C$ makes it agree at every attachment pair in its strand; all other strands miss $U$.

Extend the indicator constantly over each attached copy, using the common value at its attachment endpoints. This gives a continuous function on the quotient. At every subsequent stage, each selected pair lies within a copy on which the preceding function is already constant, so the same extension applies again. The functions agree along the bonding maps and therefore descend to a continuous Boolean-valued function on the limit. Its two initial values remain different. A connected space admits no such function. $\blacksquare$
