---
name: Unbounded functions on spaces of step functions
kind: general
concerns:
  properties: [pseudocompact]
status: lean
lean: TopologyByExample.StepFunctions.exists_unbounded
---
## Statement

Let $K$ be a space that is not [pseudocompact](../properties/pseudocompact.md), and let $p,q\in K$. Then there is a continuous function $F\colon S(K)\to\mathbb R$ on the [space of step functions](../glossary/step-functions-omega-one.md) that is not bounded above and satisfies $F(s_a^{p,q})=0$ for every countable ordinal $a$.

## Proof

Let $g\colon K\to\mathbb R$ be continuous and unbounded. Let $F(f)=|g(f(\omega_1))-g(q)|$. This function is continuous. It is zero for $f=s_a^{p,q}$, because $s_a^{p,q}(\omega_1)=q$. The constant function with the value $k$ is mapped to $|g(k)-g(q)|$, and these numbers are not bounded above. $\blacksquare$
