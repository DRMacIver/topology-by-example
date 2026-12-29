/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Run
public import TopologyByExample.Forcing.NoNewReals.Chain

/-!
# Total genericity for the point forcing

A condition is totally generic for a model if it lies below a member in
that model of each of its dense sets. For a fixed model and a point
avoiding its tests, solve all these tasks while adding points only in a
prescribed neighbourhood. This is the last step for a chain with a
maximum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PartitionTight PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ J ξ t K θ y p q D m T O : ZFSet.{u}}

/-- A bounded formulation of total genericity. -/
def Total (P L K q : ZFSet.{u}) : Prop :=
  ∀ D ∈ K, (∀ d ∈ D, d ∈ P) → (∀ x ∈ P, ∃ d ∈ D, ZFSet.pair d x ∈ L) →
    ∃ d ∈ D, d ∈ K ∧ ZFSet.pair q d ∈ L

theorem pureDelta0_total (P L K q : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Total (ρ P) (ρ L) (ρ K) (ρ q) :=
  ((PureDelta0.ball K ((PureDelta0.ball 0 (PureDelta0.mem 0 (P + 2))).imp
    ((PureDelta0.ball (P + 1) (.bex 1 (PureDelta0.pair_mem 0 1 (L + 3)))).imp
      (.bex 0 ((PureDelta0.mem 0 (K + 2)).and (PureDelta0.pair_mem (q + 2) 0 (L + 2)))))))).of_iff
        fun _ ↦ Iff.rfl

theorem Total.mono {Q : ForcingPoset V} (h : Total Q.P Q.le K p) (hle : Q.Le q p) :
    Total Q.P Q.le K q := by
  intro D hd hs hdense
  obtain ⟨d, h₁, h₂, h₃⟩ := h D hd hs hdense
  exact ⟨d, h₁, h₂, hle.trans h₃⟩

/-- The conditions totally generic for every member of a set of models. -/
def masters (P L T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ∀ K ∈ T, Total P L K q) P

theorem masters_mem (Q : ForcingPoset V) (hT : T ∈ V) : masters Q.P Q.le T ∈ V :=
  sep_mem_of_definable (by
    have hp := Q.P_mem
    have hl := Q.le_mem
    unfold Total
    zfdef) Q.P_mem

theorem masters_model (Q : ForcingPoset V) (hK : Model V θ K) (hP : Q.P ∈ K)
    (hL : Q.le ∈ K) (hT : T ∈ K) : masters Q.P Q.le T ∈ K :=
  hK.sep hP (PureDelta0.ball 1 (pureDelta0_total 3 4 0 1)) [T, Q.P, Q.le]
    (by simp [hP, hL, hT]) fun _ _ ↦ Iff.rfl

variable (S : Single V X τ φ J ξ)

include S

theorem pair_promise (hK : Model V θ K) (hp : p ∈ S.poset.P) (hpK : p ∈ K)
    (hO : O ∈ pro p) : ZFSet.pair p O ∈ K :=
  hK.pair hpK (hK.countable_subset (pars_model hK hp hpK).2.2.1
    ((mem_ctbl (proms_mem S.fams.index_mem S.ideal.mem)).mp (mem_conds hp).2.1).2.2 hO)

theorem exists_total (hK : Model V θ K) (hL : S.poset.le ∈ K)
    (hy : Avoids V X τ J K y) (ht : Picks y ξ t) (htT : t ∈ sec V natPairs τ ξ)
    (hp : p ∈ S.poset.P) (hpK : p ∈ K) (hm : m ∈ ZFSet.omega) :
    ∃ q, S.poset.Le q p ∧ Within V ξ (row t m) p q ∧ Total S.poset.P S.poset.le K q := by
  let R (D r : ZFSet.{u}) := (∀ d ∈ D, d ∈ S.poset.P) →
    (∀ x ∈ S.poset.P, ∃ d ∈ D, ZFSet.pair d x ∈ S.poset.le) → r ∈ D
  have hP := S.poset.P_mem
  have hL' := S.poset.le_mem
  have h : Work V X J ξ t K (S.poset.P ∩ K) R := by
    refine ⟨inter_mem hP hK.elem.1, fun _ h ↦ (ZFSet.mem_inter.mp h).2, by unfold R; zfdef,
      hK.countable_subset (hK.omega_mem hpK) isCountableIn_omega, ?_, ?_, ?_⟩
    · intro r hr O hO
      obtain ⟨h, h'⟩ := ZFSet.mem_inter.mp hr
      exact S.pair_promise hK h h' hO
    · intro D hD r hr i hi
      obtain ⟨hrP, hrK⟩ := ZFSet.mem_inter.mp hr
      by_cases hd : (∀ d ∈ D, d ∈ S.poset.P) ∧
          ∀ x ∈ S.poset.P, ∃ d ∈ D, ZFSet.pair d x ∈ S.poset.le
      · have hs : D ⊆ S.poset.P := fun _ h ↦ hd.1 _ h
        have hj := S.missed_dense hrP (trans hK.elem.1 hD) hs hd.2
        obtain ⟨s, hsD, hsK, hsr, hw⟩ := S.enter_row hK hL hrP hrK hD hs hj hy ht htT hi
        exact ⟨s, ZFSet.mem_inter.mpr ⟨hs hsD, hsK⟩, (S.le_iff.mp hsr).2.2, hw, fun _ _ ↦ hsD⟩
      · exact ⟨r, hr, (S.le_iff.mp (.refl hrP)).2.2, fun _ _ h h' ↦ (h' h).elim,
          fun h₁ h₂ ↦ (hd ⟨h₁, h₂⟩).elim⟩
    · intro s hs r hr hsr O hO
      obtain ⟨hsP, hsK⟩ := ZFSet.mem_inter.mp hs
      exact S.exists_keeps hK hy ht htT hsK
        (S.le_iff.mpr ⟨hsP, (ZFSet.mem_inter.mp hr).1, hsr⟩) hO
  obtain ⟨q, hq, hw, hh⟩ := S.fusion hK.elem.1 hK.elem.2.1 h
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hy.1 ht htT (ZFSet.mem_inter.mpr ⟨hp, hpK⟩) hm
  refine ⟨q, hq, hw, fun D hD hs hd ↦ ?_⟩
  obtain ⟨r, hr, hqr, hrD⟩ := hh D hD
  exact ⟨r, hrD hs hd, (ZFSet.mem_inter.mp hr).2, hqr⟩

end TopologyByExample.Forcing.PointProduct.Single
