/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Marked
public import TopologyByExample.Forcing.Cichon.Maximum.Configuration
public import TopologyByExample.Forcing.Cichon.Maximum.Transfer
public import TopologyByExample.Forcing.Cichon.Submodel.Simultaneous

/-!
# Simultaneous Cichoń diagrams in one generic extension

Read a separating real inside the relevant intermediate model.
If a second model contained it, a name from the second subalgebra
would have to agree with the first in the ambient generic extension.
The same ambient choice evaluates every name in the diagram.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Filter hiding map_bot

open Reflection Preparation Thinning

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]
variable {I : Type} [PartialOrder I] {p : I → Targets.{u} 4}
variable {F : I → CompleteSubalgebra B} {z : ∀ i, RealName (F i)}

private def ReadsStep (x : RealName B) (q : Targets.{u} 4) (t : Frame B) : Prop :=
  t.visible x ∧ (∀ a, Inside t.N a ↔ ∃ y, t.visible y ∧ Point.real t.w y = a) ∧
    AddsReal t.s.model.carrier t.N ∧ ExactIn t.N (entries t.s q)

private def RespectsEq (t : Frame B) : Prop :=
  ∀ x y, t.visible x → t.visible y → realEq x y = ⊥ → Point.real t.w x ≠ Point.real t.w y

private theorem eventually_respectsEq : ∀ᶠ t in frames B, RespectsEq t := by
  filter_upwards [interprets_eq (B := B)] with t ht x y hx hy he hh
  have h := (ht x y hx hy).mpr hh
  rw [he, map_bot] at h
  exact h

private theorem Marked.reads (h : Marked p F z) (hc : BooleanCCC B) (i : I) :
    ∀ᶠ t in frames (F i), ReadsStep (z i) (p i) t := by
  obtain ⟨x, hx⟩ := (h.realizes i).adds
  have hci := (F i).ccc hc
  filter_upwards [eventually_frame (eventually_mem (nameCode (F i) (z i))),
    eventually_inside hci, hx.reflect hci, (h.realizes i).values.reflect_exact hci]
    with t hv hi ha he using ⟨hv, hi, ha, he⟩

variable [Countable I]

/-- Every generic for the full order produces the entire configuration. -/
theorem Marked.models (h : Marked p F z) (hc : BooleanCCC B) :
    ∀ᶠ s in hulls, ∃ D : ConeDiagram s F, ∀ G, ∀ hg : IsGeneric D.full.poset G,
      Configuration s.model (D.N hg) (entries s ∘ p) := by
  filter_upwards [eventually_simultaneous F hc RespectsEq (fun i => ReadsStep (z i) (p i))
    eventually_respectsEq (h.reads hc)] with s hs
  obtain ⟨hv, D, he⟩ := hs
  refine ⟨D, fun G hg => ?_⟩
  obtain ⟨e⟩ := D.exists_evaluation hg
  obtain ⟨hamb, here⟩ := he G e
  refine Configuration.of_witness (D.ground_subset hg) (D.monotone hg h.mono)
    (fun i => (here i).2.2.2) (fun i => (here i).2.2.1) fun i => ?_
  let x := Point.real (e.atStep hc i).w (z i)
  obtain ⟨f, hf, hread⟩ := inside_iff.mp (((here i).2.1 x).mpr ⟨z i, (here i).1, rfl⟩)
  refine ⟨f, hf, fun j hj => ?_⟩
  have hjx : Inside (e.atStep hc j).N x := inside_iff.mpr
    ⟨f, mem_omegaFunsIn.mpr ⟨hj, (mem_omegaFunsIn.mp hf).2⟩, hread⟩
  obtain ⟨y, hy, hyx⟩ := ((here j).2.1 x).mp hjx
  by_contra hij
  exact hamb _ _ (hv.ambient i _ (here i).1) (hv.ambient j _ hy)
    (h.outside i j hij y) hyx.symm

end TopologyByExample.Forcing.Cichon
