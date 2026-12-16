/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Basic
public import TopologyByExample.Spaces.KannanConvergence
public import TopologyByExample.Theorems.SparseTwin042

/-!
# `TopologyByExample.Spaces.KannanPropagation`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.KannanClosure
section _Consolidated_001

/-!
# Propagation between adjacent layers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

private theorem next {i : ℤ} {A : Set Node} (ha : TreeOpen i A) {x : Node} (hx : x ∈ A) :
    ∃ d, d :: x ∈ A := (ha _ hx).exists

private theorem both_levels {i : ℤ} {A : Set Node} (ha : TreeOpen i A) (h : A.Nonempty)
    (s : Bool) : ∃ y ∈ A, y ≠ [] ∧ y.length % 2 = if s then 0 else 1 := by
  obtain ⟨x, hx⟩ := h
  obtain ⟨d, hd⟩ := next ha hx
  obtain ⟨e, he⟩ := next ha hd
  by_cases hp : (d :: x).length % 2 = if s then 0 else 1
  · exact ⟨_, hd, by simp, hp⟩
  refine ⟨_, he, by simp, ?_⟩
  simp only [List.length_cons] at hp ⊢
  cases s <;> simp at hp ⊢ <;> omega

private theorem many_in_row {i : ℤ} {A : Set Node} (ha : TreeOpen i A)
    {y : Node} (hy : y ∈ A) (m : ℕ) :
    ∃ n > m, {b : Branch | (n, b) :: y ∈ A}.Infinite := by
  by_contra! hn
  have hu := ha y hy
  apply Filter.nonempty_of_mem (inter_mem hu (show {d | d :: y ∉ A} ∈ (u i y : Filter D) from
    u_le i y (mem_bind.mpr ⟨Ioi m, Ioi_mem_atTop _, fun n h ↦
      mem_map.mpr (mem_cofinite.mpr ?_)⟩))) |>.elim
  · exact fun _ h ↦ h.2 h.1
  simpa only [preimage, mem_ofPred_eq, compl_ofPred, not_not] using
    (hn n h).preimage (f := fun a : Aux ↦ ((0 : Fin 3), a))
      (Function.Injective.injOn fun _ _ he ↦ congrArg Prod.snd he)

/-- The closure in either adjacent even layer escapes any one prescribed point. -/
theorem hit_even {i j : ℤ} (hi : i % 2 = 1) (hj : j = i + 1 ∨ j = i - 1)
    {A : Set Node} (ha : TreeOpen i A) (h : A.Nonempty) (t : Space) :
    ∃ x, pt j x ≠ t ∧ pt j x ∈ closure (pt i '' A) := by
  obtain ⟨s, hs⟩ : ∃ s, adj j s = i := by
    rcases hj with rfl | rfl
    · exact ⟨true, by simp [adj]⟩
    exact ⟨false, by simp [adj]⟩
  let bound : Space → ℕ
    | pt _ z => (port s z).2
    | _ => 0
  obtain ⟨y, hy, hn, hp⟩ := both_levels ha h s
  obtain ⟨n, hlt, hI⟩ := many_in_row ha hy (bound t)
  obtain ⟨x, hx, he⟩ := reach s y n hn hp
  refine ⟨x, fun ht ↦ hlt.ne ?_, mem_closure_iff.mpr ?_⟩
  · rw [← ht]
    exact congrArg Prod.snd he
  intro U ho hu
  have hj' : j % 2 = 0 := by omega
  have hf := (open_iff.mp ho).bridge j hj' x hx hu s
  rw [he, hs] at hf
  obtain ⟨b, hb, hb'⟩ := (hI.sdiff (mem_cofinite.mp hf)).nonempty
  exact ⟨_, (not_not.mp hb') _ (List.suffix_refl _), _, hb, rfl⟩

/-- Any neighbourhood at an even node meets both adjacent layers. -/
theorem hit_odd {i j : ℤ} (hi : i % 2 = 0) (hj : j = i + 1 ∨ j = i - 1)
    (x : Node) : pt i x ∈ closure (layer j) := by
  obtain ⟨s, hs⟩ : ∃ s, adj i s = j := by
    rcases hj with rfl | rfl
    · exact ⟨false, rfl⟩
    exact ⟨true, rfl⟩
  apply mem_closure_iff.mpr
  intro U ho hu
  obtain ⟨d, hd⟩ := ((open_iff.mp ho).tree _ _ hu).exists
  obtain ⟨b, hb⟩ := ((open_iff.mp ho).bridge i hi _ (by simp) hd s).exists
  exact ⟨_, hb _ (List.suffix_refl _), in_layer.mpr hs.symm⟩

/-- If an open set hits a layer its closure hits either neighbour. -/
theorem propagate {i j : ℤ} (hj : j = i + 1 ∨ j = i - 1) {U : Set Space} (ho : IsOpen U)
    (h : ∃ x, pt i x ∈ U) : ∃ y, pt j y ∈ closure U := by
  by_cases hi : i % 2 = 1
  · have ha : TreeOpen i (pt i ⁻¹' U) := fun x hx ↦ (open_iff.mp ho).tree _ _ hx
    obtain ⟨x, _, hx⟩ := hit_even hi hj ha h bot
    exact ⟨x, closure_mono (image_preimage_subset _ _) hx⟩
  obtain ⟨x, hx⟩ := h
  obtain ⟨_, hu, y, rfl⟩ := mem_closure_iff.mp (hit_odd (by omega) hj x) U ho hx
  exact ⟨y, subset_closure hu⟩

end TopologyByExample.Kannan

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.KannanPropagation
section _Consolidated_002

/-!
# Propagation of constant values and moved points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

variable {f : Space → Space} {i j : ℤ} {t : Space}

/-- A layer contains a nonempty tree-open set on which a map is constant. -/
def Patch (f : Space → Space) (i : ℤ) (t : Space) :=
  ∃ A : Set Node, TreeOpen i A ∧ A.Nonempty ∧ ∀ x ∈ A, f (pt i x) = t

private theorem one_layer (hf : Continuous f) {V : Set Space} (hv : IsOpen V)
    (hsub : ∀ z ∈ V, f z ≠ z) (him : ∀ z, pt i z ∈ V → f (pt i z) ∈ layer j)
    {z : Node} (hz : pt i z ∈ V) : Patch f i (f (pt i z)) := by
  obtain ⟨y, hy⟩ := him z hz
  rw [← hy]
  refine ⟨{w | pt i w ∈ V ∧ f (pt i w) = pt j y}, ?_, ⟨z, hz, hy.symm⟩,
    fun _ hw ↦ hw.2⟩
  rintro w ⟨hw, he⟩
  have hl := (open_iff.mp hv).tree i w hw
  exact hl.and (constant_children hf he (fun e ↦ hsub _ hw (he.trans e.symm))
    (hl.mono fun _ h' ↦ him _ h'))

private theorem even_image {z : Space} (h : ∀ k : ℤ, k % 2 = 1 → z ∉ layer k)
    (hj : j % 2 = 0) (hb : z ∈ block (fun k ↦ j - 1 ≤ k ∧ k ≤ j + 1) False False) :
    z ∈ layer j := by
  cases z with
  | top | bot => exact False.elim hb
  | pt k y =>
    change j - 1 ≤ k ∧ k ≤ j + 1 at hb
    apply in_layer.mpr
    by_contra hl
    exact h k (by omega) (mem_range_self y)

/-- Any open set of moved points in a layer contains a patch of constancy. -/
theorem moved_patch (hf : Continuous f) {V : Set Space} (hv : IsOpen V)
    (hsub : ∀ z ∈ V, f z ≠ z) (h : ∃ x, pt i x ∈ V) :
    ∃ x, pt i x ∈ V ∧ Patch f i (f (pt i x)) := by
  classical
  by_cases hodd : ∃ (z : Node) (k : ℤ), pt i z ∈ V ∧ k % 2 = 1 ∧ f (pt i z) ∈ layer k
  · obtain ⟨z, k, hz, hk, hm⟩ := hodd
    exact ⟨z, hz, one_layer hf (hv.inter ((odd_open hk).preimage hf))
      (fun _ h' ↦ hsub _ h'.1) (j := k) (fun _ h' ↦ h'.2) ⟨hz, hm⟩⟩
  by_cases hfin : ∃ (z : Node) (k : ℤ) (y : Node), pt i z ∈ V ∧ f (pt i z) = pt k y
  · obtain ⟨z, k, y, hz, he⟩ := hfin
    have hk : k % 2 = 0 := by
      by_contra hn
      exact hodd ⟨z, k, hz, by omega, y, he.symm⟩
    refine ⟨z, hz, one_layer hf (hv.inter ((band_open hk).preimage hf))
      (fun _ h' ↦ hsub _ h'.1) (j := k) ?_ ⟨hz, ?_⟩⟩
    · exact fun a ha ↦ even_image (fun l hl hm ↦ hodd ⟨a, l, ha.1, hl, hm⟩) hk ha.2
    rw [mem_preimage, he]
    exact ⟨by omega, by omega⟩
  push Not at hfin
  obtain ⟨x, hx⟩ := h
  have ends (w : Node) (hw : pt i w ∈ V) : f (pt i w) = top ∨ f (pt i w) = bot := by
    cases he : f (pt i w) with
    | pt k y => exact (hfin w k y hw he).elim
    | top => exact .inl rfl
    | bot => exact .inr rfl
  obtain ⟨b, hn, hb⟩ : ∃ b : Space, f (pt i x) ≠ b ∧
      ∀ w, pt i w ∈ V → f (pt i w) ≠ b → f (pt i w) = f (pt i x) := by
    rcases ends x hx with h | h
    · exact ⟨bot, by rw [h]; simp, fun w hw hn ↦ ((ends w hw).resolve_right hn).trans h.symm⟩
    exact ⟨top, by rw [h]; simp, fun w hw hn ↦ ((ends w hw).resolve_left hn).trans h.symm⟩
  let W := V ∩ f ⁻¹' {b}ᶜ
  have hw : IsOpen W := hv.inter (isClosed_singleton.isOpen_compl.preimage hf)
  exact ⟨x, hx, pt i ⁻¹' W, fun _ h' ↦ (open_iff.mp hw).tree _ _ h',
    ⟨x, hx, hn⟩, fun w h' ↦ hb w h'.1 h'.2⟩

/-- The image of a patch closure has the same constant value. -/
theorem Patch.neighbour (hf : Continuous f) (hi : i % 2 = 1)
    (hj : j = i + 1 ∨ j = i - 1) (h : Patch f i t) :
    ∃ x, pt j x ≠ t ∧ f (pt j x) = t := by
  obtain ⟨A, ha, hn, hh⟩ := h
  obtain ⟨x, hx, hc⟩ := hit_even hi hj ha hn t
  refine ⟨_, hx, (closure_minimal ?_ (isClosed_singleton.preimage hf)) hc⟩
  rintro _ ⟨y, hy, rfl⟩
  exact hh y hy

/-- All layers intersect any open set that can propagate from one odd layer
to either even neighbour, provided it intersects at least one layer. -/
theorem all_layers {U : Set Space} (ho : IsOpen U) (h : ∃ x, pt i x ∈ U)
    (step : ∀ k : ℤ, k % 2 = 1 → (∃ x, pt k x ∈ U) → ∀ l : ℤ, l = k + 1 ∨ l = k - 1 →
      ∃ y, pt l y ∈ U) (j : ℤ) : ∃ y, pt j y ∈ U := by
  have aux (k : ℤ) (hk : ∃ x, pt k x ∈ U) (l : ℤ) (hl : l = k + 1 ∨ l = k - 1) :
      ∃ y, pt l y ∈ U := by
    by_cases he : k % 2 = 1
    · exact step k he hk l hl
    obtain ⟨x, hx⟩ := hk
    obtain ⟨_, hy, y, rfl⟩ := mem_closure_iff.mp (hit_odd (by omega) hl x) _ ho hx
    exact ⟨y, hy⟩
  refine Int.inductionOn' j i h ?_ ?_
  · intro k _ ih; exact aux _ ih _ (.inl rfl)
  · intro k _ ih; exact aux _ ih _ (.inr rfl)

theorem ends {U : Set Space} (h : ∀ i : ℤ, ∃ x, pt i x ∈ U) :
    top ∈ closure U ∧ bot ∈ closure U := by
  constructor
  · apply mem_closure_iff.mpr
    intro V hv ht
    obtain ⟨i, hi⟩ := ((open_iff.mp hv).upper ht).exists
    obtain ⟨x, hx⟩ := h i
    exact ⟨_, hi x, hx⟩
  apply mem_closure_iff.mpr
  intro V hv ht
  obtain ⟨i, hi⟩ := ((open_iff.mp hv).lower ht).exists
  obtain ⟨x, hx⟩ := h i
  exact ⟨_, hi x, hx⟩


private theorem ends_moved (hf : Continuous f) {x : Node} (hx : f (pt i x) ≠ pt i x) :
    f top = f (pt i x) ∧ f bot = f (pt i x) := by
  have aux (a : Space) (ha : a = top ∨ a = bot) : f a = f (pt i x) := by
    by_contra hn
    obtain ⟨S, T, hs, ht, hfa, hft, hd⟩ := t2_separation hn
    let V := f ⁻¹' T ∩ {z | f z ≠ z}
    have hv : IsOpen V := (ht.preimage hf).inter (isOpen_ne_fun hf continuous_id)
    have h : ∀ k : ℤ, ∃ y, pt k y ∈ V := by
      refine all_layers hv ⟨x, hft, hx⟩ ?_
      intro k hk hm j hj
      obtain ⟨z, hz, hp⟩ := moved_patch hf hv (fun _ h ↦ h.2) hm
      obtain ⟨w, hw, he⟩ := hp.neighbour hf hk hj
      refine ⟨w, ?_, fun e ↦ hw (e.symm.trans he)⟩
      change f (pt j w) ∈ T
      rw [he]
      exact hz.1
    have hc : a ∈ closure V := ha.elim (fun e ↦ e.symm ▸ (ends h).1)
      (fun e ↦ e.symm ▸ (ends h).2)
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hc _ (hs.preimage hf) hfa
    exact disjoint_left.mp hd hz hz'.1
  exact ⟨aux _ (.inl rfl), aux _ (.inr rfl)⟩

/-- Every continuous self-map is constant or the identity. -/
theorem rigid (f : Space → Space) (hf : Continuous f) :
    f = id ∨ ∃ t, ∀ z, f z = t := by
  by_cases he : f = id
  · exact .inl he
  have hm : {z | f z ≠ z}.Nonempty := by
    by_contra hn
    exact he (funext fun z ↦ by_contra fun hz ↦ hn ⟨z, hz⟩)
  obtain ⟨i, _, x, hx⟩ := odd_meets (isOpen_ne_fun hf continuous_id) hm
  obtain ⟨ht, hb⟩ := ends_moved hf hx
  let t := f (pt i x)
  refine .inr ⟨t, fun z ↦ ?_⟩
  by_contra hn
  let U := f ⁻¹' {t}ᶜ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl.preimage hf
  have fixed : closure U ⊆ {a | f a = a} := by
    refine closure_minimal ?_ (isClosed_eq hf continuous_id)
    rintro (a | a | ⟨k, y⟩) ha
    · exact (ha hb).elim
    · exact (ha ht).elim
    change f (pt k y) = pt k y
    by_contra h
    exact ha ((ends_moved hf h).1.symm.trans ht)
  obtain ⟨k, _, hk⟩ := odd_meets hu ⟨z, hn⟩
  have hall : ∀ j : ℤ, ∃ y, pt j y ∈ U := by
    refine all_layers hu hk ?_
    intro l hl hm j hj
    have ha : TreeOpen l (pt l ⁻¹' U) := fun _ h ↦ (open_iff.mp hu).tree _ _ h
    obtain ⟨w, hw, hc⟩ := hit_even hl hj ha hm t
    have he : f (pt j w) = pt j w := fixed (closure_mono (image_preimage_subset _ _) hc)
    exact ⟨w, fun e ↦ hw (he.symm.trans e)⟩
  have he : f top = top := fixed (ends hall).1
  have he' : f bot = bot := fixed (ends hall).2
  exact Space.noConfusion (he.symm.trans (ht.trans (hb.symm.trans he')))

instance : CountableEndomorphisms Space := by
  let g : Option Space → C(Space, Space)
    | none => ContinuousMap.id _
    | some t => ContinuousMap.const _ t
  have hs : Function.Surjective g := by
    intro f
    rcases rigid f f.continuous with h | ⟨t, h⟩
    · exact ⟨none, ContinuousMap.ext fun x ↦ (congrFun h x).symm⟩
    exact ⟨some t, ContinuousMap.ext fun x ↦ (h x).symm⟩
  exact ⟨hs.countable⟩

theorem infinite_space : ¬Finite Space := fun h ↦ Infinite.not_finite h

end TopologyByExample.Kannan

end
end _Consolidated_002
