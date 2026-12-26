---
property: contains-beta-nat
value: true
when: [single, large]
status: lean
lean: TopologyByExample.BinaryChevron.containsBetaNat
---
The [top level](../results/top-level.md) carries the product topology
on $\{0,1\}^I$. Choose distinct coordinates $i_A$ for all
$A\subseteq\mathbb N$. Send an ultrafilter $p$ on $\mathbb N$ to the
full branch whose bit at $i_A$ is one exactly when $A\in p$, putting
zero on unused coordinates. This is injective. In
[$\beta\mathbb N$](../../../spaces/stone-cech-naturals/index.md) the sets
$\{p:A\in p\}$ are clopen and form a base. They are precisely the
preimages of the designated one-bit requirements, so the map is
an embedding. $\blacksquare$
