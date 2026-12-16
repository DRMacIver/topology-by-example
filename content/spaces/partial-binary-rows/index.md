---
name: Space of partial binary rows
construction: base
lean:
  type: TopologyByExample.SeparableLevels.Point
  module: TopologyByExample.Spaces.SeparableLevelsConnected
forms:
  subject: the space of partial binary rows
---
## Definition

Order the *levels* $(a,n)\in\omega_1\times\mathbb N$ lexicographically,
starting with $(0,0)$. The levels with first coordinate $a$ form *block*
$a$. At each level put $\mathfrak c$ binary coordinates. A point has a
level, takes the value $0$ on all lower coordinates and has defined bits on
all higher coordinates. At its own level an *ordinary point* has defined
bits and a *boundary point* has every bit undefined. A basic open set
prescribes finitely many bits, each of which must be defined and have the
prescribed value.

*The points.* Use binary matrices with rows indexed by $\mathbb N$ and
columns indexed by specified sets of coordinates. The construction of
the matrices is given below.

* At each level use one matrix on the whole coordinate set. Each row
  gives an ordinary point by retaining its bits at and above that level.
* In each block $a$ use a second kind of matrix, with columns indexed by
  the coordinates strictly above $(a,0)$. Its rows give the boundary
  points at $(a,0)$.
* In each block $a$ use a further matrix on the whole coordinate set,
  with rows $r_{a,n}$. At $(a,n+1)$ take as boundary points all finite
  changes of the restriction of $r_{a,n}$ to the coordinates strictly
  above $(a,n+1)$, including the unchanged restriction.

*The matrices.* Call a family of binary columns *independent* if every
finite prescription on them occurs in some row. Require the columns of
each matrix to be a maximal independent family of functions
$\mathbb N\to\{0,1\}$. Then two sets of rows realising every finite
prescription must intersect. Otherwise the indicator of one set could
be added as a column, since either value could be realised along with
any prescription on finitely many existing columns.

Give each row a label consisting of its matrix and its index. At each
level use one coordinate for every ordered pair $(u,v)$ of labels, and
reserve $\mathfrak c$ further coordinates. On the coordinate for $(u,v)$
put $1$ in row $u$ and, if $v\ne u$, put $0$ in row $v$, whenever the
column occurs in the respective matrix. There are only $\aleph_1$ labels,
so this fits within the stipulated number of coordinates.

To meet these requirements, first fill each matrix so that every finite
prescription occurs infinitely often. Identify its columns with distinct
binary sequences. For each $k\in\mathbb N$ and each function
$g\colon\{0,1\}^k\to\{0,1\}$, use a row whose entry in a column is $g$
applied to its first $k$ terms. Repeat each row infinitely often. A long
enough initial segment distinguishes any given finite set of columns.
Now impose the prescribed entries for pairs of labels. This changes at
most two entries in each column and preserves independence.

By Zorn's lemma extend the columns of each matrix to a maximal independent
family. Unions of chains preserve independence since each prescription
uses only finitely many columns. Keep the columns for pairs of labels
fixed. The remaining columns of the maximal family number exactly
$\mathfrak c$, since the original reserve already contained that many
distinct columns and there are only $\mathfrak c$ binary sequences.
Reindex these remaining columns by the reserved coordinates.

## Description

The first ordinary level witnesses [separability](separable.md). Every
[tail is connected](results/connected-tails.md), so the space has
[no countable dispersion set](has-countable-dispersion-set.md).
Finite changes of the rows $r_{a,n}$ force any two nondegenerate
connected subsets to meet on the initial level of a sufficiently high
block. This gives [biconnectedness](biconnected.md).
