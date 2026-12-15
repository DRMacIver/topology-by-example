---
name: Submetacompact spaces are countably metacompact
kind: implication
hypotheses: [submetacompact]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.countablyMetacompact_of_submeta
---
## Statement

Every [submetacompact](../properties/submetacompact.md) space is
[countably metacompact](../properties/countably-metacompact.md).

## Proof

Given a countable open cover $(U_n)$, put $G_n=\bigcup_{k\le n}U_k$.
Take open covers $\mathcal V_i$ refining $(G_n)$ such that for each
point $x$ some $\mathcal V_i$ has only finitely many members containing $x$.

For $i\le n$, let $A_{n,i}$ consist of the points $x$ for which every
member of $\mathcal V_i$ containing $x$ lies in $G_n$. Its complement
is a union of members of $\mathcal V_i$, so $A_{n,i}$ is closed.
Since $\mathcal V_i$ covers, $A_{n,i}\subseteq G_n$. Thus the finite
union $C_n=\bigcup_{i\le n}A_{n,i}$ is closed and lies in $G_n$.

The sets $C_n$ cover. Indeed, for any $x$ choose $i$ as above and
take $n\ge i$ large enough that $G_n$ contains all the finitely many
members of $\mathcal V_i$ containing $x$. Then $x\in C_n$.

Now $U_n\setminus\bigcup_{k<n}C_k$ is open. These sets cover because
each point remains in the first $U_n$ containing it, and they are
point-finite because each point lies in some $C_k$. $\blacksquare$
