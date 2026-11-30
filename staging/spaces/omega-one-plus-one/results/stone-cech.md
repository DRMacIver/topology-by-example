---
name: 'The space is the Stone–Čech compactification of $\omega_1$'
status: lean
lean: TopologyByExample.OmegaOnePlusOne.exists_homeomorph_stoneCech
order: 4
---
## Statement

Let $\beta\omega_1$ be the Stone–Čech compactification of $\omega_1$: a compact
Hausdorff space with a continuous map $u : \omega_1 \to \beta\omega_1$ such that every
continuous map from $\omega_1$ to a compact Hausdorff space $Y$ factors as $G \circ u$
for a unique continuous $G : \beta\omega_1 \to Y$. Then there is a homeomorphism
$e : [0, \omega_1] \to \beta\omega_1$ with $e(x) = u(x)$ for every $x \in \omega_1$.

## Proof

By the result that [continuous maps on $\omega_1$ into compact Hausdorff spaces extend](extension.md),
$u$ extends to a continuous map $e : [0, \omega_1] \to \beta\omega_1$. The inclusion
$\omega_1 \to [0, \omega_1]$ is continuous and $[0, \omega_1]$ is compact Hausdorff, so it
factors as $\psi \circ u$ for a continuous $\psi : \beta\omega_1 \to [0, \omega_1]$.

The continuous map $\psi \circ e$ fixes every point of $\omega_1$, since
$\psi(e(x)) = \psi(u(x)) = x$. The set $\omega_1$ is dense in $[0, \omega_1]$, as
$\omega_1$ is [not compact](../../omega-one/compact.md), so every neighbourhood of the point
$\omega_1$ meets it. Two continuous maps into a Hausdorff space that agree on a dense set
are equal, so $\psi \circ e$ is the identity.

The continuous map $e \circ \psi : \beta\omega_1 \to \beta\omega_1$ satisfies
$e(\psi(u(x))) = e(x) = u(x)$, so $e \circ \psi \circ u = u$. The identity map also
satisfies this, so by the uniqueness in the factorisation of $u$ through itself,
$e \circ \psi$ is the identity. Hence $e$ is a homeomorphism with inverse $\psi$.
$\blacksquare$
