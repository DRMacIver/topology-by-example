/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.Pracompactness
import TopologyByExample.Cardinals.StandardCompact

/-!
# Compactifications with a connected remainder and dense isolated points

Over a countable dense set in the remainder put infinitely many isolated
points per enumerated point. Include a further sequence of isolated points
which can witness failure of sequential pseudocompactness. Each clopen set
is finite or cofinite by compactness and connectedness of the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace OnePoint Filter

namespace TopologyByExample.SequenceRemainder

variable {X : Type*} (f g : ℕ → X)

/-- Use the zeroth column for the additional sequence. -/
def label (d : ℕ × ℕ) : X := if d.2 = 0 then g d.1 else f d.1

/-- In the product, retain the graph and the whole fibre over infinity. -/
def carrier : Set (X × OnePoint (ℕ × ℕ)) :=
  {p | ∀ d : ℕ × ℕ, p.2 = ↑d → p.1 = label f g d}

/-- The space with the subspace topology. -/
abbrev Space := ↥(carrier f g)

/-- A point of the remainder. -/
def root (x : X) : Space f g := ⟨(x, ∞), fun d h ↦ (infty_ne_coe d h).elim⟩

/-- An isolated point. -/
def leaf (d : ℕ × ℕ) : Space f g :=
  ⟨(label f g d, ↑d), fun _ h ↦ congrArg (label f g) (coe_injective h)⟩

instance : Nonempty (Space f g) := ⟨leaf f g (0, 0)⟩

variable [TopologicalSpace X]

/-- The original space embeds as the remainder. -/
theorem embedding : IsEmbedding (root f g) :=
  IsEmbedding.of_leftInverse (fun _ ↦ rfl)
    (show Continuous (fun p : Space f g ↦ p.val.1) from continuous_fst.comp continuous_subtypeVal)
    ((continuous_id.prodMk continuous_const).subtype_mk _)

private theorem open_tag (d : ℕ × ℕ) : IsOpen ({↑d} : Set (OnePoint (ℕ × ℕ))) := by
  simpa using (isOpenMap_coe ({d} : Set (ℕ × ℕ)) (isOpen_discrete _))

/-- The singleton determined by each finite tag is open. -/
theorem open_leaf (d : ℕ × ℕ) : IsOpen ({leaf f g d} : Set (Space f g)) := by
  have he : {leaf f g d} = (fun p : Space f g ↦ p.val.2) ⁻¹' {↑d} := by
    ext p
    exact ⟨by rintro rfl; rfl, fun h ↦ Subtype.ext (Prod.ext (p.property d h) h)⟩
  rw [he]
  exact (open_tag d).preimage (continuous_snd.comp continuous_subtypeVal)

/-- A compact T₁ space gives a compact graph with remainder. -/
theorem compact [T1Space X] [CompactSpace X] : CompactSpace (Space f g) := by
  have hc : IsClosed (carrier f g) := by
    have he : carrier f g = ⋂ d : ℕ × ℕ,
        Prod.fst ⁻¹' {label f g d} ∪ Prod.snd ⁻¹' ({↑d} : Set (OnePoint (ℕ × ℕ)))ᶜ := by
      ext p
      simp only [carrier, mem_ofPred_eq, mem_iInter, mem_union, mem_preimage,
        mem_singleton_iff, mem_compl_iff]
      exact forall_congr' fun d ↦ ⟨fun h ↦ or_iff_not_imp_right.mpr fun e ↦ h (not_not.mp e),
        fun h e ↦ h.resolve_right (not_not.mpr e)⟩
    rw [he]
    exact isClosed_iInter fun d ↦ (isClosed_singleton.preimage continuous_fst).union
      ((open_tag d).isClosed_compl.preimage continuous_snd)
  exact isCompact_iff_compactSpace.mp hc.isCompact

/-- A countable base of the remainder gives one of the compactification. -/
theorem secondCountable [SecondCountableTopology X] : SecondCountableTopology (Space f g) := by
  have : SecondCountableTopology (OnePoint (ℕ × ℕ)) := by
    rw [← Cardinals.weight_eq_aleph0_iff, Cardinals.Standard.weight_onePoint,
      Cardinals.weight_eq_aleph0_iff]
    infer_instance
  infer_instance

/-- The leaves are dense when the repeated sequence has dense range. -/
theorem denseIsolated (hd : DenseRange f) : DenseIsolatedPoints (Space f g) := by
  intro p
  cases he : p.val.2 using OnePoint.rec with
  | coe d =>
    have hp : p = leaf f g d := Subtype.ext (Prod.ext (p.property d he) he)
    rw [hp]
    exact subset_closure (open_leaf f g d)
  | infty =>
    refine mem_closure_iff.mpr fun U hu hp ↦ ?_
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    have hopen := hv.preimage (show Continuous (fun x : X ↦ (x, ∞)) from
      continuous_id.prodMk continuous_const)
    have hx : (p.val.1, (∞ : OnePoint (ℕ × ℕ))) ∈ V := by rw [← he]; exact hp
    obtain ⟨n, hn⟩ := hd.exists_mem_open hopen ⟨_, hx⟩
    have ho := hv.preimage (show Continuous (fun z : OnePoint (ℕ × ℕ) ↦ (f n, z)) from
      continuous_const.prodMk continuous_id)
    have hk := (isOpen_iff_of_mem (show ∞ ∈ _ from hn)).mp ho
    have hi : Function.Injective (fun k : ℕ ↦ (n, k + 1)) :=
      fun _ _ e ↦ Nat.succ.inj (congrArg Prod.snd e)
    obtain ⟨k, h⟩ := (hk.2.finite_of_discrete.preimage hi.injOn).exists_notMem
    refine ⟨leaf f g (n, k + 1), ?_, open_leaf f g _⟩
    change (label f g (n, k + 1), ↑(n, k + 1)) ∈ V
    simpa [label] using show (f n, (↑(n, k + 1) : OnePoint (ℕ × ℕ))) ∈ V from not_not.mp h

private theorem finite_of_empty [T1Space X] [CompactSpace X] {A : Set (Space f g)}
    (hc : IsClosed A) (ha : (root f g) ⁻¹' A = ∅) : A.Finite ∧ A ⊆ range (leaf f g) := by
  have ht : A ⊆ range (leaf f g) := by
    intro p hp
    cases e : p.val.2 using OnePoint.rec with
    | coe d => exact ⟨d, (Subtype.ext (Prod.ext (p.property d e) e)).symm⟩
    | infty =>
      have hr : p = root f g p.val.1 := Subtype.ext (Prod.ext rfl e)
      have hx : p.val.1 ∈ root f g ⁻¹' A := hr ▸ hp
      rw [ha] at hx
      exact hx.elim
  let := compact f g
  refine ⟨hc.isCompact.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_), ht⟩
  intro p hp
  obtain ⟨d, rfl⟩ := ht hp
  exact ⟨_, open_leaf f g d, inter_eq_left.mpr (singleton_subset_iff.mpr hp)⟩

/-- A connected compact remainder leaves only countably many clopen sets. -/
theorem clopens [T1Space X] [CompactSpace X] [PreconnectedSpace X] :
    CountablyManyClopenSets (Space f g) := by
  have hc := countable_ofPred_finite_subset (countable_range (leaf f g))
  apply countable_coe_iff.mpr
  refine (hc.union (hc.image (fun U ↦ Uᶜ))).mono fun U hu ↦ ?_
  change IsClopen U at hu
  rcases isClopen_iff.mp (hu.preimage (embedding f g).continuous) with he | he
  · exact Or.inl (finite_of_empty f g hu.isClosed he)
  refine Or.inr ⟨Uᶜ, finite_of_empty f g hu.compl.isClosed ?_, compl_compl U⟩
  rw [preimage_compl, he, compl_univ]

/-- The open singletons over the extra sequence detect its lack of convergence. -/
theorem subsequence (h : SequentiallyPseudocompactSpace (Space f g)) :
    ∃ a, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (g ∘ φ) atTop (𝓝 a) := by
  obtain ⟨p, φ, hm, hp⟩ := h (fun n ↦ {leaf f g (n, 0)})
    (fun _ ↦ open_leaf f g _) (fun _ ↦ singleton_nonempty _)
  refine ⟨p.val.1, φ, hm, fun U hu ↦ ?_⟩
  have hc : Continuous (fun q : Space f g ↦ q.val.1) := continuous_fst.comp continuous_subtypeVal
  change ∀ᶠ n in atTop, g (φ n) ∈ U
  filter_upwards [hp _ (hc.continuousAt hu)] with n hn
  obtain ⟨q, hq, he⟩ := hn
  obtain rfl := mem_singleton_iff.mp he
  exact hq

private theorem contains_interval : ContainsCantorSet unitInterval := by
  apply ContainsCantorSet.of_compact_metrizable
  intro h
  have hc := Cardinal.mk_le_aleph0 (α := unitInterval)
  rw [Cardinal.mk_unitInterval] at hc
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- A compactification with the interval as remainder. -/
abbrev Interval := Space (denseSeq unitInterval) (denseSeq unitInterval)

/-- The original interval contains a Cantor copy. -/
theorem interval_cantor : ContainsCantorSet Interval :=
  contains_interval.embedding (embedding _ _)

/-- The ordinary dense sequence is repeated above the interval. -/
theorem interval_dense : DenseIsolatedPoints Interval :=
  denseIsolated _ _ (denseRange_denseSeq _)

/-- The continuum cube has a sequence without any convergent subsequence. -/
theorem exists_bad : ∃ g : ℕ → ContinuumCube,
    ¬ ∃ a, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (g ∘ φ) atTop (𝓝 a) := by
  by_contra! h
  apply ContinuumCube.not_seqCompactSpace
  constructor
  intro g _
  obtain ⟨a, φ, hm, ht⟩ := h g
  exact ⟨a, mem_univ a, φ, hm, ht⟩

/-- Fix a sequence in the continuum cube without a convergent subsequence. -/
def bad : ℕ → ContinuumCube := exists_bad.choose

/-- A dense sequence in the continuum cube. -/
def denseCube : ℕ → ContinuumCube :=
  @denseSeq ContinuumCube _ ContinuumCube.separableSpace inferInstance

/-- A compactification with the continuum cube as remainder. -/
abbrev Cube := Space denseCube bad

/-- The constant functions form an embedded interval. -/
theorem cube_cantor : ContainsCantorSet Cube := by
  have hc : Continuous (fun x : unitInterval ↦ (fun _ : unitInterval ↦ x)) :=
    continuous_pi fun _ ↦ continuous_id
  have hi : Function.Injective (fun x : unitInterval ↦ (fun _ : unitInterval ↦ x)) :=
    fun _ _ h ↦ congrFun h 0
  exact (contains_interval.image hc hi).embedding (embedding _ _)

/-- The isolated points over the cube are dense. -/
theorem cube_dense : DenseIsolatedPoints Cube := by
  let := ContinuumCube.separableSpace
  exact denseIsolated _ _ (denseRange_denseSeq _)

/-- The extra sequence in the cube prevents sequential pseudocompactness. -/
theorem cube_not_sequentiallyPseudocompact : ¬SequentiallyPseudocompactSpace Cube :=
  fun h ↦ exists_bad.choose_spec (subsequence denseCube bad h)

end TopologyByExample.SequenceRemainder
