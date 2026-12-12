/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgePair

/-!
# From linked traces to shared marked points

Suppose the traces of good subspaces on a countable dispersion set
intersect pairwise. Suppose also that inside each good subspace one can
pass to another whose trace lies on one side of any prescribed partition.
The sets containing traces then form a free ultrafilter. After at most
one deletion, even arbitrary nondegenerate connected subsets have large
traces. This is the normalization step of the finite packing argument
in the connectedness study.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5Restoration

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]
  {Y D : Set X}

private theorem trace_ultrafilter (hg : Good Y) (hc : D.Countable)
    (ht : IsTotallyDisconnected (Y \ D))
    (link : ∀ A B : Set X, A ⊆ Y → B ⊆ Y → Good A → Good B → (A ∩ B ∩ D).Nonempty)
    (split : ∀ Z : Set X, Z ⊆ Y → Good Z → ∀ P : Set X, ∃ A : Set X,
      A ⊆ Z ∧ Good A ∧ (A ∩ D ⊆ P ∨ Disjoint (A ∩ D) P)) :
    ∃ U : Ultrafilter ↥(D ∩ Y), (U : Filter ↥(D ∩ Y)) ≤ Filter.cofinite ∧
      ∀ P : Set ↥(D ∩ Y), P ∈ U ↔ ¬Conj5Restoration.Small (restore Y (D ∩ Y) P) := by
  let T := D ∩ Y
  let large (P : Set T) := ∃ Z : Set X, Z ⊆ Y ∧ Good Z ∧ Z ∩ D ⊆ Subtype.val '' P
  have both {P Q : Set T} (hp : large P) (hq : large Q) : large (P ∩ Q) := by
    obtain ⟨A, ha, hga, hap⟩ := hp
    obtain ⟨B, hb, hgb, hbq⟩ := hq
    obtain ⟨Z, hz, hgz, hh | hh⟩ := split A ha hga (Subtype.val '' Q)
    · refine ⟨Z, hz.trans ha, hgz, ?_⟩
      rw [image_inter Subtype.val_injective]
      exact subset_inter (fun _ hx ↦ hap ⟨hz hx.1, hx.2⟩) hh
    · obtain ⟨x, ⟨hx, hx'⟩, hxd⟩ := link Z B (hz.trans ha) hb hgz hgb
      exact (disjoint_left.mp hh ⟨hx, hxd⟩ (hbq ⟨hx', hxd⟩)).elim
  let L : Filter T :=
    { sets := {P | large P}
      univ_sets := ⟨Y, Subset.rfl, hg, fun x hx ↦
        ⟨⟨x, hx.2, hx.1⟩, mem_univ _, rfl⟩⟩
      sets_of_superset := fun ⟨Z, hz, hgz, hv⟩ h ↦ ⟨Z, hz, hgz, hv.trans (image_mono h)⟩
      inter_sets := both }
  have empty : ¬ large ∅ := by
    rintro ⟨Z, hz, hgz, hv⟩
    obtain ⟨x, ⟨hx, _⟩, hd⟩ := link Z Z hz hz hgz hgz
    simpa using hv ⟨hx, hd⟩
  have decide (P : Set T) : Pᶜ ∉ L ↔ P ∈ L := by
    change ¬ large Pᶜ ↔ large P
    constructor
    · intro hn
      obtain ⟨Z, hz, hgz, hh | hh⟩ := split Y Subset.rfl hg (Subtype.val '' P)
      · exact ⟨Z, hz, hgz, hh⟩
      · apply False.elim
        apply hn
        refine ⟨Z, hz, hgz, fun x hx ↦ ⟨⟨x, hx.2, hz hx.1⟩, ?_, rfl⟩⟩
        exact fun h ↦ disjoint_left.mp hh hx ⟨_, h, rfl⟩
    · intro hp hn
      apply empty
      simpa only [inter_compl_self] using both hp hn
  let U := Ultrafilter.ofComplNotMemIff L decide
  have hU (P : Set T) : P ∈ U ↔ ¬Conj5Restoration.Small (restore Y T P) := by
    change large P ↔ _
    constructor
    · rintro ⟨Z, hz, hgz, hv⟩ hs
      apply hgz.2.2
      apply hs.mono
      intro x hx
      by_cases hd : x ∈ D
      · exact Or.inr (hv ⟨hx, hd⟩)
      exact Or.inl ⟨hz hx, fun h ↦ hd h.1⟩
    · intro hs
      obtain ⟨Z, hz, hgz⟩ := exists_good_component
        (isGδ_restore hg.1 (hc.mono inter_subset_left) inter_subset_right P) hs
      have hy := hz.trans (restore_subset inter_subset_right P)
      exact ⟨Z, hy, hgz, fun _ hx ↦
        (hz hx.1).resolve_left fun h ↦ h.2 ⟨hx.2, hy hx.1⟩⟩
  refine ⟨U, ?_, hU⟩
  apply Filter.le_cofinite_iff_compl_singleton_mem.mpr
  intro d
  apply Ultrafilter.compl_mem_iff_notMem.mpr
  intro hd
  apply (hU _).mp hd
  exact small_restore_of_finite (Y := Y) (D := D ∩ Y)
    (totallyDisconnected_mono ht fun _ hx ↦ ⟨hx.1, fun h ↦ hx.2 ⟨h, hx.1⟩⟩)
    (finite_singleton d)

/-- Pairwise intersection and the ability to refine traces across every partition
give a good subspace in which any two nondegenerate connected subsets share at
least two points of the marked set. -/
theorem shared_of_linked (hg : Good Y) (hc : D.Countable) (ht : IsTotallyDisconnected (Y \ D))
    (link : ∀ A B : Set X, A ⊆ Y → B ⊆ Y → Good A → Good B → (A ∩ B ∩ D).Nonempty)
    (split : ∀ Z : Set X, Z ⊆ Y → Good Z → ∀ P : Set X, ∃ A : Set X,
      A ⊆ Z ∧ Good A ∧ (A ∩ D ⊆ P ∨ Disjoint (A ∩ D) P)) :
    ∃ C : Set X, C ⊆ Y ∧ Good C ∧ Shared (Subtype.val ⁻¹' D : Set C) := by
  obtain ⟨U, hfree, hu⟩ := trace_ultrafilter hg hc ht link split
  obtain ⟨F, _, hf, hsmall⟩ := exists_common_dispersion_deletion inter_subset_right U hu
  let C := Y \ F
  let f : C → X := Subtype.val
  have large {M : Set C} (hm : IsPreconnected M) (hn : M.Nontrivial) :
      (Subtype.val ⁻¹' (f '' M) : Set ↥(D ∩ Y)) ∈ U := by
    apply (hu _).mpr
    intro hs
    apply (hn.image Subtype.val_injective).not_subsingleton
    apply hsmall _ hs (f '' M) _ (hm.image f continuous_subtypeVal.continuousOn)
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨?_, x.property.2⟩
    by_cases hd : x.val ∈ D ∩ Y
    · exact Or.inr ⟨⟨x.val, hd⟩, ⟨x, hx, rfl⟩, rfl⟩
    exact Or.inl ⟨x.property.1, hd⟩
  refine ⟨C, sdiff_subset, hg.diff_finite hf.finite, ?_⟩
  intro M N hm hmn hn hnn
  have hi := infinite_of_mem_free hfree (Filter.inter_mem (large hm hmn) (large hn hnn))
  rw [← preimage_inter, ← image_inter (show Function.Injective f from Subtype.val_injective)] at hi
  obtain ⟨a, ⟨x, hx, hxa⟩, b, ⟨y, hy, hyb⟩, hab⟩ := hi.nontrivial
  refine ⟨x, ⟨hx, ?_⟩, y, ⟨hy, ?_⟩, fun e ↦ hab (Subtype.ext ?_)⟩
  · change f x ∈ D
    exact hxa.symm ▸ a.property.1
  · change f y ∈ D
    exact hyb.symm ▸ b.property.1
  · exact hxa.symm.trans ((congrArg f e).trans hyb)

end TopologyByExample.Conj5Bridge
