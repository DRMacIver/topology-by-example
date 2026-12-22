# Restricting the 68-property search to unconditional constructions

This reruns the [16 December experiment](../README.md) on the same main
revision and the same 11,007 unconditional profiles. We seek rows for
which a ZFC construction is still a reasonable target. The
[search formula](search.cnf) combines mathematical constraints with
research priorities. Its 348 irredundant clauses must **not** be used
as universal theorems.

| Cumulative filter | Allowed rows | Minimal triple gaps | Minimal four-sign gaps |
|---|---:|---:|---:|
| Unconditional theory | 11,175,899 | 529 | 76,727 |
| Remove rows impossible in at least one recorded context or signed consistency award | 9,786,384 | 430 | 74,745 |
| Also avoid the sampler's open combinations in content | 9,785,401 | 400 | 74,405 |
| Also avoid unresolved catalogue combinations forced by the row | 8,303,457 | 297 | 70,074 |

All seven pair gaps disappear at the first restriction. All 2,299
complete witnesses survive every filter. The last line leaves 0.02769%
of rows witnessed. Of the original 100 draws, 73 survive, including the
Michael line.

## Where the first gap appears

| Smallest unwitnessed subset | Fresh 100 | Exact number of rows |
|---|---:|---:|
| One or two signs | 0 | 0 |
| Three | 50 | 4,161,065 |
| Four | 47 | 3,985,169 |
| Five or more | 3 | 154,924 |
| Whole row witnessed | 0 | 2,299 |

The [fresh uniform draws](sample.csv) use the same sampler, variable
order and seed as before, on the restricted diagram. All three rows in
the five-or-more group have a gap of size five. There were three complete
matches in 10,000 draws including these 100. The median minimum Hamming
distance to a complete witness is still seven.

The sample encountered 143 of the [297 minimal triple gaps](triples.csv).
Of all 297, 188 involve cardinality above $2^{\mathfrak c}$. Among
2,536,260 allowed rows of this size, 2,476,059 contain at least one of
those 188 triples. This is a gap in witness coverage. The calculation
does not say that large spaces with these properties are impossible.

## Scope and checks

For each recorded joint consistency regime and each individually cited
consistent axiom or negation, close under the project's axiom implications
and apply the corresponding Lean-backed clauses. Include the guarded
forbidden-triple rules and the no-measurable-cardinal case from the pair
audit. The recorded axiom contexts leave 9,788,870 rows. Also apply the
196 signed catalogue consistency exclusions, each separately. For a
68-property row to survive, it must have some extension in each context.
The supporting signs can differ between contexts. Intersect the projected
sets, never the incompatible axiom assumptions.

The open-problem filter first uses five combinations in three open
content records. For the wider interpretation use the same
`generated_targets` extraction as the pair audit. Of 5,843 single-space
existence combinations, 1,048 are open and 157 half solved. Skip the
79 with unconditional witnesses and 25 with unconditional refutations.
For each remaining combination, remove a row only when every extension
under the unconditional theory entails that combination. This is a
proxy for difficulty based on declared status. It does not turn a
question about a particular named space or an unparsed prose question
into a universal restriction. Using only catalogue combinations written
entirely in main properties would leave 8,865,849 rows. These filters
use the project's available evidence and cannot detect every possible
relative consistency result.

For groups of questions, project the theory avoiding all of them at once.
If this loses no remaining rows, none individually could eliminate a row.
Otherwise split the group and test recursively down to individual questions.
One can accelerate this by finding combinations forced at a candidate row
and using SAT cores to discard other rows forcing the same combination.
For both samples a separate check tested the original contexts and computed
the forced literals of each row directly. The results agree with the
projected formula. SAT also checked the formula's equivalence to the
filtered projection, clause irredundancy and literal minimality. As in the
original experiment, the exact counts through width four use intersections
of decision diagrams with the subset witness tests.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
