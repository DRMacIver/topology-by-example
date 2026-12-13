/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Charts

/-!
# Transporting two labels along intervals

All fibers with the same coordinate can be labeled at once. At each
endpoint the two available labelings differ by at most one swap, even
if the fibers form a disconnected set. Passing around the circle twice
therefore retains the original labels.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

variable {X : Type} [MetricSpace X] (D : Set X) (z : X → Circ)

/-- The points over a specified real representative. -/
def level (t : ℝ) := {x ∈ D | z x = p t}

/-- The part of the pullback over an interval. -/
def track (a b : ℝ) : Set (ℝ × X) := {w | w.1 ∈ Icc a b ∧ w.2 ∈ level D z w.1}

/-- Labels on a closed interval, varying continuously in the pullback. -/
structure Run (ρ a b : ℝ) (F : ℝ × X → Bool) : Prop where
  cont : ContinuousOn F (track D z a b)
  lab : ∀ t ∈ Icc a b, Labels ρ (level D z t) (fun x => F (t, x))

variable {D z} {ρ a b c : ℝ} {F G : ℝ × X → Bool}

private theorem track_closed (hd : IsClosed D) (hz : Continuous z) :
    IsClosed (track D z a b) :=
  (isClosed_Icc.preimage continuous_fst).inter ((hd.preimage continuous_snd).inter
    (isClosed_eq (hz.comp continuous_snd) (cp.comp continuous_fst)))

private theorem Run.swap (hf : Run D z ρ a b F) (w : Bool) :
    Run D z ρ a b (fun x => F x ^^ w) := by
  refine ⟨(show Continuous (fun y => y ^^ w) from continuous_of_discreteTopology).comp_continuousOn
    hf.cont, ?_⟩
  intro t ht x hx y hy
  exact Bool.xor_left_inj.trans (hf.lab t ht x hx y hy)

private theorem Run.paste (hd : IsClosed D) (hz : Continuous z)
    (hf : Run D z ρ a b F) (hg : Run D z ρ b c G)
    (he : ∀ x ∈ level D z b, F (b, x) = G (b, x)) :
    Run D z ρ a c (fun w => if w.1 ≤ b then F w else G w) := by
  constructor
  · have h₁ : ContinuousOn (fun w => if w.1 ≤ b then F w else G w) (track D z a b) :=
      hf.cont.congr fun _ hw => ite_eq_left hw.1.2
    have h₂ : ContinuousOn (fun w => if w.1 ≤ b then F w else G w) (track D z b c) := by
      apply hg.cont.congr
      rintro ⟨t, x⟩ ⟨⟨ht, _⟩, hx⟩
      change (if t ≤ b then F (t, x) else G (t, x)) = G (t, x)
      split
      · obtain rfl := le_antisymm (by assumption : t ≤ b) ht
        exact he x hx
      · rfl
    apply (h₁.union_of_isClosed h₂ (track_closed hd hz) (track_closed hd hz)).mono
    rintro ⟨t, x⟩ ⟨⟨h1, h2⟩, hx⟩
    exact (le_total t b).imp (fun h => ⟨⟨h1, h⟩, hx⟩) fun h => ⟨⟨h, h2⟩, hx⟩
  · intro t ht
    by_cases h : t ≤ b
    · simpa only [h, ↓reduceIte] using hf.lab t ⟨ht.1, h⟩
    · simpa only [h, ↓reduceIte] using hg.lab t ⟨(not_le.mp h).le, ht.2⟩

private theorem attach (hd : IsClosed D) (hz : Continuous z) (hab : a ≤ b)
    (hbc : b ≤ c) (hf : Run D z ρ a b F) (hg : Run D z ρ b c G) :
    ∃ H, Run D z ρ a c H := by
  obtain ⟨w, hw⟩ := (hf.lab b ⟨hab, le_rfl⟩).change (hg.lab b ⟨le_rfl, hbc⟩)
  exact ⟨_, hf.paste hd hz (hg.swap w) hw⟩

/-- Refine the chart cover on one traversal and splice labels at shared endpoints. -/
theorem first_turn (hd : IsClosed D) (hz : Continuous z)
    (h : ∀ u : Circ, ∃ (U : Set Circ) (g : X → Bool), IsOpen U ∧ u ∈ U ∧
      ContinuousOn g (D ∩ z ⁻¹' U) ∧ Labels ρ (D ∩ z ⁻¹' U) g) :
    ∃ H, Run D z ρ 0 2 H := by
  choose U g ho hu hc hl using h
  let A (u : Circ) : Set (Icc (0 : ℝ) 2) := (p ∘ Subtype.val) ⁻¹' U u
  have hA (u) : IsOpen (A u) := (ho u).preimage (cp.comp continuous_subtypeVal)
  have hcv : univ ⊆ ⋃ u, A u := fun t _ => mem_iUnion.mpr ⟨p t.val, hu _⟩
  obtain ⟨t, ht, hm, ⟨m, htop⟩, he⟩ :=
    exists_monotone_Icc_subset_open_cover_Icc (by norm_num : (0 : ℝ) ≤ 2) hA hcv
  have step (i : ℕ) : ∃ H, Run D z ρ (t i) (t (i + 1)) H := by
    obtain ⟨u, hs⟩ := he i
    have sub (r : ℝ) (hr : r ∈ Icc (t i).val (t (i + 1)).val) :
        level D z r ⊆ D ∩ z ⁻¹' U u := by
      intro x hx
      have h' : r ∈ Icc (0 : ℝ) 2 :=
        ⟨(t i).property.1.trans hr.1, hr.2.trans (t (i + 1)).property.2⟩
      have hh : p r ∈ U u := hs (show (⟨r, h'⟩ : Icc (0 : ℝ) 2) ∈ _ from ⟨hr.1, hr.2⟩)
      exact ⟨hx.1, show z x ∈ U u from hx.2.symm ▸ hh⟩
    exact ⟨g u ∘ Prod.snd, (hc u).comp continuous_snd.continuousOn
      (fun _ hw => sub _ hw.1 hw.2), fun _ hr => (hl u).restrict (sub _ hr)⟩
  have aux (i : ℕ) : ∃ H, Run D z ρ 0 (t (i + 1)) H := by
    induction i with
    | zero => simpa only [ht] using step 0
    | succ i ih =>
      obtain ⟨F, hf⟩ := ih
      obtain ⟨G, hg⟩ := step (i + 1)
      exact attach hd hz (t (i + 1)).property.1 (hm (Nat.le_succ _)) hf hg
  simpa only [htop (m + 1) (Nat.le_succ _)] using aux m

/-- The discrepancy after one turn is a single bit, which cancels when repeated. -/
theorem twice (hd : IsClosed D) (hz : Continuous z) (hf : Run D z ρ 0 2 F) :
    ∃ H, Run D z ρ 0 4 H ∧ ∀ x ∈ level D z 0, H (0, x) = H (4, x) := by
  have per (t : ℝ) : level D z (t - 2) = level D z t := by
    have hh : p (t - 2) = p t := by simp [p]
    simp only [level, hh]
  have h0 : level D z 2 = level D z 0 := by simpa using (per 2).symm
  have lab : Labels ρ (level D z 0) (fun x => F (2, x)) := by
    rw [← h0]
    exact hf.lab 2 (by norm_num)
  obtain ⟨w, hw⟩ := lab.change (hf.lab 0 (by norm_num))
  let G (u : ℝ × X) := F (u.1 - 2, u.2)
  have hg : Run D z ρ 2 4 G := by
    have sub (t : ℝ) (ht : t ∈ Icc (2 : ℝ) 4) : t - 2 ∈ Icc (0 : ℝ) 2 :=
      ⟨by linarith [ht.1], by linarith [ht.2]⟩
    constructor
    · exact hf.cont.comp (f := fun u : ℝ × X => (u.1 - 2, u.2))
        ((continuous_fst.sub continuous_const).prodMk continuous_snd).continuousOn
        fun u hu => ⟨sub _ hu.1, (per u.1).symm ▸ hu.2⟩
    · intro t ht
      rw [← per t]
      exact hf.lab _ (sub t ht)
  have seam (x) (hx : x ∈ level D z 2) : F (2, x) = (G (2, x) ^^ w) := by
    simpa only [G, sub_self] using hw x (h0 ▸ hx)
  refine ⟨_, hf.paste hd hz (hg.swap w) seam, ?_⟩
  intro x hx
  norm_num [G]
  rw [hw x hx, Bool.xor_assoc, Bool.xor_self, Bool.xor_false]

end TopologyByExample.OpenProblems.Solutions.TbeOp0336
