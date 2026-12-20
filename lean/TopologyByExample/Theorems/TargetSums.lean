/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Observation rules and maps between games

The response may have size one, be finite or be countable. A reflexive relation describes
which offers are visible at each inning. This allows the same change-of-space argument to
treat the classical games, prescribed schedules and countable subcover properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

/-- The two game sizes, together with the countable subcover case. -/
inductive Quota
  /-- A singleton or an arbitrary finite set. -/
  | bounded (r : Size)
  /-- Any countable set. -/
  | countable

/-- The allowed sets of responses. -/
def Quota.allows {α : Type*} : Quota → Set α → Prop
  | .bounded r, S => r.allows S
  | .countable, S => S.Countable

variable {α β : Type*} {q : Quota} {S : Set α}

/-- Singletons always satisfy the quota. -/
theorem Quota.singleton (q : Quota) (x : α) : q.allows {x} := by
  rcases q with (_ | _) | _
  · exact ⟨x, rfl⟩
  · exact finite_singleton _
  · exact countable_singleton _

/-- Relabelling a response preserves its quota. -/
theorem Quota.image (f : α → β) (h : q.allows S) : q.allows (f '' S) := by
  cases q with
  | bounded r => exact push_size _ (r := r) h
  | countable => exact Set.Countable.image h _

/-- All three quotas are at most countable. -/
theorem Quota.countable_of_allows (h : q.allows S) : S.Countable := by
  rcases q with (_ | _) | _
  · obtain ⟨a, rfl⟩ := h
    exact countable_singleton _
  · exact Set.Finite.countable h
  · exact h

/-- A winning rule whose response at turn `n` can depend on precisely the offers
at positions `i` with `H n i`. The only general restriction used below is reflexivity. -/
def Rule (k : Kind) (q : Quota) (H : ℕ → ℕ → Prop) (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ F : (ℕ → Set (Set X)) → ℕ → Set (Set X),
    (∀ U V n, (∀ i, H n i → U i = V i) → F U n = F V n) ∧
    ∀ U, (∀ n, Legal k (U n)) →
      (∀ n, F U n ⊆ U n ∧ q.allows (F U n)) ∧ Covers k (⋃ n, F U n)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {k l : Kind} {r : Size} {m : Memory} {H : ℕ → ℕ → Prop}

/-- Each of the four standard memory conventions observes the current offer. -/
theorem Memory.self (m : Memory) (n : ℕ) : m.sees n n := by
  cases m
  · trivial
  · exact le_rfl
  · exact Or.inl rfl
  · rfl

namespace Rule

/-- Standard games are the rules with their corresponding observation relations. -/
theorem wins : Rule k (.bounded r) m.sees X ↔ Wins k r m X :=
  ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

/-- With countable responses, the observation relation makes no difference
once the current offer is visible. -/
theorem countable (hc : ∀ n, H n n) :
    Rule k .countable H X ↔ CountableSubcover k X := by
  classical
  constructor
  · rintro ⟨F, -, hF⟩
    refine ⟨fun U hU ↦ ?_⟩
    obtain ⟨hs, ht⟩ := hF (fun _ ↦ U) (fun _ ↦ hU)
    exact ⟨_, iUnion_subset (fun n ↦ (hs n).1), countable_iUnion (fun n ↦ (hs n).2), ht⟩
  intro h
  choose! f hf hf' ht using h.out
  exact ⟨fun U n ↦ f (U n), fun _ _ n he ↦ congrArg f (he n (hc n)), fun U hU ↦
    ⟨fun n ↦ ⟨hf _ (hU n), hf' _ (hU n)⟩, fun K hK ↦ by
      obtain ⟨u, hu, hs⟩ := ht _ (hU 0) K hK
      exact ⟨u, mem_iUnion.mpr ⟨0, hu⟩, hs⟩⟩⟩

/-- Simulate a game on the offers `A V` and relabel its replies by `f V`.
For each target in the desired game it suffices to specify a target in the
simulated game whose coverage guarantees the desired coverage. -/
theorem transfer (h : Rule k q H X) (hc : ∀ n, H n n)
    (A : Set (Set Y) → Set (Set X)) (f : Set (Set Y) → Set X → Set Y)
    (ha : ∀ V, Legal l V → Legal k (A V))
    (hf : ∀ V, Legal l V → ∀ u ∈ A V, f V u ∈ V)
    (ht : ∀ L : Set Y, l.target L → ∃ K : Set X, k.target K ∧
      ∀ V, Legal l V → ∀ u ∈ A V, K ⊆ u → L ⊆ f V u) : Rule l q H Y := by
  obtain ⟨F, hg, hF⟩ := h
  refine ⟨fun U n ↦ f (U n) '' F (A ∘ U) n, fun U V n he ↦ ?_, fun U hU ↦ ?_⟩
  · exact congrArg₂ (fun W S ↦ f W '' S) (he n (hc n))
      (hg (A ∘ U) (A ∘ V) n fun i hi ↦ congrArg A (he i hi))
  obtain ⟨hs, ht'⟩ := hF (A ∘ U) (fun n ↦ ha _ (hU n))
  refine ⟨fun n ↦ ⟨?_, Quota.image _ (hs n).2⟩, fun L hL ↦ ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact hf _ (hU n) u ((hs n).1 hu)
  obtain ⟨K, hK, hl⟩ := ht L hL
  obtain ⟨u, hu, hk⟩ := ht' K hK
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩, hl _ (hU n) u ((hs n).1 hn) hk⟩

/-- It suffices for the image to meet every point up to specialization. -/
theorem map (h : Rule .point q H X) (hc : ∀ n, H n n) {f : X → Y}
    (hf : Continuous f) (ht : ∀ y, ∃ x, ∀ V, IsOpen V → f x ∈ V → y ∈ V) :
    Rule .point q H Y := by
  classical
  choose! g hg he using fun V u (hu : u ∈ Set.preimage f '' V) ↦ hu
  refine h.transfer hc (Set.image (Set.preimage f)) g (fun V hV ↦ ?_)
    (fun _ _ _ hu ↦ hg _ _ hu) ?_
  · refine ⟨hV.1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      exact (hV.2.1 _ hv).preimage hf
    rintro _ ⟨x, rfl⟩
    obtain ⟨v, hv, hx⟩ := pick (f x) V hV
    exact ⟨_, mem_image_of_mem _ hv, singleton_subset_iff.mpr hx⟩
  rintro _ ⟨y, rfl⟩
  obtain ⟨x, hx⟩ := ht y
  refine ⟨{x}, ⟨x, rfl⟩, fun V hV u hu hs ↦
    singleton_subset_iff.mpr (hx _ (hV.2.1 _ (hg _ _ hu)) ?_)⟩
  exact (show x ∈ f ⁻¹' g V u by rw [he _ _ hu]; exact hs rfl)

/-- Continuous images preserve all these point rules. -/
theorem surj (h : Rule .point q H X) (hc : ∀ n, H n n) {f : X → Y}
    (hf : Continuous f) (hs : Function.Surjective f) : Rule .point q H Y := by
  refine h.map hc hf ?_
  intro y
  obtain ⟨x, rfl⟩ := hs y
  exact ⟨x, fun _ _ h ↦ h⟩

end Rule

end TopologyByExample.CoverGames
