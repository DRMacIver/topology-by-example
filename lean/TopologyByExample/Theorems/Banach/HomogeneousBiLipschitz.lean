/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HomogeneousSplitting
public import TopologyByExample.Theorems.Banach.BiLipschitz
import Mathlib.Topology.Algebra.Module.Equiv.Pi
import Mathlib.Topology.Algebra.Module.Equiv.Prod

/-!
# Homogeneous bi-Lipschitz equivalence

Real homogeneous bi-Lipschitz homeomorphisms can be chosen to preserve
norms. The resulting equivalence relation is preserved under products,
and admits a splitting theorem for linear maps with a Lipschitz section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open scoped NNReal

namespace TopologyByExample.Banach

/-- Two real normed spaces are related by a homogeneous bi-Lipschitz homeomorphism. -/
def HomogeneousBiLipschitzEquivalent (E F : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] : Prop :=
  ∃ e : E ≃ₜ F, (∀ (r : ℝ) (x : E), e (r • x) = r • e x) ∧
    ∃ C D : ℝ≥0, LipschitzWith C e ∧ LipschitzWith D e.symm

namespace HomogeneousBiLipschitzEquivalent

variable {E F G H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]
  [NormedAddCommGroup H] [NormedSpace ℝ H]

/-- The underlying metric spaces are bi-Lipschitz equivalent. -/
theorem biLipschitzEquivalent (h : HomogeneousBiLipschitzEquivalent E F) :
    BiLipschitzEquivalent E F := by
  obtain ⟨e, -, C, D, he, hi⟩ := h
  exact ⟨e.toEquiv, C, D, he, hi⟩

/-- The equivalence may also be chosen to preserve norms. -/
theorem exists_normPreserving (h : HomogeneousBiLipschitzEquivalent E F) :
    ∃ e : E ≃ₜ F, (∀ (r : ℝ) (x : E), e (r • x) = r • e x) ∧ (∀ x, ‖e x‖ = ‖x‖) ∧
      ∃ C D : ℝ≥0, LipschitzWith C e ∧ LipschitzWith D e.symm := by
  obtain ⟨e, hm, _, _, he, hi⟩ := h
  exact ⟨_, radialHomeomorph_smul e hm, norm_radialHomeomorph e hm, _, _,
    lipschitz_radialHomeomorph e hm he hi,
    lipschitz_radialHomeomorph e.symm (symm_smul_of_homogeneous e hm) hi he⟩

/-- Linear isomorphisms yield homogeneous bi-Lipschitz equivalences. -/
theorem of_equiv (e : E ≃L[ℝ] F) : HomogeneousBiLipschitzEquivalent E F :=
  ⟨e.toHomeomorph, fun r x ↦ map_smul e r x, _, _, e.lipschitzWith, e.symm.lipschitzWith⟩

/-- Identity equivalence. -/
theorem refl (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :
    HomogeneousBiLipschitzEquivalent E E := of_equiv (ContinuousLinearEquiv.refl ℝ E)

/-- Invert a homogeneous bi-Lipschitz equivalence. -/
@[symm]
theorem symm (h : HomogeneousBiLipschitzEquivalent E F) :
    HomogeneousBiLipschitzEquivalent F E := by
  obtain ⟨e, hm, C, D, he, hi⟩ := h
  exact ⟨_, symm_smul_of_homogeneous e hm, D, C, hi, he⟩

/-- Compose homogeneous bi-Lipschitz equivalences. -/
theorem trans (h : HomogeneousBiLipschitzEquivalent E F)
    (k : HomogeneousBiLipschitzEquivalent F G) : HomogeneousBiLipschitzEquivalent E G := by
  obtain ⟨e, hm, _, _, he, hi⟩ := h
  obtain ⟨f, hn, _, _, hf, hj⟩ := k
  exact ⟨e.trans f, fun r x ↦ by rw [Homeomorph.trans_apply, hm, hn]; rfl,
    _, _, hf.comp he, hi.comp hj⟩

/-- Combine two equivalences on product spaces. -/
theorem prodCongr (h : HomogeneousBiLipschitzEquivalent E F)
    (k : HomogeneousBiLipschitzEquivalent G H) :
    HomogeneousBiLipschitzEquivalent (E × G) (F × H) := by
  obtain ⟨e, hm, _, _, he, hi⟩ := h
  obtain ⟨f, hn, _, _, hf, hj⟩ := k
  exact ⟨e.prodCongr f, fun r x ↦ Prod.ext (hm r x.1) (hn r x.2), _, _,
    (he.comp LipschitzWith.prod_fst).prodMk (hf.comp LipschitzWith.prod_snd),
    (hi.comp LipschitzWith.prod_fst).prodMk (hj.comp LipschitzWith.prod_snd)⟩

/-- Split a bounded linear map using any Lipschitz right inverse.
Homogeneity of the given section is unnecessary. -/
theorem of_section (q : E →L[ℝ] F) {s : F → E} {C : ℝ≥0}
    (hs : LipschitzWith C s) (hr : Function.RightInverse s q) :
    HomogeneousBiLipschitzEquivalent E (F × q.ker) := by
  obtain ⟨t, ht, hq, hm⟩ := exists_lipschitz_homogeneous_section q hs hr
  have h : HomogeneousBiLipschitzEquivalent E (q.ker × F) :=
    ⟨_, sectionProdHomeomorph_smul q rfl ht.continuous hq hm,
      lipschitz_sectionProdHomeomorph q rfl ht hq⟩
  exact h.trans (of_equiv (ContinuousLinearEquiv.prodComm ℝ _ _))

/-- A space equivalent to its square is equivalent to all its positive finite powers. -/
theorem finite_power_of_square (h : HomogeneousBiLipschitzEquivalent E (E × E)) (I : Type*)
    [Fintype I] [Nonempty I] : HomogeneousBiLipschitzEquivalent (I → E) E := by
  have hf : ∀ n : ℕ, HomogeneousBiLipschitzEquivalent (Fin (n + 1) → E) E := by
    intro n
    induction n with
    | zero => exact of_equiv (ContinuousLinearEquiv.funUnique (Fin 1) ℝ E)
    | succ n ih =>
      exact (of_equiv (Fin.consEquivL ℝ (fun _ : Fin (n + 2) ↦ E)).symm).trans
        (((refl E).prodCongr ih).trans h.symm)
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Fintype.card_pos (α := I)).ne'
  exact (of_equiv (ContinuousLinearEquiv.piCongrLeft ℝ (fun _ ↦ E)
    (Fintype.equivFinOfCardEq hn))).trans (hf n)

end HomogeneousBiLipschitzEquivalent

end TopologyByExample.Banach
