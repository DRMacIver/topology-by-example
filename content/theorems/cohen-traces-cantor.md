---
name: 'Testing countable traces on Cantor space'
kind: general
status: lean
lean: TopologyByExample.SetTheory.CohenRowTraces.traces_iff_cantor
---
## Statement

The first clause of the [Cohen trace hypothesis](../axioms/cohen-row-traces.md)
is equivalent to the [closed cover property for sequences indexed by
$\omega_2$](cohen-closed-covers.md) in [Cantor space](../spaces/cantor-set/index.md).

## Proof

*From traces to covers.* Cantor space is second countable, so apply the
[closed cover theorem](cohen-closed-covers.md).

*From covers to traces.* Take a sequence $(A_\xi)_{\xi<\omega_2}$ of subsets of
$\mathbb N$. Use the closed cover property on their characteristic
functions $x_\xi$ to get the cofinal sets $D_n$. Put
$$
 E_n=\bigcup_{\xi\in D_n}A_\xi.
$$
Each $E_n$ contains cofinally many $A_\xi$.

Suppose $W_j\subseteq\mathbb N$ meets each $E_n$ for every $j$.
If no $A_\xi$ meets every $W_j$, the closed sets
$$
 C_j=\{x:x(i)=0\text{ for all }i\in W_j\}
$$
cover the sequence. Some $C_j$ contains all $x_\xi$ for
$\xi\in D_n$ for some $n$. This makes $W_j$ disjoint from $E_n$,
a contradiction. $\blacksquare$
