# Which existing proofs decide more catalogue questions?

The immediate Johnstone proof landed in [PR 387](https://github.com/DRMacIver/topology-by-example/pull/387).
The subsequent audit found fifteen more resolutions. The numbers below count distinct catalogue
IDs. An implication joining two open questions counts as zero resolutions.

| Existing mathematics | What it settles |
| --- | --- |
| Countable transitive model certificates and complementary space theorems | Seven named-space questions. The two cubes of weight ℵ₁ contain βℕ exactly under CH (5549, 5784), and are sequentially compact exactly when the splitting number exceeds ℵ₁ (5550, 5785). First countability of the Franklin–Rajagopalan space and its countable power is equivalent to the tower number being ℵ₁ (5613, 5612). The weight bound for βD(ω₁) is equivalent to 2^ℵ₁ = 𝔠 (5761). |
| Gerlits–Efimov and the weight bound for non-ccc extremally disconnected compacta | Three existence questions with exact cardinal criteria. The dyadic rows 5000 and 5004 are equivalent respectively to failure of CH and to the splitting number exceeding ℵ₁. Row 5007 is equivalent to 2^ℵ₁ = 𝔠. Each equivalence includes an obstruction applying to *every* proposed witness. |
| The diagonal of the double-arrow square and Katětov’s product theorem | The square gives 5008. Its product with Cantor space gives 5009. |
| Complete arc spaces | Retain all vertices and just the edges between members of a countable dense set. The subspace is closed, separable and locally connected. The Franklin–Rajagopalan vertices give a closed non-Lindelöf subspace for 5157. Weak local compactness of this construction has not been established. |
| Connected components in a product | In Baire space times the real projective plane, the fibres are components. A countable dense set can meet a component in exactly one point while another meets every occupied component at least twice. A compatible group would induce one on the identity component. This gives 5368. |
| Dropping a redundant hypothesis | Evgenii Pavlov’s proof of 2737 applies to every scattered compact Hausdorff space. It covers the additional Sokolov hypothesis in 3890. |

In all ten independence records, a first-order *cardinal* sentence holds in one countable
transitive model of ZFC and fails in another. Lean proves the equivalence with the catalogue
statement in its ambient set universe. These records do not give separate first-order encodings
of the topological statements.

## What we searched

The original search seeded a bounded exploration from spaces mentioned in solution files.
It could discard an operand before trying it against the right partner. Even a complete search
of pairs using those transfer rules would miss proofs by cardinal equivalence, implications
between questions, and constructions whose decisive property has no transfer rule.

On base `55bbe667`, the search considered 87 unclaimed generated existence questions. Asking Lean
for missing nonempty and nontrivial instances supplied 102 facts about 89 spaces. The 552
unconditional named spaces then gave 544 distinct profiles of signed properties and side
conditions. We tried all 295,936 ordered pairs under each of sum, product and wedge, all nine
unary operations on each base profile, and extensions of 90 selected intermediates. In total,
1,187,274 construction evaluations yielded 257,814 distinct profiles and no direct witness.
In particular an apparent nine-row lead requiring local connectedness disappeared when the
nonemptiness hypotheses of the existing product theorem became available.

After integrating the fifteen solutions on base `332c36fb`, we repeated the search on 80
remaining existence questions. Each proposed auxiliary lemma was elaborated against the canonical
space type. This accepted 56 of 60 candidates. Extending 180 intermediates chosen across different
missing facts gave 1,481,844 evaluations and 338,469 distinct profiles. There were no direct row
or named-cell matches and no further complementary-case leads. This run excluded the 333 solution
IDs present in open PRs 356, 365, 372 and 379 at the time. This does not exhaust arbitrary products
of depth two or triples of constructed spaces.

The most widely shared remaining gap in that run asked for perfect normality of a space
homeomorphic to the lexicographically ordered Hilbert cube. That particular lead cannot work.
The cube is compact and fails the countable chain condition, while a perfectly normal Lindelöf
space is hereditarily Lindelöf and hence has the countable chain condition.

The literature search compared 4,222 Type A statements outside FrontierMined. Its parser recognized
3,818. Lean accepted 171 directed implications and 10 incompatible or exhaustive pairs. Eight
textual matches failed elaboration. Before recording 3890 there was one usable transfer of a
recorded proof. Running the check afterwards found none. With the pending submissions excluded,
137 checked relationships linked 243 still-unrecorded questions. The other 404 statements were
outside the parser's fragment.

We also tried named witnesses on both sides of each of the 17 individual assumptions that appeared
in named-space value cases or existence requirements. No remaining existence row in that scan had
a named witness on both sides of the same assumption. One-sided witnesses for 5207 and 5210 do
not settle those rows. Their regularity hypotheses fall short of the perfect normality needed by
the available compactness obstruction, and a ZFC witness would answer Nyikos’s Problem 1.
The broader function-space pilot produced no further credited result. In particular, we set aside
the empty-subspace reading of 3151. No conclusion about its nonempty version follows from it.

## Repeating the search

Use the built Lean library. Put one problem ID per line in `work/reserved.txt` by collecting the
solution YAML filenames from all pages of the changed-file lists of open PRs. Include only files
present at the head and check the head revision after pagination. Merged records are read directly
from the checkout. The search does not import proof claims from open PRs.

```sh
uv run tools/solution_witness_search.py --all-pairs --deeper 180 --near-limit 200 \
  --probe-instances --check-signatures --exclude-ids work/reserved.txt > work/profile-search.json
uv run tools/problem_implications.py --verify --exclude-file work/reserved.txt > work/relations.json
```

The ordered-pair pass is exhaustive within its operators and profile model. Extension to a
second layer is bounded. A missing signed property may be mathematically false, and two different
spaces can have the same recorded profile. Check a proposed witness and the entire catalogue
statement in Lean before adding a resolution.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
