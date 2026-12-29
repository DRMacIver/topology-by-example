/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Masters

/-!
# Combining generic conditions for initial segments

Assume that in each model we can extend a condition to one totally
generic for all the earlier models containing that condition, while
respecting any prescribed row of a fixed point. Then we can do the same
for the entire chain. When there is no last model, maintain the invariant
that a condition is already totally generic for all models omitting it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PartitionTight PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ J ξ t K θ y p m T : ZFSet.{u}}
variable (S : Single V X τ φ J ξ)

theorem union_countable (hT : IsChain V θ T) : IsCountableIn V (ZFSet.sUnion T) :=
  isCountableIn_sUnion_of_isCountableIn hT.mem hT.countable fun N hN ↦
    (hT.model N hN).elem.2.1

include S

theorem join_masters (hT : IsChain V θ T) (hne : ∃ K, K ∈ T)
    (hL : ∀ K ∈ T, S.poset.le ∈ K) (hy : ∀ K ∈ T, Avoids V X τ J K y)
    (ht : Picks y ξ t) (htT : t ∈ sec V natPairs τ ξ)
    (hstep : ∀ K ∈ T, ∀ r ∈ S.poset.P, r ∈ K → ∀ i ∈ ZFSet.omega,
      ∃ s ∈ K, S.poset.Le s r ∧ Within V ξ (row t i) r s ∧
        ∀ L ∈ T, L ∈ K → r ∈ L → Total S.poset.P S.poset.le L s)
    (hp : p ∈ S.poset.P) (hpT : ∀ K ∈ T, p ∈ K) (hm : m ∈ ZFSet.omega) :
    ∃ q ∈ masters S.poset.P S.poset.le T, S.poset.Le q p ∧ Within V ξ (row t m) p q := by
  by_cases hno : ∀ K ∈ T, ∃ L ∈ T, K ∈ L
  swap
  · push Not at hno
    obtain ⟨K, hK, hlast⟩ := hno
    obtain ⟨r, hr, hrp, hw, hg⟩ := hstep K hK p hp (hpT K hK) m hm
    obtain ⟨q, hqr, hw', hg'⟩ := S.exists_total (hT.model K hK) (hL K hK)
      (hy K hK) ht htT hrp.mem_left hr hm
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hqr.mem_left, fun L hL ↦ ?_⟩, hqr.trans hrp, hw.trans hw'⟩
    rcases hT.total L hL K hK with h | rfl | h
    exacts [(hg L hL h (hpT L hL)).mono hqr, hg', (hlast L hL h).elim]
  obtain ⟨N, hN⟩ := hne
  have hU := sUnion_mem hT.mem
  have hP := S.poset.P_mem
  have hl := S.poset.le_mem
  have hTV := hT.mem
  let A := ZFSet.sep (fun q ↦ ∀ K ∈ T, q ∈ K ∨ Total S.poset.P S.poset.le K q)
    (S.poset.P ∩ ZFSet.sUnion T)
  have ha {q} : q ∈ A ↔ (q ∈ S.poset.P ∧ ∃ K ∈ T, q ∈ K) ∧
      ∀ K ∈ T, q ∈ K ∨ Total S.poset.P S.poset.le K q := by
    rw [ZFSet.mem_sep, ZFSet.mem_inter, ZFSet.mem_sUnion]
  have hpA : p ∈ A := ha.mpr ⟨⟨hp, N, hN, hpT N hN⟩, fun K hK ↦ .inl (hpT K hK)⟩
  let R (z r : ZFSet.{u}) := z ∈ T → Total S.poset.P S.poset.le z r
  have h : Work V X J ξ t (ZFSet.sUnion T) A R := by
    refine ⟨sep_mem_of_definable (by unfold Total; zfdef) (inter_mem hP hU),
      fun _ h ↦ (ZFSet.mem_inter.mp (ZFSet.sep_subset h)).2, by unfold R Total; zfdef,
      fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨N, hN,
        (hT.model N hN).countable_subset ((hT.model N hN).omega_mem (hpT N hN))
          isCountableIn_omega h⟩, ?_, ?_, ?_⟩
    · intro r hr O hO
      obtain ⟨hrP, K, hK, hrK⟩ := (ha.mp hr).1
      exact ZFSet.mem_sUnion.mpr ⟨K, hK, S.pair_promise (hT.model K hK) hrP hrK hO⟩
    · intro z _ r hr i hi
      obtain ⟨⟨hrP, L, hL, hrL⟩, hrg⟩ := ha.mp hr
      obtain ⟨K, hK, hLK, hzK⟩ : ∃ K ∈ T, L ∈ K ∧ (z ∈ T → z ∈ K) := by
        by_cases hz : z ∈ T
        · obtain ⟨K, hK, hLK, hzK⟩ := hT.exists_common hno hL hz
          exact ⟨K, hK, hLK, fun _ ↦ hzK⟩
        · obtain ⟨K, hK, hLK⟩ := hno L hL
          exact ⟨K, hK, hLK, fun h ↦ (hz h).elim⟩
      obtain ⟨s, hsK, hsr, hw, hg⟩ := hstep K hK r hrP (hT.subset hL hK hLK hrL) i hi
      have hg' (J) (hJ : J ∈ T) (hJK : J ∈ K) : Total S.poset.P S.poset.le J s :=
        (hrg J hJ).elim (hg J hJ hJK) fun h ↦ h.mono hsr
      refine ⟨s, ha.mpr ⟨⟨hsr.mem_left, K, hK, hsK⟩, fun J hJ ↦ ?_⟩, (S.le_iff.mp hsr).2.2,
        hw, fun hz ↦ hg' z hz (hzK hz)⟩
      rcases hT.total J hJ K hK with h | rfl | h
      exacts [.inr (hg' J hJ h), .inl hsK, .inl (hT.subset hK hJ h hsK)]
    · intro s hs r hr hsr O hO
      obtain ⟨hsP, K, hK, hsK⟩ := (ha.mp hs).1
      exact S.exists_keeps (hT.model K hK) (hy K hK) ht htT hsK
        (S.le_iff.mpr ⟨hsP, (ha.mp hr).1.1, hsr⟩) hO
  obtain ⟨q, hqp, hw, hh⟩ := S.fusion hU (union_countable hT) h (fun _ h ↦ (ha.mp h).1.1)
    (hy N hN).1 ht htT hpA hm
  refine ⟨q, ZFSet.mem_sep.mpr ⟨hqp.mem_left, fun K hK ↦ ?_⟩, hqp, hw⟩
  obtain ⟨r, -, hqr, hg⟩ := hh K (ZFSet.mem_sUnion.mpr (hno K hK))
  exact (hg hK).mono hqr

end TopologyByExample.Forcing.PointProduct.Single
