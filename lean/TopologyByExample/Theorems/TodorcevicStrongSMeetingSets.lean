/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSOrdinalCodes
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# The convergent meeting sets in Todorčević's construction

An injective Baire-space code and any natural-function family define the
actual sets H(b) by the first-disagreement inequality. The injective ordinal
code makes the part outside every cylinder finite. Hence each H(b), together
with b, is compact in the ambient Baire space. The unbounded-family meeting
property is a separate theorem and is not assumed here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.TodorcevicStrongS

/-- The actual earlier points selected by the source's non-strict coding inequality. -/
def meetingSet (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) : Set OmegaOne :=
  {a | a < b ∧ ordinalCode b a ≤ g b (PiNat.firstDiff (u a) (u b))}

/-- Each meeting set is confined to the earlier countable ordinals. -/
theorem meetingSet_subset_Iio (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) :
    meetingSet u g b ⊆ Iio b := fun _ h ↦ h.1

/-- Each meeting set is countable. -/
theorem countable_meetingSet (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) :
    (meetingSet u g b).Countable :=
  (OmegaOne.countable_Iio b).mono (meetingSet_subset_Iio u g b)

/-- The selected set does not contain its target point. -/
theorem self_notMem_meetingSet (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) :
    b ∉ meetingSet u g b := fun h ↦ lt_irrefl b h.1

/-- Only finitely many selected points lie outside any prescribed target cylinder. -/
theorem finite_meetingSet_outside_cylinder (u g : OmegaOne → ℕ → ℕ)
    (hu : Function.Injective u) (b : OmegaOne) (n : ℕ) :
    {a | a ∈ meetingSet u g b ∧ u a ∉ PiNat.cylinder (u b) n}.Finite := by
  classical
  let M := (Finset.range n).sup (g b)
  apply Finite.of_injOn (f := ordinalCode b) (t := Iic M)
  · intro a ha
    have hab : u a ≠ u b := hu.ne ha.1.1.ne
    have hi : PiNat.firstDiff (u a) (u b) < n := by
      apply lt_of_not_ge
      intro hn
      exact ha.2 ((PiNat.mem_cylinder_iff_le_firstDiff hab n).2 hn)
    exact ha.1.2.trans (Finset.le_sup (f := g b) (Finset.mem_range.2 hi))
  · exact (ordinalCode_injOn b).mono fun _ h ↦ h.1.1
  · exact finite_Iic M

/-- The image of the meeting set converges cofinitely to the actual target code. -/
theorem tendsto_meetingSet (u g : OmegaOne → ℕ → ℕ) (hu : Function.Injective u)
    (b : OmegaOne) :
    Tendsto (fun a : meetingSet u g b ↦ u a.val) cofinite (𝓝 (u b)) := by
  apply tendsto_pi_nhds.mpr
  intro i
  apply tendsto_const_nhds.congr'
  have he : ∀ᶠ a : meetingSet u g b in cofinite, u a.val ∈ PiNat.cylinder (u b) (i + 1) := by
    apply mem_cofinite.mpr
    apply ((finite_meetingSet_outside_cylinder u g hu b (i + 1)).preimage
      Subtype.val_injective.injOn).subset
    intro a ha
    exact ⟨a.property, ha⟩
  filter_upwards [he] with a ha
  exact (ha i (Nat.lt_succ_self i)).symm

/-- Adjoining the target makes the meeting-set image compact in Baire space. -/
theorem isCompact_insert_meetingSet_image (u g : OmegaOne → ℕ → ℕ)
    (hu : Function.Injective u) (b : OmegaOne) :
    IsCompact (insert (u b) (u '' meetingSet u g b)) := by
  have h := (tendsto_meetingSet u g hu b).isCompact_insert_range_of_cofinite
  convert h using 1
  congr 1
  ext x
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ⟨⟨a, ha⟩, rfl⟩
  · rintro ⟨a, rfl⟩
    exact ⟨a.val, a.property, rfl⟩

end TopologyByExample.TodorcevicStrongS
