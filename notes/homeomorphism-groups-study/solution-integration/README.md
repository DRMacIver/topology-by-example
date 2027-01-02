# Solved existence questions as named spaces

This batch moves the spaces behind solved catalogue problems of the
[homeomorphism groups study](../obstructions.md) out of
`lean/TopologyByExample/OpenProblems/Resolved/` into the main library and
gives them content pages.

## Starting point (computed, 2 January 2027)

The catalogue statements with a full positive solution were closed under the
implications with the study tools, and compared with the 831 profiles without
an example.

* 21 of the 39 questions in `refinements.json` have an example, as listed in the
  obstruction analysis.
* 32 of the 37 questions in `obstructions.json` have an example. TBE-OP-5793 has
  only an equivalence with TBE-OP-1777. TBE-OP-11506, 11526, 11538 and 11564
  have no solution record.
* 68 open profiles are determined in all 23 properties by one solution.
* 109 solutions bear on these questions or profiles. They live in 47 modules, resting
  on 117 modules of supporting mathematics that mention no catalogue problem.

The supporting modules were moved first, with a script and without changing proofs,
into `Spaces/` and `Theorems/`. The parcels below treat the 47 modules.

## Outcome

The batch added 99 spaces and ten families. The 47 solution modules are adapters with their
original statements, and the award files are unchanged. The certificate grew from 2,107 to 2,300 complete
examples, leaving 638 profiles and [85 minimal questions](../obstructions.md).

## Parcels

| Parcel | Spaces | Solutions |
|---|---|---|
| A, prescribed countable groups | contact topologies for a countable permutation group | 6356, 6359, 6362, 6365, 6377, 6378, 6382–6384, 6396, 6400–6402, 6413, 6414, 6418, 6430, 6434, 11653 |
| B, finitary affine and projective motions | topologies with uncountable periodic groups | 6267, 6270, 6276, 6279, 6295, 6298, 6300, 6303, 6311, 6314, 6320, 6323, 6339, 6342, 6344, 6347 |
| C, uniquely homogeneous graphs | graphs over dense subspaces | 6172–6245 (19 profiles), 11507, 11510, 11512, 11513, 11520, 11534, 11535, 11544, 11566 |
| D, compactifications, joins and sums | built from the graphs, and compact spaces | 11515, 11516, 11518, 11519, 11528, 11530, 11531, 11536, 11543, 11545–11547, 11549, 11551, 11555, 5110 |
| E, almost disjoint and radial constructions | hyperconnected and radial T₁ spaces | 6285, 6290, 6305, 6308, 6329, 6349, 6357, 6360, 6363, 6366, 6583, 6585, 6591, 6593, 6611, 11501, 11646, 11649, 11650, 11654 |
| F, individual spaces | one construction each | 11533, 11550, 11553, 11558, 11559, 11562, 11567, 11651, 11656, 11657 |

## Rules for a parcel

Read `AGENTS.md`, `content/README.md` ("Families of spaces" and "Adding a space"),
`content/STYLE.md`, and "Integrating solved open problems into the main theory" in
`docs/agents/lean.md`.

**Lean.** Turn each existence proof into a named type in the main library, in the directory of its
supporting modules, with its topology as an instance. Choices made in a proof
(a generic colouring, a skeleton, an ultrafilter) become definitions by `Classical.choice`
with a theorem giving the chosen object's properties. Each property value is an instance or a named theorem
`not_…` for that type, or for the whole family under explicit hypotheses. No module outside
`OpenProblems/` may import `OpenProblems`. The solution module then becomes a thin adapter:
same module name, same declaration names and types, proved from the new type. Do not
touch `data/open-problems/solutions/`. Keep the original copyright, authors and disclosure in every file holding moved
mathematics and add the sentence "Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver." Narrow imports, documented declarations, no warnings, no `sorry`.

**Content.** Use one family for a construction that serves several profiles, with conditions
for the parameters, so that each value is proved once. Otherwise use individual spaces. Assert the
natural facts only. Everything the implications give is derived. Write under `staging/families/` and
`staging/spaces/`. Every value file has a complete informal proof in our own words.
Descriptions say only what the page or a linked page proves. Pages do not
mention Lean, problem numbers or this study. Each solution's conclusions must all
be known for the corresponding space (check with the profile script). Where a
solution leaves some of the 23 properties open and a short proof settles one, add it, since full
profiles become witnesses.

**Hand back.** For each solution: the space id and its computed profile. Also every file
created, moved or deleted, anything needed in shared files, and anything false or unproved.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
