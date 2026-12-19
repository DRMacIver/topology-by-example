---
name: Separable countable dense homogeneous spaces have open orbits
kind: implication
hypotheses:
  - separable
  - countable-dense-homogeneous
conclusion: open-orbits
status: lean
lean: TopologyByExample.SeparableCdhOrbits.openOrbits
---
## Statement

Every [separable](../properties/separable.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md) space has
[open homeomorphism orbits](../properties/open-orbits.md).

## Proof

Fix a countable dense set $A$. Every countable dense set $D$ meets every orbit: given $x$, a
homeomorphism carrying $D$ onto $D\cup\{x\}$ sends some point of $D$ to $x$. Consequently, for
an orbit $O$ the countable set $A\setminus O$ is not dense, so
$V_O = X\setminus\overline{A\setminus O}$ is a nonempty open set with $A\cap V_O\subseteq O$.

Suppose an orbit $O$ had empty interior. Then $Z = V_O\setminus O$ is dense in $V_O$. For a point
$z$ with orbit $O_z$, the nonempty open set $V_{O_z}$ contains a point $a\in A$; then $a\in O_z$,
so some homeomorphism $h_z$ has $h_z(a) = z$. Thus $U_z = h_z(V_{O_z})$ is an open neighbourhood
of $z$, and $C_z = h_z(A\cap V_{O_z})$ is a countable subset of $O_z$ that is dense in $U_z$. Let
$G = \bigcup_{z\in Z} U_z$. For each point of $A\cap G$ choose one $z\in Z$ with that point in
$U_z$, and let $C$ be the union of the corresponding countably many sets $C_z$. The closure of
$C$ contains $A\cap G$, hence $G$ and $Z$, hence $V_O$. The countable set
$(A\setminus O)\cup C$ is therefore dense, yet it misses $O$, because each $C_z$ with
$z\notin O$ lies in the orbit $O_z\neq O$. This contradicts the first step.

So every orbit $O$ has an interior point $w$. If $y = g(w)$ is any point of $O$, then $g$ maps a
neighbourhood of $w$ inside $O$ onto a neighbourhood of $y$ inside $O$. Hence $O$ is open.
$\blacksquare$
