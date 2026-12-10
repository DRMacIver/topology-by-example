/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3817.Chain
import Mathlib.Data.Fintype.Order

/-!
# Continuous function orders on compact core-compact domains

Compactness supplies a uniform numerical bound. Core-compactness supplies a step
function way below a prescribed map and agreeing with it at a prescribed point.

Support for TBE-OP-3817.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3817

variable {X : Type} [TopologicalSpace X]

private theorem way_le {P : Type*} [PartialOrder P] {a b : P} (h : WayBelow a b) : a ≤ b := by
  obtain ⟨d, hd, had⟩ := h {b} (singleton_nonempty b) (directedOn_singleton b)
    b isLUB_singleton le_rfl
  exact (mem_singleton_iff.mp hd) ▸ had

private theorem small_open (hc : IsCoreCompactSpace X) {x : X} {U : Set X} (hU : IsOpen U)
    (hx : x ∈ U) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
    ∀ {I : Type} [Nonempty I] (A : I → Set X), (∀ i, IsOpen (A i)) →
      Directed (· ⊆ ·) A → U ⊆ ⋃ i, A i → ∃ i, V ⊆ A i := by
  classical
  obtain ⟨V, ho, hv, _, hrel⟩ := hc x U hU hx
  refine ⟨V, ho, hv, fun {I} _ A hA hd hcov => ?_⟩
  obtain ⟨E, hE, hVE⟩ := hrel (range A) (forall_mem_range.mpr hA)
    (by simpa [sUnion_range] using hcov)
  choose i hi using fun W : E => hE W.val W.property
  obtain ⟨k, hk⟩ := hd.finite_le i
  refine ⟨k, fun y hy => ?_⟩
  obtain ⟨W, hW, hyW⟩ := mem_iUnion₂.mp (hVE hy)
  exact hk ⟨W, hW⟩ ((hi ⟨W, hW⟩).symm ▸ hyW)

private def lower (f g : Maps X) : Maps X :=
  ⟨fun x => ⟨min (f.val x).val (g.val x).val⟩, by
    apply continuous_of_sublevel
    intro n
    convert (open_sublevel f n).union (open_sublevel g n) using 1
    ext x
    exact min_le_iff (a := (f.val x).val) (b := (g.val x).val) (c := n)⟩

private theorem lower_way {f g h : Maps X} (hg : WayBelow g f) (hh : WayBelow h f) :
    WayBelow (lower g h) f := by
  intro D hn hd s hs hl
  obtain ⟨a, ha, hga⟩ := hg D hn hd s hs hl
  obtain ⟨b, hb, hhb⟩ := hh D hn hd s hs hl
  obtain ⟨d, hD, hda, hdb⟩ := hd a ha b hb
  refine ⟨d, hD, fun x => ?_⟩
  change (d.val x).val ≤ min (g.val x).val (h.val x).val
  exact le_min ((hga.trans hda) x) ((hhb.trans hdb) x)

private def numConst (n : ℕ) : Maps X := ⟨fun _ => ⟨n⟩, continuous_const⟩

private theorem bounded [CompactSpace X] (f : Maps X) : ∃ n, ∀ x, (f.val x).val ≤ n := by
  obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover (sublevel f) (open_sublevel f)
    (fun x _ => mem_iUnion.mpr ⟨(f.val x).val, Nat.le_refl _⟩)
    (fun a b => ⟨max a b, fun x h => (show (f.val x).val ≤ a from h).trans (le_max_left _ _),
      fun x h => (show (f.val x).val ≤ b from h).trans (le_max_right _ _)⟩)
  exact ⟨n, fun x => hn (mem_univ x)⟩

private theorem const_way [CompactSpace X] (f : Maps X) {m : ℕ} (hm : ∀ x, (f.val x).val ≤ m) :
    WayBelow (numConst m) f := by
  intro D hn hd s hs hle
  have := hn.coe_sort
  obtain ⟨d, hh⟩ := isCompact_univ.elim_directed_cover (fun d : D => sublevel d.val m)
    (fun d => open_sublevel d.val m) (fun x _ => cover_sublevel hn hs hle m (hm x))
    (directed_sublevel hd m)
  exact ⟨d.val, d.property, fun x => hh (mem_univ x)⟩

private theorem step_way [CompactSpace X] (hc : IsCoreCompactSpace X)
    (f : Maps X) (x : X) : ∃ g : Maps X, WayBelow g f ∧ g.val x = f.val x := by
  classical
  obtain ⟨m, hm⟩ := bounded f
  let k := (f.val x).val
  obtain ⟨V, hV, hxV, hsmall⟩ :=
    small_open hc (open_sublevel f k) (show x ∈ sublevel f k from Nat.le_refl _)
  let g (z : X) : Level := if z ∈ V then ⟨k⟩ else ⟨m⟩
  have hg : Continuous g := by
    apply continuous_of_sublevel
    intro n
    by_cases hmn : m ≤ n
    · have h : {z | (g z).val ≤ n} = univ := eq_univ_of_forall fun z => by
        by_cases hz : z ∈ V <;> simp [g, hz, k, hmn, (hm x).trans hmn]
      rw [h]
      exact isOpen_univ
    by_cases hkn : k ≤ n
    · have h : {z | (g z).val ≤ n} = V := by
        ext z
        by_cases hz : z ∈ V <;> simp [g, hz, hkn, hmn]
      rwa [h]
    · have h : {z | (g z).val ≤ n} = ∅ := by
        ext z
        by_cases hz : z ∈ V <;> simp [g, hz, hkn, hmn]
      rw [h]
      exact isOpen_empty
  refine ⟨⟨g, hg⟩, ?_, by simp [g, hxV, k]⟩
  intro D hn hd s hs hl
  have := hn.coe_sort
  obtain ⟨a, ha, hma⟩ := const_way f hm D hn hd s hs hl
  obtain ⟨b, hb⟩ := hsmall (fun d : D => sublevel d.val k) (fun d => open_sublevel d.val k)
    (directed_sublevel hd k) (cover_sublevel hn hs hl k)
  obtain ⟨d, hD, hda, hdb⟩ := hd a ha b.val b.property
  refine ⟨d, hD, fun z => ?_⟩
  change (d.val z).val ≤ (g z).val
  by_cases hz : z ∈ V
  · have hbz : (d.val z).val ≤ (b.val.val z).val := hdb z
    simpa [g, hz] using hbz.trans (hb hz)
  · simpa [g, hz] using (show (d.val z).val ≤ m from (hma.trans hda) z)

/-- Compact core-compact domains give continuous function orders into the reverse chain. -/
theorem compact_maps [CompactSpace X] (hc : IsCoreCompactSpace X) : IsContinuousDCPO (Maps X) := by
  refine ⟨fun D hn _ => ?_, fun f => ⟨?_, ?_, ?_, ?_⟩⟩
  · obtain ⟨s, hs, _⟩ := maps_lub hn
    exact ⟨s, hs⟩
  · obtain ⟨m, hm⟩ := bounded f
    exact ⟨_, const_way f hm⟩
  · intro g hg h hh
    exact ⟨lower g h, lower_way hg hh, fun x => min_le_left (g.val x).val (h.val x).val,
      fun x => min_le_right (g.val x).val (h.val x).val⟩
  · exact fun g hg => way_le hg
  · intro h hu x
    obtain ⟨g, hg, he⟩ := step_way hc f x
    exact he ▸ hu hg x

end TopologyByExample.OpenProblems.Solutions.TbeOp3817
