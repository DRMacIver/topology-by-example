/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.RecordNames
public import TopologyByExample.Forcing.Capture.Signs.Small.JointRows
public import TopologyByExample.Forcing.Capture.Signs.Small.JointCheck

/-!
# Recording finite requests over a cone

At the common parameter, pair each moving name with its support
list and each field with its basis. The marking of the first list
is well defined by agreement of the signs on equal germs. Finiteness
gives all the simultaneous bounds required by the template.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open Filter TransitiveModel PartitionForcing Capture.Trace CaptureVertices Germ Program
open Diagram (Name Field Matches Near Compatible Separated)
open Check (BasisAt basis_iff)

variable {S B L W U t q : ZFSet.{u}} {N : Device.{u}}
  {σ : Name.{u} → Prop} {A : Set (Name.{u})} {H : Set (Field.{u})} {d : ℕ}

theorem record_names (p : LetterFilter U S) (hc : Compatible U σ)
    (ha : A.Finite) (hs : Separated U A) (hm : ∀ F ∈ A, Moves S B L W U F)
    (ht : ∀ F ∈ A, Names S B L W F t) :
    ∃ a c, Small (ZFSet.prod L L) a ∧ Small (ZFSet.prod L L) c ∧
      (∀ x ∈ a, (unpack x).1 ∈ arraysOn S B S ∧ BasisAt S B W (unpack x).2) ∧
      (∀ x ∈ a, Supported S (unpack x).2 t (unpack x).1 t) ∧
      (Large U fun z ↦ ∀ x ∈ a, ∀ y ∈ a,
        atLetter (unpack x).1 t z = atLetter (unpack y).1 t z → x = y) ∧
      (∀ x ∈ a, ∀ y ∈ S, Large U fun z ↦ atLetter (unpack x).1 t z ≠ y) ∧
      ∀ Z, ∀ z ∈ S, (∀ x ∈ a, atLetter (unpack x).1 t z ∈ Z ↔ x ∈ c) →
        ∀ F ∈ A, Matches σ Z F z := by
  classical
  choose! f hf hh he using fun F hF ↦ (ht F hF).1
  choose! v hv hb hu using fun F hF ↦ (ht F hF).2
  let g := fun F ↦ ZFSet.pair (f F) (v F)
  have hg : ∀ F ∈ A, g F ∈ ZFSet.prod L L := fun _ hF ↦
    ZFSet.pair_mem_prod.mpr ⟨hf _ hF, hv _ hF⟩
  obtain ⟨a, ha', ha''⟩ := Diagram.collect ha hg
  let C := {F ∈ A | σ F}
  obtain ⟨c, hc', hc''⟩ := Diagram.collect (ha.subset (show C ⊆ A from fun _ h ↦ h.1))
    (f := g) fun _ h ↦ hg _ h.1
  refine ⟨_, _, ha', hc', ?_, ?_, (p.large _).mpr ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨F, hF, rfl⟩ := (ha'' _).mp hx
    simp only [g, unpack_pair]
    exact ⟨hh _ hF, basis_iff.mpr (hb _ hF)⟩
  · intro x hx
    obtain ⟨F, hF, rfl⟩ := (ha'' _).mp hx
    simp only [g, unpack_pair, supported_iff]
    exact fun z hz ↦ (he _ hF _ hz).symm ▸ hu _ hF _ hz
  · refine ha'.1.eventually_all.mpr fun x hx ↦ ha'.1.eventually_all.mpr fun y hy ↦ ?_
    obtain ⟨F, hF, rfl⟩ := (ha'' _).mp hx
    obtain ⟨G, hG, rfl⟩ := (ha'' _).mp hy
    by_cases h : F = G
    · exact Eventually.of_forall fun _ _ ↦ congrArg g h
    refine (p.support.and ((p.large _).mp (hs _ hF _ hG h))).mono fun z h' eq ↦ ?_
    simp only [g, unpack_pair, he _ hF _ h'.1, he _ hG _ h'.1] at eq
    exact (h'.2 eq).elim
  · intro x hx y hy
    obtain ⟨F, hF, rfl⟩ := (ha'' _).mp hx
    refine (p.large _).mpr ((p.support.and ((p.large _).mp ((hm _ hF).moves _ hy))).mono
      fun z h ↦ ?_)
    simp only [g, unpack_pair, he _ hF _ h.1]
    exact h.2
  intro Z z hz hp F hF
  have h := hp _ ((ha'' _).mpr ⟨_, hF, rfl⟩)
  simp only [g, unpack_pair, he _ hF _ hz] at h
  refine h.trans ((hc'' _).trans ⟨?_, fun h ↦ ⟨F, ⟨hF, h⟩, rfl⟩⟩)
  rintro ⟨G, hG, eq⟩
  refine (hc G F ((p.large _).mpr (p.support.mono fun z hz ↦ ?_))).mp hG.2
  rw [← he _ hG.1 _ hz, ← he _ hF _ hz, (ZFSet.pair_inj.mp eq).1]

theorem record_fields (p : LetterFilter U S) (hn : N.Correct q)
    (hh : H.Finite) (hm : ∀ G ∈ H, Light S B L W U d G) (ht : ∀ G ∈ H, Reads S B L W G t) :
    ∃ a, Small (ZFSet.prod L L) a ∧ (∀ x ∈ a, BasisAt S B W (unpack x).1) ∧
      (Large U fun z ↦ ∀ x ∈ a, N.bounded q (unpack x).2 t z (zfNat d)) ∧
      (∀ k ∈ ZFSet.omega, Large U fun z ↦ ∀ x ∈ a, N.faint q (unpack x).2 t z k) ∧
      ∀ Z n, ∀ z ∈ S, (∀ x ∈ a, N.pass q (unpack x).2 t (unpack x).1 Z z (zfNat n)) →
        ∀ G ∈ H, Near Z n G z := by
  classical
  unfold Reads at ht
  choose! v hv hb hv' h using ht
  choose! e he he' using h
  obtain ⟨a, ha, ha'⟩ := Diagram.collect hh (f := fun G ↦ ZFSet.pair (v G) (e G))
    (fun G hG ↦ ZFSet.pair_mem_prod.mpr ⟨hv _ hG, he _ hG⟩)
  refine ⟨_, ha, ?_, (p.large _).mpr ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨G, hG, rfl⟩ := (ha' _).mp hx
    rw [unpack_pair]
    exact basis_iff.mpr (hb _ hG)
  · refine ha.1.eventually_all.mpr fun x hx ↦ ?_
    obtain ⟨G, hG, rfl⟩ := (ha' _).mp hx
    refine (p.support.and ((p.large _).mp (hm _ hG).bounded)).mono fun z h ↦ ?_
    rw [unpack_pair, hn.bounded, he' _ hG _ h.1]
    exact h.2
  · intro k hk
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine (p.large _).mpr (ha.1.eventually_all.mpr fun x hx ↦ ?_)
    obtain ⟨G, hG, rfl⟩ := (ha' _).mp hx
    refine (p.support.and ((p.large _).mp ((hm _ hG).faint k))).mono fun z h ↦ ?_
    rw [unpack_pair, hn.faint, he' _ hG _ h.1]
    exact h.2
  intro Z n z hz hp G hG
  have h := hp _ ((ha' _).mpr ⟨_, hG, rfl⟩)
  rw [unpack_pair, hn.pass, sign_eq, he' _ hG _ hz, hv' _ hG] at h
  exact h

end TopologyByExample.Forcing.CaptureSmall.JointCheck
