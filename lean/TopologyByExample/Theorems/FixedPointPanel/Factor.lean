/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanel.Chain
public import TopologyByExample.Theorems.FixedPointIsotopy
import TopologyByExample.Theorems.FixedPointPanel.Stretch
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Factoring an isotopy of an arc into panel moves

A three-dimensional chart puts the initial arc along the first
axis. The chart may move with an ambient isotopy fixing open
neighbourhoods of the endpoints. The parameter interval is kept
fixed in the factorisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

open TorusTrick
open scoped unitInterval

variable {X : Type} [TopologicalSpace X] {e : E → X}
  {W O : Set X} {β γ : ℝ → X}

/-- Factor the motion into panels, allowing arbitrary additional
stationary open sets along the arc. Values outside the unit interval
are kept unchanged. -/
theorem factor_relative [T2Space X] (he : IsOpenEmbedding e)
    (hβ : EqOn β (e ∘ axis) (Icc 0 1)) (G : Isotopy X) (hW : IsOpen W) (h₀ : β 0 ∈ W) (h₁ : β 1 ∈ W)
    (hfix : ∀ t x, x ∈ W → G.map t x = x)
    (hO : IsOpen O) (ho : ∀ t s, s ∈ Ioo (0 : ℝ) 1 → β s ∉ W → G.map t (β s) ∈ O)
    (hγ : EqOn γ (G.map 1 ∘ β) (Icc 0 1)) (hout : EqOn β γ (Icc 0 1)ᶜ) :
    Relation.ReflTransGen (Move O) β γ := by
  let F (t : I) := G.map t ∘ e
  let arc (t : I) (s : ℝ) := if s ∈ Ioo (0 : ℝ) 1 then G.map t (β s) else β s
  have harc (t : I) : EqOn (arc t) (G.map t ∘ β) (Icc 0 1) := by
    intro s hs
    by_cases hi : s ∈ Ioo (0 : ℝ) 1
    · exact ite_eq_left hi
    have hw : β s ∈ W := by
      rcases hs.1.eq_or_lt with h | h
      · exact h ▸ h₀
      rcases hs.2.eq_or_lt with h' | h'
      · exact h'.symm ▸ h₁
      exact (hi ⟨h, h'⟩).elim
    exact (ite_eq_right hi).trans (hfix t _ hw).symm
  have harc' (t u : I) : EqOn (arc t) (arc u) (Ioo (0 : ℝ) 1)ᶜ := by
    intro s hs
    simp only [arc, ite_eq_right (show s ∉ Ioo (0 : ℝ) 1 from hs)]
  have hstart : arc 0 = β := by
    funext s
    simp [arc, G.start]
  have hfinish : arc 1 = γ := by
    funext s
    by_cases hs : s ∈ Icc (0 : ℝ) 1
    · exact (harc 1 hs).trans (hγ hs).symm
    exact (harc' 1 0 (fun hh ↦ hs (Ioo_subset_Icc_self hh))).trans
      ((congrFun hstart s).trans (hout hs))
  have hF (t : I) : IsOpenEmbedding (F t) := (G.map t).isOpenEmbedding.comp he
  have hcont : Continuous (fun p : I × E ↦ F p.1 p.2) :=
    G.continuous.comp (continuous_fst.prodMk (he.continuous.comp continuous_snd))
  have hw (t u : I) (x) (hx : x ∈ e ⁻¹' W) : F u x = F t x :=
    (hfix u _ hx).trans (hfix t _ hx).symm
  have hactive (t : I) (s : ℝ) (hs : s ∈ Ioo (0 : ℝ) 1) (hx : axis s ∉ e ⁻¹' W) :
      F t (axis s) ∈ O := by
    have heq := hβ (Ioo_subset_Icc_self hs)
    change G.map t ((e ∘ axis) s) ∈ O
    rw [← heq]
    apply ho t s hs
    rwa [heq]
  have hh (t : I) : EqOn (arc t) (F t ∘ axis) (Icc 0 1) :=
    fun s hs ↦ (harc t hs).trans (congrArg (G.map t) (hβ hs))
  have h0 := hβ (left_mem_Icc.mpr zero_le_one)
  have h1 := hβ (right_mem_Icc.mpr zero_le_one)
  have h := chain hF hcont (hW.preimage he.continuous) hw
    (show (e ∘ axis) 0 ∈ W from h0 ▸ h₀) (show (e ∘ axis) 1 ∈ W from h1 ▸ h₁)
    hO hactive hh harc' 0 1
  rwa [hstart, hfinish] at h

assert_standard_axioms factor_relative

/-- Two extensions to the real line of the same parametrised arc
differ by a pair of opposite panels, if its interior is in the
prescribed open set. -/
theorem change_exterior (he : IsOpenEmbedding e) (hβ : EqOn β (e ∘ axis) (Icc 0 1))
    (hO : IsOpen O) (ho : ∀ s ∈ Ioo (0 : ℝ) 1, β s ∈ O)
    (heq : EqOn β γ (Icc 0 1)) : Relation.ReflTransGen (Move O) β γ := by
  obtain ⟨a, ha, ha'⟩ := exists_between (zero_lt_one : (0 : ℝ) < 1)
  obtain ⟨b, hab, hb⟩ := exists_between ha'
  obtain ⟨m, hma, hmb⟩ := reparametrize zero_lt_one hab
  have hm {s} (hs : |m.symm s| ≤ 1) : s ∈ Ioo (0 : ℝ) 1 := by
    have ht := (parameter_closed m s).mpr hs
    rw [hma, hmb] at ht
    exact ⟨ha.trans_le ht.1, ht.2.trans_lt hb⟩
  have ho' (s : ℝ) (hs : |s| ≤ 1) : axis (m s) ∈ e ⁻¹' O := by
    have hv := hm (show |m.symm (m s)| ≤ 1 by rwa [OrderIso.symm_apply_apply])
    change (e ∘ axis) (m s) ∈ O
    rw [← hβ (Ioo_subset_Icc_self hv)]
    exact ho _ hv
  obtain ⟨c, H, hc, hc', hH, hin, _⟩ :=
    fit (hO.preimage he.continuous) isOpen_univ zero_lt_one 1 m ho'
      (mem_univ _) (mem_univ _)
  have hβ' (s : ℝ) (hs : s ∈ Icc 0 1) : β s = (e ∘ H) (axis (m.symm s)) := by
    rw [hβ hs, comp_apply, comp_apply, hH, OrderIso.apply_symm_apply]
  have hclear (x : E) (hx : ‖x‖ < 1) (u : ℝ) (hu : u ∈ Icc 0 1)
      (hy : 1 ≤ |m.symm u|) : (e ∘ H) x ≠ β u := by
    rw [hβ' u hu]
    intro h
    rw [(he.comp H.isOpenEmbedding).injective h, norm_axis] at hx
    exact hx.not_ge hy
  obtain ⟨η, h₁, h₂⟩ := two_panels hc hc' m (hma.symm ▸ ha) (hmb.symm ▸ hb)
    (he.comp H.isOpenEmbedding) (O := O) hin (G := .refl E) (fun _ _ ↦ rfl)
    (fun s hs ↦ hβ' s (Ioo_subset_Icc_self (hm hs)))
    (fun s hs ↦ (heq (Ioo_subset_Icc_self (hm hs))).symm.trans
      (hβ' s (Ioo_subset_Icc_self (hm hs)))) (fun _ hu _ ↦ heq hu) hclear
  exact .tail (.single h₁) h₂

/-- Factor an ambient isotopy of a straightened arc relative to
open neighbourhoods of both endpoints into finitely many panels. -/
theorem factor [T2Space X] (he : IsOpenEmbedding e)
    (hβ : EqOn β (e ∘ axis) (Icc 0 1)) (G : Isotopy X) (hW : IsOpen W) (h₀ : β 0 ∈ W) (h₁ : β 1 ∈ W)
    (hfix : ∀ t x, x ∈ W → G.map t x = x)
    (hO : IsOpen O) (ho : ∀ t s, s ∈ Ioo (0 : ℝ) 1 → G.map t (β s) ∈ O)
    (hγ : EqOn γ (G.map 1 ∘ β) (Icc 0 1)) :
    Relation.ReflTransGen (Move O) β γ := by
  let η (s : ℝ) := if s ∈ Icc (0 : ℝ) 1 then β s else γ s
  have hη : EqOn β η (Icc 0 1) := fun _ hs ↦ (ite_eq_left hs).symm
  have ho' (s : ℝ) (hs : s ∈ Ioo 0 1) : β s ∈ O := by
    rw [← G.start (β s)]
    exact ho 0 s hs
  refine (change_exterior he hβ hO ho' hη).trans
    (factor_relative he (hη.symm.trans hβ) G hW ?_ ?_ hfix hO ?_ ?_ ?_)
  · rwa [← hη (left_mem_Icc.mpr zero_le_one)]
  · rwa [← hη (right_mem_Icc.mpr zero_le_one)]
  · intro t s hs _
    rw [← hη (Ioo_subset_Icc_self hs)]
    exact ho t s hs
  · intro s hs
    rw [hγ hs, comp_apply, comp_apply, hη hs]
  · exact fun _ hs ↦ ite_eq_right hs

assert_standard_axioms factor

end TopologyByExample.FixedPointIndex.Panel
