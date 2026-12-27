---
name: 'Countable compact tests of the rows'
order: 18
status: lean
lean: TopologyByExample.SplitSequences.Data.tests
---
## Statement

If $X$ admits an injection from $\mathbb R$, the fan satisfies
the [compact test condition](../../../theorems/transversal-fan-obstruction.md).

## Proof

Use all tips with the prescribed neighbourhoods $R(x,0)$.
After arbitrary open shrinkings choose a row tail $R(x,f(x))$
inside each smaller neighbourhood. Fix an injection
$a:\mathbb R\to X$. For each countable $T\subseteq\mathbb R$
choose a [direction](above.md) using exactly the rows of $a[T]$
at levels beyond or equal to their cutoffs. Its
[compact set of marked points](test-compact.md) meets each
shrunken neighbourhood indexed by $T$. For $i\notin T$ it misses
the entire original $R(a(i),0)$. $\blacksquare$
