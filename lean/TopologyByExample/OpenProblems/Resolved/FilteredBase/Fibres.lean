/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilteredBase.Projection
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic

/-!
# Fibre compactness and separation for the space of words

The inverse image of a point is a product of one-point compactifications
of discrete sets. The same word tests also separate different points in a
single fibre by disjoint open sets in the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.FilteredBase

open Opit1MobiOrderedCpMauldin
open scoped _root_.OnePoint

variable {Y J : Type} [TopologicalSpace Y] {m : Marking Y J}

instance : TopologicalSpace (Word J) := ⊥
instance : DiscreteTopology (Word J) := ⟨rfl⟩

/-- The discrete set of allowed nonempty words. -/
abbrev Atom (A : Set J) (d : Option J) := {w : Word J // Legal A d w}

/-- Forget the proof that a word is allowed. -/
def decode {A : Set J} {d : Option J} : OnePoint (Atom A d) → Option (Word J) :=
  OnePoint.rec none fun w ↦ some w.val

theorem valid_decode {A : Set J} {d : Option J} (x : OnePoint (Atom A d)) :
    Valid A d (decode x) := by
  induction x using OnePoint.rec with
  | infty => exact fun _ h ↦ nomatch h
  | coe w => exact fun _ h ↦ Option.some.inj h ▸ w.property

private theorem skip_unique {A : Set J} {d : Option J} {v : Word J} (hd : d = some v.last)
    (w : Atom A d) (h : ¬ (Probe.skip v).Holds d (some w.val)) : v = w.val := by
  have hv := required (u := some w.val) (A := A)
    (fun _ he ↦ Option.some.inj he ▸ w.property) hd
  have hi := starts_some.mp (not_not.mp (fun hn ↦ h ⟨hv, hn⟩))
  exact hi.eq (Option.some.inj (hd.symm.trans (w.property.2.resolve_left (by simp [hd]))))

theorem probe_open (A : Set J) (d : Option J) (p : Probe J) :
    IsOpen {x : OnePoint (Atom A d) | p.Holds d (decode x)} := by
  refine OnePoint.isOpen_def.mpr ⟨fun h ↦ Set.Subsingleton.finite ?_ |>.isCompact,
    isOpen_discrete _⟩
  change p.Holds d none at h
  intro v hv w hw
  change ¬ p.Holds d (some v.val) at hv
  change ¬ p.Holds d (some w.val) at hw
  apply Subtype.ext
  cases p with
  | see a =>
    exact (hv (required (A := A) (u := some v.val)
      (fun _ he ↦ Option.some.inj he ▸ v.property) h)).elim
  | initial t => obtain ⟨_, e, -⟩ := h; cases e
  | skip t => exact (skip_unique h.1 v hv).symm.trans (skip_unique h.1 w hw)
  | exactWord t => cases h.2
  | exceptWord t =>
    have ev : some v.val = some t := not_not.mp fun hn ↦ hv ⟨h.1, hn⟩
    have ew : some w.val = some t := not_not.mp fun hn ↦ hw ⟨h.1, hn⟩
    exact Option.some.inj (ev.trans ew.symm)

/-- Choose a word independently at each level. -/
def fibre (m : Marking Y J) (y : Y)
    (x : ∀ i, OnePoint (Atom (m.active y) (m.demand y i))) : Stage m :=
  ⟨y, fun i ↦ decode (x i), fun i ↦ valid_decode (x i)⟩

theorem continuous_fibre (m : Marking Y J) (y : Y) : Continuous (fibre m y) := by
  refine continuous_generateFrom_iff.mpr ?_
  rintro _ (⟨⟨i, a⟩, rfl⟩ | ⟨⟨i, p⟩, rfl⟩)
  · exact (sub_open m i a).preimage (continuous_const (y := y))
  by_cases h : p.names ⊆ m.active y
  · simpa only [preimage, window, fibre, mem_ofPred_eq, h, true_and] using
      (probe_open (m.active y) (m.demand y i) p).preimage
        (continuous_apply (A := fun j ↦ OnePoint (Atom (m.active y) (m.demand y j))) i)
  simp [preimage, window, fibre, h]

theorem compact_pt (m : Marking Y J) (y : Y) :
    IsCompact ((Stage.pt : Stage m → Y) ⁻¹' {y}) := by
  suffices range (fibre m y) = (Stage.pt : Stage m → Y) ⁻¹' {y} from
    this ▸ isCompact_range (continuous_fibre m y)
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    rfl
  intro h
  change z.pt = y at h
  subst y
  have ex (i : ℕ) : ∃ w : OnePoint (Atom (m.active z.pt) (m.demand z.pt i)),
      decode w = z.line i := by
    cases hw : z.line i with
    | none => exact ⟨∞, rfl⟩
    | some v => exact ⟨↑(⟨v, z.valid i v hw⟩ : Atom _ _), rfl⟩
  choose x hx using ex
  exact ⟨x, Stage.ext rfl (funext hx)⟩

private theorem separate_word {z t : Stage m} (h : z.pt = t.pt) {i : ℕ} {w : Word J}
    (hz : z.line i = some w) (ht : t.line i ≠ some w) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ z ∈ U ∧ t ∈ V ∧ Disjoint U V := by
  obtain ⟨ha, hd⟩ := z.valid i w hz
  have hb : w.letters ⊆ m.active t.pt := h ▸ ha
  rcases hd with hd | hd
  · exact ⟨_, _, window_open m i (.exactWord w), window_open m i (.exceptWord w),
      ⟨ha, hd, hz⟩, ⟨hb, h ▸ hd, ht⟩, disjoint_left.mpr fun _ hx hy ↦ hy.2.2 hx.2.2⟩
  have he : m.demand t.pt i = some w.last := h ▸ hd
  refine ⟨_, _, window_open m i (.initial w), window_open m i (.skip w),
    ⟨ha, w, hz, w.initial_self⟩, ⟨hb, required (t.valid i) he, ?_⟩,
    disjoint_left.mpr fun _ hx hy ↦ hy.2.2 hx.2⟩
  rintro ⟨v, hv, hs⟩
  have hd' := (t.valid i v hv).2.resolve_left (by simp [he])
  exact ht (hv.trans (congrArg some (hs.eq (Option.some.inj (he.symm.trans hd'))).symm))

theorem separate {z t : Stage m} (h : z.pt = t.pt) (hne : z ≠ t) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ z ∈ U ∧ t ∈ V ∧ Disjoint U V := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (show z.line ≠ t.line from fun e ↦ hne (Stage.ext h e))
  cases hz : z.line i with
  | some w => exact separate_word h hz (fun e ↦ hi (hz.trans e.symm))
  | none =>
    cases ht : t.line i with
    | none => exact (hi (hz.trans ht.symm)).elim
    | some w =>
      obtain ⟨U, V, hu, hv, ht', hz', hd⟩ := separate_word h.symm ht (by simp [hz])
      exact ⟨V, U, hv, hu, hz', ht', hd.symm⟩

instance [T1Space Y] : T1Space (Stage m) := by
  refine t1Space_iff_exists_open.mpr fun y z hn ↦ ?_
  by_cases hx : y.pt = z.pt
  · obtain ⟨U, V, hu, _, hy, hz, hd⟩ := separate hx hn
    exact ⟨U, hu, hy, fun h ↦ disjoint_left.mp hd h hz⟩
  exact ⟨_, isOpen_compl_singleton.preimage (continuous_pt m), hx, fun h ↦ h rfl⟩

instance [T2Space Y] : T2Space (Stage m) := by
  refine (t2Space_iff _).mpr fun y z hn ↦ ?_
  by_cases hx : y.pt = z.pt
  · exact separate hx hn
  obtain ⟨U, V, hu, hv, hy, hz, hd⟩ := t2_separation hx
  exact ⟨_, _, hu.preimage (continuous_pt m), hv.preimage (continuous_pt m), hy, hz,
    hd.preimage _⟩

/-- The second map out of the four, counting from the target. -/
theorem bicompact_pt (m : Marking Y J) : IsOpenBicompactMap (Stage.pt : Stage m → Y) := by
  refine ⟨continuous_pt m, open_pt m, surjective_pt m, fun x ↦ ⟨compact_pt m x, ?_⟩⟩
  refine (t2Space_iff _).mpr fun y z hn ↦ ?_
  have hx : y.val.pt = z.val.pt := (show y.val.pt = x from y.property).trans
    (show z.val.pt = x from z.property).symm
  obtain ⟨U, V, hu, hv, hy, hz, hd⟩ := separate hx (fun he ↦ hn (Subtype.ext he))
  exact ⟨_, _, hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal,
    hy, hz, hd.preimage _⟩

end TopologyByExample.OpenProblems.Resolved.FilteredBase
