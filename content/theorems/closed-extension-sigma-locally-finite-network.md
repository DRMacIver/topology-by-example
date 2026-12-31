---
name: σ-locally finite networks on closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: sigma-locally-finite-network
status: lean
lean: TopologyByExample.ClosedExtension.sigmaLocallyFiniteNetwork_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+=X\cup\{p\}$
has a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
if and only if $X$ does.

## Proof

Write a network of $X$ as a countable union of locally finite families.
Adjoin $\{p\}$ to each family. The enlarged families are locally finite.
Indeed, $p$ has the open neighbourhood $\{p\}$, and at any $x\in X$
one can add $p$ to a neighbourhood witnessing local finiteness in $X$.
The enlarged network works at $p$ by the singleton and at $x\in X$
by taking traces of open neighbourhoods on $X$.

Conversely, a network of $X^+$ restricts to a network of
[$X$](closed-extension-closed-subspace.md). For $x\in X$ in an open
set $V$ of $X$, take the trace of a network member containing $x$ and
contained in $V\cup\{p\}$. Taking traces preserves local finiteness
since one can also restrict the witnessing neighbourhoods. $\blacksquare$
