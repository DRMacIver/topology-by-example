/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Representation
public import TopologyByExample.Forcing.LabelCovers.Build.Records
public import TopologyByExample.Forcing.LabelCovers.Build.Clip

/-!
# Stable approximations of finite tuples

A record gives a stable approximation in each coordinate. When two tuples
share a record, each coordinate difference of the represented sets is
represented by a small code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {n k b a s : ZFSet.{u}}

/-- A record of approximations with one extra binary place. -/
def Pattern (V : Set ZFSet.{u}) [TransitiveModel V] (n k b s : ZFSet.{u}) : Prop :=
  ∀ j ∈ n, ∃ T ∈ codes V, apply b j = label V T ∧
    Tiny (insert (fine k) (fine k)) (gap T (apply s j))

/-- In every coordinate a small error code represents the discrepancy. -/
def Near (V : Set ZFSet.{u}) [TransitiveModel V] (n k b a : ZFSet.{u}) : Prop :=
  ∀ j ∈ n, ∃ T ∈ codes V, Tiny (fine k) T ∧
    label V T = gap (apply b j) (apply a j)

theorem def_pattern (hn : n ∈ V) : Definable3 V (Pattern V n) := by
  have hm : codes V ∈ V := codes_mem
  have hp : points V ∈ V := points_mem
  unfold Pattern
  simp only [label, fine, gap, diff_eq]
  zfdef [def_tiny]

theorem def_near (hn : n ∈ V) : Definable3 V (Near V n) := by
  have hm : codes V ∈ V := codes_mem
  have hp : points V ∈ V := points_mem
  unfold Near
  simp only [label, fine, gap, diff_eq]
  zfdef [def_tiny]

theorem pattern_exists (hn : n ∈ V) (hb : b ∈ funsIn V n (labels V))
    (hk : k ∈ ZFSet.omega) : ∃ s ∈ funsIn V n (blocks V), Pattern V n k b s := by
  obtain ⟨hbm, hf⟩ := (mem_funsIn hn labels_mem).mp hb
  have hm : codes V ∈ V := codes_mem
  have hp : points V ∈ V := points_mem
  have hkm := trans (M := V) omega_mem hk
  obtain ⟨s, hs, hsf, he⟩ := exists_selector_of_definable hn blocks_mem
    (P := fun j S ↦ ∃ T ∈ codes V, apply b j = label V T ∧
      Tiny (insert (fine k) (fine k)) (gap T S))
    (by simp only [label, fine, gap, diff_eq]; zfdef [def_tiny]) (by
      intro j hj
      obtain ⟨T, ht, he⟩ := mem_labels.mp (apply_mem_codomain hf hj)
      obtain ⟨S, hs, h⟩ := (mem_codes.mp ht).approx _ (ZFSet.omega_succ (fine_mem hk))
      exact ⟨S, hs, T, ht, he, h⟩)
  exact ⟨s, (mem_funsIn hn blocks_mem).mpr ⟨hs, hsf⟩, he⟩

theorem Pattern.near (h : Pattern V n k b s) (h' : Pattern V n k a s)
    (hk : k ∈ ZFSet.omega) : Near V n k b a := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  intro j hj
  obtain ⟨T, ht, he, hm⟩ := h j hj
  obtain ⟨S, hs, he', hm'⟩ := h' j hj
  have hc := mem_codes.mp ht
  have hd := mem_codes.mp hs
  refine ⟨_, mem_codes.mpr (hc.both hd), Tiny.gap (m := i + 2) hm hm', ?_⟩
  rw [he, he', label_gap hc hd]

end TopologyByExample.Forcing.LabelCovers.Build
