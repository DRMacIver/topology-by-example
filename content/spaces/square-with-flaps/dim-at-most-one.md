---
value: false
status: lean
lean: TopologyByExample.SquareFlaps.not_dimAtMostOneSpace
---
The set $A$ is a closed copy of the
[unit square, which has covering dimension greater than one](../closed-square/dim-at-most-one.md).

If $X$ had dimension at most one, so would $A$. Indeed, extend a finite open
cover of $A$ to open sets of $X$ with the given traces on $A$, then add
$X\setminus A$. Take an open shrinking in which no point belongs to more than
two members. Restrict it to $A$ and discard the set assigned to $X\setminus A$,
whose trace is empty. The resulting shrinking has the same bound. $\blacksquare$
