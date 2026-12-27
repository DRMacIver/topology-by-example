---
name: 'Separation by single conjugation tests'
order: 22
status: lean
lean: TopologyByExample.PointwisePerm.Data.short_support
references:
  - source: banakh-guran-protasov-permutation-topologies
    locator: 'Lemma 2.3, arXiv p. 2, and Theorem 6.1, pp. 7–8'
    note: 'The support levels there are taken in the finitary group.'
---
## Statement

The [restricted topology](zariski.md) $\mathcal Z''$ is $T_1$.
In it the permutations moving at most $n$ points form a closed set
and those moving exactly $n$ points form a discrete subspace.

## Proof

If $f\ne g$, take $x$ moved by $h=f^{-1}g$ and
$y\notin\{x,h(x)\}$. Then $h$ does not commute with $s=(x\,y)$,
since $hsh^{-1}$ moves $h(x)$ and $s$ fixes it.
The open test $usu^{-1}\ne fsf^{-1}$ therefore admits $g$ and
excludes $f$. This proves $T_1$.

For a transposition $s$, the noncommutation condition
$usu^{-1}\ne s$ is also open. These conditions and the $T_1$
property are all that the [support level argument](levels.md)
uses once openness of the tests is established. $\blacksquare$
