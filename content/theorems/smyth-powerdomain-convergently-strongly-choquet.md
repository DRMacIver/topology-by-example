---
name: Convergent strong Choquet strategies on the Smyth powerdomain
kind: transfer
operator: smyth-powerdomain
rule: all-implies
property: convergently-strongly-choquet
status: lean
lean: TopologyByExample.SmythPowerdomain.convergentlyStronglyChoquet
lean_proof: TopologyByExample.SmythPowerdomain.convergentlyStronglyChoquet h1
---
## Statement

If $X$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md),
then so is its [Smyth powerdomain](../operators/smyth-powerdomain.md)
$\mathcal P_S(X)$.

## Proof

Fix a convergent strategy on $X$. We play on the powerdomain by
maintaining a finite family of partial plays on $X$ at each level of a
tree. At the root take the empty play, with $X$ as the available open
set. At each later node the available open set is the last reply of the
strategy on $X$. Write $W_n$ for the union of the available sets at
level $n$, so $W_0=X$.

Suppose the first player marks $K_n$ in $\mathcal U_n\subseteq\square W_n$.
Choose an open box $\square U$ containing $K_n$ inside $\mathcal U_n$.
For each $x\in K_n$, pick a node at level $n$ whose available set $V$
contains $x$. Extend its play by marking $x$ in $V\cap U$. The replies
cover $K_n$. Keep finitely many extensions whose replies still cover
$K_n$, making them level $n+1$. Reply with $\square W_{n+1}$, which
contains $K_n$ and lies in $\square U$.

Put $K=\bigcap_n W_n$. **Every open cover of $K$ has a finite
subfamily covering some $W_n$.** Otherwise call a node bad if no
finite subfamily covers its available set. Every level has a bad node
since the level is finite. An ancestor of a bad node is bad, so
König's lemma gives a branch of bad nodes. Its simulated play converges
to a point of $K$. Some cover member contains that point and hence
contains a whole reply on the branch, a contradiction.

Thus $K$ is compact. It is nonempty since otherwise the empty cover
would cover some $W_n$, and it is saturated as an intersection of open
sets. It belongs to every $\mathcal U_n$ because $K\subseteq W_{n+1}$.
If $\square G$ is a basic neighbourhood of $K$, apply the claim to
the single open set $G$. Some $W_n$ lies in $G$, so
$\mathcal U_n\subseteq\square G$. $\blacksquare$
