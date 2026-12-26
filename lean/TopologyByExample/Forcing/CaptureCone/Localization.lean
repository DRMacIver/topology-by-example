/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureCone.Word
public import TopologyByExample.Forcing.CaptureCone.Eventual
public import TopologyByExample.Forcing.CaptureRead.Names

/-!
# Localizing Borel words after forcing on a positive cone

Localize the joint word once in the ground model. At a fixed parameter
the bound holds eventually for every tuple of cone coordinates. The
generic evaluation of that countable assertion gives the required
eventual bound in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

open CaptureFrame CaptureEvents PartitionForcing
open Capture.Trace (Alphabet Budget)

variable {M : CTM.{u}} {X Y m n H L W F : ZFSet.{u}} {G : Set ZFSet.{u}}
  {k l : ℕ} {c : ℕ → ℕ}

/-- Membership of a word's letter in a given list is a Borel test. -/
theorem test_letter (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (ha : Alphabet M.carrier Y H) (hw : Words M.carrier X m Y H W) (i : ℕ) (L : ZFSet.{u}) :
    Test M.carrier X m fun v ↦ ZFSet.pair (zfNat i) (apply (apply W v) (zfNat i)) ∈ L := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  have hi := zfNat_mem_omega.{u} i
  have hb (y) (hy : y ∈ slice H i) :=
    (hw.fibres _ hi y (ZFSet.pair_mem_prod.mp (ha.sub hy)).2).and
      (Test.const hx hv (ZFSet.pair (zfNat i) y ∈ L)) hx hv
  refine (finite_ex hx hv (ha.finite i) hb).of_iff fun v ht ↦ ?_
  exact ⟨fun ⟨_, _, e, h⟩ ↦ e.symm ▸ h,
    fun h ↦ ⟨_, hw.allowed _ ht (graph (hw.value ha.values ht) hi), rfl, h⟩⟩

/-- A list catching the joint word catches its generic interpretation. -/
theorem tracks (C : PositiveCone M.carrier X (zfNat l))
    (s : TupleSplit M.carrier X k l) (hg : IsGeneric C.poset G)
    (ha : Alphabet M.carrier Y H) (hw : Words M.carrier X (zfNat (k + l)) Y H W)
    (hf : Words (M.extend _ hg).carrier X (zfNat k) Y H F)
    (he : ∀ a ∈ H, ∀ x ∈ tuples M.carrier X (zfNat k), a ∈ apply F x ↔
      ∀ᶠ z in C.filter hg, s.onProduct (fun v ↦ a ∈ apply W v) x z)
    (hl : L ∈ M.carrier) (ht : Tracks (tuples M.carrier X (zfNat (k + l))) W L) :
    Tracks (tuples (M.extend _ hg).carrier X (zfNat k)) F L := by
  intro x hx'
  have hm := zfNat_mem_omega.{u} k
  have hi := zfNat_mem_omega.{u} (k + l)
  have hx := hx'
  rw [tuples_ext hg.base_subset C.ground hm] at hx
  let R i z := s.onProduct (fun v ↦ ZFSet.pair i (apply (apply W v) i) ∈ L) x z
  have hd : Definable2 M.carrier R := by
    have h₁ := s.left.mem
    have h₂ := s.right.mem
    have hx' := trans (tuples_mem _ C.ground _ (trans omega_mem hm)) hx
    have ht := tuples_mem _ C.ground _ (trans omega_mem hi)
    have hv := hw.mem
    unfold R TupleSplit.onProduct
    zfdef [def_app, app_mem]
  have hb (i) (hi' : i ∈ ZFSet.omega) : Test M.carrier X (zfNat l) (R i) := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi'
    exact (s.borel_onProduct C.ground (test_letter C.ground hi ha hw i L)).fibre
      C.ground hm C.arity hx
  have hR : ∀ᶠ i in atTop, ∀ᶠ z in C.filter hg, R (zfNat i) z := by
    refine (C.eventually_atTop_iff hg hd hb).mp ((C.eventually_tuple hg).mono fun z hz ↦ ?_)
    obtain ⟨v, hv, rfl, rfl⟩ := s.join _ hx _ hz
    exact (ht v hv).mono fun _ h ↦ ⟨_, hv, rfl, rfl, h⟩
  refine hR.mono fun i h ↦ ?_
  have hf' := hf.value (hg.base_subset ha.values) hx'
  have hmem := graph hf' (zfNat_mem_omega i)
  obtain ⟨z, ⟨u, hu, hf, hg, hL⟩, v, hv, hf', hg', hW⟩ :=
    (h.and ((he _ (hf.allowed _ hx' hmem) _ hx).mp hmem)).exists
  have huv := s.ext C.ground hu hv (hf.trans hf'.symm) (hg.trans hg'.symm)
  subst v
  exact (apply_eq_of_mem (isFunction_of_isFunc (hw.value ha.values hu)) hW) ▸ hL

/-- One ground list catches the name simultaneously at every tuple. -/
theorem ground_list (C : PositiveCone M.carrier X n) (hc : TraceCCC M.carrier X)
    (hl : Localizes M.carrier M.carrier X) (hg : IsGeneric C.poset G)
    (hm : m ∈ ZFSet.omega) (hb : Budget M.carrier c) (ha : Alphabet M.carrier Y H)
    (hf : Words (M.extend _ hg).carrier X m Y H F) :
    ∃ L, Slim M.carrier Y c L ∧ Tracks (tuples (M.extend _ hg).carrier X m) F L := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp C.arity
  obtain ⟨s⟩ := exists_tupleSplit C.ground k l
  obtain ⟨E, he, he'⟩ := CaptureRead.names (C.ccc hc) hg C.ground hm ha hf
  obtain ⟨W, hw, hr⟩ := C.read_word s (Set.Subset.refl _) hc ha he
  obtain ⟨L, hL, ht⟩ := hl _ (zfNat_mem_omega _) _ hb _ _ ha _ hw
  exact ⟨_, hL, C.tracks s hg ha hw hf (fun _ hy _ hx ↦
    (he' _ hy _ hx).symm.trans ((hr _ hy).reads _ hx G hg)) hL.mem ht⟩

/-- A positive cone preserves localization at the original budgets. -/
theorem localizes (C : PositiveCone M.carrier X n) (hc : TraceCCC M.carrier X)
    (hl : Localizes M.carrier M.carrier X) (hg : IsGeneric C.poset G) :
    Localizes M.carrier (M.extend _ hg).carrier X := by
  intro m hm c hb Y H ha F hf
  obtain ⟨L, hL, ht⟩ := C.ground_list hc hl hg hm hb ha hf
  exact ⟨_, ⟨hg.base_subset hL.mem, hL.sub, hL.bound⟩, ht⟩

end TopologyByExample.Forcing.PositiveCone
