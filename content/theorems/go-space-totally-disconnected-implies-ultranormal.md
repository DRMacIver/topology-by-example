---
name: 'Totally disconnected generalized ordered spaces are ultranormal'
kind: implication
hypotheses: [go-space, totally-disconnected]
conclusion: ultranormal
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.ultranormal
cross_ids:
  pi-base: [T000465]
---
## Statement

Every totally disconnected generalized ordered space is ultranormal.

## Proof

For $s<t$, there is a clopen set containing $[t,\infty)$ and
missing $(-\infty,s]$. Indeed, disconnect $[s,t]$ into two nonempty
relatively clopen parts and take $z$ in the part missing $s$. Keep
this part on $[s,z]$, adding all points above $z$. The result is
clopen since the strict rays are open.

Now let $A,B$ be disjoint closed sets. Split $X\setminus B$ into
maximal convex subsets $C$, which are open by the convex neighbourhood
property. Each $C$ is therefore relatively closed in $X\setminus B$,
so $A\cap C$ is closed in $A$ and hence in $X$. For each $C$ meeting
$A$, we construct a clopen set containing
$A\cap C$ inside the upward closure of $C$.

If $A\cap C$ is coinitial in $C$, take that upward closure itself.
It is open since $C$ is open. Each point below $C$ has a convex
neighbourhood missing $A\cap C$ and hence missing the upward closure, by
coinitiality. Otherwise choose $s\in C$ below $A\cap C$ and a convex
neighbourhood of $s$ in $C\setminus A$. If it contains some $t>s$,
then $t$ too lies below $A\cap C$, and we use the clopen separator
for $s,t$. If not, $(s,\infty)$ is clopen and suffices.

Intersect this set with its counterpart for the reverse order to get
a clopen $W_C$ with $A\cap C\subseteq W_C\subseteq C$. Their union
is open and separates $A$ from $B$. It is also closed. At a point
outside it, take a convex neighbourhood missing $A$. It meets at most
two of the selected components, since each must reach a point of $A$
on one side or the other, and two reaching to the same side would
overlap. Removing the corresponding clopen sets leaves a neighbourhood
disjoint from the union.
$\blacksquare$
