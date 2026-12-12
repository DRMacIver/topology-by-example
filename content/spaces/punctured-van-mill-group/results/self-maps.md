---
name: Constant maps and the identity
status: lean
lean: TopologyByExample.VanMill.Punctured.classified
order: 10
references:
- {source: van-mill-1983-translations, locator: "Remark after Theorem 6.1 under CH, strengthened here"}
---
## Statement

Every continuous
map $P\to P$ is constant or the identity.

## Proof

View the map as taking values in $H$. The
[constant-or-translation theorem](../../van-mill-boolean-group/results/self-maps.md)
applies with $A=\{0\}$. A translation by $a\ne 0$ sends $a\in P$ to $0$,
so only the identity translation is possible. $\blacksquare$
