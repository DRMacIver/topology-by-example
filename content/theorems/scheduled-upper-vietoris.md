---
name: Upper Vietoris games with prescribed observations
kind: general
status: lean
lean: TopologyByExample.CoverGames.Rule.upper
concerns:
  properties: [omega-menger, k-menger, omega-lindelof, k-lindelof, 2-markov-menger]
---
## Statement

Let $\mathcal T(X)$ be the singletons, the finite subsets or the compact
subsets of $X$, with the [upper Vietoris topology](upper-vietoris-target-games.md).
For each $n\in\mathbb N$ fix a set $H(n)\subseteq\mathbb N$ containing $n$.

In inning $n$ the first player gives a nonempty family of open sets such
that each target lies in one member. Only in the singleton case may the
family include $X$. The second player takes one member, finitely many
members or at most countably many members, with the same requirement
throughout.
The response may depend only on $n$ and the offers at indices in $H(n)$.
The aim is to contain each target in some selected member.

The second player has a winning rule exactly when the second player has
one with the same observations and response size for the ordinary open
cover game on $\mathcal T(X)$.

## Proof

*From targets to points.* For each offered cover of $\mathcal T(X)$ take
all permitted open sets $U$ of $X$ with
$\Box U=\{K\in\mathcal T(X):K\subseteq U\}$ contained in a cover member.
When the whole hyperspace is absent, the boxes form a base and
$\Box X$ cannot refine a proper open set. The resulting family covers all
targets and is nonempty, since a nonempty cover by proper sets is possible
only on a nonempty space. When the whole hyperspace occurs, all permitted
open sets qualify. If a legal target cover exists, simulate the target rule
on these families. For each reply $U$ return a fixed offer containing
$\Box U$. If no legal target cover exists, every ordinary cover includes
the whole hyperspace, which can be selected each time.

*From points to targets.* Replace each member $U$ of the current offer by
$\Box U$. Apply the point rule and select one representative of each chosen
box. Membership of a target in a box means containment in its representative.
Both changes of label use only the current offer, which is visible.
$\blacksquare$
