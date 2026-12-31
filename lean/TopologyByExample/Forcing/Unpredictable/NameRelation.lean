/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Forces.Semantic
import TopologyByExample.Forcing.Iteration.UniformForces

/-!
# Definability of forcing for varying names

A first-order relation between the values of two names is decided by the conditions in the generic
filter, and the relation "`p` forces that the values of `σ` and `τ` are related" is definable in
the ground model as a relation between `p`, `σ` and `τ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel

/-- The conditions forcing a first-order relation between the values of two names form a definable
relation, and each true instance is forced. -/
theorem exists_name_relation {M : CTM.{u}} (P : ForcingPoset M.carrier)
    {T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) {c : ZFSet.{u}} (hc : c ∈ M.carrier) :
    ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 M.carrier R ∧
      (∀ p ∈ P.P, ∀ σ ∈ M.carrier, ∀ τ ∈ M.carrier, IsName P.P σ → IsName P.P τ →
        (R p σ τ ↔ ∀ G (hG : IsGeneric P G), p ∈ G →
          T (M.extend P hG).carrier (val G σ) (val G τ) c)) ∧
      ∀ G (hG : IsGeneric P G), ∀ σ ∈ M.carrier, ∀ τ ∈ M.carrier, IsName P.P σ → IsName P.P τ →
        T (M.extend P hG).carrier (val G σ) (val G τ) c → ∃ p ∈ G, R p σ τ := by
  have := M.model
  obtain ⟨φ, hφ⟩ := hT.exists_formula
  let ν (σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
    | 0 => σ
    | 1 => τ
    | _ => check P.one c
  have hcM := check_mem P.one_mem hc
  have hν {σ τ : ZFSet.{u}} (h : σ ∈ M.carrier) (h' : τ ∈ M.carrier) : ∀ i, ν σ τ i ∈ M.carrier
    | 0 => h
    | 1 => h'
    | _ + 2 => hcM
  have hνn {σ τ : ZFSet.{u}} (h : IsName P.P σ) (h' : IsName P.P τ) : ∀ i, IsName P.P (ν σ τ i)
    | 0 => h
    | 1 => h'
    | _ + 2 => isName_check P.one_mem_P c
  have hr {G : Set ZFSet.{u}} (hG : IsGeneric P G) {σ τ : ZFSet.{u}} (h : σ ∈ M.carrier)
      (h' : τ ∈ M.carrier) (hn : IsName P.P σ) (hn' : IsName P.P τ) :
      Realize (genericExtension M.carrier P.P G) φ (val G ∘ ν σ τ) ↔
        T (M.extend P hG).carrier (val G σ) (val G τ) c := by
    refine (hφ _ (M.extend P hG).model.trans (val G ∘ ν σ τ)
      fun i ↦ ⟨_, hν h h' i, hνn hn hn' i, rfl⟩).trans ?_
    change T _ (val G σ) (val G τ) (val G (check P.one c)) ↔ _
    rw [val_check hG.one_mem]
  refine ⟨fun p σ τ ↦ UniformForces M.carrier P.P P.le φ p (ν σ τ), ?_,
    fun p hp σ hσ τ hτ hn hn' ↦ ?_, fun G hG σ hσ τ hτ hn hn' h ↦ ?_⟩
  · refine (((((DefinablePred.uniformForces (M := M.carrier) φ 2 1 3
      (fun | 0 => 4 | 1 => 5 | _ => 0)).spec hcM).spec P.le_mem).spec P.P_mem)).of_iff
        fun ρ _ ↦ ?_
    apply iff_of_eq
    change UniformForces M.carrier P.P P.le φ (ρ 0) _ = UniformForces M.carrier P.P P.le φ (ρ 0) _
    congr 1
    funext i
    rcases i with _ | _ | i <;> rfl
  · change UniformForces M.carrier P.P P.le φ p (ν σ τ) ↔ _
    rw [uniformForces_iff_forces P φ (trans P.P_mem hp) (hν hσ hτ),
      forces_iff_forall_generic M P φ hp (hν hσ hτ) (hνn hn hn')]
    exact forall_congr' fun G ↦ forall_congr' fun hG ↦ imp_congr_right fun _ ↦ hr hG hσ hτ hn hn'
  · obtain ⟨p, hp, h⟩ := (truth_lemma hG φ (hν hσ hτ) (hνn hn hn')).mp ((hr hG hσ hτ hn hn').mpr h)
    exact ⟨p, hp, (uniformForces_iff_forces P φ (trans P.P_mem (hG.subset hp))
      (hν hσ hτ)).mpr h⟩

end TopologyByExample.Forcing.Unpredictable
