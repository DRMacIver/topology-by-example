---
name: 'Escape from finite observations and a large covering number in the Cohen model'
kind: general
status: lean
lean: TopologyByExample.Forcing.CohenEscape.exists_model
---
## Statement

A *rule* is a set $R$ of records $(\alpha,n,k,s)$ with
$\alpha<\omega_1$, $n,k\in\mathbb N$ and $s$ a finite subset of
$\omega_1$. Given $X\subseteq\omega_1$, the rule *offers* $k$ at
$(\alpha,n)$ if it contains such a record with $s\subseteq X\cap\alpha$.
There may be several offers or none.

Consider the following *escape condition for finite observations*.
For each rule there are functions $g_\alpha\colon\mathbb N\to\mathbb N$
for $\alpha<\omega_1$ such that for every $X\subseteq\omega_1$ there is a
map $b\colon\omega_1\to\omega_1$ with the following property.
At each $\alpha$ with $b[\alpha]\subseteq\alpha$, if the rule offers
a value at $(\alpha,n)$ for every $n$, then for arbitrarily large $n$
it offers some $k<g_\alpha(n)$.

There is a countable transitive model of ZFC in which this condition holds
and the [covering number of category](../axioms/meagre-covering-aleph-one.md)
satisfies $\operatorname{cov}(\mathcal M)>\aleph_1$.

## Proof

Start with [a countable transitive model of ZFC](four-universes-cichon-separation.md)
and adjoin $\aleph_2$
Cohen reals by finite partial functions from $\omega_2\times\omega$ to
$\{0,1\}$, ordered by extension. This [Cohen forcing](../glossary/forcing.md)
has the countable chain condition and preserves cardinals.
For any ground set $D$ and name $\tau$, choose in the ground model,
simultaneously for all $d\in D$, an antichain maximal among conditions
forcing $d\in\tau$. As in the [nice name argument](cohen-countable-support.md),
membership holds exactly when the filter meets this antichain. Each
antichain uses only countably many real coordinates, even for uncountable $D$.

*Choosing the functions.* Fix a name for $R$. All possible records
belong to a ground set of size $\aleph_1$, since finite sets of ordinals
belong to the ground model. There the union of the supports of their
membership questions has size at most $\aleph_1$. Choose an injection
$j$ from $\omega_1$ into the unused coordinates in $\omega_2$.

Partition the bits of each real into infinite columns indexed by
$\mathbb N$. Let $g_\alpha(n)$ be the position of the first one in
column $n$ of real $j(\alpha)$, counting from zero. Every column has
a one by density.

*Reading a branch.* Fix a name for $X$. For $i<\omega_1$, let $b(i)$
strictly bound all $\xi$ for which $j(\xi)$ occurs in the support of
the membership question $i\in X$. These bounds can be chosen in the
ground model by countability. If $b[\alpha]\subseteq\alpha$, no witness
for any positive answer below $\alpha$ uses $j(\alpha)$.

Suppose every input at this stage has an offer. Fix $N\in\mathbb N$.
Call a condition successful if for some $n\ge N$ it extends witnesses
for a record and for membership in $X$ of all elements of its finite
set $s\subseteq\alpha$, and fixes the first one in the designated column
at a position greater than the offered $k$. Success is defined in the
ground model using the two nice names.

Take any condition in the generic filter. Choose $n\ge N$ with column $n$
at $j(\alpha)$ untouched by this condition. Take an actual offer at $n$.
The witnesses in the filter for the record and the finitely many
membership questions are compatible with the condition. Their union
with it leaves the column untouched. Set positions $0$ through $k$ to
zero and position $k+1$ to one.

Thus every member of the filter has a successful extension. The set
of conditions that are successful or have no successful extension is
dense and belongs to the ground model. The filter must therefore contain
a successful condition. This proves the required inequality beyond
every threshold.

*The covering number.* In Cantor space a meagre cover of size $\aleph_1$
would give a cover of the same size by closed nowhere dense sets.
Code the entire indexed family of trees of finite prefixes by a subset
of $\omega_1\times 2^{<\omega}$. A nice name for this one set has
support of size at most $\aleph_1$ in the ground model. A Cohen real at a remaining
coordinate is generic over the intermediate extension containing the
trees. For each tree, every finite string has an extension outside the
tree, a property absolute between these models. The real therefore
avoids every member of the cover. The covering numbers for Cantor
space and Baire space [agree](../axioms/meagre-covering-aleph-one.md).
$\blacksquare$
