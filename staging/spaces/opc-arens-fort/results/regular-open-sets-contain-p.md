---
name: Regular open sets containing $\infty$ contain $p$
status: lean
lean: TopologyByExample.OpcArensFort.basePoint_mem_of_isRegularOpen
order: 2
---
## Statement

Every regular open subset of $X^*$ that contains $\infty$ contains $p$. (A set is
*regular open* if it is the interior of its closure.)

## Proof

Let $R$ be regular open with $\infty \in R$. Then $R$ is open, so $X \setminus R$ is
compact, hence finite, since
[every compact subset of $X$ is finite](compact-sets-finite.md).

*$p$ lies in the closure of $R$.* Let $O$ be an open set of $X^*$ containing $p$. Its
trace $O \cap X$ is open in $X$ and contains $p$, so it contains all but finitely many
points of all but finitely many columns. Removing the finitely many points of
$X \setminus R$ keeps this true, so $O \cap R$ contains points of some column, and in
particular is nonempty.

*$R \cup \{p\}$ is open.* Its trace on $X$ is $(R \cap X) \cup \{p\}$, which contains
$p$ and all but finitely many points of $X$, hence all but finitely many points of every
column, so it is open in $X$. Its complement in $X$ lies in the finite set
$X \setminus R$, so it is compact.

So $R \cup \{p\}$ is an open set inside the closure of $R$, and $p$ lies in the interior
of the closure of $R$, which is $R$. $\blacksquare$
