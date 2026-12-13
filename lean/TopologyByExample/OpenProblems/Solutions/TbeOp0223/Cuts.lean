/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpOrdinal.Main
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

/-!
# Finite cut tests in pointwise function spaces over compact ordinals

Test both sides of a finite family of cuts. The oscillation of the center on any
interval is bounded by that of each function passing the test, up to the test error.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open TopologyByExample.CpOrdinal TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0223

variable {K X : Type} [CompleteLinearOrder K] [SuccOrder K]
  [TopologicalSpace K] [OrderTopology K] [TopologicalSpace X]

/-- An estimate on the oscillation over the entire interval between two arguments. -/
def Controlled (f g : K → ℝ) (ε : ℝ) : Prop :=
  ∀ s t, ∃ u ∈ uIcc s t, ∃ v ∈ uIcc s t,
    |g s - g t| ≤ |f u - f v| + 4 * ε

omit [TopologicalSpace K] [OrderTopology K] in
private theorem cut_estimate {g f : K → ℝ} {ε : ℝ} (F : Finset K)
    (hF : ∀ a b, a ≤ b → |g a - g b| ≥ ε → ∃ i ∈ F, a ≤ i ∧ i < b)
    (h : ∀ i ∈ F, |f i - g i| < ε ∧ |f (Order.succ i) - g (Order.succ i)| < ε)
    (hε : 0 < ε) (s t : K) (hst : s ≤ t) :
    ∃ u ∈ Icc s t, ∃ v ∈ Icc s t, |g s - g t| ≤ |f u - f v| + 4 * ε := by
  let A := F.filter fun i => s ≤ i ∧ i < t
  by_cases hA : A.Nonempty
  · let i := A.min' hA
    let j := A.max' hA
    have hi : i ∈ A := A.min'_mem hA
    have hj : j ∈ A := A.max'_mem hA
    obtain ⟨hiF, hsi, hit⟩ := Finset.mem_filter.mp hi
    obtain ⟨hjF, hsj, hjt⟩ := Finset.mem_filter.mp hj
    have hit' : Order.succ j ≤ t := Order.succ_le_of_lt hjt
    have hgi : |g s - g i| < ε := by
      by_contra! hn
      obtain ⟨k, hk, hsk, hki⟩ := hF s i hsi hn
      exact hki.not_ge (A.min'_le _ (Finset.mem_filter.mpr ⟨hk, hsk, hki.trans hit⟩))
    have hgj : |g (Order.succ j) - g t| < ε := by
      by_contra! hn
      obtain ⟨k, hk, hjk, hkt⟩ := hF _ t hit' hn
      have hlt := Order.lt_succ_of_not_isMax (not_isMax_of_lt hjt)
      exact (hlt.trans_le hjk).not_ge
        (A.le_max' _ (Finset.mem_filter.mpr ⟨hk, hsj.trans (Order.le_succ j) |>.trans hjk, hkt⟩))
    refine ⟨i, ⟨hsi, hit.le⟩, Order.succ j, ⟨hsj.trans (Order.le_succ _), hit'⟩, ?_⟩
    have h₁ := abs_lt.mp hgi
    have h₂ := abs_lt.mp hgj
    have h₃ := abs_lt.mp (h i hiF).1
    have h₄ := abs_lt.mp (h j hjF).2
    have h₅ := abs_le.mp (le_refl |f i - f (Order.succ j)|)
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  · have hst' : |g s - g t| < ε := by
      by_contra! hn
      obtain ⟨i, hi, hs, ht⟩ := hF s t hst hn
      exact hA ⟨i, Finset.mem_filter.mpr ⟨hi, hs, ht⟩⟩
    exact ⟨s, left_mem_Icc.mpr hst, s, left_mem_Icc.mpr hst,
      by rw [sub_self, abs_zero]; linarith⟩

/-- Choose a pointwise open test at `g` with precision `ε`. -/
theorem exists_test (e : K ≃ₜ X) (g : CpSpace X) {ε : ℝ} (hε : 0 < ε) :
    ∃ V : Set (CpSpace X), IsOpen V ∧ g ∈ V ∧
      ∀ f ∈ V, |f.val (e ⊥) - g.val (e ⊥)| < ε ∧
        Controlled (f.val ∘ e) (g.val ∘ e) ε := by
  classical
  let G := g.val ∘ e
  obtain ⟨F, _, hF⟩ := exists_finite_sep G (g.property.comp e.continuous) ε univ
    (fun s t h => by
      rcases lt_trichotomy s t with hst | hst | hst
      · exact ⟨s, mem_univ _, by simp [hst.not_ge]⟩
      · subst t; simp [hε.not_ge] at h
      · exact ⟨t, mem_univ _, by simp [hst.not_ge]⟩)
  have hsep (a b : K) (hab : a ≤ b) (h : |G a - G b| ≥ ε) :
      ∃ i ∈ F, a ≤ i ∧ i < b := by
    obtain ⟨i, hi, hne⟩ := hF a b h
    by_cases hai : a ≤ i
    · exact ⟨i, hi, hai, lt_of_not_ge fun hbi => hne (propext ⟨fun _ => hbi, fun _ => hai⟩)⟩
    · exact (hne (propext ⟨fun h => (hai h).elim, fun h => hab.trans h⟩)).elim
  let B (i : K) := {f : CpSpace X | |f.val (e i) - G i| < ε}
  have ho (i : K) : IsOpen (B i) := by
    have he : Continuous (fun f : CpSpace X => f.val (e i)) :=
      (continuous_apply (e i)).comp continuous_subtypeVal
    exact isOpen_lt (he.sub (continuous_const (y := G i))).abs continuous_const
  have hg (i : K) : g ∈ B i := by simpa [B, G] using hε
  refine ⟨B ⊥ ∩ ⋂ i ∈ F, B i ∩ B (Order.succ i), (ho _).inter
    (isOpen_biInter_finset fun i _ => (ho i).inter (ho _)),
    ⟨hg _, mem_iInter₂.mpr fun i _ => ⟨hg i, hg _⟩⟩, ?_⟩
  intro f hf
  have ht := cut_estimate (f := f.val ∘ e) F hsep (fun i hi => mem_iInter₂.mp hf.2 i hi) hε
  refine ⟨hf.1, fun s t => ?_⟩
  rcases le_total s t with h | h
  · rw [uIcc_of_le h]
    exact ht s t h
  · rw [uIcc_comm, uIcc_of_le h, abs_sub_comm (g.val ∘ e <| s)]
    exact ht t s h

end TopologyByExample.OpenProblems.Solutions.TbeOp0223
