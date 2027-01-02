/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Board
public import TopologyByExample.Theorems.FirstCountableScottAnchors
public import TopologyByExample.Theorems.FirstCountableScottWindows

/-!
# Adjoining minimal points below compact sets

The new point corresponding to an index is below exactly the old points
above the indicated compact set. This preserves Scott dcpos, local
compactness, and the Fréchet–Urysohn property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

variable {X I : Type}

/-- A copy of X together with one point per index. -/
inductive Add (Q : I → Set X) where
  /-- An original point. -/
  | old (x : X)
  /-- The point put below the specified subset. -/
  | atom (i : I)

namespace Add

variable {Q : I → Set X} [TopologicalSpace X]

instance : TopologicalSpace (Add Q) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ i, atom i ∈ U → Q i ⊆ old ⁻¹' U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ subset_univ _⟩
  isOpen_inter _ _ hu hv :=
    ⟨hu.1.inter hv.1, fun i hi _ h ↦ ⟨hu.2 i hi.1 h, hv.2 i hi.2 h⟩⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro i ⟨U, hu, hi⟩ x hx
    exact ⟨U, hu, (h U hu).2 i hi hx⟩

theorem continuous_old : Continuous (old : X → Add Q) :=
  continuous_def.mpr fun _ hu ↦ hu.1

theorem open_old {V : Set X} (hv : IsOpen V) :
    IsOpen ((old : X → Add Q) '' V) := by
  refine ⟨?_, ?_⟩
  · convert hv using 1
    ext
    simp
  intro i hi
  simp at hi

theorem open_add {V : Set X} (hv : IsOpen V) {D : Set I} (h : ∀ i ∈ D, Q i ⊆ V) :
    IsOpen ((old : X → Add Q) '' V ∪ atom '' D) := by
  constructor
  · convert hv using 1
    ext
    simp
  intro i hi x hx
  have hd : i ∈ D := by simpa using hi
  exact Or.inl (mem_image_of_mem _ (h i hd hx))

theorem open_one {V : Set X} (hv : IsOpen V) {i : I} (h : Q i ⊆ V) :
    IsOpen (insert (atom i) ((old : X → Add Q) '' V)) := by
  simpa [union_comm] using open_add hv (D := {i}) (fun j hj ↦ (mem_singleton_iff.mp hj).symm ▸ h)

theorem old_old {x y : X} : SpecLE (old (Q := Q) x) (old y) ↔ SpecLE x y := by
  refine ⟨?_, fun h ↦ h.map continuous_old⟩
  intro h
  refine specLE_iff_forall_isOpen.mpr fun U ho hx ↦ ?_
  simpa using specLE_iff_forall_isOpen.mp h _ (open_old ho) (mem_image_of_mem _ hx)

theorem old_atom (x : X) (i : I) : ¬SpecLE (old (Q := Q) x) (atom i) := by
  intro h
  have he := specLE_iff_forall_isOpen.mp h _ (open_old isOpen_univ)
    (mem_image_of_mem _ (mem_univ x))
  simp at he

theorem minimal {y : Add Q} {i : I} (h : SpecLE y (atom i)) : y = atom i := by
  cases y with
  | old x => exact (old_atom x i h).elim
  | atom j =>
    have he := specLE_iff_forall_isOpen.mp h _ (open_one isOpen_univ (subset_univ (Q j)))
      (mem_insert _ _)
    simpa [eq_comm] using he

theorem atom_old {i : I} {x : X} :
    SpecLE (atom (Q := Q) i) (old x) ↔ ∃ y ∈ Q i, SpecLE y x := by
  constructor
  · intro h
    by_contra hn
    have hm : Q i ⊆ (closure {x})ᶜ := fun y hy ht ↦ hn ⟨y, hy, ht⟩
    have he := specLE_iff_forall_isOpen.mp h _ (open_one isClosed_closure.isOpen_compl hm)
      (mem_insert _ _)
    obtain ⟨y, hy, he⟩ := Or.resolve_left he (by simp)
    exact hy (old.inj he ▸ subset_closure (mem_singleton _))
  rintro ⟨y, hy, h⟩
  exact specLE_iff_forall_isOpen.mpr fun U ho hi ↦
    specLE_iff_forall_isOpen.mp h _ ho.1 (ho.2 i hi hy)

instance [T0Space X] : T0Space (Add Q) := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  apply or_iff_not_imp_left.mpr
  intro h h'
  apply hne
  have he : SpecLE x y := not_not.mp h
  cases x with
  | atom i => exact (minimal h').symm
  | old x =>
    cases y with
    | atom j => exact minimal he
    | old y => exact congrArg old ((old_old.mp he).antisymm (old_old.mp h'))

theorem old_lub {D : Set X} {x : X} (hn : D.Nonempty) (hs : IsSpecLUB D x) :
    IsSpecLUB ((old : X → Add Q) '' D) (old x) := by
  constructor
  · rintro _ ⟨y, hy, rfl⟩
    exact old_old.mpr (hs.1 _ hy)
  rintro (y | i) hu
  · exact old_old.mpr (hs.2 _ fun z hz ↦ old_old.mp (hu _ (mem_image_of_mem _ hz)))
  obtain ⟨z, hz⟩ := hn
  exact (old_atom z i (hu _ (mem_image_of_mem _ hz))).elim

instance [DSpace X] : DSpace (Add Q) where
  t0 := by
    have : T0Space X := DSpace.t0
    infer_instance
  exists_lub_and_mem_closure D hn hd := by
    let A := (old : X → Add Q) ⁻¹' D
    by_cases ha : A.Nonempty
    · have hdir : DirectedOn SpecLE A := by
        intro x hx y hy
        obtain ⟨z, hz, hxz, hyz⟩ := hd (old x) hx (old y) hy
        cases z with
        | atom i => exact (old_atom x i hxz).elim
        | old z => exact ⟨z, hz, old_old.mp hxz, old_old.mp hyz⟩
      obtain ⟨x, hs, hc⟩ := DSpace.exists_lub_and_mem_closure A ha hdir
      have hl := old_lub (Q := Q) ha hs
      have he : old '' A ⊆ D := image_preimage_subset _ _
      refine ⟨old x, ⟨?_, fun u h ↦ hl.2 u fun y hy ↦ h _ (he hy)⟩,
        closure_mono he (image_closure_subset_closure_image continuous_old
          (mem_image_of_mem _ hc))⟩
      intro y hy
      obtain ⟨z, hz, hyz, hw⟩ := hd _ hy (old ha.some) ha.some_mem
      cases z with
      | atom i => exact (old_atom _ _ hw).elim
      | old z => exact hyz.trans (hl.1 _ ⟨z, hz, rfl⟩)
    obtain ⟨y, hy⟩ := hn
    refine ⟨y, ⟨?_, fun _ hub ↦ hub y hy⟩, subset_closure hy⟩
    intro z hz
    obtain ⟨w, hw, hyw, hzw⟩ := hd _ hy _ hz
    cases w with
    | atom i => exact (minimal hyw).symm ▸ hzw
    | old w => exact (ha ⟨w, hw⟩).elim

instance [DSpace X] [ScottTopologySpace X] : ScottTopologySpace (Add Q) where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro h
      refine ⟨IsOpen.isSaturated h, ?_⟩
      intro D hn hd x hs hx
      have : T0Space (Add Q) := DSpace.t0
      obtain ⟨y, hy, hc⟩ := DSpace.exists_lub_and_mem_closure D hn hd
      obtain rfl := hs.eq hy
      exact (mem_closure_iff.mp hc _ h hx).mono (inter_comm _ _).subset
    intro h
    have ht := isSaturated_iff_forall_specLE.mp h.1
    refine ⟨(ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr ?_,
      fun i hi x hx ↦ ht _ hi _ (atom_old.mpr ⟨x, hx, specLE_refl _⟩)⟩
    refine ⟨isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦
      ht (old x) hx (old y) (old_old.mpr hxy), ?_⟩
    intro D hn hd x hs hx
    have hdir : DirectedOn SpecLE ((old : X → Add Q) '' D) := by
      rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩
      obtain ⟨w, hw, h1, h2⟩ := hd _ hy _ hz
      exact ⟨_, mem_image_of_mem _ hw, old_old.mpr h1, old_old.mpr h2⟩
    obtain ⟨_, ⟨y, hy, rfl⟩, hm⟩ := h.2 _ (hn.image _) hdir _ (old_lub hn hs) hx
    exact ⟨y, hy, hm⟩


theorem locallyCompact [LocallyCompactSpace X] (hk : ∀ i, IsCompact (Q i)) :
    LocallyCompactSpace (Add Q) where
  local_compact_nhds x V hv := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
    cases x with
    | old x =>
      obtain ⟨K, hK, hi, hs⟩ := exists_compact_between (isCompact_singleton (x := x))
        ho.1 (singleton_subset_iff.mpr hx)
      exact ⟨old '' K, mem_of_superset
        ((open_old isOpen_interior).mem_nhds (mem_image_of_mem _ (hi (mem_singleton _))))
        (image_mono interior_subset), (image_subset_iff.mpr hs).trans hu, hK.image continuous_old⟩
    | atom i =>
      obtain ⟨K, hK, hi, hs⟩ := exists_compact_between (hk i) ho.1 (ho.2 i hx)
      exact ⟨insert (atom i) (old '' K), mem_of_superset
        ((open_one isOpen_interior hi).mem_nhds (mem_insert _ _))
        (insert_subset_insert (image_mono interior_subset)),
        (insert_subset hx (image_subset_iff.mpr hs)).trans hu, (hK.image continuous_old).insert _⟩

instance [FrechetUrysohnSpace X] : FrechetUrysohnSpace (Add Q) where
  closure_subset_seqClosure := by
    intro A z hz
    have step (x : X) (hx : x ∈ closure (old ⁻¹' A)) (h : SpecLE z (old x)) :
        z ∈ seqClosure A := by
      obtain ⟨r, hr, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hx
      exact ⟨old ∘ r, hr, (continuous_old.continuousAt.tendsto.comp ht).mono_right
        (specLE_iff_specializes.mp h).nhds_le_nhds⟩
    cases z with
    | old x =>
      refine step x (mem_closure_iff.mpr ?_) (specLE_refl _)
      intro U ho hu
      obtain ⟨_, ⟨y, hy, rfl⟩, ha⟩ := mem_closure_iff.mp hz _ (open_old ho)
        (mem_image_of_mem _ hu)
      exact ⟨y, hy, ha⟩
    | atom i =>
      by_cases he : atom i ∈ A
      · exact ⟨fun _ ↦ atom i, fun _ ↦ he, tendsto_const_nhds⟩
      have hn : (Q i ∩ closure (old ⁻¹' A)).Nonempty := by
        by_contra ha
        have hi : Q i ⊆ (closure (old ⁻¹' A))ᶜ := fun y hy hc ↦ ha ⟨y, hy, hc⟩
        obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hz _
          (open_one isClosed_closure.isOpen_compl hi) (mem_insert _ _)
        rcases hy with rfl | ⟨x, hx, rfl⟩
        · exact he hy'
        exact hx (subset_closure hy')
      obtain ⟨x, hx, hc⟩ := hn
      exact step x hc (atom_old.mpr ⟨x, hx, specLE_refl _⟩)

end Add

end TopologyByExample.WAnchors
