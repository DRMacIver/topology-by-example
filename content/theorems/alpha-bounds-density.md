---
name: 'A dense set for matching tests to possible values'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.System.ClosedRow.dense
---
## Statement

Let $M$ be a transitive model of ZFC, $\kappa=\omega_2^M$ and
$e:\kappa\times\omega\to\kappa$ a map in $M$. Take a family
$F$ of antichains of the [comparison forcing](alpha-bounds-forcing.md)
$P(e)$ in $M$ indexed by
$(\omega\times[\kappa]^{<\omega})\times\omega$.
Let $i<\kappa$ be [closed for $F$](alpha-bounds-antichains.md).
Write $L_i=e_i[\omega]$ and
$$
 A_n=\{e_i(j):j<n\}.
$$

For each $m<\omega$ the following set of conditions $t$ is
[dense](../glossary/forcing.md) in $P(e)$. For some $n>m$ one
of these alternatives holds.

1. For some $a<\omega$ the condition $t$ extends a member of
   $F((n,A_n),a)$ and has $T_t(i,n)=a$.
2. For every $a<\omega$ the condition $t$ is incompatible with
   every member of $F((n,A_n),a)$.

## Proof

Given $p\in P(e)$, we first choose a late position for a test.
If an antichain member is still compatible with the enlarged
table, we will keep it while setting the test to the corresponding
value.

*Prepare the delays.* For each upper bound $U_p(s,k)$ with
$k<\omega$, put $D(i,e_s(k))$ into the table if missing, using
the [extension rule for delays](alpha-bounds-tables.md).
Call the result $q$. Choose $n>m$ larger than every natural
second coordinate and every value in $q$. Thus $T_p(i,n)$
is missing and all the old upper bounds satisfy
$$
 k\ne n,\qquad D_q(i,e_s(k))\le n.
$$

*Choose a decision if possible.* If $q$ is incompatible with
all the indicated antichain members, it witnesses the second
alternative. Otherwise fix $a$, a member $v\in F((n,A_n),a)$
and a common extension $r$ of $q,v$. Since $A_n$ is a finite
subset of $L_i$, closure gives $\operatorname{supp}v\subseteq L_i$.
In particular $v$ uses no coordinate with first index $i$.

*Keep the delays and replace the test.* Take just $p$, $v$ and
all the delay entries of $r$. Their union is a condition. It is a
subtable of $r$, and every remaining reversed comparison still
has its witnessing delay. The position $T(i,n)$ is free in
this subtable, even if $r$ gave it a value.

Adjoin $T(i,n)=a$. Every remaining upper bound $U(s,k)$ with
$k<\omega$ and $s\notin L_i$ comes from $p$, since $v$ uses only
labels in $L_i$. The two displayed relations for this upper bound
still hold, so the second delay clause allows the new test even
if $U(s,k)<a$. The resulting condition extends $p$ and $v$ and
witnesses the first alternative. $\blacksquare$
