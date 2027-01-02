# Convergence in the Scott part of the domain study

Keep the $T_0$ ambient assumption of
[#3112](https://github.com/DRMacIver/topology-by-example/pull/3112). After the 27 properties, append
W, Fréchet–Urysohn, sequential and countably tight, in [that order](properties.txt). Restrict to the
candidates with the Scott bit true. A Scott dcpo additionally has the $d$-space bit true.

| Selection | Candidates | Realized in ZFC | Independent | Impossible | Unclassified here |
|---|---:|---:|---:|---:|---:|
| Scott | 872 | 673 | 32 | 139 | 28 |
| Core-compact Scott | 568 | 421 | 32 | 115 | 0 |
| Locally compact Scott dcpo | 171 | 113 | 12 | 46 | 0 |
| Scott, forgetting Fréchet–Urysohn | 739 | 637 | 32 | 70 | 0 |

These counts have a useful interpretation for choosing properties. On the Scott part, sequentiality
and countable tightness give exactly the same bit already in the initial projection. In the
core-compact part, Fréchet–Urysohn, strong Fréchet–Urysohn and bisequentiality all give this same
bit by [the equivalence theorem](../Convergence.md). W separates spaces even in the locally compact
case. The 32 conditional cases all have the same truth value, as in the
[28-property calculation](../study3112/Study.md).

## Accounting for the candidates

Catalogue replay supplies [593 unconditional recipes](recipes.json) and four conditional ones. The
[279 candidates without a catalogue recipe in ZFC](pending.txt) include those four.

* **109 with W.** The three convergence bits are true. Use the 28-property calculation, giving 36
  unconditional examples, 32 independent cases and 41 exclusions.
* **98 exclusions without W.** Convergent strong Choquet play and countable tightness give first
  countability in 52 cases. In 43 more, core compactness and countable tightness force
  Fréchet–Urysohn. In the remaining three, Noetherianity and countable tightness force first
  countability. The first and last tests contradict failure of W.
* **44 unconditional examples without W.** Four old sums have a summand `omega-one-succ-scott`. Its
  top is in the closure of the countable ordinals and of no countable subset of them. For 36 use a
  binary sum of a first-countable witness and the
  [split pair with an added point](../Convergence.md). The last four come from the
  [packet example](../SeqPacket/Proof.md), optionally adjoining a least point, an isolated greatest
  point, or both to vary compactness and Baireness.
* **28 outside the core-compact part.** All require Fréchet–Urysohn. Each has a catalogue example
  with exactly the same other 30 coordinates and the Fréchet bit false. This is enough to classify
  the projection forgetting that bit. The calculation makes no assertion about the literature status
  of the 28 candidates.

For the sums all the properties are conjunctions on two summands. The checker verifies the bitwise
intersection, the available first-countable source and the resulting word. For the split example the
positive properties, failure of W and failure of convergent strong Choquet play are in
`Convergence.Split.counterexample`. Noetherianity would imply first countability here. The projected
theory then leaves just one word, `0000111010011111000000100000111`. For the other four words use
`Convergence.PacketRows.four`. The checker also verifies uniqueness of these completions in the
projection.

## Replay

Run `python3 -B check.py` here after the [previous trial](../study3112/Study.md). Add `--details` to
list the decision and witness or obstruction for each of the 279 words. Use `--project` from the
root of a checkout at
[2aa24e0](https://github.com/DRMacIver/topology-by-example/tree/2aa24e08a53c3101b1b5938b339b98d75338417f)
with the project environment and `PYTHONPATH=src` to recompute the candidate set and check the
catalogue recipes.

The count is an external calculation with the proved implications and example properties as inputs.
The trial adds no properties, recipes or counts to the registered study.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
