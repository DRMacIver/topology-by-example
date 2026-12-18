---
name: The Fréchet–Urysohn property in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: frechet-urysohn
status: lean
lean: TopologyByExample.PrivateExtension.frechet_iff
---
## Statement

The [private extension](../operators/private-extension.md) is Fréchet–Urysohn
if and only if $X$ is Fréchet–Urysohn.

## Proof

Let $x$ lie in the closure of $A$ in the extension. If $x$ is a leaf,
use the constant sequence at $x$. Otherwise $x$ lies in the closure of
$\pi(A)$ in $X$. Given a sequence in $\pi(A)$ converging to $x$, lift
each term to a point of $A$. The lifted sequence converges to $x$, since
each neighbourhood of $x$ contains $E(U)$ for a neighbourhood $U$ of $x$
in $X$. The converse follows by restricting to the original subspace. $\blacksquare$
