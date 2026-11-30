---
name: The closed sets are the empty set and the sets containing the excluded point
status: lean
lean: TopologyByExample.ClosedExtension.isClosed_iff_of_discrete
order: 1
references:
  - {source: steen-seebach-2e, locator: "Examples 13-15, items 2-3, p. 47"}
---
## Statement

A subset of $X \cup \{p\}$ is closed if and only if it is empty or contains $p$.

## Proof

A set $F$ is closed exactly when its complement is open, that is, when its
complement is the whole space or does not contain $p$. The complement is the
whole space exactly when $F$ is empty, and it does not contain $p$ exactly when
$F$ contains $p$. $\blacksquare$
