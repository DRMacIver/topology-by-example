---
name: Crossed extensions are hyperconnected
kind: transfer
operator: crossed-extension
clauses:
  - [result.hyperconnected]
status: lean
lean: instance
---
## Statement

The [crossed extension](../operators/crossed-extension.md) of any space is
[hyperconnected](../properties/hyperconnected.md).

## Proof

Two nonempty open sets have nonempty open traces on the columns $Z$.
The [crossing argument](../spaces/crossed-columns/hyperconnected.md)
works with any number of roots. Indeed, starting in columns $p$ and
$q$, it constructs branches $b_i$ of $p$ and a branch $s$ of $q$ so
that one of the tops $M_{J(b_i,s)}$ belongs to both traces. The two
branches need have no common ancestor. $\blacksquare$
