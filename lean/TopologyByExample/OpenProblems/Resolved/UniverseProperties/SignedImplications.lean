/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Guess
public import TopologyByExample.Forcing.SmallSplitting.Power
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.Resolved.EfimovSplitting.FreeTower
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.BorelGuessesRule
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondSpace
import all TopologyByExample.OpenProblems.Conditional.EfimovSplittingAleph
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.MengerAlphaRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SequentialCompactnessRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TightnessRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules
import TopologyByExample.Theorems.BorelGuesses.Space
import TopologyByExample.Theorems.CantorCubeSequences
import TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.Theorems.CompactUltrafilterSelection
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.UniverseProperties.AlphaSplittingNumber
import TopologyByExample.Theorems.UniverseProperties.MaskedMatrix

/-!
# Signed implications between topological properties of universes

The two guessing arguments which give countably compact sub-Ostaszewski spaces also refute
`A`. The resulting hereditarily separable nonsequential compactum has countable tightness.

In Model 10 the power of ℵ₂ is at most the continuum. The splitting family of size ℵ₂
therefore witnesses failure of `T` in the presence of Martin's axiom at ℵ₁.

Together `T` and `V` would force 𝔱 < 𝔥 = 𝔰 = 𝔟 = 𝔡. This excludes both `Al` and `Mp`.
The same construction also rules out near coherence of filters.

Under `I`, small splitting number forces CH, and large splitting number forces both covering
properties `Me` and `M`. This identifies five apparently different strengthenings of `I`.
For `I` and `Al` to hold together we would need the splitting number strictly below the bounding
number, hence below the continuum. The splitting tower construction then bounds it below by ℵω.
Equality is impossible, since a countable product of sequentially compact Cantor cubes is
sequentially compact, so a countable sum of cardinals below 𝔰 is still below 𝔰.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal
open scoped Ordinal

namespace TopologyByExample.UniverseRules

open CardinalCharacteristics UniverseProperty

/-- A splitting family of size at most ℵ₂ and a small power of ℵ₂ refute `T`. -/
theorem S2_and_P2_imp_not_T (hs : splittingNumber ≤ ℵ_ 2)
    (hp : (2 : Cardinal.{0}) ^ ℵ_ 2 ≤ 𝔠) : ¬T := fun ht ↦
  (T_iff_library.mp ht).lt_two_pow_splittingNumber.not_ge
    ((power_le_power_left two_ne_zero hs).trans hp)

/-- The power bound forces the continuum above ℵ₂. -/
theorem P2_imp_not_C2 (hp : (2 : Cardinal.{0}) ^ ℵ_ 2 ≤ 𝔠) : ¬UniversePrinciple.C2 :=
  fun hc ↦ (cantor (ℵ_ 2 : Cardinal.{0})).not_ge (hp.trans hc.le)

/-- At continuum ℵ₂ there is always a splitting family of size at most ℵ₂. -/
theorem C2_imp_S2 (hc : UniversePrinciple.C2) : splittingNumber ≤ ℵ_ 2 :=
  splittingNumber_le_continuum.trans hc.le

/-- A splitting family of size ℵ₁ has size at most ℵ₂. -/
theorem D_imp_S2 (hd : D) : splittingNumber ≤ ℵ_ 2 := by
  rw [D_iff.mp hd]
  exact aleph_le_aleph.mpr one_le_two

/-- A large tower number and the cardinal bound on separable sequentially compact compacta
force as few subsets of ω₂ as reals. -/
theorem C_and_V_imp_P2 (hc : C) (hv : V) : (2 : Cardinal.{0}) ^ ℵ_ 2 ≤ 𝔠 :=
  (power_le_power_left two_ne_zero (aleph_two_le (C_iff.mp hc))).trans
    (V_iff_library.mp hv).two_pow_towerNumber.le

/-- When the splitting number exceeds ℵ₂, the Cantor cube of weight ℵ₂ is sequentially compact. -/
theorem not_S2_and_V_imp_P2 (hs : ¬splittingNumber ≤ ℵ_ 2) (hv : V) :
    (2 : Cardinal.{0}) ^ ℵ_ 2 ≤ 𝔠 :=
  (V_iff_library.mp hv).power_le_of_lt_splittingNumber (lt_of_not_ge hs)

/-- With splitting number at most ℵ₂, the trilemma forces the continuum to be ℵ₁ or ℵ₂. -/
theorem S2_and_not_BN_and_I_imp_C2 (hs : splittingNumber ≤ ℵ_ 2) (hb : ¬BN) (hi : I) :
    UniversePrinciple.C2 := by
  have h : ℵ₁ < 𝔠 := aleph_one_le_continuum.lt_of_ne' fun he ↦ hb (BN_iff.mpr he)
  exact (aleph_two_le h).eq_or_lt.resolve_right (fun hl ↦ EfimovSplitting.not_trilemma hs
    (by exact_mod_cast EfimovSplitting.cofinalCountable_aleph 2) hl hi) |>.symm

/-- The cardinal restrictions imposed by the two assertions on sequential compactness. -/
theorem T_and_V_bounds (ht : T) (hv : V) :
    towerNumber < distributivityNumber ∧ distributivityNumber = splittingNumber ∧
      splittingNumber = boundingNumber ∧ boundingNumber = dominatingNumber := by
  have h := T_iff_library.mp ht
  have v := V_iff_library.mp hv
  have hd := h.distributivityNumber_eq_dominatingNumber v
  have hs := distributivityNumber_le_splittingNumber.antisymm
    (splittingNumber_le_dominatingNumber.trans hd.ge)
  have hb := distributivityNumber_le_boundingNumber.antisymm
    (boundingNumber_le_dominatingNumber.trans hd.ge)
  refine ⟨lt_of_not_ge fun he ↦ h.lt_two_pow_distributivityNumber.not_ge ?_,
    hs, hs.symm.trans hb, hb.symm.trans hd⟩
  exact (power_le_power_left two_ne_zero he).trans v.two_pow_towerNumber.le

/-- Under both assertions on compacta there is an α₂ space which is not α₁. -/
theorem T_and_V_imp_not_Al (ht : T) (hv : V) : ¬Al := by
  obtain ⟨Y, _, -, h₂, h₁⟩ := Alpha.exists_two_not_one_of_boundingNumber_le_splittingNumber
    (T_and_V_bounds ht hv).2.2.1.ge
  exact fun ha ↦ h₁ (ha Y h₂)

/-- Under both assertions on compacta two Menger sets of reals can have non-Menger product. -/
theorem T_and_V_imp_not_Mp (ht : T) (hv : V) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp
    ((T_and_V_bounds ht hv).2.2.2.ge.trans boundingNumber_le_reapingNumber)

open Filter Set in
/-- The free ultrafilters extending two separated towers witness failure of near coherence. -/
theorem T_and_V_imp_not_NCF (ht : T) (hv : V) :
    ¬OpenProblems.PorterWoodsMonkSetTheory.NCFProp := by
  have h := T_iff_library.mp ht
  have v := V_iff_library.mp hv
  obtain ⟨H, hH, -⟩ := h.exists_tower_separating_images v (𝓗 := ∅)
    (by rw [mk_eq_zero]; exact zero_le) (by simp)
  obtain ⟨S, hS, hs⟩ := h.exists_tower_separating_images v (𝓗 := {H})
    (by rw [mk_singleton]; exact one_le_aleph0.trans aleph0_le_continuum) (by simpa)
  obtain ⟨U, hu, hU⟩ := exists_ultrafilter_of_almostDecreasing hH.infinite
    (fun _ _ hij ↦ hH.almostSubset_of_le hij.le)
  obtain ⟨W, hw, hW⟩ := exists_ultrafilter_of_almostDecreasing hS.infinite
    (fun _ _ hij ↦ hS.almostSubset_of_le hij.le)
  intro hn
  obtain ⟨f, hf, he⟩ := hn U W hu hw
  obtain ⟨i, hi⟩ := hs H (mem_singleton H) f f hf hf
  have hm : f ⁻¹' (f '' H i) ∈ W :=
    (he _).mp (mem_of_superset (hU i) (subset_preimage_image _ _))
  have hfin : (f ⁻¹' (f '' H i ∩ f '' S i)).Finite := by
    refine (hi.biUnion fun n _ ↦ hf n).subset fun n hn ↦ ?_
    exact mem_iUnion₂.mpr ⟨f n, hn, rfl⟩
  obtain ⟨n, ⟨h₁, h₂⟩, h₃⟩ :=
    Filter.nonempty_of_mem (inter_mem (inter_mem hm (hW i)) (hw hfin.compl_mem_cofinite))
  exact h₃ ⟨h₁, mem_image_of_mem f h₂⟩

private theorem not_A_of_subOstaszewski (h : ExistsCountablyCompactSubOstaszewskiSpace) : ¬A := by
  obtain ⟨Y, _, hc, h₂, _, hn⟩ := h.exists_compact_not_sequential
  exact fun ha ↦ hn (ha Y hc h₂ CompactHausdorff.hereditarilySeparable_countablyTight)

/-- Missed Borel guesses and a Souslin tree refute the Moore–Mrówka assertion. -/
theorem WB_and_not_O_imp_not_A (h : BorelGuessesMissed) (ho : ¬O) : ¬A :=
  not_A_of_subOstaszewski (existsCountablyCompactSubOstaszewskiSpace_of_borelGuessesMissed
    (not_not.mp (mt O_iff.mpr ho)) h)

/-- An escaping guess refutes the Moore–Mrówka assertion. -/
theorem EG_imp_not_A (h : EscapingGuess) : ¬A :=
  not_A_of_subOstaszewski (existsCountablyCompactSubOstaszewskiSpace_of_escapingGuess h)

/-- With the strict power-set inequality, Moore–Mrówka implies the Souslin hypothesis. -/
theorem A_and_X_imp_O (ha : A) (hx : X) : O := by
  by_contra ho
  exact WB_and_not_O_imp_not_A (X_imp_borelGuessesMissed hx) ho ha

/-- The extent consequence of `F` suffices for `J`. -/
theorem F_imp_J (hf : F) : J := E_imp_J (F_imp_E hf)

/-- Together with Moore–Mrówka, `F` gives sequential compactness for T₅ compacta. -/
theorem A_and_F_imp_B (ha : A) (hf : F) : B := A_and_J_imp_B ha (F_imp_J hf)

/-- Under `K`, every hereditarily separable compact Hausdorff space is
sequentially compact. In particular no such space can witness the failure of `B`. -/
theorem seqCompactSpace_of_K (hk : K) (X : Type) [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [HereditarilySeparableSpace X] : SeqCompactSpace X := by
  have := hk X
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  infer_instance

/-- Under the trilemma, `BN`, `D`, `Pa`, `¬Me` and `¬M` are equivalent. -/
theorem I_dichotomy (hi : I) : (BN ∧ D ∧ Pa ∧ ¬Me ∧ ¬M) ∨ (¬BN ∧ ¬D ∧ ¬Pa ∧ Me ∧ M) := by
  by_cases h : BN
  · exact Or.inl ⟨h, BN_imp_D h, BN_imp_Pa h, BN_imp_not_Me h, BN_imp_not_M h⟩
  have hd : ¬D := fun hd ↦ D_and_not_BN_imp_not_I hd h hi
  have hm := not_D_imp_Me hd
  exact Or.inr ⟨h, hd, fun hp ↦ Pa_imp_not_Me hp hm, hm, not_D_imp_M hd⟩

/-- No countable sequence of smaller cardinals is cofinal in the splitting number. -/
theorem iSup_lt_splittingNumber {f : ℕ → Cardinal.{0}} (hf : ∀ n, f n < splittingNumber) :
    (⨆ n, f n) < splittingNumber := by
  let Y (n : ℕ) := (f n).out
  have : ∀ n, SeqCompactSpace (Y n → Bool) := fun n ↦
    (seqCompactSpace_cantorCube_iff _).mpr ((mk_out (f n)).trans_lt (hf n))
  have h : SeqCompactSpace ((Σ n, Y n) → Bool) := by
    refine ⟨fun x _ ↦ ?_⟩
    let z (k : ℕ) (n : ℕ) (a : Y n) := x k ⟨n, a⟩
    obtain ⟨w, -, φ, hφ, hw⟩ := isSeqCompact_univ (x := z) fun _ ↦ Set.mem_univ _
    exact ⟨fun a ↦ w a.1 a.2, Set.mem_univ _, φ, hφ, tendsto_pi_nhds.mpr fun a ↦
      tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hw a.1) a.2⟩
  refine lt_of_le_of_lt (ciSup_le' fun n ↦ ?_) ((seqCompactSpace_cantorCube_iff _).mp h)
  refine (mk_out (f n)).symm.trans_le (mk_le_of_injective (f := Sigma.mk (β := Y) n) ?_)
  exact fun _ _ h ↦ eq_of_heq (Sigma.mk.inj h).2

private theorem splittingNumber_ne_aleph_omega : splittingNumber ≠ ℵ_ ω := by
  intro he
  have h := iSup_lt_splittingNumber (f := fun n ↦ ℵ_ n) fun n ↦
    (aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 n)).trans_eq he.symm
  refine h.not_ge ?_
  rw [he, aleph_limit Ordinal.isSuccLimit_omega0]
  refine ciSup_le' fun i ↦ ?_
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp i.property
  rw [hn]
  exact le_ciSup bddAbove_of_small n

/-- A simultaneous instance of `I` and `Al` requires ℵω < 𝔰 < 𝔟 = 𝔡 ≤ 𝔠. -/
theorem I_and_Al_bounds (hi : I) (ha : Al) :
    (ℵ_ ω : Cardinal.{0}) < splittingNumber ∧ splittingNumber < boundingNumber ∧
      boundingNumber = dominatingNumber ∧ dominatingNumber ≤ 𝔠 := by
  have hsb : splittingNumber < boundingNumber := by
    by_contra! h
    obtain ⟨Y, _, -, h₂, h₁⟩ := Alpha.exists_two_not_one_of_boundingNumber_le_splittingNumber h
    exact h₁ (ha Y h₂)
  have hbd := boundingNumber_le_dominatingNumber.eq_or_lt.resolve_right fun h ↦ by
    obtain ⟨Y, _, -, h₂, h₁⟩ := Alpha.exists_two_not_one_of_boundingNumber_lt h
    exact h₁ (ha Y h₂)
  have hω := (EfimovSplitting.splittingNumber_of_trilemma hi).resolve_left
    (hsb.trans_le boundingNumber_le_continuum).ne
  exact ⟨hω.lt_of_ne' splittingNumber_ne_aleph_omega, hsb, hbd, dominatingNumber_le_continuum⟩

/-- A cofinal family of at most 𝔰 countable subsets of 𝔰 rules out `I` together with `Al`. -/
theorem I_imp_not_Al_of_cofinalCountable (hc : EfimovSplitting.CofinalCountable splittingNumber)
    (hi : I) : ¬Al := fun ha ↦
  EfimovSplitting.not_trilemma le_rfl hc
    ((I_and_Al_bounds hi ha).2.1.trans_le boundingNumber_le_continuum) hi

end TopologyByExample.UniverseRules
