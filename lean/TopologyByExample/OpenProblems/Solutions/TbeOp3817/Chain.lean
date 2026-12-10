/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# The reverse natural number chain and its function spaces

The Scott opens are the lower sets in the usual numerical order. Nonempty pointwise
suprema of continuous maps exist and are attained at every coordinate.

Support for TBE-OP-3817.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3817

/-- Natural numbers ordered from larger to smaller, with their Scott topology. -/
@[ext] structure Level where
  /-- The natural number labelling a point of the reverse chain. -/
  val : ℕ

instance : PartialOrder Level :=
  PartialOrder.lift (fun x => OrderDual.toDual x.val) fun _ _ h => Level.ext h

instance : TopologicalSpace Level where
  IsOpen U := ∀ x ∈ U, ∀ y : Level, x ≤ y → y ∈ U
  isOpen_univ := by simp
  isOpen_inter _ _ hU hV x hx y hxy := ⟨hU x hx.1 y hxy, hV x hx.2 y hxy⟩
  isOpen_sUnion _ h x hx y hxy := by
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨U, hU, h U hU x hxU y hxy⟩

private theorem greatest {D : Set Level} (hD : D.Nonempty) : ∃ d, IsGreatest D d := by
  have h := csInf_mem (hD.image Level.val)
  obtain ⟨d, hd, he⟩ := h
  exact ⟨d, hd, fun y hy => he.trans_le (csInf_le' (mem_image_of_mem Level.val hy))⟩

/-- Every nonempty subset of the chain has a greatest element. -/
theorem level_dcpo : IsDCPO Level := by
  intro D hd _
  obtain ⟨x, hx⟩ := greatest hd
  exact ⟨x, hx.isLUB⟩

/-- Directed suprema are attained, so all upper sets are Scott open. -/
theorem level_scott : IsScottTopology (inferInstance : TopologicalSpace Level) := by
  intro U
  refine ⟨fun hu => ⟨hu, ?_⟩, fun h => h.1⟩
  intro D hd _ s hs hU
  obtain ⟨x, hx⟩ := greatest hd
  exact ⟨s, hs.unique hx.isLUB ▸ hx.1, hU⟩

variable {X : Type} [TopologicalSpace X]

/-- Continuous maps to the reverse chain, with their pointwise order. -/
abbrev Maps (X : Type) [TopologicalSpace X] := {f : X → Level // Continuous f}

/-- The open sublevel set at a natural number. -/
def sublevel (f : Maps X) (n : ℕ) : Set X := {x | (f.val x).val ≤ n}

/-- Numerical sublevel sets of continuous maps are open. -/
theorem open_sublevel (f : Maps X) (n : ℕ) : IsOpen (sublevel f n) :=
  f.property.isOpen_preimage {y : Level | y.val ≤ n} (fun a hx b hy =>
    (show b.val ≤ a.val from hy).trans hx)

/-- Openness of all numerical sublevel sets suffices for continuity. -/
theorem continuous_of_sublevel (f : X → Level) (h : ∀ n, IsOpen {x | (f x).val ≤ n}) :
    Continuous f := by
  rw [continuous_def]
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  refine ⟨_, fun y hy => hu (f x) hx (f y) hy, h (f x).val, show (f x).val ≤ (f x).val from le_rfl⟩

/-- Pointwise suprema of nonempty families are continuous and locally attained at each point. -/
theorem maps_lub {D : Set (Maps X)} (hd : D.Nonempty) :
    ∃ s, IsLUB D s ∧ ∀ x, ∃ f ∈ D, f.val x = s.val x := by
  classical
  choose m hm using fun x : X => greatest (hd.image (fun f : Maps X => f.val x))
  have hmem (x : X) : ∃ f ∈ D, f.val x = m x := (hm x).1
  have hle (f : Maps X) (hf : f ∈ D) (x : X) : f.val x ≤ m x :=
    (hm x).2 (mem_image_of_mem _ hf)
  have hcont : Continuous m := by
    apply continuous_of_sublevel
    intro n
    have he : {x | (m x).val ≤ n} = ⋃ f ∈ D, sublevel f n := by
      ext x
      constructor
      · intro hx
        obtain ⟨f, hf, he⟩ := hmem x
        refine mem_iUnion₂.mpr ⟨f, hf, ?_⟩
        change (f.val x).val ≤ n
        rwa [he]
      · intro hx
        obtain ⟨f, hf, hh⟩ := mem_iUnion₂.mp hx
        exact (show (m x).val ≤ (f.val x).val from hle f hf x).trans hh
    rw [he]
    exact isOpen_biUnion fun f _ => open_sublevel f n
  refine ⟨⟨m, hcont⟩, ⟨fun _ hf => hle _ hf, fun g hg x => ?_⟩, hmem⟩
  obtain ⟨f, hf, he⟩ := hmem x
  change m x ≤ g.val x
  exact he ▸ hg hf x

/-- A directed family reaching a function pointwise attains each of its sublevel bounds. -/
theorem cover_sublevel {D : Set (Maps X)} (hd : D.Nonempty) {s f : Maps X}
    (hs : IsLUB D s) (hf : f ≤ s) (n : ℕ) :
    sublevel f n ⊆ ⋃ d : D, sublevel d.val n := by
  obtain ⟨s', hs', hmem⟩ := maps_lub hd
  obtain rfl := hs.unique hs'
  intro x hx
  obtain ⟨d, hD, he⟩ := hmem x
  exact mem_iUnion.mpr ⟨⟨d, hD⟩, (show (d.val x).val ≤ (f.val x).val from he.symm ▸ hf x).trans hx⟩

/-- Sublevel sets of a directed family increase in the same direction. -/
theorem directed_sublevel {D : Set (Maps X)} (hd : DirectedOn (· ≤ ·) D) (n : ℕ) :
    Directed (· ⊆ ·) (fun d : D => sublevel d.val n) := by
  intro a b
  obtain ⟨c, hc, ha, hb⟩ := hd a.val a.property b.val b.property
  exact ⟨⟨c, hc⟩, fun x hx => (show (c.val x).val ≤ _ from ha x).trans hx,
    fun x hx => (show (c.val x).val ≤ _ from hb x).trans hx⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3817
