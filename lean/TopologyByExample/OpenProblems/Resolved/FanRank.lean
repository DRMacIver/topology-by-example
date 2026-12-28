/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Bases

/-!
# Iterated derivatives along an increasing sequence of closed sets

Let `R 0, R 1, …` be subsets of a space `X`. The derivative of order `α` consists of the points
that, for every `β < α` and every `n`, are limits of points of the derivative of order `β` lying
outside `R n`. If the sets `R n` are closed and cover a second countable compact Hausdorff space,
then some derivative of countable order is empty. Two transfer principles compare derivatives
under continuous maps.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Ordinal

namespace TopologyByExample.FanRank

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The derivative of order `α` along the sets `R n`: the points that are, for all `β < α` and
all `n`, limits of points of the derivative of order `β` outside `R n`. -/
def derived (R : ℕ → Set X) (α : Ordinal.{0}) : Set X :=
  {x | ∀ β, β < α → ∀ n, x ∈ closure (derived R β \ R n)}
termination_by α

theorem mem_derived {R : ℕ → Set X} {α : Ordinal.{0}} {x : X} :
    x ∈ derived R α ↔ ∀ β, β < α → ∀ n, x ∈ closure (derived R β \ R n) := by
  rw [derived]
  rfl

theorem derived_anti (R : ℕ → Set X) {α β : Ordinal.{0}} (h : α ≤ β) :
    derived R β ⊆ derived R α := fun _ hx ↦
  mem_derived.mpr fun γ hγ n ↦ mem_derived.mp hx γ (hγ.trans_le h) n

theorem isClosed_derived (R : ℕ → Set X) (α : Ordinal.{0}) : IsClosed (derived R α) := by
  have h : derived R α = ⋂ β, ⋂ (_ : β < α), ⋂ n, closure (derived R β \ R n) := by
    ext x
    simp only [mem_derived, mem_iInter]
  rw [h]
  exact isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure

/-- If closed sets `R n` cover a second countable compact Hausdorff space, then some derivative
of countable order is empty. -/
theorem exists_derived_eq_empty [CompactSpace X] [T2Space X] [SecondCountableTopology X]
    (R : ℕ → Set X) (hR : ∀ n, IsClosed (R n)) (hU : ⋃ n, R n = Set.univ) :
    ∃ α < ω₁, derived R α = ∅ := by
  classical
  obtain ⟨B, hBc, -, hB⟩ := TopologicalSpace.exists_countable_basis X
  have : Countable B := hBc.to_subtype
  let Good (U : Set X) (n : ℕ) : Prop := ∃ α < ω₁, U ∩ derived R α ⊆ R n
  have h0 : (0 : Ordinal.{0}) < ω₁ := omega_pos 1
  have hch (p : B × ℕ) : ∃ α < ω₁, Good p.1 p.2 → (p.1 : Set X) ∩ derived R α ⊆ R p.2 := by
    by_cases h : Good p.1 p.2
    · obtain ⟨α, hα, h⟩ := h
      exact ⟨α, hα, fun _ ↦ h⟩
    · exact ⟨0, h0, fun h' ↦ (h h').elim⟩
  choose a ha hga using hch
  let s : Ordinal.{0} := ⨆ p, a p
  have hs : s < ω₁ := iSup_lt_omega_one ha
  have hs1 : s + 1 < ω₁ := (Cardinal.isSuccLimit_omega 1).succ_lt hs
  refine ⟨s + 1, hs1, ?_⟩
  let C : Set X := {x | ∀ U ∈ B, x ∈ U → ∀ n, ¬ Good U n}
  have hC : IsClosed C := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    simp only [C, mem_compl_iff, mem_ofPred_eq, not_forall, not_not] at hx
    obtain ⟨U, hU, hxU, n, hn⟩ := hx
    refine Filter.mem_of_superset ((hB.isOpen hU).mem_nhds hxU) fun y hy h ↦ ?_
    exact h U hU hy n hn
  have hsub : derived R (s + 1) ⊆ C := by
    intro x hx U hU hxU n hn
    have h := mem_derived.mp hx s (lt_add_one s) n
    obtain ⟨y, hyU, hyD, hyR⟩ := mem_closure_iff.mp h U (hB.isOpen hU) hxU
    refine hyR (hga (⟨U, hU⟩, n) hn ⟨hyU, derived_anti R ?_ hyD⟩)
    exact Ordinal.le_iSup a (⟨U, hU⟩, n)
  rw [eq_empty_iff_forall_notMem]
  intro x₀ hx₀
  have : Nonempty C := ⟨⟨x₀, hsub hx₀⟩⟩
  have : CompactSpace C := isCompact_iff_compactSpace.mp hC.isCompact
  obtain ⟨n, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun n ↦ (Subtype.val ⁻¹' R n : Set C)) (fun n ↦ (hR n).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, hU, preimage_univ])
  obtain ⟨V, hV, hVe⟩ :=
    isOpen_induced_iff.mp (isOpen_interior (s := (Subtype.val ⁻¹' R n : Set C)))
  have hyV : (y : X) ∈ V := by
    have : y ∈ (Subtype.val ⁻¹' V : Set C) := by rwa [hVe]
    exact this
  obtain ⟨U, hU, hyU, hUV⟩ := hB.exists_subset_of_mem_open hyV hV
  refine y.property U hU hyU n ⟨s + 1, hs1, fun z hz ↦ ?_⟩
  have hz' : (⟨z, hsub hz.2⟩ : C) ∈ (Subtype.val ⁻¹' V : Set C) := hUV hz.1
  rw [hVe] at hz'
  exact mem_preimage.mp (interior_subset hz')

/-- Derivatives are carried forward by a continuous map under which each `R n` pulls back into
some `S m`. -/
theorem map_mem_derived {R : ℕ → Set Y} {S : ℕ → Set X} {f : X → Y} (hf : Continuous f)
    (h : ∀ n, ∃ m, ∀ x, f x ∈ R n → x ∈ S m) (α : Ordinal.{0}) :
    ∀ x ∈ derived S α, f x ∈ derived R α := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro x hx
    refine mem_derived.mpr fun β hβ n ↦ ?_
    obtain ⟨m, hm⟩ := h n
    refine closure_mono ?_ (image_closure_subset_closure_image hf
      (mem_image_of_mem f (mem_derived.mp hx β hβ m)))
    rintro _ ⟨z, ⟨hz, hzm⟩, rfl⟩
    exact ⟨ih β hβ z hz, fun h' ↦ hzm (hm z h')⟩

/-- Derivatives lift along a continuous surjection from a compact space that carries each `S n`
into some `R m`. -/
theorem exists_mem_derived_of_surjective [CompactSpace X] [T2Space Y] {R : ℕ → Set Y}
    {S : ℕ → Set X} (hS : Monotone S) {f : X → Y} (hf : Continuous f)
    (hsurj : Function.Surjective f)
    (h : ∀ n, ∃ m, ∀ x, x ∈ S n → f x ∈ R m) (α : Ordinal.{0}) :
    ∀ y ∈ derived R α, ∃ x ∈ derived S α, f x = y := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro y hy
    rcases eq_or_ne α 0 with rfl | hα
    · obtain ⟨x, hx⟩ := hsurj y
      exact ⟨x, mem_derived.mpr fun β hβ ↦ (not_lt_bot hβ).elim, hx⟩
    let K (p : Iio α × ℕ) : Set X := f ⁻¹' {y} ∩ closure (derived S p.1 \ S p.2)
    have hKc (p) : IsClosed (K p) := (isClosed_singleton.preimage hf).inter isClosed_closure
    have hKn (p) : (K p).Nonempty := by
      obtain ⟨m, hm⟩ := h p.2
      have h1 : derived R p.1 \ R m ⊆ f '' (derived S p.1 \ S p.2) := by
        rintro z ⟨hz, hzm⟩
        obtain ⟨x, hx, rfl⟩ := ih p.1 p.1.property z hz
        exact ⟨x, ⟨hx, fun hxn ↦ hzm (hm x hxn)⟩, rfl⟩
      have h2 := closure_mono h1 (mem_derived.mp hy p.1 p.1.property m)
      rw [hf.isClosedMap.closure_image_eq_of_continuous hf] at h2
      obtain ⟨x, hx, hxy⟩ := h2
      exact ⟨x, hxy, hx⟩
    have hdir : Directed (· ⊇ ·) K := by
      intro p q
      refine ⟨(max p.1 q.1, max p.2 q.2), ?_, ?_⟩
      · exact inter_subset_inter_right _ (closure_mono (sdiff_subset_sdiff
          (derived_anti S (le_max_left p.1 q.1)) (hS (le_max_left _ _))))
      · exact inter_subset_inter_right _ (closure_mono (sdiff_subset_sdiff
          (derived_anti S (le_max_right p.1 q.1)) (hS (le_max_right _ _))))
    have : Nonempty (Iio α × ℕ) := ⟨⟨0, bot_lt_iff_ne_bot.mpr hα⟩, 0⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hdir hKn
      (fun p ↦ (hKc p).isCompact) hKc
    rw [mem_iInter] at hx
    exact ⟨x, mem_derived.mpr fun β hβ n ↦ (hx (⟨β, hβ⟩, n)).2,
      (hx (⟨0, bot_lt_iff_ne_bot.mpr hα⟩, 0)).1⟩

end TopologyByExample.FanRank
