/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.LeafBundle031
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Topology.Separation.GDelta

/-!
# Rational lines with a common limit point

Adjoin a point to a sum of rational lines, requiring its neighbourhoods to contain
all but finitely or countably many entire lines. The individual lines are clopen.
The complement of the added point is completely normal and the whole space has
a clopen basis, so complete normality extends to the whole space. For uncountably
many lines the new point is not a Gδ. The constant rational sections, with the
extra point included, are closed nowhere dense and cover the space. They are compact
in the cofinite case, where any sequence from distinct lines converges to the apex.
In the cocountable case no countable set of ordinary points accumulates at the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.RationalBouquet

/-- The flag is true for cocountable neighbourhoods and false for cofinite ones. -/
inductive Space (I : Type) (c : Bool)
  /-- The extra point. -/
  | apex
  /-- A point on a rational line. -/
  | pt (i : I) (q : ℚ)

open Space

variable {I : Type} {c : Bool}

instance : Inhabited (Space I c) := ⟨apex⟩

/-- Which families of lines must be included in a neighbourhood of the apex. -/
def large (I : Type) (c : Bool) : Filter I := if c then cocountable else cofinite

private theorem countable_compl {s : Set I} (hs : s ∈ large I c) : sᶜ.Countable := by
  cases c
  · exact (show sᶜ.Finite from hs).countable
  exact mem_cocountable.mp hs

private theorem large_cofinite {s : Set I} (hs : sᶜ.Finite) : s ∈ large I c := by
  cases c
  · exact hs
  exact mem_cocountable.mpr hs.countable

instance : TopologicalSpace (Space I c) where
  IsOpen S := (∀ i, IsOpen (pt i ⁻¹' S)) ∧ (apex ∈ S → ∀ᶠ i in large I c, ∀ q, pt i q ∈ S)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ Eventually.of_forall fun _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ h k := ⟨fun i ↦ (h.1 i).inter (k.1 i), fun ha ↦
    ((h.2 ha.1).and (k.2 ha.2)).mono fun _ h q ↦ ⟨h.1 q, h.2 q⟩⟩
  isOpen_sUnion S h := by
    constructor
    · intro i
      rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1 i
    · intro ha
      obtain ⟨s, hs, ha⟩ := mem_sUnion.mp ha
      exact ((h s hs).2 ha).mono fun _ hi q ↦ mem_sUnion.mpr ⟨s, hs, hi q⟩

private theorem op {S : Set (Space I c)} :
    IsOpen S ↔ (∀ i, IsOpen (pt i ⁻¹' S)) ∧ (apex ∈ S → ∀ᶠ i in large I c, ∀ q, pt i q ∈ S) :=
  Iff.rfl

private theorem arm (i : I) : IsOpenEmbedding (pt (c := c) i) := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_def.mpr fun _ h ↦ (op.mp h).1 i, fun _ _ h ↦ (pt.inj h).2,
      fun s hs ↦ op.mpr ⟨fun j ↦ ?_, by simp⟩⟩
  by_cases h : i = j
  · simpa [preimage, h] using hs
  simp [preimage, h]

private def band (s : Set I) : Set (Space I c) := {apex} ∪ ⋃ i ∈ s, range (pt i)

private theorem band_pt (s : Set I) (i : I) (q : ℚ) :
    pt (c := c) i q ∈ band s ↔ i ∈ s := by simp [band, eq_comm]

private theorem band_clopen {s : Set I} (hs : s ∈ large I c) :
    IsClopen (band s : Set (Space I c)) := by
  refine ⟨isOpen_compl_iff.mp (op.mpr ⟨fun i ↦ ?_, by simp [band]⟩),
    op.mpr ⟨fun i ↦ ?_, fun _ ↦ ?_⟩⟩
  · by_cases h : i ∈ s <;> simp [preimage, band_pt, h]
  · by_cases h : i ∈ s <;> simp [preimage, band_pt, h]
  · exact mem_of_superset hs fun i hi q ↦ (band_pt s i q).mpr hi

private theorem clopen_arm (i : I) {s : Set ℚ} (hs : IsClopen s) :
    IsClopen (pt (c := c) i '' s) := by
  refine ⟨isOpen_compl_iff.mp (op.mpr ⟨fun j ↦ ?_, fun _ ↦ ?_⟩),
    (arm i).isOpenMap _ hs.isOpen⟩
  · by_cases h : i = j
    · simp only [preimage_compl, ← h, preimage_image_eq _ (arm i).injective]
      exact hs.isClosed.isOpen_compl
    simp [preimage, h]
  · apply large_cofinite
    exact (finite_singleton i).subset fun j hj ↦ by
      by_contra h
      exact hj fun q ↦ by simp [Ne.symm (show j ≠ i from h)]

instance : ZeroDimensionalSpace (Space I c) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ h ↦ h)
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro (_ | ⟨i, q⟩) u hx hu
  · let s := {i | ∀ q, pt i q ∈ u}
    refine ⟨band s, band_clopen ((op.mp hu).2 hx), Or.inl rfl, ?_⟩
    rintro (_ | ⟨i, q⟩) hp
    · exact hx
    exact (band_pt s i q).mp hp q
  · obtain ⟨v, hv, hq, hvu⟩ := exists_isClopen_mem_of_isOpen ((op.mp hu).1 i) hx
    exact ⟨_, clopen_arm i hv, mem_image_of_mem _ hq, image_subset_iff.mpr hvu⟩

instance : T1Space (Space I c) := by
  constructor
  rintro (_ | ⟨i, q⟩)
  · exact isOpen_compl_iff.mp (op.mpr ⟨fun i ↦ by simp [preimage], by simp⟩)
  have he : IsClosedEmbedding (pt (c := c) i) :=
    ⟨(arm i).isEmbedding, by simpa using (clopen_arm (c := c) i isClopen_univ).isClosed⟩
  simpa using he.isClosedMap _ (isClosed_singleton (x := q))

instance : CompletelyNormalSpace (Space I c) := by
  let f : (Σ _ : I, ℚ) → Space I c := fun p ↦ pt p.1 p.2
  have he : IsOpenEmbedding f := by
    refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr ⟨?_, ?_, ?_⟩
    · exact continuous_def.mpr fun _ h ↦ isOpen_sigma_iff.mpr (op.mp h).1
    · rintro ⟨i, q⟩ ⟨j, r⟩ h
      obtain ⟨rfl, rfl⟩ := pt.inj h
      rfl
    · intro S hs
      have heq : f '' S = ⋃ i, pt i '' ((fun q : ℚ ↦ (⟨i, q⟩ : Σ _ : I, ℚ)) ⁻¹' S) := by
        ext x
        simp [f, Sigma.exists]
      rw [heq]
      exact isOpen_iUnion fun i ↦ (arm i).isOpenMap _ (isOpen_sigma_iff.mp hs i)
  refine completelyNormalSpace_of_isOpenEmbedding he (y := apex) ?_
  ext x
  cases x <;> simp [f, Sigma.exists]

/-- There are uncountably many disjoint open lines. -/
theorem not_ccc [Uncountable I] :
    ¬∀ S : Set (Set (Space I c)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  let L (i : I) := range (pt (c := c) i)
  have hd : ∀ {i j : I}, i ≠ j → Disjoint (L i) (L j) := by
    rintro i j hn
    exact disjoint_left.mpr fun x ⟨q, hq⟩ ⟨r, hr⟩ ↦ hn (pt.inj (hq.trans hr.symm)).1
  have hc : (range L).Countable := by
    apply h
    · rintro _ ⟨i, rfl⟩
      exact ⟨(arm i).isOpen_range, range_nonempty _⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
      exact hd (fun he ↦ hn (congrArg L he))
  have hinj : Function.Injective L := by
    intro i j he
    by_contra hn
    exact disjoint_left.mp (hd hn) (mem_range_self (0 : ℚ)) (he ▸ mem_range_self _)
  have : Countable (range L) := hc.to_subtype
  exact not_countable (α := I) (Function.Injective.countable
    (show Function.Injective (Set.rangeFactorization L) from
      fun _ _ h ↦ hinj (congrArg Subtype.val h)))

private theorem not_gdelta [Uncountable I] : ¬IsGδ ({apex} : Set (Space I c)) := by
  intro h
  obtain ⟨U, ho, hu⟩ := h.eq_iInter_nat
  let s (n : ℕ) := {i | ∀ q, pt i q ∈ U n}
  have hs (n : ℕ) : (s n)ᶜ.Countable :=
    countable_compl ((op.mp (ho n)).2 (mem_iInter.mp (hu ▸ mem_singleton _) n))
  have hc := countable_iUnion hs
  obtain ⟨i, hi⟩ := nonempty_compl.mpr (fun h ↦ not_countable_univ (α := I) (h ▸ hc))
  have hh : pt (c := c) i 0 ∈ ({apex} : Set (Space I c)) := by
    rw [hu]
    exact mem_iInter.mpr fun n ↦ (show i ∈ s n by
      by_contra hn
      exact hi (mem_iUnion.mpr ⟨n, hn⟩)) 0
  simp at hh

/-- The apex is a closed singleton which is not a Gδ. -/
theorem not_perfectlyNormal [Uncountable I] : ¬PerfectlyNormalSpace (Space I c) :=
  fun _ ↦ not_gdelta (I := I) (c := c) isClosed_singleton.isGδ

/-- A countable neighbourhood basis at the apex would isolate it by a Gδ. -/
theorem not_firstCountable [Uncountable I] : ¬FirstCountableTopology (Space I c) :=
  fun _ ↦ not_gdelta (I := I) (c := c) (IsGδ.singleton _)

/-- Nontrivial convergent sequences occur on each rational line. -/
theorem not_sequentiallyDiscrete [Nonempty I] : ¬SequentiallyDiscreteSpace (Space I c) := by
  intro h
  let i := Classical.arbitrary I
  have ht : Tendsto (fun n : ℕ ↦ pt (c := c) i (1 / ((n : ℚ) + 1))) atTop (𝓝 (pt i 0)) :=
    ((arm i).continuous.tendsto _).comp tendsto_one_div_add_atTop_nhds_zero_nat
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ ht).exists
  exact (by positivity : (1 : ℚ) / (n + 1) ≠ 0) (pt.inj hn).2


private def sectionAt (q : ℚ) : Set (Space I c) :=
  insert apex (range fun i ↦ pt i q)

private theorem cover : (⋃ q, sectionAt q : Set (Space I c)) = univ := by
  refine eq_univ_of_forall ?_
  rintro (_ | ⟨i, q⟩)
  · exact mem_iUnion.mpr ⟨0, Or.inl rfl⟩
  exact mem_iUnion.mpr ⟨q, Or.inr (mem_range_self i)⟩

private theorem exists_pt [Uncountable I] {U : Set (Space I c)} (ho : IsOpen U)
    (ha : apex ∈ U) : ∃ i, ∀ q, pt i q ∈ U := by
  by_contra hn
  have hh : {i | ∀ q, pt i q ∈ U}ᶜ.Countable := countable_compl ((op.mp ho).2 ha)
  apply not_countable_univ (α := I)
  refine hh.mono ?_
  intro i _ hi
  exact hn ⟨i, hi⟩

/-- The constant sections are closed nowhere dense sets covering the space. -/
theorem meagre [Uncountable I] : IsMeagre (univ : Set (Space I c)) := by
  rw [← cover]
  refine isMeagre_iUnion fun q ↦ IsNowhereDense.isMeagre ?_
  have hc : IsClosed (sectionAt q : Set (Space I c)) := by
    refine isOpen_compl_iff.mp (op.mpr ⟨fun i ↦ ?_, by simp [sectionAt]⟩)
    have he : pt (c := c) i ⁻¹' sectionAt q = {q} := by ext; simp [sectionAt, eq_comm]
    rw [preimage_compl, he]
    exact isClosed_singleton.isOpen_compl
  rw [IsNowhereDense, hc.closure_eq]
  apply eq_empty_iff_forall_notMem.mpr
  rintro (_ | ⟨i, r⟩) hx
  · obtain ⟨i, hi⟩ := exists_pt isOpen_interior hx
    have := interior_subset (hi (q + 1))
    simp [sectionAt] at this
  have he : pt (c := c) i ⁻¹' interior (sectionAt q) = {r} := by
    have hr : r = q := by simpa [sectionAt, eq_comm] using interior_subset hx
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr ?_)
    swap
    · exact hx
    intro t ht
    simpa [sectionAt, eq_comm, hr] using interior_subset (show pt i t ∈
      interior (sectionAt q : Set (Space I c)) from ht)
  exact not_isOpen_singleton r (he ▸ (op.mp isOpen_interior).1 i)

/-- Each constant section with the apex is compact in the cofinite version. -/
theorem sigmaCompactSpace : SigmaCompactSpace (Space I false) := by
  constructor
  rw [← cover]
  refine isSigmaCompact_iUnion_of_isCompact _ fun q ↦ ?_
  refine Tendsto.isCompact_insert_range_of_cofinite ?_
  rw [tendsto_nhds]
  exact fun U hu ha ↦ ((op.mp hu).2 ha).mono fun i hi ↦ hi q

/-- In the cofinite version, picking points in distinct lines gives a convergent sequence. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace (Space I false) := by
  constructor
  rintro S (_ | ⟨i, q⟩) hx
  · by_cases ha : apex ∈ S
    · exact subset_seqClosure ha
    let D := {i | ∃ q, pt i q ∈ S}
    have hd : D.Infinite := by
      intro h
      have hc : IsClopen (band Dᶜ : Set (Space I false)) := band_clopen
        (show (Dᶜ : Set I) ∈ cofinite from by simpa [mem_cofinite] using h)
      obtain ⟨x, hm, hs⟩ := mem_closure_iff.mp hx _ hc.isOpen (Or.inl rfl)
      rcases x with _ | ⟨i, q⟩
      · exact ha hs
      exact (band_pt _ _ _).mp hm ⟨q, hs⟩
    have : Infinite D := hd.to_subtype
    let e := Infinite.natEmbedding D
    choose r hr using fun n ↦ (show ∃ q, pt (e n).val q ∈ S from (e n).property)
    refine ⟨fun n ↦ pt (e n).val (r n), hr, ?_⟩
    rw [tendsto_nhds]
    intro U hu ha
    have ht := (Subtype.val_injective.comp e.injective).tendsto_cofinite
    rw [Nat.cofinite_eq_atTop] at ht
    exact (ht.eventually ((op.mp hu).2 ha)).mono fun n hn ↦ hn (r n)
  · have h : q ∈ closure (pt i ⁻¹' S) := by
      rw [← (arm i).isOpenMap.preimage_closure_eq_closure_preimage (arm i).continuous]
      exact hx
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
    exact ⟨pt i ∘ u, hu, ((arm i).continuous.tendsto _).comp ht⟩


/-- Any neighbourhood of the apex leaves at most countably many points to cover. -/
theorem lindelofSpace : LindelofSpace (Space I c) := by
  constructor
  refine isLindelof_iff_countable_subcover.mpr ?_
  intro ι U ho h
  obtain ⟨a, ha⟩ := mem_iUnion.mp (h (mem_univ apex))
  let D := {i | ∀ q, pt i q ∈ U a}ᶜ
  have hd : D.Countable := countable_compl ((op.mp (ho a)).2 ha)
  have hh : (U a)ᶜ.Countable := by
    apply (hd.biUnion fun i _ ↦ countable_range (pt (c := c) i)).mono
    rintro (_ | ⟨i, q⟩) hx
    · exact (hx ha).elim
    exact mem_biUnion (show i ∈ D from fun hi ↦ hx (hi q)) (mem_range_self q)
  obtain ⟨s, hs, hsub⟩ := hh.isLindelof.elim_countable_subcover U ho (subset_univ _ |>.trans h)
  refine ⟨insert a s, hs.insert _, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U a
  · exact mem_biUnion (mem_insert _ _) hx
  obtain ⟨b, hb, hbx⟩ := mem_iUnion₂.mp (hsub hx)
  exact mem_biUnion (mem_insert_of_mem _ hb) hbx

private theorem avoid {s : Set I} (hs : s.Countable) :
    IsClopen (band sᶜ : Set (Space I true)) :=
  band_clopen (show sᶜ ∈ cocountable from mem_cocountable.mpr (by simpa))

/-- No countable selection from the zero section can accumulate at the apex. -/
theorem not_countablyTight [Uncountable I] : ¬CountablyTightSpace (Space I true) := by
  intro h
  let f : I → Space I true := fun i ↦ pt i 0
  have ha : apex ∈ closure (range f) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨i, hi⟩ := exists_pt ho hu
    exact ⟨f i, hi 0, mem_range_self _⟩
  obtain ⟨S, hs, hc, hcl⟩ := h.out _ _ ha
  have hf : Function.Injective f := fun _ _ he ↦ (pt.inj he).1
  obtain ⟨x, hx, hxs⟩ := mem_closure_iff.mp hcl _ (avoid (hc.preimage hf)).isOpen
    (Or.inl rfl)
  obtain ⟨i, rfl⟩ := hs hxs
  exact (band_pt _ i 0).mp hx hxs

private theorem finite_zero {K : Set (Space I true)} (hk : IsCompact K) :
    {i | pt i 0 ∈ K}.Finite := by
  let S := {i | pt i 0 ∈ K}
  by_contra h
  have : Infinite S := (show S.Infinite from h).to_subtype
  let e := Infinite.natEmbedding S
  let g (n : ℕ) := (e n).val
  let f (n : ℕ) : Space I true := pt (g n) 0
  obtain ⟨x, _, hx⟩ := hk.exists_mapClusterPt
    (show map f atTop ≤ 𝓟 K from le_principal_iff.mpr
      (show f ⁻¹' K ∈ atTop from Eventually.of_forall fun n ↦ (e n).property))
  cases x with
  | apex =>
    obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.mp hx _
      ((avoid (countable_range g)).isOpen.mem_nhds (Or.inl rfl))).exists
    exact (band_pt _ _ _).mp hn (mem_range_self n)
  | pt i q =>
    have hinj : Function.Injective g := Subtype.val_injective.comp e.injective
    have ht := hinj.tendsto_cofinite
    rw [Nat.cofinite_eq_atTop] at ht
    obtain ⟨n, ⟨r, hr⟩, hn⟩ := ((mapClusterPt_iff_frequently.mp hx _
      ((arm i).isOpen_range.mem_nhds (mem_range_self q))).and_eventually
        (ht.eventually (eventually_cofinite_ne i))).exists
    exact hn (pt.inj hr.symm).1

/-- Compact sets miss all but finitely many points on the zero section. -/
theorem not_sigmaCompact [Uncountable I] : ¬SigmaCompactSpace (Space I true) := by
  rintro ⟨K, hk, he⟩
  apply not_countable_univ (α := I)
  refine (countable_iUnion fun n ↦ (finite_zero (hk n)).countable).mono ?_
  intro i _
  simpa only [mem_iUnion, mem_ofPred_eq] using
    (show pt i 0 ∈ ⋃ n, K n from he.symm ▸ mem_univ _)

/-- The number of points equals the number of lines when the latter is infinite. -/
theorem card [Infinite I] : #(Space I c) = #I := by
  let e : Space I c ≃ Option (I × ℚ) :=
    { toFun := fun x ↦ match x with | apex => none | pt i q => some (i, q)
      invFun := fun x ↦ match x with | none => apex | some p => pt p.1 p.2
      left_inv := by rintro (_ | ⟨i, q⟩) <;> rfl
      right_inv := by rintro (_ | ⟨i, q⟩) <;> rfl }
  rw [Cardinal.mk_congr e, mk_option, mk_prod, lift_id, lift_id, show #ℚ = ℵ₀ from
    le_antisymm mk_le_aleph0 (aleph0_le_mk ℚ),
    Cardinal.mul_aleph0_eq (aleph0_le_mk I), Cardinal.add_one_eq (aleph0_le_mk I)]

end TopologyByExample.RationalBouquet
