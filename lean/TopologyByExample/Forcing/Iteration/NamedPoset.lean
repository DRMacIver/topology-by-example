/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Iteration.MixName
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Names for posets with a property

If every generic extension contains a set with a property given by a formula, then one name gives
such sets in all generic extensions. If the sets are posets, then the name is part of the data for a
two-step iteration.

* `PureFormula.exists_name_of_forall`: the maximum principle without a bound for the sets.
* `PureFormula.exists_name_cons`: the maximum principle for sequences of names.
* `ForcedPosetData.exists_of_names`: names for a poset as the data of the second step.
* `exists_forcedPoset`: the case of posets with largest condition `∅`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

variable {M : CTM.{u}}

/-- **The maximum principle.** If every extension of `M` contains a set with a property, then some
name in `M` names sets with this property in all extensions. -/
theorem PureFormula.exists_name_of_forall {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hR : PureFormula R) (P : ForcingPoset M.carrier) {c : ℕ → ZFSet.{u}}
    (hc : ∀ i, c i ∈ M.carrier) (hcn : ∀ i, IsName P.P (c i))
    (h : ∀ G (hG : IsGeneric P G), ∃ a ∈ (M.extend P hG).carrier,
      R (M.extend P hG).carrier (envCons a (val G ∘ c))) :
    ∃ A ∈ M.carrier, IsName P.P A ∧ ∀ G (hG : IsGeneric P G),
      R (M.extend P hG).carrier (envCons (val G A) (val G ∘ c)) := by
  obtain ⟨φ, hφ⟩ := hR.exists_formula
  have hm {σ} (hσ : σ ∈ M.carrier) (i) : envCons σ c i ∈ M.carrier := by
    cases i <;> [exact hσ; exact hc _]
  have hn {σ} (hσ : IsName P.P σ) (i) : IsName P.P (envCons σ c i) := by
    cases i <;> [exact hσ; exact hcn _]
  have he (G : Set ZFSet.{u}) (σ) : val G ∘ envCons σ c = envCons (val G σ) (val G ∘ c) := by
    funext i
    cases i <;> rfl
  have key {G σ} (hG : IsGeneric P G) (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) :
      R (M.extend P hG).carrier (envCons (val G σ) (val G ∘ c)) ↔
        ∃ r ∈ G, Forces P φ r (envCons σ c) := by
    rw [← truth_lemma hG φ (hm hσ) (hn hσn), ← he]
    exact (hφ _ (M.extend P hG).model.trans _ fun i ↦ ⟨_, hm hσ i, hn hσn i, rfl⟩).symm
  -- a set of names which suffices
  let D := ZFSet.sep (fun r ↦ ∃ σ ∈ M.carrier, IsName P.P σ ∧ Forces P φ r (envCons σ c)) P.P
  have hN : Definable2 M.carrier fun r σ ↦ IsName P.P σ ∧ Forces P φ r (envCons σ c) :=
    .and ((definable1_isName P.P_mem).reindex fun _ ↦ 1) (definable_forces_cons M P φ hc)
  obtain ⟨B₀, hB₀, hB⟩ := collection_of_definable hN
    (show D ∈ M.carrier from sep_mem_of_definable ((DefinablePred.ex (hN.reindex
      (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) P.P_mem)
    fun r hr ↦ (ZFSet.mem_sep.mp hr).2
  let B := ZFSet.sep (IsName P.P) B₀
  have hBM : B ∈ M.carrier := sep_mem_of_definable (definable1_isName P.P_mem) hB₀
  obtain ⟨A, τ, hA, hAa, hAs, hAd, hτ, hτn⟩ := mixName_exists M P P.one_mem_P hBM
    (fun σ hσ ↦ (ZFSet.mem_sep.mp hσ).2) (definable_forces_cons M P φ hc) fun r hr _ ↦ by
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hr
      obtain ⟨_, ⟨σ, hσ, hσn, rfl⟩, ha⟩ := h G hG
      obtain ⟨s, hsG, hs⟩ := (key hG hσ hσn).mp ha
      obtain ⟨w, hwG, hwr, hws⟩ := hG.directed hrG hsG
      have hwP := hG.subset hwG
      obtain ⟨π, hπ, hπn, hπf⟩ := hB w (ZFSet.mem_sep.mpr ⟨hwP, σ, hσ, hσn, hs.mono hws⟩)
      exact ⟨w, hwP, hwr, π, ZFSet.mem_sep.mpr ⟨hπ, hπn⟩, hπf⟩
  refine ⟨τ, hτ, hτn, fun G hG ↦ ?_⟩
  obtain ⟨a, ha, haG⟩ := CSIterMix.meets hA hAa hAd hG
  obtain ⟨-, σ, hσ, hf, hτσ⟩ := hAs a ha
  have hσM := trans hBM hσ
  have hσn := (ZFSet.mem_sep.mp hσ).2
  rw [(truth_eq hG hτ hσM hτn hσn).mpr ⟨a, haG, hτσ⟩]
  exact (key hG hσM hσn).mpr ⟨a, haG, hf⟩

/-- Some set has the property, which is given to the first variable. -/
@[expose] def SomeSet (R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (T : Set ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ x ∈ T, R T (envCons x ρ)

/-- **The maximum principle, for sequences of names.** A name for a witness is added to a sequence
of names. -/
theorem PureFormula.exists_name_cons {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hR : PureFormula R) {P : ForcingPoset M.carrier} {c : ℕ → ZFSet.{u}}
    (hc : ∀ i, c i ∈ M.carrier) (hcn : ∀ i, IsName P.P (c i))
    (h : ∀ G (hG : IsGeneric P G), SomeSet R (M.extend P hG).carrier (val G ∘ c)) :
    ∃ A, (∀ j, envCons A c j ∈ M.carrier) ∧ (∀ j, IsName P.P (envCons A c j)) ∧
      ∀ G (hG : IsGeneric P G), R (M.extend P hG).carrier (val G ∘ envCons A c) := by
  obtain ⟨A, hA, hAn, h⟩ := hR.exists_name_of_forall P hc hcn h
  refine ⟨A, fun j ↦ ?_, fun j ↦ ?_, fun G hG ↦ ?_⟩
  · cases j <;> [exact hA; exact hc _]
  · cases j <;> [exact hAn; exact hcn _]
  · convert h G hG using 1
    funext j
    cases j <;> rfl

/-- Names for a poset, with all names of its conditions, give the data for a two-step iteration. -/
theorem ForcedPosetData.exists_of_names {P : ForcingPoset M.carrier} {A L o : ZFSet.{u}}
    (hA : A ∈ M.carrier) (hL : L ∈ M.carrier) (ho : o ∈ M.carrier) (hAn : IsName P.P A)
    (hLn : IsName P.P L)
    (hon : IsName P.P o)
    (h : ∀ G (_ : IsGeneric P G), IsRawForcingPoset (val G A) (val G L) (val G o)) :
    ∃ Q : ForcedPosetData M P, Q.qP = A ∧ Q.qLe = L ∧ Q.qOne = o ∧
      Q.B = insert o (niceNamePool M.carrier P.P A) :=
  ⟨{ B := insert o (niceNamePool M.carrier P.P A)
     qP := A
     qLe := L
     qOne := o
     B_mem := insert_mem ho (niceNamePool_mem P.P_mem hA)
     Q_P_mem := hA
     Q_le_mem := hL
     Q_one_mem := ho
     B_names := fun _ hτ ↦ (ZFSet.mem_insert_iff.mp hτ).elim (fun h ↦ h ▸ hon)
      (fun h ↦ ((mem_niceNamePool P.P_mem hA).mp h).2.2)
     Q_P_name := hAn
     Q_le_name := hLn
     Q_one_name := hon
     Q_one_mem_B := ZFSet.mem_insert_iff.mpr (Or.inl rfl)
     evalPoset := fun {G} hG ↦ ⟨mkForcingPosetOfRaw (M := (M.extend P hG).carrier)
      ⟨A, hA, hAn, rfl⟩ ⟨L, hL, hLn, rfl⟩ ⟨o, ho, hon, rfl⟩ (h G hG), rfl, rfl, rfl⟩
     B_full := fun r hr σ hσ hσn hm ↦
      let ⟨τ, hτ, he⟩ := niceNamePool_full M P hA hAn r hr σ hσ hσn hm
      ⟨τ, ZFSet.mem_insert_iff.mpr (Or.inr hτ), he⟩ }, rfl, rfl, rfl, rfl⟩

/-- **Names for posets.** If every extension of `M` contains a poset with largest condition `∅` and
a property given by a formula, then one name gives such posets in all extensions. -/
theorem exists_forcedPoset {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R)
    (P : ForcingPoset M.carrier) {c : ℕ → ZFSet.{u}} (hc : ∀ i, c i ∈ M.carrier)
    (hcn : ∀ i, IsName P.P (c i))
    (h : ∀ G (hG : IsGeneric P G), ∃ Q : ForcingPoset (M.extend P hG).carrier, Q.one = ∅ ∧
      R (M.extend P hG).carrier (envCons Q.P (envCons Q.le (val G ∘ c)))) :
    ∃ D : ForcedPosetData M P, D.qOne = ∅ ∧ D.B = insert ∅ (niceNamePool M.carrier P.P D.qP) ∧
      ∀ G (hG : IsGeneric P G), (D.eval hG).one = ∅ ∧ R (M.extend P hG).carrier
        (envCons (D.eval hG).P (envCons (D.eval hG).le (val G ∘ c))) := by
  have he0 : IsName P.P ∅ := isName_empty _
  let R' (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
    IsRawForcingPoset (ρ 0) (ρ 1) (ρ 2) ∧ R T fun | 0 => ρ 0 | 1 => ρ 1 | i + 2 => ρ (i + 3)
  have hR' : PureFormula R' := (pureDelta0_isRawForcingPoset 0 1 2).toPureFormula.and
    ((hR.reindex (fun | 0 => 0 | 1 => 1 | i + 2 => i + 3)).of_iff fun T _ ρ _ ↦ by
      refine Iff.of_eq (congrArg _ ?_)
      funext i
      rcases i with _ | _ | i <;> rfl)
  have hv (G : Set ZFSet.{u}) (σ) (d : ℕ → ZFSet.{u}) :
      val G ∘ envCons σ d = envCons (val G σ) (val G ∘ d) := by
    funext i
    cases i <;> rfl
  have hshift (T : Set ZFSet.{u}) (x y o : ZFSet.{u}) (d : ℕ → ZFSet.{u}) :
      R' T (envCons x (envCons y (envCons o d))) ↔
        IsRawForcingPoset x y o ∧ R T (envCons x (envCons y d)) := by
    refine and_congr Iff.rfl (Iff.of_eq (congrArg _ ?_))
    funext i
    rcases i with _ | _ | i <;> rfl
  have hc' (i) : envCons ∅ c i ∈ M.carrier := by cases i <;> [exact empty_mem _; exact hc _]
  have hcn' (i) : IsName P.P (envCons ∅ c i) := by cases i <;> [exact he0; exact hcn _]
  obtain ⟨A, hA, hAn, hA'⟩ := PureFormula.exists_name_of_forall
    (R := fun T ρ ↦ ∃ y ∈ T, R' T (envCons (ρ 0) (envCons y fun i ↦ ρ (i + 1))))
    (((hR'.reindex (fun | 0 => 1 | 1 => 0 | i + 2 => i + 2)).ex).of_iff fun T _ ρ _ ↦ by
      refine exists_congr fun y ↦ and_congr Iff.rfl (Iff.of_eq (congrArg _ ?_))
      funext i
      rcases i with _ | _ | i <;> rfl) P hc' hcn' fun G hG ↦ by
      obtain ⟨Q, ho, h⟩ := h G hG
      refine ⟨Q.P, Q.P_mem, Q.le, Q.le_mem, ?_⟩
      rw [hv, val_empty]
      refine (hshift _ _ _ _ _).mpr ⟨?_, h⟩
      rw [← ho]
      exact ⟨Q.one_mem_P, Q.le_subset, Q.le_refl, fun _ _ _ _ _ _ h h' ↦ Q.le_trans h h', Q.le_one⟩
  have hc'' (i) : envCons A (envCons ∅ c) i ∈ M.carrier := by
    cases i <;> [exact hA; exact hc' _]
  have hcn'' (i) : IsName P.P (envCons A (envCons ∅ c) i) := by
    cases i <;> [exact hAn; exact hcn' _]
  obtain ⟨L, hL, hLn, hL'⟩ := PureFormula.exists_name_of_forall
    (R := fun T ρ ↦ R' T (envCons (ρ 1) (envCons (ρ 0) fun i ↦ ρ (i + 2))))
    ((hR'.reindex (fun | 0 => 1 | 1 => 0 | i + 2 => i + 2)).of_iff fun T _ ρ _ ↦ by
      refine Iff.of_eq (congrArg _ ?_)
      funext i
      rcases i with _ | _ | i <;> rfl) P hc'' hcn'' fun G hG ↦ by
      obtain ⟨y, hy, h⟩ := hA' G hG
      refine ⟨y, hy, ?_⟩
      rw [hv]
      exact h
  have hfin (G : Set ZFSet.{u}) (hG : IsGeneric P G) : IsRawForcingPoset (val G A) (val G L) ∅ ∧
      R (M.extend P hG).carrier (envCons (val G A) (envCons (val G L) (val G ∘ c))) := by
    have h := hL' G hG
    rw [hv, hv, val_empty] at h
    exact (hshift _ _ _ _ _).mp h
  obtain ⟨D, h1, h2, h3, h4⟩ := ForcedPosetData.exists_of_names
    hA hL (empty_mem _) hAn hLn he0 fun G hG ↦ by
    rw [val_empty]
    exact (hfin G hG).1
  refine ⟨D, h3, by rw [h4, h1], fun G hG ↦ ?_⟩
  rw [D.eval_P hG, D.eval_le hG, D.eval_one hG, h1, h2, h3, val_empty]
  exact ⟨rfl, (hfin G hG).2⟩

end TopologyByExample.Forcing
