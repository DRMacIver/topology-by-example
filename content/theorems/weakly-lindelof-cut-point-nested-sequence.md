---
name: Nested closed sets in weakly Lindelöf cut-point spaces
kind: general
concerns: {properties: [weakly-lindelof, cut-point-space]}
status: lean
lean: TopologyByExample.CutPointSpace.escaping
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[cut-point space](../properties/cut-point-space.md) has a sequence of closed sets
$F_n$ with nonempty interiors such that
$$F_{n+1}\subseteq\operatorname{int}F_n,\qquad \bigcap_n F_n=\varnothing.$$

## Proof

Use the closed sides $D_p$ in the
[proof for quasi-H-closed spaces](cut-point-space-implies-not-quasi-h-closed.md).
Some nonempty chain of them has empty intersection. Indeed, if every
nonempty chain had a common point, the closed-point argument there would
give every such chain a lower bound. The resulting minimal side would
contain a strictly smaller one.

Each $D_p$ contains a nonempty open side $V_p$ and differs from it
only by $p$. If $D_q\subsetneq D_p$, then $p\notin D_q$, since
membership would give $D_p\subseteq D_q$. Hence
$D_q\subseteq V_p\subseteq\operatorname{int} D_p$.

The complements of the members of the chain cover the space. Choose
countably many with dense union and list the corresponding closed sets
as $H_n$. Each member of the chain has interior meeting some
$X\setminus H_n$, so it strictly contains that $H_n$.

Start with any member $F_0$ of the chain. Take $F_{n+1}$ strictly
inside the smaller of $F_n$ and $H_n$. The inclusions are as required,
and every member of the chain contains some $F_n$, so their intersection
is empty. $\blacksquare$
