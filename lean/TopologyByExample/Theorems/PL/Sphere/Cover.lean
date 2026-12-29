/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.ConeExtension

/-!
# Gluing homeomorphisms along the bases of cones

A double cone consists of two cones on a common space, with only their
bases identified. Homeomorphisms of compact bases extend over both cones,
and the extensions agree on the intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL

variable {B B' C C' D D' X Y : Type*}
  [TopologicalSpace B] [TopologicalSpace B'] [TopologicalSpace C] [TopologicalSpace C']
  [TopologicalSpace D] [TopologicalSpace D'] [TopologicalSpace X] [TopologicalSpace Y]

/-- A space covered by two cones, with exactly their bases identified via the
specified embeddings. The common base may be empty. -/
structure DoubleCone (i : B → C) (j : B → D) (f : C → X) (g : D → X) : Prop where
  /-- Embedding of the base in the first half. -/
  leftBase : IsEmbedding i
  /-- Embedding of the base in the second half. -/
  rightBase : IsEmbedding j
  /-- The first half is a cone. -/
  leftCone : IsCone (range i)
  /-- The second half is a cone. -/
  rightCone : IsCone (range j)
  /-- Continuity of the first inclusion. -/
  continuous_left : Continuous f
  /-- Continuity of the second inclusion. -/
  continuous_right : Continuous g
  /-- Injectivity of the first inclusion. -/
  injective_left : Injective f
  /-- Injectivity of the second inclusion. -/
  injective_right : Injective g
  /-- The two halves cover the space. -/
  cover : ∀ x, x ∈ range f ∨ x ∈ range g
  /-- The two halves meet only along the bases, without twisting. -/
  overlap : ∀ c d, f c = g d ↔ ∃ b, i b = c ∧ j b = d

/-- A homeomorphism between compact spaces embedded as bases extends to
the entire cones. -/
theorem IsCone.extend_base [CompactSpace B] [T2Space C] [T2Space C']
    {i : B → C} {i' : B' → C'} (h : IsCone (range i)) (h' : IsCone (range i'))
    (hi : IsEmbedding i) (hi' : IsEmbedding i') (e : B ≃ₜ B') :
    ∃ u : C ≃ₜ C', ∀ b, u (i b) = i' (e b) := by
  let := hi.toHomeomorph.compactSpace
  let k := hi.toHomeomorph.symm.trans (e.trans hi'.toHomeomorph)
  obtain ⟨u, hu⟩ := h.extend h' k
  refine ⟨u, fun b ↦ ?_⟩
  have hh := hu (hi.toHomeomorph b)
  change u (i b) = i' (e (hi.toHomeomorph.symm (hi.toHomeomorph b))) at hh
  rwa [hi.toHomeomorph.symm_apply_apply] at hh

namespace DoubleCone

variable {i : B → C} {j : B → D} {f : C → X} {g : D → X}
  {i' : B' → C'} {j' : B' → D'} {f' : C' → Y} {g' : D' → Y}

/-- A homeomorphism of bases extends to a homeomorphism of double cones. -/
theorem extend [CompactSpace B] [CompactSpace C] [CompactSpace D]
    [T2Space C] [T2Space D] [T2Space C'] [T2Space D'] [T2Space X] [T2Space Y]
    (h : DoubleCone i j f g) (h' : DoubleCone i' j' f' g') (e : B ≃ₜ B') :
    ∃ k : X ≃ₜ Y, ∀ b, k (f (i b)) = f' (i' (e b)) := by
  obtain ⟨u, hu⟩ := h.leftCone.extend_base h'.leftCone h.leftBase h'.leftBase e
  obtain ⟨v, hv⟩ := h.rightCone.extend_base h'.rightCone h.rightBase h'.rightBase e
  have cross (c d) : f c = g d ↔ f' (u c) = g' (v d) := by
    rw [h.overlap, h'.overlap]
    constructor
    · rintro ⟨b, rfl, rfl⟩
      exact ⟨e b, (hu b).symm, (hv b).symm⟩
    · rintro ⟨b, hc, hd⟩
      obtain ⟨b, rfl⟩ := e.surjective b
      exact ⟨b, u.injective ((hu b).trans hc), v.injective ((hv b).trans hd)⟩
  let F : C ⊕ D → X := Sum.elim f g
  let G : C ⊕ D → Y := Sum.elim (f' ∘ u) (g' ∘ v)
  have hf : Continuous F := continuous_sum_dom.mpr ⟨h.continuous_left, h.continuous_right⟩
  have hg : Continuous G := continuous_sum_dom.mpr
    ⟨h'.continuous_left.comp u.continuous, h'.continuous_right.comp v.continuous⟩
  have sf : Surjective F := by
    intro x
    rcases h.cover x with ⟨c, rfl⟩ | ⟨d, rfl⟩
    · exact ⟨.inl c, rfl⟩
    · exact ⟨.inr d, rfl⟩
  have sg : Surjective G := by
    intro y
    rcases h'.cover y with ⟨c, rfl⟩ | ⟨d, rfl⟩
    · exact ⟨.inl (u.symm c), congrArg f' (u.apply_symm_apply _)⟩
    · exact ⟨.inr (v.symm d), congrArg g' (v.apply_symm_apply _)⟩
  have heq (p q : C ⊕ D) : F p = F q ↔ G p = G q := by
    rcases p with c | d <;> rcases q with c' | d'
    · exact h.injective_left.eq_iff.trans ((h'.injective_left.comp u.injective).eq_iff.symm)
    · exact cross c d'
    · exact eq_comm.trans ((cross c' d).trans eq_comm)
    · exact h.injective_right.eq_iff.trans ((h'.injective_right.comp v.injective).eq_iff.symm)
  obtain ⟨k, hk⟩ := homeomorph_of_parameters F G hf hg sf sg heq
  exact ⟨k, fun b ↦ (hk (.inl (i b))).trans (congrArg f' (hu b))⟩

end DoubleCone

end TopologyByExample.PL
