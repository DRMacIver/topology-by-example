/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ReflectRows

/-!
# Reflection of real-valued families in the Miller model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MillerReflect

namespace MillerReflect

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private def Test (N : Set ZFSet.{u}) [TransitiveModel N] (F : ZFSet.{u})
    (P : ZFSet.{u} → ZFSet.{u} → Prop) (x α : ZFSet.{u}) : Prop :=
  ∀ a ∈ funsIn N ZFSet.omega (powersetIn N ZFSet.omega), Rows N x a →
    ∀ B ∈ powersetIn N (omegaFunsIn N), ZFSet.pair a B ∈ F → ∀ y ∈ B, P y α

private theorem test_def {F : ZFSet.{u}} (hf : F ∈ N) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hp : Definable2 N P) : Definable2 N (Test N F P) :=
  DefinablePred.ball_const trans (funsIn_mem omega_mem (powersetIn_mem omega_mem))
    (((rows_def (N := N)).reindex (fun | 0 => 1 | _ => 0)).imp
      (DefinablePred.ball_const trans (powersetIn_mem omegaFunsIn_mem)
        ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).toDefinable.imp
          (DefinablePred.ball trans 0 (hp.reindex (fun | 0 => 0 | _ => 4))))))

end MillerReflect

/-- For any assignment F from sequences of sets of naturals to sets of
functions of size at most ℵ₁ in the final extension, there is an initial
stage closed under taking individual members of the assigned sets. -/
theorem millerReflect_approximation (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G) {F : ZFSet.{u}}
    (hFM : F ∈ (M.extend _ hG).carrier)
    (hFunc : ZFSet.IsFunc (funsIn (M.extend _ hG).carrier ZFSet.omega
      (powersetIn (M.extend _ hG).carrier ZFSet.omega))
      (powersetIn (M.extend _ hG).carrier (omegaFunsIn (M.extend _ hG).carrier)) F)
    (hsmall : ∀ a ∈ funsIn (M.extend _ hG).carrier ZFSet.omega
      (powersetIn (M.extend _ hG).carrier ZFSet.omega),
      HasInjectionIn (M.extend _ hG).carrier (apply F a) (aleph1In (M.extend _ hG).carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ∀ a ∈ funsIn (M.extend _ hG).carrier ZFSet.omega
      (powersetIn (M.extend _ hG).carrier ZFSet.omega), a ∈ (millerReflectStage M hG hα).carrier →
      ∀ b ∈ apply F a, b ∈ (millerReflectStage M hG hα).carrier := by
  let N := (M.extend _ hG).carrier
  have : TransitiveModel N := (M.extend _ hG).model
  let Z := ZFSet.prod ZFSet.omega.{u} ZFSet.omega
  have hz : Z ∈ M.carrier := prod_mem omega_mem omega_mem
  have hc : IsCountableIn M.carrier Z := hasInjectionIn_omega_prod_omega
  let P := Appears M G Z
  let U := funsIn N ZFSet.omega (powersetIn N ZFSet.omega)
  let T := MillerReflect.Test N F P
  have hd : Definable2 N P := appears_def M hG hz
  have hT : Definable2 N T := MillerReflect.test_def hFM hd
  have hB (a) (ha : a ∈ U) := (mem_powersetIn omegaFunsIn_mem).mp
    (apply_mem_codomain hFunc ha)
  have hh (x) (_ : x ∈ powersetIn N Z) : ∃ α ∈ aleph2In M.carrier, T x α := by
    by_cases he : ∃ a ∈ U, Rows N x a
    · obtain ⟨a, ha, hr⟩ := he
      have hp (b) (hb : b ∈ apply F a) : ∃ β ∈ aleph2In M.carrier, P b β := by
        obtain ⟨hbm, hbf⟩ := mem_omegaFunsIn.mp ((hB a ha).2 hb)
        exact appears M hG hCH hz hc hbm hbf.1
      obtain ⟨α, hα, hαp⟩ := uniform M hG hCH (hB a ha).1 (hsmall a ha) hd hp
        (fun _ _ _ _ h ↦ fun hy ↦ Appears.mono M hy h)
      refine ⟨α, hα, fun a' ha' hr' B _ hb ↦ ?_⟩
      have heq := rows_unique ha ha' hr hr'
      subst a'
      exact apply_eq_of_mem (isFunction_of_isFunc hFunc) hb ▸ hαp
    · exact ⟨_, aleph1In_mem_aleph2In, fun a ha hr ↦ (he ⟨a, ha, hr⟩).elim⟩
  obtain ⟨α, hα, _, ht⟩ := MillerReflect.reflect M hG hCH hz hc hT hh
    (fun _ _ _ _ hs h a ha hr B hB he b hb ↦ Appears.mono M (h a ha hr B hB he b hb) hs)
  refine ⟨α, hα, fun a ha ham b hb ↦ ?_⟩
  have haf := ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha).2
  obtain ⟨x, hx, hr⟩ := rows_exist ham haf
  have hp := ht x hx a ha hr _ (apply_mem_codomain hFunc ha)
    (pair_apply_mem (isFunction_of_isFunc hFunc) ((dom_eq_of_isFunc hFunc).symm ▸ ha)) b hb
  exact (appears_iff M hG hα hz (mem_omegaFunsIn.mp ((hB a ha).2 hb)).2.1).mp hp

end TopologyByExample.Forcing
