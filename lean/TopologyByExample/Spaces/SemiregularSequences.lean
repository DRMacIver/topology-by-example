/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LeafBundle006
import all TopologyByExample.Theorems.CoverGames

/-!
# A semiregular extension by countably many sequences

For each member of a countable base, attach a sequence of isolated points
converging to every point outside that member. The complement of the closure
of this sequence cuts out the given basic open set on the original space.
The original space is closed and σ-relative compactness passes to the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SemiregularSequences

open CoverGames

/-- The original space with one isolated sequence for each basic open set. -/
inductive Space (X : Type) [TopologicalSpace X] [SecondCountableTopology X]
  /-- The closed copy of the original space. -/
  | base (x : X)
  /-- A term of a sequence. -/
  | term (b : countableBasis X) (n : ℕ)

open Space

variable {X : Type} [TopologicalSpace X] [SecondCountableTopology X]

instance : TopologicalSpace (Space X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ x, base x ∈ U →
    ∀ b : countableBasis X, x ∉ b.val → ∀ᶠ n in atTop, term b n ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv := ⟨hu.1.inter hv.1, fun x h b hb ↦
    (hu.2 x h.1 b hb).and (hv.2 x h.2 b hb)⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro x ⟨U, hu, hx⟩ b hb
    exact (hs U hu).2 x hx b hb |>.mono fun _ h ↦ mem_sUnion_of_mem h hu

private theorem isolated {U : Set (Space X)} (h : ∀ x : X, base x ∉ U) : IsOpen U := by
  have he : base ⁻¹' U = ∅ := eq_empty_of_forall_notMem h
  exact ⟨he.symm ▸ isOpen_empty, fun x hx ↦ (h x hx).elim⟩

private theorem singleton (b : countableBasis X) (n) :
    IsOpen ({term b n} : Set (Space X)) := isolated fun _ ↦ by simp

/-- The original topology is the induced topology on a closed subset. -/
theorem closedEmbedding : IsClosedEmbedding (base : X → Space X) := by
  refine ⟨⟨⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩, fun _ _ h ↦ base.inj h⟩,
    isOpen_compl_iff.mp (isolated fun x hx ↦ hx (mem_range_self x))⟩
  constructor
  · intro h
    let V := {y : Space X | ∀ x, y = base x → x ∈ U}
    have he : base ⁻¹' V = U := by ext; simp [V]
    refine ⟨V, ⟨he.symm ▸ h, fun _ _ _ _ ↦ Eventually.of_forall fun n ↦ ?_⟩, he⟩
    simp [V]
  rintro ⟨V, hv, rfl⟩
  exact hv.1

private theorem inside {U : Set (Space X)} {b : countableBasis X} {n}
    (h : term b n ∈ closure U) : term b n ∈ U := by
  obtain ⟨_, rfl, hx⟩ := mem_closure_iff.mp h _ (singleton b n) rfl
  exact hx

instance : SemiregularSpace (Space X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h ▸ isOpen_interior) ?_⟩
  intro y U hy hu
  cases y with
  | term b n =>
    refine ⟨_, ?_, rfl, singleton_subset_iff.mpr hy⟩
    have hc : IsClosed ({term b n} : Set (Space X)) := by
      apply isOpen_compl_iff.mp
      refine ⟨?_, fun _ _ _ _ ↦ ?_⟩
      · rw [show base ⁻¹' ({term b n} : Set (Space X))ᶜ = univ by ext; simp]
        exact isOpen_univ
      filter_upwards [eventually_gt_atTop n] with k hk
      exact fun he ↦ hk.ne (term.inj he).2.symm
    change interior (closure {term b n}) = ({term b n} : Set (Space X))
    rw [hc.closure_eq, (singleton b n).interior_eq]
  | base x =>
    obtain ⟨B, hb, hx, hs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
      (show x ∈ base ⁻¹' U from hy) hu.1
    let b : countableBasis X := ⟨B, hb⟩
    let V := {z : Space X | z ∈ U ∧ (∀ y, z = base y → y ∈ B) ∧ ∀ n, z ≠ term b n}
    have he : base ⁻¹' V = B := by
      ext y
      refine ⟨fun h ↦ h.2.1 y rfl, fun h ↦ ⟨hs h, ?_, fun _ he ↦ by contradiction⟩⟩
      rintro z hz
      exact base.inj hz ▸ h
    have hv : IsOpen V := by
      refine ⟨he.symm ▸ isOpen_of_mem_countableBasis hb, fun y hy c hc ↦ ?_⟩
      have hne : c ≠ b := fun h ↦ hc (h.symm ▸ hy.2.1 y rfl)
      filter_upwards [hu.2 y hy.1 c hc] with n hn
      exact ⟨hn, fun _ h ↦ by contradiction, fun _ h ↦ hne (term.inj h).1⟩
    refine ⟨V, subset_antisymm ?_ (interior_maximal subset_closure hv),
      (show x ∈ base ⁻¹' V by rwa [he]), fun _ h ↦ h.1⟩
    rintro (z | ⟨c, n⟩) hz
    · change z ∈ base ⁻¹' V
      rw [he]
      by_contra hn
      obtain ⟨n, ht⟩ := ((show IsOpen (interior (closure V)) from isOpen_interior).2
        z hz b hn).exists
      exact (inside (interior_subset ht)).2.2 n rfl
    exact inside (interior_subset hz)

/-- Countably many extra points can be included one at a time in the cover. -/
theorem sigmaRelative [Nonempty X] [h : SigmaRelative X] : SigmaRelative (Space X) := by
  classical
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨B, hb, _, _⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    (mem_univ x) isOpen_univ
  have : Nonempty (countableBasis X) := ⟨⟨B, hb⟩⟩
  obtain ⟨g, hg⟩ := exists_surjective_nat (countableBasis X × ℕ)
  let p n : Space X := term (g n).1 (g n).2
  obtain ⟨A, hA, hcov⟩ := h.out
  refine ⟨fun n ↦ insert (p n) (base '' A n), eq_univ_of_forall ?_, fun n U hu ↦ ?_⟩
  · rintro (y | ⟨b, j⟩)
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hA.symm ▸ mem_univ y : y ∈ ⋃ n, A n)
      exact mem_iUnion.mpr ⟨n, Or.inr (mem_image_of_mem _ hn)⟩
    obtain ⟨n, hn⟩ := hg (b, j)
    exact mem_iUnion.mpr ⟨n, Or.inl (by simp [p, hn])⟩
  obtain ⟨v, hv, hp⟩ := SatX3.covers_point_iff.mp hu.2.2.2 (p n)
  let f (V : Set (Space X)) := base ⁻¹' V
  have hl : Legal .point (f '' U) := by
    refine SatX3.legal_point_iff.mpr ⟨hu.1.image _, ?_, fun y ↦ ?_⟩
    · rintro _ ⟨W, hw, rfl⟩
      exact (hu.2.1 _ hw).1
    obtain ⟨W, hw, hy⟩ := SatX3.covers_point_iff.mp hu.2.2.2 (base y)
    exact ⟨_, mem_image_of_mem _ hw, hy⟩
  obtain ⟨T, ht, hf, hs⟩ := hcov n _ hl
  choose! k hk he using fun t (h : t ∈ T) ↦ ht h
  refine ⟨insert v (k '' T), insert_subset hv (image_subset_iff.mpr hk),
    (hf.image _).insert _, ?_⟩
  rintro _ (rfl | ⟨y, hy, rfl⟩)
  · exact ⟨v, Or.inl rfl, hp⟩
  obtain ⟨t, htm, hyt⟩ := hs hy
  exact ⟨_, Or.inr (mem_image_of_mem k htm), show y ∈ f (k t) by rwa [he t htm]⟩

end TopologyByExample.SemiregularSequences
