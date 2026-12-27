/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Tests
public import TopologyByExample.Forcing.Capture.Signs.Small.Pruning

/-!
# Measurability of the surviving finite approximations

Read the tests on individual charts. The least rank at which the
extension procedure stabilizes may depend on the chart, but the
greatest closed family is defined uniformly on the configurations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Pruning

open CaptureFrame CaptureVertices CaptureRank CaptureTraces

variable {H E f m A C t d x y : ZFSet.{u}}
  {P : ZFSet.{u} → Prop}

theorem measurable (h : Base V X S) (ha : Algebra S (tests V X S))
    (hi : H ∈ V) (hc : IsCountableIn V H) (hh : H ⊆ S)
    (hs : Stable H) (he : E ∈ tests V X S)
    (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m)
    (hv : A ∈ V) (hb : Slices V X m H A) (hd : d ∈ H) :
    CaptureTraces.Test V X m (Remove H E f A d) := by
  have hx := h.mem_X
  have hm' := trans (omega_mem (M := V)) hm
  have hd' := trans hi hd
  have hsd := hh hd
  have ht : Unary S (tests V X S) fun t ↦ row E t d := by
    trace_def ha [binary_row ha he]
  refine (h.read ht.test hm hf).not hx hm' |>.or ?_ hx hm'
  have hf' : Definable2 V fun x t ↦ ∀ y ∈ H,
      ZFSet.pair (insert (ZFSet.pair x y) d) t ∈ A := by zfdef [added_def, added_mem]
  refine CaptureTraces.Test.ex hx hm' hi hc hf' fun x hxo ↦ ?_
  have hx' := trans hi hxo
  have hd'' : Definable2 V fun y t ↦ ZFSet.pair (insert (ZFSet.pair x y) d) t ∈ A := by
    zfdef [added_def, added_mem]
  exact CaptureTraces.Test.all hx hm' hi hc hd'' fun y hy ↦ hb _ (hs _ hd _ hxo _ hy)

theorem stop_at (h : Base V X S) (ha : Algebra S (tests V X S)) (hcc : TraceCCC V X)
    (hi : H ∈ V) (hc : IsCountableIn V H) (hh : H ⊆ S)
    (hs : Stable H) (he : E ∈ tests V X S)
    (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m) :
    ∃ G, CaptureRank.Chain V H (tuples V X m) (Remove H E f) G ∧
    ∃ α ∈ aleph1In V, Slices V X m H (apply G α) ∧
      ∀ t ∈ tuples V X m, ∀ d ∈ H,
        (Live V H E (apply f t) d ↔ ZFSet.pair d t ∉ apply G α) := by
  have hm' := trans (omega_mem (M := V)) hm
  have hf' := trans (charts_mem h.mem_X h.mem_S _ hm') hf
  obtain ⟨G, hg⟩ := chain hi (tuples_mem _ h.mem_X _ hm') (remove_def hi (h.test_mem he) hf')
  have hb : ∀ A ∈ V, Slices V X m H A → ∀ d ∈ H, CaptureTraces.Test V X m
      (Remove H E f A d) :=
    fun _ hv hb _ hd ↦ measurable h ha hi hc hh hs he hm hf hv hb hd
  obtain ⟨α, hα, hs'⟩ := hg.stabilizes h.mem_X hm hcc hc (pointwise hs) hb
  exact ⟨_, hg, _, hα, hg.slices h.mem_X hm' hb hα, fun _ ht _ hd ↦
    live_iff hs hg ht hα (hs' _ ht) hd⟩

theorem accepts (h : Base V X S) (ha : Algebra S (tests V X S)) (hcc : TraceCCC V X)
    (hi : H ∈ V) (hc : IsCountableIn V H) (hh : H ⊆ S)
    (hs : Stable H) (he : E ∈ tests V X S)
    (ht : t ∈ S) (hp : Good H E t P) (hd : d ∈ H) (hd' : P d) : Live V H E t d := by
  obtain ⟨m, hm, f, hf, t', ht', rfl⟩ := h.cover ht
  obtain ⟨G, hg, α, hα, -, he⟩ := stop_at h ha hcc hi hc hh hs he hm hf
  exact (he t' ht' d hd).mpr (survives hs hg ht' hp hα d hd hd')

theorem live_test (h : Base V X S) (ha : Algebra S (tests V X S)) (hcc : TraceCCC V X)
    (hi : H ∈ V) (hc : IsCountableIn V H) (hh : H ⊆ S)
    (hs : Stable H) (he : E ∈ tests V X S) (hd : d ∈ H) :
    Check V X S (fun t ↦ Live V H E t d) := by
  have hv := trans hi hd
  refine h.check (by zfdef [live_def hi (h.test_mem he)]) fun m hm f hf ↦ ?_
  obtain ⟨_, _, _, _, hb, he'⟩ := stop_at h ha hcc hi hc hh hs he hm hf
  exact ((hb d hd).not h.mem_X (trans omega_mem hm)).of_iff fun t ht ↦ (he' t ht _ hd).symm

theorem live_binary (h : Base V X S) (ha : Algebra S (tests V X S)) (hcc : TraceCCC V X)
    (hi : H ∈ V) (hc : IsCountableIn V H) (hh : H ⊆ S)
    (hs : Stable H) (he : E ∈ tests V X S) :
    Binary S (tests V X S) fun t d ↦ d ∈ H ∧ Live V H E t d := by
  let Q d z := ∃ t ∈ S, z = ZFSet.pair t d ∧ Live V H E t d
  have hv := h.mem_S
  have hq : Definable2 V Q := by unfold Q; zfdef [live_def hi (h.test_mem he)]
  have htest : Check V X S fun z ↦ ∃ d ∈ H, Q d z := by
    refine h.closed.indexed h.mem_S hi hc hq fun d hd ↦ ?_
    have ht := Capture.Trace.Test.unary (live_test h ha hcc hi hc hh hs he hd) ha
    have hd' := hh hd
    exact Unary.test (show Unary S (tests V X S) (Q d) from by unfold Q; trace_def ha [ht])
  have hb := Unary.app (Capture.Trace.Test.unary htest ha) (.pair (.var 0) (.var 1))
  refine Read.of_iff ha.toDomain hb fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨d, hd, t, _, he, hs⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hd, hs⟩
  · exact fun h ↦ ⟨_, h.1, _, hρ 0, rfl, h.2⟩

end Pruning

end TopologyByExample.Forcing.CaptureSmall
