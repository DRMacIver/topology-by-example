/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.JointProfiles.StrongPPointKept
public import TopologyByExample.Forcing.PowerCollapse.Collapse
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.MillerModels.CollapseReflection
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Strong P-points after a collapse

Let `𝔠 = ℵ₂`, and collapse a set to `ω₂` by partial functions of size at most `ℵ₁`. If the
extension has a strong P-point, then so has the ground model. Below a condition which forces a name
to be a strong P-point, build an increasing sequence of conditions of length `ω₂`. The condition
with the index `ξ` decides the set of naturals with the index `ξ`, and it puts a set `Y` into the
ultrafilter which is almost contained in all sets with smaller indices which it puts there. The sets
which are put into the ultrafilter by some condition of the sequence form a strong P-point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing StrongPPoint

/-- Two elements of `ω₂` have a common strict upper bound. -/
private theorem exists_above {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (ha : a ∈ aleph2In V) (hb : b ∈ aleph2In V) : ∃ γ ∈ aleph2In V, a ∈ γ ∧ b ∈ γ := by
  have ho := isOrdinal_aleph2In (M := V)
  have hs := (isLimitOrdinal_aleph2In (M := V)).2.2
  rcases (ho.mem ha).mem_trichotomous (ho.mem hb) with h | rfl | h
  · exact ⟨_, hs b hb, ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _⟩
  · exact ⟨_, hs a ha, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
  · exact ⟨_, hs a ha, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h⟩

variable {M : CTM.{u}} {A : ZFSet.{u}} (hA : A ∈ M.carrier) {G : Set ZFSet.{u}}

/-- The requirement on the condition `r` with the index `ξ`, for the table `F` of a named
ultrafilter and an enumeration `i`. -/
private def Meets (M : Set ZFSet.{u}) [TransitiveModel M] (F i ξ r : ZFSet.{u}) : Prop :=
  (∀ B ∈ powersetIn M ZFSet.omega, ZFSet.pair B ξ ∈ i → ZFSet.pair r B ∈ F ∨
    ∃ D ∈ powersetIn M ZFSet.omega, (∀ j ∈ D, j ∉ B) ∧ (∀ j ∈ ZFSet.omega, j ∉ B → j ∈ D) ∧
      ZFSet.pair r D ∈ F) ∧
  ∃ Y ∈ powersetIn M ZFSet.omega, ZFSet.pair r Y ∈ F ∧ ∀ B ∈ powersetIn M ZFSet.omega,
    ∀ η ∈ ξ, ZFSet.pair B η ∈ i → ZFSet.pair r B ∈ F → AlmostSubset Y B

private theorem definable_meets {V : Set ZFSet.{u}} [TransitiveModel V] {F i : ZFSet.{u}}
    (hF : F ∈ V) (hi : i ∈ V) : Definable2 V (Meets V F i) := by
  have hal := definable2_almostSubset (M := V)
  have hP := powersetIn_mem (M := V) omega_mem
  unfold Meets
  zfdef [hal]

/-- The requirement with a given index holds densely often. -/
private theorem exists_meets {τ F p₀ i ξ p : ZFSet.{u}}
    (h : Named M (collapseAleph2Poset M.carrier A hA) τ F p₀) (hi : i ∈ M.carrier)
    (hif : IsInjection (powersetIn M.carrier ZFSet.omega) (aleph2In M.carrier) i)
    (hξ : ξ ∈ aleph2In M.carrier) (hp : p ∈ collapseConds M.carrier A) (hpp : p₀ ⊆ p) :
    ∃ r ∈ collapseConds M.carrier A, p ⊆ r ∧ Meets M.carrier F i ξ r := by
  let P := collapseAleph2Poset M.carrier A hA
  obtain ⟨K, hK, hpK⟩ := exists_generic M P hp
  have hpK₀ : p₀ ∈ K := hK.upward hpK h.cond ((poset_le_iff hA).mpr ⟨hp, h.cond, hpp⟩)
  have hU := h.strong hK hpK₀
  have hn := collapseAleph2_noNewAleph1Sequences M hA hK
  let N := (M.extend P hK).carrier
  have hUP {B : ZFSet.{u}} (hB : B ∈ val K τ) : B ∈ powersetIn M.carrier ZFSet.omega :=
    hn.powersetIn_omega_eq ▸ (mem_powersetIn omega_mem).mpr ⟨hU.1.mem_model hB, hU.1.subset hB⟩
  have hPM : powersetIn M.carrier ZFSet.omega ∈ M.carrier := powersetIn_mem omega_mem
  have hξM := trans aleph2In_mem hξ
  have hiN := hn.subset hi
  have hτN := hU.1.mem
  -- The sets with smaller indices in the ultrafilter have a pseudointersection.
  let C := ZFSet.sep (fun B ↦ ∃ η ∈ ξ, ZFSet.pair B η ∈ i) (val K τ)
  have hξN := hn.subset hξM
  have hC : C ∈ N := sep_mem_of_definable (by zfdef) hτN
  have hCi : HasInjectionIn N C ξ := by
    refine ⟨ZFSet.pairSep (fun B η ↦ ZFSet.pair B η ∈ i) C ξ, pairSep_mem (by zfdef) hC hξN,
      ⟨fun z hz ↦ ?_, fun B hB ↦ ?_⟩, fun B hB D hD η hη h1 h2 ↦ ?_⟩
    · obtain ⟨B, hB, η, hη, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hB, hη⟩
    · obtain ⟨hBU, η, hη, hBη⟩ := ZFSet.mem_sep.mp hB
      refine ⟨η, pair_mem_pairSep.mpr ⟨hB, hη, hBη⟩, fun ζ hζ ↦ ?_⟩
      exact (isFunction_of_isFunc hif.1).2 _ _ _ (pair_mem_pairSep.mp hζ).2.2 hBη
    · have h1 := (pair_mem_pairSep.mp h1).2.2
      have h2 := (pair_mem_pairSep.mp h2).2.2
      exact hif.2 B (ZFSet.pair_mem_prod.mp (hif.1.1 h1)).1 D
        (ZFSet.pair_mem_prod.mp (hif.1.1 h2)).1 η (ZFSet.pair_mem_prod.mp (hif.1.1 h1)).2 h1 h2
  obtain ⟨Y, hY, hYC⟩ := hU.2 C hC ZFSet.sep_subset (hasInjectionIn_trans hC hξN aleph1In_mem hCi
    (hn.small_up (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hξ)))
  -- Some member of the ultrafilter decides the set with the given index.
  obtain ⟨D, hD, hDξ⟩ : ∃ D ∈ val K τ, ∀ B ∈ powersetIn M.carrier ZFSet.omega,
      ZFSet.pair B ξ ∈ i → B = D ∨ D = ZFSet.omega \ B := by
    by_cases hB : ∃ B ∈ powersetIn M.carrier ZFSet.omega, ZFSet.pair B ξ ∈ i
    · obtain ⟨B, hB, hBξ⟩ := hB
      have he (B') (hB' : B' ∈ powersetIn M.carrier ZFSet.omega) (h : ZFSet.pair B' ξ ∈ i) :
        B' = B := hif.2 B' hB' B hB ξ hξ h hBξ
      have hB' := (mem_powersetIn omega_mem).mp hB
      rcases hU.1.dichotomy (hn.subset hB'.1) hB'.2 with h | h
      · exact ⟨B, h, fun B' hB' hξ' ↦ .inl (he B' hB' hξ')⟩
      · exact ⟨_, h, fun B' hB' hξ' ↦ .inr (by rw [he B' hB' hξ'])⟩
    · exact ⟨Y, hY, fun B hB' h ↦ (hB ⟨B, hB', h⟩).elim⟩
  obtain ⟨q, hq, hqY⟩ := (h.truth hK Y (hUP hY)).mp hY
  obtain ⟨s, hs, hsD⟩ := (h.truth hK D (hUP hD)).mp hD
  obtain ⟨t, ht, htq, hts⟩ := hK.directed hq hs
  obtain ⟨r, hr, hrt, hrp⟩ := hK.directed ht hpK
  have hrC := (poset_le_iff hA).mp hrp
  refine ⟨r, hrC.1, hrC.2.2, fun B hB hBξ ↦ ?_, Y, hUP hY, h.mono hqY (hrt.trans htq),
    fun B hB η hη hBη hrB ↦ hYC B (ZFSet.mem_sep.mpr ⟨(h.truth hK B hB).mpr ⟨r, hr, hrB⟩, η, hη,
      hBη⟩)⟩
  have hrD := h.mono hsD (hrt.trans hts)
  rcases hDξ B hB hBξ with rfl | hDB
  · exact .inl hrD
  · refine .inr ⟨D, hUP hD, fun j hj ↦ ?_, fun j hj hjB ↦ ?_, hrD⟩
    · exact (ZFSet.mem_sdiff.mp (hDB ▸ hj)).2
    · exact hDB ▸ ZFSet.mem_sdiff.mpr ⟨hj, hjB⟩

/-- **Strong P-points and the collapse.** If `𝔠 = ℵ₂` and there is no strong P-point, then there is
none after collapsing a set to `ω₂` by partial functions of size at most `ℵ₁`. -/
theorem NoStrongPPointIn.collapseAleph2 (hM : NoStrongPPointIn M.carrier)
    (hc : ContinuumEqAleph2In M.carrier) (hG : IsGeneric (collapseAleph2Poset M.carrier A hA) G) :
    NoStrongPPointIn (M.extend _ hG).carrier := by
  intro U hU
  let P := collapseAleph2Poset M.carrier A hA
  obtain ⟨τ, F, p₀, -, -, h⟩ := exists_named
    (fun K hK ↦ (collapseAleph2_noNewAleph1Sequences M hA hK).aleph1In_eq) hG hU
  have hPM : powersetIn M.carrier ZFSet.omega ∈ M.carrier := powersetIn_mem omega_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hCM : collapseConds M.carrier A ∈ M.carrier := collapseConds_mem hA
  have hF := h.table
  obtain ⟨i, hi, hif⟩ := hc.2
  obtain ⟨c, hcM, hcf, hcq, hcm, hcR⟩ := exists_long_sequence hA (definable_meets hF hi) h.cond
    fun ξ hξ p hp hpp ↦ exists_meets hA h hi hif hξ hp hpp
  have hcP {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier) := apply_mem_codomain hcf hξ
  let V := ZFSet.sep (fun B ↦ ∃ ξ ∈ aleph2In M.carrier, ∃ r ∈ collapseConds M.carrier A,
    ZFSet.pair ξ r ∈ c ∧ ZFSet.pair r B ∈ F) (powersetIn M.carrier ZFSet.omega)
  have hV : V ∈ M.carrier := sep_mem_of_definable (by zfdef) hPM
  have hVm {B : ZFSet.{u}} : B ∈ V ↔ ∃ ξ ∈ aleph2In M.carrier, ZFSet.pair (apply c ξ) B ∈ F := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨ξ, hξ, hB⟩ ↦
      ⟨(h.sub hB).2, ξ, hξ, _, hcP hξ, pair_apply hcf hξ, hB⟩⟩
    rintro ⟨-, ξ, hξ, r, -, hr, hB⟩
    exact ⟨ξ, hξ, (apply_eq_of_mem (isFunction_of_isFunc hcf) hr).symm ▸ hB⟩
  have hmono {ξ ζ B : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier) (hζ : ζ ∈ ξ)
      (hB : ZFSet.pair (apply c ζ) B ∈ F) : ZFSet.pair (apply c ξ) B ∈ F :=
    h.mono hB ((poset_le_iff hA).mpr ⟨hcP hξ, hcP (isOrdinal_aleph2In.isTransitive _ hξ hζ),
      hcm ξ hξ ζ hζ⟩)
  have hstr {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier) {K} (hK : IsGeneric P K)
      (hKξ : apply c ξ ∈ K) := h.strong hK
    (hK.upward hKξ h.cond ((poset_le_iff hA).mpr ⟨hcP hξ, h.cond, hcq ξ hξ⟩))
  -- What a condition puts into the ultrafilter follows from what it has put there.
  have hval {ξ B : ZFSet.{u}} (hB : ZFSet.pair (apply c ξ) B ∈ F) {K} (hK : IsGeneric P K)
      (hKξ : apply c ξ ∈ K) : B ∈ val K τ := (h.iff (h.sub hB).1 (h.sub hB).2).mp hB K hK hKξ
  have hstrong : ∀ C ∈ M.carrier, C ⊆ V → HasInjectionIn M.carrier C (aleph1In M.carrier) →
      ∃ Y ∈ V, ∀ B ∈ C, AlmostSubset Y B := by
    intro C hC hCV hC1
    obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hC h2
      (R := fun B ξ ↦ (∃ η ∈ ξ, ZFSet.pair B η ∈ i) ∧ ∃ ζ ∈ ξ, ∃ r ∈ collapseConds M.carrier A,
        ZFSet.pair ζ r ∈ c ∧ ZFSet.pair r B ∈ F) (by zfdef) fun B hB ↦ by
        obtain ⟨hBP, ζ, hζ, r, hr, hcr, hrB⟩ := ZFSet.mem_sep.mp (hCV hB)
        obtain ⟨γ, hγ, h1, h2⟩ := exists_above (apply_mem_codomain hif.1 hBP) hζ
        exact ⟨γ, hγ, ⟨_, h1, pair_apply hif.1 hBP⟩, ζ, h2, r, hr, hcr, hrB⟩
    have hgr : ran g ⊆ aleph2In M.carrier := fun ξ hξ ↦ by
      obtain ⟨B, hB⟩ := mem_ran.mp hξ
      exact (ZFSet.pair_mem_prod.mp (hgf.1 hB)).2
    obtain ⟨β, hβ, hb⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hg) hgr
      (hasInjectionIn_trans (ran_mem hg) hC aleph1In_mem (hasInjectionIn_ran_of_func hC hg hgf) hC1)
    obtain ⟨-, Y, -, hY, hYB⟩ := hcR β hβ
    refine ⟨Y, hVm.mpr ⟨β, hβ, hY⟩, fun B hB ↦ ?_⟩
    have hp := pair_apply hgf hB
    have hgβ := hb (mem_ran.mpr ⟨B, hp⟩)
    have ho := isOrdinal_aleph2In.mem hβ
    obtain ⟨⟨η, hη, hBη⟩, ζ, hζ, r, -, hcr, hrB⟩ := hgs _ _ hp
    refine hYB B (ZFSet.mem_sep.mp (hCV hB)).1 η (ho.isTransitive _ hgβ hη) hBη
      (hmono hβ (ho.isTransitive _ hgβ hζ) ?_)
    exact (apply_eq_of_mem (isFunction_of_isFunc hcf) hcr).symm ▸ hrB
  refine hM V ⟨⟨hV, fun B hB ↦ ?_, fun B D hB hD hDω hBD ↦ ?_, fun B D hB hD ↦ ?_,
    fun B hB hBω ↦ ?_, fun C hC hCV hCc ↦ hstrong C hC hCV ?_⟩, hstrong⟩
  · obtain ⟨ξ, hξ, hB⟩ := hVm.mp hB
    obtain ⟨K, hK, hKξ⟩ := exists_generic M P (hcP hξ)
    exact (hstr hξ hK hKξ).1.infinite (hval hB hK hKξ)
  · obtain ⟨ξ, hξ, hB⟩ := hVm.mp hB
    refine hVm.mpr ⟨ξ, hξ, (h.iff (hcP hξ) ((mem_powersetIn omega_mem).mpr ⟨hD, hDω⟩)).mpr
      fun K hK hKξ ↦ ?_⟩
    exact (hstr hξ hK hKξ).1.upward (hval hB hK hKξ) (subset_genericExtension P hK.one_mem hD)
      hDω hBD
  · obtain ⟨ξ, hξ, hBξ⟩ := hVm.mp hB
    obtain ⟨ζ, hζ, hDζ⟩ := hVm.mp hD
    obtain ⟨γ, hγ, h1, h2⟩ := exists_above hξ hζ
    have hB' := (mem_powersetIn omega_mem).mp (ZFSet.mem_sep.mp hB).1
    have hD' := (mem_powersetIn omega_mem).mp (ZFSet.mem_sep.mp hD).1
    refine hVm.mpr ⟨γ, hγ, (h.iff (hcP hγ) ((mem_powersetIn omega_mem).mpr
      ⟨inter_mem hB'.1 hD'.1, fun j hj ↦ hB'.2 (ZFSet.mem_inter.mp hj).1⟩)).mpr fun K hK hKγ ↦ ?_⟩
    exact (hstr hγ hK hKγ).1.inter (hval (hmono hγ h1 hBξ) hK hKγ) (hval (hmono hγ h2 hDζ) hK hKγ)
  · have hBP := (mem_powersetIn omega_mem).mpr ⟨hB, hBω⟩
    have hξ := apply_mem_codomain hif.1 hBP
    refine ((hcR _ hξ).1 B hBP (pair_apply hif.1 hBP)).imp (fun h ↦ hVm.mpr ⟨_, hξ, h⟩) ?_
    rintro ⟨D, hD, hDB, hBD, hF⟩
    obtain rfl : D = ZFSet.omega \ B := ZFSet.ext fun j ↦
      ⟨fun hj ↦ ZFSet.mem_sdiff.mpr ⟨((mem_powersetIn omega_mem).mp hD).2 hj, hDB j hj⟩,
        fun hj ↦ hBD j (ZFSet.mem_sdiff.mp hj).1 (ZFSet.mem_sdiff.mp hj).2⟩
    exact hVm.mpr ⟨_, hξ, hF⟩
  · exact hasInjectionIn_trans hC omega_mem aleph1In_mem hCc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- The last step of the constructions keeps the absence of strong P-points. -/
theorem LastStep.noStrongPPointIn {W N : CTM.{u}} (h : LastStep W N)
    (hc : ContinuumEqAleph2In W.carrier) (hW : NoStrongPPointIn W.carrier) :
    NoStrongPPointIn N.carrier := by
  cases h with
  | refl => exact hW
  | souslinTree hS hT hG => exact hW.souslinTree hS hT hG
  | collapse hG => exact hW.collapseAleph2 _ hc hG

end TopologyByExample.Forcing
