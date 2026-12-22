/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Iteration
public import TopologyByExample.Forcing.LaverHitting.Countable
public import TopologyByExample.Forcing.LaverHitting.Tests

/-!
# Localizing ω-hitting assertions in a generic extension

Use the truth lemma three times. In the initial extension one can localize
the hypothesis and then the choice of a witness for a countable set of
tests. In the full extension one can localize a proposed counterexample.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open PureDelta0 TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {σ τ δ N : ZFSet.{u}}

private theorem localize (hG : IsGeneric P G)
    (hs : σ ∈ M.carrier) (hns : IsName P.P σ)
    (ht : τ ∈ M.carrier) (hnt : IsName P.P τ)
    (hd : δ ∈ M.carrier) (hnd : IsName P.P δ)
    {R : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : PureFormula fun V ρ ↦ R V (ρ 3) (ρ 0) (ρ 1) (ρ 2))
    (h : R (M.extend P hG).carrier ZFSet.omega (val G σ) (val G τ) (val G δ)) :
    ∃ p ∈ G, ∀ K, ∀ hK : IsGeneric P K, p ∈ K →
      R (M.extend P hK).carrier ZFSet.omega (val K σ) (val K τ) (val K δ) := by
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => σ
    | 1 => τ
    | 2 => δ
    | _ => check P.one ZFSet.omega
  have hm : ∀ i, ρ i ∈ M.carrier
    | 0 => hs
    | 1 => ht
    | 2 => hd
    | _ + 3 => check_mem P.one_mem omega_mem
  have hn : ∀ i, IsName P.P (ρ i)
    | 0 => hns
    | 1 => hnt
    | 2 => hnd
    | _ + 3 => isName_check P.one_mem_P _
  obtain ⟨φ, hφ⟩ := hr.exists_formula
  have tr {K} (hK : IsGeneric P K) :
      R (M.extend P hK).carrier ZFSet.omega (val K σ) (val K τ) (val K δ) ↔
      ∃ p ∈ K, Forces P φ p ρ := by
    refine Iff.trans ?_ (truth_lemma hK φ hm hn)
    refine Iff.trans ?_ (hφ _ (M.extend P hK).model.trans (val K ∘ ρ)
      (fun j ↦ ⟨_, hm j, hn j, rfl⟩)).symm
    simp only [Function.comp_apply, ρ, val_check hK.one_mem]
  obtain ⟨p, hp, hf⟩ := (tr hG).mp h
  exact ⟨p, hp, fun _ hK hp' ↦ (tr hK).mpr ⟨p, hp', hf⟩⟩

/-- An initial condition can ensure that the named family remains ω-hitting
throughout its cone. -/
theorem local_hitting (hG : IsGeneric P G) (hs : σ ∈ M.carrier) (hns : IsName P.P σ)
    (hh : OmegaHittingIn (M.extend P hG).carrier (val G σ)) :
    ∃ p ∈ G, ∀ K, ∀ hK : IsGeneric P K, p ∈ K →
      OmegaHittingIn (M.extend P hK).carrier (val K σ) :=
  localize hG hs hns hs hns hs hns (R := fun V w F _ _ ↦ HittingAt V w F)
    (hitting_def 3 0) hh

/-- The failure of a named family on one test array persists on a cone. -/
theorem local_failure (hG : IsGeneric P G)
    (hs : σ ∈ M.carrier) (hns : IsName P.P σ) (hd : δ ∈ M.carrier) (hnd : IsName P.P δ)
    (ha : Tests ZFSet.omega (val G δ)) (hb : ¬ ∃ B ∈ val G σ, Meets ZFSet.omega (val G δ) B) :
    ∃ p ∈ G, ∀ K, IsGeneric P K → p ∈ K →
      Tests ZFSet.omega (val K δ) ∧ ¬ ∃ B ∈ val K σ, Meets ZFSet.omega (val K δ) B :=
  localize hG hs hns hd hnd hs hns
    (R := fun _ w F D _ ↦ Tests w D ∧ ¬ ∃ B ∈ F, Meets w D B)
    ((tests_def 3 1).and (bex 0 (meets_def 4 2 0)).not).toPureFormula ⟨ha, hb⟩

/-- One name witnesses simultaneous hitting of the generic submodel on a cone. -/
theorem local_witness (hG : IsGeneric P G) (hs : σ ∈ M.carrier) (hns : IsName P.P σ)
    (hn : N ∈ M.carrier) (hc : IsCountableIn M.carrier N)
    (hh : OmegaHittingIn (M.extend P hG).carrier (val G σ)) :
    ∃ τ ∈ M.carrier, IsName P.P τ ∧ ∃ q ∈ G,
      (∀ K, IsGeneric P K → q ∈ K → val K τ ∈ val K σ) ∧ HitAt M P N τ q := by
  obtain ⟨B, hb, hit⟩ := hh.countable (genericSubmodel_mem P hn hG)
    (genericSubmodel_isCountableIn P hn hc hG)
  have hm : val G σ ∈ (M.extend P hG).carrier := ⟨_, hs, hns, rfl⟩
  obtain ⟨τ, ht, hnt, he⟩ := (M.extend P hG).model.trans hm hb
  subst B
  obtain ⟨q, hq, hx⟩ := localize hG hs hns ht hnt (genericSubmodelName_mem P hn)
    (isName_genericSubmodelName P N)
    (R := fun _ w F B A ↦ B ∈ F ∧ ∀ X ∈ A,
      (X ⊆ w ∧ ∀ k ∈ w, ∃ i ∈ X, k ∈ i) → ∃ i ∈ X, i ∈ B)
    ((mem 1 0).and (ball 2 (((subset 0 4).and (ball 4 (bex 1 (mem 1 0)))).imp
      (bex 0 (mem 0 3))))).toPureFormula ⟨hb, hit⟩
  exact ⟨τ, ht, hnt, q, hq, fun K hK h ↦ (hx K hK h).1, fun K hK h ↦ (hx K hK h).2⟩

end TopologyByExample.Forcing.LaverHitting
