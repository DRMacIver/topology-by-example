---
name: 'A dense alternative for assignments of values to marks'
kind: general
status: lean
lean: TopologyByExample.ThinBranch.Condition.dense
---
## Statement

Use the [forcing for sparse families](sparse-family-compatibility.md).
Assume $\mathfrak c\le |I|<|\mathcal D|$. For any relation $Z(q,b,i)$
on conditions, subsets of $I$ and letters in $I$, a dense set of
conditions $p$ satisfies at least one of the following.

* Some $b\in A_p$ has no $q\le p$ and $i\in I$ with $Z(q,b,i)$.
* There are distinct $b,c\in\mathcal D$, a letter $i$ and
  conditions $q,r$ with $p\le q,r$ and $Z(q,b,i)$, $Z(r,c,i)$.

## Proof

Start with a condition $s$. Suppose the first alternative is
impossible below $s$. For every $b\in\mathcal D$ not contained
in $S_s$, first adjoin $b$ to $A_s$. Then take a further
strengthening $q_b$ and letter $i_b$ with $Z(q_b,b,i_b)$.

There are more than $|I|$ choices of $b$, since the countable
$S_s$ has at most $\mathfrak c$ subsets. Thus some letter occurs
as $i_b$ for more than $\mathfrak c$ of them, or the total number
of choices would be at most $|I|\cdot\mathfrak c=|I|$.
The [compatibility lemma](sparse-family-compatibility.md) applied
to these $q_b$ with distinguished marks $b$ gives two with a
common strengthening. This witnesses the second alternative
below $s$. $\blacksquare$
