# The βℕ coordinates in a candidate 35-cube

The two missing spaces in the [problem](../full-cubes/beta-nat/README.md)
are still undecided in ZFC. The following are the formal results, with
hypotheses. All modules except the last application are in
[CubeBeta](../../lean/TopologyByExample/Spaces/CubeBeta).

## Space (a)

[Examples](../../lean/TopologyByExample/Spaces/CubeBeta/Examples.lean)
gives the 33 simultaneous signs and connectedness. Use a compact core with
separating clopen labels closed under complementation, in the arrangement
specified by `criterion`. The labels make the isolated part of an intermediate
space. A joint sees a label and a common hub, and neighbourhoods on the core
are determined by finitely many forbidden labels. An open extension and a
finite factor provide the final markings. The construction transfers α₄ and
detects βℕ exactly. Pseudoradiality would pass back to the core.

For a Cantor cube with κ coordinates, 𝔰 ≤ κ ≤ 𝔠, the marked example fails
pseudoradiality, has α₄ exactly when κ < 𝔟 and contains βℕ exactly when
κ = 𝔠. Thus `exists_profile` applies when 𝔰 < 𝔟. This criterion for the
construction does not rule out other examples.

[Exclusion](../../lean/TopologyByExample/Spaces/CubeBeta/Exclusion/Conclusions.lean)
handles compact Hausdorff cores of weight at most 𝔠 under CH. With at most
𝔠 orbits and no copy of βℕ, the points of countable π-character have size
at most 𝔠 and meet every nonempty Gδ. A failure of pseudoradiality forces
an orbit larger than 𝔠, failure of countable tightness and failure of hereditary
separability. The proof uses the library's mapping theorem of Šapirovskiĭ.
Independently, a sequence without a convergent subsequence in a compact
Hausdorff space has at least $2^{\mathfrak t}$ cluster points. Apply the
cardinality theorem to the closure of its range and discard the range.

## Space (b)

The [layered constructions](../../lean/TopologyByExample/Spaces/CubeBeta/Layers)
use partial coordinate assignments, ordered by extension. Countable domains
and finite agreement tests control convergence. The two incidence rules for
the leaves give different answers to coherence. For the coherent case the
upper part is βℕ. The version with the remainder in its place is outside that
proof. For the other case one uses a group of finite sums of evaluations on
clopens of the remainder.

Each underlying space is pseudoradial exactly under CH. Under CH both
satisfy α₁. The crossing example then has exactly five orbits and fails
coherence. The coherent example has more than 𝔠 orbits. After the open
extension and finite marking, `marked_five` and `marked_coherent` verify
all required signs except that one proved failure apiece and the untested
compact-open group condition. Only finiteness of the orbit count is asserted
for the first marked product.

The [triple applications](../../lean/TopologyByExample/OpenProblems/Resolved/CubeBetaTriples.lean)
are unconditional. Embed the existing chain space for TBE-OP-11337 into
the finitely supported integer vectors on it with the final topology for
all translates of the unit-vector map. This gives homogeneity. Radially
closed sets pull back to closed sets on every translate, so the hull is
pseudoradial. A private extension and finite factor give one pseudoradial
space containing βℕ which is simultaneously semiregular, has finitely many
orbits and admits no H-space structure.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
