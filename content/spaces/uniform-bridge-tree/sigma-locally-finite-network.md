---
value: true
status: lean
lean: instance
---
## Proof

Use the family of apex singletons and countably many further families
of closed sets. Every set of apexes is closed, since its inverse image in
each copy is empty or $\{q\}$ and its complement contains all feet. Thus
the apexes form an uncountable closed discrete subspace.

Choose a countable base of the
[second-countable space $Z$](../punctured-knaster-kuratowski-fan/second-countable.md).
For each closure $K$ of a basic set with $q\notin K$, and each $n\in\mathbb N$,
take the family
$$\{r_{w,(\alpha,n)}(K):w\in X,\ \alpha<\omega_1\}.$$

In each family the sets are pairwise disjoint and every subfamily has closed
union. Indeed, the inverse image of such a union in each copy is either $K$
or empty, and the complement contains all feet with second coordinate greater
than $n$. The assertion for the apex singletons follows from closedness of
every set of apexes. Each family is therefore
[discrete](../../properties/collectionwise-normal.md), since deleting all
members missing a point gives an open neighbourhood meeting at most one
member.

For a child $r_{w,i}(z)$ in an open set $U$, metrizability of $Z$ gives a
basic neighbourhood of $z$ with closure in $r_{w,i}^{-1}(U)\setminus\{q\}$.
Its image supplies a network member. At an apex the singleton suffices.
$\blacksquare$

Every open set is a countable union of closed sets, by taking in each family
the union of the members contained in that open set. Together with
[normality](collectionwise-normal.md) this gives
[perfect normality](../../theorems/normal-gdelta-space-implies-perfectly-normal.md).
