/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# A real line with local translation coordinates

Take a real line over each point of a space. On each open set of a
cover choose a new origin, requiring only that the change of origin is
continuous on overlaps. The resulting space is locally a product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

/-- A point and a label in the line above it. The topology will depend
on the choice of translations. -/
structure Total (X : Type*) where
  /-- The projection to the base. -/
  base : X
  /-- The label on the fibre before changing coordinates. -/
  label : ℝ

/-- Translation data for local real coordinates. -/
structure Bundle (X ι : Type*) [TopologicalSpace X] where
  /-- An open cover of the base. -/
  U : ι → Set X
  isOpen : ∀ i, IsOpen (U i)
  cover : ∀ x, ∃ i, x ∈ U i
  /-- The value added to each label. -/
  shift : ι → X → ℝ
  change : ∀ i j, ContinuousOn (shift i - shift j) (U i ∩ U j)

namespace Bundle

variable {X ι : Type*} [TopologicalSpace X] (b : Bundle X ι)

/-- The domain of a lifted chart. -/
def over (i : ι) : Set (Total X) := Total.base ⁻¹' b.U i

/-- The real coordinate on the lifted chart. -/
def coord (i : ι) (p : Total X) := p.label + b.shift i p.base

/-- The parametrization using the translated coordinate. -/
def read (i : ι) (q : b.U i × ℝ) : Total X := ⟨q.1.val, q.2 - b.shift i q.1⟩

/-- The final topology of the chart parametrizations. -/
@[instance_reducible] def space : TopologicalSpace (Total X) :=
  ⨆ i, TopologicalSpace.coinduced (b.read i) inferInstance

variable [t : TopologicalSpace (Total X)] (h : t = b.space)

include h

theorem open_iff (V : Set (Total X)) :
    IsOpen V ↔ ∀ i, IsOpen (b.read i ⁻¹' V) := by
  subst t
  simp only [isOpen_iSup_iff, isOpen_coinduced]

theorem continuous_read (i : ι) : Continuous (b.read i) :=
  continuous_def.mpr fun V hV ↦ (b.open_iff h V).mp hV i

theorem continuous_base : Continuous (Total.base : Total X → X) := by
  subst t
  apply continuous_iSup_dom.mpr
  exact fun i ↦ continuous_coinduced_dom.mpr (continuous_subtypeVal.comp continuous_fst)

theorem open_over (i : ι) : IsOpen (b.over i) :=
  (b.isOpen i).preimage (b.continuous_base h)

theorem continuous_coord (i : ι) : ContinuousOn (b.coord i) (b.over i) := by
  apply (continuousOn_open_iff (b.open_over h i)).mpr
  intro V hV
  apply (b.open_iff h _).mpr
  intro j
  let p (z : b.U j × ℝ) := z.1.val
  have hp : Continuous p := continuous_subtypeVal.comp continuous_fst
  have hch : ContinuousOn ((b.shift i - b.shift j) ∘ p) (p ⁻¹' b.U i) :=
    (b.change i j).comp hp.continuousOn fun z hz ↦ ⟨hz, z.1.property⟩
  have he : b.coord i ∘ b.read j = Prod.snd + (b.shift i - b.shift j) ∘ p := by
    funext z
    exact (sub_add_eq_add_sub _ _ _).trans (add_sub_assoc _ _ _)
  rw [preimage_inter, ← preimage_comp, he]
  exact (continuousOn_open_iff ((b.isOpen i).preimage hp)).mp
    (continuous_snd.continuousOn.add hch) V hV

/-- The lifted chart is a product, with its ordinary product topology. -/
def trivialize (i : ι) : b.over i ≃ₜ b.U i × ℝ where
  toFun p := (⟨p.val.base, p.property⟩, b.coord i p)
  invFun q := ⟨b.read i q, q.1.property⟩
  left_inv p := by
    obtain ⟨⟨x, r⟩, hx⟩ := p
    exact Subtype.ext (congrArg (Total.mk x) (add_sub_cancel_right r _))
  right_inv q := Prod.ext rfl (sub_add_cancel _ _)
  continuous_toFun :=
    (((b.continuous_base h).comp continuous_subtypeVal).subtype_mk _).prodMk
      (b.continuous_coord h i).domRestrict
  continuous_invFun := (b.continuous_read h i).subtype_mk _

end Bundle

end TopologyByExample.ChartDiagonal
