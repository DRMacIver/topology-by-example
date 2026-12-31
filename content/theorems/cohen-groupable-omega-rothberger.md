---
name: Single selections from groupable ω-covers in the Cohen model
kind: implication
hypotheses: [rothberger, omega-menger, omega-choose-groupable]
conclusion: omega-rothberger
axioms: [cohen-row-traces]
status: lean
lean: TopologyByExample.CoverGames.omegaRothberger_of_cohen_groupable
---
## Statement

Assume the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Every [Rothberger](../properties/rothberger.md)
[ω-Menger](../properties/omega-menger.md) space with the
[groupable ω-subcover property](../properties/omega-choose-groupable.md)
is [ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Take a sequence of $\omega$-covers of $X$. This already implies that
$X$ is nonempty, since the empty space admits no $\omega$-cover.
Thin each to a [countable ω-subcover](omega-menger-implies-omega-lindelof.md)
and list its members as $(U_{n,j})_{j\in\mathbb N}$ in round $n$.

The last two assumptions give [bounded selections](omega-menger-groupable-bounded-covers.md)
from sequences of countable open covers. Apply the
[representatives theorem](cohen-open-representatives.md) to all
the $U_{n,j}$ at once. We obtain $P\subseteq X$ of size at most
$\aleph_1$ and, for each $x\in X$, a point $p(x)\in P$ such that
each $U_{n,j}$ containing $p(x)$ also contains $x$.

For every finite $F\subseteq P$ choose $f_F:\mathbb N\to\mathbb N$
with $F\subseteq U_{n,f_F(n)}$ for every $n$. There are at most
$\aleph_1$ such functions. As $\operatorname{cov}(\mathcal M)>\aleph_1$,
a [single function](meagre-covering-agreement.md) $g$ agrees with
each $f_F$ somewhere. Given any finite $H\subseteq X$, take a round
$n$ of agreement for $F=p[H]$. Then $U_{n,g(n)}$ contains $F$ and
hence $H$. The chosen sets form an $\omega$-cover. $\blacksquare$
