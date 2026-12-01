---
name: A real subset with fourteen distinct closure–complement sets
kind: general
status: lean
lean: TopologyByExample.FourteenRealSubsets.card_reachable
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

Let
$$A=\{1/n:n\geq1\}\cup(2,3)\cup(3,4)\cup\{9/2\}\cup[5,6]
\cup\bigl(\mathbb Q\cap[7,8)\bigr)\subseteq\mathbb R.$$
Exactly fourteen distinct subsets of $\mathbb R$ can be obtained from $A$
by finitely many applications of closure and complement, including $A$ itself.

## Proof

Write $c$ for closure and $i$ for interior, with operations applied from right
to left. The seven sets
$$A,\ cA,\ iA,\ ciA,\ icA,\ cicA,\ iciA$$
and their complements exhaust the possibilities. Indeed, the identities
$c^2=c$, $i^2=i$, $cici=ci$, and $icic=ic$ show that closure and interior
preserve the seven-set list. Complement interchanges closure and interior,
so closure and complement preserve the fourteen-set list. Conversely,
$iB=(c(B^c))^c$, so every listed set is obtainable from $A$.

For this particular $A$, the reciprocal part gains exactly $0$ on taking
closure, and the rational part has closure $[7,8]$. The countable exceptional
parts have empty interior. The interval calculations give
$$iA=(2,3)\cup(3,4)\cup(5,6),\qquad ciA=[2,4]\cup[5,6],$$
$$icA=(2,4)\cup(5,6)\cup(7,8),\qquad
cicA=[2,4]\cup[5,6]\cup[7,8],$$
$$iciA=(2,4)\cup(5,6).$$
For the interior calculation, one may first enlarge the interval part to
$[2,4]\cup[5,6]$: adjoining a set with empty interior to a closed set does
not enlarge its interior. The point $3$ is absent from $A$, so it must then
be removed from $(2,4)$.

The following membership table separates the seven sets; $1$ denotes
membership and $0$ its absence.

| Set | $0$ | $2$ | $3$ | $7$ | $15/2$ |
| --- | --- | --- | --- | --- | --- |
| $A$ | 0 | 0 | 0 | 1 | 1 |
| $cA$ | 1 | 1 | 1 | 1 | 1 |
| $iA$ | 0 | 0 | 0 | 0 | 0 |
| $ciA$ | 0 | 1 | 1 | 0 | 0 |
| $icA$ | 0 | 0 | 1 | 0 | 1 |
| $cicA$ | 0 | 1 | 1 | 1 | 1 |
| $iciA$ | 0 | 0 | 1 | 0 | 0 |

Their complements are also pairwise distinct. Every positive word lies in
$[0,\infty)$, whereas every complement contains $-1$, so no complement equals
a positive word. Thus all fourteen sets are distinct.
$\blacksquare$
