/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialPoints
public import Mathlib.Data.Set.Finite.Basic

/-!
# OK points and weak P-points

An uncountable OK family of neighbourhoods rules out accumulation from a
countable set. This is the point-level implication used in the ZFC weak
P-point construction; existence of an OK point is a separate theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.SpecialPoints

variable {X : Type*} [TopologicalSpace X]

/-- The OK property with neighbourhoods indexed by a type `ι`: each sequence of
neighbourhoods has a family whose n-fold intersections refine its nth member. -/
def IsOKPoint (ι : Type*) (p : X) : Prop :=
  ∀ U : ℕ → Set X, (∀ n, U n ∈ 𝓝 p) → ∃ V : ι → Set X,
    (∀ i, V i ∈ 𝓝 p) ∧ ∀ s : Finset ι, s.Nonempty → (⋂ i ∈ s, V i) ⊆ U s.card

/-- Every P-point is an OK point for any index type. -/
theorem IsPPoint.isOKPoint {p : X} (hp : IsPPoint p) (ι : Type*) : IsOKPoint ι p := by
  let : CountableInterFilter (𝓝 p) := hp
  intro U hU
  refine ⟨fun _ ↦ ⋂ n, U n, fun _ ↦ countable_iInter_mem.mpr hU, fun s hs x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hs
  exact mem_iInter.mp (mem_iInter₂.mp hx i hi) s.card

/-- An OK point with an uncountable index set is a weak P-point in a T₁ space. -/
theorem IsOKPoint.isWeakPPoint [T1Space X] {ι : Type*} [Uncountable ι]
    {p : X} (hp : IsOKPoint ι p) : IsWeakPPoint p := by
  classical
  intro D hD hpD hpcl
  rcases D.eq_empty_or_nonempty with he | hne
  · simp only [he, closure_empty, mem_empty_iff_false] at hpcl
  let : Countable D := hD.to_subtype
  let : Nonempty D := hne.to_subtype
  let : Encodable D := Encodable.ofCountable D
  let e : ℕ → D := fun n ↦ (Encodable.decode (α := D) n).getD (Classical.arbitrary D)
  have he : Function.Surjective e := fun d ↦ ⟨Encodable.encode d, by simp [e]⟩
  let F (n : ℕ) : Set X := (fun k ↦ (e k).val) '' Iio n
  have hF (n : ℕ) : (F n).Finite := (finite_Iio n).image _
  have hpF (n : ℕ) : p ∉ F n := by
    rintro ⟨k, _, hk⟩
    exact hpD (hk ▸ (e k).property)
  obtain ⟨V, hV, hVU⟩ := hp (fun n ↦ (F n)ᶜ)
    (fun n ↦ (hF n).isClosed.isOpen_compl.mem_nhds (hpF n))
  have hmeet (i : ι) : ∃ d : D, d.val ∈ V i := by
    obtain ⟨x, hxV, hxD⟩ := mem_closure_iff_nhds.mp hpcl _ (hV i)
    exact ⟨⟨x, hxD⟩, hxV⟩
  choose f hf using hmeet
  have hinf : ∃ d : D, (f ⁻¹' {d}).Infinite := by
    by_contra! h
    have : Countable ι := Set.Countable.of_preimage_singleton (fun d ↦ (h d).countable)
    exact Set.not_countable_univ (Set.countable_univ : (univ : Set ι).Countable)
  obtain ⟨d, hd⟩ := hinf
  obtain ⟨n, hn⟩ := he d
  obtain ⟨s, hsf, hscard⟩ := hd.exists_subset_card_eq (n + 1)
  have hsne : s.Nonempty := Finset.card_pos.mp (hscard ▸ Nat.succ_pos n)
  have hdV : d.val ∈ ⋂ i ∈ s, V i := by
    apply mem_iInter₂.mpr
    intro i hi
    have hfi : f i = d := hsf hi
    simpa only [hfi] using hf i
  have hdnot := hVU s hsne hdV
  apply hdnot
  rw [hscard]
  exact ⟨n, Nat.lt_succ_self n, congrArg Subtype.val hn⟩

end TopologyByExample.SpecialPoints
