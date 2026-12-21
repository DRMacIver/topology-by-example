/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Sequences

/-!
# An added point with neighbourhoods containing all but finitely many colour classes

Partition the original open subspace into fibres of a map. Require every
neighbourhood of the new point to contain all but finitely many whole fibres.
If each fibre closure meets only finitely many fibres, then a set accumulating
at the new point must meet infinitely many fibres. A sequence visiting distinct
fibres converges to that point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.BlockTip

variable {X B : Type}

/-- The original space with one point adjoined. -/
def Space (_c : X → B) := Option X

variable (c : X → B)

/-- The original points. -/
def old (x : X) : Space c := some x

/-- The point approached along sequences of distinct colours. -/
def tip : Space c := none

instance : Nonempty (Space c) := ⟨tip c⟩

theorem old_injective : Function.Injective (old c) := fun _ _ h ↦ Option.some.inj h

@[simp] theorem old_ne_tip (x : X) : old c x ≠ tip c := by intro h; cases h

@[simp] theorem tip_ne_old (x : X) : tip c ≠ old c x := (old_ne_tip c x).symm

theorem compl_range_old : (range (old c))ᶜ = {tip c} := by
  ext z
  cases z with
  | none => exact iff_of_true (by rintro ⟨x, h⟩; exact old_ne_tip c x h) rfl
  | some x => exact iff_of_false (fun h ↦ h (mem_range_self x)) (old_ne_tip c x)

variable [TopologicalSpace X]

instance : TopologicalSpace (Space c) where
  IsOpen U := IsOpen (old c ⁻¹' U) ∧ (tip c ∈ U → (c '' (old c ⁻¹' U)ᶜ).Finite)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    rw [preimage_inter, compl_inter, image_union]
    exact (hu.2 h.1).union (hv.2 h.2)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨U, hu, ht⟩
      exact ((hs U hu).2 ht).subset (image_mono
        (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hu))))

/-- An open neighbourhood of the added point contains all but finitely many fibres. -/
theorem isOpen_iff {s : Set (Space c)} :
    IsOpen s ↔ IsOpen (old c ⁻¹' s) ∧ (tip c ∈ s → (c '' (old c ⁻¹' s)ᶜ).Finite) := Iff.rfl

/-- The original space is an open subspace. -/
theorem old_embedding : IsOpenEmbedding (old c) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1)
    (old_injective c) fun U hu ↦ ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ (old_injective c)]
  · rintro ⟨x, _, hx⟩
    exact (old_ne_tip c x hx).elim

/-- A closed set of the original space meeting finitely many fibres remains closed. -/
theorem isClosed_old {K : Set X} (h : IsClosed K) (hf : (c '' K).Finite) :
    IsClosed (old c '' K) := by
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, compl_compl,
    preimage_image_eq _ (old_injective c)]
  exact ⟨h.isOpen_compl, fun _ ↦ hf⟩

instance [T1Space X] : T1Space (Space c) where
  t1 z := by
    cases z with
    | none =>
      change IsClosed {tip c}
      rw [← compl_range_old]
      exact (old_embedding c).isOpen_range.isClosed_compl
    | some x =>
      change IsClosed {old c x}
      rw [← image_singleton]
      exact isClosed_old c isClosed_singleton ((finite_singleton x).image _)

/-- The remainder is a singleton. -/
theorem contractible : ContractibleSpace ((range (old c))ᶜ : Set (Space c)) := by
  rw [compl_range_old]
  infer_instance

/-- Every sequence whose colours are pairwise distinct converges to the added point. -/
theorem tendsto_tip {u : ℕ → X} (hu : Function.Injective (c ∘ u)) :
    Tendsto (old c ∘ u) atTop (𝓝 (tip c)) := by
  rw [← Nat.cofinite_eq_atTop]
  refine tendsto_nhds.mpr fun U ho ht ↦ ?_
  filter_upwards [hu.tendsto_cofinite.eventually (ho.2 ht).eventually_cofinite_notMem] with k hk
  by_contra h
  exact hk ⟨u k, h, rfl⟩

/-- Closure preserves the property of meeting only finitely many fibres when it does
so for each individual fibre. -/
theorem finite_colours_closure (h : ∀ b, (c '' closure (c ⁻¹' {b})).Finite)
    {S : Set X} (hs : (c '' S).Finite) : (c '' closure S).Finite := by
  have hc : closure S ⊆ ⋃ b ∈ c '' S, closure (c ⁻¹' {b}) := by
    refine closure_minimal (fun x hx ↦ ?_) (hs.isClosed_biUnion fun _ _ ↦ isClosed_closure)
    exact mem_iUnion₂.mpr ⟨c x, mem_image_of_mem c hx, subset_closure rfl⟩
  refine (hs.biUnion fun b _ ↦ h b).subset ?_
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨b, hb, hx⟩ := mem_iUnion₂.mp (hc hx)
  exact mem_iUnion₂.mpr ⟨b, hb, mem_image_of_mem c hx⟩

/-- If each fibre closure meets only finitely many fibres, Fréchet–Urysohnness
passes to the extension. -/
theorem frechet [FrechetUrysohnSpace X] (h : ∀ b, (c '' closure (c ⁻¹' {b})).Finite) :
    FrechetUrysohnSpace (Space c) where
  closure_subset_seqClosure S z hz := by
    cases z with
    | some x =>
      have hx : x ∈ closure (old c ⁻¹' S) :=
        (old_embedding c).isOpenMap.preimage_closure_subset_closure_preimage hz
      obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hx
      exact ⟨old c ∘ u, hu, ((old_embedding c).continuous.tendsto x).comp ht⟩
    | none =>
      by_cases ht : tip c ∈ S
      · exact subset_seqClosure ht
      have hi : (c '' (old c ⁻¹' S)).Infinite := by
        intro hf
        have hs : S ⊆ old c '' closure (old c ⁻¹' S) := by
          rintro (_ | x) hx
          · exact (ht hx).elim
          · exact ⟨x, subset_closure hx, rfl⟩
        obtain ⟨x, _, he⟩ := closure_minimal hs (isClosed_old c isClosed_closure
          (finite_colours_closure c h hf)) hz
        exact old_ne_tip c x he
      let e := hi.natEmbedding _
      choose u hu he using fun k ↦ (e k).property
      refine ⟨old c ∘ u, hu, tendsto_tip c ?_⟩
      intro i j hij
      exact e.injective (Subtype.ext ((he i).symm.trans (hij.trans (he j))))

end TopologyByExample.BlockTip
