/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Matrix

/-!
# Matching finite arrays with repetitions

Use a spare colour on equal pairs. A thinning argument separates constant slots from
varying ones and retains one representative of each equality class. The matrix colouring
then reproduces all internal colours across two distinct rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Order
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs.Scale

local notation "Γ" => BoundingIndex
attribute [local instance] regular nonempty noMax

/-- Use the given spare colour on the diagonal. -/
def shade (d : ℕ) (a b : Γ) : ℕ := if a = b then d else color a b

theorem shade_comm (d : ℕ) (a b : Γ) : shade d a b = shade d b a := by
  by_cases h : a = b
  · rw [h]
  · rw [shade, shade, ite_eq_right h, ite_eq_right (Ne.symm h), color_comm]

variable {I : Type} [Finite I] {x : Array I} {s : Set Γ}

private theorem distinct_rows (hs : IsCofinal s) (hx : Escapes s x)
    (hi : ∀ a ∈ s, Function.Injective (x a)) (u : I → I → ℕ) (d : ℕ) :
    ∃ a ∈ s, ∃ b ∈ s, a ≠ b ∧ ∀ i j, shade d (x a i) (x b j) = u i j := by
  cases isEmpty_or_nonempty I with
  | inl h =>
    obtain ⟨a, ha, _⟩ := hs (Classical.arbitrary Γ)
    obtain ⟨b, ⟨hb, hab⟩, _⟩ := tail hs a a
    exact ⟨a, ha, b, hb, hab.ne, fun i ↦ isEmptyElim i⟩
  | inr h =>
    obtain ⟨a, ha, b, hb, hab, he⟩ := color_matrix hs hx hi u
    obtain ⟨i⟩ := h
    refine ⟨a, ha, b, hb, fun e ↦ (hab i i).ne (congrArg (fun z ↦ x z i) e), fun j k ↦ ?_⟩
    rw [shade, ite_eq_right (hab j k).ne, he]

private theorem vary (hs : IsCofinal s) {z : Γ}
    (he : ∀ a ∈ s, ∀ i j, x a i = x a j ↔ x z i = x z j) (d : ℕ) :
    ∃ a ∈ s, ∃ b ∈ s, a ≠ b ∧ ∀ i j, Grows s (fun c ↦ x c i) →
      Grows s (fun c ↦ x c j) → shade d (x a i) (x b j) = shade d (x z i) (x z j) := by
  classical
  let V := {v : Γ | ∃ i, x z i = v ∧ Grows s (fun c ↦ x c i)}
  have hv : V.Finite := (finite_range (x z)).subset fun _ ⟨i, h, _⟩ ↦ ⟨i, h⟩
  have := hv.to_subtype
  choose r hr hg using fun v : V ↦ v.property
  let y (a : Γ) (v : V) := x a (r v)
  have hi (a : Γ) (ha : a ∈ s) : Function.Injective (y a) :=
    fun v w e ↦ Subtype.ext ((hr v).symm.trans (((he a ha _ _).mp e).trans (hr w)))
  obtain ⟨a, ha, b, hb, hab, h⟩ :=
    distinct_rows hs (x := y) hg hi (fun v w ↦ shade d v.val w.val) d
  refine ⟨a, ha, b, hb, hab, fun i j hi' hj' ↦ ?_⟩
  let v : V := ⟨x z i, i, rfl, hi'⟩
  let w : V := ⟨x z j, j, rfl, hj'⟩
  have h₁ : y a v = x a i := (he a ha _ _).mpr (hr v)
  have h₂ : y b w = x b j := (he b hb _ _).mpr (hr w)
  exact (congrArg₂ (shade d) h₁ h₂).symm.trans (h v w)

/-- Two rows agree on every internal comparison and every comparison across the rows,
provided equality receives a prescribed common spare colour. -/
theorem matching (hs : IsCofinal s) (x : Array I) (d : ℕ) :
    ∃ a ∈ s, ∃ b ∈ s, a ≠ b ∧ ∀ i j,
      shade d (x a i) (x b j) = shade d (x a i) (x a j) ∧
      shade d (x a i) (x b j) = shade d (x b i) (x b j) := by
  classical
  let key (a : Γ) (i j : I) := (decide (x a i = x a j), shade d (x a i) (x a j))
  obtain ⟨v, hvs, hv, c, hc⟩ := stabilize uncountable_cof hs key
  obtain ⟨t, htv, ht, ht'⟩ := thin hv (fun i a ↦ x a i)
  obtain ⟨z, hz, _⟩ := ht (Classical.arbitrary Γ)
  have hkey (a : Γ) (ha : a ∈ t) (i j : I) : key a i j = key z i j :=
    congrFun (congrFun ((hc a (htv ha)).trans (hc z (htv hz)).symm) i) j
  have he (a : Γ) (ha : a ∈ t) (i j : I) : x a i = x a j ↔ x z i = x z j := by
    simpa only [key, decide_eq_decide] using congrArg Prod.fst (hkey a ha i j)
  obtain ⟨a, ha, b, hb, hab, h⟩ := vary ht he d
  refine ⟨a, hvs (htv ha), b, hvs (htv hb), hab, fun i j ↦ ?_⟩
  have h₁ : shade d (x a i) (x a j) = shade d (x z i) (x z j) :=
    congrArg Prod.snd (hkey a ha i j)
  have h₂ : shade d (x b i) (x b j) = shade d (x z i) (x z j) :=
    congrArg Prod.snd (hkey b hb i j)
  rw [h₁, h₂, and_self]
  rcases ht' i with ⟨c, hi⟩ | hi
  · rw [show x a i = x b i from (hi a ha).trans (hi b hb).symm]
    exact h₂
  rcases ht' j with ⟨c, hj⟩ | hj
  · rw [show x b j = x a j from (hj b hb).trans (hj a ha).symm]
    exact h₁
  exact h i j hi hj

end TopologyByExample.TodorcevicPairs.Scale
