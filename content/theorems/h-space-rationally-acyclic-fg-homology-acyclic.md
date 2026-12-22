---
name: Integral acyclicity of rationally acyclic H-spaces with finitely generated homology
kind: implication
hypotheses: [h-space, rationally-acyclic, finitely-generated-homology]
conclusion: acyclic
status: lean
lean: TopologyByExample.CWComplexes.hSpace_fg_rational_acyclic
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md)
[H-space](../properties/h-space.md) with
[finitely generated total homology](../properties/finitely-generated-homology.md)
is [acyclic](../properties/acyclic.md).

## Proof

Write $H_n=H_n(X;\mathbb Z)$. In positive degrees each $H_n$ is finite.
Indeed, every integral cycle bounds over the rationals, so clearing
denominators shows that its class has finite order. Each group is
finitely generated and the groups vanish in sufficiently high degrees.

Fix a prime $p$. Let $K_n$ be the kernel of multiplication by $p$
on $H_n$. For $n>0$ its size is the index of $pH_n$ in $H_n$.
The [calculation modulo an integer](homology-modulo-integer-two-degrees.md)
therefore gives, for $n\ge 0$,
$$
  |H_{n+1}(X;\mathbb F_p)|=|K_n|\,|K_{n+1}|.
$$
Each factor is a power $p^{r_i}$. We have $r_0=0$ since
$H_0\cong\mathbb Z$, and $r_i=0$ for all sufficiently large $i$.
The mod-$p$ Betti number in degree $n+1$ is $r_n+r_{n+1}$,
so the positive-degree terms cancel in the alternating sum.
The Euler characteristic over $\mathbb F_p$ is consequently one.

If any positive-degree mod-$p$ homology were nonzero, the
[graded trace argument](path-connected-h-space-fg-homology-euler-zero.md)
over $\mathbb F_p$ would force this Euler characteristic to vanish
in $\mathbb F_p$. Indeed the commutator identity in the first such
degree works over any field, and the total mod-$p$ homology here is
finite-dimensional. Hence the positive-degree mod-$p$ groups vanish
for every prime $p$. The displayed formula implies that no $H_n$
with $n>0$ contains an element of prime order, so each is trivial.
$\blacksquare$
