/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileTwistSquare
public import TopologyByExample.OpenProblems.Resolved.ProfileTwistDual
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic

/-!
# The square fails to be determined

Consider powers of the first circle coordinate along a rigidity
sequence for the first rotation. They converge on compact sets of the
dense subgroup, since those see only finitely many rotation parameters.
Convergence on all compact sets in the square, however, would force
eventual triviality on a horizontal generator.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.TwistedDetermination


namespace Parameters

noncomputable section

variable (p : Parameters)

def testChar (n : ℤ) : CharDual (p.G × p.G) :=
  ⟨⟨fun z => AddCircle.toCircle (n • p.small z.1),
    AddCircle.continuous_toCircle.comp ((continuous_zsmul _).comp
      (p.small_cont.comp continuous_fst))⟩, fun z w => by
    change AddCircle.toCircle (n • (p.small z.1 + p.small w.1)) =
      AddCircle.toCircle (n • p.small z.1) * AddCircle.toCircle (n • p.small w.1)
    rw [smul_add, AddCircle.toCircle_add]⟩

theorem restricted {b : ℕ → ℤ} (hb : Tendsto (fun n => b n • p.u.val) atTop (𝓝 0)) :
    Tendsto (fun n => rest p.D (p.testChar (b n))) atTop (𝓝 (rest p.D (p.testChar 0))) := by
  have hi : IsInducing (Subtype.val : CharDual p.D → C(p.D,Circle)) := ⟨rfl⟩
  apply hi.tendsto_nhds_iff.mpr
  rw [ContinuousMap.tendsto_nhds_compactOpen]
  intro K hk U hu h
  rcases K.eq_empty_or_nonempty with rfl | ⟨z,hz⟩
  · exact Eventually.of_forall fun _ => mapsTo_empty _ _
  have hU : AddCircle.toCircle (0:T) ∈ U := by
    have hx : AddCircle.toCircle ((0:ℤ) • p.small z.val.1) ∈ U := h hz
    rwa [zero_smul] at hx
  obtain ⟨F, hf, he⟩ := p.finite_shared hk
  have ha : ∀ᶠ n in atTop, ∀ a ∈ F, AddCircle.toCircle (a • (b n • p.u.val)) ∈ U :=
    (eventually_all_finite hf).mpr fun a _ =>
      (((AddCircle.continuous_toCircle.comp (continuous_zsmul a)).tendsto _).comp hb)
        (hu.mem_nhds (by simpa using hU))
  filter_upwards [ha] with n hn
  intro w hw
  obtain ⟨a, ha, ha'⟩ := he w hw
  change AddCircle.toCircle (b n • p.small w.val.1) ∈ U
  rw [ha', smul_comm]
  exact hn a ha

theorem rigidity :
    ∃ b : ℕ → ℤ, (∀ n, b n ≠ 0) ∧ Tendsto (fun n => b n • p.u.val) atTop (𝓝 0) := by
  obtain ⟨a, φ, hφ, h⟩ :=
    CompactSpace.tendsto_subseq (fun n : ℕ => (n : ℤ) • p.u.val)
  refine ⟨fun n => (φ (n+1) : ℤ) - (φ n : ℤ), fun n => ?_, ?_⟩
  · exact sub_ne_zero.mpr (ne_of_gt (by exact_mod_cast hφ (Nat.lt_succ_self n)))
  simpa only [Function.comp_def, sub_smul, sub_self] using
    (h.comp (tendsto_add_atTop_nat 1)).sub h

/-- The twisted group has a dense subgroup of its square failing to determine it. -/
public theorem not_determined_square : ¬ IsDeterminedAbelianGroup (p.G × p.G) := by
  intro h
  obtain ⟨b, hn, hb⟩ := p.rigidity
  obtain ⟨hbij, hc, ho⟩ : Bijective (rest p.D) ∧ Continuous (rest p.D) ∧ IsOpenMap (rest p.D) :=
    h.2.2 p.D p.dense_D
  let e := Equiv.ofBijective (rest p.D) hbij
  have hce : Continuous e.symm := by
    apply (ho.isQuotientMap hc hbij.surjective).continuous_iff.mpr
    change Continuous (e.symm ∘ e)
    simp [continuous_id]
  have ht : Tendsto (fun n => p.testChar (b n)) atTop (𝓝 (p.testChar 0)) := by
    have h' : Tendsto (fun n => e (p.testChar (b n))) atTop (𝓝 (e (p.testChar 0))) :=
      p.restricted hb
    simpa [Function.comp_def] using ((hce.tendsto _).comp h')
  let j : p.G →* p.G × p.G := MonoidHom.inl _ _
  have hj : Continuous j := continuous_id.prodMk continuous_const
  let D := (⊤ : Subgroup p.G)
  have hd : Dense (D : Set p.G) := dense_univ
  let f := pull j hj
  have hf : Continuous f := continuous_pull j hj
  have h' := (((continuous_pull D.subtype continuous_subtypeVal).comp hf).tendsto _).comp ht
  obtain ⟨n, he⟩ := (p.eventually_x hd (f := fun n => f (p.testChar (b n)))
    (χ := f (p.testChar 0)) h').exists
  change AddCircle.toCircle (b n • p.u.val) = AddCircle.toCircle ((0:ℤ) • p.u.val) at he
  exact hn n (p.lin.smul_left_injective p.u (AddCircle.injective_toCircle one_ne_zero he))

end

end Parameters

end TopologyByExample.OpenProblems.Resolved.TwistedDetermination
