/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.OmegaOne
import all TopologyByExample.Theorems.NyikosExtensions.Luzin
import Mathlib.Tactic

/-!
# A family with finite triple intersections and inseparable arms

Place a copy of a Luzin family inside each member of another almost
disjoint family. Three distinct supports always have finite intersection.
Inside each base, the two uncountable families of arms cannot be
separated modulo finite sets.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ThinTransfer

open Nyikos Cardinal

/-- Uncountably many base supports, each with two inseparable families of
subsets, with finite triple intersections throughout. -/
public theorem supports :
    ∃ P : OmegaOne × Option (Bool × OmegaOne) → Set ℕ,
      (∀ a b c, a ≠ b → a ≠ c → b ≠ c → (P a ∩ P b ∩ P c).Finite) ∧
      (∀ i j, P (i, j) ⊆ P (i, none)) ∧
      ∀ i (C D : Set ℕ), Disjoint C D →
        (∀ j, (P (i, some (false, j)) \ C).Finite) →
        (∀ j, (P (i, some (true, j)) \ D).Finite) → False := by
  obtain ⟨L, hl⟩ := Luzin.exists_luzin
  have hL := Luzin.ad hl
  have hc : #(Bool × OmegaOne) ≤ #OmegaOne := by
    simp only [mk_prod, lift_id]
    exact mul_le_of_le (aleph0_le_mk _) (mk_le_aleph0.trans (aleph0_le_mk _)) le_rfl
  obtain ⟨f⟩ := hc
  let e (i : OmegaOne) (n : ℕ) := ((hl i).infinite.natEmbedding _ n).val
  have he (i : OmegaOne) : Injective (e i) := fun _ _ h =>
    ((hl i).infinite.natEmbedding _).injective (Subtype.ext h)
  have hm (i : OmegaOne) (n : ℕ) : e i n ∈ L i :=
    ((hl i).infinite.natEmbedding _ n).property
  let P : OmegaOne × Option (Bool × OmegaOne) → Set ℕ
    | (i, none) => L i
    | (i, some j) => e i '' L (f j)
  have hp (i j) : P (i, j) ⊆ L i := by
    cases j with
    | none => exact Subset.rfl
    | some j =>
      rintro _ ⟨n, _, rfl⟩
      exact hm i n
  have hp' (i) {j k : Bool × OmegaOne} (h : j ≠ k) :
      (P (i, some j) ∩ P (i, some k)).Finite := by
    exact ((hL (f.injective.ne h)).image (e i)).subset (by
      rintro _ ⟨⟨n, hn, rfl⟩, ⟨m, hm', he'⟩⟩
      exact ⟨n, ⟨hn, he i he' ▸ hm'⟩, rfl⟩)
  refine ⟨P, ?_, hp, ?_⟩
  · rintro ⟨i, a⟩ ⟨j, b⟩ ⟨k, c⟩ hab hac hbc
    by_cases hij : i ≠ j
    · exact (hL hij).subset fun _ h => ⟨hp _ _ h.1.1, hp _ _ h.1.2⟩
    have := not_not.mp hij
    subst j
    by_cases hik : i ≠ k
    · exact (hL hik).subset fun _ h => ⟨hp _ _ h.1.1, hp _ _ h.2⟩
    have := not_not.mp hik
    subst k
    cases a <;> cases b <;> cases c <;> first
      | exact (hab rfl).elim
      | exact (hac rfl).elim
      | exact (hbc rfl).elim
      | exact (hp' i (fun e => hab (congrArg (fun z => (i, some z)) e))).subset
          fun _ h => h.1
      | exact (hp' i (fun e => hac (congrArg (fun z => (i, some z)) e))).subset
          fun _ h => ⟨h.1.1, h.2⟩
      | exact (hp' i (fun e => hbc (congrArg (fun z => (i, some z)) e))).subset
          fun _ h => ⟨h.1.2, h.2⟩
  · intro i C D hcd hC hD
    refine Luzin.no_separation hl (fun j => f (false, j)) (fun j => f (true, j))
      (fun _ _ h => (Prod.mk.inj (f.injective h)).2)
      (fun _ _ h => (Prod.mk.inj (f.injective h)).2) (hcd.preimage (e i)) ?_ ?_
    · exact fun j => ((hC j).preimage (he i).injOn).subset fun n hn =>
        ⟨mem_image_of_mem _ hn.1, hn.2⟩
    · exact fun j => ((hD j).preimage (he i).injOn).subset fun n hn =>
        ⟨mem_image_of_mem _ hn.1, hn.2⟩

end TopologyByExample.OpenProblems.Resolved.ThinTransfer
