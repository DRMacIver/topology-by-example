/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GradedSpan
public import TopologyByExample.Theorems.CellLike.FiniteReduction
public import Mathlib.Data.Fintype.Powerset

/-!
# Comparing finite families by degree

The finite subsets of a basis in degree n parametrize the span
without repetitions. This yields both a degree-preserving
bijection between two bases and the independence of a spanning
family matching a finite basis in every degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Family

variable {X : SSet.{0}} {I J : Type*} {p : ℕ} (U : Family X I)

/-- A finite subset of degree-p indices specifies a vector in the span. -/
def vector (p : ℕ) (s : Finset (U.Index p)) : U.span p :=
  ⟨_, _, U.at_index s, rfl⟩

theorem vector_val (s : Finset (U.Index p)) :
    (U.vector p s).val = U.total (s.map (Embedding.subtype _)) := rfl

theorem indexed {s : Finset I} (hs : U.At p s) :
    ∃ t : Finset (U.Index p), t.map (Embedding.subtype _) = s :=
  finite_preimage _ fun i hi ↦ ⟨⟨i, hs i hi⟩, rfl⟩

theorem vector_surjective (p : ℕ) : Surjective (U.vector p) := by
  rintro ⟨_, s, hs, rfl⟩
  obtain ⟨t, rfl⟩ := U.indexed hs
  exact ⟨t, rfl⟩

theorem vector_iff : U.Independent p ↔ Injective (U.vector p) := by
  constructor
  · intro h s t he
    apply map_injective (Embedding.subtype (fun i ↦ U.deg i = p))
    exact U.injective h (U.at_index s) (U.at_index t)
      (congrArg (fun x : U.span p ↦ x.val) he)
  · intro h s hs he
    obtain ⟨t, rfl⟩ := U.indexed hs
    have e : U.vector p t = U.vector p ∅ := by
      apply Subtype.ext
      rw [vector_val, vector_val, he, map_empty, U.total_empty]
    rw [h e, map_empty]

variable {U} {V : Family X J}

theorem vector_equiv (h : U.Independent p) : Nonempty (Finset (U.Index p) ≃ ↥(U.span p)) :=
  ⟨Equiv.ofBijective _ ⟨U.vector_iff.mp h, U.vector_surjective _⟩⟩

theorem index_equiv (hf : U.LocallyFinite)
    (h : U.Independent p) (g : V.Independent p) (e : U.span p = V.span p) :
    Nonempty (U.Index p ≃ V.Index p) := by
  classical
  obtain ⟨u⟩ := vector_equiv h
  obtain ⟨v⟩ := vector_equiv g
  let w := (u.trans (Equiv.cast (congrArg (fun W : Submodule F (H X) ↦ ↥W) e))).trans v.symm
  let _ := hf p
  let _ := Fintype.ofFinite (U.Index p)
  let _ := Fintype.ofInjective (fun i : V.Index p ↦ w.symm {i})
    (w.symm.injective.comp singleton_injective)
  apply Fintype.card_eq.mp
  apply Nat.pow_right_injective (by decide : 2 ≤ 2)
  dsimp
  rw [← Fintype.card_finset, ← Fintype.card_finset]
  exact Fintype.card_congr w

theorem match_degrees (hf : U.LocallyFinite)
    (h : ∀ p, U.Independent p) (g : ∀ p, V.Independent p)
    (e : ∀ p, U.span p = V.span p) : ∃ f : I ≃ J, ∀ i, V.deg (f i) = U.deg i := by
  let a (p : ℕ) := (index_equiv hf (h p) (g p) (e p)).some
  exact ⟨Equiv.ofFiberEquiv a, Equiv.ofFiberEquiv_map a⟩

theorem transfer_independent (hf : U.LocallyFinite) (h : U.Independent p)
    (e : U.span p = V.span p) (f : I ≃ J) (hd : ∀ i, V.deg (f i) = U.deg i) :
    V.Independent p := by
  let _ := hf p
  let _ := Fintype.ofFinite (U.Index p)
  let g : U.Index p ≃ V.Index p :=
    f.subtypeEquiv (fun i ↦ by rw [hd])
  obtain ⟨u⟩ := vector_equiv h
  let w := (u.trans (Equiv.cast (congrArg (fun W : Submodule F (H X) ↦ ↥W) e))).symm
  have hs := (w.surjective.comp (V.vector_surjective p)).comp g.finsetCongr.surjective
  have hi := Finite.injective_iff_surjective.mpr hs
  exact V.vector_iff.mpr (fun s t he ↦ g.finsetCongr.symm.injective (hi (by
    simp only [Function.comp_apply, Equiv.apply_symm_apply, he])))

end Family

end TopologyByExample.CellLike
