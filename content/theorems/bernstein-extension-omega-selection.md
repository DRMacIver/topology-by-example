---
name: Selection principles for ω-covers of a Bernstein extension
kind: transfer
operator: bernstein-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.omega-menger, ~arg2.strategically-menger, result.omega-menger]
  - [~arg1.strategically-menger, ~arg2.omega-menger, result.omega-menger]
  - [~arg1.omega-rothberger, ~arg2.strategically-rothberger, result.omega-rothberger]
status: lean
lean: TopologyByExample.BernsteinExtension.wins_omega_of_right
lean_proof: >-
  ⟨TopologyByExample.BernsteinExtension.wins_omega_of_right,
  TopologyByExample.BernsteinExtension.omegaMenger_of_left,
  TopologyByExample.BernsteinExtension.wins_omega_of_right⟩
---
## Statement

Let $X$ and $N$ be nonempty. Suppose that one of them is [ω-Menger](../properties/omega-menger.md) and the other is [strategically Menger](../properties/strategically-menger.md). Then the [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is ω-Menger. If $X$ is [ω-Rothberger](../properties/omega-rothberger.md) and $N$ is [strategically Rothberger](../properties/strategically-rothberger.md), then the extension is ω-Rothberger.

## Proof

The extension is a [continuous image](bernstein-extension-strategically-menger.md) of the product
$L(X)\times N\times F\times\{0,1\}$. Here $L(X)$ is the [private sequence extension](../operators/finite-leaf-extension.md) of $X$, and
$F=\omega_1\cup\{\infty\}$, where the points of $\omega_1$ are isolated and the neighbourhoods of $\infty$ have countable complements.
A continuous image of an ω-Menger space is ω-Menger. Indeed, the preimages of the members of an ω-cover form an ω-cover, and every
finite subset of the image is the image of a finite set. The same argument works for ω-Rothberger spaces.

The spaces $F$ and $\{0,1\}$ are strategically Rothberger: in $F$ the second player first selects a set containing $\infty$ and then
covers the countably many remaining points one after the other. So $F\times\{0,1\}$ is strategically
Rothberger, and hence strategically Menger, as
[products](product-strategically-rothberger.md) of two strategically Rothberger spaces are strategically Rothberger. The space $L(X)$
is [ω-Menger or ω-Rothberger](finite-leaf-extension-selection-principles.md) or
[strategically Menger](finite-leaf-extension-menger-games.md) if $X$ is. A product of an ω-Menger space with a strategically Menger
space [is ω-Menger](product-strategic-omega-selection.md), and a product of an ω-Rothberger space with a strategically Rothberger
space is ω-Rothberger.

If $X$ is ω-Menger and $N$ is strategically Menger, then $N\times F\times\{0,1\}$ [is strategically
Menger](product-strategically-menger.md), and the product with $L(X)$ is ω-Menger. If $X$ is strategically Menger and $N$ is ω-Menger,
then $N\times F\times\{0,1\}$ is ω-Menger, and so is its product with $L(X)$. If $X$ is ω-Rothberger and $N$ is strategically
Rothberger, then $N\times F\times\{0,1\}$ is strategically Rothberger, and the product with $L(X)$ is ω-Rothberger. $\blacksquare$
