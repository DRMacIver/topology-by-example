/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MisraSparseLimit

/-!
# Continuous maps on the sparse Misra limit

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- Continuous functions agreeing on every pair selected for the next attachment. -/
structure MapSection (Y : Type*) [TopologicalSpace Y]
    (e : OmegaOne → OmegaOne) (L : Layer) where
  /-- The function on this layer. -/
  value : L.Carrier → Y
  /-- Continuity in the layer topology. -/
  continuous_value : Continuous value
  /-- Agreement at the prescribed attachment endpoints. -/
  agrees : ∀ i, value (attachment e L i false) = value (attachment e L i true)

variable {Y : Type*} [TopologicalSpace Y]

/-- Extend a section constantly over every fresh copy. -/
noncomputable def MapSection.next {e : OmegaOne → OmegaOne} {L : Layer} (f : MapSection Y e L) :
    MapSection Y e (next e L) where
  value := extend f.value f.agrees
  continuous_value := continuous_extend f.continuous_value f.agrees
  agrees i := by
    change extend f.value f.agrees (copy (attachment e L) i.1 _) =
      extend f.value f.agrees (copy (attachment e L) i.1 _)
    rfl

/-- Iterate compatible continuous sections. -/
noncomputable def mapSections {e : OmegaOne → OmegaOne} (f : MapSection Y e initial) :
    (n : ℕ) → MapSection Y e (layer e n)
  | 0 => f
  | n + 1 => (mapSections f n).next

/-- Values are retained on the old part at each extension. -/
theorem mapSections_step {e : OmegaOne → OmegaOne} (f : MapSection Y e initial)
    (n : ℕ) (x : (layer e n).Carrier) :
    (mapSections f (n + 1)).value (step e n x) = (mapSections f n).value x := rfl

/-- Compatible sections descend to the sparse limit. -/
noncomputable def limitMap {e : OmegaOne → OmegaOne} (f : MapSection Y e initial) :
    Limit e → Y :=
  Quot.lift (fun p : Σ n, (layer e n).Carrier ↦ (mapSections f p.1).value p.2) (by
    intro a b h
    cases h
    rfl)

/-- The descended function is continuous in the quotient topology. -/
theorem continuous_limitMap {e : OmegaOne → OmegaOne} (f : MapSection Y e initial) :
    Continuous (limitMap f) := by
  apply continuous_quot_lift
  exact continuous_sigma (fun n ↦ (mapSections f n).continuous_value)

/-- The descended function retains its initial values. -/
theorem limitMap_zero {e : OmegaOne → OmegaOne} (f : MapSection Y e initial) (x : MisraE0) :
    limitMap f (toLimit e 0 x) = f.value x := rfl

end TopologyByExample.MisraSparse
