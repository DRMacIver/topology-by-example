/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceMinimal.Bend
public import TopologyByExample.Theorems.SurfaceMinimal.EmptyCorner
public import TopologyByExample.Theorems.SurfaceMinimal.Perturb
import Mathlib.Tactic.Linarith

/-!
# Straightening a crossing in the plane

In a prescribed open set, minimize the number of straight edges needed
for a crossing up to motions supported between the walls. Bending
a chord into an empty corner shows that a single edge suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Bending while preserving open constraints

An arbitrarily thin lower triangle suffices to leave a compact set of
other edges in a given open set. The same thin triangle works for every
height of the bend, by applying the tube lemma with the displacement
as an extra compact parameter.
-/

section

namespace Triangle

variable (T : Triangle) {s t d u δ α : ℝ} {K O : Set Plane}

private theorem core {x : Plane} (h : 0 ≤ T.top x) (hw : 0 < T.width x - T.top x) :
    Core T.a T.b T.c x := by
  have e : 0 < min (T.left x) (T.right x) := by unfold width at hw; linarith
  have he := sq_pos_of_ne_zero T.ne
  have ha := mul_pos (lt_min_iff.mp e).1 he
  have hb := mul_nonneg h he.le
  have hc := mul_pos (lt_min_iff.mp e).2 he
  simp only [left, top, right, sq, ← mul_assoc, div_mul_cancel₀ _ T.ne] at ha hb hc
  exact ⟨hc, ha, hb⟩

private theorem stable (hK : IsCompact K) (hO : IsOpen O) (ho : K ⊆ O)
    (hk : ∀ x ∈ K, ¬Core T.a T.b T.c x) :
    ∀ᶠ δ in 𝓝 (0 : ℝ), ∀ hδ : 0 < δ, ∀ α : ℝ, ∀ hα : α ∈ Ioo 0 1,
      MapsTo (T.bend hδ hα) K O := by
  let W : Set (ℝ × Plane × ℝ) := {z |
    T.shift z.2.1 z.2.2 ∈ O ∨ z.1 * T.width z.2.1 + T.top z.2.1 < 0 ∨
      T.width z.2.1 - T.top z.2.1 < z.2.2}
  have hw : IsOpen W := by
    have hc : Continuous (fun z : ℝ × Plane × ℝ ↦ z.2.1) := continuous_snd.fst
    have h₁ := T.width_cont.comp hc
    have h₂ := T.top_cont.comp hc
    exact (hO.preimage (T.shift_cont continuous_snd.fst continuous_snd.snd)).union
      ((isOpen_lt ((continuous_fst.mul h₁).add h₂) continuous_const).union
        (isOpen_lt (h₁.sub h₂) continuous_snd.snd))
  have h₀ : ∀ z ∈ K ×ˢ Icc (0 : ℝ) 1, ((0 : ℝ), z) ∈ W := by
    rintro ⟨x, r⟩ ⟨hx, hr⟩
    rcases hr.1.eq_or_lt with e | hp
    · left
      change (0 : ℝ) = r at e
      simpa [← e] using ho hx
    right
    simp only [zero_mul, zero_add]
    exact or_iff_not_imp_left.mpr (fun ht ↦ lt_of_not_ge fun he ↦
      hk x hx (T.core (not_lt.mp ht) (hp.trans_le he)))
  filter_upwards [compact_tube (hK.prod isCompact_Icc) hw h₀] with δ h hδ α hα x hx
  rw [bend_apply]
  rcases (tent_nonneg δ 1 (T.width x) (T.top x)).eq_or_lt with e | he
  · rw [← e, mul_zero, shift_zero]
    exact ho hx
  have ⟨hp, hn⟩ := tent_pos.mp he
  rw [div_one] at hn
  rw [add_comm, ← neg_lt_iff_pos_add, lt_div_iff₀ hδ] at hp
  have ht := mul_le_of_le_one_left he.le hα.2.le
  have ht' : tent δ 1 (T.width x) (T.top x) ≤ T.width x - T.top x := by
    rw [tent, div_one]
    exact max_le hn.le (min_le_right _ _)
  have hv : 0 ≤ T.width x := by
    by_contra! hh
    linarith [mul_nonpos_of_nonpos_of_nonneg hh.le hδ.le]
  have hr := ht.trans ((tent_top hδ zero_lt_one hv).trans (T.width_le x))
  rcases h (x, α * tent δ 1 (T.width x) (T.top x))
    ⟨hx, (mul_pos hα.1 he).le, hr⟩ with h' | h' | h'
  · exact h'
  · dsimp only at h'
    linarith
  exact (not_lt.mpr (ht.trans ht') h').elim

theorem corner (hK : IsCompact K) (hO : IsOpen O) (ho : K ⊆ O)
    (hk : ∀ x ∈ K, ¬Core T.a T.b T.c x)
    (ha : T.a ∈ slab s t d u) (hb : T.b ∈ box s t d u) (hc : T.c ∈ slab s t d u)
    (hm : mix T.a T.c (1 / 2) ∈ box s t d u)
    (hs : stroke T.a T.b ∪ stroke T.b T.c ⊆ O) :
    ∃ f : Plane ≃ₜ Plane, Supported f (box s t d u) ∧ MapsTo f K O ∧
      MapsTo f (stroke T.a T.c) O := by
  have hq : Continuous T.opposite :=
    T.shift_cont continuous_const continuous_id.neg
  have h₀ : T.opposite 0 ∈ box s t d u := by simpa [opposite] using hm
  obtain ⟨δ, ⟨h, he⟩, hδ⟩ :=
    (((T.stable hK hO ho hk).and (hq.continuousAt (open_box.mem_nhds h₀))).filter_mono
      nhdsWithin_le_nhds |>.and (self_mem_nhdsWithin (s := Ioi 0))).exists
  let W : Set (ℝ × Plane) := {z | T.shift z.2 (z.1 * T.width z.2) ∈ O}
  have hw : IsOpen W := hO.preimage (T.shift_cont continuous_snd
    (continuous_fst.mul (T.width_cont.comp continuous_snd)))
  have h₁ : ∀ x ∈ stroke T.a T.c, ((1 : ℝ), x) ∈ W := by
    intro x hx
    simpa [W] using hs (T.image_base hx)
  obtain ⟨α, h', hα⟩ := ((compact_tube (compact_stroke _ _) hw h₁).filter_mono
    nhdsWithin_le_nhds |>.and (Ioo_mem_nhdsLT zero_lt_one)).exists
  refine ⟨_, T.supported_bend hδ hα ha hb hc he, h hδ α hα, ?_⟩
  rintro _ ⟨r, hr, rfl⟩
  rw [bend_base _ _ _ hr]
  exact h' _ ⟨r, hr, rfl⟩

end Triangle

end

/-!
## Removing a corner

Bend a chord in the open box and remove the vertex opposite that
chord. The other edges constitute a compact set disjoint from the
corner's core, so their images stay in the prescribed open set.
-/

section

variable {s t d u : ℝ} {O : Set Plane} {P : ℕ → Plane} {N : ℕ}

theorem Route.shorten (h : Route s t d u O P N) (hp : Chain P N) (hn : 2 ≤ N)
    (ho : IsOpen O) :
    ∃ f : Plane ≃ₜ Plane, Supported f (box s t d u) ∧
      ∃ Q, Route s t d u (f ⁻¹' O) Q (N - 1) := by
  obtain ⟨v, hv⟩ := hp.ear hn
  have hl := hv.start
  have hr := hv.finish
  let T : Triangle := ⟨P (v-1), P v, P (v+1),
    hp.general _ (by omega) _ hr.le _ hr (by omega) (by omega) (by omega)⟩
  have va : (P (v-1)).1 < t := h.finish ▸ hp.right _ (by omega)
  have vc : s < (P (v+1)).1 := h.start ▸ hp.left _ hr (by omega)
  have ha := h.slab (v-1) (by omega)
  have hc := h.slab (v+1) hr
  have hb : T.b ∈ box s t d u :=
    ⟨⟨h.start ▸ hp.left v hr.le hl, h.finish ▸ hp.right v hr⟩, (h.slab v hr.le).2⟩
  have hm : mix T.a T.c (1 / 2) ∈ box s t d u := by
    refine ⟨⟨?_, ?_⟩, mix_ioo ha.2 hc.2 ⟨by norm_num, by norm_num⟩⟩
    · simp only [T, mix]
      linarith only [ha.1.1, vc]
    simp only [T, mix]
    linarith only [hc.1.2, va]
  have hs : stroke T.a T.b ∪ stroke T.b T.c ⊆ O := by
    refine union_subset ?_ (h.edge v hr)
    have e := h.edge (v-1) (by omega)
    rw [Nat.sub_add_cancel hl] at e
    exact e
  let I := {i | i < N ∧ (i + 1 < v ∨ v < i)}
  let K := ⋃ i ∈ I, stroke (P i) (P (i+1))
  have hI : I.Finite := (finite_Iio N).subset fun _ hi ↦ hi.1
  have hK : IsCompact K := hI.isCompact_biUnion fun _ _ ↦ compact_stroke _ _
  have hsub : K ⊆ O := iUnion₂_subset fun i hi ↦ h.edge _ hi.1
  have hoff : ∀ x ∈ K, ¬Core T.a T.b T.c x := by
    intro x hx
    obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp hx
    exact hv.off hp hi.1 hi.2 x he
  obtain ⟨f, hf, hfK, hfT⟩ := T.corner hK ho hsub hoff ha hb hc hm hs
  let Q k := if k < v then P k else P (k+1)
  have h₁ : ∀ k < v, Q k = P k := fun _ hk ↦ ite_eq_left hk
  have h₂ : ∀ k ≥ v, Q k = P (k+1) := fun _ hk ↦ ite_eq_right (not_lt.mpr hk)
  have H : ∀ i ∈ I, stroke (P i) (P (i+1)) ⊆ f ⁻¹' O :=
    fun i hi _ hx ↦ hfK (mem_iUnion₂.mpr ⟨i, hi, hx⟩)
  refine ⟨f, hf, Q, ?_, ?_, ?_, ?_⟩
  · rw [h₁ _ hl, h.start]
  · rw [h₂ _ (by omega), Nat.sub_add_cancel (by omega), h.finish]
  · intro i hi
    unfold Q
    split <;> exact h.slab _ (by omega)
  intro i hi
  rcases lt_trichotomy (i+1) v with hv' | hv' | hv'
  · rw [h₁ _ (by omega), h₁ _ hv']
    exact H i ⟨by omega, .inl hv'⟩
  · rw [h₁ _ (by omega), h₂ _ hv'.ge, hv', show i = v-1 by omega]
    exact hfT
  rw [h₂ _ (by omega), h₂ _ hv'.le]
  exact H _ ⟨by omega, .inr hv'⟩

end

/-!
## Straightening an open crossing in the plane

Among all polygonal crossings that can be carried into an open set by
a homeomorphism supported between the two walls, a shortest one is a
single segment. Its endpoints need not have the same height.
-/

section

variable {a b s t d u : ℝ} {O : Set Plane}

theorem straighten (hO : IsOpen O) (hab : a ≤ b) (γ : ℝ → Plane)
    (hc : ContinuousOn γ (Icc a b))
    (ha : (γ a).1 ≤ s) (hst : s < t) (hb : t ≤ (γ b).1)
    (hy : ∀ z ∈ Icc a b, (γ z).2 ∈ Ioo d u) (ho : MapsTo γ (Icc a b) O) :
    ∃ f : Plane ≃ₜ Plane, Supported f (box s t d u) ∧
      ∃ y ∈ Ioo d u, ∃ z ∈ Ioo d u, MapsTo f (stroke (s, y) (t, z)) O := by
  classical
  let A := fun n ↦ ∃ f : Plane ≃ₜ Plane, Supported f (box s t d u) ∧
    ∃ P, Route s t d u (f ⁻¹' O) P n
  have e : ∃ n, A n := by
    obtain ⟨n, P, hP⟩ := route_of_path hO hab γ hc ha hst hb hy ho
    exact ⟨n, _, supported_refl _, P, hP⟩
  let N := Nat.find e
  obtain ⟨f, hf, P, hp⟩ := show A N from Nat.find_spec e
  have hn := hp.positive hst
  have hfo := hO.preimage f.continuous
  obtain ⟨Q, hq, hg, h₁, h₂⟩ := hp.perturb hst hfo
  have hs : ∀ m < N, ∀ R, ¬Route s t d u (f ⁻¹' O) R m :=
    fun m hm R hR ↦ Nat.find_min e hm ⟨f, hf, R, hR⟩
  have h : Chain Q N :=
    ⟨hg, hq.simple hs, by rw [hq.start]; exact h₁, by rw [hq.finish]; exact h₂⟩
  have he : N = 1 := by
    by_contra he
    obtain ⟨g, hgs, R, hR⟩ := hq.shorten h (by omega) hfo
    exact Nat.find_min e (show N - 1 < N by omega) ⟨_, hgs.trans hf, R, hR⟩
  refine ⟨f, hf, (Q 0).2, (hq.slab 0 (Nat.zero_le _)).2, (Q N).2,
    (hq.slab N le_rfl).2, ?_⟩
  rw [← hq.start, ← hq.finish, Prod.mk.eta, Prod.mk.eta, he]
  exact hq.edge 0 hn

end

end
end TopologyByExample.SurfaceMinimal
