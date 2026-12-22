/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.CountableActionsSplit
import all TopologyByExample.Theorems.CountableActionsSplit
public import TopologyByExample.Theorems.CountableActionsProduct
import all TopologyByExample.Theorems.CountableActionsProduct

/-!
# Products with a hyperconnected P-space

Let `X` be a hyperconnected T₀ P-space and `Y` a connected separable Hausdorff space. A
homeomorphism of `X × Y` permutes the copies of `X`. Countable unions of closed subsets of `X`
are closed, so near a given parameter the images of a point under countably many of the actions
on `X` specialize to its image under the action at that parameter. Applying this to the inverse
as well shows that the action is locally constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Along a map into a P-space, all but a closed set of parameters missing `b` have the property
that the values at the parameters in a countable set specialize to the value at `b`. -/
theorem exists_isOpen_forall_specializes [PSpace X] {h : Y → X} (hc : Continuous h)
    {D : Set Y} (hD : D.Countable) (b : Y) :
    ∃ V : Set Y, IsOpen V ∧ b ∈ V ∧ ∀ d ∈ D ∩ V, h d ⤳ h b := by
  classical
  have := hD.to_subtype
  let s (d : D) : Set X := if h d ⤳ h b then univ else (closure {h d})ᶜ
  have hs (d : D) : IsOpen (s d) := by
    dsimp only [s]
    split_ifs
    · exact isOpen_univ
    · exact (isClosed_closure (s := {h d})).isOpen_compl
  refine ⟨h ⁻¹' ⋂ d, s d, (PSpace.isOpen_iInter s hs).preimage hc, ?_, ?_⟩
  · refine mem_iInter.mpr fun d ↦ ?_
    dsimp only [s]
    split_ifs with hd
    · trivial
    · exact fun hb ↦ hd (specializes_iff_mem_closure.mpr hb)
  · rintro d ⟨hd, hV⟩
    by_contra hn
    have h := mem_iInter.mp hV ⟨d, hd⟩
    simp only [s, ite_eq_right hn] at h
    exact h (subset_closure rfl)

namespace HyperconnectedProduct

variable [PreirreducibleSpace X] [T2Space Y] [Nonempty X] [Nonempty Y] [T0Space X] [PSpace X]
  [PreconnectedSpace Y] [SeparableSpace Y]

/-- Every homeomorphism of the product of a hyperconnected T₀ P-space with a connected separable
Hausdorff space acts separately on the two coordinates. -/
theorem splits_of_pSpace (e : X × Y ≃ₜ X × Y) :
    ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), e = f.prodCongr g := by
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  obtain ⟨D, hD, hDd⟩ := exists_countable_dense Y
  let g := second e a
  have hsymm (y : Y) (x : X) : (first e a y).symm x = (e.symm (x, g y)).1 := rfl
  have near (x : X) (c : Y) :
      ∃ V : Set Y, IsOpen V ∧ c ∈ V ∧ ∀ d ∈ D ∩ V, first e a d x = first e a c x := by
    have h₁ : Continuous fun y ↦ first e a y x :=
      continuous_fst.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
    have h₂ : Continuous fun y ↦ (first e a y).symm (first e a c x) :=
      continuous_fst.comp (e.symm.continuous.comp (continuous_const.prodMk g.continuous))
    obtain ⟨V, hV, hcV, hs⟩ := exists_isOpen_forall_specializes h₁ hD c
    obtain ⟨W, hW, hcW, ht⟩ := exists_isOpen_forall_specializes h₂ hD c
    refine ⟨V ∩ W, hV.inter hW, ⟨hcV, hcW⟩, fun d hd ↦ ?_⟩
    refine (hs d ⟨hd.1, hd.2.1⟩).antisymm ?_ |>.eq
    have h := (ht d ⟨hd.1, hd.2.2⟩).map (first e a d).continuous
    simpa using h
  have hconst (x : X) (y : Y) : first e a y x = first e a b x := by
    refine IsLocallyConstant.apply_eq_of_preconnectedSpace
      (f := fun y ↦ first e a y x) ((IsLocallyConstant.iff_exists_open _).mpr fun c ↦ ?_) y b
    obtain ⟨V, hV, hcV, hs⟩ := near x c
    refine ⟨V, hV, hcV, fun z hz ↦ ?_⟩
    obtain ⟨W, hW, hzW, ht⟩ := near x z
    obtain ⟨d, hd, hdD⟩ := hDd.inter_open_nonempty (V ∩ W) (hV.inter hW) ⟨z, hz, hzW⟩
    exact (ht d ⟨hdD, hd.2⟩).symm.trans (hs d ⟨hdD, hd.1⟩)
  refine ⟨first e a b, g, Homeomorph.ext ?_⟩
  rintro ⟨x, y⟩
  exact Prod.ext (hconst x y) (snd_eq e x a y)

end HyperconnectedProduct

namespace SplitProduct

variable [Nonempty X] [Nonempty Y]

/-- Common assumptions for products with a hyperconnected P-space. -/
abbrev PSpaceCase (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (P : Prop) : Prop :=
  PreirreducibleSpace X → T0Space X → PSpace X → T2Space Y → PreconnectedSpace Y →
    SeparableSpace Y → P

/-- Homeomorphism groups and orbit properties of products with a hyperconnected T₀ P-space factor
and a connected separable Hausdorff factor. -/
theorem pSpace : Laws X Y (PSpaceCase X Y) :=
  laws _ fun _ h _ _ _ _ _ _ ↦
    h inferInstance inferInstance HyperconnectedProduct.splits_of_pSpace

end SplitProduct

end TopologyByExample.HomeoGroups
