---
name: 'Countable $\pi$-character of the discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [result.countable-pi-character]
status: lean
lean: TopologyByExample.DiscreteTailExtension.countablePiCharacter
---
## Statement

Every [discrete tail extension](../operators/discrete-tail-extension.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

At a root $x$, the singletons $\{d(x,n)\}$ form a local $\pi$-base
because $d(x,n)$ converges to $x$. At a leaf use its own singleton. $\blacksquare$
