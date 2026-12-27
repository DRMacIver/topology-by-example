/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.SlalomApproximation
public import TopologyByExample.Forcing.MillerModels.UltraPredictor

/-!
# Miller forcing adds a predictor modulo P-points

Let `g` be a Miller real over a model `N`, and let `W` be a larger model with the Laver property
over `N[g]` modulo a P-point `U` of a smaller model. The restrictions of a set `x` of naturals in
`W` to the values of the running maximum of `g` are captured by a slalom of `N[g]` which is slim at
the numbers in a member `A` of `U`. We read this slalom at the next member of `A`. The result
captures the restrictions of `x` to the values of `g` at all numbers, and its width is a function
of `N`. Hence `MillerSlalom.exists_predictor` gives a sequence of `N` which guesses `x`.

The guessing function is that of `MillerPredict.exists_predictor`, due to Codex (OpenAI's AI
model).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel PartitionForcing FilterMiller PPointLimit UltraLaver

/-- **Miller forcing adds a predictor** for models with the Laver property modulo a P-point. -/
theorem addsUltraPredictor_miller (N : CTM.{u}) :
    AddsUltraPredictor N (millerPoset N.carrier) := by
  classical
  intro H hH
  obtain ⟨d, hd, hpred⟩ := MillerSlalom.exists_predictor N hH
  refine ⟨d, hd, fun L W hLN hEW U hu hloc x hx ↦ ?_⟩
  let E := (N.extend _ hH).carrier
  have hNE : N.carrier ⊆ E := subset_genericExtension _ hH.one_mem
  -- the running maximum of the Miller real
  obtain ⟨m, hm⟩ := exists_width_of_mem (millerReal_mem_omegaFunsIn N hH)
  have hmd := term_of_width hm
  obtain ⟨m', hm', hm'd⟩ := exists_term (V := E) (R := fun n y ↦ ∀ i ≤ n, m i ≤ y)
    (by rdef [Term.at hmd]) fun n ↦ ⟨(Finset.range (n + 1)).sup m, fun i hi ↦
      Finset.le_sup (f := m) (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))⟩
  obtain ⟨g, hg⟩ := exists_width_of_term hm'd
  obtain ⟨S, hS, hSx⟩ := exists_slimMod_restrictions (hLN.trans hNE) hEW hloc
    (mem_omegaFunsIn.mpr ⟨hg.mem, hg.func⟩) hx
  obtain ⟨A, hA, hSA⟩ := hS.bound
  have hSm := hS.mem
  have hAR : Real N.carrier (rd ℕ A) := real_rd (hLN (hu.mem_model hA))
  -- the next member of `A`
  obtain ⟨e, he, hed⟩ := exists_term (V := N.carrier) (R := fun n i ↦ i ∈ rd ℕ A ∧ n ≤ i)
    (by rdef) fun n ↦ by
      obtain ⟨z, hz, hnz⟩ := (hu.infinite hA).2 _ (zfNat_mem_omega n)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hu.subset hA hz)
      exact ⟨i, hz, (zfNat_mem_iff.mp hnz).le⟩
  obtain ⟨η, hη⟩ := exists_width_of_term hed
  obtain ⟨γ, hγ⟩ := exists_width_of_term (c := fun n ↦ e n + 1) hed.succ
  have hηE := hNE hη.mem
  have hX : powersetIn N.carrier ZFSet.omega ∈ E := hNE (powersetIn_mem omega_mem)
  have hω : ZFSet.omega ∈ E := omega_mem
  let S' := ZFSet.pairSep (fun n w ↦ ∃ k ∈ ZFSet.omega, ZFSet.pair n k ∈ η ∧ ZFSet.pair k w ∈ S)
    ZFSet.omega (powersetIn N.carrier ZFSet.omega)
  have hS' : S' ∈ E := pairSep_mem (by zfdef) hω hX
  refine hpred x (fun n ↦ e n + 1) γ S' hγ ⟨hS', fun z hz ↦ ?_, fun n ↦ ?_⟩ fun n hn ↦ ?_
  · obtain ⟨n, hn, w, hw, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hw⟩
  · refine (Set.encard_le_encard fun w hw ↦ ?_).trans (hSA (e n) (he n).1)
    obtain ⟨n', -, w', -, heq, k, -, hk, h⟩ := ZFSet.mem_pairSep.mp hw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rw [hη.eq hk] at h
    exact h
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨w, hw, hwx⟩ := hSx _ (zfNat_mem_omega (e n))
    obtain ⟨hwL, hwω⟩ := (mem_powersetIn omega_mem).mp (ZFSet.pair_mem_prod.mp (hS.sub hw)).2
    refine ⟨w, ZFSet.mem_pairSep.mpr ⟨_, hn, w, (mem_powersetIn omega_mem).mpr ⟨hLN hwL, hwω⟩, rfl,
      _, zfNat_mem_omega (e n), hη.val n, hw⟩, fun j hj ↦ hwx j ?_⟩
    rw [Width.apply_eq hm] at hj
    rw [Width.apply_eq hg]
    obtain ⟨j, hjn, rfl⟩ := mem_zfNat_nat_iff.mp hj
    exact zfNat_mem_iff.mpr (hjn.trans_le (hm' _ _ (he n).2))

end TopologyByExample.Forcing.ProperIteration
