/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Lists.Matrix

/-!
# The lists requirement on a finite power of the vertices

Apply the configuration lists property to the numbered matrix and
decode its slalom. On each tuple the departures from the limit are
then covered on a large set of rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLists

open TransitiveModel CaptureVertices CaptureTraces CaptureFrame
open PartitionForcing
open Capture.Trace (Alphabet Budget Numbering Large)
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X Y H S A B U J K L E F T m n p q r z t x y a b i j k l s u v : ZFSet.{u}}
  {R G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {c w d : ℕ → ℕ}

variable {D : ZFSet.{u}}

/-- One common slalom catches all departures from the filter limits on a
large set of rows, with that large set allowed to vary by tuple. -/
theorem JointRows.lists (hr : JointRows V X S m D H R) (hmv : M ⊆ V)
    (h : Base V X S) (hs : Sections V X) (hm : m ∈ ZFSet.omega)
    (hu : ∀ A ∈ U, A ⊆ D) (hl : Capture.Trace.Lists M V S (tests V X S) U D)
    (hc : Budget M c) (ha : Alphabet M Y H) :
    ∃ L, Slim V Y c L ∧ ∀ t ∈ tuples V X m, Large U fun l ↦
      ∀ p ∈ H, R l p t → p ∈ L ∨ Large U (fun k ↦ R k p t) := by
  obtain ⟨b, hb, hsize⟩ := ha.bound
  obtain ⟨β, hβ⟩ := hb.1
  obtain ⟨G, hn⟩ := Capture.Trace.numbering (hmv ha.values) (hmv ha.mem) ha.sub
    (hβ.mono hmv) hsize
  obtain ⟨e, he, he'⟩ := hr.matrix h hs hm (hmv ha.values) (hmv ha.mem) hn
  obtain ⟨L, hL, hfits⟩ := hl c hc b hb e he
  obtain ⟨W, hd, hp⟩ := hn.pull (hmv ha.values) hL
  refine ⟨W, hd, fun t ht ↦ ?_⟩
  have hts := h.tuples_sub hm ht
  obtain ⟨A, hA, hh⟩ := hfits _ hts
  refine ⟨A, hA, fun l hl p hy hyl ↦ ?_⟩
  obtain ⟨j, hj, y, hyv, rfl⟩ := ZFSet.mem_prod.mp (ha.sub hy)
  obtain ⟨a, ha', hga⟩ := hn.total j hj _ hyv hy
  have hen := (he' _ hts l (hu _ hA hl) _ hj _ ha').mpr
    ⟨ht, y, hyv, hy, hga, hyl⟩
  rcases hh l hl j hj a ha' hen with hL | ⟨T, ht, ht'⟩
  · exact .inl (hp _ hj _ hyv _ ha' hga hL)
  refine .inr ⟨T, ht, fun k hk ↦ ?_⟩
  obtain ⟨-, x, -, -, hg, h⟩ := (he' _ hts k (hu _ ht hk) _ hj _ ha').mp
    (ht' _ hk)
  exact hn.inj _ hj _ _ _ hg hga ▸ h

/-- The slalom for natural-number rows, indexed separately by column and value. -/
theorem Rows.lists (hr : Rows V X m H R) (hmv : M ⊆ V)
    (h : Base V X S) (hs : Sections V X) (hm : m ∈ ZFSet.omega)
    (hu : Narrow.IsUltra V U) (hl : Capture.Trace.Lists M V S (tests V X S) U)
    (hc : Budget M c) (ha : Alphabet M Y H) :
    ∃ L, Slim V Y c L ∧ ∀ t ∈ tuples V X m, Large U fun l ↦
      ∀ j ∈ ZFSet.omega, ∀ y, ZFSet.pair j y ∈ H → R l (ZFSet.pair j y) t →
        ZFSet.pair j y ∈ L ∨ Large U (fun k ↦ R k (ZFSet.pair j y) t) := by
  obtain ⟨L, hl, hh⟩ := (hr.joint h hs hm (hmv ha.mem)).lists hmv h hs hm
    (fun _ ha ↦ ((mem_powersetIn omega_mem).mp (hu.sub ha)).2) hl hc ha
  refine ⟨_, hl, fun t ht ↦ ?_⟩
  obtain ⟨A, hA, ha⟩ := hh t ht
  exact ⟨_, hA, fun _ hl _ _ _ hp ↦ ha _ hl _ hp⟩

end TopologyByExample.Forcing.CaptureLists
