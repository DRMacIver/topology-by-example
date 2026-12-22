---
name: Shrinking Lindelöf spaces are strongly paracompact
kind: implication
hypotheses: [shrinking, lindelof]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.stronglyParacompact_of_shrinking_lindelof
---
## Statement

Every [shrinking](../properties/shrinking.md) [Lindelöf](../properties/lindelof.md) space
is [strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Let $\mathcal U$ be an open cover of a nonempty space. Shrink it to an open cover
$(W_U)_{U\in\mathcal U}$ with $\overline{W_U}\subseteq U$. Choose a countable subcover
$(W_{U_n})_{n\in\mathbb N}$, allowing repetitions. Since
[shrinking implies normality](shrinking-implies-normal.md), Urysohn's lemma gives continuous
$f_n:X\to[0,1]$ equal to one on $\overline{W_{U_n}}$ and zero off $U_n$.

Use the same construction as for
[regular Lindelöf spaces](regular-lindelof-implies-strongly-paracompact.md).
Let $Z_j=\bigcup_{n<j}\{x:n+1\le j f_n(x)\}$. These closed sets increase from the empty set
and cover the space. The open sets
$$V_{j,n}=\{x:n+1<(j+2)f_n(x)\}\setminus Z_j$$
lie in $U_n$. Given $x$, take the first $j+1$ with $x\in Z_{j+1}$ and a witnessing $n$.
Then $x\in V_{j,n}$. Each $V_{j,n}$ lies in $Z_{j+2}$, so it misses all $V_{k,m}$ for
$k\ge j+2$. A nonempty $V_{k,m}$ has $m\le k$, leaving only finitely many possible neighbours.
The empty space has the empty refinement. $\blacksquare$
