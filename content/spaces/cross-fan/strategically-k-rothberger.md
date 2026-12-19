---
value: true
status: lean
lean: TopologyByExample.CrossFan.strategicKRothberger
---
Use the rows with $p$ and the columns with $q$ as compact pieces.
Together with $\{p,q\}$, finitely many of them suffice to contain
[any compact set](hemicompact.md). An open set containing both special
points misses only finitely many points per row, hence only countably
many pieces fail to lie in it.

Label the first turn by the empty family of pieces. At a turn labelled
$F$, choose a member containing both special points and all the pieces
in $F$. For each exceptional piece $K$ missed in part by this choice,
schedule a later turn labelled $F\cup\{K\}$. This is possible using
a pairing function with $\langle n,m\rangle\ge n$, assigning turn
$1+\langle n,m\rangle$ to exception $m$ of turn $n$, starting at zero.
Use the empty label at unused turns.

For any finite family of target pieces, take a turn whose label omits
as few targets as possible. If the choice failed to contain a target,
that piece would be absent from the label and a later label would
add it, contradicting minimality. Thus one choice contains them all.
$\blacksquare$
