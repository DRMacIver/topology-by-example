/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.TwoStep
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Iteration.NamedPoset
import TopologyByExample.Forcing.Iteration.ValuationGraph
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.PFAModelCore
import all TopologyByExample.Forcing.Iteration.MixName
import all TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Names for posets with a property

* `PureFormula.exists_name_cons`: the maximum principle for sequences of names.
* `exists_forcedPosetData_keeping`: if every extension by `P` has a proper poset which keeps a
  property, then there is a name for such a poset.
* `extend_twoStep_eq`: the extension by a two-step iteration is the extension by the two steps.
* `twoStep_keeps`: a two-step iteration keeps a property if the second step does.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

variable {M : CTM.{u}}

variable {P : ForcingPoset M.carrier}

/-- Some set has the property, which is given to the first variable. -/
@[expose] def SomeSet (R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (T : Set ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ x ∈ T, R T (envCons x ρ)

/-- **The maximum principle, for sequences of names.** A name for a witness is added to a sequence
of names. -/
theorem PureFormula.exists_name_cons {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hR : PureFormula R) {c : ℕ → ZFSet.{u}} (hc : ∀ i, c i ∈ M.carrier)
    (hcn : ∀ i, IsName P.P (c i))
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

/-- The variables `2`, `1`, `0` give a proper poset which keeps `φ` at variable `3`. The variable
`4` is the empty set. -/
private def Good (φ : ZFFormula) (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Realize T (isProperPosetF 0 1 2) (ρ ∘ fun | 0 => 2 | 1 => 1 | _ => 0) ∧
    ForcesAt φ T (ρ 2) (ρ 1) (ρ 0) (ρ 3) (ρ 4)

private theorem good_def (φ : ZFFormula) : PureFormula (Good.{u} φ) :=
  (PureFormula.realize (isProperPosetF 0 1 2) _).and
    ((forcesAt_def φ).reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | 3 => 3 | _ => 4))

/-- **Names for posets which keep a property.** If every extension by `P` has a proper poset which
keeps `φ` at `W`, then there is a name for a poset with this property in all extensions. -/
theorem exists_forcedPosetData_keeping {φ : ZFFormula} {W : ZFSet.{u}} (hW : W ∈ M.carrier)
    (P : ForcingPoset M.carrier) (h : ∀ G (hG : IsGeneric P G),
      ∃ Q : ForcingPoset (M.extend P hG).carrier, IsProperIn (M.extend P hG).carrier Q ∧
        Keeps φ W (M.extend P hG) Q) :
    ∃ Q : ForcedPosetData M P, ∀ G (hG : IsGeneric P G),
      IsProperIn (M.extend P hG).carrier (Q.eval hG) ∧
        Keeps φ W (M.extend P hG) (Q.eval hG) := by
  let c : ℕ → ZFSet.{u} := envCons (check P.one W) fun _ ↦ ∅
  have h0 := TransitiveModel.empty_mem M.carrier
  have hc (i) : c i ∈ M.carrier := by
    cases i <;> [exact check_mem P.one_mem hW; exact h0]
  have hcn (i) : IsName P.P (c i) := by
    cases i <;> [exact isName_check P.one_mem_P _; exact isName_empty _]
  have hv {G} (hG : IsGeneric P G) : val G ∘ c = envCons W fun _ ↦ ∅ := by
    funext i
    cases i <;> [exact val_check hG.one_mem _; exact val_empty G]
  have hWG {G} (hG : IsGeneric P G) : W ∈ (M.extend P hG).carrier :=
    subset_genericExtension P hG.one_mem hW
  have hg := good_def.{u} φ
  have h1 : PureFormula (SomeSet (Good.{u} φ)) := hg.ex.of_iff fun _ _ _ _ ↦ Iff.rfl
  have h2 : PureFormula (SomeSet (SomeSet (Good.{u} φ))) := h1.ex.of_iff fun _ _ _ _ ↦ Iff.rfl
  obtain ⟨A, hcA, hnA, hA⟩ := PureFormula.exists_name_cons (P := P) h2 hc hcn fun G hG ↦ by
    obtain ⟨Q, hQ, hk⟩ := h G hG
    have hraw : IsRawForcingPoset Q.P Q.le Q.one := ⟨Q.one_mem_P, Q.le_subset, Q.le_refl,
      fun _ _ _ _ _ _ h h' ↦ Q.le_trans h h', Q.le_one⟩
    have hp : IsProperIn (M.extend P hG).carrier
        (mkForcingPosetOfRaw Q.P_mem Q.le_mem Q.one_mem hraw) := by
      rwa [show mkForcingPosetOfRaw Q.P_mem Q.le_mem Q.one_mem hraw = Q from
        forcingPoset_ext rfl rfl rfl]
    rw [hv hG]
    exact ⟨Q.P, Q.P_mem, Q.le, Q.le_mem, Q.one, Q.one_mem,
      (realize_isProperPosetF (M := (M.extend P hG).carrier) (iP := 0) (ile := 1) (ione := 2)
        Q.P_mem Q.le_mem Q.one_mem).mpr ⟨hraw, hp⟩, (forcesAt_iff _ Q (hWG hG)).mpr hk⟩
  obtain ⟨L, hcL, hnL, hL⟩ := PureFormula.exists_name_cons h1 hcA hnA hA
  obtain ⟨o, hco, hno, ho⟩ := PureFormula.exists_name_cons hg hcL hnL hL
  have hm {G} (hG : IsGeneric P G) (i) :
      val G (envCons o (envCons L (envCons A c)) i) ∈ (M.extend P hG).carrier :=
    ⟨_, hco i, hno i, rfl⟩
  have key {G} (hG : IsGeneric P G) := (realize_isProperPosetF (M := (M.extend P hG).carrier)
    (iP := 0) (ile := 1) (ione := 2) (hm hG 2) (hm hG 1) (hm hG 0)).mp (ho G hG).1
  obtain ⟨Q, hQ₁, hQ₂, hQ₃, -⟩ := ForcedPosetData.exists_of_names
    (hco 2) (hco 1) (hco 0) (hno 2) (hno 1) (hno 0)
    fun G hG ↦ (key hG).choose
  refine ⟨Q, fun G hG ↦ ?_⟩
  obtain ⟨hraw, hp⟩ := key hG
  have e₁ : (Q.eval hG).P = val G A := by rw [Q.eval_P, hQ₁]; rfl
  have e₂ : (Q.eval hG).le = val G L := by rw [Q.eval_le, hQ₂]; rfl
  have e₃ : (Q.eval hG).one = val G o := by rw [Q.eval_one, hQ₃]; rfl
  refine ⟨?_, (keeps_of_forcesAt (Q.eval hG) (hWG hG) e₁ e₂ e₃).mp ?_⟩
  · convert hp using 1
    exact forcingPoset_ext e₁ e₂ e₃
  · have h := (ho G hG).2
    have e₄ : val G (check P.one W) = W := val_check hG.one_mem _
    change ForcesAt φ _ _ _ _ (val G (check P.one W)) (val G ∅) at h
    rwa [e₄, val_empty] at h

variable {Q : ForcedPosetData M P} {H : Set ZFSet.{u}}

/-- **Two steps.** The extension by a two-step iteration is the extension by the two steps. -/
theorem extend_twoStep_eq (hH : IsGeneric (twoStepPoset M P Q) H)
    (hG : IsGeneric P (fstFilter P Q H)) (hK : IsGeneric (Q.eval hG) (sndFilter P Q H)) :
    ((M.extend P hG).extend _ hK).carrier = (M.extend _ hH).carrier := by
  refine Set.Subset.antisymm ?_ (extend_twoStep_subset hH hG hK)
  let N := M.extend _ hH
  have hs : M.carrier ⊆ N.carrier := subset_genericExtension _ hH.one_mem
  have hh : genericSet (twoStepPoset M P Q) H ∈ N.carrier :=
    genericSet_mem_genericExtension _ hH.toIsFilter
  have hP := hs P.P_mem
  have hB := hs Q.B_mem
  have hO := hs Q.Q_one_mem
  have h1 : genericSet P (fstFilter P Q H) ∈ N.carrier := by
    refine CSIter.genericSet_mem hG hP
      (Q := fun p ↦ ZFSet.pair p Q.qOne ∈ genericSet (twoStepPoset M P Q) H) (by zfdef)
      fun p hp ↦ ?_
    rw [mem_genericSet hH.subset, ← twoStepFstEmbedding_apply (Q := Q) hp]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨hp, h⟩⟩
  have hs1 : (M.extend P hG).carrier ⊆ N.carrier :=
    genericExtension_subset_of_mem P hG.subset hs h1
  obtain ⟨E, hE, hEv⟩ := CSIter.valuation_graph (M := N.carrier) h1
    (fun p ↦ mem_genericSet hG.subset) hB
  refine genericExtension_subset_of_mem _ hK.subset hs1 ?_
  refine CSIter.genericSet_mem hK (hs1 (Q.eval hG).P_mem) (Q := fun y ↦
    ∃ p ∈ genericSet P (fstFilter P Q H), ∃ τ ∈ Q.B,
      ZFSet.pair p τ ∈ genericSet (twoStepPoset M P Q) H ∧ ZFSet.pair τ y ∈ E)
    (by zfdef) fun y _ ↦ ?_
  constructor
  · rintro ⟨p, hp, τ, hτ, rfl⟩
    have hτB := (mem_twoStepP.mp (hH.subset hτ)).2.1
    exact ⟨p, (mem_genericSet hG.subset).mpr hp, τ, hτB, (mem_genericSet hH.subset).mpr hτ,
      (hEv τ hτB _).mpr rfl⟩
  · rintro ⟨p, hp, τ, hτB, hτ, hy⟩
    exact ⟨p, (mem_genericSet hG.subset).mp hp, τ, (mem_genericSet hH.subset).mp hτ,
      ((hEv τ hτB _).mp hy).symm⟩

/-- A two-step iteration keeps a property if the second step does. -/
theorem twoStep_keeps {φ : ZFFormula} {W : ZFSet.{u}}
    (hk : ∀ G (hG : IsGeneric P G), Keeps φ W (M.extend P hG) (Q.eval hG)) :
    Keeps φ W M (twoStepPoset M P Q) := fun _ hH ↦
  let ⟨hG, hK⟩ := twoStep_generic_split M P Q hH
  extend_twoStep_eq hH hG hK ▸ hk _ hG _ hK

end TopologyByExample.Forcing
