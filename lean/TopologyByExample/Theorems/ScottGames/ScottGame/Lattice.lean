/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Stable

/-!
# The locally compact complete lattice in the Luzin model

One cell of the grid suffices. Arbitrary joins are taken by taking
the supremum of the heights and intersecting supports. No extra
rank tags are needed for this example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.SequentialScott.Tokens

namespace TopologyByExample.ScottGame.Columns

open SetTheory

/-- One fixed cell supplies all the support bounds for the lattice. -/
def cell : Cell := (1, 0)

/-- Use a fixed row of the sparse grid for the height conditions. -/
def masked (sp : Sparse OmegaOne) : System where
  allow s := (@Luzin.grid sp).wide s cell
  restrict := by
    let := sp
    intro s t D E h he h'
    obtain ⟨g, hg, hi⟩ := (show Luzin.grid.wide s cell E from
      h.eq_or_lt.elim (fun e ↦ e.symm ▸ h') fun hl ↦ Luzin.grid.widen (Luzin.grid.lower hl h'))
    exact ⟨g, hg, fun a ha ↦ hi a (he ha)⟩
  one s a := (@Luzin.grid sp).one s cell a
  small := fun {_ _} h ↦ @Luzin.thin sp _ _ _ h
  tails := by
    let := sp
    intro s t h hs ι f E hE _
    let p := fun i ↦ (Prod.mk cell) '' E i
    have he (i a) : (cell, a) ∈ p i ↔ a ∈ E i := by simp [p]
    have hh (i) : Above (p i) s := by
      rintro _ ⟨a, _, rfl⟩
      exact hs
    have hr (i c) : Luzin.grid.narrow s c (row (p i) c) := by
      by_cases hc : c = cell
      · subst c
        rw [show row (p i) cell = E i by ext a; exact he i a]
        exact Luzin.grid.lower h (hE i)
      rw [show row (p i) c = ∅ by
        apply eq_empty_iff_forall_notMem.mpr
        rintro a ⟨b, _, he⟩
        exact hc (congrArg Prod.fst he).symm]
      exact Luzin.grid.zero _ _
    obtain ⟨e, B, _, _, hb, ha, he', hi⟩ :=
      Luzin.grid.select f p hh hr (fun _ _ ↦ True) (fun _ ↦ Eventually.of_forall fun _ ↦ trivial)
    refine ⟨e, fun n ↦ row (B n) cell, fun n ↦ hb n cell,
      fun _ _ hm _ hx ↦ ha hm hx, fun n a hx ↦ he' n ((he _ a).mpr hx), fun a ↦ ?_⟩
    change (∀ n, (cell, a) ∈ B n) ↔ _
    rw [hi]
    simp only [limSet, mem_ofPred_eq, he]

instance (sp : Sparse OmegaOne) : Free (masked sp) := ⟨fun _ _ ↦ rfl⟩

theorem masked_stable (sp : Sparse OmegaOne) : Stable (masked sp) := by
  intro s ι f E h
  let := sp
  exact Rows.limit (w := Luzin.demand) (r := He.u s) (c := cell) f E h

/-- Under a Luzin set first countability fails even for the
locally compact Scott topology of a complete lattice. -/
theorem lattice_example (hl : ExistsLuzinSet) :
    ∃ (Y : Type) (_ : CompleteLattice Y) (_ : TopologicalSpace Y), IsScott Y univ ∧
      DSpace Y ∧ ScottTopologySpace Y ∧ SoberSpace Y ∧ CompactSpace Y ∧ CoherentSpace Y ∧
      LocallyCompactSpace Y ∧ BaireSpace Y ∧ WSpace Y ∧ ¬FirstCountableTopology Y ∧
      ¬TDSpace Y ∧ ¬PrespectralSpace Y :=
  ⟨X (masked (sparseOmega hl)), inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, inferInstance, local_compact (masked_stable _),
    inferInstance, inferInstance, not_first _, not_td _, not_prespectral _⟩

end TopologyByExample.ScottGame.Columns
