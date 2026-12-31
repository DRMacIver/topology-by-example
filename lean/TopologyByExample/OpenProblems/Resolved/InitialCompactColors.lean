/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Data.Finset.Max

/-!
# Simultaneous colourings of bounded blocks

A block sequence on a regular cardinal κ assigns to each index a bounded set above it.
Assuming 2^κ = κ⁺, construct κ⁺ two-colourings so that each block sequence eventually
admits simultaneous monochromatic blocks. More precisely, for some tail of the colourings,
any finite selection from this tail and either colour, arbitrarily late blocks have that
colour throughout for every colouring selected.

At each stage there are at most κ requirements. Pick a disjoint block for each one
by recursion, preserving every earlier finite intersection that still admits arbitrarily
late blocks. The application to initial compactness uses both colours of the same family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Order Cardinal

namespace TopologyByExample.OpenProblems.Resolved.InitialCompactColors

variable {D J : Type} [LinearOrder D] [LinearOrder J]

/-- A sequence of bounded sets escaping every initial segment. -/
@[expose] public def Blocks (t : D → Set D) : Prop :=
  ∀ i, BddAbove (t i) ∧ ∀ x ∈ t i, i < x

/-- The two classes of the colouring determined by a set. -/
@[expose] public def side (s : Set D) (b : Bool) := if b then s else sᶜ

/-- A short list has a common strict upper bound. -/
public theorem bounded {ι : Type} (h : #ι < cof D) (f : ι → D) :
    ∃ d, ∀ i, f i < d := by
  obtain ⟨d, hd⟩ := (not_isCofinal_iff (s := range f)).mp
    (fun hc ↦ h.not_ge ((cof_le hc).trans mk_range_le))
  exact ⟨d, fun i ↦ hd _ (mem_range_self i)⟩

/-- Give one block from each list its requested colour. -/
private theorem paint {ι : Type} (h : #ι ≤ cof D) (t : ι → D → Set D)
    (ht : ∀ i, Blocks (t i)) (color : ι → Bool) :
    ∃ s : Set D, ∀ i, ∃ d, t i d ⊆ side s (color i) := by
  classical
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt ι
  choose u hu using fun i d ↦ (ht i d).1
  have small (i : ι) : #(Iio i) < cof D := (mk_Iio_lt i hord).trans_le h
  let step (i : ι) (prev : ∀ j, j < i → D) :=
    (bounded (small i) fun j ↦ u j.val (prev j.val j.property)).choose
  let f : ι → D := WellFoundedLT.fix step
  have lt (i j : ι) (hij : i < j) : u i (f i) < f j := by
    conv_rhs => rw [show f j = step j (fun a _ ↦ f a) from WellFoundedLT.fix_eq step j]
    exact (bounded (small j) fun a ↦ u a.val (f a.val)).choose_spec ⟨i, hij⟩
  have unique (i j : ι) (x : D) (hi : x ∈ t i (f i)) (hj : x ∈ t j (f j)) : i = j := by
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact ((hu i _ hi).not_gt ((lt i j hij).trans ((ht j _).2 x hj))).elim
    · rfl
    · exact ((hu j _ hj).not_gt ((lt j i hji).trans ((ht i _).2 x hi))).elim
  refine ⟨{x | ∃ i, color i = true ∧ x ∈ t i (f i)}, fun i ↦ ⟨f i, ?_⟩⟩
  intro x hx
  cases hi : color i with
  | true => exact ⟨i, hi, hx⟩
  | false =>
    rintro ⟨j, hj, hx'⟩
    exact Bool.false_ne_true (hi.symm.trans ((congrArg color (unique i j x hx hx')).trans hj))

omit [LinearOrder D] in
/-- The requests for one stage fit in κ, including an arbitrary lower bound. -/
private theorem room (j : J) (hd : ℵ₀ ≤ #D) (hj : #(Iic j) ≤ #D) :
    #(Iic j × Finset (Iio j) × Bool × D) ≤ #D := by
  simp only [mk_prod, lift_id]
  refine mul_le_of_le hd hj (mul_le_of_le hd ?_ (mul_le_of_le hd ?_ le_rfl))
  · cases finite_or_infinite (Iio j) with
    | inl hfin =>
      let := Fintype.ofFinite (Iio j)
      exact (lt_aleph0_of_finite _).le.trans hd
    | inr hinf =>
      rw [mk_finset_of_infinite]
      exact (mk_le_mk_of_subset Iio_subset_Iic_self).trans hj
  · exact (lt_aleph0_of_finite _).le.trans hd

/-- Preserve all earlier finite requirements that are still possible. -/
private theorem stage (hd : ℵ₀ ≤ #D) (hr : #D ≤ cof D) (t : J → D → Set D)
    (j : J) (hj : #(Iic j) ≤ #D) (c : ∀ k, k < j → Set D) :
    ∃ s : Set D, ∀ (a : Iic j) (F : Finset (Iio j)) (b : Bool), Blocks (t a) →
      (∀ m, ∃ d ≥ m, ∀ k ∈ F, t a d ⊆ side (c k.val k.property) b) →
      ∀ m, ∃ d ≥ m, t a d ⊆ side s b ∧ ∀ k ∈ F, t a d ⊆ side (c k.val k.property) b := by
  classical
  let R := Iic j × Finset (Iio j) × Bool × D
  let valid (r : R) := Blocks (t r.1) ∧ ∀ m, ∃ d ≥ m, ∀ k ∈ r.2.1,
    t r.1 d ⊆ side (c k.val k.property) r.2.2.1
  have small : #(Subtype valid) ≤ cof D :=
    (mk_subtype_le valid).trans ((room j hd hj).trans hr)
  choose f hf hgood using fun (r : Subtype valid) (i : D) ↦
    r.property.2 (max r.val.2.2.2 i)
  have ht (r : Subtype valid) : Blocks (fun i ↦ t r.val.1 (f r i)) := by
    intro i
    obtain ⟨hu, hv⟩ := r.property.1 (f r i)
    exact ⟨hu, fun x hx ↦ lt_of_le_of_lt ((le_max_right _ _).trans (hf r i)) (hv x hx)⟩
  obtain ⟨s, hs⟩ := paint small _ ht (fun r ↦ r.val.2.2.1)
  refine ⟨s, fun a F b ha hF m ↦ ?_⟩
  let r : Subtype valid := ⟨(a, F, b, m), ha, hF⟩
  obtain ⟨i, hi⟩ := hs r
  exact ⟨f r i, (le_max_left _ _).trans (hf r i), hi, hgood r i⟩

/-- A tail of the colourings works for every prescribed block sequence. -/
public theorem simultaneous [WellFoundedLT J] (hd : ℵ₀ ≤ #D) (hr : #D ≤ cof D)
    (hj : ∀ j : J, #(Iic j) ≤ #D) (hpow : 2 ^ #D = #J) :
    ∃ c : J → Set D, ∀ t, Blocks t → ∃ a, ∀ (F : Finset J), (∀ k ∈ F, a ≤ k) →
      ∀ (b : Bool) (m : D), ∃ d ≥ m, ∀ k ∈ F, t d ⊆ side (c k) b := by
  classical
  have he : #(D → Set D) = #J := by
    rw [mk_arrow, lift_id, lift_id, mk_set, ← power_mul, mul_eq_self hd, hpow]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  let step := fun j c ↦ (stage hd hr e j (hj j) c).choose
  let c : J → Set D := WellFoundedLT.fix step
  refine ⟨c, ?_⟩
  intro t ht
  obtain ⟨a, rfl⟩ := e.surjective t
  refine ⟨a, fun F ↦ ?_⟩
  induction F using Finset.induction_on_max with
  | empty => exact fun _ _ m ↦ ⟨m, le_rfl, by simp⟩
  | insert j F hF ih =>
    intro hle b m
    specialize ih (fun k hk ↦ hle k (Finset.mem_insert_of_mem hk)) b
    let G : Finset (Iio j) := F.subtype (· < j)
    have key := (stage hd hr e j (hj j) (fun k _ ↦ c k)).choose_spec
    rw [← show c j = (stage hd hr e j (hj j) (fun k _ ↦ c k)).choose from
      WellFoundedLT.fix_eq step j] at key
    specialize key ⟨a, hle j (Finset.mem_insert_self _ _)⟩ G b ht (by
      intro i
      obtain ⟨d, hd', hu⟩ := ih i
      exact ⟨d, hd', fun k hk ↦ hu k.val (Finset.mem_subtype.mp hk)⟩) m
    obtain ⟨d, hd', hx, hy⟩ := key
    refine ⟨d, hd', fun k hk ↦ ?_⟩
    rcases Finset.mem_insert.mp hk with rfl | hk
    · exact hx
    exact hy ⟨k, hF k hk⟩ (Finset.mem_subtype.mpr hk)

end TopologyByExample.OpenProblems.Resolved.InitialCompactColors
