---
name: 'Expanding a whole label class'
order: 20
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.Carrier.expanded
---
## Statement

Suppose $G$ is open in $K$ and contains every point of $K$ with
label $b$. If $b\in\overline U$ in $Y$, then all but countably many
full fibres contain a point in $G$ with label in $U$.

## Proof

Put $F=K\setminus G$, closed in $X$. Only countably many codes can
have $(a,b)$ in the product closure of $F$. Otherwise
[selection near $b$](selection.md), applied to $F\cap q^{-1}(U_n(b))$,
gives a limit in $F$ with label $b$.

For any remaining full fibre, choose a product neighbourhood of
$(a,b)$ missing $F$. It contains a point of that fibre with label
in $U$. This point belongs to $G$. $\blacksquare$
