/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DendroidHulls
import Mathlib.Tactic

/-!
# Arcs which are mapped to arcs of a dendroid

Let `f` be a map to a dendroid which maps every arc to an arc or a point. If the ends of an arc are
mapped to two end points, then the image is the hull of these. So for two arcs with a common first
point and with last points over different end points, the second arc branches off the first at a
point over the branch point of the hulls.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Dendroids

/-! ### Branch points -/

section Branch

variable {Y : Type} [TopologicalSpace Y] (hY : IsDendroid Y) {p e e' y w : Y}

include hY

public theorem le_branch (hy : y ∈ hull p e) (hye : y ∈ hull e e') (h : w ∈ hull p e)
    (h' : w ∈ hull p e') : w ∈ hull p y := by
  rcases total hY h hy with h1 | ⟨h1, -⟩
  · exact h1
  · rcases triangle hY (b := w) hye with h2 | h2
    · rw [eq_of_mem hY h h1 (hull_comm e w ▸ h2)]
      exact right_mem p w
    · rw [eq_of_mem hY h' h1 h2]
      exact right_mem p w

public theorem branch_le (hy : y ∈ hull p e) (hy' : y ∈ hull p e') (h : w ∈ hull p e)
    (h' : w ∈ hull e e') : y ∈ hull p w := by
  rcases total hY hy h with h1 | ⟨h1, -⟩
  · exact h1
  · rcases triangle hY (b := y) h' with h2 | h2
    · rw [eq_of_mem hY hy h1 (hull_comm e y ▸ h2)]
      exact right_mem p y
    · rw [eq_of_mem hY hy' h1 h2]
      exact right_mem p y

end Branch

/-! ### Two arcs with a common point -/

/-- The first part of an arc is continued by the last part of another arc. -/
public theorem exists_glue {Z : Type} [TopologicalSpace Z] {γ δ : I → Z} (hγ : Continuous γ)
    {t s : I} (hγi : InjOn γ (Iic t)) (hδ : Continuous δ) (hδi : Function.Injective δ)
    (ht : t < 1) (hs : s < 1) (h : γ t = δ s)
    (hd : ∀ u ≤ t, ∀ v, s ≤ v → γ u = δ v → v = s) :
    ∃ ε : I → Z, Continuous ε ∧ Function.Injective ε ∧ (∀ u ≤ t, ε u = γ u) ∧
      (∀ u, t ≤ u → ∃ v, s ≤ v ∧ ε u = δ v) ∧ (∀ v, s ≤ v → ∃ u, ε u = δ v) ∧ ε 1 = δ 1 := by
  have ht' : (0 : ℝ) < 1 - t := sub_pos.2 ht
  have hs' : (0 : ℝ) < 1 - s := sub_pos.2 hs
  let k (u : I) : ℝ := s + (u - t) / (1 - t) * (1 - s)
  let φ (u : I) : I := projIcc 0 1 zero_le_one (k u)
  have hφc : Continuous φ := continuous_projIcc.comp (by fun_prop)
  have hk {u : I} (hu : t ≤ u) : (s : ℝ) ≤ k u ∧ k u ≤ 1 := by
    have h1 : (t : ℝ) ≤ u := hu
    have h2 : 0 ≤ (u - t : ℝ) / (1 - t) := div_nonneg (by linarith) ht'.le
    have h3 : (u - t : ℝ) / (1 - t) ≤ 1 := (div_le_one ht').2 (by linarith [u.property.2])
    have h4 := mul_nonneg h2 hs'.le
    have h5 := mul_le_mul_of_nonneg_right h3 hs'.le
    constructor
    · change (s : ℝ) ≤ s + (u - t) / (1 - t) * (1 - s); linarith
    · change (s : ℝ) + (u - t) / (1 - t) * (1 - s) ≤ 1; linarith
  have hφ {u : I} (hu : t ≤ u) : (φ u : ℝ) = k u := by
    change ((projIcc 0 1 zero_le_one (k u) : I) : ℝ) = k u
    rw [projIcc_of_mem zero_le_one ⟨s.property.1.trans (hk hu).1, (hk hu).2⟩]
  have hφt : φ t = s := Subtype.ext (by rw [hφ le_rfl]; simp [k])
  have hφ1 : φ 1 = 1 := Subtype.ext (by
    rw [hφ ht.le]
    change (s : ℝ) + (1 - t) / (1 - t) * (1 - s) = 1
    rw [div_self ht'.ne']; ring)
  have hφi {u v : I} (hu : t ≤ u) (hv : t ≤ v) (huv : φ u = φ v) : u = v := by
    have h1 : k u = k v := by rw [← hφ hu, ← hφ hv, huv]
    have h2 : (u - t : ℝ) / (1 - t) * (1 - s) = (v - t) / (1 - t) * (1 - s) := add_left_cancel h1
    have h3 := mul_right_cancel₀ hs'.ne' h2
    rw [div_left_inj₀ ht'.ne'] at h3
    exact Subtype.ext (by linarith)
  have hsφ {u : I} (hu : t ≤ u) : s ≤ φ u := by
    change (s : ℝ) ≤ φ u
    rw [hφ hu]; exact (hk hu).1
  let ε (u : I) : Z := if u ≤ t then γ u else δ (φ u)
  have h1 (u : I) (hu : u ≤ t) : ε u = γ u := ite_eq_left hu
  have h2 (u : I) (hu : t ≤ u) : ε u = δ (φ u) := by
    rcases eq_or_lt_of_le hu with rfl | hu
    · rw [h1 _ le_rfl, h, hφt]
    · exact ite_eq_right hu.not_ge
  refine ⟨ε, ?_, ?_, h1, fun u hu ↦ ⟨φ u, hsφ hu, h2 u hu⟩, fun v hv ↦ ?_,
    by rw [h2 1 ht.le, hφ1]⟩
  · refine Continuous.if_le hγ (hδ.comp hφc) continuous_id continuous_const fun u hu ↦ ?_
    rw [show u = t from hu, hφt, h]
  · have key {u v : I} (hu : u ≤ t) (hv : t ≤ v) (huv : ε u = ε v) : u = v := by
      rw [h1 u hu, h2 v hv] at huv
      have h3 := hd u hu _ (hsφ hv) huv
      have h4 : v = t := hφi hv le_rfl (h3.trans hφt.symm)
      rw [h3, ← h] at huv
      exact (hγi hu (show t ≤ t from le_rfl) huv).trans h4.symm
    intro u v huv
    rcases le_total u t with hu | hu <;> rcases le_total v t with hv | hv
    · rw [h1 u hu, h1 v hv] at huv; exact hγi hu hv huv
    · exact key hu hv huv
    · exact (key hv hu huv.symm).symm
    · rw [h2 u hu, h2 v hv] at huv; exact hφi hu hv (hδi huv)
  · obtain ⟨u, hu, rfl⟩ := intermediate_value_Icc ht.le hφc.continuousOn
      (show v ∈ Icc (φ t) (φ 1) by rw [hφt, hφ1]; exact ⟨hv, v.property.2⟩)
    exact ⟨u, h2 u hu.1⟩

variable {Z Y : Type} [TopologicalSpace Z] [T2Space Z] [TopologicalSpace Y] {f : Z → Y}

/-- An arc that starts at a point `a₀` and ends over a point `e`. -/
@[expose] public def IsArcTo (f : Z → Y) (a₀ : Z) (e : Y) (γ : I → Z) : Prop :=
  Continuous γ ∧ Function.Injective γ ∧ γ 0 = a₀ ∧ f (γ 1) = e

/-- Arcs are mapped to arcs or points. -/
@[expose] public def PreservesArcs (f : Z → Y) : Prop :=
  ∀ A : Set Z, Nonempty (A ≃ₜ I) → (f '' A).Subsingleton ∨ Nonempty (↥(f '' A) ≃ₜ I)

omit [T2Space Z] in
/-- The arc from the last point of the first arc to the common point and to the last point of the
second arc. -/
private theorem exists_turn {γ δ : I → Z} (hγ : Continuous γ)
    (hγi : Function.Injective γ) (hδ : Continuous δ) (hδi : Function.Injective δ) {t s : I}
    (ht : t < 1) (hs : s < 1) (h : γ t = δ s) (hd : ∀ u v, s ≤ v → γ u = δ v → v = s) :
    ∃ ε : I → Z, Continuous ε ∧ Function.Injective ε ∧ (∀ u, t ≤ u → ∃ v, ε v = γ u) ∧
      (∀ v, s ≤ v → ∃ u, ε u = δ v) ∧ ε 0 = γ 1 ∧ ε 1 = δ 1 := by
  have ht' : (0 : ℝ) < 1 - t := sub_pos.2 ht
  let k (u : I) : ℝ := 1 - 2 * u * (1 - t)
  let φ (u : I) : I := projIcc 0 1 zero_le_one (k u)
  have hφc : Continuous φ := continuous_projIcc.comp (by fun_prop)
  let c : I := ⟨1 / 2, by norm_num, by norm_num⟩
  have hφ {u : I} (hu : u ≤ c) : (φ u : ℝ) = k u := by
    have h1 : (u : ℝ) ≤ 1 / 2 := hu
    change ((projIcc 0 1 zero_le_one (k u) : I) : ℝ) = k u
    rw [projIcc_of_mem zero_le_one ⟨?_, ?_⟩]
    · change (0 : ℝ) ≤ 1 - 2 * u * (1 - t)
      nlinarith [t.property.1]
    · change (1 : ℝ) - 2 * u * (1 - t) ≤ 1
      nlinarith [u.property.1]
  have hφc' : φ c = t := Subtype.ext (by
    rw [hφ le_rfl]; change (1 : ℝ) - 2 * (1 / 2) * (1 - t) = t; ring)
  have hφ0 : φ 0 = 1 := Subtype.ext (by
    rw [hφ c.property.1]; change (1 : ℝ) - 2 * 0 * (1 - t) = 1; ring)
  obtain ⟨ε, h1, h2, h3, -, h4, h5⟩ := exists_glue (γ := γ ∘ φ) (t := c) (s := s)
    (hγ.comp hφc) (fun u hu v hv huv ↦ by
      have h1 : (φ u : ℝ) = φ v := congrArg Subtype.val (hγi huv)
      rw [hφ hu, hφ hv] at h1
      have h2 : (2 * u : ℝ) * (1 - t) = 2 * v * (1 - t) := by
        change (1 : ℝ) - 2 * u * (1 - t) = 1 - 2 * v * (1 - t) at h1
        linarith
      have h3 := mul_right_cancel₀ ht'.ne' h2
      exact Subtype.ext (by linarith)) hδ hδi
    (show (1 / 2 : ℝ) < 1 by norm_num) hs (by rw [Function.comp_apply, hφc', h])
    fun u _ v hv huv ↦ hd _ v hv huv
  refine ⟨ε, h1, h2, fun u hu ↦ ?_, h4, by rw [h3 0 c.property.1, Function.comp_apply, hφ0], h5⟩
  obtain ⟨v, hv, rfl⟩ := intermediate_value_Icc' (show (0 : I) ≤ c from c.property.1)
    hφc.continuousOn (show u ∈ Icc (φ c) (φ 0) by rw [hφc', hφ0]; exact ⟨hu, u.property.2⟩)
  exact ⟨v, h3 v hv.2⟩

variable (hY : IsDendroid Y) (hf : PreservesArcs f)

include hY hf

/-- An arc between points over two end points is mapped to the hull of these. -/
public theorem image_mem_hull {γ : I → Z} (hγ : Continuous γ) (hi : Function.Injective γ)
    (h0 : IsEnd (f (γ 0))) (h1 : IsEnd (f (γ 1))) (hne : f (γ 0) ≠ f (γ 1)) (u : I) :
    f (γ u) ∈ hull (f (γ 0)) (f (γ 1)) := by
  have hmem (u : I) : f (γ u) ∈ f '' range γ := ⟨γ u, ⟨u, rfl⟩, rfl⟩
  rcases hf (range γ) ⟨((hγ.isClosedEmbedding hi).isEmbedding.toHomeomorph).symm⟩ with h | ⟨⟨h⟩⟩
  · exact (hne (h (hmem 0) (hmem 1))).elim
  · let β (t : I) : Y := (h.symm t).val
    have hβ : Continuous β := by fun_prop
    have hβi : Function.Injective β := fun s t h1 ↦ h.symm.injective (Subtype.ext h1)
    have hr : range β = f '' range γ := by
      ext y
      exact ⟨fun ⟨t, ht⟩ ↦ ht ▸ (h.symm t).property,
        fun hy ↦ ⟨h ⟨y, hy⟩, by simp only [β, h.symm_apply_apply]⟩⟩
    have hH := hull_eq_range hY hβ hβi
    rw [hr] at hH
    have h2 := h0 _ _ (hH ▸ hmem 0)
    have h3 := h1 _ _ (hH ▸ hmem 1)
    have h4 := hH ▸ hmem u
    rcases h2 with h2 | h2 <;> rcases h3 with h3 | h3
    · exact (hne (h2.trans h3.symm)).elim
    · rwa [h2, h3]
    · rwa [h2, h3, hull_comm]
    · exact (hne (h2.trans h3.symm)).elim

variable {a₀ : Z} {p : Y} (h₀ : f a₀ = p) (hp : IsEnd p)

include h₀ hp

public theorem IsArcTo.mem_hull {e : Y} {γ : I → Z} (hγ : IsArcTo f a₀ e γ) (he : IsEnd e)
    (hep : p ≠ e) (u : I) : f (γ u) ∈ hull p e := by
  obtain ⟨h1, h2, h3, h4⟩ := hγ
  have h5 : f (γ 0) = p := h3 ▸ h₀
  rw [← h5, ← h4]
  exact image_mem_hull hY hf h1 h2 (h5 ▸ hp) (h4 ▸ he) (by rwa [h5, h4]) u

/-- Two arcs with a common first point over different end points have a branch point. -/
public theorem exists_centre {e e' : Y} (he : IsEnd e) (he' : IsEnd e') (hep : p ≠ e)
    (hep' : p ≠ e') (hne : e ≠ e') {γ δ : I → Z} (hγ : IsArcTo f a₀ e γ) (hδ : IsArcTo f a₀ e' δ)
    {y : Y} (hy : y ∈ hull p e) (hy' : y ∈ hull p e') (hye : y ∈ hull e e') :
    ∃ t s : I, γ t = δ s ∧ f (γ t) = y ∧ (∀ u ≤ t, f (γ u) ∈ hull p y) ∧
      (∀ u, t ≤ u → y ∈ hull p (f (γ u))) ∧ (∀ u, s ≤ u → y ∈ hull p (f (δ u))) ∧
      ∃ ε, IsArcTo f a₀ e' ε ∧ (∀ u ≤ t, ε u = γ u) ∧ ∀ u, t ≤ u → y ∈ hull p (f (ε u)) := by
  have hγm := hγ.mem_hull hY hf h₀ hp he hep
  have hδm := hδ.mem_hull hY hf h₀ hp he' hep'
  obtain ⟨hγc, hγi, hγ0, hγ1⟩ := id hγ
  obtain ⟨hδc, hδi, hδ0, hδ1⟩ := id hδ
  obtain ⟨s, ⟨t, hts⟩, hs⟩ := (((isCompact_range hγc).isClosed.preimage hδc).isCompact
    (X := I)).exists_isGreatest ⟨0, 0, hγ0.trans hδ0.symm⟩
  have hs : ∀ v, δ v ∈ range γ → v ≤ s := fun v hv ↦ hs hv
  have hs1 : s < 1 := by
    refine lt_of_le_of_ne s.property.2 fun h ↦ ?_
    have h1 := hγm t
    rw [hts, h, hδ1] at h1
    exact (he' _ _ h1).elim (fun h ↦ hep' h.symm) fun h ↦ hne h.symm
  have ht1 : t < 1 := by
    refine lt_of_le_of_ne t.property.2 fun h ↦ ?_
    have h1 := hδm s
    rw [← hts, h, hγ1] at h1
    exact (he _ _ h1).elim (fun h ↦ hep h.symm) hne
  have hd (u v : I) (hv : s ≤ v) (h : γ u = δ v) : v = s := le_antisymm (hs v ⟨u, h⟩) hv
  obtain ⟨ε, h1, h2, h3, h4, h5, h6⟩ := exists_turn hγc hγi hδc hδi ht1 hs1 hts hd
  have hεm := image_mem_hull hY hf h1 h2 (by rwa [h5, hγ1]) (by rwa [h6, hδ1])
    (by rwa [h5, hγ1, h6, hδ1])
  rw [h5, hγ1, h6, hδ1] at hεm
  have hγ' (u : I) (hu : t ≤ u) : f (γ u) ∈ hull e e' := by
    obtain ⟨v, hv⟩ := h3 u hu
    exact hv ▸ hεm v
  have hδ' (u : I) (hu : s ≤ u) : f (δ u) ∈ hull e e' := by
    obtain ⟨v, hv⟩ := h4 u hu
    exact hv ▸ hεm v
  obtain ⟨ε', k1, k2, k3, k4, -, k5⟩ := exists_glue hγc hγi.injOn hδc hδi ht1 hs1 hts
    fun u _ v hv h ↦ hd u v hv h
  have hε : IsArcTo f a₀ e' ε' := ⟨k1, k2, (k3 0 t.property.1).trans hγ0, k5 ▸ hδ1⟩
  have hεm' := hε.mem_hull hY hf h₀ hp he' hep'
  have hA (u : I) (hu : u ≤ t) : f (γ u) ∈ hull p y :=
    le_branch hY hy hye (hγm u) (k3 u hu ▸ hεm' u)
  have hB (u : I) (hu : t ≤ u) : y ∈ hull p (f (γ u)) :=
    branch_le hY hy hy' (hγm u) (hγ' u hu)
  have hC (u : I) (hu : s ≤ u) : y ∈ hull p (f (δ u)) :=
    branch_le hY hy' hy (hδm u) (hull_comm e e' ▸ hδ' u hu)
  refine ⟨t, s, hts, antisymm hY (hA t le_rfl) (hB t le_rfl), hA, hB, hC, ε', hε, k3, fun u hu ↦ ?_⟩
  obtain ⟨v, hv, h⟩ := k4 u hu
  exact h ▸ hC v hv

end TopologyByExample.OpenProblems.Resolved.Dendroids
