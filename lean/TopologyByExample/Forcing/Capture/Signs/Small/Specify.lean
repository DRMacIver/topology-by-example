/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Present
import Mathlib.Order.Filter.Finite

/-!
# Imposing finitely many column signs

Whenever the columns in a finite prescription miss the exceptional sets of the
chosen certificates, they can be imposed simultaneously. The column sequences
are eventually distinct. Hence no two requested signs conflict on late places.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CreatureQSet

variable {L x Y a b α β : ZFSet.{u}} {R : ZFSet.{u} → Prop} {q d j : ℕ}

open Classical in
/-- Read a column at a specified place, with an arbitrary default for malformed inputs. -/
def column (x α : ZFSet.{u}) (j : ℕ) : Col j :=
  if h : ∃ p : Col j, ZFSet.pair α (ZFSet.pair (zfNat j) (pos p)) ∈ x then h.choose
  else ⟨0, Nat.two_pow_pos _⟩

/-- Large, with witnesses already avoiding the columns in `b`. -/
def Ready (L x b : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop :=
  ∃ᶠ q in atTop, ∃ d, ∃ᶠ j in atTop, ∃ u : Ticket q j,
    u.Valid d ∧ u.Keeps L R ∧ ∀ α ∈ b, column x α j ∉ u.exc

namespace Data

variable (h : Data V L x Y)

include h in
theorem value (hα : α ∈ aleph1In V) (j : ℕ) (p : ZFSet.{u}) :
    ZFSet.pair α (ZFSet.pair (zfNat j) p) ∈ x ↔ p = pos (column x α j) := by
  obtain ⟨k, hk, he⟩ := h.family.val α hα j
  have hu : ∃ i : Col j, ZFSet.pair α (ZFSet.pair (zfNat j) (pos i)) ∈ x :=
    ⟨⟨k, hk⟩, (he _).mpr rfl⟩
  rw [column, dite_eq_left hu, (he _).mp hu.choose_spec]
  exact he p

include h in
theorem read_column (hα : α ∈ aleph1In V) (A : Finset (Col j)) :
    Right L x Y α (letter L j A) ↔ (column x α j ∈ A ↔ α ∈ Y) :=
  h.read (h.value hα j) A

include h in
theorem diff (hα : α ∈ aleph1In V) (hβ : β ∈ α) :
    ∀ᶠ j in atTop, column x α j ≠ column x β j := by
  have hb := isOrdinal_aleph1In.isTransitive _ hα hβ
  filter_upwards [h.family.diff α hα β hβ] with j hj he
  exact hj _ ((h.value hα j _).mpr rfl) ((h.value hb j _).mpr (congrArg pos he))

include h in
theorem distinct (hb : Small (aleph1In V) b) :
    ∀ᶠ j in atTop, Set.InjOn (fun α ↦ column x α j) {α | α ∈ b} := by
  have he : ∀ᶠ j in atTop, ∀ α ∈ b, ∀ β ∈ b, column x α j = column x β j → α = β := by
    refine hb.1.eventually_all.mpr fun α hα ↦ hb.1.eventually_all.mpr fun β hβ ↦ ?_
    have ha := hb.2 hα
    have hb' := hb.2 hβ
    rcases (isOrdinal_aleph1In.mem ha).mem_trichotomous (isOrdinal_aleph1In.mem hb') with
      ha' | rfl | hb''
    · exact (h.diff hb' ha').mono fun _ he hh ↦ (he hh.symm).elim
    · exact .of_forall fun _ _ ↦ rfl
    · exact (h.diff ha hb'').mono fun _ he hh ↦ (he hh).elim
  exact he.mono fun _ hh _ ha _ hb ↦ hh _ ha _ hb

include h in
theorem impose {u : Ticket q j} (hu : u.Valid d) (hr : u.Keeps L R)
    (hs : Small (aleph1In V) b) (hq : {a | a ∈ b}.ncard ≤ q)
    (hj : d + 1 ≤ j) (hk : 2 ^ (q + 1) ≤ w (d + 1) j)
    (hd : Set.InjOn (fun α ↦ column x α j) {α | α ∈ b})
    (he : ∀ α ∈ b, column x α j ∉ u.exc) :
    Has L (fun l ↦ R l ∧ Mask L x Y b l) q (d + 1) j := by
  classical
  let f α := column x α j
  let s := hs.1.toFinset
  let A := (s.filter fun α ↦ α ∈ Y).image f
  have hf : (s.image f).card ≤ q := by
    refine Finset.card_image_le.trans ?_
    exact (Set.ncard_eq_toFinset_card _ hs.1).symm.le.trans hq
  have hh : Disjoint (s.image f) u.exc := by
    refine Finset.disjoint_left.mpr ?_
    intro p hp
    obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hp
    exact he α (hs.1.mem_toFinset.mp hα)
  obtain ⟨C, hc, hcard, hu'⟩ := hu.regular (s.image f) hf hh A
    (Finset.image_mono f (Finset.filter_subset _ _))
  refine hu.has_of_many hj hk ⟨C, hc, hcard, fun i hi ↦ ⟨hr i (hc hi), ?_⟩⟩
  intro α hα
  have hα' : α ∈ s := hs.1.mem_toFinset.mpr hα
  refine (h.read_column (hs.2 hα) _).mpr ((hu' i hi _ (Finset.mem_image_of_mem f hα')).trans ?_)
  constructor
  · intro ha
    obtain ⟨β, hβ, he⟩ := Finset.mem_image.mp ha
    obtain ⟨hβ, hy⟩ := Finset.mem_filter.mp hβ
    exact hd (hs.1.mem_toFinset.mp hβ) hα he ▸ hy
  · exact fun hy ↦ Finset.mem_image_of_mem f (Finset.mem_filter.mpr ⟨hα', hy⟩)

include h in
theorem impose_ready (hs : Small (aleph1In V) b) (hr : Ready L x b R) :
    Big L fun l ↦ R l ∧ Mask L x Y b l := by
  refine (hr.and_eventually (eventually_ge_atTop {a | a ∈ b}.ncard)).mono ?_
  rintro q ⟨⟨d, hj⟩, hq⟩
  refine ⟨d + 1, (hj.and_eventually ((h.distinct hs).and ((eventually_ge_atTop (d + 1)).and
    ((w_tendsto (d + 1)).eventually (eventually_ge_atTop (2 ^ (q + 1))))))).mono ?_⟩
  rintro j ⟨⟨u, hu, hr, he⟩, hd, hj, hk⟩
  exact h.impose hu hr hs hq hj hk hd he

end Data

end TopologyByExample.Forcing.CaptureSmall
