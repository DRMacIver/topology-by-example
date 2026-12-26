/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Flow.Path

/-!
# Labels and projections at successive cuts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFlow

open TransitiveModel CaptureMixed

open CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {G J : Set ZFSet.{u}}
  {A C D F H I K L S T X Y Z a b c d e f i j k l p q r s t u v w x y z α β γ δ κ : ZFSet.{u}}
  {U : ℕ → ForcingPoset V} {B : ℕ → ZFSet.{u} → ZFSet.{u}}
  {E : ℕ → ZFSet.{u} → ZFSet.{u} → Prop} {m n : ℕ}

/-- The conditions offered at a given level. -/
def row (P : ForcingPoset V) (X S : ZFSet.{u}) (n : ℕ) :=
  ZFSet.sep (fun p ↦ ∃ x ∈ X, At S n x p) P.P

/-- Membership at a level. -/
theorem mem_row : p ∈ row P X S n ↔ p ∈ P.P ∧ ∃ x ∈ X, At S n x p := ZFSet.mem_sep

/-- The Boolean value of all the choices at one level. -/
def level (P : ForcingPoset V) (X S : ZFSet.{u}) (U : ℕ → ForcingPoset V) (n : ℕ) :=
  cover (U n) P (row P X S n)

namespace Path

variable (h : Path P D X U B E a b f S)
include h

/-- Every reached choice is allowed by the specification. -/
theorem valid (hp : At S n x p) : x ∈ X ∧ p ∈ B n x := by
  cases n with
  | zero =>
    obtain ⟨rfl, rfl⟩ := (h.zero _ _).mp hp
    exact ⟨h.label, h.start⟩
  | succ n =>
    obtain ⟨_, _, _, _, hx, _, hv, -⟩ := (h.next n _ _).mp hp
    exact ⟨hx, hv⟩

/-- A reached condition is present at the indicated cut. -/
theorem at_cut (hp : At S n x p) : p ∈ (U n).P :=
  (h.value _ _ (h.valid hp).1).sub (h.valid hp).2

/-- Reachable conditions occur on their level. -/
theorem at_row (hp : At S n x p) : p ∈ row P X S n :=
  mem_row.mpr ⟨(h.early _).sub (h.at_cut hp), _, (h.valid hp).1, hp⟩

/-- All the members of a level have been reached at its cut. -/
theorem sub (n : ℕ) : row P X S n ⊆ (U n).P := by
  intro p hp
  obtain ⟨_, _, _, ha⟩ := mem_row.mp hp
  exact h.at_cut ha

/-- The level belongs to the construction universe. -/
theorem row_mem (n : ℕ) : row P X S n ∈ V := by
  have hs := h.mem
  have hx := h.labels
  have hn : zfNat n ∈ V := trans omega_mem (zfNat_mem_omega n)
  unfold row At triple
  exact sep_mem_of_definable (by zfdef) P.P_mem

/-- Compatible choices at a given cut have the same label. -/
theorem agree (hp : At S n x p) (hq : At S n y q) (hc : P.Compat p q) : x = y := by
  induction n generalizing p q x y with
  | zero => exact ((h.zero _ _).mp hp).1.trans ((h.zero _ _).mp hq).1.symm
  | succ n ih =>
    obtain ⟨u, r, hr, _, hx, he, hb, hl, ha⟩ := (h.next _ _ _).mp hp
    obtain ⟨v, s, hs, _, hy, he', hb', hl', ha'⟩ := (h.next _ _ _).mp hq
    obtain ⟨t, ht, htp, htq⟩ := hc
    obtain rfl := ih hr hs ⟨_, ht, htp.trans hl, htq.trans hl'⟩
    rcases h.rank.compare hx hy with hxy | heq | hyx
    · exact (ha' _ hx he hxy ⟨_, hb, _, ht, htq, htp⟩).elim
    · exact heq
    exact (ha _ hy he' hyx ⟨_, hb', _, ht, htp, htq⟩).elim

/-- A property of labels, once established and preserved by each move,
holds at every compatible later choice. -/
theorem persists {R : ZFSet.{u} → Prop} (hp : At S m x p) (hr : R x)
    (hs : ∀ n, m ≤ n → ∀ x ∈ X, ∀ y ∈ X, E n x y → R x → R y)
    (hmn : m ≤ n) (hq : At S n y q) (hc : P.Compat p q) : R y := by
  induction hmn generalizing y q with
  | refl => rwa [← h.agree hp hq hc]
  | @step n hn ih =>
    obtain ⟨z, r, hv, hz, hy, he, _, hl, -⟩ := (h.next _ _ _).mp hq
    obtain ⟨s, hu, hsp, hsq⟩ := hc
    exact hs _ hn _ hz _ hy he (ih hv ⟨_, hu, hsp, hsq.trans hl⟩)

/-- At its own cut a level is the ordinary regularization. -/
theorem level_eq (n : ℕ) : level P X S U n = cover (U n) (U n) (row P X S n) :=
  (h.early n).project_old (h.sub n)

/-- The Boolean values of consecutive levels agree upon projection. -/
theorem project (n : ℕ) :
    cover (U n) (U (n + 1)) (level P X S U (n + 1)) = level P X S U n := by
  unfold level
  rw [(h.step n).project (h.early _).toCut]
  ext p
  rw [mem_cover, mem_cover]
  refine and_congr_right fun _ ↦ ?_
  constructor
  · intro hv r hr hrp
    obtain ⟨q, hq, s, hs, hsr, hsq⟩ := hv _ hr hrp
    obtain ⟨-, y, -, hh⟩ := mem_row.mp hq
    obtain ⟨x, u, hu, -, -, -, -, hl, -⟩ := (h.next _ _ _).mp hh
    exact ⟨_, h.at_row hu, _, hs, hsr, hsq.trans hl⟩
  intro hv r hr hrp
  obtain ⟨q, hq, hc⟩ := hv _ hr hrp
  obtain ⟨_, x, hx, hh⟩ := mem_row.mp hq
  obtain ⟨s, _, hsr, hsq⟩ := (h.early n).reflect hr (h.at_cut hh) hc
  obtain ⟨y, u, hu, hul⟩ := h.arrow f hx (h.valid hh).2 hsq
  exact ⟨_, h.at_row ((h.next _ _ _).mpr ⟨_, _, hh, hu⟩), _, hul.mem_left,
    hul.trans ((h.early n).mono hsr), .refl hul.mem_left⟩

end Path

end TopologyByExample.Forcing.CaptureFlow
