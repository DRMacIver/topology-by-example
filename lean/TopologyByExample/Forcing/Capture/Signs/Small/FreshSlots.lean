/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Coordinates
public import TopologyByExample.Forcing.Capture.Signs.Small.EarlyOps
public import TopologyByExample.Forcing.Capture.Signs.Small.Shades
import Mathlib.Data.Set.Finite.Powerset

/-!
# Only finitely many signs on each list are fixed

At one parameter the free supports in an array have only
finitely many possibilities. A label can be reconstructed from
its free support and its slot, so finitely many occupied slots
decide only finitely many labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

variable {x y z W v : ZFSet.{u}} {l : ℕ → ZFSet.{u}}

variable {R C : ZFSet.{u}} {s : Finset ℕ} {u : ℕ → ZFSet.{u}}

open Germ Partition

variable {E g b : ZFSet.{u}}

/-- Every sketch decides finitely many signs on the list. -/
def Fresh (W R : ZFSet.{u}) (l : ℕ → ZFSet.{u}) :=
  ∀ p, Sketch W p → {i | SetAt W R p (l i)}.Finite

omit [TransitiveModel V] in
theorem fresh_of_supported (f : Frame V S X B) (ht : t ∈ S)
    (hr : ZFSet.IsFunc S ZFSet.omega R)
    (hh : ∀ x ∈ S, atLetter b (anchor f D x) (apply R x) = x)
    (hl : ∀ i, l i ∈ S) (hs : ∀ i, Supported f D t (l i))
    (hi : Function.Injective l) : Fresh W R l := by
  intro p hp
  let name (i : ℕ) := ({z | z ∈ anchor f D (l i)}, apply R (l i))
  refine Set.Finite.of_finite_image (f := name)
    (((f.finite ht).powerset.prod hp.occupied).subset ?_) ?_
  · rintro _ ⟨i, hi, rfl⟩
    refine ⟨fun z hz ↦ ?_, (setAt_iff hr hp (hl i)).mp hi⟩
    obtain ⟨hz, hn⟩ := (anchor_iff f (hl i)).mp hz
    exact (hs i z hz).resolve_left hn
  · intro i _ j _ he
    have e₁ : anchor f D (l i) = anchor f D (l j) :=
      ZFSet.ext fun z ↦ Set.ext_iff.mp (congrArg Prod.fst he) z
    have e₂ : apply R (l i) = apply R (l j) := congrArg Prod.snd he
    exact hi ((hh _ (hl i)).symm.trans (by rw [e₁, e₂, hh _ (hl j)]))

/-- A single assignment of slots works for all the indicated earlier arrays. -/
theorem fresh_slots (f : Frame V S X B) (hs : Stored V S B)
    (he : E ∈ V) (hc : IsCountableIn V E) :
    ∃ R ∈ B, ZFSet.IsFunc S ZFSet.omega R ∧ ∀ v ∈ E,
      Basis S B S v → ∀ t ∈ S, Fresh (core f) R (seq v t) := by
  obtain ⟨D, hd, hh⟩ := common_constants f hs he hc
  obtain ⟨b, hb, hl⟩ := basis f hs (full_test f.alg) f.alg.nat hd
  obtain ⟨R, hr, hf, he⟩ := place_graph f hd hb hl
  exact ⟨_, hr, hf, fun _ hv h t ht ↦ fresh_of_supported f ht hf he
    (h.seq_mem ht) (hh _ hv h.toArray _ ht) (h.inj ht)⟩

end Origin

end TopologyByExample.Forcing.CaptureSmall
