---
name: Stone–Čech remainder of discrete $\omega_1$
aliases: [$\omega_1^*$]
construction: {operator: discrete-remainder, args: [omega-one]}
lean:
  type: TopologyByExample.OmegaOneRemainder
  module: TopologyByExample.Spaces.OmegaOneRemainder
references:
- source: rodrigues-katowice
  locator: Introduction
forms:
  subject: the Stone–Čech remainder of discrete $\omega_1$
---
## Definition

Delete the principal ultrafilters from the [Stone–Čech compactification of discrete $\omega_1$](../stone-cech-omega-one/index.md). The remaining subspace $\omega_1^*$ consists of all free ultrafilters on $\omega_1$. Its basic clopen sets are $A^*=\{u:A\in u\}$ for $A\subseteq\omega_1$.

## Description

The space is [compact](compact.md) and [Hausdorff](t2.md). Its clopen sets distinguish it [up to homeomorphism](results/katowice.md) from the [remainder of the natural numbers](../stone-cech-remainder/index.md).
