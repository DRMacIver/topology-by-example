/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsPairs
import Mathlib.Tactic

/-!
# Stability of greedy deletion

Choose a small radius for an old word with distinct letters. If the word is
perturbed by adding a matching, a greedy edge must meet this matching while
any pairs remain. Reassigning partners leaves enough length to pay both for
the edge and for the displacement of any old letter it touches.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Pairing


open Multiset
namespace Gauge

variable {X : Type} (D : Gauge X)

/-- At this radius all old lengths survive, and exceed the cost of a noise pair. -/
def Safe (s : Multiset X) (r : ℝ) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, x ≠ y → 2 * r < D.w x y ∧
    ∀ a b, D.q x a ≤ 4 * r → D.q y b ≤ 4 * r → D.w a b = D.w x y

/-- A matching of length `e` remains, with the rest of the budget used for displacement. -/
def Moves (s : Multiset X) (r : ℝ) (t : Multiset X) (e : ℝ) : Prop :=
  ∃ (f : X → X) (m : Multiset X), t = s.map f + m ∧ D.Noise m e ∧ e ≤ r ∧
    ∀ x ∈ s, D.q x (f x) ≤ 4 * (r - e)

/-- A finite word has a positive safety radius. -/
theorem safe_exists (s : Multiset X) : ∃ r, 0 < r ∧ D.Safe s r := by
  classical
  have h : ∀ᶠ r : ℝ in 𝓝 (0 : ℝ), D.Safe s r := by
    unfold Safe
    simp only [← mem_toFinset (s := s)]
    rw [eventually_all_finset]
    intro x _
    rw [eventually_all_finset]
    intro y _
    by_cases h : x = y
    · simp [h]
    obtain ⟨δ, hδ, hs⟩ := D.stable h
    filter_upwards [gt_mem_nhds (show 0 < D.w x y / 2 by linarith [D.positive h]),
      gt_mem_nhds (show 0 < δ / 4 by linarith)] with r h₁ h₂
    exact fun _ ↦ ⟨by linarith, fun a b ha hb ↦ hs a b (by linarith) (by linarith)⟩
  exact ((show ∀ᶠ r : ℝ in 𝓝[>] 0, 0 < r from self_mem_nhdsWithin).and
    (h.filter_mono nhdsWithin_le_nhds)).exists

variable {D} {s t u m : Multiset X} {x y : X} {r e : ℝ} {f : X → X}

/-- Moved letters retain their rounded costs. -/
theorem Safe.preserve (hs : D.Safe s r) (he : 0 ≤ e)
    (hf : ∀ x ∈ s, D.q x (f x) ≤ 4 * (r - e)) :
    ∀ x ∈ s, ∀ y ∈ s, D.w (f x) (f y) = D.w x y := by
  intro x hx y hy
  rcases eq_or_ne x y with rfl | hn
  · simp
  exact (hs x hx y hy hn).2 _ _ (by linarith [hf x hx]) (by linarith [hf y hy])

/-- Start with unchanged old letters and a small matching. -/
theorem Noise.moves (hm : D.Noise m e) (he : e ≤ r) (s : Multiset X) :
    D.Moves s r (s + m) e := by
  refine ⟨id, m, by simp, hm, he, fun x _ ↦ ?_⟩
  rw [id, (D.zero _ _).mpr rfl]
  linarith

private theorem from_noise (hs : s.Nodup) (hm : D.Noise m e)
    (hf : ∀ x ∈ s, D.q x (f x) ≤ 4 * (r - e)) (he : e ≤ r)
    (ht : s.map f + m = x ::ₘ y ::ₘ u) (hl : D.Least (s.map f + m) x y)
    (hx : x ∈ m) : ∃ b, D.Moves s r u b ∧ b + D.w x y / 8 ≤ e := by
  classical
  obtain ⟨a, v, c, rfl, rfl, hv⟩ := hm.pop hx
  have hxa := hl x a (s.map f + v) (by rw [add_cons, add_cons])
  have hwy := hxa.trans (D.upper x a)
  have nqa := D.nonneg x a
  have hc : c + D.w x y / 8 ≤ D.q x a + c := by linarith
  have hfc : ∀ z ∈ s, D.q z (f z) ≤ 4 * (r - c) := fun z hz ↦ by linarith [hf z hz]
  rw [add_cons, cons_inj_right] at ht
  by_cases hya : y = a
  · subst y
    rw [add_cons, cons_inj_right] at ht
    exact ⟨c, ⟨f, v, ht.symm, hv, by linarith, hfc⟩, hc⟩
  by_cases hyv : y ∈ v
  · obtain ⟨b, v', d, rfl, rfl, hv'⟩ := hv.pop hyv
    have hyb := hl y b (s.map f + (x ::ₘ a ::ₘ v')) (by
      simp only [add_cons]
      rw [cons_swap a y, cons_swap x y, cons_swap a b, cons_swap x b])
    have h := D.splice hxa hyb
    have h' : D.q a b + d + D.w x y / 8 ≤ D.q x a + (D.q y b + d) := by linarith
    have hw := D.wn x y
    refine ⟨_, ⟨f, _, ?_, .pair a b hv', by linarith, fun z hz ↦ by linarith [hf z hz]⟩, h'⟩
    rw [add_cons, add_cons, cons_swap a y, cons_inj_right] at ht
    simp only [← ht, add_cons]
  have hy : y ∈ s.map f := by
    have : y ∈ s.map f + (a ::ₘ v) := ht ▸ mem_cons_self _ _
    simpa [hya, hyv] using this
  obtain ⟨z, hz, rfl⟩ := mem_map.mp hy
  obtain ⟨s', rfl⟩ := exists_cons_of_mem hz
  let g := Function.update f z a
  have hg : g z = a := Function.update_self _ _ _
  refine ⟨c, ⟨g, v, ?_, hv, by linarith, ?_⟩, hc⟩
  · rw [map_cons, cons_add, cons_inj_right, add_cons] at ht
    have hmap : s'.map g = s'.map f :=
      map_congr rfl fun i hi ↦ Function.update_of_ne
        (show i ≠ z from fun hi' ↦ (nodup_cons.mp hs).1 (hi' ▸ hi)) _ _
    rw [map_cons, hg, hmap, cons_add, ht]
  · intro i hi
    by_cases hi' : i = z
    · subst i
      rw [hg]
      have hzx := D.triangle z (f z) x
      rw [D.symm (f z) x] at hzx
      linarith [D.triangle z x a, D.lower x (f z), hf z hz]
    · rw [show g i = f i from Function.update_of_ne hi' _ _]
      exact hfc i hi

private theorem step (hs : s.Nodup) (hr : D.Safe s r) (hm : D.Noise m e) (hn : m ≠ 0)
    (hf : ∀ x ∈ s, D.q x (f x) ≤ 4 * (r - e)) (he : e ≤ r)
    (ht : s.map f + m = x ::ₘ y ::ₘ u) (hl : D.Least (s.map f + m) x y) :
    ∃ b, D.Moves s r u b ∧ b + D.w x y / 8 ≤ e := by
  by_cases hx : x ∈ m
  · exact from_noise hs hm hf he ht hl hx
  by_cases hy : y ∈ m
  · rw [D.comm]
    exact from_noise hs hm hf he (ht.trans (cons_swap _ _ _))
      (fun i j v hv ↦ (D.comm _ _).trans_le (hl i j v hv)) hy
  have ha' : x ∈ s.map f := by
    have : x ∈ s.map f + m := ht ▸ mem_cons_self _ _
    simpa [hx] using this
  obtain ⟨a, ha, rfl⟩ := mem_map.mp ha'
  obtain ⟨s', rfl⟩ := exists_cons_of_mem ha
  rw [map_cons, cons_add, cons_inj_right] at ht
  have hb₀ : y ∈ s'.map f := by
    have : y ∈ s'.map f + m := ht ▸ mem_cons_self _ _
    simpa [hy] using this
  obtain ⟨b, hb, rfl⟩ := mem_map.mp hb₀
  have hb' : b ∈ a ::ₘ s' := mem_cons_of_mem hb
  have hab : a ≠ b := fun h ↦ (nodup_cons.mp hs).1 (h.symm ▸ hb)
  have hlt := (hr a ha b hb' hab).1
  have heq := hr.preserve hm.nonneg hf a ha b hb'
  cases hm with
  | nil => exact (hn rfl).elim
  | @pair i j v d hv =>
    have hle := hl i j ((a ::ₘ s').map f + v) (by rw [add_cons, add_cons])
    linarith [D.upper i j, hv.nonneg]

/-- Either no matching remains and the old costs are reproduced exactly, or
every cheapest edge gives a smaller perturbation with the stated saving. -/
theorem Moves.split (h : D.Moves s r t e) (hs : s.Nodup) (hr : D.Safe s r) :
    (t.Nodup ∧ e = 0 ∧ ∀ c, D.Sweep t c ↔ D.Sweep s c) ∨
    ((∃ a b v, t = a ::ₘ b ::ₘ v) ∧ ∀ x y u, t = x ::ₘ y ::ₘ u → D.Least t x y →
      ∃ b, D.Moves s r u b ∧ b + D.w x y / 8 ≤ e) := by
  obtain ⟨f, m, rfl, hm, he, hf⟩ := h
  have hp := hr.preserve hm.nonneg hf
  cases hm with
  | nil =>
    rw [add_zero]
    refine Or.inl ⟨nodup_iff_ne_cons_cons.mpr ?_, rfl, fun _ ↦ sweep_map hp⟩
    intro x t ht
    obtain ⟨a, b, u, rfl, rfl, heq, -⟩ := lift_pair ht
    have hab : a ≠ b := fun h ↦ nodup_iff_ne_cons_cons.mp hs a u (by rw [h])
    have := hp a (by simp) b (by simp)
    rw [heq, D.self] at this
    exact (D.positive hab).ne this
  | pair x y hv =>
    exact Or.inr ⟨⟨x, y, _, by rw [add_cons, add_cons]⟩,
      fun _ _ _ ↦ step hs hr (.pair x y hv) cons_ne_zero hf he⟩

end Gauge
end TopologyByExample.OpenProblems.Resolved.Pairing
