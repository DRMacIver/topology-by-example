# Finding Cantor sets without Hausdorff separation

A familiar route from an uncountable compact set to a Cantor copy
uses metrizability. What can replace it when we only have a
$G_\delta$ diagonal?

Inside the compact set, countably many closed sets separate points.
Their complements are countable unions of closed sets. An uncountable
closed piece can therefore be split into two disjoint uncountable
closed pieces. If no separating set cut it into two uncountable
parts, we could discard all the smaller sides at once and still have
two points which the family fails to distinguish.

Before splitting at stage $n$, decide membership in the $n$th
separating set by shrinking to an uncountable closed piece on
one side. Branch intersections are now singletons. Closedness of
each sibling lets us read off the digits continuously, even when
a continuous injection from a compact space might fail to be an
embedding.

122. [`gdelta-diagonal ~compact-sets-countable ~contains-cantor-set`](../../content/theorems/gdelta-diagonal-no-cantor-compact-sets-countable.md)

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
