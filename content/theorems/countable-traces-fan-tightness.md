---
name: 'Transferring fan tightness by matching neighbourhoods on countable sets'
kind: general
concerns:
  properties: [countable-tightness, countable-fan-tightness, countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.CountableTraces.fan
---
## Statement

Suppose $X$ is [countably tight](../properties/countable-tightness.md)
and, as in the [neighbourhood test for $\alpha$-properties](countable-traces-alpha.md),
each countable subspace $S$ admits an injection into $Y$ inducing
the neighbourhoods at any one prescribed point of $S$.

If $Y$ has [countable fan tightness](../properties/countable-fan-tightness.md)
then so does $X$. The same holds for
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Let $x$ belong to the closure of each $A_n\subseteq X$.
Choose countable $B_n\subseteq A_n$ with $x\in\overline{B_n}$
and put $S=\{x\}\cup\bigcup_n B_n$. Choose the injection $f:S\to Y$
for $x$. For every $B\subseteq S$ we have
\[
 x\in\overline B \quad\Longleftrightarrow\quad
 f(x)\in\overline{f[B]},
\]
since neighbourhoods at $x$ in $S$ are induced by $f$.
Make the required finite selections from $f[B_n]$, taking one point
per row in the strong case. The union has $f(x)$ in its closure, so
the inverse images give the desired selections at $x$.
$\blacksquare$
