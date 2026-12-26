/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Rows
public import TopologyByExample.Forcing.PointKept.Sequence
import TopologyByExample.Forcing.MeasuredQSet.OneStep
import TopologyByExample.Forcing.MeasuredQSet.Trivial
import TopologyByExample.Forcing.PointKept.Keeps
import TopologyByExample.Forcing.PointKept.OneStep
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# The splitting posets with measured creatures keep the tests with values

The splitting posets with measured creatures have the one-step property for the tests with values
of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionForcing PartitionTight Encodable ProperIteration Filter
open MeasuredModel CreatureModel CreatureQSet CreatureQSet.Params PointKept RandomKept
open RandomGuess hiding Table Le

variable {M : CTM.{u}} {U : ZFSet.{u} → Set ℕ} {D : Params M.carrier} {ι r δ : ZFSet.{u}}

/-- The bound for the number of fixed points in the systems of measured creatures. -/
private theorem fix_eq (hD : IsMeasured M U D) : D.sys.fix = patt := by
  have key {N N' : ℕ → ℕ} {r r' : ℕ → ℕ → ℕ → Prop} {s : System Num.P N Num.C r}
      {s' : System Num.P N' Num.C r'} (hN : N = N') (hr : r = r') (h : s ≍ s') :
      s.fix = s'.fix := by
    subst hN hr
    rw [eq_of_heq h]
  obtain ⟨r, h, hr, hs⟩ := hD.system
  exact key hD.labels hr hs

/-- Late functions avoid the slalom. -/
private theorem avoid (hb : IsBase M.carrier ι r U) (hx : D.x = functions M.carrier U)
    (hδ : δ ∈ aleph1In M.carrier) :
    ∀ α ∈ aleph1In M.carrier, α ∉ δ → ∀ᶠ j in atTop, D.pt α j ∉ slalom (U δ) j := by
  intro α hα hαδ
  filter_upwards [hb.misses_slalom hδ hα hαδ] with j hj
  have h1 := (pair_mem_x (D := D) hα (j := j)).mpr rfl
  rw [hx] at h1
  obtain ⟨-, v, hv, he⟩ := mem_functions.mp h1
  exact zfNat_injective he ▸ hj v hv

section Settings

variable {W : CTM.{u}} {Q : ForcingPoset W.carrier} {z : ZFSet.{u}}

/-- The system for the tests with values belongs to every larger model. -/
private theorem isIn_baseSystem (hb : IsBase M.carrier ι r U) (hMW : M.carrier ⊆ W.carrier)
    (hδ : δ ∈ aleph1In M.carrier) : (baseSystem M.carrier U δ).IsIn W.carrier := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := hb.isIn hδ
  exact ⟨hMW h1, hMW h2, hMW h3, hMW h4, hMW h5, hMW h6, hMW h7, hMW h8⟩

/-- **Tests with values.** The poset has the one-step property for the tests with values of the
ground model if in each submodel there are parameters which give it, and if the late functions avoid
the slalom. -/
theorem oneStepR_values_of_settings {M : CTM.{u}} {U : ZFSet.{u} → Set ℕ} {ι r₀ δ O J : ZFSet.{u}}
    (hb : IsBase M.carrier ι r₀ U) (hMW : M.carrier ⊆ W.carrier)
    (h1W : aleph1In W.carrier = aleph1In M.carrier) (hδ : δ ∈ aleph1In M.carrier)
    (hOJ : ∀ (y : ℕ → Bool) (W' : ℕ → Set ℕ) (δ : ZFSet.{u}),
      MergesR (valueTests M.carrier y W' δ) rates O J)
    (hz : ∀ θ N, PPointLimit.Model W.carrier θ N → z ∈ N → primSet ∈ N ∧ O ∈ N ∧ J ∈ N)
    (h : ∀ θ N, ArithModel W.carrier θ N → Q.P ∈ N → z ∈ N →
      ∃ (V : Set ZFSet.{u}) (_ : TransitiveModel V) (D : Params V) (Y H : ZFSet.{u})
        (hS : Setting D W.carrier ZFSet.omega Y H θ N id),
          D.poset hS.sub hS.T_mem hS.Y_mem = Q ∧ (∀ i, D.sys.fix i ≤ patt i) ∧
            ∀ α ∈ aleph1In V, α ∉ δ → ∀ᶠ j in atTop, D.pt α j ∉ MeasuredModel.slalom (U δ) j) :
    OneStepR W (baseSystem M.carrier U δ) rates Q z := by
  classical
  have hT := isIn_baseSystem hb hMW hδ
  intro θ N Λ Γ r g c n hθ hreg h1 hpowθ hN hPc hPo hzN hTN hRN hg hΓN _ hΓ hR hrN _ hi hf
  have hm : PPointLimit.Model W.carrier θ N := ⟨hθ, hreg, h1, hN⟩
  obtain ⟨hprim, hON, hJN⟩ := hz θ N hm hzN
  obtain ⟨V, _, D, Y, H, hS, rfl, hfix, havoid⟩ := h θ N ⟨hm, hprim⟩ hPc hzN
  have hBase : baseSystem M.carrier U δ =
      valueTests W.carrier (ptY (U δ)) (MeasuredModel.slalom (U δ)) δ := by
    unfold baseSystem valueTests
    rw [h1W]
  have h𝒱 := arithClosed_reals (V := W.carrier)
  have hU : U δ ∈ reals W.carrier := hMW (hb.real δ hδ).1
  have hUA := ar_mem hU
  have hpair := Primrec₂.natPair
  have hy : {i | ptY (U δ) i = true} ∈ reals W.carrier := by
    have : Ar (reals W.carrier) fun n : ℕ ↦ Nat.pair 0 n ∈ U δ := by arith h𝒱 [hUA, hpair]
    unfold Ar at this
    have : {n : ℕ | Nat.pair 0 n ∈ U δ} ∈ reals W.carrier := by simpa using this
    exact Eq.mp (congrArg (· ∈ reals W.carrier) (Set.ext fun n ↦ decide_eq_true_iff.symm)) this
  have hW : Ar (reals W.carrier) fun p : ℕ × ℕ ↦ p.2 ∈ MeasuredModel.slalom (U δ) p.1 := by
    simp only [MeasuredModel.slalom, slot, row, Set.mem_ofPred_eq]
    arith h𝒱 [hUA, hpair]
  have hM := hOJ (ptY (U δ)) (MeasuredModel.slalom (U δ)) δ
  change MergesR (baseSystem M.carrier U δ) rates O J at hM
  rw [hBase] at hT hTN hg hΓ hi hf hM ⊢
  exact exists_keepsAtR hS hfix hpowθ (h1W ▸ hδ) havoid hy hW hT hTN hRN hON hJN hM hg hΓ hΓN hR hrN
    hi hf

end Settings

/-- **The splitting posets with measured creatures have the one-step property for the tests with
values of the ground model.** -/
theorem keepsValues (hD : IsMeasured M U D) : KeepsValues M U D := by
  obtain ⟨ι, r₀, hb⟩ := hD.base
  obtain ⟨O, hO, J, hJ, hOJ⟩ := exists_mergesR M.carrier
  refine ⟨pack [params D, O, J], pack_mem (by simp [params_mem, hO, hJ]), ?_⟩
  intro V hMV ha δ hδ κ hκ hκr hκ1 d g hd hg hpow
  replace hκ := hMV hκ
  -- The set of indices is arbitrary.
  suffices key : ∀ {Y : ZFSet.{u}} (hY : Y ∈ V.carrier),
      powersetIn V.carrier (powersetIn V.carrier (D.poset hMV omega_mem hY).P) ∈
        heredCardLtIn V.carrier κ → OneStepR V (baseSystem M.carrier U δ) rates
          (D.poset hMV omega_mem hY) (ZFSet.pair (pack [params D, O, J])
            (heredCardLtIn V.carrier κ)) from by
    intro θ N Λ Γ r g c n
    exact key _ hpow
  clear hpow
  intro Y hY hpow
  by_cases hv : D.Valid V.carrier
  swap
  · exact oneStepR_of_trivial (fun p hp ↦ eq_full_of_not_valid hMV hv hp)
      (isIn_baseSystem hb hMV hδ) rfl _
  have hpk {θ N} (hm : PPointLimit.Model V.carrier θ N)
      (hz : ZFSet.pair (pack [params D, O, J]) (heredCardLtIn V.carrier κ) ∈ N) :
      params D ∈ N ∧ O ∈ N ∧ J ∈ N := by
    simpa using mem_of_pack_mem hm
      (elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hz).1
  refine oneStepR_values_of_settings hb hMV ha hδ hOJ (fun θ N hm hz ↦
    ⟨mem_of_pack_mem hm (hpk hm hz).1 _ (.head _), (hpk hm hz).2⟩) fun θ N hA hPc hz ↦ ?_
  have hm := hA.model
  have h𝒩 := hA.arithClosed
  obtain ⟨Y', hS, he⟩ := exists_setting hD.labels hD.thins (narrow_fix hD) hMV hv hκ hκr hκ1 hY
    hpow hm hPc (elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hz).2 (hpk hm hz).1
    (l := id) (by simp only [id]; arith h𝒩)
  exact ⟨_, _, D, Y', _, hS, he, fun i ↦ (congrFun (fix_eq hD) i).le, avoid hb hD.functions hδ⟩

end TopologyByExample.Forcing.MeasuredQSet
