---
name: 'Weak P-points obstruct homogeneity'
kind: implication
hypotheses: [compact, t2, zero-set-f-space, ~finite]
conclusion: ~homogeneous
status: lean
lean: TopologyByExample.ZeroSetFSpace.not_homogeneous
cross_ids:
  pi-base: [T000941]
---
## Statement

No infinite compact Hausdorff [F-space in the zero-set sense](../properties/zero-set-f-space.md) is homogeneous.

## Proof

Choose weak P-points $p,q$ of $\mathbb N^*$ such that no map
$k:\mathbb N\to\mathbb N$ sends $q$ to $p$ under its extension
$\beta k$. To see that this is possible, fix a
[weak P-point](weak-p-not-p-existence.md) $q$. Only $\mathfrak c$ maps
are available, so some ultrafilter $v$ on $\mathbb N$ is not an image
of $q$. Repeat the weak P-point construction with
a different initial filter. Require the set of rows with cofinite
section in the linked matrix to belong to $v$. This filter still contains every cofinite
set, and every admissible finite pattern meets each filter member
infinitely often, since it is infinite on every row. Thus the same
construction gives a weak P-point $p$ after identifying the countable
ground set with $\mathbb N$. Its row projection is $v$, so $p$ cannot
be an image of $q$ either.

The space $X$ [contains a copy](f-space-compact-t2-infinite-implies-contains-beta-nat.md)
of $\beta\mathbb N$, since disjoint cozero sets have disjoint closures.
Homogeneity would give two embeddings $f,g$ of $\beta\mathbb N$ into $X$
with $f(p)=g(q)=z$. Write $A=f(\mathbb N)$ and $B=g(\mathbb N)$.

First $z$ is outside $\overline{A\cap B}$. Otherwise define $k(n)$
by $f(k(n))=g(n)$ wherever $g(n)\in A$, and arbitrarily elsewhere.
Then $f\circ\beta k$ and $g$ agree on a set with $q$ in its closure,
so $\beta k(q)=p$, a contradiction.

Also $z$ lies outside the closure of $A\cap g(\mathbb N^*)$, by the
weak P-point property of $q$. Thus $z$ lies outside the closure of
$A\cap\overline B$, since $\overline B=g(\beta\mathbb N)$. As
$z\in\overline A$, it follows that $z$ belongs to the closure of
$A\setminus\overline B$. By symmetry $z$ also belongs to the closure
of $B\setminus\overline A$.

Choose a continuous nonnegative function $a$ vanishing on $\overline B$
and positive on $A\setminus\overline B$. This is possible by complete
regularity and countability, summing one function per point with
summable uniform bounds. Choose $b$ similarly with the roles reversed.
Then $\{a>b\}$ and $\{b>a\}$ are disjoint cozero sets whose closures
both contain $z$, a contradiction.
$\blacksquare$
