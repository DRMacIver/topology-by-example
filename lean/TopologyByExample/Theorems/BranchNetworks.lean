/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Spaces.BranchingChains
import all TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Theorems.Sapirovskii.Basic
public import TopologyByExample.Theorems.Networks
import all TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Tactic.TypeStar

/-!
# Weak neighbourhood bases on compact subspaces

On a Hausdorff space a member of a weak base at x eventually contains
each sequence converging to x. It therefore restricts to a neighbourhood
on each first-countable subspace.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Topology Set TopologicalSpace Filter Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- A countable Hausdorff space with a countable weak base at each point
has a countable k-network. -/
theorem countableKNetwork_of_countable_weak [Countable X] [h : RadialMore.Weak X] :
    CountableKNetwork X := by
  obtain ⟨B, hb, _, ho⟩ := h.out
  constructor
  refine ⟨range (uncurry B), countable_range _, ?_⟩
  intro K hk U hu hs
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : SecondCountableTopology K := secondCountableTopology_of_countable_of_locallyCompact_of_t2
  choose n hn using fun x : K ↦ (ho _).mp hu x (hs x.property)
  let V (x : K) := B x (n x)
  let W (x : K) := interior ((Subtype.val : K → X) ⁻¹' V x)
  have hw (x : K) : x ∈ W x := by
    by_contra hx
    have hx' : x ∈ closure ((Subtype.val ⁻¹' V x : Set K)ᶜ) := by
      rw [closure_compl]
      exact hx
    obtain ⟨u, hu', hux⟩ := mem_closure_iff_seq_limit.mp hx'
    let A := range ((Subtype.val : K → X) ∘ u)
    have hd : V x ⊆ Aᶜ := by
      rintro _ hv ⟨m, rfl⟩
      exact hu' m hv
    have hc : IsClosed (insert (x : X) A) :=
      (continuous_subtypeVal.continuousAt.tendsto.comp hux).isCompact_insert_range.isClosed
    have ha : IsOpen Aᶜ := by
      refine (ho _).mpr fun y hy ↦ ?_
      by_cases he : y = x.val
      · subst y
        exact ⟨n x, hd⟩
      obtain ⟨m, hm⟩ := (ho _).mp hc.isOpen_compl y (by
        exact fun ha ↦ ha.elim he hy)
      exact ⟨m, hm.trans (compl_subset_compl.mpr (subset_insert _ _))⟩
    obtain ⟨m, hm⟩ :=
      ((continuous_subtypeVal.continuousAt.tendsto.comp hux).eventually
        (ha.mem_nhds (hd (hb _ _)))).exists
    exact hm (mem_range_self m)
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover W (fun _ ↦ isOpen_interior)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hw x⟩)
  refine ⟨V '' (F : Set K), ?_, F.finite_toSet.image V, ?_, ?_⟩
  · rintro _ ⟨x, _, rfl⟩
    exact ⟨(x, n x), rfl⟩
  · intro x hx
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hF (mem_univ (⟨x, hx⟩ : K)))
    exact mem_sUnion.mpr ⟨V y, mem_image_of_mem V hy,
      (show (⟨x, hx⟩ : K) ∈ Subtype.val ⁻¹' V y from interior_subset hxy)⟩
  · rintro x hx
    obtain ⟨_, ⟨y, _, rfl⟩, hxy⟩ := mem_sUnion.mp hx
    exact hn y hxy

namespace BranchingChains

open Point

/-- At a tip take the upper sets of its own chain points.
Elsewhere take the principal upper set. -/
theorem weaklyFirstCountable : RadialMore.Weak Point := by
  let base : Point → ℕ → Point
    | pt s k, _ => pt s k
    | tip s, n => pt s n
  let B (x : Point) (n : ℕ) := {y | rel (base x n) y}
  constructor
  refine ⟨B, ?_, ?_, fun U ↦ ?_⟩
  · intro x n
    cases x with
    | tip s => exact Or.inl rfl
    | pt s k => exact rel_self (pt s k)
  · intro x n m hnm y hy
    apply rel_trans _ hy
    cases x with
    | tip s => exact ⟨rfl, hnm⟩
    | pt s k => exact rel_self _
  constructor
  · intro ho x hx
    cases x with
    | pt s k => exact ⟨0, fun y hy ↦ ho.1 _ hx y hy⟩
    | tip s =>
      obtain ⟨n, hn⟩ := ho.2 s hx
      exact ⟨n, fun y hy ↦ ho.1 _ hn y hy⟩
  · intro h
    constructor
    · intro x hx y hy
      obtain ⟨n, hn⟩ := h x hx
      apply hn
      exact rel_trans (by cases x with
        | pt _ _ => exact rel_self _
        | tip _ => exact Or.inl rfl) hy
    · intro s hs
      obtain ⟨n, hn⟩ := h _ hs
      exact ⟨n, hn (rel_self (pt s n))⟩

/-- Every nonempty open set touches chains of arbitrarily large index.
Picking one such point for each proposed π-base member gives a diagonal omission. -/
theorem no_piCharacter : ¬CountablePiCharacter Point := by
  intro h
  obtain ⟨B, ⟨hb, href⟩, hc⟩ := h.out (tip ∅)
  have : Countable B := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat B
  have step (u : B) : ∃ s : Finset ℕ, e u ≤ s.sup id ∧ ∃ k, pt s k ∈ u.val := by
    obtain ⟨ho, a, ha⟩ := hb u u.property
    obtain ⟨n, hn⟩ := ho.2 _ (ho.1 _ ha _ (below_tip a))
    let j := max n (e u)
    refine ⟨insert j (index a), (le_max_right n (e u)).trans ?_, ?_⟩
    · exact Finset.le_sup (f := id) (Finset.mem_insert_self _ _)
    · exact ho.2 _ (ho.1 _ hn _ (Or.inr ⟨j, le_max_left _ _, rfl⟩))
  choose s hs k hk using step
  have : Nonempty B := by
    obtain ⟨u, hu, _⟩ := href univ isOpen_univ (mem_univ _)
    exact ⟨⟨u, hu⟩⟩
  let f (t : Finset ℕ) := (Finset.range (t.sup id + 1)).sup (k ∘ invFun e)
  let V := {x : Point | ∀ t m, x = pt t m → f t < m}
  have ho : IsOpen V := by
    refine ⟨fun a ha b hab ↦ ?_, fun t _ ↦ ⟨f t + 1, ?_⟩⟩
    · rintro t m rfl
      cases a with
      | tip _ => exact hab.elim
      | pt r n =>
        obtain ⟨rfl, hle⟩ := hab
        exact (ha r n rfl).trans_le hle
    · rintro t' k' he'
      cases he'
      exact Nat.lt_succ_self _
  obtain ⟨u, hu, sub⟩ := href V ho (by rintro _ _ h; cases h)
  let i : B := ⟨u, hu⟩
  have hn := sub (hk i) _ _ rfl
  have hle : (k ∘ invFun e) (e i) ≤ f (s i) :=
    Finset.le_sup (f := k ∘ invFun e) (Finset.mem_range.mpr (Nat.lt_succ_of_le (hs i)))
  rw [comp_apply, leftInverse_invFun he i] at hle
  exact hn.not_ge hle

/-- All chains on singleton labels converge to the bottom point of the empty chain.
A convergent set cannot meet infinitely many of them. -/
theorem no_alphaFour : ¬Alpha.Space .four Point := by
  intro h
  let x := pt ∅ 0
  let S (m : ℕ) := range (pt {m})
  have hv (m : ℕ) : (S m).Countable ∧ (S m).Infinite ∧ Alpha.Converges x (S m) := by
    refine ⟨countable_range _, infinite_range_of_injective ?_, ?_⟩
    · intro i j he
      cases he
      rfl
    intro U hU
    obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨n, hn⟩ := ho.2 {m} (ho.1 _ hx _ (Or.inr ⟨m, Nat.zero_le m, rfl⟩))
    refine ((finite_Iio n).image (pt {m})).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, lt_of_not_ge (fun hnk ↦ hk (hs (ho.1 _ hn _ ⟨rfl, hnk⟩))), rfl⟩
  obtain ⟨A, _, _, _, ha, hits⟩ := h.out x S hv (by simp)
  have ht : Tendsto (Subtype.val : A → Point) cofinite (𝓝 x) := by
    intro U hu
    exact mem_cofinite.mpr (((ha U hu).preimage Subtype.val_injective.injOn).subset
      fun a hn ↦ ⟨a.property, hn⟩)
  have hc := ht.isCompact_insert_range_of_cofinite
  have hi : {m | (S m ∩ A).Nonempty}.Infinite := hits
  have hinj : Injective (fun n : ℕ ↦ ({n} : Finset ℕ)) := by
    intro m n he
    simpa using he
  refine (hi.image hinj.injOn).not_finite ((finite_chains hc).subset ?_)
  rintro _ ⟨m, ⟨y, ⟨k, rfl⟩, hy⟩, rfl⟩
  exact ⟨k, Or.inr ⟨⟨_, hy⟩, rfl⟩⟩

end BranchingChains
end TopologyByExample
