---
name: 'Compatibility in the forcing for sparse families'
kind: general
status: lean
lean: TopologyByExample.ThinBranch.Condition.pair
---
## Statement

For a set $I$, let $\mathcal D$ be the family of its nonempty
countable subsets. A condition $p=(A_p,S_p)$ consists of countable
sets $A_p\subseteq\mathcal D$ and $S_p\subseteq I$. Say $q\le p$
if $q$ enlarges both sets and no $b\in A_q\setminus A_p$ is
contained in $S_p$. Call the members of $A_p$ the *marks* of $p$.

Given more than $\mathfrak c$ indexed conditions, with a
distinguished mark at each index and all distinguished marks
distinct, two different indices have conditions with a common
strengthening.

## Proof

Build a set $M\subseteq I$ of size at most $\mathfrak c$ in
$\omega_1$ stages. Start with the empty set and take unions at
limits. At each stage consider every countable set $D$ of letters
so far and every countable family $F$ of countable sets of those
letters. Whenever possible choose one of the given conditions $q$
with
$$
F\subseteq A_q,\qquad \{b\in A_q:b\subseteq D\}\subseteq F.
$$
Add all members of $S_q$ and all letters of all its marks at
the next stage. There are at most $\mathfrak c$ choices to make
at each stage since $\mathfrak c^{\aleph_0}=\mathfrak c$. Every
pair of parameters from the final $M$ was considered at some stage,
since it uses at most countably many letters.

Choose $p$ whose distinguished mark is not contained in $M$,
possible since $M$ has at most $\mathfrak c$ countable subsets.
Set $D=S_p\cap M$ and $F=\{b\in A_p:b\subseteq M\}$. Since
$p$ itself qualifies, a representative $q$ was chosen. It has
a different index since all its marks lie inside $M$.

Take the componentwise unions of $p$ and $q$. A mark of $p$
contained in $S_q$ belongs to $F$ and hence to $A_q$. A mark
of $q$ contained in $S_p$ lies inside $D$ and hence belongs to
$F\subseteq A_p$. Thus the unions strengthen both conditions. $\blacksquare$
