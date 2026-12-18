/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle016
public import TopologyByExample.Spaces.RigidTreeAttachment
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.RigidTreeRefinement
public import TopologyByExample.Spaces.UltrafilterSequence
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.LeafBundle031
public import TopologyByExample.Theorems.SeparationMore
public import Mathlib.Topology.Baire.Lemmas

/-!
# Ultrafilter sequence space with rigid tree branches

Replacing every isolated point `d ∈ UltrafilterSequence.D` of `UltrafilterSequence` by a clopen
copy of the countable meagre anticompact zero-dimensional space `RigidTreeLayer.X` produces a
separable, Lindelöf, paracompact, zero-dimensional, non-completely-normal, non-extremally
disconnected, countably tight, anticompact, meagre Hausdorff space of cardinality `𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal
open TopologyByExample.UltrafilterSequence

namespace TopologyByExample.UltrafilterSequenceRigid

/-- The countable rigid tree layer attached at each dense point `d ∈ D`. -/
abbrev H : Type := RigidTreeLayer.X

/-- Underlying type: the added point `apex`, one branch point per `x ∈ [0, 1] \ D`, and a copy of
`RigidTreeLayer.X` at each `d ∈ D`. -/
inductive Space : Type
  /-- The added limit point `p`. -/
  | apex : Space
  /-- A branch point indexed by `x ∈ [0, 1] \ D`. -/
  | branch : {x : Seg // x ∉ D} → Space
  /-- A point of the `RigidTreeLayer.X` copy attached at `d ∈ D`. -/
  | leaf : {x : Seg // x ∈ D} → H → Space

/-- Projection collapsing each `RigidTreeLayer.X` copy back to its base point in
`UltrafilterSequence`. -/
def proj : Space → UltrafilterSequence
  | .apex => p
  | .branch x => pt x.val
  | .leaf d _ => pt d.val

/-- The fibre over `pt x` in `Space`. -/
def fiberAt (x : Seg) : Set Space := proj ⁻¹' {pt x}

/-- Topology on `Space`: each `leaf d` copy is open with the topology of `RigidTreeLayer.X`;
neighbourhoods of `apex` omit at most a countable Euclidean-closed set of `Seg` fibres; and
neighbourhoods of `branch x` contain a full `F x`-large family of fibres. -/
instance instTopologicalSpace : TopologicalSpace Space where
  IsOpen U :=
    (∀ d : {x : Seg // x ∈ D}, IsOpen (Space.leaf d ⁻¹' U)) ∧
    (Space.apex ∈ U → ∃ C : Set Seg, IsClosed C ∧ C.Countable ∧
      ∀ x ∉ C, fiberAt x ⊆ U) ∧
    (∀ x : {y : Seg // y ∉ D}, Space.branch x ∈ U → {y : Seg | fiberAt y ⊆ U} ∈ F x.val)
  isOpen_univ :=
    ⟨fun _ ↦ isOpen_univ,
     fun _ ↦ ⟨∅, isClosed_empty, countable_empty, fun _ _ _ _ ↦ trivial⟩,
     fun _ _ ↦ Filter.univ_mem' fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun d ↦ (hU.1 d).inter (hV.1 d), fun h ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨C₁, hc₁, hs₁, hm₁⟩ := hU.2.1 h.1
      obtain ⟨C₂, hc₂, hs₂, hm₂⟩ := hV.2.1 h.2
      exact ⟨C₁ ∪ C₂, hc₁.union hc₂, hs₁.union hs₂, fun y hy z hz ↦
        ⟨hm₁ y (fun h₁ ↦ hy (Or.inl h₁)) hz, hm₂ y (fun h₂ ↦ hy (Or.inr h₂)) hz⟩⟩
    · refine Filter.mem_of_superset (Filter.inter_mem (hU.2.2 x hx.1) (hV.2.2 x hx.2)) ?_
      intro y ⟨h₁, h₂⟩ z hz
      exact ⟨h₁ hz, h₂ hz⟩
  isOpen_sUnion S hS := by
    refine ⟨fun d ↦ ?_, fun h ↦ ?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 d
    · obtain ⟨U, hUS, haU⟩ := mem_sUnion.mp h
      obtain ⟨C, hc, hs, hm⟩ := (hS U hUS).2.1 haU
      exact ⟨C, hc, hs, fun y hy z hz ↦ mem_sUnion.mpr ⟨U, hUS, hm y hy hz⟩⟩
    · obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
      refine Filter.mem_of_superset ((hS U hUS).2.2 x hxU) ?_
      intro y hy z hz
      exact mem_sUnion.mpr ⟨U, hUS, hy hz⟩

theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔
      (∀ d : {x : Seg // x ∈ D}, IsOpen (Space.leaf d ⁻¹' U)) ∧
      (Space.apex ∈ U → ∃ C : Set Seg, IsClosed C ∧ C.Countable ∧
        ∀ x ∉ C, fiberAt x ⊆ U) ∧
      (∀ x : {y : Seg // y ∉ D}, Space.branch x ∈ U → {y : Seg | fiberAt y ⊆ U} ∈ F x.val) :=
  Iff.rfl

instance : Nonempty Space := ⟨Space.apex⟩

instance : Nontrivial Space := by
  have hDne : D.Nonempty := (exists_countable_dense Seg).choose_spec.2.nonempty
  obtain ⟨x, hx⟩ := hDne
  exact ⟨⟨Space.apex, Space.leaf ⟨x, hx⟩ (Classical.arbitrary H), by intro h; cases h⟩⟩

private theorem leaf_injective (d : {x : Seg // x ∈ D}) : Function.Injective (Space.leaf d) :=
  fun _ _ h ↦ by cases h; rfl

private theorem branch_injective : Function.Injective Space.branch :=
  fun _ _ h ↦ by cases h; rfl

private theorem mem_fiberAt_iff {x : Seg} {z : Space} :
    z ∈ fiberAt x ↔ proj z = pt x := Iff.rfl

private theorem continuous_proj : Continuous proj := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  refine ⟨fun d ↦ ?_, fun ha ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hd : pt d.val ∈ V
    · have heq : Space.leaf d ⁻¹' (proj ⁻¹' V) = Set.univ := by ext r; simp [proj, hd]
      rw [heq]; exact isOpen_univ
    · have heq : Space.leaf d ⁻¹' (proj ⁻¹' V) = ∅ := by ext r; simp [proj, hd]
      rw [heq]; exact isOpen_empty
  · obtain ⟨C, hc, hs, hm⟩ := hV.1 ha
    exact ⟨C, hc, hs, fun y hy z hz ↦ by
      change proj z ∈ V; rw [mem_fiberAt_iff.mp hz]; exact hm y hy⟩
  · refine Filter.mem_of_superset (hV.2 x.val x.property hx) ?_
    intro y hy z hz
    change proj z ∈ V; rw [mem_fiberAt_iff.mp hz]; exact hy

private theorem isOpenEmbedding_leaf (d : {x : Seg // x ∈ D}) : IsOpenEmbedding (Space.leaf d) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ (leaf_injective d) ?_
  · rw [continuous_def]
    intro U hU
    exact hU.1 d
  · intro W hW
    rw [isOpen_iff]
    refine ⟨fun d' ↦ ?_, fun h ↦ ?_, fun _ h ↦ ?_⟩
    · by_cases hdd : d' = d
      · subst hdd
        rwa [preimage_image_eq _ (leaf_injective d')]
      · have hemp : Space.leaf d' ⁻¹' (Space.leaf d '' W) = ∅ := by
          ext r; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
            not_and]
          intro _ _ hEq; cases hEq; exact hdd rfl
        rw [hemp]; exact isOpen_empty
    · rcases h with ⟨_, _, hEq⟩; cases hEq
    · rcases h with ⟨_, _, hEq⟩; cases hEq

private theorem isClopen_leaf_image (d : {x : Seg // x ∈ D}) {C : Set H} (hC : IsClopen C) :
    IsClopen (Space.leaf d '' C) := by
  refine ⟨?_, (isOpenEmbedding_leaf d).isOpenMap C hC.isOpen⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨fun d' ↦ ?_, fun _ ↦ ?_, fun x _ ↦ ?_⟩
  · by_cases hdd : d' = d
    · subst hdd
      rw [preimage_compl, preimage_image_eq C (leaf_injective d')]
      exact hC.isClosed.isOpen_compl
    · have huniv : Space.leaf d' ⁻¹' (Space.leaf d '' C)ᶜ = Set.univ :=
        eq_univ_of_forall fun r ⟨_, _, hEq⟩ ↦ by cases hEq; exact hdd rfl
      rw [huniv]; exact isOpen_univ
  · refine ⟨{d.val}, isClosed_singleton, countable_singleton _, fun y hy z hz ↦ ?_⟩
    rintro ⟨r, _, rfl⟩
    exact hy (Option.some.inj hz).symm
  · have hne : x.val ≠ d.val := fun h ↦ x.property (h ▸ d.property)
    have hnb : ({d.val}ᶜ : Set Seg) ∈ 𝓝 x.val := isClosed_singleton.isOpen_compl.mem_nhds hne
    have hmem : ({d.val}ᶜ : Set Seg) ∈ F x.val :=
      Ultrafilter.mem_map.mpr (Nat.hyperfilter_le_atTop ((seq_exists x.val).choose_spec.2 hnb))
    refine Filter.mem_of_superset hmem fun y hy z hz ↦ ?_
    rintro ⟨r, _, rfl⟩
    exact hy (Option.some.inj hz).symm

private theorem isClopen_range_leaf (d : {x : Seg // x ∈ D}) :
    IsClopen (range (Space.leaf d)) := by
  simpa only [image_univ] using isClopen_leaf_image d isClopen_univ

private theorem isClosed_fiber_pts {C : Set Seg} (hc : IsClosed C) (hs : C.Countable) :
    IsClosed (proj ⁻¹' (pt '' C)) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨fun d ↦ ?_, fun _ ↦ ⟨C, hc, hs, fun y hy z hz ↦ ?_⟩, fun x hx ↦ ?_⟩
  · by_cases hd : d.val ∈ C
    · have heq : Space.leaf d ⁻¹' (proj ⁻¹' (pt '' C))ᶜ = ∅ := by
        ext r; simp only [mem_preimage, mem_compl_iff, mem_image, mem_empty_iff_false, iff_false,
          not_not]
        exact ⟨d.val, hd, rfl⟩
      rw [heq]; exact isOpen_empty
    · have heq : Space.leaf d ⁻¹' (proj ⁻¹' (pt '' C))ᶜ = Set.univ := by
        ext r; simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true, not_exists,
          not_and]
        intro w hw hEq
        exact hd (Option.some.inj hEq ▸ hw)
      rw [heq]; exact isOpen_univ
  · rintro ⟨w, hw, hEq⟩
    exact hy (Option.some.inj (hz.symm.trans hEq.symm) ▸ hw)
  · have hxC : x.val ∉ C := fun h ↦ hx ⟨x.val, h, rfl⟩
    have hmem : Cᶜ ∈ F x.val :=
      Ultrafilter.mem_map.mpr (Nat.hyperfilter_le_atTop
        ((seq_exists x.val).choose_spec.2 (hc.isOpen_compl.mem_nhds hxC)))
    refine Filter.mem_of_superset hmem fun y hy z hz ↦ ?_
    rintro ⟨w, hw, hEq⟩
    exact hy (Option.some.inj (hz.symm.trans hEq.symm) ▸ hw)

private def tail (x : Seg) (k : ℕ) : Set Seg :=
  insert x (range fun n ↦ u x (n + k))

private theorem isOpen_proj_tail (x : Seg) (k : ℕ) : IsOpen (proj ⁻¹' (pt '' tail x k)) := by
  rw [isOpen_iff]
  refine ⟨fun d ↦ ?_, fun ⟨_, _, h⟩ ↦ (Option.some_ne_none _ h).elim, fun y hy ↦ ?_⟩
  · by_cases hd : d.val ∈ tail x k
    · have heq : Space.leaf d ⁻¹' (proj ⁻¹' (pt '' tail x k)) = Set.univ := by
        ext r; simp only [mem_preimage, mem_image, mem_univ, iff_true]
        exact ⟨d.val, hd, rfl⟩
      rw [heq]; exact isOpen_univ
    · have heq : Space.leaf d ⁻¹' (proj ⁻¹' (pt '' tail x k)) = ∅ := by
        ext r; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
          not_and]
        intro w hw hEq
        exact hd (Option.some.inj hEq ▸ hw)
      rw [heq]; exact isOpen_empty
  · obtain ⟨w, hw, hEq⟩ := hy
    have hwy : w = y.val := Option.some.inj hEq
    subst hwy
    rcases hw with hwx | ⟨n, hn⟩
    · rw [hwx]
      refine Filter.mem_of_superset
        (Ultrafilter.mem_map.mpr (Nat.hyperfilter_le_atTop
          ((Filter.eventually_ge_atTop k).mono fun m hm ↦
            show u x m ∈ tail x k from Or.inr ⟨m - k, by simp [Nat.sub_add_cancel hm]⟩))) ?_
      intro z hz s hs
      exact ⟨z, hz, hs.symm⟩
    · exact (y.property (hn ▸ (seq_exists x).choose_spec.1 (n + k))).elim

private theorem isClosed_tail (x : Seg) (k : ℕ) : IsClosed (tail x k) :=
  ((seq_exists x).choose_spec.2.comp (tendsto_add_atTop_nat k)).isCompact_insert_range.isClosed

private theorem countable_tail (x : Seg) (k : ℕ) : (tail x k).Countable :=
  (countable_range _).insert _

private theorem isClopen_proj_tail (x : Seg) (k : ℕ) : IsClopen (proj ⁻¹' (pt '' tail x k)) :=
  ⟨isClosed_fiber_pts (isClosed_tail x k) (countable_tail x k), isOpen_proj_tail x k⟩

private theorem isClopen_thicken {C : Set Seg} (hc : IsClosed C) (hs : C.Countable) :
    ∃ S : Set Seg, IsClopen (proj ⁻¹' (pt '' S)) ∧ C ⊆ S := by
  let : Countable C := hs.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hpos (n : ℕ) : 0 < r n := by unfold r; positivity
  have small (z : C) : ∃ k : ℕ, ∀ n ≥ k, dist (u z.val n) z.val < r (e z) :=
    eventually_atTop.1
      ((seq_exists z.val).choose_spec.2.eventually (Metric.ball_mem_nhds _ (hpos (e z))))
  choose k hk using small
  let S := ⋃ z : C, tail z.val (k z)
  have hsub : C ⊆ S := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, Or.inl rfl⟩
  have hSopen : IsOpen (proj ⁻¹' (pt '' S)) := by
    have heq : proj ⁻¹' (pt '' S) = ⋃ z : C, proj ⁻¹' (pt '' tail z.val (k z)) := by
      ext p
      simp only [S, mem_preimage, mem_image, mem_iUnion]
      exact ⟨fun ⟨a, ⟨z, haz⟩, hEq⟩ ↦ ⟨z, a, haz, hEq⟩, fun ⟨z, a, haz, hEq⟩ ↦ ⟨a, ⟨z, haz⟩, hEq⟩⟩
    rw [heq]
    exact isOpen_iUnion fun z ↦ isOpen_proj_tail z.val (k z)
  have hSclosed : IsClosed S := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    have hn : y ∈ Cᶜ := fun h ↦ hy (hsub h)
    obtain ⟨ε, hp, hε⟩ := Metric.isOpen_iff.mp hc.isOpen_compl y hn
    obtain ⟨N, hN⟩ := eventually_atTop.1
      (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const (half_pos hp))
    let Fset := e ⁻¹' Iio N
    have hf : Fset.Finite := (finite_Iio N).preimage he.injOn
    let K := ⋃ z ∈ Fset, tail z.val (k z)
    have hK : IsClosed K := hf.isClosed_biUnion fun _ _ ↦ isClosed_tail _ _
    have hnK : y ∈ Kᶜ := fun h ↦ by
      obtain ⟨z, _, hx⟩ := mem_iUnion₂.mp h
      exact hy (mem_iUnion.mpr ⟨z, hx⟩)
    filter_upwards [hK.isOpen_compl.mem_nhds hnK, Metric.ball_mem_nhds y (half_pos hp)] with w hw hd
    intro hx
    obtain ⟨z, hz⟩ := mem_iUnion.mp hx
    by_cases hlt : e z < N
    · exact hw (mem_iUnion₂.mpr ⟨z, hlt, hz⟩)
    have hd' : dist w z.val < ε / 2 := by
      refine lt_trans ?_ (hN _ (not_lt.mp hlt))
      rcases hz with rfl | ⟨n, rfl⟩
      · exact (dist_self z.val).symm ▸ hpos (e z)
      · exact hk z _ (Nat.le_add_left _ _)
    exact hε (Metric.mem_ball.mpr ((dist_triangle z.val w y).trans_lt
      (by rw [dist_comm z.val]
          exact (add_lt_add hd' (Metric.mem_ball.mp hd)).trans_eq (add_halves ε)))) z.property
  exact ⟨S, ⟨isClosed_fiber_pts hSclosed
    (countable_iUnion fun _ ↦ countable_tail _ _), hSopen⟩, hsub⟩

instance : T1Space Space where
  t1 z := by
    cases z with
    | apex =>
      rw [← isOpen_compl_iff, isOpen_iff]
      refine ⟨fun d ↦ ?_, fun h ↦ (h rfl).elim,
        fun _ _ ↦ Filter.univ_mem' fun _ _ hz hEq ↦ by
          change proj _ = pt _ at hz; rw [hEq] at hz; exact Option.some_ne_none _ hz.symm⟩
      have huniv : Space.leaf d ⁻¹' ({Space.apex} : Set Space)ᶜ = Set.univ :=
        eq_univ_of_forall fun _ h ↦ by cases h
      rw [huniv]; exact isOpen_univ
    | branch x =>
      have heq : ({Space.branch x} : Set Space) = proj ⁻¹' (pt '' {x.val}) := by
        ext w
        cases w with
        | apex =>
          simp only [mem_singleton_iff, reduceCtorEq, mem_preimage, mem_image, proj, false_iff,
            not_exists, not_and]
          intro _ _ hEq; exact Option.some_ne_none _ hEq
        | branch y =>
          simp only [mem_singleton_iff, mem_preimage, mem_image, proj]
          refine ⟨fun h ↦ ⟨x.val, rfl, by cases h; rfl⟩, fun ⟨w, hw, hEq⟩ ↦ ?_⟩
          have hyx : y.val = x.val := (Option.some.inj hEq).symm.trans hw
          exact congrArg Space.branch (Subtype.ext hyx)
        | leaf d r =>
          simp only [mem_singleton_iff, mem_preimage, mem_image, proj, reduceCtorEq, false_iff,
            not_exists, not_and]
          intro w hw hEq
          exact x.property (hw ▸ (Option.some.inj hEq).symm ▸ d.property)
      rw [heq]
      exact isClosed_fiber_pts isClosed_singleton (countable_singleton _)
    | leaf d r =>
      have hcl : IsClosed ({r} : Set H) := isClosed_singleton
      have hopen_compl : IsOpen (Space.leaf d '' ({r}ᶜ : Set H) ∪ (range (Space.leaf d))ᶜ) :=
        ((isOpenEmbedding_leaf d).isOpenMap _ hcl.isOpen_compl).union
          (isClopen_range_leaf d).isClosed.isOpen_compl
      have heq2 : ({Space.leaf d r} : Set Space)ᶜ =
          Space.leaf d '' ({r}ᶜ : Set H) ∪ (range (Space.leaf d))ᶜ := by
        ext w
        cases w with
        | apex => simp
        | branch y => simp
        | leaf d' r' =>
          by_cases hdd : d' = d
          · subst hdd; simp
          · simp [hdd, Ne.symm hdd]
      rw [← isOpen_compl_iff, heq2]
      exact hopen_compl

/-- `Space` is zero-dimensional (every neighbourhood contains a clopen neighbourhood). -/
theorem zeroDimensional : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun (U : Set Space) (h : IsClopen U) ↦ h.isOpen) fun z U hzU hUo ↦ ?_
  cases z with
  | apex =>
    obtain ⟨C, hc, hs, hm⟩ := hUo.2.1 hzU
    obtain ⟨S, hScl, hsub⟩ := isClopen_thicken hc hs
    refine ⟨(proj ⁻¹' (pt '' S))ᶜ, hScl.compl, ?_, ?_⟩
    · rintro ⟨w, _, hEq⟩; exact Option.some_ne_none _ hEq
    · intro w hw
      cases w with
      | apex => exact hzU
      | branch y => exact hm y.val (fun h ↦ hw ⟨y.val, hsub h, rfl⟩) rfl
      | leaf d r => exact hm d.val (fun h ↦ hw ⟨d.val, hsub h, rfl⟩) rfl
  | branch x =>
    have hcl_tail : IsClopen (proj ⁻¹' (pt '' tail x.val 0)) := isClopen_proj_tail x.val 0
    let A : Set Seg := {y : Seg | fiberAt y ⊆ U} ∩ D
    let W : Set Space := insert (Space.branch x) (proj ⁻¹' (pt '' (tail x.val 0 ∩ A)))
    have hWsub : W ⊆ U := by
      rintro w (rfl | ⟨y, ⟨_, hyU, _⟩, hEq⟩)
      · exact hzU
      · exact hyU hEq.symm
    have hWopen : IsOpen W := by
      rw [isOpen_iff]
      refine ⟨fun d ↦ ?_, fun h ↦ ?_, fun y hy ↦ ?_⟩
      · by_cases hd : d.val ∈ tail x.val 0 ∩ A
        · have heq : Space.leaf d ⁻¹' W = Set.univ :=
            eq_univ_of_forall fun _ ↦ Or.inr ⟨d.val, hd, rfl⟩
          rw [heq]; exact isOpen_univ
        · have heq : Space.leaf d ⁻¹' W = ∅ := by
            ext r
            simp only [mem_preimage, mem_empty_iff_false, iff_false]
            rintro (h1 | ⟨w, hw, hEq⟩)
            · cases h1
            · exact hd (Option.some.inj hEq ▸ hw)
          rw [heq]; exact isOpen_empty
      · rcases h with h1 | ⟨_, _, hEq⟩
        · cases h1
        · exact (Option.some_ne_none _ hEq).elim
      · have hyx : y = x := by
          rcases hy with h1 | ⟨w, ⟨_, _, hwD⟩, hEq⟩
          · exact branch_injective h1
          · exact (y.property (Option.some.inj hEq ▸ hwD)).elim
        subst hyx
        have hDmem : D ∈ F y.val := Ultrafilter.mem_map.mpr
          (Eventually.of_forall (seq_exists y.val).choose_spec.1)
        have hTmem : tail y.val 0 ∈ F y.val := Ultrafilter.mem_map.mpr
          (Nat.hyperfilter_le_atTop (Eventually.of_forall fun n ↦ Or.inr ⟨n, by simp⟩))
        refine Filter.mem_of_superset
          (Filter.inter_mem hTmem (Filter.inter_mem (hUo.2.2 y hzU) hDmem)) ?_
        intro z hz w hw
        exact Or.inr ⟨z, hz, hw.symm⟩
    have hWcl : IsClosed W := by
      have hdiff_open : IsOpen (proj ⁻¹' (pt '' tail x.val 0) \ W) := by
        rw [isOpen_iff]
        refine ⟨fun d ↦ ?_, fun ⟨⟨_, _, hEq⟩, _⟩ ↦ (Option.some_ne_none _ hEq).elim,
          fun y ⟨⟨w, hw, hEq⟩, hyW⟩ ↦ ?_⟩
        · by_cases hd : d.val ∈ tail x.val 0 ∧ d.val ∉ A
          · have heq : Space.leaf d ⁻¹' (proj ⁻¹' (pt '' tail x.val 0) \ W) = Set.univ := by
              refine eq_univ_of_forall fun r ↦ ⟨⟨d.val, hd.1, rfl⟩, ?_⟩
              rintro (h1 | ⟨w, hw, hEq⟩)
              · cases h1
              · exact hd.2 (Option.some.inj hEq ▸ hw.2)
            rw [heq]; exact isOpen_univ
          · have heq : Space.leaf d ⁻¹' (proj ⁻¹' (pt '' tail x.val 0) \ W) = ∅ := by
              ext r
              simp only [mem_preimage, Set.mem_sdiff, mem_empty_iff_false, iff_false]
              rintro ⟨⟨w, hw, hEq⟩, hnotW⟩
              have hdw : d.val ∈ tail x.val 0 := Option.some.inj hEq ▸ hw
              have hdA : d.val ∈ A := by by_contra hna; exact hd ⟨hdw, hna⟩
              exact hnotW (Or.inr ⟨d.val, ⟨hdw, hdA⟩, rfl⟩)
            rw [heq]; exact isOpen_empty
        · have hwy : w = y.val := Option.some.inj hEq
          subst hwy
          rcases hw with hEq' | ⟨n, hn⟩
          · have hyx : y = x := Subtype.ext hEq'
            exact (hyW (Or.inl (congrArg Space.branch hyx))).elim
          · exact (y.property (hn ▸ (seq_exists x.val).choose_spec.1 (n + 0))).elim
      have heq : W = proj ⁻¹' (pt '' tail x.val 0) \ (proj ⁻¹' (pt '' tail x.val 0) \ W) := by
        ext w
        refine ⟨fun hw ↦ ⟨?_, fun h ↦ h.2 hw⟩, fun ⟨_, h⟩ ↦ by by_contra hnw; exact h ⟨‹_›, hnw⟩⟩
        rcases hw with rfl | ⟨y, hy, hEq⟩
        · exact ⟨x.val, Or.inl rfl, rfl⟩
        · exact ⟨y, hy.1, hEq⟩
      rw [heq]
      exact hcl_tail.isClosed.sdiff hdiff_open
    exact ⟨W, ⟨hWcl, hWopen⟩, Or.inl rfl, hWsub⟩
  | leaf d r =>
    have hbase := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
      (inferInstance : ZeroDimensionalSpace H)
    obtain ⟨C, hCcl, hrC, hCU⟩ := hbase.exists_subset_of_mem_open
      (show r ∈ Space.leaf d ⁻¹' U from hzU) (hUo.1 d)
    exact ⟨Space.leaf d '' C, isClopen_leaf_image d hCcl, ⟨r, hrC, rfl⟩,
      image_subset_iff.mpr hCU⟩

instance : RegularSpace Space := by
  have hbase := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp zeroDimensional
  exact RegularSpace.of_hasBasis (fun z ↦ hbase.nhds_hasBasis)
    fun _ _ h ↦ h.1.isClosed

instance : T2Space Space := inferInstance

instance : LindelofSpace Space := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ Space.apex))
  obtain ⟨C, hc, hs, hm⟩ := (ho i).2.1 hi
  have hrem_cnt : (U i)ᶜ.Countable := by
    let : Countable C := hs.to_subtype
    have hunion : (U i)ᶜ ⊆ ⋃ x : C, fiberAt x.val := by
      intro z hz
      cases z with
      | apex => exact (hz hi).elim
      | branch y =>
        have hyC : y.val ∈ C := by by_contra h; exact hz (hm y.val h rfl)
        exact mem_iUnion.mpr ⟨⟨y.val, hyC⟩, rfl⟩
      | leaf d r =>
        have hdC : d.val ∈ C := by by_contra h; exact hz (hm d.val h rfl)
        exact mem_iUnion.mpr ⟨⟨d.val, hdC⟩, rfl⟩
    refine (countable_iUnion fun x : C ↦ ?_).mono hunion
    by_cases hxD : x.val ∈ D
    · refine (countable_range (Space.leaf ⟨x.val, hxD⟩)).mono fun z hz ↦ ?_
      cases z with
      | apex => exact (Option.some_ne_none _ hz.symm).elim
      | branch y => exact (y.property (Option.some.inj hz ▸ hxD)).elim
      | leaf d r =>
        have hd : d = ⟨x.val, hxD⟩ := Subtype.ext (Option.some.inj hz)
        exact ⟨r, by subst hd; rfl⟩
    · refine (countable_singleton (Space.branch ⟨x.val, hxD⟩)).mono fun z hz ↦ ?_
      cases z with
      | apex => exact (Option.some_ne_none _ hz.symm).elim
      | branch y =>
        have hy : y = ⟨x.val, hxD⟩ := Subtype.ext (Option.some.inj hz)
        exact by subst hy; rfl
      | leaf d r => exact (hxD (Option.some.inj hz ▸ d.property)).elim
  obtain ⟨J, hJ, hcov'⟩ := hrem_cnt.isLindelof.elim_countable_subcover U ho
    fun z _ ↦ hcov (mem_univ z)
  refine ⟨insert i J, hJ.insert i, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hz⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hcov' hz)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hzj⟩

instance : ParacompactSpace Space := paracompactSpace_of_regularSpace_of_lindelofSpace

/-- The countable dense union of all attached `RigidTreeLayer.X` copies. -/
private def leafSet : Set Space := ⋃ d : {x : Seg // x ∈ D}, range (Space.leaf d)

private theorem countable_leafSet : leafSet.Countable := by
  have hDcnt : D.Countable := (exists_countable_dense Seg).choose_spec.1
  let : Countable {x : Seg // x ∈ D} := hDcnt.to_subtype
  exact countable_iUnion fun d ↦ countable_range (Space.leaf d)

private theorem dense_leafSet : Dense leafSet := by
  intro z
  rw [mem_closure_iff]
  intro U hUo hzU
  cases z with
  | leaf d r => exact ⟨Space.leaf d r, hzU, mem_iUnion.mpr ⟨d, r, rfl⟩⟩
  | branch x =>
    have hDmem : D ∈ F x.val := Ultrafilter.mem_map.mpr
      (Eventually.of_forall (seq_exists x.val).choose_spec.1)
    obtain ⟨y, hyU, hyD⟩ := Filter.nonempty_of_mem (Filter.inter_mem (hUo.2.2 x hzU) hDmem)
    exact ⟨Space.leaf ⟨y, hyD⟩ (Classical.arbitrary H), hyU rfl,
      mem_iUnion.mpr ⟨⟨y, hyD⟩, Classical.arbitrary H, rfl⟩⟩
  | apex =>
    obtain ⟨C, hc, hs, hm⟩ := hUo.2.1 hzU
    have hne : (D \ C).Nonempty := by
      by_contra hemp
      have hsub : D ⊆ C := fun a ha ↦ by_contra fun haC ↦ hemp ⟨a, ha, haC⟩
      have hDdense : Dense D := (exists_countable_dense Seg).choose_spec.2
      have hCu : C = Set.univ := eq_univ_of_forall fun x ↦ closure_minimal hsub hc (hDdense x)
      have hunc : ¬(Set.univ : Set Seg).Countable := by
        intro hcnt
        have hle : #(Set.univ : Set Seg) ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr hcnt
        rw [mk_univ, mk_Icc_real zero_lt_one] at hle
        exact aleph0_lt_continuum.not_ge hle
      exact hunc (hCu ▸ hs)
    obtain ⟨y, hyD, hyC⟩ := hne
    exact ⟨Space.leaf ⟨y, hyD⟩ (Classical.arbitrary H), hm y hyC rfl,
      mem_iUnion.mpr ⟨⟨y, hyD⟩, Classical.arbitrary H, rfl⟩⟩

instance : SeparableSpace Space := ⟨⟨leafSet, countable_leafSet, dense_leafSet⟩⟩

private theorem closure_apex (A : Set Space) (ha : Space.apex ∉ A) :
    Space.apex ∈ closure A ↔ ¬(closure (pt ⁻¹' (proj '' A))).Countable := by
  constructor
  · intro h hcnt
    have hsub : A ⊆ proj ⁻¹' (pt '' closure (pt ⁻¹' (proj '' A))) := by
      intro z hz
      cases z with
      | apex => exact (ha hz).elim
      | branch y => exact ⟨y.val, subset_closure ⟨Space.branch y, hz, rfl⟩, rfl⟩
      | leaf d r => exact ⟨d.val, subset_closure ⟨Space.leaf d r, hz, rfl⟩, rfl⟩
    obtain ⟨w, _, hEq⟩ := closure_minimal hsub (isClosed_fiber_pts isClosed_closure hcnt) h
    exact Option.some_ne_none _ hEq
  · intro hunc
    by_contra hnot
    have ho : IsOpen (closure A)ᶜ := isClosed_closure.isOpen_compl
    obtain ⟨C, hc, hs, hm⟩ := ho.2.1 hnot
    refine hunc (hs.mono (closure_minimal (fun y hy ↦ ?_) hc))
    obtain ⟨z, hzA, hEq⟩ := hy
    by_contra hyC
    exact hm y hyC hEq (subset_closure hzA)

instance : CountablyTightSpace Space := by
  refine ⟨fun A z hz ↦ ?_⟩
  by_cases hmem : z ∈ A
  · exact ⟨{z}, singleton_subset_iff.mpr hmem, countable_singleton _, subset_closure rfl⟩
  cases z with
  | leaf d r =>
    refine ⟨A ∩ range (Space.leaf d), inter_subset_left,
      (countable_range (Space.leaf d)).mono inter_subset_right, ?_⟩
    rw [mem_closure_iff]
    intro U hUo hU
    obtain ⟨w, ⟨hwU, hwR⟩, hwA⟩ := mem_closure_iff.mp hz _
      (hUo.inter (isClopen_range_leaf d).isOpen) ⟨hU, r, rfl⟩
    exact ⟨w, hwU, hwA, hwR⟩
  | branch x =>
    let T : Set Space := proj ⁻¹' (pt '' tail x.val 0)
    have hTcnt : T.Countable := by
      have hsub : T ⊆ insert (Space.branch x) leafSet := by
        intro w hw
        obtain ⟨y, hy, hEq⟩ := hw
        cases w with
        | apex => exact (Option.some_ne_none _ hEq).elim
        | branch b =>
          have hby : y = b.val := Option.some.inj hEq
          subst hby
          rcases hy with hEq' | ⟨n, hn⟩
          · exact Or.inl (congrArg Space.branch (Subtype.ext hEq'))
          · exact (b.property (hn ▸ (seq_exists x.val).choose_spec.1 (n + 0))).elim
        | leaf d r => exact Or.inr (mem_iUnion.mpr ⟨d, r, rfl⟩)
      exact (countable_leafSet.insert _).mono hsub
    refine ⟨A ∩ T, inter_subset_left, hTcnt.mono inter_subset_right, ?_⟩
    rw [mem_closure_iff]
    intro U hUo hU
    obtain ⟨w, ⟨hwU, hwT⟩, hwA⟩ := mem_closure_iff.mp hz _
      (hUo.inter (isOpen_proj_tail x.val 0)) ⟨hU, x.val, Or.inl rfl, rfl⟩
    exact ⟨w, hwU, hwA, hwT⟩
  | apex =>
    obtain ⟨C, hCcnt, hCsub, hCdense⟩ := exists_countable_dense_subset (pt ⁻¹' (proj '' A))
    have hex : ∀ y : C, ∃ w ∈ A, proj w = pt y.val := fun y ↦ hCsub y.property
    choose f hfA hfproj using hex
    refine ⟨range f, range_subset_iff.mpr hfA, ?_, ?_⟩
    · let : Countable C := hCcnt.to_subtype
      exact countable_range f
    · have hnotmem : Space.apex ∉ range f := by
        rintro ⟨y, hy⟩
        have h1 : proj (f y) = pt y.val := hfproj y
        rw [hy] at h1
        exact Option.some_ne_none _ h1.symm
      rw [closure_apex (range f) hnotmem]
      intro hcnt
      refine (closure_apex A hmem).mp hz
        (hcnt.mono (closure_minimal (hCdense.trans ?_) isClosed_closure))
      refine closure_mono fun y hyC ↦ ⟨f ⟨y, hyC⟩, mem_range_self _, hfproj ⟨y, hyC⟩⟩

instance : AnticompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  have hpiK : (proj '' K).Finite :=
    AnticompactSpace.finite_of_isCompact _ (hK.image continuous_proj)
  have hsub : K ⊆ ⋃ y ∈ proj '' K, K ∩ proj ⁻¹' {y} :=
    fun z hz ↦ mem_iUnion₂.mpr ⟨proj z, ⟨z, hz, rfl⟩, hz, rfl⟩
  refine (hpiK.biUnion fun y _ ↦ ?_).subset hsub
  cases (show Option Seg from y) with
  | none =>
    refine (finite_singleton Space.apex).subset fun z ⟨_, hz⟩ ↦ ?_
    cases z with
    | apex => rfl
    | branch _ => exact (Option.some_ne_none _ hz).elim
    | leaf _ _ => exact (Option.some_ne_none _ hz).elim
  | some x =>
    by_cases hxD : x ∈ D
    · let d : {y : Seg // y ∈ D} := ⟨x, hxD⟩
      have hKcl : IsCompact (K ∩ range (Space.leaf d)) :=
        hK.inter_right (isClopen_range_leaf d).isClosed
      have hpre : IsCompact (Space.leaf d ⁻¹' K) := by
        have himg : Space.leaf d '' (Space.leaf d ⁻¹' K) = K ∩ range (Space.leaf d) := by
          ext z
          exact ⟨fun ⟨r, hrK, hrz⟩ ↦ ⟨hrz ▸ hrK, r, hrz⟩,
            fun ⟨hzK, r, hrz⟩ ↦ ⟨r, by change Space.leaf d r ∈ K; rwa [hrz], hrz⟩⟩
        exact (isOpenEmbedding_leaf d).isEmbedding.isCompact_iff.mpr (himg ▸ hKcl)
      have hfin : (Space.leaf d ⁻¹' K).Finite :=
        AnticompactSpace.finite_of_isCompact _ hpre
      refine (hfin.image (Space.leaf d)).subset fun z ⟨hzK, hz⟩ ↦ ?_
      cases z with
      | apex => exact (Option.some_ne_none _ hz.symm).elim
      | branch b => exact (b.property (Option.some.inj hz ▸ hxD)).elim
      | leaf d' r =>
        have hdd : d' = d := Subtype.ext (Option.some.inj hz)
        subst hdd
        exact ⟨r, hzK, rfl⟩
    · refine (finite_singleton (Space.branch ⟨x, hxD⟩)).subset fun z ⟨_, hz⟩ ↦ ?_
      cases z with
      | apex => exact (Option.some_ne_none _ hz.symm).elim
      | branch b => exact congrArg Space.branch (Subtype.ext (Option.some.inj hz))
      | leaf d' _ => exact (hxD (Option.some.inj hz ▸ d'.property)).elim

/-- `Space` is meagre (not of second category). -/
theorem meagre : IsMeagre (Set.univ : Set Space) := by
  have huniv : (Set.univ : Set Space) = leafSetᶜ ∪ ⋃ z ∈ leafSet, ({z} : Set Space) := by
    ext z; simp
  rw [huniv]
  refine IsMeagre.union ?_ (isMeagre_biUnion countable_leafSet fun z hz ↦ ?_)
  · have hopen : IsOpen leafSet := isOpen_iUnion fun d ↦ (isClopen_range_leaf d).isOpen
    have hnd : IsNowhereDense leafSetᶜ := by
      change interior (closure leafSetᶜ) = ∅
      rw [hopen.isClosed_compl.closure_eq, interior_compl, dense_leafSet.closure_eq, compl_univ]
    exact hnd.isMeagre
  · obtain ⟨d, r, rfl⟩ := mem_iUnion.mp hz
    have hmeag : IsMeagre ({r} : Set H) := RigidTreeLayer.meagre.mono (subset_univ _)
    have himg : IsMeagre (Space.leaf d '' ({r} : Set H)) :=
      (isOpenEmbedding_leaf d).isInducing.isMeagre_image hmeag
    simpa only [image_singleton] using himg

/-- `Space` is not completely normal (`branch '' univ` is a discrete subspace of size `𝔠`). -/
theorem not_completelyNormal : ¬CompletelyNormalSpace Space := by
  have hdisc : IsDiscrete (range Space.branch) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨x, rfl⟩
    refine ⟨proj ⁻¹' (pt '' tail x.val 0), isOpen_proj_tail x.val 0, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨⟨x.val, Or.inl rfl, rfl⟩, x, rfl⟩)⟩
    rintro _ ⟨⟨w, hw, hEq⟩, y, rfl⟩
    have hwy : w = y.val := Option.some.inj hEq
    subst hwy
    rcases hw with hEq' | ⟨n, hn⟩
    · exact congrArg Space.branch (Subtype.ext hEq')
    · exact (y.property (hn ▸ (seq_exists x.val).choose_spec.1 (n + 0))).elim
  have : DiscreteTopology (range Space.branch) := hdisc.to_subtype
  apply not_completelyNormalSpace_of_continuum_le_mk (s := range Space.branch)
  rw [mk_range_eq Space.branch branch_injective]
  have hDcnt : D.Countable := (exists_countable_dense Seg).choose_spec.1
  have hlt : #D < #(Set.univ : Set Seg) := by
    rw [mk_univ, mk_Icc_real zero_lt_one]
    exact (le_aleph0_iff_set_countable.mpr hDcnt).trans_lt aleph0_lt_continuum
  have hcard : #{x : Seg // x ∉ D} = #(Set.univ \ D : Set Seg) :=
    Cardinal.mk_congr
      { toFun := fun x ↦ ⟨x.val, trivial, x.property⟩
        invFun := fun x ↦ ⟨x.val, x.property.2⟩
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl }
  rw [hcard, mk_sdiff_eq_left infinite_univ hlt, mk_univ, mk_Icc_real zero_lt_one]

/-- `Space` is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := by
  intro hed
  let U₁ : Set Space := proj ⁻¹' (pt '' (Subtype.val ⁻¹' Ioo (0 : ℝ) (1 / 2) : Set Seg))
  let U₂ : Set Space := proj ⁻¹' (pt '' (Subtype.val ⁻¹' Ioo (1 / 2 : ℝ) 1 : Set Seg))
  have hopen : ∀ a b : ℝ, IsOpen (proj ⁻¹' (pt '' (Subtype.val ⁻¹' Ioo a b : Set Seg))) :=
    fun a b ↦ by
      rw [isOpen_iff]
      refine ⟨fun d ↦ ?_, fun ⟨_, _, h⟩ ↦ (Option.some_ne_none _ h).elim, fun x ⟨w, hw, hEq⟩ ↦ ?_⟩
      · by_cases hd : (d.val : ℝ) ∈ Ioo a b
        · have heq : Space.leaf d ⁻¹' (proj ⁻¹' (pt '' (Subtype.val ⁻¹' Ioo a b : Set Seg))) =
              Set.univ := by
            ext r; simp only [mem_preimage, mem_image, mem_univ, iff_true]
            exact ⟨d.val, hd, rfl⟩
          rw [heq]; exact isOpen_univ
        · have heq : Space.leaf d ⁻¹' (proj ⁻¹' (pt '' (Subtype.val ⁻¹' Ioo a b : Set Seg))) =
              ∅ := by
            ext r; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
              not_and]
            intro w hw hEq
            exact hd (Option.some.inj hEq ▸ hw)
          rw [heq]; exact isOpen_empty
      · have hwx : w = x.val := Option.some.inj hEq
        subst hwx
        have hnb : (Subtype.val ⁻¹' Ioo a b : Set Seg) ∈ 𝓝 x.val :=
          (isOpen_Ioo.preimage continuous_subtypeVal).mem_nhds hw
        refine Filter.mem_of_superset
          (Ultrafilter.mem_map.mpr (Nat.hyperfilter_le_atTop
            ((seq_exists x.val).choose_spec.2 hnb))) ?_
        intro y hy z hz
        exact ⟨y, hy, hz.symm⟩
  have hcl : ∀ a b : ℝ, 0 ≤ a → b ≤ 1 → a < b →
      Space.apex ∈ closure (proj ⁻¹' (pt '' (Subtype.val ⁻¹' Ioo a b : Set Seg))) := by
    intro a b ha hb hab
    have hna : Space.apex ∉ proj ⁻¹' (pt '' (Subtype.val ⁻¹' Ioo a b : Set Seg)) := by
      rintro ⟨_, _, h⟩; exact Option.some_ne_none _ h
    rw [closure_apex _ hna]
    intro hcnt
    have hIoo : (Ioo a b).Countable := by
      refine (hcnt.image Subtype.val).mono fun r hr ↦ ?_
      refine ⟨⟨r, ha.trans hr.1.le, hr.2.le.trans hb⟩, subset_closure ?_, rfl⟩
      by_cases hD : (⟨r, ha.trans hr.1.le, hr.2.le.trans hb⟩ : Seg) ∈ D
      · exact ⟨Space.leaf ⟨⟨r, _⟩, hD⟩ (Classical.arbitrary H), ⟨⟨r, _⟩, hr, rfl⟩, rfl⟩
      · exact ⟨Space.branch ⟨⟨r, _⟩, hD⟩, ⟨⟨r, _⟩, hr, rfl⟩, rfl⟩
    have hle : #(Ioo a b) ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr hIoo
    rw [mk_Ioo_real hab] at hle
    exact aleph0_lt_continuum.not_ge hle
  have hdisj : Disjoint U₁ U₂ := by
    rw [Set.disjoint_left]
    rintro z ⟨x, hx, hEq1⟩ ⟨y, hy, hEq2⟩
    have hxy : x = y := Option.some.inj (hEq1.trans hEq2.symm)
    subst hxy
    exact hx.2.not_ge hy.1.le
  exact Set.disjoint_left.mp
    (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hdisj
      (hopen 0 (1 / 2)) (hopen (1 / 2) 1))
    (hcl 0 (1 / 2) le_rfl (by norm_num) (by norm_num))
    (hcl (1 / 2) 1 (by norm_num) le_rfl (by norm_num))

/-- `Space` has cardinality `𝔠`. -/
theorem card : #Space = 𝔠 := by
  apply le_antisymm
  · let f : Space → Option (Seg × Option H)
      | .apex => none
      | .branch x => some (x.val, none)
      | .leaf d r => some (d.val, some r)
    have hf : Function.Injective f := by
      intro a b h
      cases a <;> cases b <;> simp only [f, reduceCtorEq, Option.some.injEq, Prod.mk.injEq] at h
      · rfl
      · exact congrArg Space.branch (Subtype.ext h.1)
      · exact (h.2).elim
      · exact (h.2).elim
      · exact congrArg₂ Space.leaf (Subtype.ext h.1) h.2
    refine (mk_le_of_injective hf).trans ?_
    rw [mk_option, mk_prod, mk_option, lift_id, lift_id, mk_Icc_real zero_lt_one]
    have hH : #H + 1 ≤ 𝔠 :=
      add_le_of_le aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum)
        (one_le_aleph0.trans aleph0_le_continuum)
    exact add_le_of_le aleph0_le_continuum
      (mul_le_of_le aleph0_le_continuum le_rfl hH) (one_le_aleph0.trans aleph0_le_continuum)
  · have hDcnt : D.Countable := (exists_countable_dense Seg).choose_spec.1
    have hlt : #D < #(Set.univ : Set Seg) := by
      rw [mk_univ, mk_Icc_real zero_lt_one]
      exact (le_aleph0_iff_set_countable.mpr hDcnt).trans_lt aleph0_lt_continuum
    have hcard : #{x : Seg // x ∉ D} = 𝔠 := by
      have h1 : #{x : Seg // x ∉ D} = #(Set.univ \ D : Set Seg) :=
        Cardinal.mk_congr
          { toFun := fun x ↦ ⟨x.val, trivial, x.property⟩
            invFun := fun x ↦ ⟨x.val, x.property.2⟩
            left_inv := fun _ ↦ rfl
            right_inv := fun _ ↦ rfl }
      rw [h1, mk_sdiff_eq_left infinite_univ hlt, mk_univ, mk_Icc_real zero_lt_one]
    exact hcard.symm.trans_le (mk_le_of_injective branch_injective)

end TopologyByExample.UltrafilterSequenceRigid
