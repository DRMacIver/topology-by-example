/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Basic
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Order.ScottTopology
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.TinyBundle006
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DomainProducts
public import TopologyByExample.Theorems.SparseTwin047
public import TopologyByExample.Theorems.TinyBundle020

/-!
# `TopologyByExample.Theorems.TinyBundle029`

Antichain bundle of 7 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PrespectralPower
section _Consolidated_001

/-!
# Compact open bases for powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

/-- Products of compact prespectral spaces are prespectral. -/
theorem prespectralSpace_pi_of_compact {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, CompactSpace (Y i)] [∀ i, PrespectralSpace (Y i)] :
    PrespectralSpace (∀ i, Y i) := by
  classical
  apply PrespectralSpace.of_isTopologicalBasis (isTopologicalBasis_pi
    fun i ↦ PrespectralSpace.isTopologicalBasis (X := Y i))
  rintro _ ⟨U, F, hU, rfl⟩
  rw [← Set.univ_pi_ite]
  refine isCompact_univ_pi fun i ↦ ?_
  split
  · exact (hU i ‹_›).2
  · exact isCompact_univ

variable {X : Type*} [TopologicalSpace X]

/-- A countable power is prespectral exactly for compact prespectral factors. -/
theorem prespectralSpace_pi_nat_iff :
    PrespectralSpace (ℕ → X) ↔ PrespectralSpace X ∧ CompactSpace X := by
  refine ⟨fun h ↦ ⟨?_, weaklyLocallyCompactSpace_pi_nat_iff.mp inferInstance⟩,
    fun ⟨_, _⟩ ↦ prespectralSpace_pi_of_compact⟩
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro x U hx hU
  obtain ⟨K, ⟨ho, hc⟩, hxK, hK⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show (fun _ : ℕ ↦ x) ∈ Function.eval 0 ⁻¹' U from hx) (hU.preimage (continuous_apply 0))
  exact ⟨_, ⟨isOpenMap_eval 0 K ho, hc.image (continuous_apply 0)⟩,
    ⟨_, hxK, rfl⟩, image_subset_iff.mpr hK⟩

/-- A countable power is locally compact exactly for compact locally compact factors. -/
theorem locallyCompactSpace_pi_nat_iff :
    LocallyCompactSpace (ℕ → X) ↔ LocallyCompactSpace X ∧ CompactSpace X := by
  refine ⟨fun h ↦ ⟨⟨?_⟩, weaklyLocallyCompactSpace_pi_nat_iff.mp inferInstance⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩
  intro x U hx
  obtain ⟨K, hn, hK, hc⟩ := h.local_compact_nhds (fun _ ↦ x) (Function.eval 0 ⁻¹' U)
    ((continuous_apply 0).continuousAt.preimage_mem_nhds hx)
  exact ⟨_, (isOpenMap_eval 0).image_mem_nhds hn, image_subset_iff.mpr hK,
    hc.image (continuous_apply 0)⟩

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.RealStoneCechSequences
section _Consolidated_002

/-!
# Real sequences in the Stone–Čech compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- A real sequence converging to a nonreal Stone–Čech point escapes every bounded interval. -/
theorem tendsto_abs_atTop_of_nonreal_limit {x : ℕ → ℝ} {p : StoneCech ℝ}
    (hp : p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ))
    (hx : Tendsto (stoneCechUnit ∘ x) atTop (𝓝 p)) :
    Tendsto (fun n ↦ |x n|) atTop atTop := by
  apply tendsto_atTop.2
  intro b
  let K := stoneCechUnit '' Icc (-|b|) |b|
  have hK : IsClosed K := (isCompact_Icc.image continuous_stoneCechUnit).isClosed
  have hpK : p ∉ K := fun ⟨y, _, hy⟩ ↦ hp ⟨y, hy⟩
  filter_upwards [hx.eventually (hK.isOpen_compl.mem_nhds hpK)] with n hn
  have hlarge : |b| < |x n| := by
    by_contra h
    exact hn ⟨x n, abs_le.1 (not_lt.1 h), rfl⟩
  exact (le_abs_self b).trans hlarge.le

/-- A convergent sequence of real points has a real limit even in βℝ. -/
theorem real_stoneCech_limit_mem {x : ℕ → ℝ} {p : StoneCech ℝ}
    (hx : Tendsto (stoneCechUnit ∘ x) atTop (𝓝 p)) :
    p ∈ range (stoneCechUnit : ℝ → StoneCech ℝ) := by
  by_contra hp
  obtain ⟨φ, hφ, hmono⟩ := strictMono_subseq_of_tendsto_atTop
    (tendsto_abs_atTop_of_nonreal_limit hp hx)
  have hinj : Function.Injective (x ∘ φ) := by
    intro i j h
    apply hmono.injective
    exact congrArg abs h
  have hc (ψ : ℕ → ℕ) (hψ : StrictMono ψ) : IsClosed (range (x ∘ φ ∘ ψ)) := by
    apply isClosed_range_of_not_tendsto
    intro l θ hθ ht
    have ha := hx.comp (hφ.tendsto_atTop.comp (hψ.tendsto_atTop.comp hθ.tendsto_atTop))
    have hb := continuous_stoneCechUnit.continuousAt.tendsto.comp ht
    exact hp ⟨l, tendsto_nhds_unique hb ha⟩
  have he : StrictMono (fun n : ℕ ↦ 2 * n) := by intro a b h; dsimp; omega
  have ho : StrictMono (fun n : ℕ ↦ 2 * n + 1) := by intro a b h; dsimp; omega
  have hd : Disjoint (range (x ∘ φ ∘ fun n ↦ 2 * n))
      (range (x ∘ φ ∘ fun n ↦ 2 * n + 1)) := by
    apply disjoint_left.2
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have hh := hinj hj
    dsimp at hh
    omega
  have hh := disjoint_stoneCech_hulls (hc _ he) (hc _ ho) hd
  have hmem (ψ : ℕ → ℕ) (hψ : StrictMono ψ) :
      p ∈ closure (stoneCechUnit '' range (x ∘ φ ∘ ψ)) := by
    apply mem_closure_of_tendsto (hx.comp (hφ.tendsto_atTop.comp hψ.tendsto_atTop))
    exact Filter.Eventually.of_forall fun n ↦ ⟨x (φ (ψ n)), mem_range_self n, rfl⟩
  exact disjoint_left.1 hh (hmem _ he) (hmem _ ho)

/-- The real image in βℝ is sequentially closed. -/
theorem isSeqClosed_real_stoneCech :
    IsSeqClosed (range (stoneCechUnit : ℝ → StoneCech ℝ)) := by
  intro x p hx hp
  choose y hy using hx
  have he : stoneCechUnit ∘ y = x := funext hy
  exact real_stoneCech_limit_mem (he.symm ▸ hp)

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ScottCompleteLattice
section _Consolidated_003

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
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SigmaCompactZeroDimensional
section _Consolidated_004

/-!
# Zero-dimensionality from a countable compact cover

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.SigmaCompactSeparation

private structure ClosedDisjointPair (X : Type*) [TopologicalSpace X] where
  left : Set X
  right : Set X
  closed_left : IsClosed left
  closed_right : IsClosed right
  disjoint : Disjoint left right

private theorem extend_closed_pair {X : Type*} [TopologicalSpace X] [NormalSpace X]
    [T2Space X] [TotallyDisconnectedSpace X]
    (p : ClosedDisjointPair X) (D : Set X) (hD : IsCompact D) :
    ∃ q : ClosedDisjointPair X, p.left ⊆ interior q.left ∧
      p.right ⊆ interior q.right ∧ D ⊆ interior q.left ∪ interior q.right := by
  have : CompactSpace D := isCompact_iff_compactSpace.mp hD
  obtain ⟨C, hC, hAC, hCB⟩ := exists_clopen_of_closed_subset_open (X := D)
    (p.closed_left.preimage continuous_subtypeVal)
    (p.closed_right.preimage continuous_subtypeVal).isOpen_compl
    (fun y hy hz ↦ p.disjoint.le_bot ⟨hy, hz⟩)
  let L := p.left ∪ (Subtype.val '' C)
  let R := p.right ∪ (Subtype.val '' Cᶜ)
  have hL : IsClosed L := p.closed_left.union
    (hC.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hR : IsClosed R := p.closed_right.union
    (hC.compl.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hdis : Disjoint L R := by
    apply disjoint_left.mpr
    intro x hx hy
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · exact p.disjoint.le_bot ⟨hx, hy⟩
    · obtain ⟨y, hy, rfl⟩ := hy
      exact hy (hAC hx)
    · obtain ⟨y, hx, rfl⟩ := hx
      exact hCB hx hy
    · obtain ⟨y, hCy, hye⟩ := hx
      obtain ⟨z, hz, hze⟩ := hy
      exact hz ((Subtype.ext (hye.trans hze.symm)) ▸ hCy)
  obtain ⟨U, V, hU, hV, hLU, hRV, hUV⟩ := normal_separation hL hR hdis
  obtain ⟨U', hU', hLU', hU'U⟩ := normal_exists_closure_subset hL hU hLU
  obtain ⟨V', hV', hRV', hV'V⟩ := normal_exists_closure_subset hR hV hRV
  refine ⟨⟨closure U', closure V', isClosed_closure, isClosed_closure,
    hUV.mono hU'U hV'V⟩, ?_, ?_, ?_⟩
  · exact subset_union_left.trans (hLU'.trans hU'.subset_interior_closure)
  · exact subset_union_left.trans (hRV'.trans hV'.subset_interior_closure)
  · intro x hx
    by_cases hxc : (⟨x, hx⟩ : D) ∈ C
    · exact Or.inl (hU'.subset_interior_closure (hLU' (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩)))
    · exact Or.inr (hV'.subset_interior_closure (hRV' (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩)))

/-- A normal Hausdorff totally disconnected space with a compact cover indexed by the
natural numbers separates disjoint closed sets by clopen sets. -/
theorem exists_isClopen_separator_of_compact_cover {X : Type*}
    [TopologicalSpace X] [NormalSpace X] [T2Space X] [TotallyDisconnectedSpace X]
    (D : ℕ → Set X) (hD : ∀ n, IsCompact (D n)) (hcover : ⋃ n, D n = univ)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B := by
  classical
  choose next hnext using fun (n : ℕ) (p : ClosedDisjointPair X) ↦
    extend_closed_pair p (D n) (hD n)
  let S : ℕ → ClosedDisjointPair X := Nat.rec ⟨A, B, hA, hB, hAB⟩ next
  have hstep (n : ℕ) : (S n).left ⊆ interior (S (n + 1)).left ∧
      (S n).right ⊆ interior (S (n + 1)).right ∧
      D n ⊆ interior (S (n + 1)).left ∪ interior (S (n + 1)).right := hnext n (S n)
  have hmonoL : Monotone (fun n ↦ (S n).left) :=
    monotone_nat_of_le_succ fun n ↦ (hstep n).1.trans interior_subset
  have hmonoR : Monotone (fun n ↦ (S n).right) :=
    monotone_nat_of_le_succ fun n ↦ (hstep n).2.1.trans interior_subset
  let U := ⋃ n, interior (S n).left
  let V := ⋃ n, interior (S n).right
  have hUV : Disjoint U V := by
    apply disjoint_left.mpr
    intro x hxU hxV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hxU
    obtain ⟨m, hm⟩ := mem_iUnion.mp hxV
    exact (S (max n m)).disjoint.le_bot
      ⟨hmonoL (le_max_left _ _) (interior_subset hn),
        hmonoR (le_max_right _ _) (interior_subset hm)⟩
  have hfull : U ∪ V = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ n, D n := hcover.symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    rcases (hstep n).2.2 hn with h | h
    · exact Or.inl (mem_iUnion.mpr ⟨n + 1, h⟩)
    · exact Or.inr (mem_iUnion.mpr ⟨n + 1, h⟩)
  have hcomp : Uᶜ = V := by
    ext x
    have hf : x ∈ U ∪ V := hfull.symm ▸ mem_univ x
    exact ⟨fun hx ↦ hf.resolve_left hx, fun hx hxu ↦ hUV.le_bot ⟨hxu, hx⟩⟩
  have hBU : B ⊆ V := fun x hx ↦ mem_iUnion.mpr ⟨1, (hstep 0).2.1 hx⟩
  refine ⟨U, ⟨?_, isOpen_iUnion fun _ ↦ isOpen_interior⟩, ?_, hUV.mono_right hBU⟩
  · rw [← isOpen_compl_iff, hcomp]
    exact isOpen_iUnion fun _ ↦ isOpen_interior
  · exact fun x hx ↦ mem_iUnion.mpr ⟨1, (hstep 0).1 hx⟩

/-- A normal Hausdorff sigma-compact totally disconnected space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_sigmaCompactSpace {X : Type*}
    [TopologicalSpace X] [NormalSpace X] [T2Space X] [TotallyDisconnectedSpace X]
    [SigmaCompactSpace X] : ZeroDimensionalSpace X := by
  obtain ⟨D, hD, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  intro x U hx hU
  obtain ⟨V, hV, hxV, hVU⟩ := exists_isClopen_separator_of_compact_cover
    D hD hcover isClosed_singleton hU.isClosed_compl
    (by simpa using hx : Disjoint ({x} : Set X) Uᶜ)
  exact ⟨V, hV, hxV (mem_singleton x), fun y hy ↦ by
    by_contra hyU
    exact hVU.le_bot ⟨hy, hyU⟩⟩

end TopologyByExample.SigmaCompactSeparation
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.SmallCardinalities
section _Consolidated_005

/-!
# Lower bounds of three and four points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample.SmallCardinalities

universe u v
variable {X : Type u} {Y : Type v}

private theorem invariant [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ) (e : X ≃ₜ Y) :
    (n : Cardinal) ≤ #X ↔ (n : Cardinal) ≤ #Y := by
  rw [← lift_le.{v}, ← lift_le.{u, v} (b := #Y), e.toEquiv.lift_cardinal_eq,
    lift_natCast, lift_natCast]

/-- Homeomorphisms preserve having at least three points. -/
theorem three_iff [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    3 ≤ #X ↔ 3 ≤ #Y := by
  simpa using invariant 3 e

/-- Homeomorphisms preserve having at least four points. -/
theorem four_iff [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    4 ≤ #X ↔ 4 ≤ #Y := by
  simpa using invariant 4 e

/-- At least three points imply nontriviality. -/
theorem not_subsingleton (h : 3 ≤ #X) : ¬ Subsingleton X :=
  fun hs ↦ (by norm_num : ¬ (3 : Cardinal) ≤ 1) (h.trans (le_one_iff_subsingleton.mpr hs))

/-- Four points suffice for three. -/
theorem three_of_four (h : 4 ≤ #X) : 3 ≤ #X := le_trans (by norm_num) h

/-- An infinite set has at least four elements. -/
theorem four_of_not_finite (h : ¬ Finite X) : 4 ≤ #X :=
  ofNat_le_aleph0.trans (not_lt.mp (mt mk_lt_aleph0_iff.mp h))

/-- Removing a cut point leaves at least two points. -/
theorem three_of_hasCutPoint [TopologicalSpace X] [HasCutPoint X] : 3 ≤ #X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  have h : 1 < #({p}ᶜ : Set X) :=
    lt_of_not_ge fun h ↦ hp (mk_le_one_iff_set_subsingleton.mp h).isPreconnected
  have he : insert p ({p}ᶜ : Set X) = Set.univ := by simp [← Set.singleton_union]
  rw [← mk_univ, ← he, mk_insert (by simp)]
  exact (by norm_num : (3 : Cardinal) = 2 + 1).le.trans
    (add_le_add_left (two_le_iff_one_lt.mpr h) _)

/-- A nontrivial set gains a third point on adjoining a point. -/
theorem three_option [Nontrivial X] : 3 ≤ #(Option X) := by
  rw [mk_option]
  have h : 2 ≤ #X := two_le_iff_one_lt.mpr (one_lt_iff_nontrivial.mpr inferInstance)
  exact (by norm_num : (3 : Cardinal) = 2 + 1).le.trans (add_le_add_left h _)

/-- Adjoining one point takes two distinct points to three and three to four. -/
theorem extension :
    (Subsingleton X ∨ 3 ≤ #(Option X)) ∧ (4 ≤ #(Option X) → 3 ≤ #X) ∧
      (3 ≤ #X → 4 ≤ #(Option X)) := by
  refine ⟨?_, ?_, ?_⟩
  · rcases subsingleton_or_nontrivial X with h | h
    · exact .inl h
    · exact .inr three_option
  · rw [mk_option]
    intro h
    by_contra! hlt
    have hle : #X ≤ 2 := by
      rw [← Nat.cast_ofNat (R := Cardinal) (n := 2), ← lt_natCast_add_one_iff]
      norm_num
      exact hlt
    exact (by norm_num : ¬ (4 : Cardinal) ≤ 2 + 1) (h.trans (add_le_add_left hle _))
  · rw [mk_option]
    exact fun h ↦ (by norm_num : (4 : Cardinal) = 3 + 1).le.trans (add_le_add_left h _)

private theorem two_of_not_subsingleton (h : ¬ Subsingleton X) : 2 ≤ #X :=
  two_le_iff_one_lt.mpr (lt_of_not_ge (mt le_one_iff_subsingleton.mp h))

/-- A sum of two nontrivial sets has at least four points. -/
theorem four_sum {Z : Type v} : Subsingleton X ∨ Subsingleton Z ∨ 4 ≤ #(X ⊕ Z) := by
  by_cases hx : Subsingleton X
  · exact .inl hx
  by_cases hz : Subsingleton Z
  · exact .inr (.inl hz)
  rw [mk_sum]
  have hX : 2 ≤ lift.{v} #X := by rw [← lift_two.{v, u}, lift_le]; exact two_of_not_subsingleton hx
  have hZ : 2 ≤ lift.{u} #Z := by rw [← lift_two.{u, v}, lift_le]; exact two_of_not_subsingleton hz
  exact .inr (.inr ((by norm_num : (4 : Cardinal) = 2 + 2).le.trans
    (add_le_add hX hZ)))

/-- A product of two nontrivial sets has at least four points. -/
theorem four_prod {Z : Type v} : Subsingleton X ∨ Subsingleton Z ∨ 4 ≤ #(X × Z) := by
  by_cases hx : Subsingleton X
  · exact .inl hx
  by_cases hz : Subsingleton Z
  · exact .inr (.inl hz)
  rw [mk_prod]
  have hX : 2 ≤ lift.{v} #X := by rw [← lift_two.{v, u}, lift_le]; exact two_of_not_subsingleton hx
  have hZ : 2 ≤ lift.{u} #Z := by rw [← lift_two.{u, v}, lift_le]; exact two_of_not_subsingleton hz
  exact .inr (.inr ((by norm_num : (4 : Cardinal) = 2 * 2).le.trans
    (mul_le_mul' hX hZ)))

/-- A two-point set has fewer than three elements. -/
theorem not_three (h : #X = 2) : ¬ 3 ≤ #X := by rw [h]; norm_num

/-- A three-point set has fewer than four elements. -/
theorem not_four (h : #X = 3) : ¬ 4 ≤ #X := by rw [h]; norm_num

/-- A four-element finite type has at least four elements. -/
theorem four_of_card [Fintype X] (h : Fintype.card X = 4) : 4 ≤ #X := by
  rw [mk_fintype, h]
  norm_num

/-- The three-point set has size three. -/
theorem fin_three : #(Fin 3) = 3 := by
  rw [mk_fin]
  norm_num

/-- A change of topology leaves the two points of the Boolean type intact. -/
theorem pair : #(WithTopology Bool ⊤) = 2 :=
  (mk_congr (WithTopology.equiv Bool ⊤)).trans mk_bool

/-- A change of topology leaves the three elements intact. -/
theorem triple : #(WithTopology (Fin 3) ⊤) = 3 := by
  rw [mk_congr (WithTopology.equiv (Fin 3) ⊤), mk_fin]
  norm_num

/-- Adjoining a point to a two-element set gives three elements. -/
theorem option_three (h : #X = 2) : #(Option X) = 3 := by
  rw [mk_option, h]
  norm_num

/-- Taking the sum of a singleton and a two-element set gives three elements. -/
theorem sum_three {Z : Type} (h : #Z = 2) : #(Unit ⊕ Z) = 3 := by
  rw [mk_sum, lift_id, lift_id, h]
  norm_num

end TopologyByExample.SmallCardinalities
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.SparseTwin055
section _Consolidated_006

/-!
# `TopologyByExample.Theorems.SparseTwin055`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountableBaireCoherence
section _Consolidated_001

/-!
# Hausdorff separation in countable coherent Baire spaces with compact open bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableCoherentCore

variable {X : Type*} [TopologicalSpace X] [T1Space X] [Countable X] [BaireSpace X]

private theorem isolated {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ x ∈ U, IsOpen ({x} : Set X) := by
  let I := {x : X // ¬IsOpen ({x} : Set X)}
  have hd (i : I) : Dense ({i.val}ᶜ : Set X) := by
    apply dense_iff_inter_open.mpr
    intro V hv hn
    by_contra h
    have he : V ⊆ {i.val} := by
      intro y hy
      by_contra hh
      exact h ⟨y, hy, hh⟩
    obtain ⟨y, hy⟩ := hn
    exact i.property (Subset.antisymm he (singleton_subset_iff.mpr
      ((show y = i.val from he hy) ▸ hy)) ▸ hv)
  obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp
    (dense_iInter_of_isOpen (fun i : I ↦ isOpen_compl_singleton) hd) U ho hn
  exact ⟨x, hx, by_contra fun h ↦ mem_iInter.mp hx' (⟨x, h⟩ : I) rfl⟩

/-- Countable coherent Baire T₁ spaces with a compact open basis are Hausdorff. -/
theorem t2Space_of_baire [CoherentSpace X] [PrespectralSpace X] : T2Space X := by
  constructor
  intro x y hxy
  by_contra h
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have aux (n : ℕ) : ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧
      IsCompact (U ∩ V) ∧ e n ∉ U ∩ V := by
    have step (a b : X) (h : a ≠ b) : ∃ K : Set X, IsOpen K ∧ a ∈ K ∧ IsCompact K ∧ b ∉ K := by
      obtain ⟨K, ⟨ho, hk⟩, ha, hs⟩ :=
        PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
          (show a ∈ ({b}ᶜ : Set X) from h) isOpen_compl_singleton
      exact ⟨K, ho, ha, hk, fun hb ↦ hs hb rfl⟩
    by_cases hn : x = e n
    · obtain ⟨K, ho, hy, hk, hn⟩ := step y (e n) (hn ▸ hxy.symm)
      exact ⟨univ, K, isOpen_univ, ho, trivial, hy, by simpa, fun h ↦ hn h.2⟩
    obtain ⟨K, ho, hx, hk, hn⟩ := step x (e n) hn
    exact ⟨K, univ, ho, isOpen_univ, hx, trivial, by simpa, fun h ↦ hn h.1⟩
  choose U V hu hv hx hy hc hn using aux
  have step (n : ℕ) : ∃ z, (∀ i ≤ n, z ∈ U i ∩ V i) ∧ IsOpen ({z} : Set X) := by
    let A := ⋂ i ∈ Finset.range (n+1), U i
    let B := ⋂ i ∈ Finset.range (n+1), V i
    have ha : IsOpen A := isOpen_biInter_finset fun i _ ↦ hu i
    have hb : IsOpen B := isOpen_biInter_finset fun i _ ↦ hv i
    have hab : (A ∩ B).Nonempty := by
      by_contra hm
      exact h ⟨A, B, ha, hb, mem_iInter₂.mpr fun i _ ↦ hx i, mem_iInter₂.mpr fun i _ ↦ hy i,
        disjoint_left.mpr fun z hz hz' ↦ hm ⟨z, hz, hz'⟩⟩
    obtain ⟨z, ⟨hz, hz'⟩, ho⟩ := isolated (ha.inter hb) hab
    exact ⟨z, fun i hi ↦ ⟨mem_iInter₂.mp hz i (Finset.mem_range.mpr (by omega)),
      mem_iInter₂.mp hz' i (Finset.mem_range.mpr (by omega))⟩, ho⟩
  choose s hs ho using step
  obtain ⟨φ, hφ, ht⟩ := exists_subsequence_converging_at_cluster_points s
  let t := s ∘ φ
  have hev (i : ℕ) : ∀ᶠ n in atTop, t n ∈ U i ∩ V i :=
    (hφ.eventually (eventually_ge_atTop i)).mono fun n h ↦ hs (φ n) i h
  obtain ⟨z, _, hz⟩ := (hc 0).exists_mapClusterPt_of_frequently (hev 0).frequently
  obtain ⟨i, rfl⟩ := he z
  have sat (A : Set X) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  have hK := CoherentSpace.isCompact_inter _ _ (hc i) (sat _)
    (ht _ hz).isCompact_insert_range (sat _)
  obtain ⟨w, hw, hw'⟩ := hK.exists_mapClusterPt_of_frequently
    ((hev i).mono fun n h ↦ ⟨h, Or.inr (mem_range_self n)⟩).frequently
  rcases hw.2 with rfl | ⟨n, rfl⟩
  · exact hn i hw.1
  obtain ⟨j, hj⟩ := he (t n)
  have heq := (ht _ hw').eventually ((ho (φ n)).mem_nhds (mem_singleton (t n)))
  obtain ⟨m, hm, hm'⟩ := (heq.and (hev j)).exists
  exact hn j (hj.symm ▸ (show t m = t n from hm) ▸ hm')

end TopologyByExample.CountableCoherentCore

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableCompactBasis
section _Consolidated_002

/-!
# Compact open sets in countable coherent core-compact d-spaces

Interpolate pairs of open sets, deciding membership of one point at each step.
The union of the inner sets equals the intersection of the outer sets. The former
description yields openness, the latter compactness by the directed cluster argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CountableCoherentCore

variable {X : Type*} [TopologicalSpace X] [Countable X] [CoreCompactSpace X]

/-- In a countable core-compact space, an open neighbourhood can be refined to an
open intersection of a sequence of open sets, each way below its predecessor. -/
theorem exists_open_intersection {x : X} {U : Set X} (hx : x ∈ U) (ho : IsOpen U) :
    ∃ A : ℕ → Set X, A 0 = U ∧ (∀ n, IsOpen (A n)) ∧ (∀ n, WayBelowOpen (A (n + 1)) (A n)) ∧
      x ∈ ⋂ n, A n ∧ IsOpen (⋂ n, A n) := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
  let P := {p : Set X × Set X // IsOpen p.1 ∧ IsOpen p.2 ∧ WayBelowOpen p.1 p.2}
  let L (p : P) := p.val.1
  let R (p : P) := p.val.2
  have step (n : ℕ) (p : P) :
      ∃ q : P, L p ⊆ L q ∧ WayBelowOpen (R q) (R p) ∧ (e n ∈ R q → e n ∈ L q) := by
    obtain ⟨B, hb, h₁, h₂⟩ := CoreCompactSpace.interpolate p.property.2.1 p.property.2.2
    by_cases h : e n ∈ B
    · obtain ⟨C, hc, h₃, h₄⟩ := CoreCompactSpace.interpolate p.property.2.1 h₂
      exact ⟨⟨(B, C), hb, hc, h₃⟩, h₁.1, h₄, fun _ ↦ h⟩
    exact ⟨⟨(L p, B), p.property.1, hb, h₁⟩, subset_rfl, h₂, fun he ↦ (h he).elim⟩
  choose nextPair hL hR hdec using step
  let s : ℕ → P := Nat.rec ⟨(V, U), hv, ho, hw⟩ nextPair
  have hm : Monotone (fun i ↦ L (s i)) := monotone_nat_of_le_succ fun i ↦ hL i (s i)
  have ha : Antitone (fun i ↦ R (s i)) := antitone_nat_of_succ_le fun i ↦ (hR i (s i)).1
  have eq : (⋂ n, R (s n)) = ⋃ n, L (s n) := by
    ext y
    constructor
    · intro hy
      obtain ⟨i, rfl⟩ := he y
      exact mem_iUnion.mpr ⟨i + 1, hdec i (s i) (mem_iInter.mp hy (i + 1))⟩
    · intro hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      exact mem_iInter.mpr fun j ↦ ha (le_max_right i j)
        ((s (max i j)).property.2.2.1 (hm (le_max_left i j) hi))
  refine ⟨fun n ↦ R (s n), rfl, fun n ↦ (s n).property.2.1, fun n ↦ hR n (s n), ?_, ?_⟩
  · rw [eq]
    exact mem_iUnion.mpr ⟨0, hxv⟩
  · rw [eq]
    exact isOpen_iUnion fun n ↦ (s n).property.1

/-- Countable coherent core-compact d-spaces have a basis of compact open sets. -/
theorem prespectralSpace_of_dSpace [CoherentSpace X] [DSpace X] : PrespectralSpace X where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx ho ↦ ?_
    obtain ⟨A, h0, ha, hw, hmem, hopen⟩ := exists_open_intersection hx ho
    refine ⟨⋂ n, A n, ⟨hopen, ?_⟩, hmem, (iInter_subset A 0).trans_eq h0⟩
    rw [← sInter_range]
    apply isCompact_sInter_of_wayBelow (range_nonempty A)
    · rintro _ ⟨n, rfl⟩
      exact ha n
    · rintro _ ⟨n, rfl⟩
      exact WayBelowOpen.mono (sInter_subset_of_mem (mem_range_self (n + 1))) (hw n) subset_rfl

end TopologyByExample.CountableCoherentCore

end
end _Consolidated_002

end _Consolidated_006

-- Source: TopologyByExample.Theorems.ButterflyArcs
section _Consolidated_007

/-!
# Local arcs in the butterfly space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.Butterfly

/-- The parabolic arcs in a bow-tie give arc connectedness. -/
theorem injectivelyPathConnectedSpace_insert_wings (x ε : ℝ) :
    InjectivelyPathConnectedSpace (insert (axisPt x) (wings x ε) : Set Butterfly) := by
  let S : Set Butterfly := insert (axisPt x) (wings x ε)
  let c : S := ⟨axisPt x, mem_insert _ _⟩
  have hub (p : S) : ArcJoined c p := by
    intro hne
    have hp : p.val ∈ wings x ε := p.property.resolve_left
      (fun h ↦ hne (Subtype.ext h.symm))
    have hd : p.val.toPlane.1 ≠ x :=
      fun h ↦ (fst_ne_of_mem_wings hp).ne' (by simp [h])
    let f (t : unitInterval) := arc x p.val.toPlane.1 p.val.toPlane.2 t
    have hm (t : unitInterval) : f t ∈ S := arc_mem p.property t.property.1 t.property.2
    let γ : Path c p :=
      { toFun := fun t ↦ ⟨f t, hm t⟩
        continuous_toFun := ((continuous_arc p.val.snd_nonneg
          (Or.inr hd)).comp continuous_subtypeVal).subtype_mk _
        source' := Subtype.ext (arc_zero _ _ _)
        target' := Subtype.ext (arc_one _ _) }
    refine ⟨γ, fun s t h ↦ Subtype.ext ?_⟩
    have he := congrArg (fun w : S ↦ w.val.toPlane.1) h
    change x + (s : ℝ) * (p.val.toPlane.1 - x) = x + (t : ℝ) * (p.val.toPlane.1 - x) at he
    exact mul_right_cancel₀ (sub_ne_zero.mpr hd) (add_left_cancel he)
  exact ⟨fun p q ↦ (hub p).symm.trans (hub q)⟩

/-- The butterfly space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Butterfly := by
  refine ⟨fun p U hU hp ↦ ?_⟩
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨r, hr, hrs⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hp)
    exact ⟨_, isOpen_insert_wings x hr, mem_insert _ _, hrs,
        injectivelyPathConnectedSpace_insert_wings x r⟩
  · let : LocallyInjectivelyPathConnectedSpace (ℝ × ℝ)
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
    let : LocallyInjectivelyPathConnectedSpace {q : ℝ × ℝ // 0 < q.2} :=
      locallyInjectivelyPathConnectedSpace_open (isOpen_lt continuous_const continuous_snd)
    let q : {q : ℝ × ℝ // 0 < q.2} := ⟨p.toPlane, p.snd_nonneg.lt_of_ne (Ne.symm h)⟩
    have he : ofUpper q = p := ofPlane_toPlane p
    exact he ▸ LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_ofUpper q hU
        (he ▸ hp)

end TopologyByExample.Butterfly
end

end _Consolidated_007
