---
name: Zero-dimensional spaces are completely regular
kind: implication
hypotheses: [zero-dimensional]
conclusion: completely-regular
status: lean
lean: instance
references:
  - {source: steen-seebach-2e, locator: "p. 33", note: "observes that zero-dimensional spaces are regular"}
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) space is
[completely regular](../properties/completely-regular.md).

## Proof

Let $F$ be closed and $x \notin F$. By zero-dimensionality some set $U$, both open
and closed, satisfies $x \in U \subseteq X \setminus F$. Let $f : X \to [0, 1]$
be $0$ on $U$ and $1$ on $X \setminus U$. The preimage of any set under $f$ is
$\emptyset$, $U$, $X \setminus U$ or $X$, all open, so $f$ is continuous; and
$f(x) = 0$, while $f = 1$ on $F \subseteq X \setminus U$. $\blacksquare$
