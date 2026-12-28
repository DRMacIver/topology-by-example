/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Flip
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Split
import TopologyByExample.Forcing.CoherentTree.Truth

/-!
# Reading the partition and the labels along alternative branches

The partition is given by bits at ground-model levels determined by the tables.
Truth gives a common initial segment on which the names of the partition and the
labelling continue to satisfy the cross-partition condition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TreeSplit

open TransitiveModel CoherentTree

/-- The partition determined by reading a specified bit of the branch at each index. -/
def Partition (κ f B i A : ZFSet.{u}) : Prop :=
  ∀ a ∈ κ, ∀ δ ∈ κ, ZFSet.pair a δ ∈ f → (a ∈ A ↔ Bit B δ i)

private theorem partition_def (κ f B i A : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Partition (ρ κ) (ρ f) (ρ B) (ρ i) (ρ A)) :=
  .ball κ (.ball (κ + 1) ((PureDelta0.pair_mem 1 0 (f + 2)).imp
    ((PureDelta0.mem 1 (A + 2)).iff (.bex (B + 2) (.pair_mem 1 (i + 3) 0)))))

/-- The set of indices with positive bit exists in the extension. -/
theorem exists_partition {T : Set ZFSet.{u}} [TransitiveModel T] {κ f B : ZFSet.{u}}
    (hκ : κ ∈ T) (hf : f ∈ T) (hff : ZFSet.IsFunc κ κ f) (hB : B ∈ T) :
    ∃ A ∈ T, A ⊆ κ ∧ Partition κ f B (zfNat 1) A := by
  let A := ZFSet.sep (fun a ↦ ∃ δ ∈ κ, ZFSet.pair a δ ∈ f ∧ Bit B δ (zfNat 1)) κ
  have hi : zfNat.{u} 1 ∈ T := trans omega_mem (zfNat_mem_omega 1)
  have hd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ δ ∈ ρ 1, ZFSet.pair (ρ 0) δ ∈ ρ 2 ∧ Bit (ρ 3) δ (ρ 4)) :=
    .bex 1 ((PureDelta0.pair_mem 1 0 3).and (.bex 4 (.pair_mem 1 6 0)))
  have hA : A ∈ T := sep_mem_of_definable
    ((hd.toDefinable1 (M := T) [κ, f, B, zfNat 1] (by simp [hκ, hf, hB, hi])).of_iff
      fun _ _ ↦ Iff.rfl) hκ
  refine ⟨A, hA, ZFSet.sep_subset, fun a ha δ hδ h ↦
    ⟨fun hx ↦ ?_, fun hb ↦ ZFSet.mem_sep.mpr ⟨ha, δ, hδ, h, hb⟩⟩⟩
  obtain ⟨-, δ', -, h', hb⟩ := ZFSet.mem_sep.mp hx
  exact (isFunction_of_isFunc hff).2 _ _ _ h' h ▸ hb

/-- A condition preserves all cross-partition requirements, with the bits read
from the new generic branch. -/
theorem force_across (N : CTM.{u}) (P : ForcingPoset N.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {κ f R A h : ZFSet.{u}} (hκ : κ ∈ N.carrier) (hf : f ∈ N.carrier)
    (hR : R ∈ N.carrier) (hnR : IsName P.P R) (hA : A ∈ N.carrier) (hnA : IsName P.P A)
    (hh : h ∈ N.carrier) (hnh : IsName P.P h)
    (hp : Partition κ f (genericSet P G) (zfNat 1) (val G A))
    (hfun : ZFSet.IsFunc κ ZFSet.omega (val G h))
    (hx : Across ZFSet.omega κ (val G R) (val G A) (val G h)) :
    ∃ p ∈ G, ∀ H, IsGeneric P H → p ∈ H →
      Partition κ f (genericSet P H) (zfNat 1) (val H A) ∧
      ZFSet.IsFunc κ ZFSet.omega (val H h) ∧
      Across ZFSet.omega κ (val H R) (val H A) (val H h) := by
  let ρ : ℕ → ZFSet.{u}
    | 0 => R
    | 1 => A
    | 2 => h
    | 3 => gDot P.P P.one
    | 4 => check P.one κ
    | 5 => check P.one f
    | 6 => check P.one (zfNat 1)
    | _ => check P.one ZFSet.omega
  let D (v : ℕ → ZFSet.{u}) :=
    Partition (v 4) (v 5) (v 3) (v 6) (v 1) ∧ ZFSet.IsFunc (v 4) (v 7) (v 2) ∧
      Across (v 7) (v 4) (v 0) (v 1) (v 2)
  have hd : PureDelta0 D := (partition_def 4 5 3 6 1).and
    ((PureDelta0.isFunc 4 7 2).and (across_def 7 4 0 1 2))
  have he {H} (hH : IsGeneric P H) : D (val H ∘ ρ) ↔
      Partition κ f (genericSet P H) (zfNat 1) (val H A) ∧
      ZFSet.IsFunc κ ZFSet.omega (val H h) ∧
      Across ZFSet.omega κ (val H R) (val H A) (val H h) := by
    simp only [D, Function.comp_apply, ρ, val_check hH.one_mem, val_gDot hH.toIsFilter]
  obtain ⟨p, hp', hu⟩ := hd.toPureFormula.exists_forcing N P hG (ρ := ρ)
    (fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _ | i
      exacts [hR, hA, hh, gDot_mem P, check_mem P.one_mem hκ, check_mem P.one_mem hf,
        check_mem P.one_mem (trans omega_mem (zfNat_mem_omega 1)), check_mem P.one_mem omega_mem])
    (fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _ | i
      exacts [hnR, hnA, hnh, isName_gDot P.one_mem_P, isName_check P.one_mem_P _,
        isName_check P.one_mem_P _, isName_check P.one_mem_P _, isName_check P.one_mem_P _])
    ((he hG).mpr ⟨hp, hfun, hx⟩)
  exact ⟨p, hp', fun H hH h ↦ (he hH).mp (hu H hH h)⟩

end TopologyByExample.Forcing.TreeSplit
