---
name: 'One pattern on all but countably many rows'
order: 3
status: lean
lean: TopologyByExample.DiamondRows.CoversPatterns.weak
---
## Statement

For an uncountable disjoint tuple family $\mathcal F$ as in the
[simultaneous pattern theorem](patterns.md), there is a countable
$\mathcal G\subseteq\mathcal F$ such that, for each word $w\in 2^m$,
all but countably many $y\in X_C$ have $y[s]=w$ for some
$s\in\mathcal G$. This is the weak hereditary final covering property
$\mathrm{HFC}_w$.

## Proof

Use the countable family from the theorem and apply it to the
singleton $\{y\}$ for each row outside its countable exceptional set.
$\blacksquare$
