/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Freeze
public import TopologyByExample.Forcing.Capture.Signs.Small.Thin

/-!
# Candidates for testing signs

At the current resolution we first fix a recurrent fibre. On that fibre
we can avoid an arbitrarily long initial list of labels and have all
unfixed coordinates either constant on the block or diffuse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter

variable {β κ : Type*} {L : ZFSet.{u}} {R : ZFSet.{u} → Prop} {q d D j k : ℕ}
  {x : ZFSet.{u} → β → κ} {g : β → κ} {A : Finset β} {u : Ticket q j}

/-- Labels on the list of letters in the ticket. -/
def Ticket.labels (u : Ticket q j) (L : ZFSet.{u}) (x : ZFSet.{u} → β → κ)
    (i : Index q j) : β → κ := x (letter L j (u.row i))

/-- The unfrozen positions are each constant or diffuse on the block. -/
def Ticket.Pruned (u : Ticket q j) (L : ZFSet.{u}) (x : ZFSet.{u} → β → κ)
    (A : Finset β) (D : ℕ) : Prop :=
  ∃ s : Finset β, Disjoint s A ∧ u.Stable (u.labels L x) s ∧ u.Light (u.labels L x) s D

variable [Fintype β]

theorem Ticket.Valid.prune (h : u.Valid d)
    (hd : d + Fintype.card β ≤ D) (hj : D ≤ j) (hk : u.Keeps L (Fixed R x A g)) :
    ∃ v : Ticket q j, v.Valid D ∧ v.Keeps L (Fixed R x A g) ∧ v.Pruned L x A D := by
  classical
  let s := Finset.univ \ A
  have hs : u.Stable (u.labels L x) s := by
    intro i hi a ha b hb
    have he : i ∈ A := by simpa [s] using hi
    exact ((hk a ha).2 i he).trans ((hk b hb).2 i he).symm
  obtain ⟨v, t, ht, hv, hr, hsub, hst, hlt⟩ :=
    h.thin ((Nat.add_le_add_left (Finset.card_le_univ s) _).trans hd) hj hs
  refine ⟨v, hv, fun a ha ↦ ?_, t, ?_, ?_⟩
  · rw [hr]
    exact hk a (hsub ha)
  · exact Finset.disjoint_left.mpr fun _ ha ↦ (Finset.mem_sdiff.mp (ht ha)).2
  · have he : v.labels L x = u.labels L x := by funext i; simp [labels, hr]
    rw [he]
    exact ⟨hst, hlt⟩

variable [DecidableEq κ]

/-- All labels at all positions of the first `k` inputs. -/
def past (x : ZFSet.{u} → β → κ) (k : ℕ) : Finset κ :=
  ((Finset.range k) ×ˢ Finset.univ).image fun p ↦ x (zfNat p.1) p.2

theorem mem_past {a : κ} : a ∈ past x k ↔ ∃ n < k, ∃ i, x (zfNat n) i = a := by
  simp [past]

theorem past_mono (x : ZFSet.{u} → β → κ) : Monotone (past x) := by
  intro n m h a ha
  obtain ⟨r, hr, i, he⟩ := mem_past.mp ha
  exact mem_past.mpr ⟨r, hr.trans_le h, i, he⟩

/-- A reduced certificate with the required frozen and omitted labels. -/
structure Trial (L : ZFSet.{u}) (R : ZFSet.{u} → Prop) (x : ZFSet.{u} → β → κ)
    (A : Finset β) (g : β → κ) (D k : ℕ) (u : Ticket q j) : Prop where
  /-- Certificate quality. -/
  valid : u.Valid D
  /-- Pointwise constraints. -/
  keeps : u.Keeps L (Fixed R x A g)
  /-- All unfrozen terms avoid the first `k` labels. -/
  avoids : u.Keeps L (Avoids x A (past x k))
  /-- The light-heavy decomposition is available. -/
  pruned : u.Pruned L x A D

theorem Frozen.trials (h : Frozen L q d R x A g) (hd : d + 1 + Fintype.card β ≤ D)
    (k : ℕ) : ∃ᶠ j in atTop, ∃ u : Ticket q j, Trial L R x A g D k u := by
  refine ((h.avoid (past x k)).and_eventually (eventually_ge_atTop D)).mono ?_
  rintro j ⟨⟨u, hu, hk⟩, hj⟩
  have hk' : u.Keeps L (Fixed (fun l ↦ R l ∧ Avoids x A (past x k) l) x A g) := by
    intro i hi
    obtain ⟨⟨hr, hf⟩, ha⟩ := hk i hi
    exact ⟨⟨hr, ha⟩, hf⟩
  obtain ⟨v, hv, hp, hq⟩ := hu.prune hd hj hk'
  exact ⟨v, hv, fun i hi ↦ ⟨(hp i hi).1.1, (hp i hi).2⟩, fun i hi ↦ (hp i hi).1.2, hq⟩

end TopologyByExample.Forcing.CaptureSmall
