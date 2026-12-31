/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle015
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Operators.AlphaTransfers

/-!
# The point at infinity over an ω-bounded space

No countably infinite set converges to the added point. Consequently
all five α-properties pass to the compactification, and countable
tightness there would force the original space to be compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- A countable row is trapped in the compact closure of its ordinary part. -/
theorem onePoint_omega {k : Kind}
    (hb : ∀ S : Set X, S.Countable → IsCompact (closure S)) (ha : Space k X) :
    Space k (OnePoint X) := by
  constructor
  intro y s hs hp
  cases y with
  | coe x => exact amalgamate isOpenEmbedding_coe ha x s hs hp
  | infty =>
    let C := ((↑) : X → OnePoint X) ⁻¹' s 0
    have hc := hb C ((hs 0).1.preimage coe_injective)
    have ho := isOpen_compl_image_coe.mpr ⟨isClosed_closure, hc⟩
    have hf := (hs 0).2.2 _ (ho.mem_nhds infty_notMem_image_coe)
    exfalso
    apply (hs 0).2.1
    refine (hf.insert ∞).subset fun z hz ↦ ?_
    cases z with
    | infty => exact mem_insert _ _
    | coe x => exact mem_insert_of_mem _ ⟨hz, fun he ↦ he ⟨x, subset_closure hz, rfl⟩⟩

end TopologyByExample.Alpha
