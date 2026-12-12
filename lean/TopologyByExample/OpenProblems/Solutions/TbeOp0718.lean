/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0718.Charts
public import TopologyByExample.OpenProblems.Solutions.TbeOp0718.Extension
public import TopologyByExample.OpenProblems.Solutions.TbeOp0718.Sequence

/-!
# Small retractions of dendroids and their consequences

J. J. Charatonik, *On an old problem of Knaster*, asks whether every dendroid
has small retractions onto trees. This is the displacement formulation of
TBE-OP-0058. A point and its image belong to the same fiber.

For Questions 2 and 3 we retain the arc hulls in the proof of TBE-OP-0058
and allow an arbitrary prescribed finite set. For the prescribed-tree
strengthening see R. Cauty, *Sur l'approximation interne des dendroïdes par des arbres*
(2007), Theorem 1. Extension into the tree gives
the approximative absolute retract property. Uniform limits of partial
composites give the coordinates of a homeomorphism onto an inverse limit of
nested finite trees. The same construction gives the displacement result
with the local chart convention for trees from the Encyclopedia of General Topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

/-- Every metric dendroid admits arbitrarily small retractions onto finite trees. -/
theorem knaster : CharatonikKnasterDendroidSmallRetractionsOntoTrees := by
  intro X _ hX ε hε
  obtain ⟨T, r, _, hT, hr, hfix, hfib⟩ := TbeOp0058.knaster X hX ε hε
  exact ⟨T, r, hT, hr, hfix, fun x ↦ hfib (r x) x (r x).val rfl (hfix (r x))⟩

/-- Every metric dendroid is an approximative absolute retract
(Charatonik and Prajs, Question 2). -/
theorem aar : CharatonikEveryDendroidIsAar := by
  intro X _ hX
  let : CompactSpace X := hX.1.1.2.1
  let : Nonempty X := hX.1.1.2.2.1.toNonempty
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro Y _ e he ε hε
  obtain ⟨T, _, hd⟩ := exists_tree hX (finite_empty : (∅ : Set X).Finite) hε
  let f : Y → X := Function.extend e T.map (fun _ ↦ T.root)
  have heq (x : X) : f (e x) = T.map x := he.injective.extend_apply T.map _ x
  have hf : ContinuousOn f (range e) := by
    rw [← image_univ, he.isInducing.continuousOn_image_iff, show f ∘ e = T.map from funext heq]
    exact T.map.continuous.continuousOn
  have hm : MapsTo f (range e) T.carrier := by
    rintro _ ⟨x, rfl⟩
    exact (heq x).symm ▸ T.mem x
  obtain ⟨g, hg, _, hgf⟩ := T.extend hX (isCompact_range he.continuous).isClosed hf hm
  refine ⟨g, hg, fun x ↦ ?_⟩
  rw [hgf (mem_range_self x), heq x]
  exact hd x

/-- The displacement theorem with the finite-tree convention of the
Encyclopedia of General Topology, including nondegeneracy and real charts. -/
theorem encyclopedia : EncyclopediaAndHandbook.DendroidEpsilonRetractionOntoTree := by
  intro X _ hX ε hε
  obtain ⟨x, y, hxy⟩ := hX.1.1.1.exists_pair_ne
  obtain ⟨T, hT, hd⟩ := exists_tree hX ((finite_singleton y).insert x) hε
  have hnt : Nontrivial T.carrier :=
    ⟨⟨⟨x, hT (.inl rfl)⟩, ⟨y, hT (.inr rfl)⟩, fun he ↦ hxy (congrArg Subtype.val he)⟩⟩
  exact ⟨T.carrier, fun z ↦ ⟨T.map z, T.mem z⟩, T.encyclopedia hX hnt,
    T.map.continuous.subtype_mk _, fun t ↦ Subtype.ext (T.fixes t.property), hd⟩

/-- Every dendroid is an inverse limit of nested finite trees with
retractions as bonding maps (Charatonik and Prajs, Question 3). -/
theorem inverseLimit : CharatonikDendroidInverseLimitNestedTreesRetractions := by
  intro X _ hX
  let : TopologicalSpace.MetrizableSpace X := hX.1.2
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  let : CompactSpace X := hX.1.1.2.1
  obtain ⟨D⟩ := exists_sequence hX
  have hsub (n : ℕ) : (D.tree n).carrier ⊆ (D.tree (n + 1)).carrier :=
    D.nested (Nat.le_succ n)
  refine ⟨D.Stage, fun _ ↦ inferInstance, fun n ↦ inclusion (hsub n), fun n ↦ D.bond n,
    ?_, ⟨D.homeomorph⟩⟩
  exact fun n ↦ ⟨(D.tree n).tree, IsEmbedding.inclusion _, (D.bond n).continuous,
    fun t ↦ Subtype.ext ((D.tree n).fixes t.property)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0718
