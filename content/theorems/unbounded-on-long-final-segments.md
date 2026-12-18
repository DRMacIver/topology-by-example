---
name: Self-maps homotopic to the identity on long final segments
kind: general
concerns:
  properties: [linearly-orderable, h-space, contractible]
status: lean
lean: TopologyByExample.LongLineMultiplication.unbounded
---
## Statement

Let $L$ be a conditionally complete linear order with the order topology,
no greatest element, and an upper bound for every countable subset.
If $f:L\to L$ is homotopic to the identity, its image on every final
segment $[a,\infty)$ is unbounded above.

## Proof

First, countably many closed unbounded sets have common points above
any prescribed bound. Start above the bound and, at each step, pick in
each set a point above the current term. Take a common upper bound
for these choices as the next term. The sequence has a supremum to
which the choices in each closed set converge.

Suppose instead that $f(x)\le b$ whenever $x\ge a$. Let $F$ be a
homotopy from the identity to $f$, and take a countable dense set $D$
of times. At each $t\in D$ for which some closed set
$\{x:F(t,x)\le u\}$ is unbounded above, choose one such set and call
the corresponding level $u_t$. Choose $c$ above $a,b$ and all these
$u_t$, and take $c<d<e$.

For each remaining $t\in D$, the set $\{x:F(t,x)\le e\}$ is bounded
above. Choose $x$ in all the selected closed unbounded sets above
$e$ and above all these latter bounds. Then $F(t,x)$ avoids $(c,e)$
at times in $D$ and hence at all times. Yet the path starts above $e$
and ends below $c$, so it must pass through $d$. $\blacksquare$
