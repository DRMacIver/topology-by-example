---
name: Rigidity after any one-point deletion
status: lean
lean: TopologyByExample.VanMill.rigid_compl
order: 70
references:
- {source: van-mill-1983-translations, locator: "Theorem 6.1"}
---
## Statement

For every $p\in H$, the subspace $H\setminus\{p\}$ is rigid.

## Proof

By the [extension theorem](extension.md), every homeomorphism of the
puncture agrees there with a translation by some $a$. Its image omits
exactly $p+a$, so $p+a=p$ and $a=0$. $\blacksquare$
