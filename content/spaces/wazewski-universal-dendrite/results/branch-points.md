---
name: Exact branch-point characterization
status: lean
lean: TopologyByExample.UniversalDendriteConstruction.branch_characterization
references:
  - {source: nadler-continuum-theory, locator: "10.37 and the characterization following it, pp. 181–185"}
---
## Statement

The branch points of $D_\omega$ are exactly the points of $P$, and $P$ is
countable. Removing any point of $P$ leaves countably infinitely many
connected components; removing any other point leaves at most two.

## Proof

The set $P$ is countable, being a countable union of the ranges of the
sequences $i \mapsto \iota_n(q_n(i))$.

*Every point of $P$ leaves countably infinitely many components.* Fix
$c \in P$. By the pairing schedule, there are infinitely many stages $n$
for which $\iota_n(p_n) = c$. For each such stage $n$, let $U_n \subseteq D_\omega$
consist of the points whose $(n + 1)$-st coordinate has the form $(p_n, t)$
with $t > 0$. The set $U_n$ is open and contains the retained endpoint
$\iota_{n+1}(p_n, 1)$ of the newly attached interval. At stage $n + 1$ the
only boundary point of $\{(p_n, t) : t > 0\}$ is $(p_n, 0)$, and pulling
back through $f_m$ for $m \ge n + 1$ adds no other boundary points, because
any point with positive height on a later interval attached at the image of
$(p_n, 0)$ has an open neighbourhood disjoint from the preimage. Hence
$\overline{U_n} \subseteq U_n \cup \{c\}$, so $U_n$ is clopen in
$D_\omega \setminus \{c\}$.

If $m < n$ are two stages with $\iota_m(p_m) = \iota_n(p_n) = c$, then $U_m$
and $U_n$ are disjoint: every point of $U_n$ projects at stage $n$ to $p_n$,
whose $(m + 1)$-st projection is $(p_m, 0)$, whereas every point of $U_m$
has positive height in its $(m + 1)$-st coordinate. Since each $U_n$ is
clopen in $D_\omega \setminus \{c\}$, the endpoints $\iota_{n+1}(p_n, 1)$
lie in pairwise distinct connected components of $D_\omega \setminus \{c\}$.
Thus $D_\omega \setminus \{c\}$ has infinitely many components. Because
$D_\omega$ is locally connected and second countable, these components are
pairwise disjoint nonempty open sets, so there are at most countably many.

*Every point outside $P$ leaves at most two components.* First, by
induction on $n$, removing any point of $X_n$ outside the range of $q_n$
leaves at most two connected components in $X_n$. This holds for $X_0 = I$.
At the step from $X_n$ to $X_{n+1}$, the attachment point $(p_n, 0)$ is
itself a port, so it does not arise. Removing a point $(x, 0)$ with
$x \ne p_n$ leaves the components of $X_n \setminus \{x\}$ with the newly
attached interval $\{p_n\} \times I$ adjoined to the component containing
$p_n$, giving at most two components. Removing $(p_n, t)$ with $0 < t < 1$
leaves the connected lower piece $(X_n \times \{0\}) \cup (\{p_n\} \times [0, t))$
and the connected upper piece $\{p_n\} \times (t, 1]$, while removing
$(p_n, 1)$ leaves a single connected piece.

The retained stages $\iota_n(X_n)$ form an increasing sequence whose union
is [dense in $D_\omega$](../../../theorems/retained-stage-union-dense.md).
Fix $c \notin P$. For each $n$, if $c \in \iota_n(X_n)$, then
$c = \iota_n(y)$ for some $y \notin \operatorname{range}(q_n)$, so
$\iota_n(X_n) \setminus \{c\}$ has at most two components; if
$c \notin \iota_n(X_n)$, then $\iota_n(X_n)$ is connected and lies in a
single component of $D_\omega \setminus \{c\}$. If $D_\omega \setminus \{c\}$
had three distinct components, each would be open (by local connectedness)
and would therefore meet the dense union $\bigcup_n \iota_n(X_n)$. Choosing
a single stage $n$ large enough to meet all three components would give at
least three components of $\iota_n(X_n) \setminus \{c\}$, a contradiction.

Combining the two parts shows that the branch points of $D_\omega$ are
precisely the points of $P$. $\blacksquare$
