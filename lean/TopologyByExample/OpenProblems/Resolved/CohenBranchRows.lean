/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchOrder

/-!
# Simultaneous splitting rows

Use the derived relations of the interval construction to arrange three
consecutive equal values. We also split each original relation directly
with the first row for binary branching.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open BinarySplitting (Code Rows numbers SplitsImage)

open IntervalSplitting (derived countable_derived derived_congr)

/-- A sequence of splitting rows at a single node. -/
abbrev Ink := ℕ → ℕ → Bool

/-- A countable relation will send coded observations to directions. -/
abbrev Rel := Set (Code × ℕ)

/-- The requirements on one node and one trace. -/
structure Paint (ρ : Ink) (R : Rel) (P : Set Code) : Prop where
  /-- The first row alone suffices for binary splitting. -/
  first : SplitsImage (ρ 0) R P
  /-- The successive rows allow interval splitting. -/
  more : ∀ m σ, SplitsImage (ρ m) (derived R ρ m σ) P

/-- The cardinal bound for a union of small families of countable sets. -/
theorem small_union {α β : Type} {U : Set α} (hu : #U < 𝔠)
    (f : α → Set β) (hf : ∀ x ∈ U, (f x).Countable) : #(⋃ x ∈ U, f x) < 𝔠 := by
  apply (mk_biUnion_le f U).trans_lt
  apply mul_lt_of_lt aleph0_le_continuum hu
  refine lt_of_le_of_lt (ciSup_le' fun x ↦ ?_) aleph0_lt_continuum
  have := (hf x x.property).to_subtype
  exact mk_le_aleph0

variable (S : Rows)

private def avoid (ρ : Ink) (m : ℕ) (R : Rel) : Set Code :=
  S.bad R ∪ ⋃ σ : Fin m → Bool, S.bad (derived R ρ m σ)

private theorem chooseRows (pool : (ℕ × Code) ↪ Code) (U : Set Rel) (hu : #U < 𝔠)
    (hc : ∀ R ∈ U, R.Countable) :
    ∃ a : ℕ → Code, (∀ m, a m ∈ range (fun j ↦ pool (m, j))) ∧
      ∀ R ∈ U, ∀ m, a m ∉ avoid S (S.row ∘ a) m R := by
  classical
  have fresh (ρ : Ink) (m : ℕ) :
      ∃ j, pool (m, j) ∉ ⋃ R ∈ U, avoid S ρ m R := by
    have hbad := small_union hu (avoid S ρ m) fun R hr ↦ (S.small _ (hc R hr)).union
      (countable_iUnion fun σ ↦ S.small _ (countable_derived (hc R hr) ρ m σ))
    by_contra! h
    let g (j : Code) : ↥(⋃ R ∈ U, avoid S ρ m R) := ⟨pool (m, j), h j⟩
    have hg : Injective g := fun _ _ he ↦
      (Prod.mk.inj (pool.injective (congrArg Subtype.val he))).2
    exact hbad.not_ge (by simpa only [Code, mk_set_nat] using mk_le_of_injective hg)
  let part (m : ℕ) (p : ∀ k : ℕ, k < m → Code) (k : ℕ) :=
    if h : k < m then S.row (pool (k, p k h)) else fun _ ↦ false
  let f : ℕ → Code := wellFounded_lt.fix (C := fun _ ↦ Code)
    (fun m p ↦ (fresh (part m p) m).choose)
  let a (k : ℕ) := pool (k, f k)
  refine ⟨a, fun m ↦ mem_range_self (f m), fun R hr m ↦ ?_⟩
  let ρ := part m fun k _ ↦ f k
  have he : f m = (fresh ρ m).choose := wellFounded_lt.fix_eq _ m
  have havoid : avoid S (S.row ∘ a) m R = avoid S ρ m R := by
    unfold avoid
    congr 1
    exact iUnion_congr fun σ ↦ congrArg S.bad (derived_congr σ fun k hk ↦
      by simp [ρ, part, hk, a])
  rw [havoid]
  change pool (m, f m) ∉ _
  rw [he]
  exact fun h ↦ (fresh ρ m).choose_spec (mem_biUnion hr h)

/-- A family of rows good for all trace sets provided by the selection principle. -/
theorem assign {T : Type} (time : T ↪ Time) (ht : #T ≤ 𝔠)
    (U : (T → Ink) → T → Set Rel) (hu : ∀ f t, #(U f t) < 𝔠)
    (hc : ∀ f t R, R ∈ U f t → R.Countable)
    (he : ∀ f g t, (∀ u, time u < time t → f u = g u) → U f t = U g t) :
    ∃ a : (T × ℕ) ↪ Code, ∀ (L P : Set Code),
      (∀ R : Rel, R.Countable → ∀ i ∉ L, i ∉ S.bad R → SplitsImage (S.row i) R P) →
      let f := fun t m ↦ S.row (a (t, m))
      ∀ t, (∀ m, a (t, m) ∉ L) → ∀ R ∈ U f t, Paint (f t) R P := by
  classical
  have hp : #(T × ℕ × Code) ≤ #Code := by
    simp only [mk_prod, lift_id, Code, mk_set_nat]
    exact mul_le_of_le aleph0_le_continuum ht
      (mul_le_of_le aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum) le_rfl)
  obtain ⟨p⟩ := (le_def _ _).mp hp
  let pool (t : T) : (ℕ × Code) ↪ Code :=
    ⟨fun q ↦ p (t, q), fun _ _ h ↦ (Prod.mk.inj (p.injective h)).2⟩
  let chooseAt (f : T → Ink) (t : T) := chooseRows S (pool t) (U f t) (hu f t) (hc f t)
  let prior (i : Time) (v : ∀ j : Time, j < i → T → ℕ → Code) (t : T) : Ink :=
    if h : time t < i then S.row ∘ v (time t) h t else fun _ _ ↦ false
  let step (i : Time) (v : ∀ j : Time, j < i → T → ℕ → Code) (t : T) :=
    (chooseAt (prior i v) t).choose
  let stages : Time → T → ℕ → Code := wellFounded_lt.fix step
  let b (t : T) := stages (time t) t
  let f (t : T) := S.row ∘ b t
  have hb (t : T) : b t = (chooseAt f t).choose := by
    let g := prior (time t) fun j _ ↦ stages j
    have hU : U g t = U f t := he g f t fun u h ↦ dite_eq_left h
    have hh : b t = (chooseAt g t).choose := congrFun (wellFounded_lt.fix_eq step (time t)) t
    rw [hh]
    unfold chooseAt
    generalize_proofs
    congr 1
    rw [hU]
  have hmem (t : T) (m : ℕ) : ∃ j, p (t, m, j) = b t m := by
    rw [hb]
    exact (chooseAt f t).choose_spec.1 m
  let a : (T × ℕ) ↪ Code := ⟨fun q ↦ b q.1 q.2, by
    rintro ⟨t, m⟩ ⟨u, n⟩ h
    obtain ⟨i, hi⟩ := hmem t m
    obtain ⟨j, hj⟩ := hmem u n
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj (p.injective (hi.trans (h.trans hj.symm)))
    exact Prod.ext h₁ (Prod.mk.inj h₂).1⟩
  refine ⟨a, fun L P hs t ho R hr ↦ ?_⟩
  have hg (m : ℕ) : a (t, m) ∉ avoid S (f t) m R := by
    change b t m ∉ avoid S (S.row ∘ b t) m R
    rw [hb]
    exact (chooseAt f t).choose_spec.2 R hr m
  exact ⟨hs _ (hc f t R hr) _ (ho 0) (fun h ↦ hg 0 (Or.inl h)), fun m σ ↦
    hs _ (countable_derived (hc f t R hr) (f t) m σ) _ (ho m)
      fun h ↦ hg m (Or.inr (mem_iUnion.mpr ⟨σ, h⟩))⟩

end TopologyByExample.OpenProblems.Resolved.CohenProducts
