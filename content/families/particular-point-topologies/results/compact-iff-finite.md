---
name: Compact exactly when there are finitely many ordinary points
status: lean
lean: TopologyByExample.ClosedExtension.compactSpace_iff_finite
order: 2
references:
  - {source: steen-seebach-2e, locator: "Examples 8-10, item 5, p. 45"}
---
## Statement

The particular point topology on $X \cup \{p\}$ is compact if and only if $X$ is
finite.

## Proof

*If $X$ is finite.* The space is finite, and every open cover of a finite space
has a finite subcover, one member for each point.

*If the space is compact.* The sets $\{x, p\}$ for $x \in X$, together with
$\{p\}$, are open and cover the space. Each contains at most one point of $X$,
so a finite subcover covers only finitely many points of $X$; since it covers
all of them, $X$ is finite. $\blacksquare$
