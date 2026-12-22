---
name: Porcupine of sine continuum networks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Porcupine.Network
  module: TopologyByExample.Spaces.NetworkPorcupine
forms:
  subject: the porcupine of sine continuum networks
---
## Definition

Fix a point $o$ of the [sine continuum network](../sine-continuum-network/index.md) $G$.
Use $G$ as a spine and attach a copy of $G$ to each $x$ by identifying
its point $o$ with $x$. In coordinates the spine is $G\times\{o\}$
and the arms are $\{x\}\times G$.

Off the spine use the ordinary neighbourhoods in the punctured arm.
At $(x,o)$ take as basic neighbourhoods
$$
(\{x\}\times V)\cup ((U\setminus\{x\})\times G)
$$
for open neighbourhoods $U$ of $x$ and $V$ of $o$.
