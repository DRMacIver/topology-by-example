/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiPartitions
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Theorems.LocalProperties

/-!
# Topological properties of indexed Ψ-spaces

The isolated points form a countable dense set. The complementary discrete
subspace gives cardinal obstructions to separation and covering properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Cardinal Filter

namespace TopologyByExample.PsiPartitions.Data

variable {I : Type} (A : Data I)

/-- The image of the indexing map is an almost disjoint family. -/
theorem almostDisjoint : IsAlmostDisjointFamily (range A.trace) := by
  constructor
  · rintro _ ⟨i, rfl⟩
    exact A.infinite i
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
  exact A.finite fun h ↦ he (congrArg _ h)

/-- The family space is Hausdorff. -/
theorem t2Space : T2Space A.Space := PsiSpace.t2Space A.almostDisjoint.finite_inter

/-- The compact basic neighbourhoods are clopen. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace A.Space :=
  PsiSpace.zeroDimensionalSpace A.almostDisjoint.finite_inter

/-- A countable dense set is given by the natural points. -/
theorem dense : Dense (range A.pt) := PsiSpace.denseRange_nat A.almostDisjoint.infinite_members

/-- The space is separable. -/
theorem separableSpace : SeparableSpace A.Space := SeparableSpace.of_denseRange A.pt A.dense

/-- Every natural point is isolated. -/
theorem isolated : ∀ x ∈ range A.pt, IsOpen ({x} : Set A.Space) := by
  rintro _ ⟨n, rfl⟩
  exact PsiSpace.isOpen_singleton_nat n

/-- The set of all added points. -/
theorem range_tip : range A.tip = PsiSpace.addedPoints (𝒜 := range A.trace) := by
  ext x
  constructor
  · rintro ⟨i, rfl⟩
    exact mem_range_self _
  rintro ⟨⟨_, i, rfl⟩, rfl⟩
  exact mem_range_self i

/-- Only the added points lie outside the natural points. -/
theorem compl_range : (range A.pt)ᶜ = range A.tip := by
  rw [A.range_tip]
  ext x
  cases x <;> simp [pt, PsiSpace.addedPoints]

/-- The tips form a closed discrete subspace. -/
theorem closed_discrete : IsClosed (range A.tip) ∧ IsDiscrete (range A.tip) := by
  rw [A.range_tip]
  exact ⟨PsiSpace.isClosed_addedPoints, isDiscrete_iff_discreteTopology.mpr inferInstance⟩

/-- The basic neighbourhoods are countable. -/
theorem locallyCountableSpace : LocallyCountableSpace A.Space where
  out x := by
    cases x with
    | nat n => exact ⟨_, (PsiSpace.isOpen_singleton_nat n).mem_nhds rfl, countable_singleton _⟩
    | point a =>
      exact ⟨_, (PsiSpace.isOpen_basic a ∅).mem_nhds (PsiSpace.mem_basic a ∅),
        (countable_singleton _).union ((to_countable _).image PsiSpace.nat)⟩

/-- All these spaces have at least two points. -/
theorem nontrivial : Nontrivial A.Space := ⟨_, _, show A.pt 0 ≠ A.pt 1 from
  fun h ↦ zero_ne_one (PsiSpace.nat.inj h)⟩

/-- The cardinality of the space is the cardinality of the label set plus ℵ₀. -/
theorem cardinality : #A.Space = ℵ₀ + #I := by
  let f : ℕ ⊕ I → A.Space := Sum.elim A.pt A.tip
  have hi : Injective f := by
    rintro (m | i) (n | j) h
    · exact congrArg Sum.inl (PsiSpace.nat.inj h)
    · cases h
    · cases h
    exact congrArg Sum.inr (A.injective_tip h)
  have hs : Surjective f := by
    intro x
    rcases A.cases_space x with ⟨n, rfl⟩ | ⟨i, rfl⟩
    · exact ⟨.inl n, rfl⟩
    exact ⟨.inr i, rfl⟩
  rw [← mk_congr (Equiv.ofBijective f ⟨hi, hs⟩), mk_sum, mk_nat, lift_id, lift_id]

/-- For infinitely many labels, the tips alone have full cardinality. -/
theorem cardinality_infinite [Infinite I] : #A.Space = #I :=
  A.cardinality.trans (Cardinal.add_eq_right (aleph0_le_mk I) (aleph0_le_mk I))

/-- Countable compactness fails in the presence of infinitely many tips. -/
theorem not_countablyCompactSpace [Infinite I] : ¬ CountablyCompactSpace A.Space :=
  PsiSpace.not_countablyCompactSpace (infinite_range_of_injective A.injective)

/-- With uncountably many labels the closed discrete subspace violates countable extent. -/
theorem not_countableExtent [Uncountable I] :
    ¬ ∀ S : Set A.Space, ¬ S.Countable → ∃ x, AccPt x (𝓟 S) := by
  intro h
  have hn : ¬ (range A.tip).Countable := by
    rw [← le_aleph0_iff_set_countable, mk_range_eq A.tip A.injective_tip]
    exact (aleph0_lt_mk_iff.mpr inferInstance).not_ge
  obtain ⟨x, hx⟩ := h _ hn
  exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp A.closed_discrete x hx

/-- Continuum many tips prevent countable paracompactness. -/
theorem not_countablyParacompactSpace (h : 𝔠 ≤ #I) : ¬ CountablyParacompactSpace A.Space := by
  have := A.separableSpace
  have := isDiscrete_iff_discreteTopology.mp A.closed_discrete.2
  exact A.closed_discrete.1.not_countablyParacompactSpace_of_continuum_le_mk
    (h.trans_eq (mk_range_eq A.tip A.injective_tip).symm)

/-- Continuum many tips also prevent normality. -/
theorem not_normalSpace (h : 𝔠 ≤ #I) : ¬ NormalSpace A.Space := by
  have := A.separableSpace
  have := isDiscrete_iff_discreteTopology.mp A.closed_discrete.2
  exact A.closed_discrete.1.not_normal_of_continuum_le_mk
    (h.trans_eq (mk_range_eq A.tip A.injective_tip).symm)

/-- Pseudocompactness is equivalent to maximality of the family. -/
theorem pseudocompactSpace_iff :
    PseudocompactSpace A.Space ↔ IsMaximalAlmostDisjointFamily (range A.trace) := by
  refine ⟨fun h ↦ ⟨A.almostDisjoint, ?_⟩, PsiSpace.pseudocompactSpace⟩
  intro B hb
  by_contra hn
  have hc : IsClosed (A.pt '' B) := by
    apply isOpen_compl_iff.mp
    apply A.isOpen_iff.mpr
    intro i _
    have hf : (A.trace i ∩ B).Finite :=
      not_infinite.mp fun hi ↦ hn ⟨_, mem_range_self i, hi⟩
    rw [preimage_compl, preimage_image_eq _ (show Injective A.pt from
      fun _ _ h ↦ PsiSpace.nat.inj h), sdiff_compl]
    exact hf
  exact not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
    (hb.image (show Injective A.pt from fun _ _ h ↦ PsiSpace.nat.inj h).injOn) hc
    (fun x hx ↦ A.isolated x (image_subset_range _ _ hx)) h

/-- A countably infinite subfamily with a partitioner yields an infinite
set meeting every member of the family only finitely. -/
theorem not_maximal_of_partitions {f : ℕ → I} (hf : Injective f) {Z : Set ℕ}
    (hz : A.Partitions (range f) Z) : ¬ IsMaximalAlmostDisjointFamily (range A.trace) := by
  have h (n : ℕ) : ∃ m, m ∈ A.trace (f n) ∧ m ∈ Z ∧ ∀ i < n, m ∉ A.trace (f i) := by
    have hb := (finite_Iio n).biUnion fun i (hi : i < n) ↦
      A.finite (hf.ne hi.ne')
    obtain ⟨m, hm, hn⟩ := (A.infinite (f n)).exists_notMem_finite
      ((hz.1 _ (mem_range_self n)).union hb)
    exact ⟨m, hm, by_contra fun h ↦ hn (.inl ⟨hm, h⟩), fun i hi h ↦
      hn (.inr (mem_iUnion₂.mpr ⟨i, hi, hm, h⟩))⟩
  choose u hu using h
  have hi {i j} (hij : i < j) : u i ≠ u j := fun he ↦
    (hu j).2.2 i hij (he ▸ (hu i).1)
  have hinj : Injective u := fun i j he ↦ le_antisymm
    (le_of_not_gt fun h ↦ hi h he.symm) (le_of_not_gt fun h ↦ hi h he)
  intro hm
  obtain ⟨_, ⟨j, rfl⟩, hfin⟩ := hm.meets_infinite _ (infinite_range_of_injective hinj)
  by_cases hj : j ∈ range f
  · obtain ⟨i, rfl⟩ := hj
    apply hfin
    apply ((finite_Iic i).image u).subset
    rintro _ ⟨hx, n, rfl⟩
    exact ⟨n, le_of_not_gt fun h ↦ (hu n).2.2 _ h hx, rfl⟩
  exact hfin ((hz.2 _ hj).subset (inter_subset_inter_right _ (range_subset_iff.mpr
    fun n ↦ (hu n).2.1)))

/-- With infinitely many labels pseudonormality excludes pseudocompactness. -/
theorem not_pseudocompactSpace_of_pseudonormal [Infinite I] (hp : PseudonormalSpace A.Space) :
    ¬ PseudocompactSpace A.Space := by
  let f := Infinite.natEmbedding I
  obtain ⟨_, hz⟩ := A.pseudonormalSpace_iff.mp hp _ (countable_range f)
  exact fun h ↦ A.not_maximal_of_partitions f.injective hz (A.pseudocompactSpace_iff.mp h)

end TopologyByExample.PsiPartitions.Data
