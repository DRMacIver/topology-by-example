/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosRecords
public import TopologyByExample.Theorems.WellFoundedCoherentChoice

/-!
# Data and invariants for the Nyikos ordinal recursion

The recursive data name an actual topology, its new-point neighbourhoods and
its new separation records. The validity conditions refer to the same earlier
data, not replacement choices. This file defines the construction interface;
existence of a family satisfying it requires the concrete successor argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

/-- Indices for the one `Z` record and the two sequences `W` and `G`. -/
abbrev BookIndex := Unit ⊕ (ℕ ⊕ ℕ)

/-- The globally clopen record index. -/
def zIndex : BookIndex := .inl ()

/-- The finite-height containment record index. -/
def wIndex (k : ℕ) : BookIndex := .inr (.inl k)

/-- The deleted-rectangle separation record index. -/
def gIndex (k : ℕ) : BookIndex := .inr (.inr k)

/-- An empty fixed record, used when no separation requirement is scheduled. -/
def emptyRecord (b : OmegaOne) (cut : Option ℕ) : Record where
  carrier := ∅
  bound := b
  support := by simp
  cut := cut

/-- All choices made when the block at `a` is attached. -/
structure StageDatum (a : OmegaOne) where
  /-- The actual topology through the completed block. -/
  topology : TopologicalSpace (Through a)
  /-- The new records, kept as fixed subsets of the final carrier. -/
  record : BookIndex → Record
  /-- The new points' compact clopen tail neighbourhoods. -/
  neighbourhood : NewIndex → ℕ → Set Point

instance (a : OmegaOne) : Nonempty (StageDatum a) :=
  ⟨⟨⊥, fun _ ↦ emptyRecord (blockCoordinate a 0) none, fun _ _ ↦ ∅⟩⟩

namespace StageDatum

variable {a : OmegaOne} (d : StageDatum a)

/-- A completed stage with its chosen topology. -/
def Space (_d : StageDatum a) := Through a

instance : TopologicalSpace d.Space := d.topology

/-- The original-carrier trace map on a completed stage. -/
def point (x : d.Space) : Point := x.val

/-- The stage-local invariants, including the exact new neighbourhoods and separation records. -/
structure LocalGood : Prop where
  firstCountable : FirstCountableTopology d.Space
  hausdorff : T2Space d.Space
  locallyCompact : LocallyCompactSpace d.Space
  zeroDimensional : ZeroDimensionalSpace d.Space
  rectangles : ∀ b k, IsOpen {x : d.Space |
    (physicalEquiv x.val).1 < b ∧ x.val.2.2 < k}
  record_valid : ∀ i, (d.record i).Valid d.point
  record_bound : ∀ i, (d.record i).bound ≤ blockCoordinate a 0
  z_cut : (d.record zIndex).cut = none
  w_cut : ∀ k, (d.record (wIndex k)).cut = some k
  g_cut : ∀ k, (d.record (gIndex k)).cut = some k
  w_height : ∀ k, (d.record (wIndex k)).carrier ⊆ {x | x.2.2 < k}
  g_contains : ∀ k (x : Before a), k ≤ x.val.2.2 → x.val ∈ (d.record (gIndex k)).carrier
  basis : ∀ j, (𝓝 (show d.Space from newPoint a j)).HasBasis (fun _ : ℕ ↦ True)
    (fun n ↦ d.point ⁻¹' d.neighbourhood j n)
  compact : ∀ j n, IsCompact (d.point ⁻¹' d.neighbourhood j n)
  clopen : ∀ j n, IsClopen (d.point ⁻¹' d.neighbourhood j n)
  support : ∀ j n x, x ∈ d.neighbourhood j n →
    x = (a, j) ∨ (x.1 < a ∧ x.2.2 ≤ j.2)

/-- Compatibility with all previously chosen stages and their actual separation sets. -/
structure Good (h : ∀ b, b < a → StageDatum b) : Prop extends LocalGood d where
  coherent : ∀ b (hb : b < a),
    @IsOpenEmbedding (Through b) (Through a) (h b hb).topology d.topology
      (throughInclusion hb.le)
  records_preserved : ∀ b (hb : b < a) i, ((h b hb).record i).Valid d.point

/-- A valid earlier family determines the coherent history used for the next step. -/
def history (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb))) : History a where
  topology b := (h b.val b.property).topology
  coherent b c hbc := by
    rcases lt_or_eq_of_le hbc with hlt | heq
    · exact (hg c.val c.property).coherent b.val hlt
    · subst c
      let : TopologicalSpace (Through b.val) := (h b.val b.property).topology
      exact IsOpenEmbedding.id

/-- The history retains the earlier first-countable topologies. -/
theorem history_firstCountable (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))
    (b : Iio a) : FirstCountableTopology ((history h hg).Stage b) :=
  (hg b.val b.property).firstCountable

/-- The history retains the earlier Hausdorff topologies. -/
theorem history_t2Space (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))
    (b : Iio a) : T2Space ((history h hg).Stage b) :=
  (hg b.val b.property).hausdorff

/-- The history retains the earlier locally compact topologies. -/
theorem history_locallyCompact (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))
    (b : Iio a) : LocallyCompactSpace ((history h hg).Stage b) :=
  (hg b.val b.property).locallyCompact

/-- The history retains the earlier clopen bases. -/
theorem history_zeroDimensional (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))
    (b : Iio a) : ZeroDimensionalSpace ((history h hg).Stage b) :=
  (hg b.val b.property).zeroDimensional

/-- Every earlier separation record remains valid in the topology before the next block. -/
theorem history_record_valid (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))
    (b : Iio a) (i : BookIndex) :
    ((h b.val b.property).record i).Valid
      (fun x : (history h hg).Space ↦ x.val) := by
  apply Record.valid_history (history h hg) _ b
  intro c hbc
  rcases lt_or_eq_of_le hbc with hlt | heq
  · exact (hg c.val c.property).records_preserved b.val hlt i
  · subst c
    exact (hg b.val b.property).record_valid i

end StageDatum

end TopologyByExample.NyikosDowker
