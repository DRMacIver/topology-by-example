/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitGap.Basic
public import TopologyByExample.Forcing.OrbitStacks.Index
public import TopologyByExample.Forcing.OrbitUT.Basic
import TopologyByExample.Forcing.LabelCovers.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Ground families of traces

An instruction can inspect the two levels of an interval and the lower node. Include
all traces with those data in one ground family. Each trace on the actual branch is
among them, since the upper node already determines both endpoint nodes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitGap

open TransitiveModel OrbitTree OrbitStacks OrbitUT

/-- The moving tower is the restriction of the old rows along one branch to the set `c`. -/
structure Rows (V : Set ZFSet.{u}) [TransitiveModel V] (X B b c A : ZFSet.{u}) : Prop where
  nodes : X ∈ V
  rows : B ∈ V
  tower : Stacks V X B
  path : ∀ ξ ∈ aleph1In V, node b ξ ∈ X
  eq : ∀ ξ ∈ aleph1In V, apply A ξ = apply B (node b ξ) ∩ c

/-- All ground traces satisfying the instruction `P`. -/
def traces (V : Set ZFSet.{u}) [TransitiveModel V] (X B : ZFSet.{u})
    (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ u ∈ V, ∃ a ∈ aleph1In V, ∃ d ∈ aleph1In V,
    a ∈ d ∧ node u a ∈ X ∧ node u d ∈ X ∧ P a d (node u a) ∧
      p = apply B (node u d) \ apply B (node u a)) (powersetIn V ZFSet.omega)

variable {V N : Set ZFSet.{u}} [TransitiveModel V] {X B b c A a d : ZFSet.{u}}
  {P Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

local notation "W" => aleph1In V

theorem traces_mem (hx : X ∈ V) (hb : B ∈ V) (hp : Definable3 V P) : traces V X B P ∈ V := by
  have hw := aleph1In_mem (M := V)
  refine sep_mem_of_definable ?_ (powersetIn_mem omega_mem)
  unfold node
  zfdef [hp, LabelCovers.def_sdiff (V := V), LabelCovers.closed_sdiff (V := V)]

theorem traces_sub (p) (hp : p ∈ traces V X B P) : p ⊆ ZFSet.omega :=
  ((mem_powersetIn (M := V) omega_mem).mp (ZFSet.mem_sep.mp hp).1).2

namespace Rows

variable (h : Rows V X B b c A)
include h

theorem mem_traces (hd : d ∈ W) (ha : a ∈ d) (hp : P a d (node b a)) :
    apply B (node b d) \ apply B (node b a) ∈ traces V X B P := by
  have ha' := isOrdinal_aleph1In.isTransitive _ hd ha
  have hl := h.path _ ha'
  have hh := h.path _ hd
  have ht := sdiff_mem (apply_mem h.rows (trans h.nodes hh))
    (apply_mem h.rows (trans h.nodes hl))
  have hu := (mem_of_pair_mem (trans h.nodes hh)).2
  have he : node (b ∩ insert d d) d = node b d := by
    unfold node
    congr 1
    ext x
    simp only [ZFSet.mem_inter, and_assoc, and_self]
  refine ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn omega_mem).mpr ⟨ht, fun _ hm ↦
      (h.tower.inf hd hh).1 (ZFSet.mem_sdiff.mp hm).1⟩, _, hu, _, ha', _, hd, ha, ?_⟩
  rw [he, shorter hd ha]
  exact ⟨hl, hh, hp, rfl⟩

private theorem diff {m} (hd : d ∈ W) (ha : a ∈ d) (hm : m ∈ apply A d)
    (hn : m ∉ apply A a) :
    m ∈ (apply B (node b d) \ apply B (node b a)) ∩ c := by
  rw [h.eq _ hd] at hm
  rw [h.eq _ (isOrdinal_aleph1In.isTransitive _ hd ha)] at hn
  obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hm
  exact ZFSet.mem_inter.mpr
    ⟨ZFSet.mem_sdiff.mpr ⟨h₁, fun h ↦ hn (ZFSet.mem_inter.mpr ⟨h, h₂⟩)⟩, h₂⟩

/-- A pair of instructions with no conflicting intervals gives the two desired
constant readings on the actual branch. -/
theorem separate (hs : Separates V N c) (hp : Definable3 V P) (hq : Definable3 V Q)
    (ho : ∀ a ∈ W, ∀ d ∈ W, ∀ t, P a d t →
      ∀ a' ∈ W, ∀ d' ∈ W, ∀ t', Q a' d' t' →
        d ⊆ a' ∨ d' ⊆ a ∨ (a = a' ∧ t ≠ t')) :
    ∃ s ∈ N, s ⊆ ZFSet.omega ∧
      (∀ d ∈ W, ∀ a ∈ d, P a d (node b a) → Reads A a d s True) ∧
      ∀ d ∈ W, ∀ a ∈ d, Q a d (node b a) → Reads A a d s False := by
  obtain ⟨s, hv, hω, hy, hn⟩ := hs _ (traces_mem h.nodes h.rows hp) traces_sub
    _ (traces_mem h.nodes h.rows hq) traces_sub (by
      intro p hp q hq
      obtain ⟨-, _, -, a, ha, d, hd, hl, hu, ht, hp', rfl⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨-, _, -, a', ha', d', hd', hl', hu', ht', hq', rfl⟩ := ZFSet.mem_sep.mp hq
      exact h.tower.apart_fin hl hd hl' hd' hu ht hu' ht'
        (ho a ha d hd _ hp' a' ha' d' hd' _ hq'))
  refine ⟨s, hv, hω, fun d hd a ha hv ↦ ?_, fun d hd a ha hv ↦ ?_⟩
  · obtain ⟨k, hk, hh⟩ := hy _ (h.mem_traces (P := P) hd ha hv)
    exact ⟨_, ZFSet.omega_succ hk, fun m _ hkm hm hn ↦
      iff_true_intro (hh m (h.diff hd ha hm hn) (hkm (ZFSet.mem_insert _ _)))⟩
  obtain ⟨k, hk, hh⟩ := hn _ (h.mem_traces (P := Q) hd ha hv)
  exact ⟨_, ZFSet.omega_succ hk, fun m _ hkm hm hn ↦
    iff_false_intro fun hz ↦ ZFSet.notMem_empty _ (hh m
      (ZFSet.mem_inter.mpr ⟨h.diff hd ha hm hn, hz⟩) (hkm (ZFSet.mem_insert _ _)))⟩

end Rows

end TopologyByExample.Forcing.OrbitGap
