/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainProducts
public import Mathlib.Topology.Order.ScottTopology

/-!
# Coherence and well-filteredness of complete lattices in the Scott topology

If a Scott-open set contains all joins of a point with a compact set, this remains
true on an open neighbourhood of that point. We apply this observation to compact
intersections and minimal closed transversals of filtered families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.ScottCompleteLattice

variable {X : Type*} [CompleteLattice X] [TopologicalSpace X] [IsScott X univ]

private theorem open_iff {U : Set X} : IsOpen U ↔ IsUpperSet U ∧ DirSupInacc U := by
  rw [IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]

private theorem specLE {x y : X} : SpecLE x y ↔ x ≤ y := by
  rw [SpecLE, IsScott.closure_singleton, mem_Iic]

/-- The given order is the specialisation order. -/
theorem scottTopologySpace : ScottTopologySpace X where
  isOpen_iff_isScottOpenSpec U := by
    rw [open_iff, IsScottOpenSpec, isSaturated_iff_forall_specLE]
    have he : (SpecLE : X → X → Prop) = (· ≤ ·) := by
      funext x y
      exact propext specLE
    simp only [IsSpecLUB, he]
    constructor
    · intro h
      refine ⟨fun _ hx _ hxy ↦ h.1 hxy hx, fun _ hn hd _ hs ↦ h.2 hn hd ?_⟩
      exact ⟨fun _ ha ↦ hs.1 _ ha, fun _ h ↦ hs.2 _ fun _ ha ↦ h ha⟩
    · intro h
      refine ⟨fun _ _ hxy hx ↦ h.1 _ hx _ hxy, fun _ hn hd _ hs ↦ h.2 _ hn hd _ ?_⟩
      exact ⟨fun _ ha ↦ hs.1 ha, fun _ h ↦ hs.2 fun _ ↦ h _⟩

/-- Every open neighbourhood of the bottom element is the whole lattice. -/
theorem compactSpace : CompactSpace X := by
  constructor
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ ⊥))
  exact ⟨{i}, fun x _ ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i,
    (open_iff.mp (ho i)).1 bot_le hi⟩⟩

private theorem open_sup {U : Set X} (ho : IsOpen U) (y : X) :
    IsOpen {x | x ⊔ y ∈ U} := by
  obtain ⟨hu, hi⟩ := open_iff.mp ho
  refine open_iff.mpr ⟨fun _ _ h hx ↦ hu (sup_le_sup h le_rfl) hx, ?_⟩
  intro D hn hd s hs hsu
  let f : X → X := fun x ↦ x ⊔ y
  have hm : Monotone f := fun _ _ h ↦ sup_le_sup h le_rfl
  have hl : IsLUB (f '' D) (s ⊔ y) := by
    constructor
    · rintro _ ⟨x, hx, rfl⟩
      exact hm (hs.1 hx)
    · intro b hb
      obtain ⟨z, hz⟩ := hn
      exact sup_le (hs.2 fun x hx ↦ le_sup_left.trans (hb (mem_image_of_mem f hx)))
        (le_sup_right.trans (hb (mem_image_of_mem f hz)))
  obtain ⟨_, ⟨x, hx, rfl⟩, hxu⟩ := hi (hn.image f)
    (directedOn_image.mpr (hd.mono @hm)) hl hsu
  exact ⟨x, hx, hxu⟩

/-- Universal quantification over a compact set of joins preserves Scott openness. -/
theorem open_forall_sup {K U : Set X} (hk : IsCompact K) (ho : IsOpen U) :
    IsOpen {x | ∀ y ∈ K, x ⊔ y ∈ U} := by
  have hu := (open_iff.mp ho).1
  refine open_iff.mpr ⟨fun _ _ h hx y hy ↦ hu (sup_le_sup h le_rfl) (hx y hy), ?_⟩
  intro D hn hd s hs hsu
  have : Nonempty D := hn.to_subtype
  let V (d : D) := {y | d.val ⊔ y ∈ U}
  have hv (d : D) : IsOpen (V d) := by simpa [V, sup_comm] using open_sup ho d.val
  have hcov : K ⊆ ⋃ d, V d := by
    intro y hy
    obtain ⟨x, hx, hxy⟩ := (open_iff.mp (open_sup ho y)).2 hn hd hs (hsu y hy)
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, hxy⟩
  have hdir : Directed (· ⊆ ·) V := by
    intro a b
    obtain ⟨c, hc, ha, hb⟩ := hd a.val a.property b.val b.property
    exact ⟨⟨c, hc⟩, fun _ h ↦ hu (sup_le_sup ha le_rfl) h,
      fun _ h ↦ hu (sup_le_sup hb le_rfl) h⟩
  obtain ⟨d, h⟩ := hk.elim_directed_cover V hv hcov hdir
  exact ⟨d.val, d.property, fun _ hy ↦ h hy⟩

private theorem upper_saturated {K : Set X} (h : IsSaturated K) : IsUpperSet K :=
  fun _ _ hxy hx ↦ isSaturated_iff_forall_specLE.mp h _ hx _ (specLE.mpr hxy)

/-- In the Scott topology of a complete lattice the intersection of two compact
saturated sets is compact. -/
theorem coherentSpace : CoherentSpace X where
  isCompact_inter K L hk sk hl sl := by
    classical
    apply isCompact_iff_finite_subcover.mpr
    intro ι U ho hc
    let W (F : Finset ι) := ⋃ i ∈ F, U i
    have hw (F : Finset ι) : IsOpen (W F) := isOpen_biUnion fun i _ ↦ ho i
    have hm : Monotone W := fun _ _ h ↦ fun _ hy ↦ by
      obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp hy
      exact mem_iUnion₂.mpr ⟨i, h hi, hiy⟩
    let V (F : Finset ι) := {x | ∀ y ∈ L, x ⊔ y ∈ W F}
    have hv (F : Finset ι) : IsOpen (V F) := open_forall_sup hl (hw F)
    have hdir : Directed (· ⊆ ·) V := by
      intro F G
      exact ⟨F ∪ G, fun _ hx _ hy ↦ hm Finset.subset_union_left (hx _ hy),
        fun _ hx _ hy ↦ hm Finset.subset_union_right (hx _ hy)⟩
    have hcov : K ⊆ ⋃ F, V F := by
      intro x hx
      let O (F : Finset ι) := {y | y ⊔ x ∈ W F}
      have hO : L ⊆ ⋃ F, O F := by
        intro y hy
        obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show y ⊔ x ∈ K ∩ L from
          ⟨upper_saturated sk le_sup_right hx, upper_saturated sl le_sup_left hy⟩))
        exact mem_iUnion.mpr ⟨{i}, mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, hi⟩⟩
      have hd : Directed (· ⊆ ·) O := fun F G ↦
        ⟨F ∪ G, fun _ h ↦ hm Finset.subset_union_left h,
          fun _ h ↦ hm Finset.subset_union_right h⟩
      obtain ⟨F, hf⟩ := hl.elim_directed_cover O (fun F ↦ open_sup (hw F) x) hO hd
      exact mem_iUnion.mpr ⟨F, fun y hy ↦ by simpa [O, sup_comm] using hf hy⟩
    obtain ⟨F, hf⟩ := hk.elim_directed_cover V hv hcov hdir
    exact ⟨F, fun x hx ↦ by simpa only [sup_idem] using hf hx.1 x hx.2⟩

/-- Every minimal closed transversal of a filtered family of compact saturated
sets in a complete lattice with its Scott topology is a point closure. -/
theorem generic_of_rudinClosed {C : Set X} (h : rudinClosed C) : ∃ x, IsGenericPoint x C := by
  obtain ⟨𝒦, hn, hd, hk, hm⟩ := h
  have hc := hm.1.1
  obtain ⟨K₀, hk₀⟩ := hn
  obtain ⟨x₀, _, hx₀⟩ := hm.1.2 K₀ hk₀
  have hub : ∀ D ⊆ C, IsChain (· ≤ ·) D → ∀ y ∈ D, ∃ s ∈ C, ∀ z ∈ D, z ≤ s := by
    intro D hD hch y hy
    exact ⟨sSup D, IsScott.dirSupClosed_of_isClosed hc hD ⟨y, hy⟩
      hch.directedOn (isLUB_sSup D), fun _ hz ↦ le_sSup hz⟩
  obtain ⟨x, _, hx⟩ := zorn_le_nonempty₀ C hub x₀ hx₀
  have hmem (K : Set X) (hK : K ∈ 𝒦) : x ∈ K := by
    let B := {z | ∀ y ∈ K, z ⊔ y ∈ Cᶜ}ᶜ
    have hb : IsClosed B := (open_forall_sup (hk K hK).1 hc.isOpen_compl).isClosed_compl
    have hsub : B ⊆ C := by
      intro z hz
      by_contra hzc
      exact hz fun y _ hzy ↦ hzc (IsScott.isLowerSet_of_isClosed hc le_sup_left hzy)
    have hmeet (L : Set X) (hL : L ∈ 𝒦) : (L ∩ B).Nonempty := by
      obtain ⟨M, hM, hmk, hml⟩ := hd K hK L hL
      obtain ⟨z, hz, hzc⟩ := hm.1.2 M hM
      exact ⟨z, hml hz, fun h ↦ h z (hmk hz) (by simpa using hzc)⟩
    have hxb : x ∈ B := hm.2 ⟨hb, hmeet⟩ hsub hx.1
    change ¬ ∀ y ∈ K, x ⊔ y ∉ C at hxb
    push Not at hxb
    obtain ⟨y, hy, hxy⟩ := hxb
    exact upper_saturated (hk K hK).2 (le_sup_right.trans (hx.2 hxy le_sup_left)) hy
  refine ⟨x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx.1) hc) ?_⟩
  exact hm.2 ⟨isClosed_closure, fun K hK ↦ ⟨x, hmem K hK, subset_closure rfl⟩⟩
    (closure_minimal (singleton_subset_iff.mpr hx.1) hc)

/-- Every complete lattice with its Scott topology is well-filtered. -/
theorem wellFilteredSpace : WellFilteredSpace X :=
  wellFiltered_of_generic fun _ h _ _ ↦ generic_of_rudinClosed h

/-- The greatest element belongs to every nonempty open set. -/
theorem top_mem_open {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) : ⊤ ∈ U := by
  obtain ⟨x, hx⟩ := hn
  exact (open_iff.mp ho).1 le_top hx

/-- Nonempty Scott open sets in a complete lattice intersect. -/
theorem preirreducibleSpace : PreirreducibleSpace X :=
  PreirreducibleSpace.of_forall_nonempty_inter fun _ _ hu hv hn hm ↦
    ⟨⊤, top_mem_open hu hn, top_mem_open hv hm⟩

/-- The top element witnesses the Baire property. -/
theorem baireSpace : BaireSpace X where
  baire_property _ ho hd := dense_iff_inter_open.mpr fun _ hw hn ↦
    ⟨⊤, top_mem_open hw hn, mem_iInter.mpr fun n ↦ top_mem_open (ho n) (hd n).nonempty⟩

/-- A complete lattice in its Scott topology is compact, coherent and well-filtered. -/
theorem compact_coherent_wellFiltered :
    CompactSpace X ∧ CoherentSpace X ∧ WellFilteredSpace X :=
  ⟨compactSpace, coherentSpace, wellFilteredSpace⟩

/-- On a countable set the Scott topology of the specialisation preorder is sequential.
A directed set has a cofinal sequence that converges to each of its suprema. -/
theorem sequential_of_countable_scott {Y : Type*} [TopologicalSpace Y] [Countable Y]
    [ScottTopologySpace Y] : SequentialSpace Y where
  isClosed_of_seq C hc := by
    apply isOpen_compl_iff.mp
    apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
    constructor
    · apply isSaturated_iff_forall_specLE.mpr
      intro a ha b hab hb
      refine ha (hc (x := fun _ ↦ b) (fun _ ↦ hb) ?_)
      apply tendsto_nhds.mpr
      intro U ho hU
      exact Filter.Eventually.of_forall fun _ ↦ specLE_iff_forall_isOpen.mp hab U ho hU
    intro D hn hd s hs hsc
    have : Nonempty D := hn.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat D
    have step (a b : D) : ∃ c : D, SpecLE a.val c.val ∧ SpecLE b.val c.val := by
      obtain ⟨c, h, h₁, h₂⟩ := hd a.val a.property b.val b.property
      exact ⟨⟨c, h⟩, h₁, h₂⟩
    choose join hj hk using step
    let u : ℕ → D := Nat.rec (e 0) fun n a ↦ join a (e n)
    have hm (i j : ℕ) (h : i ≤ j) : SpecLE (u i).val (u j).val := by
      induction j, h using Nat.le_induction with
      | base => exact specLE_refl _
      | succ j _ ih => exact ih.trans (hj _ _)
    have ht : Filter.Tendsto (fun i ↦ (u i).val) Filter.atTop (𝓝 s) := by
      apply tendsto_nhds.mpr
      intro U ho hsu
      obtain ⟨y, hy, hyu⟩ :=
        ((ScottTopologySpace.isOpen_iff_isScottOpenSpec U).mp ho).2 D hn hd s hs hsu
      obtain ⟨i, hi⟩ := he ⟨y, hy⟩
      have hle : SpecLE y (u (i + 1)).val := by
        have h : SpecLE (e i).val (u (i + 1)).val := hk (u i) (e i)
        rwa [hi] at h
      exact Filter.eventually_atTop.mpr ⟨i + 1, fun j h ↦
        specLE_iff_forall_isOpen.mp (hle.trans (hm _ j h)) U ho hyu⟩
    by_contra hn'
    exact hsc (hc (fun i ↦ by_contra fun h ↦ hn' ⟨_, (u i).property, h⟩) ht)

end TopologyByExample.ScottCompleteLattice
