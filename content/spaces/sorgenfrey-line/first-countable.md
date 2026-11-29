---
value: true
status: lean
lean: TopologyByExample.SorgenfreyLine.instFirstCountableTopology
---
## Proof

At $x$, the intervals $[x, x + 1/n)$, $n \ge 1$, are open neighbourhoods. A
neighbourhood $N$ of $x$ contains a basic $[a, b) \ni x$, so $a \le x < b$, and
then $[x, x + 1/n) \subseteq [a, b) \subseteq N$ once $1/n < b - x$.
$\blacksquare$

(Also proved in Mathlib's `Counterexamples.SorgenfreyLine`, from which the
Lean proof is adapted; it uses the intervals $[x, r)$ with $r$ rational.)
