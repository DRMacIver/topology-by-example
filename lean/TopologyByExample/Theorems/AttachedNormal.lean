/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.RetractMetacompactness

/-!
# Covering properties of spaces with attached lines

Choose disjoint neighbourhoods first on the base and then on each fibre,
prescribing membership of zero to agree with the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

/-- The projection retracts the space with attached lines onto the zero section. -/
theorem metacompact [CountablyMetacompactSpace (AttachedLines X)] :
    CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_retract continuous_zeroSection continuous_base fun _ ↦ rfl

private theorem trace_open (U : X → Set ℝ) (ho : ∀ x, IsOpen (U x))
    {A : Set X} (ha : IsOpen A) (he : ∀ x, 0 ∈ U x ↔ x ∈ A) :
    IsOpen {p : AttachedLines X | p.height ∈ U p.base} := by
  refine (isOpen_sup (t₁ := coinduced zeroSection inferInstance)
    (t₂ := ⨆ x : X, coinduced (line x) inferInstance)).mpr ⟨isOpen_coinduced.mpr ?_,
      isOpen_iSup_iff.mpr fun x ↦ isOpen_coinduced.mpr (ho x)⟩
  change IsOpen {x : X | 0 ∈ U x}
  rwa [show {x : X | 0 ∈ U x} = A from Set.ext he]

private theorem adjust {a u : Set ℝ} (ha : a ⊆ u) (hu : IsOpen u) (P : Prop)
    (hp : 0 ∈ a ↔ P) : ∃ w ⊆ u, IsOpen w ∧ a ⊆ w ∧ (0 ∈ w ↔ P) := by
  by_cases h : P
  · exact ⟨u, Subset.rfl, hu, ha, iff_of_true (ha (hp.mpr h)) h⟩
  · exact ⟨u \ {0}, sdiff_subset, hu.sdiff isClosed_singleton,
      fun t ht ↦ ⟨ha ht, fun he ↦ h (hp.mp ((mem_singleton_iff.mp he) ▸ ht))⟩,
      iff_of_false (fun hh ↦ hh.2 rfl) h⟩

private theorem prescribed {a b : Set ℝ} (ha : IsClosed a) (hb : IsClosed b) (hd : Disjoint a b)
    {P Q : Prop} (hp : 0 ∈ a → P) (hq : 0 ∈ b → Q) (hpq : P → Q → False) :
    ∃ u v : Set ℝ, IsOpen u ∧ IsOpen v ∧ a ⊆ u ∧ b ⊆ v ∧ Disjoint u v ∧
      (0 ∈ u ↔ P) ∧ (0 ∈ v ↔ Q) := by
  let c (p : Prop) := {x : ℝ | x = 0 ∧ p}
  have hc (p) : IsClosed (c p) :=
    (Set.finite_singleton (0 : ℝ)).subset (show c p ⊆ {0} from fun _ h ↦ h.1) |>.isClosed
  have h : Disjoint (a ∪ c P) (b ∪ c Q) := by
    apply disjoint_left.mpr
    rintro t (hat | ⟨rfl, hpt⟩) (hbt | ⟨ht, hqt⟩)
    · exact disjoint_left.mp hd hat hbt
    · exact hpq (hp (ht ▸ hat)) hqt
    · exact hpq hpt (hq hbt)
    · exact hpq hpt hqt
  obtain ⟨u, v, hu, hv, au, bv, duv⟩ := normal_separation (ha.union (hc P)) (hb.union (hc Q)) h
  obtain ⟨s, hs, os, as', ps⟩ := adjust au hu P
    ⟨fun h ↦ h.elim hp And.right, fun h ↦ .inr ⟨rfl, h⟩⟩
  obtain ⟨t, ht, ot, bt, qt⟩ := adjust bv hv Q
    ⟨fun h ↦ h.elim hq And.right, fun h ↦ .inr ⟨rfl, h⟩⟩
  exact ⟨s, t, os, ot, subset_union_left.trans as', subset_union_left.trans bt,
    duv.mono hs ht, ps, qt⟩

/-- Attaching a line at every point of a normal space preserves normality. -/
theorem normal [NormalSpace X] : NormalSpace (AttachedLines X) := by
  constructor
  intro A B ha hb hd
  obtain ⟨s, t, hs, ht, has, hbt, dst⟩ := normal_separation
    (ha.preimage continuous_zeroSection) (hb.preimage continuous_zeroSection)
    (hd.preimage zeroSection)
  choose u v hu hv au bv duv pu qv using fun x ↦ prescribed (ha.preimage (continuous_line x))
    (hb.preimage (continuous_line x)) (hd.preimage (line x))
    (P := x ∈ s) (Q := x ∈ t) (fun h ↦ has (a := x) h) (fun h ↦ hbt (a := x) h)
    (fun h h' ↦ disjoint_left.mp dst h h')
  exact ⟨_, _, trace_open u hu hs pu, trace_open v hv ht qv, fun p h ↦ au p.base h,
    fun p h ↦ bv p.base h, disjoint_left.mpr fun {p} h h' ↦ disjoint_left.mp (duv p.base) h h'⟩

end TopologyByExample.AttachedLines
