/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Sequences
public import TopologyByExample.Forcing.Logic.CubeLaws

/-!
# Sequential compactness of a countably indexed Cantor cube

Use the internal injection into ω, including when the index set is empty.
The proof never enumerates the points of the cube or enumerates the model's ω
from outside.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations.Examples.CountableCube

open MembershipModel.Topology

variable {M : MembershipModel.{u}} {w I : M.Domain}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union]
  [M.Has .powerset] [M.Has .separation]

/-- Send each row through the coordinate injection. Unused columns are always zero. -/
theorem thin (hw : M.Naturals w) (e : Map I w) (he : e.Injective) (s : Parts w I) :
    ∃ a : Indices w, s.Settles a := by
  obtain ⟨a, stable⟩ := diagonal hw (s.image e)
  refine ⟨a, fun i => ?_⟩
  have bit (n : Elem w) : e i ∈ s.image e n ↔ i ∈ s n := by
    rw [Parts.image_apply, he.mem_image_iff]
  exact (stable (e i)).imp
    (fun h => h.weaken fun n => (bit n).mp)
    (fun h => h.weaken fun n => (not_congr (bit n)).mp)

/-- Both the cofinal set and the limit belong to the same membership model. -/
theorem subsequence (hw : M.Naturals w) (e : Map I w) (he : e.Injective) (s : Parts w I) :
    ∃ (a : Indices w) (y : Part I), Along M w (Cube.opens w I) s.graph a.val y.val ∧
      ∀ i : Elem I, i ∈ y ↔ a.Eventually fun n => i ∈ s n := by
  obtain ⟨a, ha⟩ := thin hw e he s
  exact ⟨a, ha.converges hw⟩

/-- Recover the unbundled statement used by the first-order interpretation. -/
theorem countable (hw : M.Naturals w) (h : M.BoundedBy I w) :
    SeqCompact M w (M.power I) (Cube.opens w I) := by
  obtain ⟨g, hg⟩ := h.witness
  let e : Map I w := ⟨g, hg.1⟩
  have he : e.Injective := by
    intro i j eq
    have p := e.edge i
    rw [eq] at p
    exact Subtype.ext (hg.unique p (e.edge j))
  intro f hf
  let s : Parts w I := ⟨f, _, power_spec I, hf⟩
  obtain ⟨a, y, conv, _⟩ := subsequence hw e he s
  exact ⟨_, a.sub, a.cofinal, _, mem_power.mpr y.sub, conv⟩

theorem proof : Provable AxiomSystem.zermeloWithoutFoundation.theory CountableCubes.formula := by
  apply AxiomSystem.prove_zermelo
  intro V _ _ _ _ _ n hn
  exact (CountableCubes.holds V).mpr ⟨n, hn, fun J hJ =>
    ⟨_, _, Cube.presents n J, countable hn hJ⟩⟩

end TopologyByExample.Foundations.Examples.CountableCube
