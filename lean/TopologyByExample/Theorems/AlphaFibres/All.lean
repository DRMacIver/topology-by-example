/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Minimum

/-!
# Selection after every proper surjection

For arbitrary proper images a second change of space is just composition.
This observation is useful even when tests on a single sequence suffice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Function

namespace TopologyByExample.Alpha

universe u

/-- Quantify over all proper surjections, dropping the first countability
condition on the fibres in `ProperImages`. -/
def AllProperImages (k : Kind) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y] (f : X → Y), IsProperMap f → Surjective f → Space k Y

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

theorem AllProperImages.first (h : AllProperImages k X) : ProperImages k X :=
  fun Y _ f hp ↦ h Y f hp.proper hp.onto

theorem AllProperImages.image (h : AllProperImages k X) {f : X → Y}
    (hp : IsProperMap f) (hs : Surjective f) : AllProperImages k Y :=
  fun _ _ _ hg ht ↦ h _ _ (hg.comp hp) (ht.comp hs)

end TopologyByExample.Alpha
