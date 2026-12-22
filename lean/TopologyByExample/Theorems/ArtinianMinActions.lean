/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinChains
public import TopologyByExample.Theorems.ArtinianMarkedCommutingSet
import Mathlib.Tactic.TypeStar

/-!
# Symmetries of finite chains below minimal points

Every original point has strictly more predecessors than any added point.
Thus a homeomorphism permutes the original points. A point of an added
chain has the same stabiliser as its mark on the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.MinChains

open ChainAttachment
open MarkedFibres.InfiniteBase (Controlled)

variable {X : Type*} [TopologicalSpace X] {k : ℕ}

/-- Ultraconnectedness is unchanged by extending minimal points. -/
theorem ultra_iff : UltraconnectedSpace (Extension X k) ↔ UltraconnectedSpace X := by
  constructor
  · intro h
    apply ultraconnectedSpace_iff_exists_specializes.mpr
    intro x y
    obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes
      (old x : Extension X k) (old y)
    exact ⟨project z, hx.map continuous_project, hy.map continuous_project⟩
  intro _
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro x y
  obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes (project x) (project y)
  exact ⟨old z, (spec_project rfl x).trans (old_spec.mpr hx),
    (spec_project rfl y).trans (old_spec.mpr hy)⟩

/-- Every nonempty closed set meets the original closed subspace. -/
theorem uncountableClosed_iff :
    (∀ S : Set (Extension X k), IsClosed S → S.Nonempty → ¬S.Countable) ↔
      ∀ S : Set X, IsClosed S → S.Nonempty → ¬S.Countable := by
  refine ⟨fun h S hs hn hc ↦ h _ (old_closed.isClosedMap _ hs) (hn.image old)
    (hc.image old), ?_⟩
  rintro h S hs ⟨z, hz⟩ hc
  exact h _ (hs.preimage old_closed.continuous)
    ⟨project z, (spec_project rfl z).mem_closed hs hz⟩ (hc.preimage old_closed.injective)

variable [ArtinianSpace X] [T0Space X]

/-- Homeomorphisms preserve all original points. -/
theorem preserves : PreservesOld (Subtype.val : Marks X → X) (⊤ : Fin (k + 1)) := by
  intro e x
  cases he : e (old x) with
  | old y => exact ⟨y, rfl⟩
  | arm j l =>
    obtain ⟨i, hi⟩ := below_old (k := k) x
    have h (t : Fin (k + 1)) : ∃ r, e (arm i t) = arm j r := by
      have hm := (hi t).map e.continuous
      rw [he] at hm
      obtain ⟨r, hr⟩ := hm.mem_open (open_arm j) (mem_range_self l)
      exact ⟨r, hr.symm⟩
    choose g hg using h
    have hin : Function.Injective g := by
      intro s t hst
      exact (arm.inj (e.injective (by rw [hg, hg, hst]))).2
    obtain ⟨t, ht⟩ := Finite.injective_iff_surjective.mp hin l
    cases e.injective (((hg t).trans (congrArg _ ht)).trans he.symm)

/-- The homeomorphism groups are isomorphic, with the stabiliser of each
point equal to the stabiliser of its projection. -/
theorem actions :
    ∃ F : (X ≃ₜ X) ≃* (Extension X k ≃ₜ Extension X k),
      ∀ f z, F f z = z ↔ f (project z) = project z := by
  have : Finite (Marks X) := finite_marks
  obtain ⟨F, ho, ha⟩ := ChainAttachment.actions (preserves (X := X) (k := k))
    incomparable permuted
  refine ⟨F, fun f z ↦ ?_⟩
  cases z with
  | old x => rw [ho, old.injEq]; rfl
  | arm i j => exact ha f i j

/-- If every stabiliser is trivial in the original space, the same is true
of the extension. -/
theorem free (hf : ∀ e : X ≃ₜ X, ∀ x, e x = x → e = Homeomorph.refl _) :
    ∀ e : Extension X k ≃ₜ Extension X k, ∀ z, e z = z → e = Homeomorph.refl _ := by
  obtain ⟨F, hF⟩ := actions (X := X) (k := k)
  intro e z hz
  obtain ⟨f, rfl⟩ := F.surjective e
  rw [hf f _ ((hF _ _).mp hz)]
  exact F.map_one

/-- With no closed points, the original points are neither isolated nor
closed and control their corresponding fibres. -/
theorem controlled (hn : ¬HasClosedPoint X) : Controlled (univ : Set (Extension X k)) := by
  obtain ⟨F, hF⟩ := actions (X := X) (k := k)
  intro z _
  refine ⟨old (project z), ⟨?_, fun h ↦ hn ⟨_, old_isClosed.mp h⟩⟩, ?_⟩
  · intro ho
    obtain ⟨i, hi⟩ := below_old (k := k) (project z)
    have he : arm i 0 = (old (project z) : Extension X k) := (hi 0).mem_open ho (mem_singleton _)
    contradiction
  intro e he
  obtain ⟨f, rfl⟩ := F.surjective e
  exact (hF _ _).mpr ((hF _ (old (project z))).mp he)

/-- The extension of an infinite Artinian T₀ space retains all the shared
invariants of chain attachments. -/
theorem agreement [Infinite X] : Agreement (Extension X k) X := by
  have : Finite (Marks X) := finite_marks
  exact ChainAttachment.agreement preserves incomparable permuted

end TopologyByExample.MinChains
