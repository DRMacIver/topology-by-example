/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Definable
public import TopologyByExample.Forcing.Iteration.Iterand.Choice
public import TopologyByExample.Forcing.Iteration.Iterand.SmallNames

/-!
# Choosing a parameter for posets of subsets

The maximum principle chooses a parameter in all extensions by a given prefix.
Definable choice in the ground makes this choice uniform in the stage and
prefix. If conditions are subsets of a fixed ground set, the ordinary nice
names still suffice, even when names for the chosen parameter can be large.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Iterand

open TransitiveModel TreePoset

/-- Parameters of an iterand, given by definable names computed from the stage
and the preceding poset. -/
structure StageNames (M : CTM.{u}) where
  /-- Names in the ground, indexed by the stage, the carrier and the order. -/
  code : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ℕ → ZFSet.{u}
  /-- For each parameter the name is a definable function of these three sets. -/
  terms : DefTerms M.carrier fun ρ ↦ code (ρ 0) (ρ 1) (ρ 2)
  /-- Each parameter is a name over the preceding poset. -/
  names : ∀ β ∈ M.carrier, ∀ P : ForcingPoset M.carrier, P.one = ∅ →
    ∀ i, IsName P.P (code β P.P P.le i)

namespace StageNames

variable {M : CTM.{u}} (D : StageNames M) {β : ZFSet.{u}} {P : ForcingPoset M.carrier}
  {G : Set ZFSet.{u}} {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}

/-- The parameters in a generic extension. -/
@[expose] noncomputable def value (β : ZFSet.{u}) (P : ForcingPoset M.carrier)
    (G : Set ZFSet.{u}) :=
  val G ∘ D.code β P.P P.le

/-- All the names are in the ground. -/
theorem mem (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (i : ℕ) :
    D.code β P.P P.le i ∈ M.carrier :=
  (D.terms i).mem₃ (f := fun a p l ↦ D.code a p l i) hβ P.P_mem P.le_mem

/-- Add one parameter satisfying a prescribed relation with the earlier ones. -/
theorem choose (hC : HasDefinableChoice M.carrier) (hR : Uniform R)
    (h : ∀ β ∈ M.carrier, ∀ P : ForcingPoset M.carrier, P.one = ∅ →
      ∀ G (hG : IsGeneric P G), ∃ x ∈ (M.extend P hG).carrier,
        R (M.extend P hG).carrier (envCons x (D.value β P G))) :
    ∃ E : StageNames M, ∀ β ∈ M.carrier, ∀ P : ForcingPoset M.carrier, P.one = ∅ →
      ∀ G (hG : IsGeneric P G), R (M.extend P hG).carrier (E.value β P G) ∧
        ∀ i, E.value β P G (i + 1) = D.value β P G i := by
  let Good (β p l a : ZFSet.{u}) := IsName p a ∧
    hR.Forced M.carrier p l ∅ (envCons a (D.code β p l))
  have hd : DefinablePred M.carrier fun ρ ↦ Good (ρ 0) (ρ 1) (ρ 2) (ρ 3) :=
    .and (.isName 1 3) (hR.forced_def (.var 1) (.var 2) (.const (empty_mem _))
      (.cons (.var 3) D.terms))
  obtain ⟨f, hf, hsel⟩ := hC.select₃ Good hd
  have works (β) (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅) :
      Good β P.P P.le (f β P.P P.le) := by
    apply hsel β hβ _ P.P_mem _ P.le_mem
    have hp : PureFormula (fun V ρ ↦ Realize V hR.choose ρ) :=
      ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
    have hm := D.mem hβ P
    have hn := D.names β hβ P ho
    obtain ⟨A, hm', hn', hh⟩ := hp.exists_name_cons hm hn fun G hG ↦ by
      obtain ⟨x, hx, hx'⟩ := h β hβ P ho G hG
      exact ⟨x, hx, (hR.choose_spec _ _ (envCons_mem hx fun i ↦
        ⟨_, hm i, hn i, rfl⟩)).mpr hx'⟩
    refine ⟨A, hm' 0, hn' 0, ?_⟩
    rw [← ho]
    exact (hR.forced_top_iff hm' hn').mpr fun G hG ↦
      (hR.choose_spec (M.extend P hG).carrier (val G ∘ envCons A (D.code β P.P P.le))
        (fun i ↦ ⟨_, hm' i, hn' i, rfl⟩)).mp (hh G hG)
  let E : StageNames M := {
    code := fun β p l ↦ envCons (f β p l) (D.code β p l)
    terms := .cons hf D.terms
    names := fun β hβ P ho ↦ envCons_mem (M := {x | IsName P.P x})
      (works β hβ P ho).1 (D.names β hβ P ho) }
  refine ⟨E, fun β hβ P ho G hG ↦ ⟨?_, fun _ ↦ rfl⟩⟩
  refine (hR.forced_top_iff (E.mem hβ P) (E.names β hβ P ho)).mp ?_ G hG
  rw [ho]
  exact (works β hβ P ho).2

variable {X one : ZFSet.{u}}

/-- Build an iterand from a uniform formula for its order. Variables zero
and one are the two conditions, followed by the stage parameters. -/
@[expose] noncomputable def iterand (hX : X ∈ M.carrier) (ht : one ∈ M.carrier) (hs : one ⊆ X)
    (Q : ∀ {β}, β ∈ M.carrier → ∀ P : ForcingPoset M.carrier, P.one = ∅ →
      ∀ {G} (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier)
    (hQ : ∀ {β} (hβ : β ∈ M.carrier) P ho {G} (hG : IsGeneric P G),
      (Q hβ P ho hG).one = one ∧ ∀ x ∈ (Q hβ P ho hG).P, x ⊆ X)
    (hR : Uniform R)
    (h : ∀ {β} (hβ : β ∈ M.carrier) P ho {G} (hG : IsGeneric P G),
      ∀ x ∈ (M.extend P hG).carrier, ∀ y ∈ (M.extend P hG).carrier,
        R (M.extend P hG).carrier (envCons x (envCons y (D.value β P G))) ↔
          (Q hβ P ho hG).Le x y) : Iterand M where
  names p l := niceN M.carrier (checkN X) p l
  ForcesLe β p l r σ τ := hR.Forced M.carrier p l r (envCons σ (envCons τ (D.code β p l)))
  one := check ∅ one
  poset := Q
  names_mem := niceN_mem (checkN_mem hX)
  definable_names := definable_niceN (checkN_mem hX)
  isName_names P ho _ hτ := isName_niceN (checkN_mem hX) P.P_mem
    (fun _ ↦ isName_checkN (ho ▸ P.one_mem_P)) hτ
  definable_forcesLe :=
    hR.forced_def (.var 1) (.var 2) (.var 3) (.cons (.var 4) (.cons (.var 5) D.terms))
  forcesLe_iff hβ P ho G hG σ hσ τ hτ := by
    have hB := niceN_mem (checkN_mem hX) P.P_mem P.le_mem
    have hn {t} := isName_niceN (τ := t) (le := P.le) (checkN_mem hX) P.P_mem
      fun _ ↦ isName_checkN (ho ▸ P.one_mem_P)
    rw [← hR.truth (envCons_mem (trans hB hσ) (envCons_mem (trans hB hτ) (D.mem hβ P)))
      (envCons_mem (M := {x | IsName P.P x}) (hn hσ) (envCons_mem (M := {x | IsName P.P x})
        (hn hτ) (D.names _ hβ P ho))) hG]
    refine Iff.trans (Iff.of_eq (congrArg (R (M.extend P hG).carrier) ?_))
      (h hβ P ho hG _ ⟨σ, trans hB hσ, hn hσ, rfl⟩ _ ⟨τ, trans hB hτ, hn hτ, rfl⟩)
    funext i
    rcases i with _ | _ | i <;> rfl
  one_mem := check_mem (empty_mem _) ht
  one_mem_names P ho := check_mem_niceN hX P.P_mem (ho ▸ P.one_mem_P) ht hs
  poset_one hβ P ho G hG := (hQ hβ P ho hG).1.trans (val_check (ho ▸ hG.one_mem) _).symm
  exists_name hβ P ho σ hσ hn := by
    obtain ⟨τ, hτ, h⟩ := exists_niceN M P ho hX hσ hn
    exact ⟨τ, hτ, fun {G} hG hm ↦ h G hG ((hQ hβ P ho hG).2 _ hm)⟩

end StageNames

end TopologyByExample.Forcing.Iterand
