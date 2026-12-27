/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Combine

/-!
# Choosing representatives of a measurable partition

For an equivalence relation on configurations, a countable supply of constants
suffices to realize the common free support of each class. Begin with a
representative using as few free vertices as possible. Whenever a free vertex
is missing from another representative, substitute a fresh constant in the
pair of representatives. This would give a strict improvement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Partition

section

omit [TransitiveModel V]

variable {E : ZFSet.{u} → ZFSet.{u} → Prop} {x y z D : ZFSet.{u}}

/-- An equivalence relation on the configurations. -/
structure Related (S : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Reflexivity. -/
  refl : ∀ ⦃x⦄, x ∈ S → E x x
  /-- Symmetry. -/
  symm : ∀ ⦃x y⦄, x ∈ S → y ∈ S → E x y → E y x
  /-- Transitivity. -/
  trans : ∀ ⦃x y z⦄, x ∈ S → y ∈ S → z ∈ S → E x y → E y z → E x z

variable (F : Frame V S X B)

/-- Vertices used by a configuration, apart from the designated constants. -/
def anchor (D x : ZFSet.{u}) := ZFSet.sep (fun z ↦ z ∈ F.supp x ∧ z ∉ D) X

/-- Membership in the anchor. -/
theorem anchor_iff (hx : x ∈ S) : z ∈ anchor F D x ↔ z ∈ F.supp x ∧ z ∉ D :=
  ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ F.atom hx h.1)

/-- The anchor is a configuration. -/
theorem anchor_mem (hx : x ∈ S) : anchor F D x ∈ S :=
  F.alg.finite ((F.finite hx).subset fun _ h ↦ ((anchor_iff F hx).mp h).1)
    fun _ h ↦ F.vertex (ZFSet.mem_sep.mp h).1

/-- The anchor can be read uniformly. -/
theorem anchor_graph (hD : Constants V X B D) :
    Binary S B fun x u ↦ u = anchor F D x := by
  have h := F.alg
  have hd := hD.test
  have hr : Binary S B fun x u ↦ ∀ z ∈ S, z ∈ u ↔ z ∈ F.supp x ∧ z ∉ D := by
    trace_def h [F.occurs]
  refine Read.of_iff h.toDomain hr fun ρ hρ ↦ ⟨fun ht ↦ ?_, fun he z _ ↦ ?_⟩
  · exact ZFSet.ext fun z ↦ ⟨fun hz ↦ (anchor_iff F (hρ 0)).mpr
      ((ht z (h.trans (hρ 1) hz)).mp hz), fun hz ↦
      (ht z (F.vertex (ZFSet.mem_sep.mp hz).1)).mpr ((anchor_iff F (hρ 0)).mp hz)⟩
  · rw [he, anchor_iff F (hρ 0)]

/-- All vertices outside the constants occur in the anchor. -/
theorem in_anchor (hx : x ∈ S) (hz : z ∈ F.supp x) :
    z ∈ D ∨ z ∈ F.supp (anchor F D x) := by
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  have ha := anchor_mem (D := D) F hx
  have hsmall : Small S (anchor F D x) :=
    ⟨(F.finite hx).subset fun _ h' ↦ ((anchor_iff F hx).mp h').1, F.alg.trans ha⟩
  rw [F.members hsmall]
  exact ⟨z, (anchor_iff F hx).mpr ⟨hz, h⟩, by simp [F.singleton (F.atom hx hz)]⟩

/-- The free vertices of a representative occur throughout its class. -/
def Least (D : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → Prop) (x : ZFSet.{u}) : Prop :=
  ∀ y ∈ S, E x y → anchor F D x ⊆ anchor F D y

/-- Being a minimal representative is a test. -/
theorem least_test (hD : Constants V X B D) (he : Binary S B E) :
    Unary S B (Least F D E) := by
  have h := F.alg
  have hg := anchor_graph F hD
  have h' : Unary S B fun x ↦ ∀ y ∈ S, E x y → ∀ u ∈ S, u = anchor F D x →
      ∀ v ∈ S, v = anchor F D y → ∀ z ∈ S, z ∈ u → z ∈ v := by
    trace_def h [hg, he]
  refine Read.of_iff h.toDomain h' fun ρ hρ ↦ ⟨fun ht y hy he z hz ↦ ?_,
    fun hh y hy he u _ hu v _ hv z _ hz ↦ ?_⟩
  · exact ht y hy he _ (anchor_mem F (hρ 0)) rfl _ (anchor_mem F hy) rfl _
      (F.vertex (ZFSet.mem_sep.mp hz).1) hz
  · subst u v
    exact hh y hy he hz

end

variable {E : ZFSet.{u} → ZFSet.{u} → Prop} (F : Frame V S X B)

/-- A single supply of constants gives a minimal representative in each class. -/
theorem kernel (hr : Related S E) (he : Binary S B E) :
    ∃ D, Constants V X B D ∧ ∀ x ∈ S, ∃ y ∈ S, E x y ∧ Least F D E y := by
  classical
  have h := F.alg
  have hu : Unary S B fun u ↦ E (unpack u).1 (unpack u).2 := by trace_def h [he]
  obtain ⟨D, hd, -, hs⟩ := F.substitute _ F.no_constants _ hu
  refine ⟨D, hd, fun x hx ↦ ?_⟩
  let size (a : ZFSet.{u}) := {z | z ∈ anchor F D a}.ncard
  have hex : ∃ n, ∃ y ∈ S, E x y ∧ size y = n := ⟨_, _, hx, hr.refl hx, rfl⟩
  obtain ⟨y, hy, he, hy'⟩ := Nat.find_spec hex
  refine ⟨_, hy, he, fun u hu hyu z hz ↦ ?_⟩
  obtain ⟨hz', hzd⟩ := (anchor_iff F hy).mp hz
  have hzx := F.atom hy hz'
  refine (anchor_iff F hu).mpr ⟨?_, hzd⟩
  by_contra hno
  obtain ⟨d, hdd, hdf, hm⟩ := hs _ (h.pair hy hu) z hzx hzd (by simpa using hyu)
  rw [F.pair hy hu] at hdf
  have hdx := hd.sub hdd
  rw [F.swap_pair hzx hdx hy hu, F.fixed hzx hdx hu hno (fun he ↦ hdf (.inr he)),
    unpack_pair] at hm
  let v := F.swap z d y
  have hv : v ∈ S := F.moved (F.vertex hzx) (F.vertex hdx) hy
  have hmin : size y ≤ size v := hy'.le.trans (Nat.find_min' hex
    ⟨v, hv, hr.trans hx hu hv (hr.trans hx hy hu he hyu) (hr.symm hv hu hm), rfl⟩)
  have hs' : {t | t ∈ anchor F D v} ⊂ {t | t ∈ anchor F D y} := by
    have hh (t) (ht : t ∈ anchor F D v) : t ∈ anchor F D y ∧ t ≠ z := by
      obtain ⟨ht', hn⟩ := (anchor_iff F hv).mp ht
      rcases F.replace hzx hdx hy (fun e ↦ hdf (.inl e)) ht' with e | h'
      · exact (hn ((show t = d from e).symm ▸ hdd)).elim
      exact ⟨(anchor_iff F hy).mpr ⟨h'.1, hn⟩, h'.2⟩
    exact ⟨fun _ ht ↦ (hh _ ht).1, fun hh' ↦ (hh z (hh' hz)).2 rfl⟩
  exact (not_lt_of_ge hmin) (Set.ncard_lt_ncard hs'
    ((F.finite hy).subset fun _ h' ↦ ((anchor_iff F hy).mp h').1))

end Partition

end TopologyByExample.Forcing.CaptureSmall
