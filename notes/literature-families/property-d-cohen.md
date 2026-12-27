# Property D after adding Cohen reals

Van Douwen and Wage, *Small subsets of first countable spaces*,
Lemma 3.2 and §3.4, relate two existence questions. Can property D
fail to give pseudonormality in a first countable regular $T_1$
space? Can pseudonormality fail in a σ-discrete collectionwise
Hausdorff Moore space? The column sequence construction gives
both examples assuming $\mathfrak d=\aleph_1$. Here is a model
excluding both examples.

Alan Dow, *Property D and pseudonormality in first countable spaces*,
Comment. Math. Univ. Carolin. 46 (2005), 369–372, Theorem 1, already
proved that the first example does not exist in this model. The proof there
uses an elementary submodel and an intermediate extension. The argument
below is different.

## Tests on subsets of the integers

Add $\aleph_2$ Cohen reals over a model of CH. Let $R_i$ be the set
of positions where real $i$ has value one. For each array of sets
$X_i$ of integers, form countably many nonempty sets $B$ of indices.
For each $B$ there is a threshold $k$ such that, for every $n$,
some $i$ in $B$ has $R_i\cap[k,n)=\varnothing$. If a set meets every
$\bigcup_{i\in B} X_i$ infinitely, it meets some $X_i$ infinitely.

To see this, thin the nice names to a family with a common root and
matching numbered supports. The tests record which rows realise
a fixed finite pattern. A fresh row allows a gap beyond the positions
mentioned in the pattern. To transfer infinitely many intersections
with a given set, pick a row whose private coordinates miss its
countable support. Transfer witnesses to that row while preserving
compatibility on the root.

## The topological application

Fix a countable closed set $Q$ and a disjoint closed set $F$. Take
decreasing bases at the points of $Q$ whose first terms have closures
missing $F$. Use the gaps to select closed discrete subsets of $Q$.
For each selection use property D to find a neighbourhood with closure
missing $F$. Apply the tests to the graphs of the resulting bounds
on neighbourhood indices. One common choice now works on all of $Q$.
If its closure met $F$, first countability would give a sequence
converging there. One of the selected neighbourhoods would contain
infinitely many of its terms.

Reed’s argument gives property D in the second question, since a
development splits each discrete set into countably many closed
discrete sets. This settles the two questions in opposite ways under
two certified consistent hypotheses. For TBE-OP-3672 the negative
direction completes the existing positive half award.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
