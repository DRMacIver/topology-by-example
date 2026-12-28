/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.SigmaDiscreteBase
import Mathlib.Tactic.TypeStar

/-!
# Discrete open families in anti-Urysohn spaces

A point in the common closure of two nonempty open sets witnesses
failure of discreteness if the sets are distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AntiUrysohnSpace

variable {X : Type*} [TopologicalSpace X] [AntiUrysohnSpace X]

/-- Each discrete family of open sets contains at most one nonempty member. -/
theorem subsingleton_discrete_open {B : Set (Set X)} (ho : ∀ U ∈ B, IsOpen U)
    (hd : IsDiscreteFamily (fun U : B ↦ (U : Set X))) : (B \ {∅}).Subsingleton := by
  rintro U ⟨hu, hn⟩ V ⟨hv, hm⟩
  obtain ⟨x, hx, hx'⟩ := meet U V (ho _ hu) (ne_empty_iff_nonempty.mp hn)
    (ho _ hv) (ne_empty_iff_nonempty.mp hm)
  obtain ⟨W, hw, hxw, he⟩ := hd x
  exact congrArg Subtype.val (he ⟨U, hu⟩ ⟨V, hv⟩
    (mem_closure_iff.mp hx W hw hxw) (mem_closure_iff.mp hx' W hw hxw))

/-- An anti-Urysohn space with a σ-discrete base is second countable. -/
theorem secondCountable [SigmaDiscreteBase X] : SecondCountableTopology X := by
  obtain ⟨B, hb, hd⟩ := SigmaDiscreteBase.exists_basis (X := X)
  have hc (n : ℕ) : (B n \ {∅}).Countable :=
    (subsingleton_discrete_open (fun _ hu ↦ hb.isOpen (mem_iUnion_of_mem n hu)) (hd n)).countable
  refine hb.sdiff_empty.secondCountableTopology ((countable_iUnion hc).mono ?_)
  rintro U ⟨hu, hn⟩
  obtain ⟨n, hU⟩ := mem_iUnion.mp hu
  exact mem_iUnion.mpr ⟨n, hU, hn⟩

end TopologyByExample.AntiUrysohnSpace
