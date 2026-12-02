---
name: Injective ordinal codes with countable levels
status: lean
lean: TopologyByExample.TodorcevicStrongS.ordinalCode_properties
order: 2
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

Each $q_\beta$ is injective on $\beta$. For each $\alpha<\omega_1$, the restrictions $q_\beta\mathbin{\upharpoonright}\alpha$, with $\beta\geq\alpha$, form a countable family.

## Proof

Within a fibre of $e_\beta$, the rank $r_\beta(\gamma)$ strictly increases with $\gamma$. The fibres are finite, so these ranks are natural numbers. Pairing the fibre value with its rank therefore gives an injection.

For fixed $\alpha$, every $e_\beta\mathbin{\upharpoonright}\alpha$ differs from $e_\alpha$ at only finitely many places. There are countably many finite subsets of $\alpha$ and countably many assignments of natural numbers to each one. Thus there are countably many possible restrictions. The rank of a point below $\alpha$ depends only on values at earlier points and that point, so $q_\beta\mathbin{\upharpoonright}\alpha$ is determined by $e_\beta\mathbin{\upharpoonright}\alpha$. $\blacksquare$
