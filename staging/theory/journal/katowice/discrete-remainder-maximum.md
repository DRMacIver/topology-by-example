---
name: The maximum of the least member sizes on a clopen
kind: general
concerns:
  operators: [discrete-remainder]
status: lean
lean: TopologyByExample.DiscreteRemainder.isGreatest_minMember_image_patch
---
## Statement

Let $A$ be an infinite subset of $X$ and let
$A^*=\{p\in X^*:A\in p\}$ in the
[discrete remainder](../operators/discrete-remainder.md) $X^*$.
For $m(p)=\min\{|B|:B\in p\}$ one has
$$
\max\{m(p):p\in A^*\}=|A|.
$$

## Proof

The upper bound follows from $A\in p$ for $p\in A^*$.
Take a [uniform ultrafilter](discrete-remainder-uniform.md)
on $A$, for which the minimum is $|A|$. The inclusion of $A$
in $X$ [embeds its remainder](discrete-remainder-injection.md)
as the clopen $A^*$. This open embedding is a local homeomorphism,
so it [preserves the minimum](discrete-remainder-local-invariance.md)
and gives a point attaining the bound. $\blacksquare$
