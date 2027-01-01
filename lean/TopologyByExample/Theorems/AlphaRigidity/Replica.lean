/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Weights
public import TopologyByExample.Theorems.AlphaRigidity.Kernel

/-!
# Open projections and closed sections of labelled compactifications

The projection after making finite copies is also open. In the presence
of Cantor labels, each representative choice includes the original space
as a closed subspace preserving both nonempty derivatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha.Copies

open PsiPartitions PsiSpace

variable {I : Type} (q : Copies) (A : Data I)

/-- Images of open sets are open on the punctures. Every missing trace
point in the image must have a missing preimage in the expanded trace. -/
theorem open_puncture : IsOpenMap (q.puncture A) := by
  intro U hu
  refine A.isOpen_iff.mpr fun i hi ↦ ?_
  obtain ⟨z, hz, he⟩ := hi
  rcases (q.expand A).cases_space z with ⟨n, rfl⟩ | ⟨j, rfl⟩
  · contradiction
  rw [puncture_tip] at he
  obtain rfl := A.injective_tip he
  refine (((q.expand A).isOpen_iff.mp hu j hz).image q.base).subset ?_
  rintro n ⟨hn, hn'⟩
  obtain ⟨m, rfl⟩ := q.surj n
  exact ⟨m, ⟨hn, fun hm ↦ hn' ⟨(q.expand A).pt m, hm, rfl⟩⟩, rfl⟩

/-- The projection is open at infinity too. -/
theorem open_projection : IsOpenMap (q.projection A) := by
  intro U hu
  have he : ((↑) : A.Space → OnePoint A.Space) ⁻¹' (q.projection A '' U) =
      q.puncture A '' (((↑) : (q.expand A).Space → _) ⁻¹' U) := by
    ext y
    constructor
    · rintro ⟨z, hz, he⟩
      cases z using OnePoint.rec with
      | infty => contradiction
      | coe z => exact ⟨z, hz, coe_injective he⟩
    rintro ⟨z, hz, rfl⟩
    exact ⟨↑z, hz, rfl⟩
  have ho : IsOpen (((↑) : A.Space → OnePoint A.Space) ⁻¹' (q.projection A '' U)) := by
    rw [he]
    exact q.open_puncture A _ (OnePoint.isOpen_def.mp hu).2
  refine OnePoint.isOpen_def.mpr ⟨?_, ho⟩
  rintro ⟨z, hz, he'⟩
  cases z using OnePoint.rec with
  | coe z => contradiction
  | infty =>
    have hk := ((OnePoint.isOpen_def.mp hu).1 hz).image (q.continuous_puncture A)
    apply hk.of_isClosed_subset ho.isClosed_compl
    intro y hy
    obtain ⟨p, hp⟩ : ∃ p, q.puncture A p = y := by
      obtain ⟨p, hp⟩ := q.surjective A ↑y
      cases p using OnePoint.rec with
      | infty => contradiction
      | coe p => exact ⟨p, coe_injective hp⟩
    exact ⟨p, fun h ↦ hy (he.symm ▸ ⟨p, h, hp⟩), hp⟩

/-- Pull back a labelled family, using the original label on every copy. -/
def replicate (L : Labelled) : Labelled where
  data := q.expand L.data
  label := L.label ∘ q.base
  limit x U ho hx := Fibres.finite_preimage q.finite (L.limit x U ho hx)

variable (L : Labelled)

/-- Any choice of representatives embeds the original labelled compactum
back into the new one. -/
def representatives {s : ℕ → ℕ} (hs : RightInverse s q.base) :
    Labelled.Inclusion L (q.replicate L) where
  send := ⟨s, hs.injective⟩
  trace x n := by
    change q.base (s n) ∈ L.data.trace x ↔ _
    rw [hs n]

/-- The chosen embedding is a section of the projection. -/
theorem rightInverse {s : ℕ → ℕ} (hs : RightInverse s q.base) :
    RightInverse (q.representatives L hs).map (q.projection L.data) := by
  intro z
  rcases L.cases_compactum z with rfl | ⟨x, rfl⟩ | ⟨n, rfl⟩
  · rfl
  · rw [Labelled.Inclusion.map_tip]
    exact congrArg OnePoint.some (q.puncture_tip L.data x)
  exact congrArg L.ground (hs n)

/-- The original compactum is a closed retract, preserving both the
first and the second derivative. -/
theorem section_over_derivative :
    ∃ f : L.compactum → (q.replicate L).compactum, IsClosedEmbedding f ∧
      RightInverse f (q.projection L.data) ∧ f '' cbDerivedSet univ = cbDerivedSet univ ∧
      f '' cbDerivedSetIter 2 univ = cbDerivedSetIter 2 univ := by
  obtain ⟨s, hs⟩ := q.surj.hasRightInverse
  let i := q.representatives L hs
  exact ⟨i.map, i.closedEmbedding, q.rightInverse L hs, i.image_first, i.image_second⟩

end TopologyByExample.Alpha.Copies
