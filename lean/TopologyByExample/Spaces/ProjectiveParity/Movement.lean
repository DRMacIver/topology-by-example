/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.Basic
public import TopologyByExample.Spaces.ProjectiveParity.Cube
public import TopologyByExample.Spaces.ProjectiveParity.MixedMaps
public import TopologyByExample.Theorems.ProjectiveFree.Selfmaps

/-!
# Continuous maps from subspaces of the sum

Separate the graph of a map into its nine pieces according
to source and target. Off-diagonal pieces have countable
range. On each diagonal piece only the moved points need be
considered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

/-- For a map between two summands, the images of the moved
points as viewed in the sum form a countable set. -/
theorem moved_between {i j : Fin 3} {S : Set (P.X i)} {g : S → P.X j} (hg : Continuous g) :
    (g '' {x : S | P.incl j (g x) ≠ P.incl i x.val}).Countable := by
  by_cases h : i = j
  · subst j
    have ht : ReflectsPairs (P.part i).tree := reflects_pairs (encoding i) P.free
    refine (countable_moved_image ht hg).mono (image_mono ?_)
    exact fun _ hx e ↦ hx (congrArg (P.incl i) e)
  exact (P.mixed_maps h hg).mono (image_subset_range _ _)

/-- For any subspace of the sum, a continuous map to the whole
space has countable image on the points it moves. -/
theorem moved {S : Set P.SumSpace} {g : S → P.SumSpace} (hg : Continuous g) :
    (g '' {x : S | g x ≠ x.val}).Countable := by
  let T (i : Fin 3) := P.incl i ⁻¹' S
  let e (i : Fin 3) (x : T i) : S := ⟨P.incl i x.val,x.property⟩
  have he (i) : Continuous (e i) :=
    ((P.open_incl i).continuous.comp continuous_subtypeVal).subtype_mk _
  let f (i j : Fin 3) := P.retract j ∘ g ∘ e i
  have hf (i j) : Continuous (f i j) :=
    (P.continuous_retract j).comp (hg.comp (he i))
  have hc (i j) := (P.moved_between (hf i j)).image (P.incl j)
  refine (countable_iUnion fun i ↦ countable_iUnion (hc i)).mono ?_
  rintro _ ⟨⟨⟨i,x⟩,hx⟩,hne,rfl⟩
  let z : T i := ⟨x,hx⟩
  let j := (g (e i z)).1
  have hj : P.incl j (f i j z) = g (e i z) := by
    change P.incl (g (e i z)).1 (P.retract (g (e i z)).1 (g (e i z))) = _
    generalize g (e i z) = y
    obtain ⟨k,w⟩ := y
    rw [P.retract_mk]
    rfl
  exact mem_iUnion₂.mpr ⟨i,j,f i j z,⟨z,fun h ↦ hne (hj.symm.trans h),rfl⟩,hj⟩

/-- Each crowded subspace of the sum is rigid. -/
theorem rigid_subspace (S : Set P.SumSpace) (h : ∀ x : S, ¬ IsOpen {x}) : RigidSpace S := by
  refine ⟨fun e ↦ Homeomorph.ext fun x ↦ Subtype.ext ?_⟩
  let f : S → P.SumSpace := Subtype.val ∘ e
  have hf : Continuous f := continuous_subtypeVal.comp e.continuous
  have hi : Injective f := Subtype.val_injective.comp e.injective
  change f x = x.val
  by_contra hn
  let M := {y : S | f y ≠ y.val}
  have ho : IsOpen M := isOpen_ne_fun hf continuous_subtypeVal
  have hc : M.Countable := ((P.moved hf).preimage hi).mono (fun _ hy ↦ mem_image_of_mem f hy)
  have he : {x} = M ∩ (Subtype.val ⁻¹' (Subtype.val '' (M \ {x})))ᶜ := by
    ext y
    rw [preimage_image_eq _ Subtype.val_injective]
    simp [M]
    grind
  exact h x (he ▸ ho.inter ((P.countable_closed.out _ ((hc.mono sdiff_subset).image _)).preimage
    continuous_subtypeVal).isOpen_compl)

end Family

end TopologyByExample.ProjectiveParity
