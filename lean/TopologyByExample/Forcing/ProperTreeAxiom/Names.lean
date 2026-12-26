/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Stages
import TopologyByExample.Forcing.CoherentTree.Truth
import all TopologyByExample.Forcing.Examples.PFAModelCore
import TopologyByExample.Forcing.Boolean.Equality

/-!
# Names for proper posets which keep a property

Let `Q` be a proper poset in a generic extension which keeps a property. We find names for `Q`
which are forced by all conditions to name a proper poset which keeps the property: below some
condition of the generic filter they name `Q`, and elsewhere a trivial poset.

The mixing of names and the treatment of the trivial poset are adapted from
`TopologyByExample.Forcing.Examples.PFAModelCore`, which was written by Gemini (Google's AI model)
and refactored by Antigravity (Google's AI model) working under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

variable {φ : ZFFormula} {M : CTM.{u}} {W A L o : ZFSet.{u}}

/-- The names `A`, `L`, `o` are forced to name a proper poset which keeps `φ` at `W`. -/
structure NamesKeeping (φ : ZFFormula) (W : ZFSet.{u}) (M : CTM.{u}) (P le A L o : ZFSet.{u}) :
    Prop where
  mem₁ : A ∈ M.carrier
  mem₂ : L ∈ M.carrier
  mem₃ : o ∈ M.carrier
  good : IsGoodStageTriple M.carrier P le A L o
  keep : Realize M.carrier (forcesF (keepF.{u} φ)) (envCons P (envCons le (envCons ∅
    (envCons A (envCons L (envCons o (envCons (check ∅ W) fun _ ↦ ∅)))))))

/-- Names forced to name a proper poset name one in every generic extension. -/
theorem exists_poset_of_good (P : ForcingPoset M.carrier) (h1 : P.one = ∅)
    (hA : A ∈ M.carrier) (hL : L ∈ M.carrier) (ho : o ∈ M.carrier)
    (h : IsGoodStageTriple M.carrier P.P P.le A L o) {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    ∃ Q : ForcingPoset (M.extend P hK).carrier, Q.P = val K A ∧ Q.le = val K L ∧
      Q.one = val K o ∧ IsProperIn (M.extend P hK).carrier Q := by
  obtain ⟨hPM, hLeM, hraw, hA', hL', ho', hF⟩ := h
  have h0 := TransitiveModel.empty_mem M.carrier
  let ρ : ℕ → ZFSet.{u} := envCons A (envCons L (envCons o fun _ ↦ ∅))
  have hm (i : ℕ) : ρ i ∈ M.carrier := by
    rcases i with _ | _ | _ | i
    exacts [hA, hL, ho, h0]
  have hn (i : ℕ) : IsName P.P (ρ i) := by
    rcases i with _ | _ | _ | i
    exacts [hA', hL', ho', isName_empty P.P]
  have he : mkForcingPosetOfRaw hPM hLeM h0 hraw = P := ForcingPoset.ext_fields rfl rfl h1.symm
  have hr := (truth_lemma hK (isProperPosetF 0 1 2) hm hn).mpr ⟨∅, h1 ▸ hK.one_mem, he ▸ hF⟩
  have hv (i : ℕ) : val K (ρ i) ∈ (M.extend P hK).carrier := ⟨ρ i, hm i, hn i, rfl⟩
  obtain ⟨hq, hp⟩ := (realize_isProperPosetF (M := (M.extend P hK).carrier) (iP := 0) (ile := 1)
    (ione := 2) (ρ := val K ∘ ρ) (hv 0) (hv 1) (hv 2)).mp hr
  exact ⟨_, rfl, rfl, rfl, hp⟩

/-- The trivial poset, as a poset in a transitive model. -/
theorem exists_trivial_poset (N : CTM.{u}) : ∃ Q : ForcingPoset N.carrier, Q.P = {∅} ∧
    Q.le = {ZFSet.pair ∅ ∅} ∧ Q.one = ∅ ∧ IsProperIn N.carrier Q := by
  have h0 : (∅ : ZFSet.{u}) ∈ N.carrier := TransitiveModel.empty_mem _
  have hP : ({∅} : ZFSet.{u}) ∈ N.carrier := singleton_mem h0
  have hL : ({ZFSet.pair ∅ ∅} : ZFSet.{u}) ∈ N.carrier := singleton_mem (pair_mem h0 h0)
  have hraw : IsRawForcingPoset ({∅} : ZFSet.{u}) ({ZFSet.pair ∅ ∅} : ZFSet.{u}) ∅ := by
    refine ⟨ZFSet.mem_singleton.mpr rfl, fun z hz ↦ ?_, fun p hp ↦ ?_, fun p hp q _ r hr _ _ ↦ ?_,
      fun p hp ↦ ?_⟩
    · rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩
    · rw [ZFSet.mem_singleton.mp hp]
      exact ZFSet.mem_singleton.mpr rfl
    · rw [ZFSet.mem_singleton.mp hp, ZFSet.mem_singleton.mp hr]
      exact ZFSet.mem_singleton.mpr rfl
    · rw [ZFSet.mem_singleton.mp hp]
      exact ZFSet.mem_singleton.mpr rfl
  refine ⟨mkForcingPosetOfRaw hP hL h0 hraw, rfl, rfl, rfl, isProperIn_of_hasCCC _
    fun B hB hanti ↦ hasInjectionIn_trans hB hP omega_mem (hasInjectionIn_of_subset hB hanti.1)
      (hasInjectionIn_of_subset hP fun z hz ↦ ?_)⟩
  rw [ZFSet.mem_singleton.mp hz]
  exact zfNat_mem_omega 0

/-- Names are good if they name proper posets in all generic extensions. -/
theorem good_of_forall (P : ForcingPoset M.carrier) (h1 : P.one = ∅)
    (hA : A ∈ M.carrier) (hL : L ∈ M.carrier) (ho : o ∈ M.carrier)
    (hA' : IsName P.P A) (hL' : IsName P.P L) (ho' : IsName P.P o)
    (h : ∀ K (hK : IsGeneric P K), ∃ Q : ForcingPoset (M.extend P hK).carrier, Q.P = val K A ∧
      Q.le = val K L ∧ Q.one = val K o ∧ IsProperIn (M.extend P hK).carrier Q) :
    IsGoodStageTriple M.carrier P.P P.le A L o := by
  have h0 := TransitiveModel.empty_mem M.carrier
  have h0P : ∅ ∈ P.P := h1 ▸ P.one_mem_P
  let ρ : ℕ → ZFSet.{u} := envCons A (envCons L (envCons o fun _ ↦ ∅))
  have hm (i : ℕ) : ρ i ∈ M.carrier := by
    rcases i with _ | _ | _ | i
    exacts [hA, hL, ho, h0]
  have hn (i : ℕ) : IsName P.P (ρ i) := by
    rcases i with _ | _ | _ | i
    exacts [hA', hL', ho', isName_empty P.P]
  have hraw : IsRawForcingPoset P.P P.le ∅ := ⟨h0P, P.le_subset, P.le_refl,
    fun _ _ _ _ _ _ h h' ↦ P.le_trans h h', h1 ▸ P.le_one⟩
  have he : mkForcingPosetOfRaw P.P_mem P.le_mem h0 hraw = P := ForcingPoset.ext_fields rfl rfl
    h1.symm
  refine ⟨P.P_mem, P.le_mem, hraw, hA', hL', ho', ?_⟩
  rw [he]
  refine (forces_iff_forall_generic M P (isProperPosetF 0 1 2) h0P hm hn).mpr fun K hK _ ↦ ?_
  have hv (i : ℕ) : val K (ρ i) ∈ (M.extend P hK).carrier := ⟨ρ i, hm i, hn i, rfl⟩
  refine (realize_isProperPosetF (M := (M.extend P hK).carrier) (iP := 0) (ile := 1)
    (ione := 2) (ρ := val K ∘ ρ) (hv 0) (hv 1) (hv 2)).mpr ?_
  obtain ⟨Q, hP, hle, hone, hprop⟩ := h K hK
  have hraw : IsRawForcingPoset Q.P Q.le Q.one := ⟨Q.one_mem_P, Q.le_subset, Q.le_refl,
    fun _ _ _ _ _ _ h h' ↦ Q.le_trans h h', Q.le_one⟩
  have hraw' : IsRawForcingPoset (val K A) (val K L) (val K o) := hP ▸ hle ▸ hone ▸ hraw
  refine ⟨hraw', ?_⟩
  rwa [show mkForcingPosetOfRaw (hv 0) (hv 1) (hv 2) hraw' = Q from
    ForcingPoset.ext_fields hP.symm hle.symm hone.symm]

/-- **Mixing.** A proper poset in `M[G]` which keeps a property has names which all conditions force
to name a proper poset keeping the property. -/
theorem exists_namesKeeping (P : ForcingPoset M.carrier) (h1 : P.one = ∅) (hW : W ∈ M.carrier)
    (hall : ∀ K (hK : IsGeneric P K), Holds φ (M.extend P hK).carrier W)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (Q : ForcingPoset (M.extend P hG).carrier)
    (hQ : IsProperIn (M.extend P hG).carrier Q) (hQk : Keeps φ W (M.extend P hG) Q) :
    ∃ A L o, NamesKeeping φ W M P.P P.le A L o ∧
      val G A = Q.P ∧ val G L = Q.le ∧ val G o = Q.one := by
  obtain ⟨A, L, o, hA, hL, ho, hgood, hvA, hvL, hvo⟩ := mixProperPosetNames M P h1 hG Q hQ
  have ⟨_, _, _, hA', hL', ho', _⟩ := hgood
  have h0 := TransitiveModel.empty_mem M.carrier
  have h0P : ∅ ∈ P.P := h1 ▸ P.one_mem_P
  let ρ : ℕ → ZFSet.{u} := envCons A (envCons L (envCons o (envCons (check ∅ W) fun _ ↦ ∅)))
  have hm (i : ℕ) : ρ i ∈ M.carrier := by
    rcases i with _ | _ | _ | _ | i
    exacts [hA, hL, ho, check_mem h0 hW, h0]
  have hn (i : ℕ) : IsName P.P (ρ i) := by
    rcases i with _ | _ | _ | _ | i
    exacts [hA', hL', ho', isName_check h0P W, isName_empty P.P]
  have hiff (K) (hK : IsGeneric P K) : ForcesAt φ (M.extend P hK).carrier ((val K ∘ ρ) 0)
      ((val K ∘ ρ) 1) ((val K ∘ ρ) 2) ((val K ∘ ρ) 3) ((val K ∘ ρ) 4) ↔
      ForcesAt φ (M.extend P hK).carrier (val K A) (val K L) (val K o) W ∅ := by
    refine iff_of_eq ?_
    change ForcesAt φ _ _ _ _ (val K (check ∅ W)) (val K ∅) = _
    rw [val_check (h1 ▸ hK.one_mem), val_empty]
    rfl
  have hWK (K) (hK : IsGeneric P K) : W ∈ (M.extend P hK).carrier :=
    subset_genericExtension _ hK.one_mem hW
  obtain ⟨p, hpG, hp⟩ := (forcesAt_def φ).exists_forcing M P hG hm hn ((hiff G hG).mpr
    ((keeps_of_forcesAt Q (hWK G hG) hvA.symm hvL.symm hvo.symm).mpr hQk))
  have hpP := hG.subset hpG
  have hpM := trans P.P_mem hpP
  let A₁ := mixTwo P p A trivQP
  let L₁ := mixTwo P p L trivQle
  let o₁ := mixTwo P p o trivQone
  have hA₁ : A₁ ∈ M.carrier := mixTwo_mem P hpM hA trivQP_mem
  have hL₁ : L₁ ∈ M.carrier := mixTwo_mem P hpM hL trivQle_mem
  have ho₁ : o₁ ∈ M.carrier := mixTwo_mem P hpM ho h0
  have hA₁' : IsName P.P A₁ := isName_mixTwo P hA' (isName_check h0P _)
  have hL₁' : IsName P.P L₁ := isName_mixTwo P hL' (isName_check h0P _)
  have ho₁' : IsName P.P o₁ := isName_mixTwo P ho' (isName_empty P.P)
  have key (K) (hK : IsGeneric P K) : ∃ Q : ForcingPoset (M.extend P hK).carrier,
      Q.P = val K A₁ ∧ Q.le = val K L₁ ∧ Q.one = val K o₁ ∧
        IsProperIn (M.extend P hK).carrier Q ∧ Keeps φ W (M.extend P hK) Q := by
    by_cases hpK : p ∈ K
    · obtain ⟨Q, hP, hle, hone, hprop⟩ := exists_poset_of_good P h1 hA hL ho hgood hK
      refine ⟨Q, hP.trans (val_mixTwo_of_mem P hK hpK).symm,
        hle.trans (val_mixTwo_of_mem P hK hpK).symm,
        hone.trans (val_mixTwo_of_mem P hK hpK).symm, hprop, ?_⟩
      exact (keeps_of_forcesAt Q (hWK K hK) hP hle hone).mp ((hiff K hK).mp (hp K hK hpK))
    · obtain ⟨Q, hP, hle, hone, hprop⟩ := exists_trivial_poset (M.extend P hK)
      have h0K : ∅ ∈ K := h1 ▸ hK.one_mem
      exact ⟨Q, hP.trans ((val_mixTwo_of_notMem P hpP hK hpK).trans (val_check h0K _)).symm,
        hle.trans ((val_mixTwo_of_notMem P hpP hK hpK).trans (val_check h0K _)).symm,
        hone.trans ((val_mixTwo_of_notMem P hpP hK hpK).trans (val_empty K)).symm, hprop,
        keeps_of_trivial _ Q hP (hall K hK)⟩
  refine ⟨A₁, L₁, o₁, ⟨hA₁, hL₁, ho₁, good_of_forall P h1 hA₁ hL₁ ho₁ hA₁' hL₁' ho₁' fun K hK ↦ ?_,
    (forces_keepF_iff P h1 hW hA₁ hL₁ ho₁ hA₁' hL₁' ho₁').mpr fun K hK ↦ ?_⟩,
    (val_mixTwo_of_mem P hG hpG).trans hvA, (val_mixTwo_of_mem P hG hpG).trans hvL,
    (val_mixTwo_of_mem P hG hpG).trans hvo⟩
  · obtain ⟨Q, hP, hle, hone, hprop, -⟩ := key K hK
    exact ⟨Q, hP, hle, hone, hprop⟩
  · obtain ⟨Q, hP, hle, hone, -, hk⟩ := key K hK
    exact (keeps_of_forcesAt Q (hWK K hK) hP hle hone).mpr hk

end TopologyByExample.Forcing
