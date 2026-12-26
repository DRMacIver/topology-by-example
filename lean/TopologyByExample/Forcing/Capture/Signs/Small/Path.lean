/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Cluster

/-!
# Measurably thinning the chosen places

The state of a recursion is a pair consisting of the previous and current
places. From this state take the first later place sharing the previous answers
and with a recurrent profile up to the current place. We start at a dummy
pair of zeroes and use the first-order test for finite runs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter

namespace Thinning

variable {L e y i j t u k p : ZFSet.{u}} {b f : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The root has an empty segment on which to check agreement. -/
def root : ZFSet.{u} := ZFSet.pair ∅ ∅

/-- Take the first permissible step. -/
def Step (S L e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y _i a : ZFSet.{u}) : Prop :=
  ∃ j ∈ ZFSet.omega, first (Follows S L e G) y (unpack a).1 j ∧
    (unpack a).2 = ZFSet.pair (unpack (unpack a).1).2 j

/-- A selected place occurs in some state after the root. -/
def Keep (S L e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y j : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∅ ∈ k ∧ ∃ c ∈ S, Reached S root (Step S L e G) y k c ∧
    j = (unpack c).2

omit [TransitiveModel V] in
theorem keep_test (F : Frame V S X B) (hL : L ∈ B) (he : e ∈ B) (hg : Ternary S B G) :
    Binary S B (Keep S L e G) := by
  have h := F.alg
  have hω := F.naturals
  have hs : Ternary S B (Step S L e G) := by
    unfold Step
    trace_def h [first_test h (follows_test F hL he hg)]
  have hr : root ∈ S := h.pair h.empty h.empty
  unfold Keep
  trace_def h [reached_ternary h hω hr hs]

/-- The state of the chain at a given stage. -/
def state (f : ℕ → ℕ) (n : ℕ) := ZFSet.pair (zfNat.{u} (f (n - 1))) (zfNat (f n))

/-- A sequence satisfying the recursion. -/
structure Path (S L e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (y : ZFSet.{u}) (f : ℕ → ℕ) : Prop where
  /-- The initial dummy value. -/
  zero : f 0 = 0
  /-- The selected next place. -/
  step : ∀ n, first (Follows S L e G) y (state f n) (zfNat (f (n + 1)))

/-- A path exists at each valid input with recurring homogeneous pieces. -/
theorem path (he : Matrix S B b e) (hs : Small S (params y)) (hr : Repeats S G y) :
    ∃ f, Path S L e G y f := by
  let C := {a : ℕ × ℕ // Ample S L e G y (zfNat a.1) (zfNat a.2)}
  have h₀ : Ample S L e G y (zfNat 0) (zfNat 0) := by
    refine ample_iff.mpr ((repeats_iff.mp hr).mono fun n h ↦ ⟨h, ?_⟩)
    exact fun _ _ _ hk ↦ (ZFSet.notMem_empty _ hk).elim
  let r : C := ⟨(0, 0), h₀⟩
  have hn (a : C) : ∃ b : C, b.val.1 = a.val.2 ∧ first (Follows S L e G) y
      (ZFSet.pair (zfNat a.val.1) (zfNat a.val.2)) (zfNat b.val.2) := by
    obtain ⟨i, hi, h⟩ := exists_first (a.property.next he hs)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hi
    have hh := h.1
    rw [Follows, unpack_pair] at hh
    exact ⟨⟨(a.val.2, k), hh.2.2.2⟩, rfl, h⟩
  choose g hg hstep using hn
  let c (n : ℕ) : C := n.rec r fun _ a ↦ g a
  let f (n : ℕ) := (c n).val.2
  have ha (n) : (c n).val.1 = f (n - 1) := by
    cases n with
    | zero => rfl
    | succ n => exact hg (c n)
  refine ⟨f, rfl, fun n ↦ ?_⟩
  unfold state
  rw [← ha]
  exact hstep (c n)

namespace Path

variable (h : Path S L e G y f)

include h in
theorem follows (n : ℕ) :
    f n < f (n + 1) ∧ OpenAt S G y (zfNat (f (n + 1))) ∧
      Same S L e G y (zfNat (f (n - 1))) (zfNat (f n)) (zfNat (f (n + 1))) ∧
      Ample S L e G y (zfNat (f n)) (zfNat (f (n + 1))) := by
  simpa only [Follows, state, unpack_pair, zfNat_mem_iff] using (h.step n).1

include h in
theorem strict : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ (h.follows n).1

include h in
theorem reached (hd : Domain S) {c : ZFSet.{u}} (hc : c ∈ S) (n : ℕ) :
    Reached S root (Step S L e G) y (zfNat n) c ↔ c = state f n := by
  have hm (i : ℕ) : state f i ∈ S :=
    hd.pair (hd.nat (zfNat_mem_omega _)) (hd.nat (zfNat_mem_omega _))
  have h₀ : state.{u} f 0 = root := by simp [state, h.zero, root, zfNat]
  refine reached_iff hd hm h₀ ?_ ?_ hc n
  · intro k
    rw [Step, unpack_pair]
    refine ⟨_, zfNat_mem_omega _, h.step k, ?_⟩
    simp [state]
  · intro k a _ hs
    simp only [Step, unpack_pair] at hs
    obtain ⟨i, hi, he, rfl⟩ := hs
    rw [first_unique hi (zfNat_mem_omega _) he (h.step k)]
    simp [state]

include h in
theorem keep_iff (hd : Domain S) :
    Keep S L e G y j ↔ ∃ n : ℕ, j = zfNat (f (n + 1)) := by
  constructor
  · rintro ⟨k, hk, h₀, c, hc, hr, rfl⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain rfl := (h.reached hd hc k).mp hr
    cases k with
    | zero => exact (ZFSet.notMem_empty _ h₀).elim
    | succ n => exact ⟨n, by simp [state]⟩
  · rintro ⟨n, rfl⟩
    have hc : state f (n + 1) ∈ S :=
      hd.pair (hd.nat (zfNat_mem_omega _)) (hd.nat (zfNat_mem_omega _))
    exact ⟨_, zfNat_mem_omega (n + 1), zfNat_mem_iff.mpr (Nat.succ_pos _), _, hc,
      (h.reached hd hc _).mpr rfl, by simp [state]⟩

include h in
theorem late (hd : Domain S) :
    ∃ᶠ j in atTop, Keep S L e G y (zfNat j) ∧ OpenAt S G y (zfNat j) := by
  refine frequently_atTop.mpr fun k ↦ ⟨f (k + 1), ?_, (h.keep_iff hd).mpr ⟨k, rfl⟩,
    (h.follows k).2.1⟩
  exact (Nat.le_succ k).trans (h.strict.id_le _)

include h in
/-- At most two answer profiles remain among selected places above a fixed cutoff. -/
theorem two (hd : Domain S) (k : ℕ) :
    ∃ a b, k < a ∧ k < b ∧ ∀ j : ℕ, k < j → Keep S L e G y (zfNat j) →
      j = a ∨ Same S L e G y (zfNat (k + 1)) (zfNat j) (zfNat b) := by
  have h₀ : ∃ a, k < f (a + 1) := ⟨k, (Nat.lt_succ_self _).trans_le (h.strict.id_le _)⟩
  let a := Nat.find h₀
  have ha : k < f (a + 1) := Nat.find_spec h₀
  refine ⟨_, _, ha, ha.trans (h.follows (a + 1)).1, fun j hj he ↦ ?_⟩
  obtain ⟨n, hn⟩ := (h.keep_iff hd).mp he
  obtain rfl := PartitionForcing.zfNat_injective hn
  rcases (show a ≤ n from Nat.find_min' h₀ hj).eq_or_lt with he | hlt
  · exact .inl (congrArg (fun n ↦ f (n + 1)) he.symm)
  right
  clear hj hn he
  -- Induct on the index after the first place above the cutoff.
  induction n, hlt using Nat.le_induction with
  | base => exact Same.refl
  | succ n hn ih =>
    have hs := (h.follows (n + 1)).2.2.1.symm
    rw [Nat.add_sub_cancel] at hs
    exact (hs.mono (zfNat_subset_iff.mpr (ha.trans_le (h.strict.monotone hn)))).trans ih

end Path

end Thinning

end TopologyByExample.Forcing.CaptureSmall
