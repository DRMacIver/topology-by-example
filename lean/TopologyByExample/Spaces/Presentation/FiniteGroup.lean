/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.LeafBundle001
import TopologyByExample.Spaces.Presentation.FiveAlgebra
import TopologyByExample.Spaces.Presentation.FiveCone

/-!
# The fundamental group of the acyclic five-sheet presentation complex

The target bouquet surjects on fundamental groups. Its petal loops
map to the two generators, which lie in a finite subgroup by the attaching
relations. Factoring through this subgroup proves finiteness at the common
vertex. Changing basepoint gives finiteness everywhere.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.FivePresentation

open Presentation Presentation.Five Presentation.MapCone

/-- If a homomorphism maps each petal loop into a subgroup, its whole image lies there. -/
private theorem image_mem_of_petals {ι : Type} {G : Type} [Group G]
    (f : FundamentalGroup (Bouquet ι) Bouquet.center →* G) (H : Subgroup G)
    (h : ∀ j : ι, f (FundamentalGroup.fromPath (.mk (petalLoop j))) ∈ H)
    (y : FundamentalGroup (Bouquet ι) Bouquet.center) : f y ∈ H := by
  let g : ι → H := fun j ↦ ⟨f (FundamentalGroup.fromPath (.mk (petalLoop j))), h j⟩
  let p : FundamentalGroup (Bouquet ι) Bouquet.center →* H :=
    (FreeGroup.lift (fun j ↦ (g j)⁻¹)).comp Bouquet.fundamentalGroupMulEquiv.toMonoidHom
  have he : f = H.subtype.comp p := by
    apply ext_petals
    intro j
    change f _ = H.subtype (FreeGroup.lift (fun i ↦ (g i)⁻¹)
      (Bouquet.fundamentalGroupMulEquiv (FundamentalGroup.fromPath (.mk (petalLoop j)))))
    rw [petalLoop_generator, map_inv, FreeGroup.lift_apply_of, inv_inv]
    rfl
  rw [he]
  exact (p y).property

/-- The acyclic presentation complex with a five-sheeted cover has finite fundamental group. -/
theorem finiteFundamentalGroupSpace :
    FiniteFundamentalGroupSpace Space := by
  let x := gen false
  let t := x * (gen true)⁻¹
  have he : t⁻¹ * x = gen true := by unfold t; group
  have h : t ^ 5 = x ^ 2 := relations.2.symm
  have hc : (t⁻¹ * x) ^ 3 = x ^ 2 := by rw [he]; exact relations.1.symm
  let H := Subgroup.closure ({x, t} : Set _)
  have : Finite H := finite_pair x t h hc (tenth x t h hc)
  have hx : x ∈ H := Subgroup.subset_closure (Set.mem_insert _ _)
  have ht : t ∈ H := Subgroup.subset_closure (Set.mem_insert_of_mem _ rfl)
  have hgen : ∀ j, gen j ∈ H := by
    intro j
    cases j
    · exact hx
    · rw [← he]
      exact H.mul_mem (H.inv_mem ht) hx
  let f := FundamentalGroup.map
    (⟨incl attaching, continuous_incl attaching⟩ : C(Bouquet Bool, Space)) o
  have : Finite (FundamentalGroup Space (incl attaching o)) := by
    refine Finite.of_surjective H.subtype fun y ↦ ?_
    obtain ⟨a, rfl⟩ := incl_surjective attaching o y
    exact ⟨⟨f a, image_mem_of_petals f H hgen a⟩, rfl⟩
  exact ⟨fun y ↦ Finite.of_injective _
    (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected y (incl attaching o)).injective⟩

end TopologyByExample.FivePresentation
