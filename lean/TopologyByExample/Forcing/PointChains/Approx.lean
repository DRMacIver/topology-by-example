/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Support
import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# Approximations inside a countable elementary submodel

Given a test in the submodel and a point avoiding all its tests, any box
around that point contains a point of the submodel outside the given test.
The box may be external. Reflect the countable sample for the test, then
use the fact that the boxes missing the sample themselves form a test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PartitionTight PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ J ξ t s b W C A K θ y : ZFSet.{u}}
variable (S : Single V X τ φ J ξ) (hK : Model V θ K) (P : HasPars V X τ φ J K)

include S hK P

theorem index_mem : ξ ∈ K :=
  hK.countable_subset P.index (isCountableIn_of_finite S.fams.index_mem
    ((Set.finite_singleton ξ).subset fun _ h ↦ S.eq h)) S.mem

theorem section_mem : sec V natPairs τ ξ ∈ K :=
  hK.sep P.squares (PureDelta0.pair_mem 1 0 2) [ξ, τ] (by simp [S.index_mem hK P, P.points])
    fun _ _ ↦ Iff.rfl

/-- A sample belonging to the submodel. -/
theorem sample_model (hW : W ∈ J) (hWK : W ∈ K) : ∃ C ∈ K,
    (∀ t ∈ C, t ∈ K ∧ t ∈ sec V natPairs τ ξ ∧ ∀ b ∈ W, ¬ Inside V ξ t b) ∧
    ZFSet.sep (fun b ↦ ∀ t ∈ C, ¬ Inside V ξ t b) (bxs V X) ∈ J := by
  obtain ⟨D, -, hD, ⟨f, hf, hff, hfi⟩, hD', hjs⟩ := S.exists_sample hW
  let T := sec V natPairs τ ξ
  have hT : T ∈ K := S.section_mem hK P
  have hξ := S.index_mem hK P
  have hω := hK.omega_mem P.index
  have hne : ∃ x, x ∈ K := ⟨_, hξ⟩
  have hb := P.boxes
  have hJ := P.ideal
  have hr := P.reals
  let R (e : ZFSet.{u}) :=
    (∀ n ∈ ZFSet.omega, ∀ t ∈ T, ZFSet.pair t n ∈ e →
      (∀ s ∈ T, ZFSet.pair s n ∈ e → s = t) ∧ ∀ b ∈ W, ¬ Inside V ξ t b) ∧
    ∃ O ∈ J, ∀ b ∈ bxs V X, (∀ t ∈ T, ∀ n ∈ ZFSet.omega,
      ZFSet.pair t n ∈ e → ¬ Inside V ξ t b) → b ∈ O
  have hR : BDef K fun ρ ↦ R (ρ 0) := by
    unfold R Inside NearIn
    bdef hne
  obtain ⟨e, heK, he, O, hO, hcov⟩ := exists_mem_model hK (Model.prod_mem hK hT hω) hR hf
    (fun z hz ↦ by
      obtain ⟨t, ht, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hD ht, hn⟩) (by
        refine ⟨fun n hn t _ h ↦ ⟨fun s _ h' ↦ hfi _ (ZFSet.pair_mem_prod.mp (hff.1 h')).1
          _ (ZFSet.pair_mem_prod.mp (hff.1 h)).1 n hn h' h, hD' t
            (ZFSet.pair_mem_prod.mp (hff.1 h)).1⟩, _, hjs, fun b hb h ↦ ZFSet.mem_sep.mpr
              ⟨hb, fun t ht ↦ ?_⟩⟩
        obtain ⟨n, htn, -⟩ := hff.2 t ht
        exact h t (hD ht) n (ZFSet.pair_mem_prod.mp (hff.1 htn)).2 htn)
  let C := ZFSet.sep (fun t ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair t n ∈ e) T
  have hC : C ∈ K := hK.sep hT (.bex 1 (.pair_mem 1 0 3)) [ZFSet.omega, e]
    (by simp [hω, heK]) fun _ _ ↦ Iff.rfl
  refine ⟨C, hC, fun t ht ↦ ?_, S.ideal.mono S.fams ?_ (fun b hb ↦ ?_) hO⟩
  · obtain ⟨ht, n, hn, htn⟩ := ZFSet.mem_sep.mp ht
    have hnK := hK.countable_subset hω isCountableIn_omega hn
    obtain ⟨s, hs, hsT, hsn⟩ := hK.witness (P := fun s ↦ ZFSet.pair s n ∈ e) hT
      (PureDelta0.pair_mem 0 1 2) [n, e] (by simp [hnK, heK]) (fun _ _ ↦ Iff.rfl)
      ⟨_, ht, htn⟩
    exact ⟨(he n hn t ht htn).1 s hsT hsn ▸ hs, ht, (he n hn t ht htn).2⟩
  · exact trans (fms_mem S.fams.index_mem) (S.missing_mem (hK.trans hC))
  · obtain ⟨hb, h⟩ := ZFSet.mem_sep.mp hb
    exact hcov b hb fun t ht n hn htn ↦ h _ (ZFSet.mem_sep.mpr ⟨ht, n, hn, htn⟩)

/-- Every box at a point avoiding the tests is met in the submodel, outside
the prescribed member of the ideal. -/
theorem approx (hy : Avoids V X τ J K y) (hW : W ∈ J) (hWK : W ∈ K)
    (hb : b ∈ bxs V X) (hyb : InBox V X y b) :
    ∃ t ∈ sec V natPairs τ ξ, t ∈ K ∧ Inside V ξ t b ∧ ∀ c ∈ W, ¬ Inside V ξ t c := by
  obtain ⟨C, hC, hc, hJ⟩ := S.sample_model hK P hW hWK
  have hξ := S.index_mem hK P
  have hω := hK.omega_mem P.index
  have hR : BDef K fun ρ ↦ ∀ t ∈ C, ¬ Inside V ξ t (ρ 0) := by
    have hne : ∃ x, x ∈ K := ⟨_, hξ⟩
    have hr := P.reals
    unfold Inside NearIn
    bdef hne
  by_contra hno
  exact hy.2 _ hJ (sep_mem_model hK P.boxes hR) ⟨b, ZFSet.mem_sep.mpr
    ⟨hb, fun t ht h ↦ hno ⟨t, (hc t ht).2.1, (hc t ht).1, h, (hc t ht).2.2⟩⟩, hyb⟩

end TopologyByExample.Forcing.PointProduct.Single
