/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.AllTies

/-!
# Scale the tail of an ordered diagram

Any extension adding no sequences below an old uncountable cardinal κ,
and reducing the old continuum to size at most κ, truncates the entire
tuple of values at κ. No ccc or regularity hypothesis is involved here.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet Cichon Thinning

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
variable {v : Fin 10 → ZFSet.{u}} {e : Pattern 4} {κ : ZFSet.{u}}

theorem _root_.TopologyByExample.Forcing.ShortSequences.scale (h : ShortSequences M N κ)
    (hk : IsCardinalIn M κ) (hw : omega ∈ κ) (ho : ExactIn M v) (hg : Gaps v e)
    (hi : HasInjectionIn N (v 9) κ) :
    ExactIn N (cutoff κ ∘ v) := by
  apply (h.reals hw).map_values ho
  · rw [Function.comp_apply, ho.one, h.aleph1 hw]
    exact cutoff_of_subset hk.1 isOrdinal_aleph1In
      (successor_subset TransitiveModel.omega_mem hk hw)
  · exact fun i => (mem_cutoff hk.1 (entry_cardinal ho i).2.1).mpr
      ⟨hw, entry_uncountable ho hg i⟩
  · intro i r s he hm
    have hj := hasInjectionIn_of_subset (entry_cardinal ho i).1
      (entry_mono ho hg (j := 9) (by omega))
    exact h.minimum hw hk he (hasInjectionIn_trans (h.subset (entry_cardinal ho i).1)
      (h.subset ho.continuum.1) (h.subset h.bound) (h.up hj) hi) hm

theorem _root_.TopologyByExample.Forcing.ShortSequences.pattern (h : ShortSequences M N κ)
    (hk : IsCardinalIn M κ) (hw : omega ∈ κ) (ho : ExactIn M v) (hg : Gaps v e)
    (hi : HasInjectionIn N (v 9) κ) :
    PatternIn N (surviving κ v e) :=
  ⟨_, h.scale hk hw ho hg hi, cutoff_gaps ho hg hk.1⟩

end TopologyByExample.Forcing.Reflection
