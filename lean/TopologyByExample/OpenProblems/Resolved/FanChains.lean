/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.UnitInterval

/-!
# Points joined by a bounded number of small continua

Given a relation `r` on a space, two points are `n`-reachable from each other when some
preconnected union of `n` closed preconnected sets contains both, where any two points of one of
the `n` sets are related by `r`. In a compact Hausdorff space with `r` closed, the points
`n`-reachable from a given point form a closed set. In a path connected space on which `r` holds
locally, any two points are `n`-reachable for some `n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.FanChains

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The points `a` and `b` lie in a preconnected union of `n` closed preconnected sets, each of
which has all its pairs of points related by `r`. -/
def Reach (r : X → X → Prop) (n : ℕ) (a b : X) : Prop :=
  ∃ A : Fin n → Set X,
    (∀ i, IsClosed (A i) ∧ IsPreconnected (A i) ∧ ∀ x ∈ A i, ∀ y ∈ A i, r x y) ∧
    IsPreconnected (⋃ i, A i) ∧ a ∈ ⋃ i, A i ∧ b ∈ ⋃ i, A i

variable {r : X → X → Prop} {s : Y → Y → Prop} {n m : ℕ} {a b c : X}

theorem Reach.symm (h : Reach r n a b) : Reach r n b a := by
  obtain ⟨A, h1, h2, h3, h4⟩ := h
  exact ⟨A, h1, h2, h4, h3⟩

omit [TopologicalSpace X] in
theorem iUnion_append (A : Fin n → Set X) (B : Fin m → Set X) :
    ⋃ i, Fin.append A B i = (⋃ i, A i) ∪ ⋃ i, B i := by
  ext x
  simp only [mem_iUnion, mem_union]
  constructor
  · rintro ⟨i, hi⟩
    induction i using Fin.addCases with
    | left i => exact .inl ⟨i, by simpa only [Fin.append_left] using hi⟩
    | right i => exact .inr ⟨i, by simpa only [Fin.append_right] using hi⟩
  · rintro (⟨i, hi⟩ | ⟨i, hi⟩)
    · exact ⟨Fin.castAdd m i, by simpa only [Fin.append_left] using hi⟩
    · exact ⟨Fin.natAdd n i, by simpa only [Fin.append_right] using hi⟩

theorem Reach.trans (h : Reach r n a b) (h' : Reach r m b c) : Reach r (n + m) a c := by
  obtain ⟨A, h1, h2, h3, h4⟩ := h
  obtain ⟨B, k1, k2, k3, k4⟩ := h'
  refine ⟨Fin.append A B, fun i ↦ ?_, ?_, ?_, ?_⟩
  · induction i using Fin.addCases with
    | left i => simpa only [Fin.append_left] using h1 i
    | right i => simpa only [Fin.append_right] using k1 i
  · rw [iUnion_append]
    exact IsPreconnected.union b h4 k3 h2 k2
  · rw [iUnion_append]
    exact .inl h3
  · rw [iUnion_append]
    exact .inr k4

theorem Reach.mono (h : Reach r n a b) (hnm : n ≤ m) : Reach r m a b := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hnm
  obtain ⟨A, h1, h2, h3, h4⟩ := h
  have hU : ⋃ i, Fin.append A (fun _ : Fin k ↦ (∅ : Set X)) i = ⋃ i, A i := by
    rw [iUnion_append]
    simp only [iUnion_empty, union_empty]
  refine ⟨Fin.append A fun _ ↦ ∅, fun i ↦ ?_, ?_, ?_, ?_⟩
  · induction i using Fin.addCases with
    | left i => simpa only [Fin.append_left] using h1 i
    | right i =>
      rw [Fin.append_right]
      exact ⟨isClosed_empty, isPreconnected_empty, fun _ hx ↦ (notMem_empty _ hx).elim⟩
  all_goals rwa [hU]

/-- One small closed preconnected set joins its points. -/
theorem reach_one {A : Set X} (hc : IsClosed A) (hp : IsPreconnected A)
    (hr : ∀ x ∈ A, ∀ y ∈ A, r x y) (ha : a ∈ A) (hb : b ∈ A) : Reach r 1 a b := by
  have hU : ⋃ _ : Fin 1, A = A := iUnion_const A
  refine ⟨fun _ ↦ A, fun _ ↦ ⟨hc, hp, hr⟩, ?_, ?_, ?_⟩
  all_goals rwa [hU]

/-- Reachability is carried forward by continuous maps that respect the relations. -/
theorem Reach.map [CompactSpace X] [T2Space Y] {f : X → Y} (hf : Continuous f)
    (hrs : ∀ x y, r x y → s (f x) (f y)) (h : Reach r n a b) : Reach s n (f a) (f b) := by
  obtain ⟨A, h1, h2, h3, h4⟩ := h
  have hU : ⋃ i, f '' A i = f '' ⋃ i, A i := image_iUnion.symm
  refine ⟨fun i ↦ f '' A i, fun i ↦ ⟨((h1 i).1.isCompact.image hf).isClosed,
    (h1 i).2.1.image f hf.continuousOn, ?_⟩, ?_, ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact hrs x y ((h1 i).2.2 x hx y hy)
  · rw [hU]
    exact h2.image f hf.continuousOn
  · rw [hU]
    exact mem_image_of_mem f h3
  · rw [hU]
    exact mem_image_of_mem f h4

/-- Reachability pulls back along an embedding of a continuum into a space in which any two
subcontinua have a preconnected intersection. -/
theorem Reach.comap [CompactSpace X] [ConnectedSpace X] [CompactSpace Y]
    (hu : ∀ A B : Set Y, IsCompact A ∧ IsConnected A → IsCompact B ∧ IsConnected B →
      IsPreconnected (A ∩ B)) {f : X → Y} (hf : IsEmbedding f)
    (hrs : ∀ x y, s (f x) (f y) → r x y) (h : Reach s n (f a) (f b)) : Reach r n a b := by
  obtain ⟨A, h1, h2, h3, h4⟩ := h
  have hrange : IsCompact (range f) ∧ IsConnected (range f) :=
    ⟨isCompact_range hf.continuous, isConnected_range hf.continuous⟩
  have key {B : Set Y} (hc : IsClosed B) (hp : IsPreconnected B) : IsPreconnected (f ⁻¹' B) := by
    rw [← hf.isInducing.isPreconnected_image, image_preimage_eq_inter_range]
    rcases B.eq_empty_or_nonempty with rfl | hB
    · rw [empty_inter]
      exact isPreconnected_empty
    · exact hu B _ ⟨hc.isCompact, hB, hp⟩ hrange
  have hU : ⋃ i, f ⁻¹' A i = f ⁻¹' ⋃ i, A i := preimage_iUnion.symm
  refine ⟨fun i ↦ f ⁻¹' A i, fun i ↦ ⟨(h1 i).1.preimage hf.continuous, key (h1 i).1 (h1 i).2.1,
    fun x hx y hy ↦ hrs x y ((h1 i).2.2 _ hx _ hy)⟩, ?_, ?_, ?_⟩
  · rw [hU]
    exact key (isClosed_iUnion_of_finite fun i ↦ (h1 i).1) h2
  · rw [hU]
    exact h3
  · rw [hU]
    exact h4

/-- In a path connected space on which `r` holds locally, any two points are reachable from each
other. -/
theorem exists_reach [PathConnectedSpace X] [T2Space X]
    (hr : ∀ x, ∃ W ∈ 𝓝 x, ∀ y ∈ W, ∀ z ∈ W, r y z) (a b : X) : ∃ n, Reach r n a b := by
  obtain ⟨γ⟩ := PathConnectedSpace.joined a b
  choose W hW hWr using hr
  obtain ⟨t, ht0, htm, ⟨N, hN⟩, ht⟩ := exists_monotone_Icc_subset_open_cover_unitInterval
    (c := fun x ↦ γ ⁻¹' interior (W x)) (fun x ↦ isOpen_interior.preimage γ.continuous)
    (fun x _ ↦ mem_iUnion.mpr ⟨γ x, mem_interior_iff_mem_nhds.mpr (hW _)⟩)
  have key (k : ℕ) : Reach r (k + 1) a (γ (t k)) := by
    induction k with
    | zero =>
      rw [ht0, γ.source]
      refine reach_one isClosed_singleton isPreconnected_singleton ?_ rfl rfl
      rintro x rfl y rfl
      exact hWr _ _ (mem_of_mem_nhds (hW _)) _ (mem_of_mem_nhds (hW _))
    | succ k ih =>
      refine ih.trans (reach_one (A := γ '' Icc (t k) (t (k + 1)))
        (isCompact_Icc.image γ.continuous).isClosed
        (isPreconnected_Icc.image γ γ.continuous.continuousOn) ?_
        (mem_image_of_mem γ ⟨le_rfl, htm k.le_succ⟩) (mem_image_of_mem γ ⟨htm k.le_succ, le_rfl⟩))
      obtain ⟨x, hx⟩ := ht k
      rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩
      exact hWr x _ (interior_subset (hx hy)) _ (interior_subset (hx hz))
  refine ⟨N + 1, ?_⟩
  have h := key N
  rwa [hN N le_rfl, γ.target] at h

section Limits

variable {ι : Type*} (F : Ultrafilter ι)

/-- The limit of a family of sets along an ultrafilter. -/
def limitSet (B : ι → Set X) : Set X :=
  {z | ∀ W ∈ 𝓝 z, ∀ᶠ i in F, (B i ∩ W).Nonempty}

theorem isClosed_limitSet (B : ι → Set X) : IsClosed (limitSet F B) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  simp only [limitSet, mem_compl_iff, mem_ofPred_eq, not_forall] at hz
  obtain ⟨W, hW, h⟩ := hz
  obtain ⟨V, hVW, hV, hzV⟩ := mem_nhds_iff.mp hW
  refine mem_of_superset (hV.mem_nhds hzV) fun y hy hy' ↦ h ?_
  exact (hy' V (hV.mem_nhds hy)).mono fun i ↦ Nonempty.mono (inter_subset_inter_right _ hVW)

theorem isPreconnected_limitSet [CompactSpace X] [NormalSpace X] {B : ι → Set X}
    (hB : ∀ i, IsPreconnected (B i)) : IsPreconnected (limitSet F B) := by
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_limitSet F B)]
  intro a b ha hb hab hdisj
  obtain ⟨u, v, hu, hv, hau, hbv, huv⟩ := normal_separation ha hb hdisj
  have hev : ∀ᶠ i in F, B i ⊆ u ∪ v := by
    by_contra h
    have h' : ∀ᶠ i in F, ¬ B i ⊆ u ∪ v := Ultrafilter.eventually_not.mpr h
    have hex (i : ι) : ∃ z, ¬ B i ⊆ u ∪ v → z ∈ B i ∧ z ∉ u ∪ v := by
      by_cases hi : B i ⊆ u ∪ v
      · obtain ⟨j, hj⟩ := h'.exists
        obtain ⟨z, -, -⟩ := not_subset.mp hj
        exact ⟨z, fun h ↦ (h hi).elim⟩
      · obtain ⟨z, hz⟩ := not_subset.mp hi
        exact ⟨z, fun _ ↦ hz⟩
    choose z hz using hex
    obtain ⟨w, -, hw⟩ := isCompact_univ.ultrafilter_le_nhds (F.map z) (by simp)
    have hw' : Tendsto z F (𝓝 w) := hw
    have hwL : w ∈ limitSet F B := fun W hW ↦ by
      filter_upwards [hw' hW, h'] with i hi hi'
      exact ⟨z i, (hz i hi').1, hi⟩
    have hwuv : w ∈ u ∪ v := union_subset_union hau hbv (hab hwL)
    have h2 : ∀ᶠ i in F, z i ∈ u ∪ v := hw' ((hu.union hv).mem_nhds hwuv)
    obtain ⟨i, hi, hi'⟩ := (h2.and h').exists
    exact (hz i hi').2 hi
  have hor : ∀ᶠ i in F, B i ⊆ u ∨ B i ⊆ v := hev.mono fun i hi ↦
    (hB i).subset_or_subset hu hv huv hi
  have aux {u v a b : Set X} (hv : IsOpen v) (huv : Disjoint u v) (hbv : b ⊆ v)
      (hab : limitSet F B ⊆ a ∪ b) (h : ∀ᶠ i in F, B i ⊆ u) : limitSet F B ⊆ a := by
    intro z hz
    refine (hab hz).resolve_right fun hzb ↦ ?_
    obtain ⟨i, ⟨x, hx, hxv⟩, hi⟩ := ((hz v (hv.mem_nhds (hbv hzb))).and h).exists
    exact disjoint_left.mp huv (hi hx) hxv
  rcases Ultrafilter.eventually_or.mp hor with h | h
  · exact .inl (aux hv huv hbv hab h)
  · exact .inr (aux hu huv.symm hau (by rwa [union_comm]) h)

theorem limitSet_iUnion {κ : Type*} [Finite κ] (B : ι → κ → Set X) :
    limitSet F (fun i ↦ ⋃ k, B i k) = ⋃ k, limitSet F fun i ↦ B i k := by
  ext z
  simp only [mem_iUnion]
  constructor
  · intro hz
    by_contra! h
    have h' (k : κ) : ∃ W ∈ 𝓝 z, ∀ᶠ i in F, ¬ (B i k ∩ W).Nonempty := by
      have h1 := h k
      simp only [limitSet, mem_ofPred_eq, not_forall] at h1
      obtain ⟨W, hW, h2⟩ := h1
      exact ⟨W, hW, Ultrafilter.eventually_not.mpr h2⟩
    choose W hW hWe using h'
    obtain ⟨i, ⟨x, hx, hxW⟩, hi⟩ :=
      ((hz (⋂ k, W k) (iInter_mem.mpr hW)).and (eventually_all.mpr hWe)).exists
    obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    exact hi k ⟨x, hk, mem_iInter.mp hxW k⟩
  · rintro ⟨k, hk⟩ W hW
    exact (hk W hW).mono fun i ↦ Nonempty.mono
      (inter_subset_inter_left _ (subset_iUnion (B i) k))

end Limits

/-- The points reachable from `a` in `n` steps of a closed relation form a closed set. -/
theorem isClosed_reach [CompactSpace X] [T2Space X]
    (hr : IsClosed {p : X × X | r p.1 p.2}) (n : ℕ) (a : X) : IsClosed {x | Reach r n a x} := by
  rw [isClosed_iff_ultrafilter]
  intro x F hFx hF
  have hA (y : X) : ∃ A : Fin n → Set X, Reach r n a y →
      (∀ i, IsClosed (A i) ∧ IsPreconnected (A i) ∧ ∀ x ∈ A i, ∀ y ∈ A i, r x y) ∧
      IsPreconnected (⋃ i, A i) ∧ a ∈ ⋃ i, A i ∧ y ∈ ⋃ i, A i := by
    by_cases h : Reach r n a y
    · obtain ⟨A, hA⟩ := h
      exact ⟨A, fun _ ↦ hA⟩
    · exact ⟨fun _ ↦ ∅, fun h' ↦ (h h').elim⟩
  choose A hA using hA
  classical
  let B (y : X) (i : Fin n) : Set X := if Reach r n a y then A y i else ∅
  have hBA {y : X} (h : Reach r n a y) : B y = A y := by
    funext i
    simp only [B, h, ite_true]
  have hB (y : X) (i : Fin n) : IsPreconnected (B y i) := by
    by_cases h : Reach r n a y
    · rw [hBA h]
      exact ((hA y h).1 i).2.1
    · simp only [B, h, ite_false]
      exact isPreconnected_empty
  have hBU (y : X) : IsPreconnected (⋃ i, B y i) := by
    by_cases h : Reach r n a y
    · rw [hBA h]
      exact (hA y h).2.1
    · simp only [B, h, ite_false, iUnion_empty]
      exact isPreconnected_empty
  have hF' : ∀ᶠ y in F, Reach r n a y := hF
  refine ⟨fun i ↦ limitSet F fun y ↦ B y i, fun i ↦ ⟨isClosed_limitSet F _,
    isPreconnected_limitSet F fun y ↦ hB y i, fun y hy z hz ↦ ?_⟩, ?_, ?_, ?_⟩
  · have hmem : (y, z) ∈ closure {p : X × X | r p.1 p.2} := by
      rw [mem_closure_iff_nhds]
      intro W hW
      obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp hW
      obtain ⟨w, ⟨⟨u, hu, huU⟩, v, hv, hvV⟩, hw⟩ := (((hy U hU).and (hz V hV)).and hF').exists
      replace hu : u ∈ B w i := hu
      replace hv : v ∈ B w i := hv
      rw [hBA hw] at hu hv
      exact ⟨(u, v), hUV ⟨huU, hvV⟩, ((hA w hw).1 i).2.2 u hu v hv⟩
    rwa [hr.closure_eq] at hmem
  · rw [← limitSet_iUnion]
    exact isPreconnected_limitSet F hBU
  · rw [← limitSet_iUnion]
    intro W hW
    filter_upwards [hF'] with y hy
    rw [hBA hy]
    exact ⟨a, (hA y hy).2.2.1, mem_of_mem_nhds hW⟩
  · rw [← limitSet_iUnion]
    intro W hW
    filter_upwards [hF', hFx hW] with y hy hyW
    rw [hBA hy]
    exact ⟨y, (hA y hy).2.2.2, hyW⟩

end TopologyByExample.FanChains
