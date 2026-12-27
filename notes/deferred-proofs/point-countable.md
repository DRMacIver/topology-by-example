# Point-countable bases and weak approachability

This proof of the positive consistency direction of TBE-OP-2964 uses the
argument of Balogh, Davis, Just, Shelah and Szeptycki, *Strongly almost
disjoint sets and weakly uniform bases*, Corollary 5 and Theorem 7, for the
case of a weakly uniform base. The set theory needed for that case can be
obtained directly from the weak approachability used to colour Cantor copies.

Write A(x) for a row of an incidence relation R on X. Suppose distinct
rows have only finitely many entries in common. We want to delete countably
many entries from each row so that each column has only finitely many
remaining entries.

For an arbitrary family it suffices to keep the columns belonging to at
least two rows. For an infinite family there are at most as many such
columns as rows. This gives a square relation by adjoining those columns
to the set of rows.

Use induction on the size of X. Below or at ℵ₁, well-order the rows with
countably many predecessors per row and keep only the first occurrence of
each column. At a larger cardinal build a chain of small pieces covering X.
At every cut M used for earlier pieces, require the following two conditions.

* For x outside M, A(x) meets M in a countable set.
* For distinct x and y in M, A(x) ∩ A(y) is contained in M.

Assign each element its first piece. Delete all entries with column earlier
than row, and apply induction in each piece to handle entries of equal rank.
A column has at most one row of strictly earlier rank.

Ordinarily take small sets closed under the two operations of taking
common entries of distinct rows and finding a row containing a given
infinite countable set. There is at most one such row. This works when
countable powers of smaller cardinals remain smaller. At a limit cut,
outside rows meet each earlier piece in a finite set, so their intersection
with the union is countable.

The limit argument already gives the conclusion up to ℵω under CH.
Under GCH the only remaining case is the successor of a singular cardinal
of countable cofinality. Rank X in order type this successor. Weak
approachability gives a club of cuts below which every uncountable subset
has an uncountable part all of whose countable subsets have their row
witnesses below the cut. This is the same column argument as for sequential
closures in the colouring proof. Intersect with the club of cuts closed
under common entries. A nonempty union of earlier cuts is still a club
cut. Constructibility supplies both GCH and weak approachability.

For a weakly uniform base take the rows to be the stars of isolated points
and the columns to be basic open sets. Delete from each basic open set
the finitely many isolated points where its incidence remains. At each
isolated point only countably many open sets still contain it. At every
nonisolated point the original star was countable already, by choosing a
countable set accumulating at that point and counting basic open sets
containing a given pair. Restore all isolated singletons to obtain a base.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
