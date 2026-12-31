/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RankedSplitting.Section
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Coding a finite approximation to a section in the model

A binary tree of positive measure has levels of density at most `5/4` times its measure.
To express this inside a model we compare cardinalities of finite products. Use the level
and a natural number coding its finite set of words as the two parts of the color.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta.Ranked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {g a e T i p k l : ZFSet.{u}}

/-- The density at `k` is at most `5/4` times the density at any level. -/
@[expose] def GoodLevel (V : Set ZFSet.{u}) (T k : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, HasInjectionIn V
    (ZFSet.prod (zfNat 4) (ZFSet.prod (lvl T k) (lvl rndBinSeqs n)))
    (ZFSet.prod (zfNat 5) (ZFSet.prod (lvl T n) (lvl rndBinSeqs k)))

theorem definable_goodLevel : Definable2 V (GoodLevel V) := by
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h4 : zfNat.{u} 4 ∈ V := trans omega_mem (zfNat_mem_omega _)
  have h5 : zfNat.{u} 5 ∈ V := trans omega_mem (zfNat_mem_omega _)
  unfold GoodLevel lvl
  zfdef [definable_hasInjectionIn (V := V)]

private theorem level_mem_fin {T : ZFSet.{u}} (h : T ⊆ rndBinSeqs) (n : ℕ) :
    lvl T (zfNat n) ∈ finSubsetsIn V rndBinSeqs := by
  obtain ⟨f, -, hf⟩ := hasCard_lvl h n
  refine mem_finSubsetsIn_of_finite rndBinSeqs_mem ((Set.finite_range f).subset
    fun x hx ↦ (hf x).mp hx) fun _ hx ↦ h (ZFSet.mem_sep.mp hx).1

theorem goodLevel_iff (h : T ⊆ rndBinSeqs) (k : ℕ) :
    GoodLevel V T (zfNat k) ↔ 4 * rndDensity T k ≤ 5 * rndMeas T := by
  have hmem {S : ZFSet.{u}} (hS : S ⊆ rndBinSeqs) (n : ℕ) : lvl S (zfNat n) ∈ V :=
    trans (finSubsetsIn_mem rndBinSeqs_mem) (level_mem_fin hS n)
  have hcard (n : ℕ) : HasCard (lvl rndBinSeqs.{u} (zfNat n)) (2 ^ n) := by
    simpa only [rndLevelSet_rndBinSeqs] using
      hasCard_lvl (T := rndBinSeqs.{u}) (fun _ h ↦ h) n
  have hiff (n : ℕ) : HasInjectionIn V
      (ZFSet.prod (zfNat 4) (ZFSet.prod (lvl T (zfNat k)) (lvl rndBinSeqs (zfNat n))))
      (ZFSet.prod (zfNat 5) (ZFSet.prod (lvl T (zfNat n)) (lvl rndBinSeqs (zfNat k)))) ↔
        4 * rndDensity T k ≤ 5 * rndDensity T n := by
    rw [((hasCard_zfNat 4).prod ((hasCard_lvl h k).prod (hcard n))).hasInjectionIn_iff
      ((hasCard_zfNat 5).prod ((hasCard_lvl h n).prod (hcard k)))
      (prod_mem (trans omega_mem (zfNat_mem_omega _))
        (prod_mem (hmem h k) (hmem (fun _ h ↦ h) n)))
      (prod_mem (trans omega_mem (zfNat_mem_omega _))
        (prod_mem (hmem h n) (hmem (fun _ h ↦ h) k))),
      rndDensity, rndDensity, ← mul_div_assoc, ← mul_div_assoc,
      div_le_div_iff₀ (by positivity) (by positivity), ← Nat.cast_le (α := ℝ)]
    push_cast
    constructor <;> intro h <;> linarith
  rw [← div_le_iff₀' (by norm_num : (0 : ℝ) < 5), le_rndMeas_iff]
  constructor
  · intro h n
    rw [div_le_iff₀' (by norm_num : (0 : ℝ) < 5)]
    exact (hiff n).mp (h _ (zfNat_mem_omega n))
  · intro h n hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact (hiff n).mpr ((div_le_iff₀' (by norm_num : (0 : ℝ) < 5)).mp (h n))

/-- The color of the section of `p` obtained by fixing `g` outside `a`. The injection `i`
codes finite sets of words by natural numbers. -/
@[expose] def Color (V : Set ZFSet.{u}) (g a i p k l : ZFSet.{u}) : Prop :=
  ∃ e ∈ V, ∃ T ∈ V, p = ZFSet.pair e T ∧ GoodLevel V (fiber g a e T) k ∧
    ZFSet.pair (lvl (fiber g a e T) k) l ∈ i

theorem definable_color (hg : g ∈ V) (ha : a ∈ V) (hi : i ∈ V) :
    Definable3 V (Color V g a i) := by
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega _)
  unfold Color lvl fiber
  zfdef [definable_goodLevel (V := V)]

theorem exists_color (he : e ∈ V) (hT : T ∈ V) (ht : rndIsTree T)
    (hi : IsInjection (finSubsetsIn V rndBinSeqs) ZFSet.omega i)
    (hp : 0 < rndMeas (fiber g a e T)) {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, m ∈ k ∧ ∃ l ∈ ZFSet.omega, Color V g a i (ZFSet.pair e T) k l := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨n, hn⟩ := exists_rndDensity_lt
    (show rndMeas (fiber g a e T) < 5 * rndMeas (fiber g a e T) / 4 by linarith)
  let k := max n (m + 1)
  have hk : n ≤ k := le_max_left _ _
  have hd := (rndDensity_antitone (fiber_isTree ht) hk).trans_lt hn
  have hc := level_mem_fin (V := V) (T := fiber g a e T) ZFSet.sep_subset k
  refine ⟨_, zfNat_mem_omega k,
    zfNat_mem_iff.mpr (lt_of_lt_of_le m.lt_succ_self (le_max_right _ _)),
    _, apply_mem_codomain hi.1 hc, e, he, T, hT, rfl,
    (goodLevel_iff (T := fiber g a e T) ZFSet.sep_subset k).mpr ?_,
    pair_apply_mem_of_isFunc hi.1 hc⟩
  linarith

theorem color_spec (hi : IsInjection (finSubsetsIn V rndBinSeqs) ZFSet.omega i)
    {n : ℕ} (h : Color V g a i (ZFSet.pair e T) (zfNat n) l) :
    4 * rndDensity (fiber g a e T) n ≤ 5 * rndMeas (fiber g a e T) ∧
    l = apply i (lvl (fiber g a e T) (zfNat n)) := by
  obtain ⟨e', -, T', -, he, hd, hl⟩ := h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨(goodLevel_iff ZFSet.sep_subset n).mp hd, (apply_eq_of_mem
    (isFunction_of_isFunc hi.1) hl).symm⟩

theorem color_eq (hi : IsInjection (finSubsetsIn V rndBinSeqs) ZFSet.omega i)
    {n : ℕ} {e' T' : ZFSet.{u}} (h : Color V g a i (ZFSet.pair e T) (zfNat n) l)
    (h' : Color V g a i (ZFSet.pair e' T') (zfNat n) l) :
    lvl (fiber g a e T) (zfNat n) = lvl (fiber g a e' T') (zfNat n) :=
  hi.apply_inj (level_mem_fin ZFSet.sep_subset n) (level_mem_fin ZFSet.sep_subset n)
    ((color_spec hi h).2.symm.trans (color_spec hi h').2)

end TopologyByExample.Forcing.SplittingCompacta.Ranked
