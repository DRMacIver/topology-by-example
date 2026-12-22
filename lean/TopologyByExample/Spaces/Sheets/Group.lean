/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Sheets.Base
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.Sheets.Action

/-!
# The compact-open homeomorphism group of the space of sheets

Each point evaluation is locally constant. Conversely, a family of homeomorphisms with
locally constant point evaluations is jointly continuous in the parameter and the point.
On a sheet, agreement at one point forces agreement everywhere on that sheet. At an old
point the inverse images of neighbourhoods under projection work for every parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.Sheets

open Space

variable {A : FibreChain.Data}

private theorem eq_of_proj (i : Label A) {z w : Space A}
    (hz : z ∈ range (copy i)) (hw : w ∈ range (copy i)) (h : p z = p w) : z = w := by
  obtain ⟨x, rfl⟩ := hz
  obtain ⟨y, rfl⟩ := hw
  exact congrArg (copy i) (Subtype.ext h)

private theorem whole_sheet (e g : Space A ≃ₜ Space A) (i : Label A) (x : dom i)
    (h : g (copy i x) = e (copy i x)) (z : Space A) (hz : z ∈ range (copy i)) :
    g z = e z := by
  obtain ⟨u, hu⟩ := map_copy g i x
  obtain ⟨v, hv⟩ := map_copy e i x
  have he : sheetPerm g i = sheetPerm e i := (copy.inj (hu.trans (h.trans hv.symm))).1
  obtain ⟨w, rfl⟩ := hz
  refine eq_of_proj _ ?_ (map_copy e i w) ((proj_map g _).trans (proj_map e _).symm)
  rw [← he]
  exact map_copy g i w

/-- Use the compact-open topology for the homeomorphisms of this space. -/
local instance compactOpenTopology : TopologicalSpace (Space A ≃ₜ Space A) :=
  compactOpenHomeoTopology (Space A)

private theorem agrees (e : Space A ≃ₜ Space A) (z : Space A) :
    ∀ᶠ g : Space A ≃ₜ Space A in 𝓝 e, g z = e z := by
  cases z with
  | old x => exact Eventually.of_forall fun g ↦ (map_old g x).trans (map_old e x).symm
  | copy i x =>
    have hev : Continuous (fun g : Space A ≃ₜ Space A ↦ g (copy i x)) :=
      (continuous_eval_const (F := C(Space A, Space A)) (copy i x)).comp
        (show Continuous (Homeomorph.toContinuousMap :
          (Space A ≃ₜ Space A) → C(Space A, Space A)) from continuous_induced_dom)
    have hn := (copyEmbedding (sheetPerm e i)).isOpen_range.mem_nhds (map_copy e i x)
    filter_upwards [hev.continuousAt.tendsto hn] with g hg
    exact eq_of_proj _ hg (map_copy e i x) ((proj_map g _).trans (proj_map e _).symm)

private theorem cont_of_agrees {Y : Type} [TopologicalSpace Y] {f : Y → (Space A ≃ₜ Space A)}
    (hf : ∀ y x, ∀ᶠ z in 𝓝 y, f z x = f y x) : Continuous f := by
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun a : Y × Space A ↦ f a.1 a.2)
  rw [continuous_def]
  intro U hu
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨y, z⟩ hz
  change f y z ∈ U at hz
  change ∀ᶠ b : Y × Space A in 𝓝 (y, z), f b.1 b.2 ∈ U
  cases z with
  | old x =>
    rw [map_old] at hz
    have hv : IsOpen (p ⁻¹' (old ⁻¹' U) : Set (Space A)) := hu.1.preimage (continuous_p A)
    have hm : (old x : Space A) ∈ p ⁻¹' (old ⁻¹' U) := hz
    filter_upwards [(continuous_snd.continuousAt (x := (y, old x))).tendsto (hv.mem_nhds hm)]
      with b hb
    apply hu.2.2
    rw [proj_map]
    exact hb
  | copy i x =>
    let z := copy i x
    have hc := (copyEmbedding i).isOpen_range.mem_nhds (mem_range_self x)
    have hm : f y ⁻¹' U ∈ 𝓝 z := (hu.preimage (f y).continuous).mem_nhds hz
    filter_upwards [(continuous_fst.continuousAt (x := (y, z))).tendsto (hf y z),
      (continuous_snd.continuousAt (x := (y, z))).tendsto (inter_mem hc hm)] with b hb hk
    rw [whole_sheet (f y) (f b.1) i x hb b.2 hk.1]
    exact hk.2

/-- Composition and inversion are continuous since each of their point evaluations
is locally constant. -/
theorem compactOpen (A : FibreChain.Data) : CompactOpenHomeoGroup (Space A) := by
  constructor
  · apply cont_of_agrees
    rintro ⟨h, k⟩ x
    filter_upwards [(continuous_fst.continuousAt (x := (h, k))).tendsto (agrees h x),
      (continuous_snd.continuousAt (x := (h, k))).tendsto (agrees k (h x))] with q hq hr
    change q.2 (q.1 x) = k (h x)
    rw [show q.1 x = h x from hq, show q.2 (h x) = k (h x) from hr]
  · apply cont_of_agrees
    intro h x
    filter_upwards [agrees h (h.symm x)] with k hk
    exact k.symm_apply_eq.mpr (by simpa using hk.symm)

end TopologyByExample.Sheets
