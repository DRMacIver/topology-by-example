/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Layers
public import TopologyByExample.Theorems.Banach.Shrinking.Mixture
public import TopologyByExample.Theorems.Banach.Shrinking.Bands

/-!
# A common band of heights on a neighbourhood of each fibre

At the first index where a point leaves the nested open neighbourhoods,
earlier ramps have already reached one and later ramps vanish. Taking
closures in the nesting condition permits a common estimate nearby.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

universe u

variable {X E : Type u} [NormedAddCommGroup X] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [Nontrivial E] {f : FibreMap X (Disk E)}

namespace Layers

variable (L : Layers f) (d : Steps (Tip X E))

/-- Near any point off the boundary set, the output of the mixture
falls in a band of two successive widths. The index of the band works
for an entire neighbourhood of the fibre. -/
theorem exists_band {x : X} (hx : x ∉ f.edge) :
    ∃ n, ∃ W ∈ 𝓝 x, ∀ p : X × Disk E, p.1 ∈ W →
      d.cap (tip (f.g p)) n ≤ d.mix L.r (coords (f.g p)) ∧
        d.mix L.r (coords (f.g p)) ≤ d.cap (tip (f.g p)) (n + 2) := by
  classical
  have h : ∃ n, x ∉ L.P n := not_forall.mp (mt (L.limit x) hx)
  let n := Nat.find h
  have hn : x ∉ L.P n := Nat.find_spec h
  have hm (i) (hi : i < n) : x ∈ L.P i := not_not.mp (Nat.find_min h hi)
  have hx' : x ∉ closure (L.P (n + 1)) := fun he ↦ hn (L.nested n he)
  let W := (closure (L.P (n + 1)))ᶜ ∩ ⋂ i ∈ Finset.range n, L.P i
  have hw : W ∈ 𝓝 x := by
    refine inter_mem (isClosed_closure.isOpen_compl.mem_nhds hx')
      ((biInter_finset_mem _).mpr ?_)
    intro i hi
    exact (L.open_P i).mem_nhds (hm i (Finset.mem_range.mp hi))
  refine ⟨n - 1, W, hw, fun p hp ↦ ⟨d.le_mix L.r (coords (f.g p)) ?_,
    d.mix_le L.r (coords (f.g p)) ?_⟩⟩
  · intro i hi
    exact L.on i p (mem_iInter₂.mp hp.2 (i + 1) (Finset.mem_range.mpr (by omega)))
  · intro i hi
    exact L.off i p fun he ↦ hp.1 (subset_closure (L.antitone (show n + 1 ≤ i by omega) he))

theorem mix_eq_zero (p : X × Disk E) (hp : p.1 ∉ L.P 0) :
    d.mix L.r (coords (f.g p)) = 0 := by
  have h : ∀ i ≥ 0, (L.r i).u (coords (f.g p)) = 0 :=
    fun i hi ↦ L.off i p fun he ↦ hp (L.antitone hi he)
  have he := d.mix_le L.r (coords (f.g p)) h
  rw [d.cap_zero] at he
  exact le_antisymm he ((d.asRamp L.r).mem _ _).1

end Layers

end TopologyByExample.Banach.Shrinking
