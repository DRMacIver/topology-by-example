/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.Family

/-!
# A largest possible family of mutually incompatible countable spaces

Use partial Boolean functions as faces and total functions as the sets
of vertices assigned to the factors. Each factor retains α₄ up to the
continuum. Any two different factors have a nonsequential product which
fails α₄. In particular they are not homeomorphic, and there are as many
of them as there are possible topologies on a countably infinite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Cardinal

namespace TopologyByExample.Alpha.Arity

open CardinalCharacteristics

variable {V J : Type}

private def graphs (B : Type) : Set (Set (B × Bool)) :=
  {A | ∀ p ∈ A, ∀ q ∈ A, p.1 = q.1 → p.2 = q.2}

private def graph {B : Type} (g : B → Bool) := {p : B × Bool | p.2 = g p.1}

private theorem same {B : Type} (f : J → B → Bool) :
    Compatible (graphs B) (graph ∘ f) ↔ ∀ i j, f i = f j := by
  constructor
  · intro h i j
    funext b
    exact h (fun k ↦ (b, f k b)) (fun _ ↦ rfl) _ (mem_range_self i) _ (mem_range_self j) rfl
  rintro h g hg _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
  exact (show (g i).2 = f i (g i).1 from hg i).trans
    ((show f i (g i).1 = f j (g j).1 by rw [h i j, he]).trans
      (show (g j).2 = f j (g j).1 from hg j).symm)

/-- A family of 2^𝔠 pairwise nonhomeomorphic countable spaces in gap four.
Their powers have α₄ below the continuum, and any product using at least
two distinct members fails both α₄ and sequentiality. -/
theorem incompatible_family (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (V : Type) (X : V → Type) (_ : ∀ v, TopologicalSpace (X v)), #V = 2 ^ 𝔠 ∧
      (∀ v, Witness (X v)) ∧ (Pairwise fun a b ↦ ¬Nonempty (X a ≃ₜ X b)) ∧
        ∀ (J : Type) (f : J → V), Outcome J (∀ j, X (f j)) (#J < 𝔠 ∧ ∀ i j, f i = f j) := by
  let B := Set ℕ
  have hV : #(B × Bool) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, mk_bool, mk_set_nat, continuum_mul_ofNat]
  have hd : IsLowerSet (graphs B) := fun _ _ h hA p hp q hq ↦ hA _ (h hp) _ (h hq)
  have hk (p) : {p} ∈ graphs B := by
    rintro _ (rfl : _ = p) _ (rfl : _ = _) _
    exact rfl
  obtain ⟨X, t, hw, hs⟩ := realize_family h hV
    (show ∅ ∈ graphs B from fun _ he ↦ he.elim) hd hk
  let Y := X ∘ graph
  let tY (v : B → Bool) : TopologicalSpace (Y v) := t (graph v)
  have hg (v : B → Bool) : (graph v).Nonempty := ⟨(∅, v ∅), rfl⟩
  have hp (J : Type) (f : J → B → Bool) :
      Outcome J (∀ j, Y (f j)) (#J < 𝔠 ∧ ∀ i j, f i = f j) :=
    (hs J (graph ∘ f) fun j ↦ hg _).congr (and_congr_right' (same f))
  refine ⟨B → Bool, Y, fun v ↦ t _, ?_, fun v ↦ hw _ (hg v), ?_, hp⟩
  · rw [mk_arrow, lift_id, lift_id, mk_set_nat, mk_bool]
  rintro a b hab ⟨e⟩
  let f (i : Bool) := if i then a else b
  let E : ∀ i : Bool, Y a ≃ₜ Y (f i)
    | true => Homeomorph.refl _
    | false => e
  have ha := (hp Bool (fun _ ↦ a)).four.mpr
    ⟨mk_le_aleph0.trans_lt aleph0_lt_continuum, fun _ _ ↦ rfl⟩
  have hf := (space_iff (Homeomorph.piCongrRight E)).mp ha
  exact hab (((hp Bool f).four.mp hf).2 true false)

end TopologyByExample.Alpha.Arity
