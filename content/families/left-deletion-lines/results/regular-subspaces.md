---
name: Regular subspaces with thin deletions
order: 15
status: lean
lean: TopologyByExample.LeftDeletion.Line.nowhere_regular
---
## Statement

Suppose every small set has empty ordinary interior. Every
[regular](../../../properties/regular.md) subspace $D$ of the
left deletion line is nowhere dense in the ordinary line.

## Proof

Suppose that $D$ is ordinarily dense in an ordinary open interval
$J$. Fix $x\in J\cap D$ and a relatively closed neighbourhood $C$ of
$x$ in $D$. Take a basic neighbourhood $(a,b)\setminus F$ of $x$
inside $J$ whose trace on $D$ lies in $C$. Then $D\cap(a,b)\subseteq C$.
Indeed, if $y\in D\cap(a,b)$ were outside $C$, some $d\in(y,b)$
would satisfy $D\cap[y,d)\subseteq D\setminus C$ by
[right-hand approach](neighbourhoods.md). But
$(y,d)\setminus(F\cup\{x\})$ is a nonempty ordinary open set,
so it contains a point of $D$. That point belongs to $C$.

Now choose points of $D\cap J$ tending to $x$ from below. Their
range is an [allowed deletion](left-sequences.md). The resulting
relative neighbourhood cannot contain a relatively closed neighbourhood
of $x$, contradicting regularity. $\blacksquare$
