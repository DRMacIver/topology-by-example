---
name: The Fréchet–Urysohn property of shared extensions
kind: transfer
operator: shared-extension
rule: iff-all
property: frechet-urysohn
status: lean
lean: TopologyByExample.SharedExtension.frechet_iff
---
## Statement

The [shared extension](../operators/shared-extension.md) is Fréchet–Urysohn
if and only if $X$ is Fréchet–Urysohn.

## Proof

Suppose $X$ is Fréchet–Urysohn and $x\in\overline S$ in the extension.
For an isolated $x$ take the constant sequence at $x$. For $x\in X$,
any shared point in $S$ gives a constant sequence converging to $x$.
Otherwise, testing against $E(U)$ shows that $x$ lies in the closure
in $X$ of $(S\cap X)\cup\{y:l_y\in S\}$. It lies in the closure of at
least one of these sets. Choose a sequence from that set converging
to $x$ and, in the second case, replace each term by its leaf. The
result converges to $x$ in the extension. The converse follows by
restriction to the subspace $X$. $\blacksquare$
