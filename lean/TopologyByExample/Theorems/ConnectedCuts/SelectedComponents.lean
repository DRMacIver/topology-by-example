/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.PathLimits

/-!
# Finite selections of combinatorial components

If finitely many components have dense union, their closures cover the
space. A two-coloring continuous along all the selected pieces and their
limits is then continuous on the whole space. Infinitely many distinct
edge responses guarantee there is a selected edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {X I : Type*}

namespace Network

variable {d : Network X I}

variable [TopologicalSpace X] {R : Set X}

theorem closure_cover (hf : R.Finite) (hd : Dense (d.selected R)) (x : X) :
    ∃ r ∈ R, x ∈ closure (d.part r) := by
  have hc : IsClosed (⋃ r ∈ R, closure (d.part r)) := hf.isClosed_biUnion fun _ _ ↦
    isClosed_closure
  have hs : d.selected R ⊆ ⋃ r ∈ R, closure (d.part r) :=
    iUnion₂_mono fun _ _ ↦ subset_closure
  obtain ⟨r, hr, h⟩ := mem_iUnion₂.mp (closure_minimal hs hc (hd x))
  exact ⟨r, hr, h⟩

/-- Control of both colors on closures of selected pieces suffices. -/
theorem closed_of_selected (hf : R.Finite) (hd : Dense (d.selected R)) {A : Set X}
    (hp : ∀ r ∈ R, closure (d.part r ∩ A) ⊆ A)
    (hn : ∀ r ∈ R, closure (d.part r ∩ Aᶜ) ⊆ Aᶜ) : IsClosed A := by
  have he : A = ⋃ r ∈ R, closure (d.part r ∩ A) := by
    refine Subset.antisymm (fun x hx ↦ ?_) (iUnion₂_subset hp)
    obtain ⟨r, hr, h⟩ := closure_cover hf hd x
    have hu : d.part r = (d.part r ∩ A) ∪ (d.part r ∩ Aᶜ) := by
      rw [← inter_union_distrib_left, union_compl_self, inter_univ]
    rw [hu, closure_union] at h
    exact mem_iUnion₂.mpr ⟨r, hr, h.resolve_right fun hm ↦ hn r hr hm hx⟩
  rw [he]
  exact hf.isClosed_biUnion fun _ _ ↦ isClosed_closure

theorem Potentials.labels_nonempty [Infinite I] (p : d.Potentials)
    (hf : R.Finite) (hd : Dense (d.selected R)) : (d.labels R).Nonempty := by
  by_contra h
  have hs (x : X) (hx : x ∈ d.selected R) : p.path x = 0 := by
    ext a
    exact by_contra fun hn ↦ h ⟨a, p.path_selected hx hn⟩
  have hm : MapsTo p.v (d.selected R) (p.v '' R) := by
    intro x hx
    obtain ⟨r, hr, hl⟩ := mem_iUnion₂.mp hx
    have hr' : r ∈ d.selected R :=
      mem_iUnion₂.mpr ⟨r, hr, show d.Linked r r from .refl r⟩
    have he := congrArg reply ((hs r hr').trans (hs x hx).symm)
    rw [p.reply_path, p.reply_path, d.root_eq hl] at he
    exact ⟨r, hr, add_left_cancel he⟩
  have ht : ∀ x, p.v x ∈ p.v '' R := fun x ↦
    closure_minimal hm ((hf.image p.v).isClosed.preimage p.cont) (hd x)
  let g (i : I) := p.v (d.p i) + p.v (d.q i)
  have hi : Injective g := by
    intro i j he
    unfold g at he
    rw [p.edge, p.edge] at he
    exact d.inj (Finsupp.single_left_injective (one_ne_zero : (1 : Scalar) ≠ 0)
      (reply_injective he))
  exact (infinite_range_of_injective hi) (((hf.image p.v).add (hf.image p.v)).subset
    (range_subset_iff.mpr fun i ↦ ⟨_, ht (d.p i), _, ht (d.q i), rfl⟩))

end Network

end TopologyByExample.ConnectedCuts.Boolean
