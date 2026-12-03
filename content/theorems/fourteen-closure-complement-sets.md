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
$$
A = \{1/n : n \ge 1\} \cup (2, 3) \cup (3, 4) \cup \{9/2\} \cup [5, 6]
\cup \bigl(\mathbb{Q} \cap [7, 8)\bigr) \subseteq \mathbb{R}.
$$
Exactly fourteen distinct subsets of $\mathbb{R}$ can be obtained from $A$
by finitely many applications of closure and complement, including $A$ itself.

## Proof

Write $c$ for closure and $i$ for interior, with operations applied from right
to left. The seven sets
$$
A,\ cA,\ iA,\ ciA,\ icA,\ cicA,\ iciA
$$
and their complements exhaust all subsets obtainable from $A$. Because
$iB \subseteq B \subseteq cB$ and both $i$ and $c$ are monotone and idempotent
($c^2 = c$, $i^2 = i$), we have $iciB \subseteq ciB \implies ciciB \subseteq c^2 iB = ciB$,
while $iB \subseteq ciB \implies iB = i^2 B \subseteq iciB \implies ciB \subseteq ciciB$,
giving $cici = ci$; taking complements gives $icic = ic$. These identities show
that $c$ and $i$ preserve the seven-set list. Complement interchanges closure
and interior, so closure and complement preserve the fourteen-set list.
Conversely, $iB = (c(B^c))^c$, so every listed set is obtainable from $A$.

For this particular $A$, the reciprocal set $\{1/n : n \ge 1\}$ gains only $0$
on taking closure, and $\mathbb{Q} \cap [7, 8)$ has closure $[7, 8]$, so
$$
cA = \{0\} \cup \{1/n : n \ge 1\} \cup [2, 4] \cup \{9/2\} \cup [5, 6] \cup [7, 8].
$$

To compute $iA$, first enlarge $(2, 3) \cup (3, 4) \cup [5, 6]$ to the closed
set $F = [2, 4] \cup [5, 6]$. The remaining countable part $E$ of $A$ has empty
interior, so if an open set $U$ lies in $F \cup E$, then $U \setminus F$ is an
open subset of $E$ and hence empty, giving $U \subseteq F$. Thus
$iA \subseteq iF = (2, 4) \cup (5, 6)$; removing $3 \notin A$ gives
$$
iA = (2, 3) \cup (3, 4) \cup (5, 6).
$$
Direct interval calculations then yield
$$
ciA = [2, 4] \cup [5, 6], \qquad
icA = (2, 4) \cup (5, 6) \cup (7, 8),
$$
$$
cicA = [2, 4] \cup [5, 6] \cup [7, 8], \qquad
iciA = (2, 4) \cup (5, 6).
$$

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

Their complements are therefore also pairwise distinct. Every set in the table
lies in $[0, \infty)$, whereas every complement contains $-1$, so no complement
equals any of the seven sets. Thus all fourteen sets are distinct.
$\blacksquare$
