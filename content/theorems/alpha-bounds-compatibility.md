---
name: 'Agreement on common labels and natural numbers gives compatible tables'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.System.compat
---
## Statement

Let $M$ be a transitive model of ZFC, put $\kappa=\omega_2^M$
and take $e:\kappa\times\omega\to\kappa$ in $M$.
For two [comparison tables](alpha-bounds-forcing.md) $p,q\in P(e)$
put
$$
 C=(\operatorname{supp}p\cap\operatorname{supp}q)\cup\omega .
$$
If $p$ and $q$ have identical restrictions to
$C\times C\times\omega$, including their domains there, then
they are [compatible](../glossary/forcing.md).

## Proof

We complete the union $u=p\cup q$ by adding only delays.

*Entries on old coordinates.* Every entry of $u$ with its first
two coordinates in $\operatorname{supp}p\cup\omega$ belongs to
$p$. Indeed, if it comes from $q$ then both coordinates belong
also to $\operatorname{supp}q$, so both lie in $C$. Exchanging
$p$ and $q$ gives the same assertion for $q$. Conversely these
two containment conditions give agreement on the indicated
domain, since $C$ lies in both enlarged supports.

In particular $u$ is single-valued. Every delay in $u$ already
satisfies the requirement for a listed label.

*Comparisons with an existing delay.* Suppose $s\notin L_i$ and
$U_u(s,k)<T_u(i,n)$ with $n,k<\omega$. If $D_u(i,s)$ is present,
take a table containing it, say $p$. Then $i,s\in\operatorname{supp}p$.
As $n,k\in\omega$, the preceding observation puts both compared
entries in $p$ too. Thus $p$ supplies a witnessing delay which
remains in $u$.

*Missing delays.* Choose $w<\omega$ larger than every natural
second coordinate of an entry of $u$. For each remaining reversed
comparison with $s\notin L_i$, set $D(i,s)=w$. There are only
finitely many such pairs. Each position was free, and there is no
restriction on delays at unlisted labels. The inequality $n<w$
witnesses every remaining comparison. No new tests or upper
bounds were added, so the resulting table extends both conditions.
$\blacksquare$
