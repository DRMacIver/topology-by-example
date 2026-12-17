/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.PeriodicSpectrum
public import TopologyByExample.Theorems.BlockData
public import TopologyByExample.Theorems.IncidenceAxesRigidity

/-!
# An uncountable Boolean group recognized by its blocks

Use the distinct spectra from the periodic incidence examples to label the
coordinate lines. Each coordinate group is countable. The directions are
indexed by all binary sequences, so the restricted product is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Spaces.Incidence.Axes

attribute [local instance] multCountable multInfinite

/-- The Boolean coordinate model labelled by a binary sequence. -/
def family (i : ℕ → Bool) : Model where
  G := V 2
  S := Periodic.codes i
  labels := Periodic.codes_spec i
  fc := fc_comm _
  rigidity := Or.inl neg_two

/-- Only equal directions give homeomorphic coordinate models. -/
theorem family_distinct (i j : ℕ → Bool) (e : (family i).X ≃ₜ (family j).X) : i = j :=
  Periodic.spectrum.distinct i j e

/-- The coordinate blocks distinguish all permutations except translations. -/
def data : BlockData (GroupOf family) where
  blocks := blocks family
  nonempty := ⟨_, 1, fun _ ↦ false, 1, rfl⟩
  inf _ := block_infinite
  count _ := block_countable
  inter _ hb _ hc := distinct_finite hb hc
  left g _ := left_block g
  rigid := translations family family_distinct

/-- There are uncountably many independent directions. -/
instance family_uncountable : Uncountable (GroupOf family) := by
  have : Uncountable (ℕ → Bool) := by
    constructor
    intro h
    obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
    obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
    have := congrFun hn n
    simp at this
  infer_instance

/-- Each tuple is its own inverse. -/
theorem family_inv (g : GroupOf family) : g⁻¹ = g :=
  Subtype.ext (funext fun i ↦ neg_two (g.val i))

/-- The restricted product is abelian. -/
theorem family_comm (g h : GroupOf family) : g * h = h * g := by
  rw [← family_inv (g * h), mul_inv_rev, family_inv, family_inv]

end TopologyByExample.Spaces.Incidence.Axes
