---
name: Pointed contractions of Lindelöf ultraconnected Alexandrov spaces
kind: implication
hypotheses: [alexandrov, lindelof, ultraconnected]
conclusion: pointed-contractions
status: lean
lean: TopologyByExample.PointedContractions.of_lindelof_ultraconnected
---
## Statement

Every [Lindelöf](../properties/lindelof.md)
[ultraconnected](../properties/ultraconnected.md)
[Alexandrov space](../properties/alexandrov.md) admits
[pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

Fix $e \in X$. The least open neighbourhoods of the points cover $X$.
Choose a countable subcover and list its centres as $a_0,a_1,\ldots$,
with repetitions if necessary. The subcover is nonempty since it covers
$e$. Write $x \leq y$ when $x \in \overline{\{y\}}$.

Set $c_0=e$. Given $c_n$, choose $c_{n+1}$ in the intersection of
the singleton closures of $c_n$ and $a_n$, using ultraconnectedness.
Then $c_{n+1} \leq c_n$. Each $x \in X$ lies in the least open
neighbourhood of some $a_n$, so $c_{n+1} \leq a_n \leq x$.
The [chain criterion](alexandrov-pointed-contraction-from-chain.md)
therefore gives a contraction fixing $e$. $\blacksquare$
