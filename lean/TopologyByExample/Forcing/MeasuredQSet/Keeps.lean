/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Rows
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

/-- **The splitting posets with measured creatures have the one-step property for the tests with
values of the ground model.** -/
theorem keepsValues (hD : IsMeasured M U D) : KeepsValues M U D := by
  classical
  obtain ⟨ι, r₀, hb⟩ := hD.base
  obtain ⟨O, hO, J, hJ, hOJ⟩ := exists_mergesR M.carrier
  refine ⟨pack [primSet, D.full, D.β, D.E, D.x, aleph1In M.carrier, lengths, extensions,
    PointKept.codeSet, O, J], pack_mem (by simp [primSet_mem, Params.full_mem, D.β_mem, D.E_mem,
      D.family.mem, aleph1In_mem, lengths_mem, extensions_mem, PointKept.codeSet_mem, hO, hJ]), ?_⟩
  intro V hMV ha δ hδ κ hκ hκr hκ1 d g hd hg hpow
  replace hκ := hMV hκ
  have hT₀ := hb.isIn hδ
  have hT : (baseSystem M.carrier U δ).IsIn V.carrier := by
    obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := hT₀
    exact ⟨hMV h1, hMV h2, hMV h3, hMV h4, hMV h5, hMV h6, hMV h7, hMV h8⟩
  -- The set of indices is arbitrary.
  suffices key : ∀ {Y : ZFSet.{u}} (hY : Y ∈ V.carrier),
      powersetIn V.carrier (powersetIn V.carrier (D.poset hMV omega_mem hY).P) ∈
        heredCardLtIn V.carrier κ → OneStepR V (baseSystem M.carrier U δ) rates
          (D.poset hMV omega_mem hY) (ZFSet.pair (pack [primSet, D.full, D.β, D.E, D.x,
            aleph1In M.carrier, lengths, extensions, PointKept.codeSet, O, J])
              (heredCardLtIn V.carrier κ)) from by
    intro θ N Λ Γ r g c n
    exact key _ hpow
  clear hpow
  intro Y hY hpow
  by_cases hv : D.Valid V.carrier
  swap
  · exact oneStepR_of_trivial (fun p hp ↦ eq_full_of_not_valid hMV hv hp) hT rfl _
  rename_i θ N Λ Γ r g c n
  intro hθ hreg h1 hpowθ hN hPc hPo hz hTN hRN hg hΓN _ hΓ hR hrN _ hi hf
  have hm : PPointLimit.Model V.carrier θ N := ⟨hθ, hreg, h1, hN⟩
  obtain ⟨hz0, hHN⟩ := elemSubmodel_pair_proj_mem hθ hreg hN.2.2 hz
  have hpk := mem_of_pack_mem hm hz0
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hpk
  obtain ⟨hprim, hfull, hβ, hE, hxN, hΩ, hlen, hext, hcode, hON, hJN⟩ := hpk
  have hA : ArithModel V.carrier θ N := ⟨hm, hprim⟩
  have hCW : D.conds V.carrier ZFSet.omega Y ∈ V.carrier := conds_mem hMV omega_mem hY
  have hpC := powersetIn_mem hCW
  have htr := heredCardLtIn_isTransitive hκ hκr.1
  have hCH : D.conds V.carrier ZFSet.omega Y ∈ heredCardLtIn V.carrier κ :=
    htr.mem_trans ((mem_powersetIn hCW).mpr ⟨hCW, fun _ h ↦ h⟩)
      (htr.mem_trans ((mem_powersetIn hpC).mpr ⟨hpC, fun _ h ↦ h⟩) hpow)
  have hL := large_heredCardLtIn hκr hκ
    (hκr.1.1.isTransitive.mem_trans omega_mem_aleph1In hκ1) hCH
  obtain ⟨Y', hY', he⟩ := exists_target_mem hA hMV hv hL hY hPc hHN hfull hβ hE hΩ hlen hext
  have hY'V := hm.trans hY'
  have hωN := hA.omega
  have h𝒩 := hA.arithClosed
  have hS : Setting D V.carrier ZFSet.omega Y' (heredCardLtIn V.carrier κ) θ N id := by
    refine ⟨hMV, omega_mem, hY'V, hA, hv, he.symm ▸ hL, ⟨?_, hHN, hfull, hβ, hE, hΩ, hωN, hY', hωN,
      hA.nat 0, hlen, hext, hcode, prod_mem_submodel hm hωN hωN, prod_mem_submodel hm hΩ hωN,
      prod_mem_submodel hm ?_ hHN⟩, hxN, by simp only [id]; arith h𝒩, hD.labels, hD.thins,
      narrow_fix hD⟩
    · exact (congrArg (· ∈ N) he).mpr hPc
    · exact (congrArg (· ∈ N) he).mpr hPc
  have hQ := poset_congr hMV (omega_mem (M := V.carrier)) hY hY'V he
  have hBase : baseSystem M.carrier U δ =
      valueTests V.carrier (ptY (U δ)) (slalom (U δ)) δ := by
    unfold baseSystem valueTests
    rw [ha]
  have h𝒱 := arithClosed_reals (V := V.carrier)
  have hU : U δ ∈ reals V.carrier := hMV (hb.real δ hδ).1
  have hUA := MeasuredQSet.ar_mem hU
  have hpair := Primrec₂.natPair
  have hy : {i | ptY (U δ) i = true} ∈ reals V.carrier := by
    have : Ar (reals V.carrier) fun n : ℕ ↦ Nat.pair 0 n ∈ U δ := by arith h𝒱 [hUA, hpair]
    unfold Ar at this
    have : {n : ℕ | Nat.pair 0 n ∈ U δ} ∈ reals V.carrier := by simpa using this
    exact Eq.mp (congrArg (· ∈ reals V.carrier) (Set.ext fun n ↦ decide_eq_true_iff.symm)) this
  have hW : Ar (reals V.carrier) fun p : ℕ × ℕ ↦ p.2 ∈ MeasuredModel.slalom (U δ) p.1 := by
    simp only [MeasuredModel.slalom, slot, row, Set.mem_ofPred_eq]
    arith h𝒱 [hUA, hpair]
  have hM := hOJ (ptY (U δ)) (MeasuredModel.slalom (U δ)) δ
  change MergesR (baseSystem M.carrier U δ) rates O J at hM
  rw [hBase] at hT hTN hg hΓ hi hf hM ⊢
  have key := exists_keepsAtR (Γ := Γ) (Λ := Λ) (r := r) (g := g) (c := c) (n := n) hS
    (fun i ↦ (congrFun (fix_eq hD) i).le) (by rw [he]; exact hpowθ) (ha ▸ hδ)
    (avoid hb hD.functions hδ) hy hW hT hTN hRN hON hJN hM hg
  rw [hQ] at key
  exact key hΓ hΓN hR hrN hi hf

end TopologyByExample.Forcing.MeasuredQSet
