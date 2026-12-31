# Intersections controlled by convergent subsequences

Assume compact subsets are countable and sequential limits are unique.
Every compact subset is then sequentially compact and hence sequentially closed.
The intersection of two compact sets is then sequentially compact and
countable, hence compact.

For a filtered family of compact saturated sets suppose its intersection
is contained in an open set $U$ but no member is contained in $U$.
Enumerate the points outside $U$ in one member. By successive refinement
obtain a decreasing sequence of members starting there and eventually
omitting each listed point. Pick a point outside $U$ in each member.
A subsequence converges in the initial member to a point outside $U$,
which by sequential closedness lies in every member of the sequence.
This contradicts the enumeration.

167. [`compact-sets-countable unique-sequential-limits ~well-filtered`](../../content/theorems/countable-compacta-unique-sequential-limits-imply-well-filtered.md)
168. [`compact-sets-countable unique-sequential-limits ~coherent`](../../content/theorems/countable-compacta-unique-sequential-limits-imply-coherent.md)

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
