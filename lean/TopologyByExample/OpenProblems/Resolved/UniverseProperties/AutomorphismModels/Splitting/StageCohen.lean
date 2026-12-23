/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.CohenReal
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.StageFiltration
import TopologyByExample.Forcing.IndependentSplitting.StageBook
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer018

/-!
# Cohen reals over the stages of an iteration

Consider an iteration with finite supports of length `ω₂` over a model of GCH, and suppose that in
the last model `ℵ₁` nowhere dense sets do not cover Cantor space. Then the last model contains Cohen
reals over all earlier stages, and one closure test ensures that the stage `α` contains such reals
over all stages `μ < α` (`exists_cohenTest`). No information on the posets of the iteration is
needed: a sequence of Cohen reals is given by a function on `ω₂` in the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.MillerReflect Forcing.OCAZFC
  Forcing.PartitionForcing Forcing.FilterMiller IndependentSplitting

theorem CohenOver.mono {N N' : Set ZFSet.{u}} (hN : N ⊆ N') {x : Set ℕ} (h : CohenOver N' x) :
    CohenOver N x := fun D hD ↦ h D (hN hD)

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {E : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- If the nowhere dense sets of a small model do not cover Cantor space, then there is a Cohen real
over the model. -/
private theorem exists_cohen {N W : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel W]
    (hN : N ⊆ W) (hCH : CHIn N) (h1 : aleph1In W = aleph1In N)
    (hcov : ¬ MeagreCoveringEqAleph1In W) :
    ∃ x : Set ℕ, CohenOver N x ∧ FilterMiller.Real W x := by
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hp := powersetIn_mem hB
  let T := ZFSet.sep (fun T ↦ ∀ s ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ t ∉ T)
    (powersetIn N rndBinSeqs)
  have hT : T ∈ N := sep_mem_of_definable (by zfdef) hp
  have hT1 : HasInjectionIn N T (aleph1In N) :=
    hasInjectionIn_trans hT hp aleph1In_mem (hasInjectionIn_of_subset hT ZFSet.sep_subset)
      (hasInjectionIn_trans hp (powersetIn_mem omega_mem) aleph1In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hB omega_mem isCountableIn_rndBinSeqs) hCH)
  unfold MeagreCoveringEqAleph1In at hcov
  push Not at hcov
  obtain ⟨c, hc, h⟩ := hcov T (hN hT) (h1 ▸ hT1.in_larger_model hN) fun t ht ↦
    ⟨((mem_powersetIn hB).mp (ZFSet.mem_sep.mp ht).1).2, (ZFSet.mem_sep.mp ht).2⟩
  exact exists_cohenOver hc fun t ht htn ↦
    h t (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hB).mpr ⟨ht, htn.1⟩, htn.2⟩)

/-- **Cohen reals at closed stages.** If in the last model `ℵ₁` nowhere dense sets do not cover
Cantor space, then each stage which passes a closure test in the ground model contains Cohen reals
over all earlier stages. -/
theorem exists_cohenTest (hE : RealNames M.carrier E) (hCH : CHIn M.carrier)
    (hcov : ¬ MeagreCoveringEqAleph1In (St hG B.index_top)) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ClosedFor P α →
      ∀ μ ∈ α, ∃ x : Set ℕ, FilterMiller.Real (St hG (B.index_lt hα)) x ∧
        CohenOver (stage hG μ) x := by
  have hN := ground_subset hG B.index_top
  have hω := omega_mem (M := St hG B.index_top)
  have hp := powersetIn_mem hω
  have h2 := hN (aleph2In_mem (M := M.carrier))
  let Q (ν y : ZFSet.{u}) : Prop := ∀ d ∈ powersetIn (St hG B.index_top) ZFSet.omega,
    ((ν ∈ aleph2In M.carrier ∧ ν ⊆ aleph2In M.carrier ∧ d ⊆ ZFSet.omega) ∧ d ∈ stage hG ν) →
      (∀ s : ℕ × Finset ℕ, ∃ s' : ℕ × Finset ℕ, s' ∈ rd (ℕ × Finset ℕ) d ∧ s.1 ≤ s'.1 ∧
        ∀ i : ℕ, i < s.1 → (i ∈ s'.2 ↔ i ∈ s.2)) →
      ∃ s : ℕ × Finset ℕ, s ∈ rd (ℕ × Finset ℕ) d ∧ ∀ i : ℕ, i < s.1 → (i ∈ rd ℕ y ↔ i ∈ s.2)
  have hQ : Definable2 (St hG B.index_top) Q := by
    have h1 : DefinablePred (St hG B.index_top) (fun ρ : ℕ → ZFSet.{u} ↦
        (ρ 1 ∈ aleph2In M.carrier ∧ ρ 1 ⊆ aleph2In M.carrier ∧ ρ 0 ⊆ ZFSet.omega) ∧
          ρ 0 ∈ stage hG (ρ 1)) :=
      ((stage_def hG B.index_top omega_mem).reindex (fun | 0 => 1 | _ => 0)).of_iff
        fun _ _ ↦ Iff.rfl
    have h3 : DefinablePred (St hG B.index_top) (fun ρ : ℕ → ZFSet.{u} ↦ ∀ s : ℕ × Finset ℕ,
        ∃ s' : ℕ × Finset ℕ, s' ∈ rd (ℕ × Finset ℕ) (ρ 0) ∧ s.1 ≤ s'.1 ∧
          ∀ i : ℕ, i < s.1 → (i ∈ s'.2 ↔ i ∈ s.2)) :=
      all_coded (ex_coded (.and (Term.mem (.ofDef (.var 0)) (.ofDef (.var 2)))
        (.and (Term.le (.fst (.ofDef (.var 1))) (.fst (.ofDef (.var 0))))
          (all_coded (.imp (Term.lt (.ofDef (.var 0)) (.fst (.ofDef (.var 2))))
            (.iff (Term.finMem (.ofDef (.var 0)) (.snd (.ofDef (.var 1))))
              (Term.finMem (.ofDef (.var 0)) (.snd (.ofDef (.var 2))))))))))
    have h4 : DefinablePred (St hG B.index_top) (fun ρ : ℕ → ZFSet.{u} ↦ ∀ i : ℕ,
        i < (de (ℕ × Finset ℕ) (ρ 0)).1 → (i ∈ rd ℕ (ρ 3) ↔ i ∈ (de (ℕ × Finset ℕ) (ρ 0)).2)) :=
      all_coded (.imp (Term.lt (.ofDef (.var 0)) (.fst (.ofDef (.var 1))))
        (.iff (Term.mem (.ofDef (.var 0)) (.ofDef (.var 4)))
          (Term.finMem (.ofDef (.var 0)) (.snd (.ofDef (.var 1))))))
    have h5 : DefinablePred (St hG B.index_top) (fun ρ : ℕ → ZFSet.{u} ↦ ∃ s : ℕ × Finset ℕ,
        s ∈ rd (ℕ × Finset ℕ) (ρ 0) ∧ ∀ i : ℕ, i < s.1 → (i ∈ rd ℕ (ρ 2) ↔ i ∈ s.2)) :=
      ex_coded (.and (Term.mem (.ofDef (.var 0)) (.ofDef (.var 1))) h4)
    exact .ball_const trans hp (.imp h1 (.imp h3 h5))
  obtain ⟨u, hu, huf, hus⟩ := exists_selector_of_definable h2 hp hQ fun ν hν ↦ by
    have hs := stage_eq hG hν
    obtain ⟨x, hx, hxW⟩ := exists_cohen (N := St hG (B.index_lt hν)) (W := St hG B.index_top)
      (st_mono hG B.index_top (B.index_lt hν) (B.index_subset (B.index_lt hν)))
      (chIn_stage hCH B hν (res_gen hG (B.index_lt hν)))
      ((aleph1_st hG B.index_top).trans (aleph1_st hG (B.index_lt hν)).symm) hcov
    refine ⟨st x, (mem_powersetIn hω).mpr ⟨hxW, st_subset x⟩, fun d _ ⟨_, hd⟩ hdd ↦ ?_⟩
    rw [rd_st]
    exact hx _ (hs ▸ real_rd hd) hdd
  obtain ⟨f, hf, hff, hfs⟩ := hE.exists_code hG hu huf
  refine ⟨_, (hE.closureTest hCH).and (ClosureTest.of_bound (R := fun i j ↦ ZFSet.pair i j ∈ f)
    (by zfdef) fun i hi ↦ ⟨_, apply_mem_codomain hff hi, (pair_mem_iff_apply hff hi).mpr rfl⟩),
    fun α hα hcl μ hμ ↦ ?_⟩
  have hαs := isOrdinal_aleph2In.isTransitive _ hα
  have hμ2 := hαs hμ
  have hRC : ClosedFor (RealClosed M.carrier E) α := hcl.mono fun _ _ h ↦ h.1
  have hfμ : apply f μ ∈ α := by
    obtain ⟨γ, -, hμγ, h5⟩ := hcl μ hμ
    obtain ⟨j, hj, h6⟩ := h5.2 μ hμγ
    exact (pair_mem_iff_apply hff hμ2).mp h6 ▸ hj
  have h3 : apply u μ ∈ St hG (B.index_lt hα) := by
    rw [← hfs μ hμ2, ← hE.realAt_stage hG hα hRC hfμ]
    exact hE.realAt_mem (ground_subset hG (B.index_lt hα)) (gs_mem hG (B.index_lt hα)) (hαs hfμ)
  refine ⟨rd ℕ (apply u μ), real_rd h3, fun D hD hdd ↦ ?_⟩
  have hD' : st D ∈ stage hG μ := hD
  have hDW : st D ∈ powersetIn (St hG B.index_top) ZFSet.omega := by
    refine (mem_powersetIn hω).mpr ⟨?_, st_subset D⟩
    rw [stage_eq hG hμ2] at hD'
    exact st_mono hG B.index_top (B.index_lt hμ2) (B.index_subset (B.index_lt hμ2)) hD'
  have h4 := hus μ hμ2 _ hDW ⟨⟨hμ2, isOrdinal_aleph2In.isTransitive _ hμ2, st_subset D⟩, hD'⟩
  rw [rd_st] at h4
  exact h4 hdd

end TopologyByExample.TrivialAutomorphisms
