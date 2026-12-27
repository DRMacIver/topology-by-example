---
property: injectively-path-connected
value: true
when: [full, uncountable-cofinality]
status: lean
lean: TopologyByExample.InitialRows.full_injective
lean_proof: "by rw [h_full]; exact TopologyByExample.InitialRows.full_injective h_uncountable_cofinality"
---
Take two distinct prefixes $p,q$ and choose a position $a$ greater
than both lengths. We construct paths with all interior points
strictly longer than $a$.

*Coding the interval.* Fix a full row $u$. Choose strictly increasing
positions $e_n>a$ with least strict upper bound $b$ in $L$. Such a
bound exists by uncountable cofinality and well-ordering. Fix a dense
sequence $r_n$ in $[0,1]$.

For $t\in[0,1]$ use the bits of $u$ except at the positions $e_n$.
At $e_n$ write $1$ if $t<r_n$ and $0$ if $t>r_n$. On reaching an
equality $t=r_n$ for the first time, stop immediately before $e_n$.
If there is no equality, stop at length $b$. All these prefixes
are available since $D=2^L$.

This map is continuous. For any reached position $i$, only finitely
many $e_n$ are at most $i$, since some $e_k>i$. The corresponding
strict inequalities persist on a neighbourhood of $t$. Hence the
output still reaches $i$ with the same bit. The map is injective,
since the length $e_n$ determines $t=r_n$ and any two different
parameters giving length $b$ are distinguished by a comparison with
some $r_n$ between them.

*Joining the prefixes.* Use a row $u$ extending $p$ with bit $0$ at
$a$. Every value of the injection extends $p$, so both $p$ and the
empty prefix lie in [every singleton closure of its values](../results/specialisation.md).
If $p$ is nonempty, [replace the endpoints](../../../theorems/lower-injective-path-endpoints.md)
by $p$ and the empty prefix. For $q$ nonempty use a row extending $q$
with bit $1$ at $a$ and replace the endpoints by the empty prefix
and $q$.

If one of $p,q$ is empty, the other path suffices. Otherwise the paths
meet only at the empty prefix. Their interiors prescribe different
bits at $a$, and their endpoints do not reach $a$. Concatenating
them gives an injective path from $p$ to $q$. $\blacksquare$
