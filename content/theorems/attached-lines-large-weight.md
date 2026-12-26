---
name: "An injective path forces large weight after attaching lines"
kind: general
concerns:
  operators: [attached-lines]
  properties: [weight-at-most-c]
status: lean
lean: TopologyByExample.AttachedLines.not_smallWeight
---
## Statement

If a continuous injection $f:[0,1]\to X$ exists, then $L(X)$ with
[attached lines](../operators/attached-lines.md) has
[weight](../properties/weight-at-most-c.md) greater than $\mathfrak c$.

## Proof

Suppose a basis has size at most $\mathfrak c$. Well order its members
containing $(f(0),0)$ in order type at most the initial ordinal of
$\mathfrak c$. Each contains the origins above $f([0,\varepsilon))$
for some $\varepsilon>0$. Since $f$ is injective, this gives
$\mathfrak c$ choices of line. At each step choose a previously unused
line and a nonzero point of the corresponding basic set on that line.

The chosen points form a closed set by the two trace tests. Its
complement is a neighbourhood of $(f(0),0)$ containing no basic
neighbourhood of that point, a contradiction. $\blacksquare$
