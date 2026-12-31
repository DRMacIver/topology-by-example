---
name: 'A model of the partition principle at the continuum'
kind: general
status: lean
lean: TopologyByExample.Forcing.exists_ctm_continuumPartition
references:
- source: dow-juhasz-2025
  locator: 'Definition 3.1 through Proposition 3.4, Definition 4.2, Proposition 4.4 and Theorem 4.5'
  note: 'The pseudo-product construction and a stronger partition conclusion. Here a Cohen condition at one coordinate is a finite partial binary function.'
---
## Statement

An uncountable regular cardinal $\kappa$ is **weakly compact** if it is a
strong limit and every colouring of the increasing triples from $\kappa$ in
fewer than $\kappa$ colours is constant on the increasing triples from some
cofinal subset of $\kappa$.

If there is a countable transitive model of ZFC with a weakly compact
cardinal, there is a countable transitive model of ZFC satisfying the
[partition principle at the continuum](../axioms/continuum-partition.md).

## Proof

Work in the given model and let $\kappa$ be weakly compact. We shall arrange for $\kappa$ itself to witness the
principle in the extension.

### The forcing and countable covering

Call a finite partial function from $\omega$ to $\{0,1\}$ a word.
A condition $p$ assigns words to a countable subset of $\kappa$. An
extension $q\le p$ contains the domain of $p$, extends each old word
and changes only finitely many old words. Call the extension *pure*
if it changes none. The union of countably many conditions agreeing
on overlaps is a common pure extension.

We show that the forcing is proper. Take a countable elementary
submodel $N$ of a sufficiently large $H(\theta)$ containing the forcing,
and start with a condition in $N$. Enumerate all pairs $(u,D)$ in $N$
where $u$ is a finite condition and $D$ a dense set. At each step,
override the current condition $s\in N$ by $u$, giving $u$ priority on
its domain. Choose $r\in D\cap N$ extending the result, by elementarity.
Restore the values of $s$ throughout its domain, retaining all other
values of $r$. This gives a pure extension of $s$ in $N$.

Let $b$ be the union of the resulting sequence. Its domain is contained
in $N$, since every countable member of $N$ is a subset of $N$.
Given $z\le b$, record in $u$ the finitely many old coordinates changed
by $z$ and their new words. Then $u\in N$ since the words are hereditarily
finite. For each dense $D\in N$, consider the step for $(u,D)$. Its
$r$ is compatible with $z$. Indeed, its domain lies in that of $b$.
On $\operatorname{dom}u$ its words extend those of $z$. On the rest
of $\operatorname{dom}s$ they extend the old words of $s$, which
$z$ retains. Elsewhere on its domain $r$ agrees with $b$ and $z$.
Only finitely many of these words differ from those of $z$, so overriding
$z$ by $r$ gives a common extension. Thus $D\cap N$ is predense below $b$.

Consequently every countable subset of a ground-model set in the
extension is covered by a countable set in the ground model. Indeed,
for a name enumerating such a subset take $N$ containing the name and
a condition forcing that it gives such an enumeration. For each term
use the dense set of conditions deciding its value or incompatible
with the starting condition. Below $b$ the possible values are covered
by those decided by conditions in $N$. Such bounds are available below
every starting condition.

### Uniformity and the cardinal bounds

Suppose we have a condition $p_{ij}$ and a bit for every $i<j<\kappa$.
Label the coordinates of each condition injectively by natural numbers.
At $i<j<k$ record the bit for $(i,j)$ and the word at each occupied
label in $p_{ij}$. Also record the two tables of pairs of labels
representing the same coordinate in

* $p_{ij}$ and $p_{ik}$,
* $p_{ik}$ and $p_{jk}$.

This amounts to countably many yes-or-no tests, so the number of possible
records is less than $\kappa$. Pass to a cofinal $U\subseteq\kappa$
on which the record is constant. Every pair in $U$ begins a triple,
so the bit and the assignment of words to labels are constant on pairs.

Both tables are diagonal. Indeed, for either table choose three entries
in one row or one column, using four increasing indices from $U$.
In a row fix the first index and vary the second. In a column fix the
last index and vary the first. Denote the entries in order by $p,q,r$.
If $(n,m)$ belongs to the table, the coordinate labelled $n$ in $p$
is the one labelled $m$ in both $q$ and $r$. But the coordinate labelled
$n$ in $q$ is also the one labelled $m$ in $r$. Injectivity gives $n=m$.
Thus two entries in one row or one column agree on their common domain.

In particular there is no antichain of size $\kappa$. Otherwise set
$p_{ij}$ equal to the $j$th member of such an antichain and take all
bits equal. Two entries in a row of the thinned matrix would be compatible.

For every $\alpha<\kappa$, there are at most $\kappa$ functions from
$\alpha$ to $\kappa$. Each has bounded range by regularity, and for any
one bound there are fewer than $\kappa$ possibilities by the strong
limit property. Hence there are at most $\kappa$ conditions and at most
$\kappa$ antichains, since each antichain has size less than $\kappa$.
A subset of $\alpha$ in the extension is given by a family of antichains,
one per index, recording conditions witnessing membership. Thus each
such power set has size at most $|\kappa|$ in the extension.

Conversely, each coordinate gives a real, the set of positions assigned
a one by some condition in the generic filter. For any two distinct
coordinates it is dense to assign opposite bits at a common unused
position. The reals are therefore distinct, giving $|\kappa|=\mathfrak c$.

### The two alternatives

Given a name for a colouring, start below any condition $a$. For each
$i<j<\kappa$ let the bit be one if some extension of $a$ forces colour
one on $\{i,j\}$. In that case choose such an extension for $p_{ij}$,
and otherwise put $p_{ij}=a$. Thin to $U$ as above. If the bit is zero,
$a$ forces all pairs from $U$ to have colour zero. The set $U$ remains
uncountable by countable covering and regularity in the ground model.

Suppose the bit is one. For $i\in U$ let $A_i$ be the intersection of
all $p_{ij}$ with $j\in U$ above $i$. A coordinate common to two entries
of this row occurs throughout the row. Indeed its label contributes a
diagonal pair to the first table, so comparison of either entry with
any other entry gives the same coordinate there.

The $A_i$ agree on overlaps by comparison in a common later column.
Moreover a coordinate common to $A_i,A_j$ for $i\ne j$ belongs to every
$A_t$. Choose two columns above $i,j,t$. In each, the second table
shows that the coordinate occurs throughout the column, by the same
diagonal label argument. It therefore occurs twice in row $t$.

Write $R$ for the intersection of all $A_i$. It extends $a$, since every
old coordinate is present throughout and $R$ is contained in each
$p_{ij}$. Work below $R$ and let $S$ consist of the indices $i\in U$
with $A_i$ in the generic filter. The set $S$ is cofinal. Any condition
below $R$ meets only countably many domains of $A_i$ outside the domain
of $R$. For every other $i$, overriding $A_i$ by the condition gives a
common extension, as only finitely many words of $R$ have changed.

Given countable $C\subseteq S$, cover it by a ground-model countable
$D\subseteq U$. For $j\in U$ above $D$, put
$$
B_j=\bigcup_{i\in D}(p_{ij}\setminus A_i).
$$
This is a condition by agreement within the column. In each row the
differences have disjoint domains as $j$ varies. Thus any condition
meets the domain of $B_j$ for only countably many $j$, since $D$ is
countable. It is dense to extend some $B_j$, so fix one in the generic
filter. For each $i\in C$ the filter also contains $A_i$. A common
extension of these two conditions extends $p_{ij}$, since together
they contain it and the extension changes only finitely many old words
of each. Thus every $\{i,j\}$ with $i\in C$ has colour one.

For every name we have found witnesses below an extension of any given
starting condition. By density the partition principle holds in the
generic extension. $\blacksquare$
