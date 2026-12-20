/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Poset
public import TopologyByExample.Forcing.Miller.Uniform

/-!
# Uniformly testing forced inclusion of Miller conditions

One bounded formula tests both the carrier and the order. Applying it
to a name twice tests membership in the carrier alone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A bounded test for a pair in the Miller order. -/
def MillerOrderOn (S T e F w : ZFSet.{u}) : Prop :=
  (S ⊆ F ∧ MillerShapeOn S e F w) ∧ (T ⊆ F ∧ MillerShapeOn T e F w) ∧ S ⊆ T

theorem PureDelta0.millerOrder : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerOrderOn (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
  ((subset 0 3).and (millerShape.reindex (fun | 0 => 0 | i + 1 => i + 2))).and
    (((subset 1 3).and (millerShape.reindex (· + 1))).and (subset 0 1))

/-- The name parameters of the bounded Miller order formula. -/
def millerTestEnv (σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | 2 => check ∅ ∅
  | 3 => check ∅ (finSeqs ZFSet.omega)
  | _ => check ∅ ZFSet.omega

/-- A uniform forcing predicate for the Miller order at an iteration stage. -/
def MillerForcesLe (M : Set ZFSet.{u}) (P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le (PureDelta0.millerOrder.{u}).exists_formula.choose p (millerTestEnv σ τ)

theorem DefinablePred.millerForcesLe (P le p σ τ : ℕ) :
    DefinablePred M (fun ρ ↦ MillerForcesLe M (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ)) := by
  have he := empty_mem M
  have hw : ZFSet.omega ∈ M := omega_mem
  have h := (uniformForces (M := M) (PureDelta0.millerOrder.{u}).exists_formula.choose
    (P + 3) (le + 3) (p + 3)
    (fun | 0 => σ + 3 | 1 => τ + 3 | 2 => 0 | 3 => 1 | _ => 2))
  refine (((h.spec (check_mem he he)).spec (check_mem he
    (finSeqs_mem_of_mem hw))).spec (check_mem he hw)).of_iff fun ρ _ ↦ ?_
  unfold MillerForcesLe
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | _ | _ | _ <;> rfl

/-- The uniform test recovers the actual order after evaluating names. -/
theorem millerForcesLe_iff (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {σ τ : ZFSet.{u}}
    (hσ : σ ∈ M.carrier) (hτ : τ ∈ M.carrier) (hσn : IsName P.P σ) (hτn : IsName P.P τ) :
    (∃ p ∈ G, MillerForcesLe M.carrier P.P P.le p σ τ) ↔
      (millerPoset (M.extend P hG).carrier).Le (val G σ) (val G τ) := by
  have he := empty_mem M.carrier
  have hρ : ∀ i, millerTestEnv σ τ i ∈ M.carrier := by
    rintro (_ | _ | _ | _ | _)
    · exact hσ
    · exact hτ
    · exact check_mem he he
    · exact check_mem he (finSeqs_mem_of_mem omega_mem)
    · exact check_mem he omega_mem
  have hn : ∀ i, IsName P.P (millerTestEnv σ τ i) := by
    rintro (_ | _ | _ | _ | _)
    · exact hσn
    · exact hτn
    · exact isName_check (ho ▸ P.one_mem_P) _
    · exact isName_check (ho ▸ P.one_mem_P) _
    · exact isName_check (ho ▸ P.one_mem_P) _
  have ht := truth_lemma hG (PureDelta0.millerOrder.{u}).exists_formula.choose hρ hn
  have hm (i) : (val G ∘ millerTestEnv σ τ) i ∈ (M.extend P hG).carrier :=
    ⟨_, hρ i, hn i, rfl⟩
  have hr := PureDelta0.millerOrder.{u}.exists_formula.choose_spec.2
    (M.extend P hG).carrier trans _ hm
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans ?_)
  apply hr.trans
  simp only [Function.comp_apply, millerTestEnv, val_check (ho ▸ hG.one_mem)]
  rw [millerPoset_le_iff]
  exact ⟨fun ⟨hs, ht, h⟩ ↦ ⟨⟨hm 0, hs⟩, ⟨hm 1, ht⟩, h⟩,
    fun ⟨hs, ht, h⟩ ↦ ⟨hs.2, ht.2, h⟩⟩

end TopologyByExample.Forcing
