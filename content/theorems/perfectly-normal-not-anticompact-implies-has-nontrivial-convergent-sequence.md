---
name: "Perfectly normal, not Anticompact implies Has a nontrivial convergent sequence"
kind: implication
hypotheses: [perfectly-normal, ~anticompact]
conclusion: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.hasNontrivialConvergentSequence_of_not_anticompactSpace
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md) space that is not [anticompact](../properties/anticompact.md) has a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Let $X$ be perfectly normal, and let $K \subseteq X$ be an infinite compact set. There is a
point $x \in K$ such that every open set containing $x$ contains infinitely many points of
$K$: otherwise $K$ would be covered by open sets each containing only finitely many of its
points, and by compactness it would be finite.

The closed set $\overline{\{x\}}$ is an intersection $\bigcap_n U_n$ of open sets $U_0, U_1, \dots$.
By normality there are open sets $V_n$ with
$\overline{\{x\}} \subseteq V_n \subseteq \overline{V_n} \subseteq U_n$. Put
$W_n = V_0 \cap \dots \cap V_n$.

*Every open set $G$ containing $x$ contains $K \cap W_N$ for some $N$.* A
[perfectly normal space is R₀](perfectly-normal-implies-r0.md), so
$\overline{\{x\}} \subseteq G$. So $\bigcap_n \overline{V_n} = \overline{\{x\}}$ misses the
compact set $K \setminus G$, which is therefore covered by finitely many of the open sets
$X \setminus \overline{V_n}$, say by those with $n \le N$. So $K \setminus G$ misses $W_N$.

Each $W_n$ is an open set containing $x$, so $K \cap W_n$ is infinite, and we can choose
distinct points $y_0, y_1, \dots$ with $y_n \in K \cap W_n$. If $G$ is an open set containing $x$
and $N$ is as above, then $y_n \in K \cap W_N \subseteq G$ for all $n \ge N$. So the injective
sequence $(y_n)$ converges to $x$. $\blacksquare$
