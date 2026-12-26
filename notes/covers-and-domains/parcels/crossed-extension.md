# Attaching crossed columns

## Aim

Given a nonempty coherent, well-filtered Scott space $X$ with a basis
of compact opens, change its Baire and separation properties while
keeping its covering properties. The examples to use are the two
incidence spaces and the analogous space of tests with colours. The
construction below is now checked, including the empty case.

## Construction

Take crossed columns $Z$ with the original unattached root $o$ and
a separate root $r_x$ for each $x\in X$. Call the tops of the latter
columns the anchor tops.
The labels above them are formed by exactly the same two operations
as before, with crossings allowed between descendants of different
roots. Denote the top of the root column at $x$ by $m_x$. Put
$Y=X\sqcup Z$ as a set. Require an open set to have open traces on
both pieces and to contain $m_x$ whenever it contains $x$.

$X$ is closed, $Z$ open dense. Thus hyperconnectedness and failure
of the Baire property follow from the corresponding results on $Z$.
To see that a Scott-open set is open, take its traces on both parts.
The inclusions preserve existing directed suprema since the supremum
of a directed set in a Scott space lies in its closure. Both traces
are therefore open. The comparison $x\le m_x$ gives the remaining
condition. The other direction follows from well-filteredness.

For well-filteredness consider a filtered family of compact saturated
sets all meeting a closed set $F$. If all meet $F\cap X$, use the
compact traces on the closed subspace $X$. Otherwise restrict to the
cofinal family below a member missing $F\cap X$. Its intersections
with $F$ are compact in $Z$. Saturate these intersections in $Z$
and use well-filteredness there to get a common point in $F$.

## Coherence

If $K$ is compact, the $Z$ trace has only finitely many columns
occupied below their tops. Moreover, except for the anchor tops, only
finitely many additional tops lie outside those columns and their
immediate children. Both arguments from the original space use
covers by opens containing all anchor tops, so one can extend every
member by the whole base $X$.

Given compact saturated $K,L$ and an open cover of $K\cap L$, first
take finitely many members covering the intersection in $X$, and
cover all ordinary points of the intersection in $Z$ by finitely
many more. For the latter use the least occupied level in each of
the finitely many columns. Delete the union of these opens from both
sets. The remaining compact sets have disjoint base traces and no
ordinary column in common. Only finitely many non-root tops can
remain in both, by the finite common-child bound.

Let $U$ be the deleted open set. The original compact saturated traces
on $X$ admit open neighbourhoods whose intersection lies in $U$.
Indeed, each trace is the intersection of its compact open
neighbourhoods. Pairwise intersections of neighbourhoods from the
two families form a filtered family of compact saturated sets by
coherence, so apply well-filteredness. Extend each neighbourhood to
$Y$ using all descendants of its corresponding roots.
Any remaining common anchor top misses at least one of these extensions.
Removing the relevant extension leaves a compact subset of $Z$, which
has only finitely many root tops.

## Covers

For each label the set of all ancestors, including itself, is finite.
Descendants of a fixed label form an open union of columns. Refining
arbitrarily chosen neighbourhoods of the column bottoms by these open
sets gives a point-finite open refinement on $Z$.

Lift a refinement on $X$ by intersecting its assigned covering sets
with the extensions supported on the descendants of the relevant
roots. At a point of $Z$ only finitely many roots can contribute, so
point-finiteness and point-countability pass to $Y$. For the two
incidence spaces the sequences of refinements are eventually point-finite
at each point, by the bound at each test. Thus the finitely many roots
can be handled at once. Add the refinement
on $Z$ in each case. The reverse implications follow by closed heredity.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
