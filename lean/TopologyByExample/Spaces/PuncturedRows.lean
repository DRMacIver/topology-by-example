/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.TinyBundle007
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import Mathlib.Topology.DiscreteSubset

/-!
# Punctured rows with a dispersion point

The new point sees every ordinary row except for its marked point.
The parameter allows additional finite deletions, producing a T₁ variant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PuncturedRows

open RigidTreeLayer

/-- Countably many copies of the rigid tree layer and an extra point. -/
inductive Space (del : Bool)
  /-- An ordinary point. -/
  | base (a : ℕ × X)
  /-- The common dispersion point. -/
  | tip

open Space

variable {del : Bool}

/-- The marked point of the row. -/
def mark (i : ℕ) : Space del := base (i, [])

/-- The extra point together with all unmarked points. -/
def core : Set (Space del) := (range mark)ᶜ

private theorem tip_mem : (tip : Space del) ∈ core := by
  simp [core, mark]

private theorem base_mem {i : ℕ} {x : X} :
    (base (i, x) : Space del) ∈ core ↔ x ≠ [] := by
  constructor
  · rintro h rfl
    exact h (mem_range_self i)
  rintro h ⟨j, he⟩
  exact h (Prod.mk.inj (base.inj he)).2.symm

instance : Countable (Space del) := by
  let f : Space del → Option (ℕ × X)
    | tip => none
    | base a => some a
  apply Function.Injective.countable (f := f)
  rintro (_ | _) (_ | _) h <;> simp_all [f]

instance : Nontrivial (Space del) := ⟨tip, mark 0, by simp [mark]⟩

instance : TopologicalSpace (Space del) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧
    (tip ∈ U → (core \ U).Finite ∧ (del = false → core ⊆ U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter _ _ h k := by
    refine ⟨h.1.inter k.1, fun ht ↦ ?_⟩
    obtain ⟨ha, hb⟩ := h.2 ht.1
    obtain ⟨hc, hd⟩ := k.2 ht.2
    exact ⟨(ha.union hc).subset (by grind), fun e ↦ subset_inter (hb e) (hd e)⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro ⟨U, hu, ht⟩
    obtain ⟨ha, hb⟩ := (h U hu).2 ht
    exact ⟨ha.subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu)),
      fun e ↦ (hb e).trans (subset_sUnion_of_mem hu)⟩

private theorem embedding : IsOpenEmbedding (base : ℕ × X → Space del) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1) (fun _ _ h ↦ base.inj h) ?_
  intro U hu
  refine ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective (base : ℕ × X → Space del)
      from fun _ _ h ↦ base.inj h)]
  rintro ⟨_, _, h⟩
  cases h

private theorem row_embedding (i : ℕ) :
    IsOpenEmbedding (fun x : X ↦ (base (i, x) : Space del)) := by
  refine embedding.comp (f := Prod.mk i) ?_
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_const.prodMk continuous_id) (fun _ _ h ↦ (Prod.mk.inj h).2) ?_
  intro U hu
  have he : Prod.mk i '' U = {i} ×ˢ U := by ext ⟨j, x⟩; simp [eq_comm, and_comm]
  rw [he]
  exact (isOpen_discrete _).prod hu

private theorem base_range : range (base : ℕ × X → Space del) = {tip}ᶜ := by
  ext z
  cases z <;> simp

private theorem open_core : IsOpen (core : Set (Space del)) := by
  have he : base ⁻¹' (core : Set (Space del)) = Prod.snd ⁻¹' ({[]}ᶜ : Set X) := by
    ext ⟨i, x⟩
    exact base_mem
  exact ⟨he ▸ isOpen_compl_singleton.preimage continuous_snd, fun _ ↦ by simp⟩

private theorem tip_closed : IsClosed ({tip} : Set (Space del)) :=
  isOpen_compl_iff.mp (base_range ▸ embedding.isOpen_range)

private theorem mark_closed (i : ℕ) : IsClosed ({mark i} : Set (Space del)) := by
  apply isOpen_compl_iff.mp
  have hs : core ⊆ ({mark i}ᶜ : Set (Space del)) := by
    rintro _ h rfl
    exact h (mem_range_self _)
  refine ⟨?_, fun _ ↦ ⟨finite_empty.subset (sdiff_eq_empty.mpr hs).le, fun _ ↦ hs⟩⟩
  rw [preimage_compl, show base ⁻¹' ({mark i} : Set (Space del)) = {(i, [])} by
    ext a; simp [mark]; rfl]
  exact isOpen_compl_singleton

instance : T1Space (Space true) where
  t1 z := by
    cases z with
    | tip => exact tip_closed
    | base a =>
      apply isOpen_compl_iff.mp
      refine ⟨?_, fun _ ↦ ⟨(finite_singleton _).subset fun _ h ↦ not_not.mp h.2, by simp⟩⟩
      rw [preimage_compl, show base ⁻¹' ({base a} : Set (Space true)) = {a} by ext; simp]
      exact isOpen_compl_singleton

instance : T0Space (Space del) where
  t0 x y h := by
    cases x with
    | tip =>
      cases y with
      | tip => rfl
      | base a => exact (h.mem_open_iff tip_closed.isOpen_compl).mpr (by simp) rfl |>.elim
    | base a =>
      cases y with
      | tip => exact (h.mem_open_iff tip_closed.isOpen_compl).mp (by simp) rfl |>.elim
      | base b => exact congrArg base (embedding.isEmbedding.isInducing.inseparable_iff.mp h).eq

/-- Without deletions every neighbourhood of the tip contains each unmarked point. -/
theorem not_t1 : ¬ T1Space (Space false) := by
  intro _
  obtain ⟨x, hx⟩ := exists_ne ([] : X)
  have ho : IsOpen ({base (0, x)}ᶜ : Set (Space false)) := isOpen_compl_singleton
  exact (ho.2 (by simp)).2 rfl (base_mem.mpr hx) rfl

private theorem infinite_open {V : Set X} (ho : IsOpen V) {x : X} (hx : x ∈ V) :
    V.Infinite := by
  intro hf
  have he : V \ (V \ {x}) = {x} := by grind
  exact not_isOpen_singleton x (he ▸ ho.sdiff (hf.subset sdiff_subset).isClosed)

private theorem meet {U V : Set (Space del)} (hu : IsOpen U) (ht : tip ∈ U)
    (hv : IsOpen V) {a : ℕ × X} (ha : base a ∈ V) : (U ∩ V).Nonempty := by
  let f : X → Space del := fun y ↦ base (a.1, y)
  have hi : Function.Injective f := (row_embedding _).injective
  have hne : (f ⁻¹' V).Infinite :=
    infinite_open (hv.preimage (row_embedding a.1).continuous) (x := a.2) ha
  obtain ⟨z, hz, hn⟩ := (hne.sdiff (((hu.2 ht).1.preimage hi.injOn).insert [])).nonempty
  have hc : f z ∈ core := base_mem.mpr (fun e ↦ hn (Or.inl e))
  exact ⟨f z, Classical.byContradiction fun h ↦ hn (Or.inr ⟨hc, h⟩), hz⟩

private theorem dense_tip {U : Set (Space del)} (hu : IsOpen U) (ht : tip ∈ U) : Dense U := by
  rintro (a | _)
  · exact mem_closure_iff.mpr fun V hv ha ↦ by rw [inter_comm]; exact meet hu ht hv ha
  exact subset_closure ht

instance : PreconnectedSpace (Space del) := by
  constructor
  intro U V hU hV hcov hneU hneV
  rcases hcov (mem_univ tip) with ha | ha
  · obtain ⟨x, hx, hy⟩ := dense_iff_inter_open.mp (dense_tip hU ha)
      V hV (hneV.mono inter_subset_right)
    exact ⟨x, trivial, hy, hx⟩
  obtain ⟨x, hx, hy⟩ := dense_iff_inter_open.mp (dense_tip hV ha)
    U hU (hneU.mono inter_subset_right)
  exact ⟨x, trivial, hx, hy⟩

private theorem complement : IsTotallyDisconnected ({tip}ᶜ : Set (Space del)) :=
  base_range ▸ embedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance

instance : HasDispersionPoint (Space del) where
  exists_point := ⟨tip, complement⟩

/-- A mark and the tip are incomparable in the specialisation order. -/
theorem not_pathConnected : ¬ PathPreconnectedSpace (Space del) := by
  intro _
  rcases specializes_or_of_dispersion (complement (del := del)) (mark 0) with h | h
  · exact specializes_iff_forall_open.mp h _ tip_closed.isOpen_compl (by simp [mark]) rfl
  exact specializes_iff_forall_open.mp h _ (mark_closed _).isOpen_compl (by simp [mark]) rfl

/-- The open rows are totally disconnected and nondiscrete. -/
theorem not_locallyConnected : ¬ LocallyConnectedSpace (Space del) := by
  intro _
  exact not_locallyConnectedSpace_of_not_discreteTopology not_discrete
    (row_embedding (del := del) 0).locallyConnectedSpace

/-- The open rows are sequentially discrete and nondiscrete. -/
theorem not_sequential : ¬ SequentialSpace (Space del) := by
  intro _
  have : SequentialSpace X := PointExtension.sequential_open (row_embedding (del := del) 0)
  exact not_discrete discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace

/-- The only regular open neighbourhood of the tip is the whole space. -/
theorem not_semiregular : ¬ SemiregularSpace (Space del) := by
  intro h
  obtain ⟨U, hu, ht, hs⟩ := (semiregularSpace_iff_isRegularOpen.mp h).exists_subset_of_mem_open
    tip_mem open_core
  have hr : IsRegularOpen U := hu
  have he := isRegularOpen_iff.mp hr
  rw [(dense_tip hr.isOpen ht).closure_eq, interior_univ] at he
  exact hs (he ▸ mem_univ (mark 0)) (mem_range_self _)

/-- The countably many meagre rows and the nowhere dense tip cover the space. -/
theorem meagre_univ : IsMeagre (univ : Set (Space del)) := by
  have htip : IsNowhereDense ({tip} : Set (Space del)) := by
    change interior (closure _) = ∅
    rw [tip_closed.closure_eq]
    by_contra h
    have he := (ne_empty_iff_nonempty.mp h).subset_singleton_iff.mp interior_subset
    have ho : IsOpen ({tip} : Set (Space del)) := he ▸ isOpen_interior
    have hd := (dense_tip ho rfl).closure_eq
    rw [tip_closed.closure_eq] at hd
    exact singleton_ne_univ _ hd
  have hm : IsMeagre (⋃ i : ℕ, (fun x : X ↦ (base (i, x) : Space del)) '' univ) :=
    isMeagre_iUnion fun i ↦ (row_embedding i).isInducing.isMeagre_image meagre
  refine (htip.isMeagre.union hm).mono ?_
  rintro (⟨i, x⟩ | _) _
  · exact Or.inr (mem_iUnion.mpr ⟨i, x, trivial, rfl⟩)
  exact Or.inl rfl

private theorem marks_finite {K : Set (Space del)} (hk : IsCompact K) :
    (K ∩ range mark).Finite := by
  have hc : IsClosed (range (mark : ℕ → Space del)) := isOpen_compl_iff.mp open_core
  refine (hk.inter_right hc).finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨hm, i, rfl⟩
  refine ⟨_, (row_embedding i).isOpen_range, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨⟨[], rfl⟩, hm, mem_range_self _⟩)⟩
  rintro _ ⟨⟨x, hx⟩, _, j, rfl⟩
  have he : i = j := (Prod.mk.inj (base.inj hx)).1
  rw [he]; rfl

private theorem compact_tip {K : Set (Space del)} (ht : tip ∈ K)
    (hf : (K ∩ range mark).Finite) : IsCompact K := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun f h ↦ ?_
  have hm := le_principal_iff.mp h
  rcases f.le_cofinite_or_eq_pure with hc | ⟨z, rfl⟩
  · refine ⟨tip, ht, ?_⟩
    intro W hw
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hw
    have he := hc (hf.union (ho.2 hx).1).compl_mem_cofinite
    refine mem_of_superset (inter_mem hm he) fun z hz ↦ hu ?_
    exact Classical.byContradiction fun hn ↦ hz.2 (Or.inr
      ⟨fun hm' ↦ hz.2 (Or.inl ⟨hz.1, hm'⟩), hn⟩)
  exact ⟨z, hm, pure_le_nhds _⟩

private theorem finite_off {K : Set (Space del)} (hk : IsCompact K) (ht : tip ∉ K) :
    K.Finite := by
  have hs : K ⊆ range base := by rw [base_range]; exact subset_compl_singleton_iff.mpr ht
  have hc := embedding.isInducing.isCompact_preimage' hk hs
  have ha := (hc.image continuous_fst).finite_of_discrete
  have hb := AnticompactSpace.finite_of_isCompact _ (hc.image continuous_snd)
  rw [← image_preimage_eq_of_subset hs]
  exact ((ha.prod hb).subset fun z hz ↦
    ⟨mem_image_of_mem _ hz, mem_image_of_mem _ hz⟩).image _

instance : CoherentSpace (Space del) := by
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  by_cases h : tip ∈ K
  · by_cases h' : tip ∈ L
    · exact compact_tip ⟨h, h'⟩ ((marks_finite hk).subset
        (inter_subset_inter_left _ inter_subset_left))
    exact ((finite_off hl h').subset inter_subset_right).isCompact
  exact ((finite_off hk h).subset inter_subset_left).isCompact

instance : WeaklyLocallyCompactSpace (Space del) where
  exists_compact_mem_nhds z := by
    have hc : IsCompact (core : Set (Space del)) :=
      compact_tip tip_mem (finite_empty.subset fun _ h ↦ h.1 h.2)
    cases z with
    | tip => exact ⟨_, hc, open_core.mem_nhds tip_mem⟩
    | base a =>
      refine ⟨_, hc.insert (mark a.1), mem_of_superset
        ((row_embedding a.1).isOpen_range.mem_nhds ⟨a.2, rfl⟩) ?_⟩
      rintro _ ⟨x, rfl⟩
      by_cases h : x = []
      · exact Or.inl (by rw [h]; rfl)
      exact Or.inr (base_mem.mpr h)

/-- A compact set can contain only finitely many marks. -/
theorem not_compact : ¬ CompactSpace (Space del) := by
  intro _
  refine infinite_range_of_injective (f := mark (del := del))
    (fun i j h ↦ (Prod.mk.inj (base.inj h)).1) ?_
  simpa using marks_finite (isCompact_univ (X := Space del))

private def row (i : ℕ) : Set (Space del) := range (fun x : X ↦ base (i, x))

private theorem mark_mem (i : ℕ) : mark i ∈ (row i : Set (Space del)) := ⟨[], rfl⟩

private theorem row_unique {x : Space del} {i j : ℕ} (hi : x ∈ row i) (hj : x ∈ row j) :
    i = j := by
  obtain ⟨a, rfl⟩ := hi
  obtain ⟨b, h⟩ := hj
  exact (Prod.mk.inj (base.inj h)).1.symm

instance : MetacompactSpace (Space del) := by
  constructor
  intro U ho hu
  have hc : IsCompact (core : Set (Space del)) :=
    compact_tip tip_mem (finite_empty.subset fun _ h ↦ h.1 h.2)
  obtain ⟨F, hF, hf, hs⟩ := hc.elim_finite_subcover_image (c := id) ho
    (by simpa only [id, ← sUnion_eq_biUnion, hu] using (subset_univ (core : Set (Space del))))
  choose A ha hm using fun i ↦ mem_sUnion.mp (hu.symm ▸ mem_univ (mark i) : mark i ∈ ⋃₀ U)
  let B := fun i ↦ A i ∩ row i
  refine ⟨F ∪ range B, ?_, eq_univ_of_forall fun x ↦ ?_, ?_, ?_⟩
  · rintro _ (h | ⟨i, rfl⟩)
    · exact ho _ (hF h)
    exact (ho _ (ha i)).inter (row_embedding i).isOpen_range
  · by_cases h : x ∈ core
    · obtain ⟨V, hv, hx⟩ := mem_iUnion₂.mp (hs h)
      exact mem_sUnion.mpr ⟨_, Or.inl hv, hx⟩
    obtain ⟨i, rfl⟩ := not_not.mp h
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self i), hm i, mark_mem i⟩
  · intro x
    have hx : {i | x ∈ row i}.Subsingleton := fun _ hi _ hj ↦ row_unique hi hj
    refine ((hf.union (hx.finite.image B)).preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨_, h | ⟨i, rfl⟩⟩ hh
    · exact Or.inl h
    exact Or.inr ⟨i, hh.2, rfl⟩
  rintro V (h | ⟨i, rfl⟩)
  · exact ⟨V, hF h, Subset.rfl⟩
  exact ⟨_, ha i, inter_subset_left⟩

/-- Every neighbourhood of the tip meets every member of an open refinement
covering a mark. The cover by the core and the rows precludes local finiteness. -/
theorem not_countablyParacompact : ¬ CountablyParacompactSpace (Space del) := by
  intro h
  let U : Set (Set (Space del)) := insert core (range row)
  have ho : ∀ u ∈ U, IsOpen u := by
    rintro _ (rfl | ⟨i, rfl⟩)
    · exact open_core
    exact (row_embedding i).isOpen_range
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro (⟨i, x⟩ | _)
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self i), x, rfl⟩
    exact mem_sUnion.mpr ⟨_, Or.inl rfl, tip_mem⟩
  obtain ⟨V, hv, he, hl, hs⟩ := h.locallyFinite_refinement U
    ((countable_range _).insert _) ho hc
  obtain ⟨W, hw, hf⟩ := hl tip
  obtain ⟨O, hO, hop, ht⟩ := mem_nhds_iff.mp hw
  have aux (v : V) : ∃ n, ∀ i, mark i ∈ v.val → i = n := by
    obtain ⟨_, rfl | ⟨n, rfl⟩, hk⟩ := hs _ v.property
    · exact ⟨0, fun i hi ↦ (hk hi (mem_range_self _)).elim⟩
    exact ⟨n, fun i hi ↦ row_unique (mark_mem i) (hk hi)⟩
  choose n hn using aux
  apply (infinite_univ (α := ℕ))
  refine (hf.image n).subset fun i _ ↦ ?_
  obtain ⟨v, hm, hi⟩ := mem_sUnion.mp (he.symm ▸ mem_univ (mark i) : mark i ∈ ⋃₀ V)
  obtain ⟨z, hz, hz'⟩ := meet hop ht (hv v hm) hi
  exact ⟨⟨v, hm⟩, ⟨z, hz', hO hz⟩, (hn ⟨v, hm⟩ i hi).symm⟩

end TopologyByExample.PuncturedRows
