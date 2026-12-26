---
name: "Punctured lines give countable local π-bases"
kind: transfer
operator: attached-lines
clauses:
  - [result.countable-pi-character]
status: lean
lean: TopologyByExample.AttachedLines.countablePiCharacter
---
## Statement

The space $L(X)$ with [attached lines](../operators/attached-lines.md)
has [countable π-character](../properties/countable-pi-character.md).

## Proof

At $(x,t)$ take a countable local basis of open intervals about $t$ on
the line at $x$. Delete the origin from each. The resulting sets are
nonempty and open in $L(X)$. Every neighbourhood of $(x,t)$ contains
one of them by the open-set test on that line, including when $t=0$. $\blacksquare$
