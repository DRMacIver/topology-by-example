/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Fresh
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Projection
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Borel detection of large sections

A section is large exactly when it contains a witness outside a fixed
countable support and the parameter tuple. This is a Borel restriction
because the vertices are reals. Ordinary countable witnesses for sections
make the projection Borel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices CaptureFrame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m i j D A : ZFSet.{u}}

/-- Avoiding a countable set in one coordinate is Borel. -/
theorem test_avoid (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V) (hm : m ∈ ZFSet.omega)
    (hi : i ∈ m) (hd : D ∈ cntSubsetsIn V X) :
    Test V X m fun t ↦ apply t i ∉ D := by
  obtain ⟨hd, hs, hc⟩ := (mem_cntSubsetsIn hx).mp hd
  have hv := trans (omega_mem (M := V)) hm
  have hi' := trans hv hi
  obtain ⟨v, he⟩ := Variable.projection hx hm ⟨i, hi⟩
  have hf : Definable2 V fun y t ↦ apply t i ≠ y := by zfdef
  have h : Test V X m fun t ↦ ∀ y ∈ D, apply t i ≠ y := by
    refine Test.all hx hv hd hc hf fun y hy ↦ ?_
    obtain ⟨w, he'⟩ := Variable.const hx hv (hs hy)
    exact ((v.eq w hx hr hv).not hx hv).of_iff fun _ ht ↦ by rw [he _ ht, he' _ ht]; rfl
  exact h.of_iff fun _ _ ↦ ⟨fun h he ↦ h _ he rfl, fun h _ hy e ↦ h (e.symm ▸ hy)⟩

/-- Distinctness of two coordinates is Borel. -/
theorem test_ne (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V) (hm : m ∈ ZFSet.omega)
    (hi : i ∈ m) (hj : j ∈ m) : Test V X m fun t ↦ apply t i ≠ apply t j := by
  have hv := trans (omega_mem (M := V)) hm
  obtain ⟨v, he⟩ := Variable.projection hx hm ⟨i, hi⟩
  obtain ⟨w, he'⟩ := Variable.projection hx hm ⟨j, hj⟩
  exact ((v.eq w hx hr hv).not hx hv).of_iff fun _ ht ↦ by rw [he _ ht, he' _ ht]; rfl

/-- The prefixes admitting uncountably many last entries form a Borel set. -/
theorem test_largeLast (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X) (hm : m ∈ ZFSet.omega)
    (ha : A ∈ borel V X (more m)) : Test V X m (LargeLast V X m A) := by
  obtain ⟨D, hd, hsub, hc, h⟩ := hf _ hm _ ha
  have hD := (mem_cntSubsetsIn hx).mpr ⟨hd, hsub, hc⟩
  have hv := trans (omega_mem (M := V)) hm
  have hw := insert_mem hv hv
  have hn := ZFSet.omega_succ hm
  have hi := ZFSet.mem_insert m m
  have he : Definable2 V fun i t ↦ apply t m ≠ apply t i := by zfdef
  have hne := Test.all hx hw hv (countable_index hm) he fun _ hj ↦
    test_ne hx hr hn hi (old_index _ hj)
  have hb := (Test.of_borel hx hw ha).and ((test_avoid hx hr hn hi hD).and hne hx hw) hx hw
  refine (project_one hx hs hm hb).of_iff fun t ht ↦ ?_
  constructor
  · rintro ⟨u, hu, he⟩
    obtain ⟨-, hau, hout, hus⟩ := ZFSet.mem_sep.mp hu
    exact (h _ hau hout hus).of_same he
  intro hl
  obtain ⟨u, hu, he, hout⟩ := hl _ (union_exclusions hx hD (tuple_exclusions hx hm ht))
  refine ⟨u, ZFSet.mem_sep.mpr ⟨borel_sub hx hw ha hu, hu,
    fun hd ↦ hout (ZFSet.mem_union.mpr (.inl hd)), ?_⟩, he⟩
  intro i hi e
  apply hout
  rw [e, ← he _ hi]
  exact ZFSet.mem_union.mpr
    (.inr (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc ((mem_tuples hx hm).mp ht) hi⟩))

end TopologyByExample.Forcing.CaptureTraces
