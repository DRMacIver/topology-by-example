/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.ProperPreservation.Splitting
public import TopologyByExample.Forcing.ProperPreservation.Tests
public import TopologyByExample.Forcing.HittingRows.AvoidPoset
import TopologyByExample.Forcing.HechlerQSet.Step
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.HittingRows.Models

/-!
# The avoiding posets are tame iterands

The avoiding posets are `σ`-centred, and there are countably many tests for each name of an infinite
set. Hence they satisfy the isomorphism condition, preserve Souslin trees, and preserve the sets
which meet all infinite sets of a countable elementary submodel. So they can be used in countable
support iterations with `𝔰 = ℵ₁`.

The derivation of the tests is the one for Hechler forcing in
`TopologyByExample.Forcing.ProperPreservation.SplittingSteps`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AvoidCoding

open TransitiveModel RowHitting ProperPreservation Hechler BoundedQSet ProperIteration
open PartitionForcing hiding stagePoset
open PartitionForcing.Different (PreservesSouslin)

section OneStep

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A copy of an avoiding poset has countably many tests for each infinite set. -/
theorem hasTests_avoid {Q : ForcingPoset V} {B S e : ZFSet.{u}} (hB : B ∈ V) (hS : S ∈ V)
    (he : e ∈ V) (h : Avoid.IsCopy (Avoid.small V B S) Q.le Q.P e) :
    HasTests V Q tailRows ∅ := by
  intro D hD ht
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : FS.{u} ∈ V := FS_mem
  have h1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  let Pos := ZFSet.pairSep (fun j ξ ↦ ∃ a ∈ Q.P, ZFSet.pair a j ∈ D ∧ ZFSet.pair ξ a ∈ Q.le)
    ZFSet.omega Q.P
  let Neg := ZFSet.pairSep (fun j ξ ↦ ∀ a ∈ Q.P, ZFSet.pair a j ∈ D →
    ¬ ∃ t ∈ Q.P, ZFSet.pair t ξ ∈ Q.le ∧ ZFSet.pair t a ∈ Q.le) ZFSet.omega Q.P
  have hNeg : Neg ∈ V := pairSep_mem (by zfdef) hω hP
  have hpos {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Pos ↔ j ∈ ZFSet.omega ∧ ξ ∈ Q.P ∧
      ∃ a ∈ Q.P, ZFSet.pair a j ∈ D ∧ ZFSet.pair ξ a ∈ Q.le := Filling.pair_mem_pairSep
  have hneg {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Neg ↔ j ∈ ZFSet.omega ∧ ξ ∈ Q.P ∧
      ∀ a ∈ Q.P, ZFSet.pair a j ∈ D → ¬ ∃ t ∈ Q.P, ZFSet.pair t ξ ∈ Q.le ∧
        ZFSet.pair t a ∈ Q.le := Filling.pair_mem_pairSep
  have hl {ξ η : ZFSet.{u}} (h : ZFSet.pair ξ η ∈ Q.le) := ZFSet.pair_mem_prod.mp (Q.le_subset h)
  obtain ⟨A, hA, C, hC, hAC⟩ := Avoid.exists_test_sets h hB hS hP he hNeg (Pos := Pos) (ξ₀ := Q.one)
    (fun j ξ η hξ hη ↦ hneg.mpr ⟨(hneg.mp hξ).1, (hl hη).1, fun a ha haj ⟨t, ht, h1, h2⟩ ↦
      (hneg.mp hξ).2.2 a ha haj ⟨t, ht, Q.le_trans h1 hη, h2⟩⟩)
    (fun j ξ η hξ hη ↦ by
      obtain ⟨hj, -, a, ha, haj, hξa⟩ := hpos.mp hξ
      exact hpos.mpr ⟨hj, (hl hη).1, a, ha, haj, Q.le_trans hη hξa⟩)
    (fun j ξ hξ hξ' ↦ by
      obtain ⟨-, hξP, a, ha, haj, hξa⟩ := hpos.mp hξ'
      exact (hneg.mp hξ).2.2 a ha haj ⟨ξ, hξP, Q.le_refl _ hξP, hξa⟩) Q.le_subset
    fun ξ hξ m hm ↦ by
      obtain ⟨j, hj, hmj, a, ha, haξ, haj⟩ := ht ξ (hl hξ).1 m hm
      exact ⟨a, haξ, j, hj, (mem_tailRows.mp hmj).2.2,
        hpos.mpr ⟨hj, ha, a, ha, haj, Q.le_refl _ ha⟩⟩
  -- The tests are the tails of the sections of the two sets.
  let I := ZFSet.prod (zfNat.{u} 2) (ZFSet.prod FS ZFSet.omega)
  have hI : I ∈ V := prod_mem h2 (prod_mem hF hω)
  let U := ZFSet.pairSep (fun q i ↦ ∃ c ∈ zfNat.{u} 2, ∃ t ∈ FS.{u}, ∃ m ∈ ZFSet.omega.{u},
    q = ZFSet.pair c (ZFSet.pair t m) ∧ m ∈ i ∧ (c = ∅ ∧ ZFSet.pair t i ∈ A ∨
      c = zfNat 1 ∧ ZFSet.pair t i ∈ C)) I ZFSet.omega
  have hU : U ∈ V := pairSep_mem (by zfdef) hI hω
  have hmU {c t m i : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) (ht : t ∈ FS.{u})
      (hm : m ∈ ZFSet.omega.{u}) (hi : i ∈ ZFSet.omega.{u}) :
      ZFSet.pair (ZFSet.pair c (ZFSet.pair t m)) i ∈ U ↔ m ∈ i ∧
        (c = ∅ ∧ ZFSet.pair t i ∈ A ∨ c = zfNat 1 ∧ ZFSet.pair t i ∈ C) := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨hc, ZFSet.pair_mem_prod.mpr ⟨ht, hm⟩⟩, hi, c, hc, t, ht, m, hm, rfl, h⟩⟩
    rintro ⟨-, -, c', -, t', -, m', -, hq, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hq
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
    rwa [h1, h2, h3]
  refine ⟨I, hI, isCountableIn_prod h2 (prod_mem hF hω)
    (hasInjectionIn_of_subset h2 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))
    (isCountableIn_prod hF hω isCountableIn_finSeqs_omega isCountableIn_omega), U, hU,
    fun H _ _ hit ξ hξ ↦ ?_⟩
  have hmeets {c E : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) (hE : ∀ t i, (c = ∅ ∧ ZFSet.pair t i ∈ A ∨
      c = zfNat 1 ∧ ZFSet.pair t i ∈ C) ↔ ZFSet.pair t i ∈ E) :
      Meets E FS (H ∩ ZFSet.omega) := by
    intro t ht ho m hm
    obtain ⟨i, hi, hiH⟩ := hit (ZFSet.pair c (ZFSet.pair t m)) (ZFSet.pair_mem_prod.mpr
      ⟨hc, ZFSet.pair_mem_prod.mpr ⟨ht, hm⟩⟩) ⟨ZFSet.sep_subset, fun n hn ↦ by
        obtain ⟨i, hi, hmi, hti⟩ := ho _ (omega_union hm hn)
        exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, (hmU hc ht hm hi).mpr ⟨mem_of_subset_of_mem hm hi
          (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmi, (hE t i).mpr hti⟩⟩, mem_tailRows.mpr
            ⟨hn, hi, mem_of_subset_of_mem hn hi (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmi⟩⟩⟩
    obtain ⟨hiω, hiU⟩ := ZFSet.mem_sep.mp hi
    obtain ⟨hmi, h⟩ := (hmU hc ht hm hiω).mp hiU
    exact ⟨i, hiω, hmi, ZFSet.mem_inter.mpr ⟨hiH, hiω⟩, (hE t i).mp h⟩
  have h01 : (∅ : ZFSet.{u}) ≠ zfNat 1 := empty_ne_zfNat_one
  obtain ⟨j, hj, -, hjN⟩ := hAC _
    (hmeets empty_mem_zfNat_two fun t i ↦ by simp [h01])
    (hmeets one_mem_zfNat_two fun t i ↦ by simp [h01.symm]) ξ (Q.le_one ξ hξ) ∅ ZFSet.omega_zero
  obtain ⟨hjH, hjω⟩ := ZFSet.mem_inter.mp hj
  have hno : ¬ ∀ a ∈ Q.P, ZFSet.pair a j ∈ D → ¬ ∃ t ∈ Q.P, ZFSet.pair t ξ ∈ Q.le ∧
      ZFSet.pair t a ∈ Q.le := fun h ↦ hjN (hneg.mpr ⟨hjω, hξ, h⟩)
  push Not at hno
  obtain ⟨a, ha, haj, hc⟩ := hno
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, j, hjH, haj⟩, hc⟩


variable {N : Set ZFSet.{u}} [TransitiveModel N] {W B c g : ZFSet.{u}} (hW : W ∈ N) (hB : B ∈ N)
  (hc : c ∈ N) (hg : g ∈ N)

/-- The avoiding poset is `σ`-centred. -/
theorem isSigmaCentredIn_poset : IsSigmaCentredIn N (poset hW hB hc hg) := by
  obtain ⟨e, he, h⟩ := exists_isCopy (hW := hW) (hB := hB) (hc := hc) (hg := hg)
  exact Avoid.IsCopy.isSigmaCentredIn h hB (rel_mem hW hc hg) rfl rfl he

/-- The avoiding poset has the countable chain condition. -/
theorem hasCCC_poset : HasCCC N (poset hW hB hc hg) :=
  isSigmaCentredIn_implies_hasCCC _ (isSigmaCentredIn_poset hW hB hc hg)

/-- The avoiding poset preserves the sets which meet all infinite sets of a countable model. -/
theorem rowPreservingFor_poset : RowPreservingFor N (poset hW hB hc hg) tailRows := by
  obtain ⟨e, he, h⟩ := exists_isCopy (hW := hW) (hB := hB) (hc := hc) (hg := hg)
  exact ((hasTests_avoid hB (rel_mem hW hc hg) he h).rowPreservingOn
    (hasCCC_poset hW hB hc hg)).rowPreservingFor

/-- The set of cells is hereditarily countable. -/
theorem cells_small {θ : ZFSet.{u}} (hθ : θ ∈ N) (hr : IsRegularCardinalIn N θ)
    (hω : ZFSet.omega ∈ θ) : cells.{u} ∈ heredCardLtIn N θ := by
  have h := omega_mem_heredCardLtIn hθ hr.1 hω
  exact prod_mem_heredCardLtIn hθ hr hω (finSeqs_mem_heredCardLtIn hθ hr hω h)
    (insert_mem_heredCardLtIn hθ hr hω h h)

/-- The avoiding poset satisfies the isomorphism condition. -/
theorem isPicIn_poset : IsPicIn N (poset hW hB hc hg) :=
  isPicIn_of_countable (isProperIn_of_hasCCC _ (hasCCC_poset hW hB hc hg)) fun _ hp ↦
    subset_mem_heredCardLtIn_of_mem aleph1In_mem isCardinalIn_aleph1In
      (trans (ForcingPoset.P_mem _) hp)
      (cells_small aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In) (poset_subset hp)

end OneStep

section Spec

variable {M : CTM.{u}} {B b : ZFSet.{u}} (hB : B ∈ M.carrier) (hb : b ∈ M.carrier)

/-- The iteration of the avoiding posets for the families given by `b`. -/
@[expose] noncomputable def avoidSpec : CSIterSpec M (aleph2In M.carrier) := (avoidData hB).spec hb

/-- The iterands satisfy the isomorphism condition. -/
theorem supplies_avoid_isPicIn :
    Supplies (avoidSpec hB hb) fun N Q ↦ IsPicIn N.carrier Q :=
  (avoidData hB).supplies_spec hb fun _ hN _ _ hc hg ↦
    isPicIn_poset (hN aleph1In_mem) (hN hB) hc hg

/-- The iterands preserve the sets which meet all infinite sets of a countable model. -/
theorem supplies_avoid_rowPreservingFor :
    Supplies (avoidSpec hB hb) fun N Q ↦ RowPreservingFor N.carrier Q tailRows :=
  (avoidData hB).supplies_spec hb fun _ hN _ _ hc hg ↦
    rowPreservingFor_poset (hN aleph1In_mem) (hN hB) hc hg

/-- The iterands preserve Souslin trees. -/
theorem supplies_avoid_preservesSouslin : Supplies (avoidSpec hB hb) PreservesSouslin :=
  (avoidData hB).supplies_spec hb fun _ hN _ _ hc hg ↦
    preservesSouslin_of_isSigmaCentredIn (isSigmaCentredIn_poset (hN aleph1In_mem) (hN hB) hc hg)

/-- The names of the conditions are small. -/
theorem avoidSpec_small (γ : ZFSet.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    (avoidSpec hB hb).stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier := by
  have h : cells.{u} ∈ PartitionForcing.Small M.carrier :=
    cells_small aleph2In_mem aleph2_regular omega_mem_aleph2
  exact (avoidData hB).names_small hcc hs (fun _ hz ↦ small_trans h hz)
    (hasInjectionIn_trans cells_mem (tc_mem cells_mem) aleph1In_mem
      (hasInjectionIn_of_subset cells_mem (subset_tc _)) (small_size h))

end Spec

end TopologyByExample.Forcing.AvoidCoding
