# Further properties over the 101 profiles

The starting point is the table of [profiles](../universe-combinations.yaml) at
`a0bf2c0975`. The [existing count](../universe-properties.md) reports 746
settled questions out of 1,414. Each question asks what one exact profile
says about **one** further property. A positive and a negative answer in
different extensions of the same ground, with the same exact profile, suffice
for independence. A deduction from a special feature of a construction
does not suffice for implication. A model of a conjunction needs a single
witness to that conjunction.

The completion criterion for each entry is a compiled Lean proof of the
full implication (possibly of the negated property), or compiled proofs
of both model constructions with the same thirteen values. The checker
must retain the joint hypotheses and distinguish any large-cardinal
assumption. A single model, a consistent propositional assignment or a
draft argument leaves the question unresolved. The wider satisfiability
question asks for a single witness or an exclusion of each assignment.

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
* **Separation.** Try the [small support argument](parcels/support-separation.md)
  for models with random reals and no Souslin tree.
  Check [agreement of generic filters](parcels/separation.md) for other iterations.
* **Closed partitions.** [Compare](parcels/partition.md) the topology of the interval
  with the set-theoretic coding by trees.

## Reaping

For a splitting family with supports, each infinite subset of the
naturals is split outside a countable set of indices. A family of size
less than the continuum therefore has a common splitter. The union of
the exceptional sets has size at most the maximum of the size of that
family and $\aleph_0$, even for a singular continuum. Thus
$\mathfrak r=\mathfrak c$. In the absence of CH this rules out Miller
reaping. The same equality follows from either
$\mathfrak b=\mathfrak c$ or $\operatorname{cov}(\mathcal N)=\mathfrak c$.

This is why `NoMillerPrinciplesIn` alone need not include a reaping
conclusion. Its three fields give failure of grouping, approximation
and small hitting. The extra reaping conclusion can be inferred for
particular models using these rules when the hypotheses hold there.

## Free sets and Hechler reals

The plain profile of cell 5 with no Souslin tree now has a
[free-or-bounded model](../../../lean/TopologyByExample/Forcing/FreeHechler/Endpoint.lean).
If a thin tree were Souslin, an uncountable free set would be an
antichain, and an uncountable bounded set would be a chain, since every
pair of its points has a common strict upper bound. Thus separate
tree-destroying stages are unnecessary.

The central abstraction is
[`Book.Coupling`](../../../lean/TopologyByExample/Forcing/HechlerSplitting/Coupling.lean).
The caller describes how to extend two filters together by one stage
and which restrictions the conditions must satisfy. The limit argument
applies both to the original coded Hechler forcings and to iterations
mixing free sets and Hechler reals. Presentations of the individual
orders suffice for the splitting and Q-set arguments. The enumeration
of all thin relations still uses cardinal arithmetic in the ground.

## Organisation

The coordinator owns shared interfaces,
model records, the per-profile report, integration and validation. For each
parcel give a short mathematical argument first, then check the original
claim against the compiled library. Reuse existing models, preserve their
hypotheses, and isolate any gap before extending a construction.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
