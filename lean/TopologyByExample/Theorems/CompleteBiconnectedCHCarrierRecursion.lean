/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCHCarrierStage

/-!
# The transfinite carrier construction

The simultaneous stage theorem is iterated through the countable ordinals.
Its limit is a composant transversal containing every Cantor witness. Each
constructed graph curve meets the final carrier only in its prescribed trace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- The compatibility conditions imposed at one stage. -/
structure StageValid {ι : Type*} {D : Set carrier} (c : Coloring D) (δ : GoodTrace D)
    (old : ι → StagePair D) (out : StagePair D) : Prop where
  /-- The new Cantor avoids the deleted core points. -/
  avoids_deleted : Disjoint out.cantor.points c.deleted
  /-- The new Cantor detects the requested coloring. -/
  witness : ColorWitness c out.cantor.points
  /-- New noncore points avoid all previously occupied composants. -/
  avoids_composants : ∀ i, out.cantor.points ∩ saturation (old i).cantor.points ⊆ D
  /-- New noncore points avoid all previous curves. -/
  avoids_curves : ∀ i, out.cantor.points ∩
    ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (old i).curve.curve) ⊆ D
  /-- The new curve has the required trace on the new Cantor. -/
  trace_self : out.curve.curve ∩ ((Subtype.val : carrier → ℝ × ℝ) '' out.cantor.points) ⊆
    (Subtype.val : carrier → ℝ × ℝ) '' δ.val
  /-- The new curve has the required trace on previous Cantors. -/
  trace_old : ∀ i, out.curve.curve ∩ ((Subtype.val : carrier → ℝ × ℝ) '' (old i).cantor.points) ⊆
    (Subtype.val : carrier → ℝ × ℝ) '' δ.val
  /-- No unwanted core point lies on the curve. -/
  avoids_core : Disjoint out.curve.curve ((Subtype.val : carrier → ℝ × ℝ) '' (D \ δ.val))

/-- The valid next stage exists for any countable history. -/
theorem exists_valid_stage {ι : Type*} [Countable ι] (D : Core) (c : Coloring D.points)
    (δ : GoodTrace D.points) (old : ι → StagePair D.points) :
    ∃ out, StageValid c δ old out := by
  obtain ⟨out, h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ := exists_stage D c δ old
  exact ⟨out, h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩

/-- A valid stage exists after all predecessors of any countable ordinal. -/
theorem exists_ordinal_stage (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (a : OmegaOne)
    (old : ∀ b, b < a → StagePair D.points) :
    ∃ out, StageValid (colors a) (traces a) (fun b : Iio a ↦ old b.val b.property) out := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact exists_valid_stage D (colors a) (traces a) _

/-- The actual transfinite sequence of Cantor pieces and curves. -/
def stages (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) : OmegaOne → StagePair D.points :=
  wellFounded_lt.fix fun a old ↦ (exists_ordinal_stage D colors traces a old).choose

/-- Every constructed stage satisfies its compatibility conditions. -/
theorem stages_spec (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (a : OmegaOne) :
    StageValid (colors a) (traces a)
      (fun b : Iio a ↦ stages D colors traces b.val) (stages D colors traces a) := by
  rw [stages, WellFounded.fix_eq]
  exact (exists_ordinal_stage D colors traces a (fun b _ ↦ stages D colors traces b)).choose_spec

/-- The planar carrier built by the recursion. -/
def carrierSet (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) : Set carrier :=
  D.points ∪ ⋃ a, (stages D colors traces a).cantor.points

/-- The final carrier is dense in the ambient continuum. -/
theorem dense_carrierSet (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) : Dense (carrierSet D colors traces) :=
  D.dense.mono subset_union_left

/-- Every Cantor piece is contained in the final carrier. -/
theorem stage_subset_carrierSet (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (a : OmegaOne) :
    (stages D colors traces a).cantor.points ⊆ carrierSet D colors traces :=
  fun _ hx ↦ Or.inr (mem_iUnion.mpr ⟨a, hx⟩)

/-- A later and an earlier Cantor remain jointly independent with the core. -/
theorem independent_pair (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) {a b : OmegaOne} (hab : a < b) :
    ComposantIndependent
      ((D.points ∪ (stages D colors traces a).cantor.points) ∪
        (stages D colors traces b).cantor.points) := by
  apply (stages D colors traces a).cantor.independent.union_of_saturation
    ((stages D colors traces b).cantor.independent.mono subset_union_right)
  intro x hx
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx.2
  rcases hy with hy | hy
  · left
    have he := (stages D colors traces b).cantor.independent y (Or.inl hy) x
      (Or.inr hx.1) hxy
    exact he ▸ hy
  · left
    exact (stages_spec D colors traces b).avoids_composants ⟨a, hab⟩
      ⟨hx.1, mem_iUnion₂.mpr ⟨y, hy, hxy⟩⟩

/-- The entire final carrier meets each composant at most once. -/
theorem independent_carrierSet (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) :
    ComposantIndependent (carrierSet D colors traces) := by
  intro x hx y hy hxy
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact D.independent x hx y hy hxy
  · obtain ⟨b, hb⟩ := mem_iUnion.mp hy
    exact (stages D colors traces b).cantor.independent x (Or.inl hx) y (Or.inr hb) hxy
  · obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    exact (stages D colors traces a).cantor.independent x (Or.inr ha) y (Or.inl hy) hxy
  · obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    obtain ⟨b, hb⟩ := mem_iUnion.mp hy
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact independent_pair D colors traces hab x (Or.inl (Or.inr ha)) y (Or.inr hb) hxy
    · exact (stages D colors traces a).cantor.independent x (Or.inr ha) y (Or.inr hb) hxy
    · exact independent_pair D colors traces hba x (Or.inr ha) y (Or.inl (Or.inr hb)) hxy

/-- Every constructed curve meets the core only in its prescribed trace subset. -/
theorem core_mem_of_mem_curve (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (a : OmegaOne) {p : carrier}
    (hpD : p ∈ D.points) (hpJ : p.val ∈ (stages D colors traces a).curve.curve) :
    p ∈ (traces a).val := by
  by_contra hp
  exact (stages_spec D colors traces a).avoids_core.notMem_of_mem_left hpJ
    (mem_image_of_mem _ ⟨hpD, hp⟩)

/-- Every constructed curve meets the final carrier only in its prescribed trace subset. -/
theorem carrier_mem_of_mem_curve (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (a : OmegaOne) {p : carrier}
    (hpM : p ∈ carrierSet D colors traces)
    (hpJ : p.val ∈ (stages D colors traces a).curve.curve) : p ∈ (traces a).val := by
  rcases hpM with hpD | hpM
  · exact core_mem_of_mem_curve D colors traces a hpD hpJ
  · obtain ⟨b, hb⟩ := mem_iUnion.mp hpM
    rcases lt_trichotomy b a with hba | rfl | hab
    · obtain ⟨q, hq, he⟩ := (stages_spec D colors traces a).trace_old ⟨b, hba⟩
        ⟨hpJ, mem_image_of_mem _ hb⟩
      exact Subtype.val_injective he ▸ hq
    · obtain ⟨q, hq, he⟩ := (stages_spec D colors traces b).trace_self
        ⟨hpJ, mem_image_of_mem _ hb⟩
      exact Subtype.val_injective he ▸ hq
    · exact core_mem_of_mem_curve D colors traces a
        ((stages_spec D colors traces b).avoids_curves ⟨a, hab⟩ ⟨hb, hpJ⟩) hpJ

end TopologyByExample.Conj5Carrier
