/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Probe
public import TopologyByExample.Theorems.CellLike.ConeDisk
public import TopologyByExample.Theorems.CellLike.TetraCriterion
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Abel

/-!
# Computing the class of a conical filling

The signed sum of the three affine triangles through the
apex evaluates to the class of the cone disk for every probe
on a common carrier.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace Probe

open Weights ChainData

variable {P Z : Type} [Fintype P] [TopologicalSpace Z]
  {s : Finset P} {o a b c : P} {p : Z} {Q : Weights P → Z}

theorem cone (h : Probe s p Q) (ho : o ∈ s) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) :
    BasedDisk p (Q ∘ coneDisk o a b c) := by
  refine ⟨h.cont.comp_continuous (continuous_coneDisk _ _ _ _) (coneDisk_mem ho ha hb hc), ?_⟩
  intro x hx
  rw [Function.comp_apply, coneDisk_rim _ _ _ _ hx]
  exact (h.disk ha hb hc).boundary _ hx

private theorem rearrange {G : Type*} [AddCommGroup G] {a b c d : G}
    (h : a - b + c = d) : a = b - c + d := by
  rw [← h]
  abel

theorem cone_class (h : Probe s p Q) (ho : o ∈ s) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) :
    diskClass p (Q ∘ coneDisk o a b c) =
      measure p Q (ChainData.cone o (rim a b c)) := by
  let f : Fin 4 → Geo 3 → Z := ![Q ∘ coneDisk o a b c, Q ∘ affine ![o, b, c],
    Q ∘ affine ![o, a, c], Q ∘ affine ![o, a, b]]
  have hf : ∀ i, BasedDisk p (f i) := by
    intro i
    fin_cases i
    · exact h.cone ho ha hb hc
    · exact h.disk ho hb hc
    · exact h.disk ho ha hc
    · exact h.disk ho ha hb
  have he : ∃ g : Geo 4 → Z, Continuous g ∧ ∀ i x, g (Geo.face i x) = f i x := by
    refine ⟨Q ∘ coneSpan o a b c, h.cont.comp_continuous (continuous_coneSpan _ _ _ _)
      (coneSpan_mem ho ha hb hc), ?_⟩
    intro i x
    fin_cases i
    · rfl
    · exact congrArg Q (coneSpan_first _ _ _ _ x)
    · exact congrArg Q (coneSpan_second _ _ _ _ x)
    · exact congrArg Q (coneSpan_third _ _ _ _ x)
  rw [rim, map_add, map_sub, cone_edge, cone_edge, cone_edge, map_add, map_sub,
    h.fan_class ho hb, h.fan_class ho ha, h.fan_class ho ha]
  exact rearrange ((tetrahedron_fill_iff hf).mp he)

end Probe

end TopologyByExample.CellLike
