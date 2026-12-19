---
name: Lindelöf P-spaces are k-Rothberger
kind: implication
hypotheses: [lindelof, p-space]
conclusion: k-rothberger
status: lean
lean: TopologyByExample.PSpace.kRothberger
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md)
is [k-Rothberger](../properties/k-rothberger.md).

## Proof

Every $k$-cover is an $\omega$-cover because finite sets are compact.
From a sequence of $k$-covers choose one member of each to obtain an
$\omega$-cover $\mathcal U$, using the
[ω-Rothberger property](lindelof-p-space-implies-omega-rothberger.md).

For each point $x$, intersect all members of $\mathcal U$ containing
$x$ to get a neighbourhood $B_x$. It is open since $\mathcal U$ is
countable and the space is a P-space. Given a compact set $K$, choose
finitely many $B_x$ covering $K$. Some member of $\mathcal U$ contains
all their centres $x$, hence all these neighbourhoods and therefore
$K$. Thus the chosen sets form a $k$-cover. $\blacksquare$
