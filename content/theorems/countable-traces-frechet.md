---
name: 'Transferring the Fréchet property by matching neighbourhoods on countable sets'
kind: general
concerns:
  properties: [countable-tightness, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.CountableTraces.frechet
---
## Statement

Suppose $X$ is [countably tight](../properties/countable-tightness.md)
and, as in the [neighbourhood test for $\alpha$-properties](countable-traces-alpha.md),
each countable subspace $S$ admits an injection into $Y$ inducing
the neighbourhoods at any one prescribed point of $S$.
If $Y$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md)
then so is $X$.

## Proof

Let $x\in\overline A$ in $X$. Choose a countable $B\subseteq A$
with $x\in\overline B$, put $S=B\cup\{x\}$ and take the injection
$f:S\to Y$ for $x$. Then $f(x)\in\overline{f[B]}$, so some sequence
in $f[B]$ converges to $f(x)$. Its inverse image sequence converges
to $x$ since inverse images of neighbourhoods of $f(x)$ form a
local base at $x$ in $S$.
$\blacksquare$
