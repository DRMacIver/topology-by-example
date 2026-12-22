# Cohen prediction by finite positive tests

The starting point is the [informal proof](../cohen.md). The stronger statement is now verified in
`Forcing.CohenEscape.escape_extension`. Let R consist of records (α,n,k,s) with s a
finite set of countable ordinals. One can choose a family of functions gα on ω
such that for each X ⊆ ω₁ there is a function b from ω₁ to ω₁ such that
at every α closed under b, if for each n some record (α,n,k,s) has
s ⊆ X ∩ α then for arbitrarily large n there is such a record with
k < gα(n). In particular this applies when compatible records give
unique values. This formulation allows partial or inconsistent rules.

Use a nice name for the records. Reserve distinct Cohen coordinates j(α)
outside its support. Let gα(n) be the first position carrying a one
in column n of real j(α). For each bit i of X bound the indices α whose
coordinates occur in its deciding antichain by b(i). At closure points,
all positive witnesses for X below α avoid j(α). For each threshold N
work densely. Below a given condition pick a column n ≥ N untouched at
j(α). If a record for n and the finitely many bits witnessing it can
be realised together with the condition, add these witnesses and then
specify column n to make its gap exceed k. Otherwise the condition
already rules out totality. This avoids factoring the product.

For the topological application, inject table entries paired with their
answers into ω₁, use the image of a table graph for X and record each
finite observation certifying a value. A further club ensures all entries
used below α have their graph codes below α. Intersect the two clubs
with the specified stationary set and any test club.

The Lean proof uses `meets_of_cofinal` to reduce density to conditions
in the generic filter. The existing conditional result is in
`Spaces/PoolExample`. The new application is in `Spaces/PoolRothberger`.
See [the proof map](../../../lean/README.md#escape-in-the-cohen-extension)
for the statements checked in the extension and their ambient consequences.

The [iteration argument](random-iteration.md) investigates Model A
separately.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
