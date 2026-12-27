# Further properties over the 101 profiles

The starting point is the table of [profiles](../universe-combinations.yaml) at
`a0bf2c0975`. The [existing count](../universe-properties.md) reports 746
settled questions out of 1,414. Each question asks what one exact profile
says about **one** further property. A positive and a negative answer in
different extensions of the same ground, with the same exact profile, suffice
for independence. A deduction from a special feature of a construction
does not suffice for implication. A model of a conjunction needs a single
witness to that conjunction.

## First constructions to check

* **Free sequences.** The statement of `Joint.exists_stagePoset` supplies a
  poset in each CH model. A name for an arbitrary such order should suffice,
  without a new definition of its conditions at every stage. The test is to
  discharge `hasJointIterands_of_frees`. The reflection, last collapse and
  choices of companion iterands are already theorems in `FarRelationRows`.
  The conclusion FP gives SA, and SA together with J gives B. A further
  principle is needed for A.
* **Uniformisation.** Test whether one preservation argument for the
  [ladder iterand](parcels/ladders.md) suffices for the rows with a Souslin tree.
* **Free or bounded.** Test the [Hechler argument](parcels/hechler.md)
  against the current iteration library.
* **Simultaneous values.** [Audit](parcels/audit.md) the correspondence
  between model statements and what can be read from them.

These are research targets. The two poset arguments and the anticipated
coverage are unverified at the outset. The coordinator owns shared interfaces,
model records, the per-profile report, integration and validation. For each
parcel give a short mathematical argument first, then check the original
claim against the compiled library. Reuse existing models, preserve their
hypotheses, and isolate any gap before extending a construction.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
