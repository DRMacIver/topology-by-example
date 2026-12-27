/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Spacing
public import TopologyByExample.Theorems.DendriteCombs.Intermediate
public import TopologyByExample.Theorems.DendriteCombs.Windows
public import TopologyByExample.Theorems.DendriteCombs.Native

/-!
# Realizing simultaneous insertions in isolated dendrites

Compare successive blocks by labelled order embeddings, using
the better quasi ordering of side trees and of countable words. This
gives vacant intervals for simultaneous insertions. If the dendrite is
isolated, the extended comb itself then has a dense display there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteCombs

open BetterQuasiOrder DendriteIsolation

variable {X : Type} [TopologicalSpace X] {r z : X} [DendriteC2.Tree X]

namespace Survey

variable (S : Survey r z)

/-- The label comparison for the marked spine. -/
def Compares (i j : S.Site) : Prop := Nonempty (S.tooth i ↪o S.tooth j)

/-- Every label embeds into itself. -/
theorem refl (i : S.Site) : S.Compares i i :=
  ⟨OrderEmbedding.ofMapLEIff id fun _ _ ↦ Iff.rfl⟩

/-- The marked spine has better quasi ordered labels. -/
theorem labels : IsBQO S.Compares :=
  TreeEmbedding.Semilinear.family (T := fun i ↦ (S.tooth i).carrier) S.semilinear

/-- On every sufficiently late tail, one can re-embed the whole spine
while reserving the specified number of free blocks at each selected site. -/
theorem spaces (a : ℕ → S.Site) (ha : StrictMono a) :
    ∃ N, ∀ M ≥ N, ∀ w, Nonempty (Spacing S.Compares (fun i ↦ a (M + i)) w) := by
  obtain ⟨N, hN⟩ := repeats_tail S.labels S.refl
    (fun _ _ _ h g ↦ ⟨h.some.trans g.some⟩) a
  exact ⟨N, fun M hM ↦ (hN M hM).spacing
    (ha.comp (show StrictMono (M + ·) from fun _ _ h ↦ Nat.add_lt_add_left h M)) S.refl⟩

variable {a : ℕ → S.Site} {w : ℕ}

/-- Place the original side orders at the designated images of the sites. -/
def shifted (P : Spacing S.Compares a w) : Layout r z S.tooth where
  site i := (P.map i).val
  rises := fun _ _ h ↦ (S.line.lt _ _).mp (P.mono h)
  path i := (P.map i).path
  point i := S.sideVal (P.map i) ∘ (P.label i).some
  placed i := (S.native.placed _).comp (P.label i).some
  outside i x := S.native.outside _ ((P.label i).some x)
  lower i x := S.native.lower _ ((P.label i).some x)
  upper i _ h x := S.native.upper _ _ (P.mono h) ((P.label i).some x)

/-- A new layout fitting the reserved blocks gives a valid insertion. -/
theorem window (P : Spacing S.Compares a w) {L : Type} [LinearOrder L] {T : L → Tooth}
    {Q : Layout r z T} (n : ℕ)
    (h : Q.Inside (a (P.start n)).val (a (P.start n + w)).val) :
    Layout.Window (S.shifted P) (a n) Q :=
  Layout.window_of_inside h (fun i x ↦ S.wing _ ((P.label i).some x))
    (fun i hi ↦ ((S.line.lt _ _).mp (P.lower n i hi)).le)
    ((S.line.lt _ _).mp (P.upper n)).le

/-- In an isolated dendrite any simultaneous insertions fitting the free
blocks appear in a dense display in the original space. -/
theorem extend_display (hX : DendriteSpace X) (hx : Isolated X)
    {K L : Type} [LinearOrder K] [LinearOrder L] [DenselyOrdered L] [NoMaxOrder L]
    (a : ℕ ↪o S.Site) (P : Spacing S.Compares a w) (f : K ↪o ℕ) (U : K → L → Tooth)
    (h : ∀ k, ∃ Q : Layout r z (U k),
      Q.Inside (a (P.start (f k))).val (a (P.start (f k) + w)).val) :
    ∃ p : X, ∃ b : Comb (Extended.teeth (f.trans a) S.tooth U) → X, Display p b := by
  choose Q hQ using h
  obtain ⟨B⟩ := (S.shifted P).insert (f.trans a) Q fun k ↦ S.window P (f k) (hQ k)
  exact comb_display hX hx S.native_cuts B.placement (Extended.original _ _ _)

end Survey

end TopologyByExample.DendriteCombs
