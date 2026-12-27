/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle032

/-!
# Prescribing arbitrarily many oscillation differences

Extend the argument for the two-column prototype of Peng and Wu. Retain the full finite
chain in Moore's oscillation argument and replicate all of its initial counts at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open PengWu

private theorem prototype (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω)
    (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (X : Set Ω) (hX : ∀ γ, ∃ α ∈ X, γ < α) (m : ℕ)
    (F : Ω → Set Ω) (hF : ∀ ν, (F ν).Countable) :
    ∃ δ : Ω, Order.IsSuccLimit δ ∧ ClosedUnder F δ ∧
      ∃ a ∈ X, δ ≤ a ∧ ∃ b : Fin (m + 1) → Ω,
        (∀ j, b j ∈ X) ∧ (∀ j, δ ≤ b j) ∧
        Aligned e L δ (fun _ : Fin 1 ↦ a) b ∧
        ∀ j, initial e L δ a (b j) = initial e L δ a (b 0) + j.val := by
  let R : Set (Fin 1 → Ω) := {r | r 0 ∈ X}
  obtain ⟨G, hG, hg⟩ := exists_stepEq e L R X he hL
  obtain ⟨H, hH, hh⟩ := exists_stepGt e L R X he hL
  obtain ⟨δ, _, hd, hc, hclub⟩ := exists_closedUnder (F ⊔ (G ⊔ H))
    (fun ν ↦ (hF ν).union ((hG ν).union (hH ν))) ⊥
  obtain ⟨hf, hgh⟩ := closedUnder_union.mp hc
  obtain ⟨hgδ, hhδ⟩ := closedUnder_union.mp hgh
  have hs : StepGt e L R X δ := by
    apply hh δ hd hhδ
    intro β hβ
    obtain ⟨γ, hβγ, hγδ, hl, ht⟩ := hclub β hβ
    exact ⟨γ, hβγ, hγδ, hl, (closedUnder_union.mp (closedUnder_union.mp ht).2).2⟩
  obtain ⟨x, hx, hδx⟩ := hX δ
  obtain ⟨u, v, hm, _, ha, ht, ho⟩ := exists_chain e L R X (hg δ hd hgδ) hs
    (fun _ ↦ x) hx (fun _ ↦ hδx.le) x hx hδx.le m
  let a := u (Fin.last m) 0
  have agree (i : Fin (m + 1)) (z : Ω) (hz : z ∈ L δ (v i)) :
      e a z = e (u i 0) z := ((ha i _ (Fin.le_last i)).1 0).of_mem hz
  have last := hm (Fin.last m)
  refine ⟨δ, hd, hf, a, last.1, last.2.1 0, v, fun j ↦ (hm j).2.2.1,
    fun j ↦ (hm j).2.2.2, ?_, ?_⟩
  · intro i
    refine ⟨False, fun j ↦ ?_⟩
    obtain ⟨y, hy, hmax, hlt⟩ := ht j 0
    exact ⟨y, hy, hmax, iff_false_intro ((agree j y hy).symm ▸ hlt.not_ge)⟩
  have hq (j) : initial e L δ a (v j) = initial e L δ (u j 0) (v j) :=
    oscList_congr (fun z hz ↦ agree j z (by simpa only [Finset.mem_sort] using hz))
      (fun _ _ ↦ rfl)
  intro j
  rw [hq j, hq 0]
  exact ho j 0

/-- Every cofinal set contains a cofinal family of rows and arbitrarily high columns
whose oscillation counts, on earlier members of the row family, are consecutive. -/
theorem consecutive (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω)
    (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (X : Set Ω) (hX : ∀ γ, ∃ α ∈ X, γ < α) (m : ℕ) :
    ∃ A ⊆ X, (∀ γ, ∃ a ∈ A, γ < a) ∧ ∀ γ, ∃ b : Fin (m + 1) → Ω,
      (∀ j, b j ∈ X) ∧ (∀ j, γ < b j) ∧
      ∀ a ∈ A, (∀ j, a < b j) → ∀ j, osc e L a (b j) = osc e L a (b 0) + j.val := by
  let R := {a : Fin 1 → Ω | a 0 ∈ X}
  let C := {b : Fin (m + 1) → Ω | ∀ j, b j ∈ X}
  obtain ⟨F, hf, h⟩ := reflection he L R C
  obtain ⟨δ, hd, hc, a, ha, hu, b, hb, hv, hal, hi⟩ := prototype e L he hL X hX m F hf
  obtain ⟨A', ha', B', hb', hA', hB', hr⟩ :=
    replicate he hL hd (h δ hc) (a := fun _ ↦ a) (b := b) ha (fun _ ↦ hu)
      hb hv hal (Nat.succ_pos _)
  refine ⟨(fun r ↦ r 0) '' A', ?_, ?_, ?_⟩
  · rintro _ ⟨r, ht, rfl⟩
    exact ha' ht
  · intro γ
    obtain ⟨r, hr, hx⟩ := hA' γ
    exact ⟨_, mem_image_of_mem _ hr, hx 0⟩
  intro γ
  obtain ⟨s, hs, hy⟩ := hB' γ
  refine ⟨s, hb' hs, hy, ?_⟩
  rintro _ ⟨r, hr', rfl⟩ hlt j
  obtain ⟨n, hk⟩ := hr r hr' s hs (by intro i j; fin_cases i; exact hlt j) 0
  rw [hk j, hk 0, hi j]
  omega

end TopologyByExample.PengWuPowers
