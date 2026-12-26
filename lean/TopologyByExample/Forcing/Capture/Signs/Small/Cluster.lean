/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Repeat
import Mathlib.Order.Filter.Finite
import Mathlib.Data.Fintype.Pi
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Finite projections of a family of answers

A finite set of parameters and finitely many coordinates give only finitely
many possible answer profiles. Some profile must recur arbitrarily late.
This fact will permit thinning to a subsequence with a measurable choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CreatureQSet CaptureFormula

variable {L e y i j t u k p : ZFSet.{u}} {b : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The second finite configuration in the packed input. -/
def params (y : ZFSet.{u}) := (unpack (unpack (unpack y).1).1).2

@[simp] theorem params_key (r s : ZFSet.{u}) (n q d : ℕ) :
    params (key (ZFSet.pair r s) n q d) = s := by simp [params, key, args]

/-- The row of any chosen ticket at this place. -/
def rowAt (S L : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y i l : ZFSet.{u}) : Prop := ∃ t ∈ S, G y i t ∧ ListedAt S L i t l

/-- The answers given by such rows. -/
def Response (S L e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y i u k p : ZFSet.{u}) : Prop :=
  ∃ l ∈ ZFSet.omega, rowAt S L G y i l ∧ entry e u l k p

/-- All answers below the given cutoff agree on the relevant parameters. -/
def Same (S L e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y i j t : ZFSet.{u}) : Prop :=
  ∀ u ∈ params y, ∀ k ∈ i, ∀ p ∈ ZFSet.omega,
    Response S L e G y j u k p ↔ Response S L e G y t u k p

theorem Same.refl : Same S L e G y i j j := fun _ _ _ _ _ _ ↦ Iff.rfl

theorem Same.trans {t' : ZFSet.{u}} (h : Same S L e G y i j t) (h' : Same S L e G y i t t') :
    Same S L e G y i j t' := fun _ hu _ hk _ hp ↦ (h _ hu _ hk _ hp).trans (h' _ hu _ hk _ hp)

theorem Same.symm (h : Same S L e G y i j t) :
    Same S L e G y i t j := fun _ hu _ hk _ hp ↦ (h _ hu _ hk _ hp).symm

theorem Same.mono {i' : ZFSet.{u}} (h : Same S L e G y i j t) (he : i' ⊆ i) :
    Same S L e G y i' j t := fun _ hu _ hk ↦ h _ hu _ (he hk)

/-- Arbitrarily late tickets agree with this ticket up to the given cutoff. -/
def Ample (S L e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y i j : ZFSet.{u}) : Prop :=
  ∀ a ∈ ZFSet.omega, ∃ t ∈ ZFSet.omega, a ∈ t ∧ OpenAt S G y t ∧ Same S L e G y i j t

theorem ample_iff :
    Ample S L e G y i j ↔
      ∃ᶠ n in atTop, OpenAt S G y (zfNat n) ∧ Same S L e G y i j (zfNat n) := by
  simp only [Ample, forall_mem_omega, exists_mem_omega, zfNat_mem_iff, frequently_atTop']

/-- A possible step given the previous cutoff and the current place. -/
def Follows (S L e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y c t : ZFSet.{u}) : Prop :=
  (unpack c).2 ∈ t ∧ OpenAt S G y t ∧ Same S L e G y (unpack c).1 (unpack c).2 t ∧
    Ample S L e G y (unpack c).2 t

omit [TransitiveModel V] in
theorem follows_test (F : Frame V S X B) (hL : L ∈ B) (he : e ∈ B) (hg : Ternary S B G) :
    Ternary S B (Follows S L e G) := by
  have h := F.alg
  have hω := F.naturals
  have hr : Ternary S B (rowAt S L G) := by
    unfold rowAt ListedAt Ticket.bundle
    trace_def h [hg]
  have hm : Ternary S B (fun y i b ↦ Same S L e G y i (unpack b).1 (unpack b).2) := by
    unfold Same Response params entry
    trace_def h [hr, binary_row h he]
  let matchPair y i j t := Same S L e G y i (unpack (ZFSet.pair j t)).1
    (unpack (ZFSet.pair j t)).2
  have hh : Ternary S B (fun y c t ↦ (unpack c).2 ∈ t ∧ OpenAt S G y t ∧
      matchPair y (unpack c).1 (unpack c).2 t ∧
      ∀ a ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega, a ∈ v ∧ OpenAt S G y v ∧
        matchPair y (unpack c).2 t v) := by
    unfold matchPair OpenAt
    trace_def h [hg, hm]
  simp only [matchPair, unpack_pair] at hh
  exact hh

theorem response_bound (he : Matrix S B b e) (hu : u ∈ S) {k : ℕ} (hp : p ∈ ZFSet.omega)
    (h : Response S L e G y j u (zfNat k) p) : p ∈ zfNat (b k) := by
  obtain ⟨l, hl, _, he'⟩ := h
  exact he.bound _ hu l hl k p hp he'

theorem Ample.next {j' : ℕ} (h : Ample S L e G y i (zfNat j')) (he : Matrix S B b e)
    (hs : Small S (params y)) : inhabited (Follows S L e G y (ZFSet.pair i (zfNat j'))) := by
  classical
  let _ := hs.1.fintype
  let Z := {u // u ∈ params y} → Colours b j'
  let f (n : ℕ) : Z := fun u k ↦
    {p | Response S L e G y (zfNat n) u.val (pos k) (pos p)}
  let A (n : ℕ) := OpenAt S G y (zfNat n) ∧ Same S L e G y i (zfNat j') (zfNat n)
  have hf : ∃ᶠ n in atTop, ∃ c : Z, A n ∧ f n = c :=
    (ample_iff.mp h).mono fun n ha ↦ ⟨f n, ha, rfl⟩
  obtain ⟨c, hc⟩ := frequently_exists.mp hf
  obtain ⟨n, hnj, ⟨ho, ha⟩, hn⟩ := frequently_atTop'.mp hc j'
  refine ⟨_, zfNat_mem_omega n, ?_⟩
  simp only [Follows, unpack_pair, zfNat_mem_iff, hnj, ho, ha, true_and]
  refine ample_iff.mpr (hc.mono fun t ht ↦ ⟨ht.1.1, ?_⟩)
  intro u hu k hk p hp
  obtain ⟨k, rfl⟩ := mem_pos.mp hk
  by_cases h : p ∈ zfNat (b k.val)
  · obtain ⟨a, rfl⟩ := mem_pos.mp h
    exact Set.ext_iff.mp (congrFun (congrFun (hn.trans ht.2.symm) ⟨u, hu⟩) k) a
  exact iff_of_false (fun hh ↦ h (response_bound he (hs.2 hu) hp hh))
    (fun hh ↦ h (response_bound he (hs.2 hu) hp hh))

end TopologyByExample.Forcing.CaptureSmall
