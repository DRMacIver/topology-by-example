/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Patterns

/-!
# Finite demands excluding all complete packets

A rank has to give the same colour in two extra coordinates.
Fill the two masks with disjoint sets of colours of the maximum
allowed size. This is possible at some positive height but is
incompatible with any complete packet in that cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

open PacketScott He

theorem shared_weight (c : Cell) :
    ∃ k, weight (index c 0 k) = k ∧ weight (index c 1 k) = k := by
  let m (j : ℕ) := ⌈2 / ε⌉₊ + Encodable.encode ((index c j 0).1, (index c j 0).2.1)
  exact ⟨max (m 0) (m 1), max_eq_right (le_max_left (m 0) (m 1)),
    max_eq_right (le_max_right (m 0) (m 1))⟩

theorem max_width (k : ℕ) :
    ∃ t : ℚ, 0 < t ∧ width (p t) k ≤ 2 ^ k ∧
      ∀ s : ℚ, 0 < s → width (p s) k ≤ width (p t) k := by
  let A := {n | ∃ s : ℚ, 0 < s ∧ n = width (p s) k}
  have hd : δ ≤ 1 := by
    unfold δ
    exact div_le_self zero_le_one (le_add_of_nonneg_left (Nat.cast_nonneg _))
  have hb : A ⊆ Iic (2 ^ k) := by
    rintro _ ⟨s, _, rfl⟩
    apply (width_mono ((p_lt s).le.trans ((u_lt s).le.trans hd)) k).trans
    simp [width]
  obtain ⟨_, ⟨s, hs, rfl⟩, hm⟩ :=
    ((finite_Iic _).subset hb).exists_maximal ⟨_, 1, zero_lt_one, rfl⟩
  refine ⟨s, hs, hb ⟨s, hs, rfl⟩, fun t ht ↦ ?_⟩
  exact le_of_not_gt fun h ↦ h.not_ge (hm ⟨t, ht, rfl⟩ h.le)

theorem colours (k m : ℕ) (hm : m ≤ 2 ^ k) :
    ∃ F G : Finset (Letter k), F.card = m ∧ G.card = m ∧ Disjoint F G := by
  have hu : (Finset.univ : Finset (Letter k)).card = 2 ^ k * 2 := by
    rw [Finset.card_univ, Fintype.card_fin, pow_succ]
  obtain ⟨F, hf, hf'⟩ := Finset.exists_subset_card_eq
    (show m ≤ (Finset.univ : Finset (Letter k)).card by omega)
  obtain ⟨G, hg, hg'⟩ := Finset.exists_subset_card_eq
    (show m ≤ (Finset.univ \ F).card by rw [Finset.card_sdiff_of_subset hf]; omega)
  exact ⟨F, G, hf', hg', Disjoint.mono_right hg Finset.disjoint_sdiff⟩

/-- A mask supported only at the specified coordinate. -/
def paint {k : ℕ} (F : Finset (Letter k)) : Mask :=
  Function.update (fun _ ↦ ∅) k F

/-- A pair of masks on the first two channels. -/
def double {k : ℕ} (F G : Finset (Letter k)) : Masks :=
  fun j ↦ if j = 0 then paint F else if j = 1 then paint G else fun _ ↦ ∅

open scoped Classical in
/-- The representatives enforcing a finite colour requirement on one channel. -/
def require {k : ℕ} (j : ℕ) (F : Finset (Letter k)) : Pattern :=
  F.image fun x ↦ (representative k x, j, k)

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

omit [Resources] in
theorem read_colour {k : ℕ} {F : Finset (Letter k)} {j : ℕ} (hj : j < 2)
    {r : Masks} (h : ∀ z ∈ require j F, requiredMask z j k ⊆ r j k) : F ⊆ r j k := by
  classical
  intro x hx
  have hm := h _ (Finset.mem_image_of_mem _ hx)
  simpa [requiredMask, hj, colour_rep] using hm

/-- The demand is feasible separately yet does not allow even a pair
of matching colour tests in a clean profile. -/
theorem exclusion (c : Cell) :
    ∃ F : Pattern, Possible c F ∧ ∀ E, clean E → (∀ z ∈ F, (c, z) ∈ E) →
      ∀ a, ¬Full E c a := by
  classical
  obtain ⟨k, h₀, h₁⟩ := shared_weight c
  obtain ⟨t, ht, ht', hm⟩ := max_width k
  obtain ⟨F, G, hf, hg, hd⟩ := colours _ _ ht'
  let B := require 0 F ∪ require 1 G
  have hB : code '' (B : Set (Entry Level)) ⊆ {⊥} := by
    rintro _ ⟨z, hz, rfl⟩
    have he : z.1 ∈ exceptions := by
      rcases Finset.mem_union.mp hz with hz | hz <;>
        obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hz <;> exact rep_mem x
    simp [code, he]
  refine ⟨B, ?_, ?_⟩
  · refine ⟨t, ht, B, ⟨⟨double F G, ?_, ?_⟩,
      (Resources.system.singleton _ _ _ ⊥).weaken le_rfl le_rfl hB⟩, fun _ h ↦ h⟩
    · intro j l
      by_cases hl : l = k
      · subst l
        by_cases hj : j = 0
        · subst j
          simp [double, paint, h₀, hf]
        by_cases hj' : j = 1
        · subst j
          simp [double, paint, h₁, hg]
        simp [double, hj, hj']
      unfold double
      split
      · simp [paint, Function.update_of_ne hl]
      split
      · simp [paint, Function.update_of_ne hl]
      simp
    intro z hz j l
    unfold requiredMask
    by_cases he : z.2 = (j, l)
    · rcases Finset.mem_union.mp hz with hz | hz
      · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hz
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
        simp [colour_rep, double, paint, hx]
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hz
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      simp [colour_rep, double, paint, hx]
    simp [he]
  intro E he h a ha
  have hh : Possible c (insert (a, 0, k) (insert (a, 1, k) B)) := by
    apply he
    intro z hz
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact ha _
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact ha _
    exact h z hz
  obtain ⟨s, hs, _, ⟨⟨r, hr, hmask⟩, _⟩, hy⟩ := hh
  have hB (z) (hz : z ∈ B) := hmask z (hy z (Finset.mem_insert_of_mem
    (Finset.mem_insert_of_mem hz)))
  have hF : F = r 0 k := Finset.eq_of_subset_of_card_le
    (read_colour (by decide) fun z hz ↦ hB z (Finset.mem_union_left _ hz) 0 k)
    (by rw [hf]; exact (hr _ _).trans (by rw [h₀]; exact hm s hs))
  have hG : G = r 1 k := Finset.eq_of_subset_of_card_le
    (read_colour (by decide) fun z hz ↦ hB z (Finset.mem_union_right _ hz) 1 k)
    (by rw [hg]; exact (hr _ _).trans (by rw [h₁]; exact hm s hs))
  have ha₀ := hmask _ (hy _ (Finset.mem_insert_self _ _)) 0 k
  have ha₁ := hmask _ (hy _ (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))) 1 k
  refine Finset.disjoint_left.mp hd (show colour k a ∈ F from ?_) ?_
  · simpa [hF, requiredMask] using ha₀
  simpa [hG, requiredMask] using ha₁

end TopologyByExample.WAnchors
