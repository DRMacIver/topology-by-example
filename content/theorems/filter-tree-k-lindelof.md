---
name: 'A filter tree of cocountable sets is $k$-Lindelöf if countably many label sets refine the filter and become members on adding the complement of any countable set'
kind: general
concerns: {properties: [k-lindelof, lindelof]}
status: lean
lean: TopologyByExample.FilterTree.k_lindelof_of_extensions
---
## Statement

Let $\mathcal F$ be a filter on $I$ whose members have countable
complement. Suppose there are sets $E_n\subseteq I$ such that

* each $A\in\mathcal F$ contains some $E_n$, and
* $E_n\cup(I\setminus D)\in\mathcal F$ for every $n$ and every
  countable $D\subseteq I$.

Then the [filter tree](filter-tree-monotonically-normal.md)
is [$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

Take a $k$-cover $\mathcal U$. For each finite set $p$ of pairs
$(s,n)$ of a word and an integer $n\ge0$, choose $V_p\in\mathcal U$
containing all $B(s,E_n)$ for $(s,n)\in p$ if possible, and any
member otherwise. Here $C(s)$ is the set of words with prefix $s$ and
$B(s,A)=\{s\}\cup\bigcup_{a\in A}C(sa)$ for every $A\subseteq I$, whether
or not $A\in\mathcal F$. For each $(s,n)\in p$
with $s\in V_p$, record the labels $a$ with $C(sa)\not\subseteq V_p$.
The recorded set for each $p$ is countable by openness and the
hypothesis on $\mathcal F$.

There is a countable $D\subseteq I$ containing all labels recorded
for sets $p$ whose words use only $D$. Start with the empty alphabet.
At each step adjoin the labels recorded for all such finite sets
over the current countable alphabet. There are only countably many
of them. Take the union after countably many steps. Each finite
set of pairs over the union already occurs at some step since
all its words are finite.

Keep the countably many $V_p$ for $p$ over $D$. Given a compact
$K$, choose $W\in\mathcal U$ containing
[all prefixes of its words](filter-tree-compact-prefixes.md).
For each $x\in K$ stop just before the first letter outside $D$,
or at the end if there is no such letter, obtaining a prefix $s$.
Since $s\in W$, take $n$ with $B(s,E_n)\subseteq W$. Then
$$
B\bigl(s,E_n\cup(I\setminus D)\bigr)
$$
is an open neighbourhood of $x$. A finite subfamily covers $K$.
Let $p$ be the associated finite set of pairs $(s,n)$.

The member $W$ shows that $V_p$ contains each $B(s,E_n)$ for
$(s,n)\in p$. Each centre $s$ is therefore in $V_p$, and all
its recorded exceptions are in $D$. Thus $V_p$ contains the
displayed enlarged stars as well. It follows that $K\subseteq V_p$. $\blacksquare$
