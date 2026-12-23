---
name: Countably tight countably paracompact metacompact Hausdorff spaces are regular
kind: implication
hypotheses: [t2, countably-paracompact, metacompact, countable-tightness]
conclusion: regular
status: lean
lean: TopologyByExample.regularSpace_of_metacompactSpace_of_countablyTightSpace
---
## Statement

Every [Hausdorff](../properties/t2.md), [countably paracompact](../properties/countably-paracompact.md)
and [metacompact](../properties/metacompact.md) space of
[countable tightness](../properties/countable-tightness.md) is [regular](../properties/regular.md).

## Proof

Let $X$ be such a space, let $F$ be a closed subset of $X$ and let $x \in X \setminus F$. A set $E \subseteq X$ is called
*separated* here if it has an open superset $O$ with $x \notin \overline{O}$. The proof that $F$ is
separated is that of the theorem that
[small countably paracompact metacompact Hausdorff spaces are regular](below-measurable-countably-paracompact-metacompact-t2-implies-regular.md),
except for its Claim 3, the only place where the cardinality of $X$ is used. So let a closed set $G$
be partitioned into separated sets $G_i$, $i \in I$, such that $G_A = \bigcup_{i \in A} G_i$ is closed
for every $A \subseteq I$. We show that $G$ is separated.

Suppose that it is not. Fix a well-order of $I$. There is a set $A \subseteq I$ such that $G_A$ is
not separated and $G_{\{j : j < i\}}$ is separated for every $i \in A$: if some proper initial segment
$\{j : j < i\}$ gives a set that is not separated, take the one with the least such $i$, and otherwise
take $A = I$.

As in the proof cited above, with $A$ in place of $I$, there is a set $B \subseteq A$ such that $G_B$
is not separated and the sets $S \subseteq I$ for which $G_{B \setminus S}$ is separated form a
countably complete ultrafilter $\mathcal{U}$ on $I$. Then $A \in \mathcal{U}$, and
$I \setminus C \in \mathcal{U}$ whenever $G_C$ is separated. Say that a statement holds for *almost
all* $i$ if the set of all $i$ for which it holds belongs to $\mathcal{U}$. For $j \in A$ the set
$G_{\{i : i \le j\}}$ is separated, as the union of two separated sets, so almost all $i$ satisfy
$i > j$.

For $i \in A$ choose an open superset $O_i$ of $G_{\{j : j < i\}}$ with $x \notin \overline{O_i}$, and
let
$$P = \{z \in X : z \in O_i \text{ for almost all } i\}.$$

Here $O_i$ is defined for almost all $i$, since $A \in \mathcal{U}$.

*The set $P$ contains $G_A$.* If $z \in G_j$ with $j \in A$, then $z \in O_i$ for all $i \in A$ with
$i > j$, hence for almost all $i$.

*The set $P$ is open.* Suppose that some $z \in P$ lies in the closure of $X \setminus P$. By countable
tightness $z \in \overline{C}$ for a countable set $C \subseteq X \setminus P$. For each $c \in C$
almost all $i$ satisfy $c \notin O_i$, since $\mathcal{U}$ is an ultrafilter. As $\mathcal{U}$ is
countably complete, almost all $i$ satisfy $C \cap O_i = \emptyset$. Almost all $i$ also satisfy
$z \in O_i$. So for some $i \in A$ the open set $O_i$ contains $z$ and misses $C$, a contradiction.

*The closure of $P$ misses $x$.* Suppose that $x \in \overline{P}$. By countable tightness
$x \in \overline{C}$ for a countable set $C \subseteq P$. By countable completeness almost all $i$
satisfy $C \subseteq O_i$. So $x \in \overline{O_i}$ for some $i \in A$, a contradiction.

Therefore $G_A$ is separated, contrary to the choice of $A$. $\blacksquare$
