/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosConstruction

/-!
# Global neighbourhoods and separation records

The recursively chosen compact clopen neighbourhoods remain exactly the same
sets in the final space. Every earlier separation record also keeps its required
global or finite-height closedness in the final union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- A chosen new-point neighbourhood, as the same subset of the final space. -/
def basic (a : OmegaOne) (j : NewIndex) (n : ℕ) : Set (BlockSpace E G) :=
  (stageFamily E G a).neighbourhood j n

/-- Passing to the final space does not add points to a chosen neighbourhood. -/
theorem image_stage_basic (a : OmegaOne) (j : NewIndex) (n : ℕ) :
    stageInclusion E G a ''
      ((stageFamily E G a).point ⁻¹' (stageFamily E G a).neighbourhood j n) =
      basic E G a j n := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact hy
  · intro hx
    have hxle : x.1 ≤ a := by
      rcases (stageFamily_good E G a).support j n x hx with rfl | h
      · exact le_rfl
      · exact h.1.le
    exact ⟨⟨x, hxle⟩, hx, rfl⟩

/-- The original chosen tails form a neighbourhood basis in the final space. -/
theorem hasBasis_basic (a : OmegaOne) (j : NewIndex) :
    (𝓝 (show BlockSpace E G from (a, j))).HasBasis (fun _ : ℕ ↦ True)
      (basic E G a j) := by
  have hb := ((stageFamily_good E G a).basis j).map (stageInclusion E G a)
  have he : Filter.map (stageInclusion E G a)
      (𝓝 (show (stageFamily E G a).Space from newPoint a j)) =
      𝓝 (show BlockSpace E G from (a, j)) :=
    (isOpenEmbedding_stageInclusion E G a).map_nhds_eq _
  have hb' := he ▸ hb
  simpa only [image_stage_basic] using hb'

/-- Every chosen global tail remains compact. -/
theorem isCompact_basic (a : OmegaOne) (j : NewIndex) (n : ℕ) :
    IsCompact (basic E G a j n) :=
  image_stage_basic E G a j n ▸ ((stageFamily_good E G a).compact j n).image
    (isOpenEmbedding_stageInclusion E G a).continuous

/-- Every chosen global tail remains clopen. -/
theorem isClopen_basic (a : OmegaOne) (j : NewIndex) (n : ℕ) :
    IsClopen (basic E G a j n) := by
  refine ⟨(isCompact_basic E G a j n).isClosed, ?_⟩
  exact image_stage_basic E G a j n ▸
    (isOpenEmbedding_stageInclusion E G a).isOpenMap _
      ((stageFamily_good E G a).clopen j n).isOpen

/-- The exact first-coordinate and height support is retained globally. -/
theorem basic_support (a : OmegaOne) (j : NewIndex) (n : ℕ) {x : BlockSpace E G}
    (hx : x ∈ basic E G a j n) : x = (a, j) ∨ (x.1 < a ∧ x.2.2 ≤ j.2) :=
  (stageFamily_good E G a).support j n x hx

/-- Every physical initial rectangle is open in the final space. -/
theorem isOpen_rectangle (b : OmegaOne) (k : ℕ) :
    IsOpen {x : BlockSpace E G | (physicalEquiv x).1 < b ∧ x.2.2 < k} := by
  apply ((globalData E G).isOpen_iff _).2
  intro a
  exact (stageFamily_good E G a).rectangles b k

/-- Every finite-height strip is open in the final space. -/
theorem isOpen_global_height_lt (k : ℕ) : IsOpen {x : BlockSpace E G | x.2.2 < k} := by
  rw [isOpen_iff_mem_nhds]
  intro x hx
  have hbase := (hasBasis_basic E G x.1 x.2).mem_of_mem (i := 0) trivial
  apply mem_of_superset hbase
  intro y hy
  rcases basic_support E G x.1 x.2 0 hy with rfl | hy
  · exact hx
  · exact hy.2.trans_lt hx

namespace Record

/-- A fixed bookkeeping record is countable because its physical first coordinates are bounded. -/
theorem countable (r : Record) : r.carrier.Countable := by
  let f : r.carrier → InitialStrip r.bound :=
    fun x ↦ ⟨physicalEquiv x.val, r.support x.val x.property⟩
  have hf : Function.Injective f := by
    intro x y h
    apply Subtype.ext
    exact physicalEquiv.injective (congrArg (fun z : InitialStrip r.bound ↦ z.val) h)
  let : Countable r.carrier := hf.countable
  exact to_countable _

end Record

/-- Every original separation record remains valid throughout the final union. -/
theorem global_record_valid (a : OmegaOne) (i : BookIndex) :
    ((stageFamily E G a).record i).Valid (show BlockSpace E G → Point from id) := by
  let r := (stageFamily E G a).record i
  have hv (b : OmegaOne) : r.Valid (fun x : (stageFamily E G b).Space ↦ x.val) := by
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact (stageFamily_good E G b).records_preserved a hab i
    · exact (stageFamily_good E G a).record_valid i
    · have he : IsOpenEmbedding
          (show (stageFamily E G b).Space → (stageFamily E G a).Space from
            throughInclusion hba.le) := (stageFamily_good E G a).coherent b hba
      exact ((stageFamily_good E G a).record_valid i).preimage he.continuous
  constructor
  · apply ((globalData E G).isOpen_iff _).2
    exact fun b ↦ (hv b).isOpen
  · change match r.cut with
      | none => IsClosed ((show BlockSpace E G → Point from id) ⁻¹' r.carrier)
      | some k => IsOpen {x : BlockSpace E G | x.2.2 < k ∧ x ∉ r.carrier}
    cases hc : r.cut with
    | none =>
      rw [← isOpen_compl_iff]
      apply ((globalData E G).isOpen_iff _).2
      intro b
      have hclosed : IsClosed ((fun x : (stageFamily E G b).Space ↦ x.val) ⁻¹' r.carrier) := by
        simpa only [hc] using (hv b).closed
      exact hclosed.isOpen_compl
    | some k =>
      apply ((globalData E G).isOpen_iff _).2
      intro b
      change IsOpen {x : (stageFamily E G b).Space | x.val.2.2 < k ∧ x.val ∉ r.carrier}
      simpa only [hc] using (hv b).closed

end TopologyByExample.NyikosDowker
