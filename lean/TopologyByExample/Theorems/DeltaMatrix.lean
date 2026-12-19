/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaBlocks
public import TopologyByExample.Theorems.GerlitsNagyDelta

/-!
# A threefold lower limit for block families

Given a countable initial segment, choose open sets covering successively
larger finite parts of it and all sequences omitting the current interval.
Two lower limits cover this segment together with a tail of the family.
A third lower limit closes the gaps between initial segments and tails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.DeltaExample

open GammaPair SelectionPrinciples

/-- Adjoin all finite supports to the family. -/
def space (a : OmegaOne → Bits) : Set Bits := variants (fun _ ↦ false) ∪ range a

variable {a : OmegaOne → Bits} {𝒰 : Set (Set (space a))}

private theorem select (hu : 𝒰 ∈ omegaCovers (space a)) (α : OmegaOne) :
    ∃ (u : ℕ → Set (space a)) (m : ℕ → ℕ), (∀ i, u i ∈ 𝒰) ∧
      (∀ x : space a, (x.val ∈ variants (fun _ ↦ false) ∨ ∃ β < α, a β = x.val) →
        ∀ᶠ i in atTop, x ∈ u i) ∧
      ∀ i, ∀ x : space a, (∀ j ≥ i, j < m i → x.val j = false) → x ∈ u i := by
  let D := variants (fun _ ↦ false) ∪ a '' Iio α
  have hc : D.Countable := (variants_countable _).union ((OmegaOne.countable_Iio _).image _)
  obtain ⟨E, hf, hs, he⟩ := exhaustion hc
  let F := fun i ↦ E i ∪ prefixVariants (fun _ ↦ false) i
  have hF (i : ℕ) : F i ⊆ space a :=
    union_subset ((hs i).trans (union_subset_union_right _ (image_subset_range _ _)))
      fun _ h ↦ Or.inl (eventually_atTop.mpr ⟨i, h⟩)
  have h (i : ℕ) : ∃ u ∈ 𝒰, ∃ m : ℕ, (∀ x : space a, x.val ∈ E i → x ∈ u) ∧
      ∀ x : space a, (∀ j ≥ i, j < m → x.val j = false) → x ∈ u := by
    have hfin : (Subtype.val ⁻¹' F i : Set (space a)).Finite :=
      ((hf i).union (prefixVariants_finite _ _)).preimage Subtype.val_injective.injOn
    obtain ⟨u, hm, hsub⟩ := hu.2.finite_subset hfin.toFinset
    rw [hfin.coe_toFinset] at hsub
    obtain ⟨V, ho, rfl⟩ := isOpen_induced_iff.mp (hu.1.isOpen _ hm)
    have hv : F i ⊆ V := fun x hx ↦ hsub (show (⟨x, hF i hx⟩ : space a) ∈
      Subtype.val ⁻¹' F i from hx)
    obtain ⟨m, hmv⟩ := controls_interval ho (subset_union_right.trans hv :
      prefixVariants (fun _ ↦ false) i ⊆ V)
    exact ⟨_, hm, m, fun _ hx ↦ hv (.inl hx), fun x hx ↦ hmv _ hx⟩
  choose u hm m hE hV using h
  exact ⟨u, m, hm, fun x hx ↦ (he x.val hx).mono fun i hi ↦ hE i x hi, hV⟩

private def lower {X : Type*} (A : ℕ → Set X) : Set X :=
   ⋃ n : ℕ, ⋂ k : {m : ℕ // n ≤ m}, A k.val

private theorem mem_lower {X : Type*} {x : X} {A : ℕ → Set X}
    (h : ∀ᶠ i in atTop, x ∈ A i) : x ∈ lower A := by
  obtain ⟨n, hn⟩ := eventually_atTop.mp h
  exact mem_iUnion.mpr ⟨n, mem_iInter.mpr fun k ↦ hn _ k.property⟩

private theorem step (hu : 𝒰 ∈ omegaCovers (space a)) (ℒ : Set (Set (space a)))
    (hs : 𝒰 ⊆ ℒ) (hl : ∀ A : ℕ → Set (space a), (∀ n, A n ∈ ℒ) → lower A ∈ ℒ)
    (ht : ∀ b : ℕ → ℕ, StrictMono b → ∃ γ, ∀ β ≥ γ, Miss b (a β)) (α : OmegaOne) :
    ∃ γ : OmegaOne, α ≤ γ ∧ ∃ V ∈ ℒ, ∀ x : space a,
      (x.val ∈ variants (fun _ ↦ false) ∨ ∃ β, a β = x.val ∧ (β < α ∨ γ ≤ β)) → x ∈ V := by
  obtain ⟨u, m, hm, he, hv⟩ := select hu α
  let b : ℕ → ℕ := Nat.rec 0 fun _ j ↦ max (j + 1) (m j)
  have hb : StrictMono b := strictMono_nat_of_lt_succ fun i ↦
    lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  obtain ⟨γ, hγ⟩ := ht b hb
  refine ⟨max α γ, le_max_left _ _, _, hl (fun n ↦ lower fun k ↦ u (b (Nat.pair n k)))
    (fun n ↦ hl _ (fun k ↦ hs (hm _))), fun x hx ↦ mem_lower ?_⟩
  by_cases hx' : x.val ∈ variants (fun _ ↦ false) ∨ ∃ β < α, a β = x.val
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (he x hx')
    exact Eventually.of_forall fun n ↦ mem_lower ((eventually_ge_atTop N).mono fun k hk ↦
      hN _ ((hk.trans (Nat.right_le_pair _ _)).trans (hb.id_le _)))
  obtain ⟨β, hβ, hbig⟩ := hx.resolve_left fun h ↦ hx' (.inl h)
  have hβ' : γ ≤ β := (le_max_right _ _).trans (hbig.resolve_left fun h ↦ hx' (.inr ⟨β, h, hβ⟩))
  refine (hγ β hβ').mono fun n hn ↦ mem_lower (hn.mono fun k hk ↦ hv _ _ fun j hj hj' ↦ ?_)
  rw [← hβ]
  exact hk j ⟨hj, hj'.trans_le (le_max_right _ _)⟩

/-- If every partition into consecutive finite blocks is missed row by row
on a tail of the family, adjoining the finite sets gives the δ property. -/
theorem delta (ht : ∀ b : ℕ → ℕ, StrictMono b → ∃ γ, ∀ β ≥ γ, Miss b (a β)) :
    GerlitsNagyDelta (space a) := by
  classical
  intro 𝒰 h𝒰 ℒ hs hl
  choose next hm V hv hx using step h𝒰 ℒ hs hl ht
  let t : ℕ → OmegaOne := Nat.rec ⊥ fun _ α ↦ next α
  have hmono : Monotone t := monotone_nat_of_le_succ fun n ↦ hm (t n)
  have he : lower (fun n ↦ V (t n)) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_lower ?_
    have hp : x.val ∈ variants (fun _ ↦ false) ∨ ∃ β : OmegaOne, a β = x.val := x.property
    rcases hp with h | ⟨β, hβ⟩
    · exact Eventually.of_forall fun n ↦ hx _ _ (.inl h)
    rcases Classical.em (∃ n : ℕ, β < t n) with hb | hb
    · obtain ⟨n, hn⟩ := hb
      exact (eventually_ge_atTop n).mono fun j hj ↦
        hx _ _ (.inr ⟨β, hβ, .inl (hn.trans_le (hmono hj))⟩)
    exact Eventually.of_forall fun n ↦ hx _ _ (.inr ⟨β, hβ, .inr
      (le_of_not_gt fun h ↦ hb ⟨n + 1, h⟩)⟩)
  rw [← he]
  exact hl _ fun n ↦ hv _

end TopologyByExample.DeltaExample
