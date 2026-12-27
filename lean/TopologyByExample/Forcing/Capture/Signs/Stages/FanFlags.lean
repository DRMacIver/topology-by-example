/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Equality
public import TopologyByExample.Forcing.Capture.Frame.Events.ConfigurationEvents
public import TopologyByExample.Forcing.Capture.Signs.Exams.ArrayCode

/-!
# The indicator of a named test

The indicator of a named Borel test is a Borel array of names of natural numbers. It
takes the value `0` where the test happens and the value `1` elsewhere.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureFrame CaptureTraces ForcingPoset
open Capture.Trace CaptureSmall CaptureSmall.Germ

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {S X T E z j p w : ZFSet.{u}}

/-- The array which is `0` where `E` happens and `1` where `E'` happens. -/
def flags (P S E E' : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∃ p ∈ P, ∃ w ∈ S, ∃ j ∈ ZFSet.omega, ∃ z ∈ S, ∃ x ∈ S, ∃ c ∈ S,
    x = ZFSet.pair w j ∧ c = ZFSet.pair x z ∧ u = ZFSet.pair p c ∧
      ((z = ∅ ∧ ZFSet.pair p w ∈ E) ∨ (z = insert ∅ ∅ ∧ ZFSet.pair p w ∈ E'))) (ZFSet.prod P S)

private theorem at_flags {P E' : ZFSet.{u}} (b : Base M.carrier X S) (hw : w ∈ S)
    (hj : j ∈ ZFSet.omega) (hz : z ∈ S) :
    At (flags P S E E') p (ZFSet.pair (ZFSet.pair w j) z) ↔ p ∈ P ∧
      ((z = ∅ ∧ At E p w) ∨ (z = insert ∅ ∅ ∧ At E' p w)) := by
  have hx := b.domain.pair hw (b.domain.nat hj)
  have hc := b.domain.pair hx hz
  unfold At flags
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, p', hp, w', -, j', -, z', -, _, -, _, -, rfl, rfl, he, h⟩
    simp only [ZFSet.pair_inj] at he
    obtain ⟨rfl, ⟨rfl, rfl⟩, rfl⟩ := he
    exact ⟨hp, h⟩
  exact fun ⟨hp, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hc⟩, p, hp, w, hw, j, hj, z, hz, _, hx, _, hc,
    rfl, rfl, rfl, h⟩

private theorem happens_flags (b : Base M.carrier X S) (hE : CaptureEvents.Code Q S E)
    (y : Q.Generics) (hw : w ∈ S) (hj : j ∈ ZFSet.omega) (hz : z ∈ S) :
    Happens (flags Q.P S E (opposite Q S E)) y.val (ZFSet.pair (ZFSet.pair w j) z) ↔
      (z = ∅ ∧ Happens E y.val w) ∨ (z = insert ∅ ∅ ∧ ¬ Happens E y.val w) := by
  rw [← happens_opposite b.mem_S hE y.property hw]
  unfold Happens
  simp only [at_flags b hw hj hz]
  constructor
  · rintro ⟨p, hp, -, h⟩
    exact h.imp (fun h ↦ ⟨h.1, p, hp, h.2⟩) fun h ↦ ⟨h.1, p, hp, h.2⟩
  rintro (⟨h, p, hp, h'⟩ | ⟨h, p, hp, h'⟩)
  · exact ⟨p, hp, y.property.subset hp, .inl ⟨h, h'⟩⟩
  exact ⟨p, hp, y.property.subset hp, .inr ⟨h, h'⟩⟩

private theorem flags_eq (b : Base M.carrier X S) (hE : CaptureEvents.Code Q S E)
    (y : Q.Generics) : eval S (flags Q.P S E (opposite Q S E)) y.val =
      ZFSet.sep (fun c ↦ ∃ w ∈ S, ∃ j ∈ ZFSet.omega, ∃ z ∈ S, c = ZFSet.pair (ZFSet.pair w j) z ∧
        ((z = ∅ ∧ w ∈ eval S E y.val) ∨ (z = insert ∅ ∅ ∧ w ∉ eval S E y.val))) S := by
  ext c
  unfold eval
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hc ↦ ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨p, -, hp⟩ := id h
    obtain ⟨-, p, -, w, hw, j, hj, z, hz, _, -, _, -, rfl, rfl, he, -⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨w, hw, j, hj, z, hz, rfl, ?_⟩
    simpa only [ZFSet.mem_sep, hw, true_and] using (happens_flags b hE y hw hj hz).mp h
  rintro ⟨w, hw, j, hj, z, hz, rfl, h⟩
  refine (happens_flags b hE y hw hj hz).mpr ?_
  simpa only [ZFSet.mem_sep, hw, true_and] using h

/-- The indicator of a named test is an array of names. -/
theorem flags_array (b : Base M.carrier X S) (hs : Sections M.carrier X)
    (hsec : ∀ y : Q.Generics, Sections (M.extend _ y.property).carrier X)
    (hE : Named Q S (tests M.carrier X S) E) (hT : ZFSet.omega ⊆ T) :
    ArrayCode Q X S T (flags Q.P S E (opposite Q S E)) ∧ ∀ y : Q.Generics, ∀ w ∈ S, ∀ j,
      seq (eval S (flags Q.P S E (opposite Q S E)) y.val) w j = ∅ ↔ Happens E y.val w := by
  have hcode := hE.toCode
  have h₀ := b.domain.empty
  have h₁ := b.domain.nat (zfNat_mem_omega 1)
  change insert ∅ ∅ ∈ S at h₁
  have hne : (∅ : ZFSet.{u}) ≠ insert ∅ ∅ := fun h ↦
    ZFSet.notMem_empty ∅ ((congrArg (fun s ↦ ∅ ∈ s) h).mpr (ZFSet.mem_insert _ _))
  have hc : CaptureEvents.Code Q S (flags Q.P S E (opposite Q S E)) := by
    refine ⟨?_, ZFSet.sep_subset, fun p q c hqp hp ↦ ?_⟩
    · have hE := hcode.mem
      have hO := (opposite_code Q b.mem_S hE).mem
      have hP := Q.P_mem
      have hS := b.mem_S
      have h₁ := trans hS h₁
      generalize opposite Q S E = E' at hO ⊢
      unfold flags
      generalize (insert ∅ ∅ : ZFSet.{u}) = o at h₁ ⊢
      exact sep_mem_of_definable (by zfdef) (prod_mem hP hS)
    obtain ⟨-, p, -, w, hw, j, hj, z, hz, _, -, _, -, rfl, rfl, he, -⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine (at_flags b hw hj hz).mpr ⟨hqp.mem_left, ((at_flags b hw hj hz).mp hp).2.imp
      (And.imp_right (hcode.down hqp))
      (And.imp_right ((opposite_code Q b.mem_S hcode.mem).down hqp))⟩
  have key (y : Q.Generics) : Germ.Array S (tests (M.extend _ y.property).carrier X S)
      (eval S (flags Q.P S E (opposite Q S E)) y.val) := by
    have hy : M.carrier ⊆ (M.extend _ y.property).carrier :=
      subset_genericExtension _ y.property.one_mem
    have a := (b.lift hy).algebra (hsec y)
    have hω := ((b.lift hy).frame (hsec y)).naturals
    have he : eval S E y.val ∈ tests (M.extend _ y.property).carrier X S :=
      ((configuration_iff b hs).mp hE).2 _ y.property
    refine ⟨?_, fun c hc ↦ ?_, fun x hx ↦ ?_⟩
    · rw [flags_eq b hcode y]
      generalize eval S E y.val = e at he ⊢
      refine Unary.test (P := fun c ↦ ∃ w ∈ S, ∃ j ∈ ZFSet.omega, ∃ z ∈ S,
        c = ZFSet.pair (ZFSet.pair w j) z ∧ ((z = ∅ ∧ w ∈ e) ∨ (z = insert ∅ ∅ ∧ w ∉ e))) ?_
      trace_def a
    · rw [flags_eq b hcode y] at hc
      obtain ⟨-, w, hw, j, hj, z, hz, rfl, -⟩ := ZFSet.mem_sep.mp hc
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hw, hj⟩, hz⟩
    obtain ⟨w, hw, j, hj, rfl⟩ := ZFSet.mem_prod.mp hx
    have hh {z} (hz : z ∈ S) := happens_flags (z := z) b hcode y hw hj hz
    have hm {z} (h : ZFSet.pair (ZFSet.pair w j) z ∈
        eval S (flags Q.P S E (opposite Q S E)) y.val) :
        z ∈ S ∧ ((z = ∅ ∧ Happens E y.val w) ∨ (z = insert ∅ ∅ ∧ ¬ Happens E y.val w)) := by
      have hz := (b.domain.projections (ZFSet.mem_sep.mp h).1).2
      rw [unpack_pair] at hz
      exact ⟨hz, (hh hz).mp (ZFSet.mem_sep.mp h).2⟩
    by_cases h : Happens E y.val w
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨b.domain.pair (b.domain.pair hw (b.domain.nat hj)) h₀,
        (hh h₀).mpr (.inl ⟨rfl, h⟩)⟩, fun z hz ↦ ?_⟩
      exact ((hm hz).2.resolve_right fun h' ↦ h'.2 h).1
    refine ⟨_, ZFSet.mem_sep.mpr ⟨b.domain.pair (b.domain.pair hw (b.domain.nat hj)) h₁,
      (hh h₁).mpr (.inr ⟨rfl, h⟩)⟩, fun z hz ↦ ?_⟩
    exact ((hm hz).2.resolve_left fun h' ↦ h h'.2).1
  have hv (y : Q.Generics) (w) (hw : w ∈ S) (j : ℕ) :=
    (happens_flags b hcode y hw (zfNat_mem_omega j) ((key y).seq_mem hw j)).mp
      (hc.eval_iff.mp (((key y).at_iff hw (zfNat_mem_omega j)).mpr rfl))
  refine ⟨⟨hc, key, fun y w hw j ↦ ?_⟩, fun y w hw j ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · rcases hv y w hw j with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h]
    · exact hT ZFSet.omega_zero
    exact hT (zfNat_mem_omega 1)
  · exact ((hv y w hw j).resolve_right fun h' ↦ hne (h.symm.trans h'.1)).2
  exact ((hv y w hw j).resolve_right fun h' ↦ h'.2 h).1

end TopologyByExample.Forcing.CaptureEvents
