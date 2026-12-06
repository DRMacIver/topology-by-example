---
name: Spaces containing a copy of $\beta\mathbb{N}$ do not have countable tightness
kind: implication
hypotheses:
- contains-beta-nat
conclusion: ~countable-tightness
status: lean
lean: TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight
---
## Statement

No space with [countable tightness](../properties/countable-tightness.md) [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md).

## Proof

Countable tightness is hereditary, so it suffices to show that $\beta\mathbb{N}$ fails countable tightness. Construct by transfinite recursion along $\omega_1$ a strictly almost-decreasing tower $(A_\alpha)_{\alpha < \omega_1}$ of infinite subsets of $\mathbb{N}$ (splitting at successor stages and taking pseudo-intersections at countable limit stages), and pick a free ultrafilter $u_\alpha \in \beta\mathbb{N}$ containing $A_\alpha \setminus A_{\alpha+1}$. By compactness the closed tails $\overline{\{u_\gamma : \beta \le \gamma < \omega_1\}}$ have a common point $p \in \overline{\{u_\alpha : \alpha < \omega_1\}}$. Any countable subset $C \subseteq \{u_\alpha\}$ is bounded below some $\beta < \omega_1$; then $p$ lies in the basic clopen set $\widehat{A_\beta}$ whereas every element of $C$ lies outside it, so $p \notin \overline{C}$. $\blacksquare$
