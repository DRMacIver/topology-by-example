/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.BoundLimit
public import TopologyByExample.Forcing.Model.Elements

/-!
# Transfinite induction of bounds at selected cuts

The selected cuts can be the cuts of an elementary submodel. They
need not be cofinal below each limit. It suffices to have a sequence
of them reaching a terminal estimate for each final generic. Only
the sequence of cuts must be internal, and it may depend on the
two bounds being compared.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents ForcingPoset Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k δ f s : ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j}
  {K : C.Iter f δ} {A : ZFSet.{u} → Prop} {v : Values C f} {b : ℝ}

/-- The comparisons with a dense set of bounds are coded internally. -/
def DenseBounds (K : C.Iter f δ) (v : Values C f) :=
  ∀ b c : ℝ, b < c → ∃ r, b < r ∧ r < c ∧ Nonempty (BoundCode K v r)

/-- A family of directed segments on the designated cuts. -/
structure TransferScope (K : C.Iter f δ) (s : ZFSet.{u}) (A : ZFSet.{u} → Prop) : Prop where
  mixing : Mixing K
  /-- Closed under taking predecessors within the interval. -/
  pred : ∀ i k, A i → A (insert k k) → i ⊆ k → A k
  /-- Pure decisions and the prescribed assignment on the selected intervals. -/
  segment : ∀ {i j} (I : C.Iter f i) (J : C.Iter f j),
    A i → A j → i ⊆ j → j ⊆ δ → Segment I J s

namespace TransferScope

variable (P : TransferScope K s A)

/-- The one-step estimates. -/
def Steps (v : Values C f) :=
  ∀ {k} (J : C.Iter f (insert k k)) (hk : A k) (hj : A (insert k k)) (he : insert k k ⊆ δ),
    ∀ b, (P.segment J.prev J hk hj (subset_insert_self k) he).Upper (v J.prev) (v J) b

/-- At a limit the error estimate is required at just one cut per generic. -/
def Settles (v : Values C f) :=
  ∀ {i j} (_I : C.Iter f i) (J : C.Iter f j), A i → ∀ hj : A j, i ∈ j → ∀ he : j ⊆ δ,
    (∀ k ∈ j, insert k k ∈ j) → ∀ b c, b < c →
    ∃ x, ∃ H : Cuts M.carrier i j x, ∃ h : ∀ n ∈ ZFSet.omega, A (apply x n),
      ∀ y, ∃ n, ∃ hn : n ∈ ZFSet.omega,
        (P.segment (J.stage _ (H.inside n hn)) J (h n hn) hj
          (J.ord.isTransitive _ (H.inside _ hn)) he).Estimate v b c y

variable {P}

private theorem at_bound (hd : DenseBounds K v) (hs : P.Steps v) (hl : P.Settles v)
    (hi : A i) (hj : A j) (h : i ⊆ j) (he : j ⊆ δ) (D : BoundCode K v b) :
    (P.segment I J hi hj h he).Upper (v I) (v J) b := by
  induction j using ZFSet.inductionOn generalizing i b with
  | h j ih =>
    rcases I.ord.eq_or_mem_of_subset J.ord h with rfl | hij
    · exact D.refl _ he
    by_cases hlast : ∃ k, j = insert k k
    · obtain ⟨k, rfl⟩ := hlast
      have hik : i ⊆ k := (ZFSet.mem_insert_iff.mp hij).elim
        (fun e ↦ e ▸ (fun _ h ↦ h : k ⊆ k)) (J.prev.ord.isTransitive i)
      have hk := P.pred _ _ hi hj hik
      have hke : k ⊆ δ := fun _ h ↦ he (subset_insert_self k h)
      exact D.comp (P.segment I J hi hj h he) (P.segment I J.prev hi hk hik hke)
        (P.segment J.prev J hk hj (subset_insert_self k) he) he
        (ih k (ZFSet.mem_insert _ _) hi hk hik hke D) (hs J hk hj he b)
    have hlim : ∀ k ∈ j, insert k k ∈ j := by
      intro k hk
      have hsub : insert k k ⊆ j := fun _ e ↦
        (ZFSet.mem_insert_iff.mp e).elim (fun e ↦ e ▸ hk) (fun e ↦ J.ord.isTransitive _ hk e)
      exact ((ZFSet.isOrdinal_succ (J.ord.mem hk)).eq_or_mem_of_subset J.ord hsub).resolve_left
        fun e ↦ hlast ⟨k, e.symm⟩
    intro u hu
    by_contra! hb
    obtain ⟨c, hc, hcb, ⟨E⟩⟩ := hd _ _ hb
    obtain ⟨x, H, hx, stop⟩ := hl I J hi hj hij he hlim _ _ hc
    have tail n (hn : n ∈ ZFSet.omega) := P.segment (J.stage _ (H.inside n hn)) J
      (hx _ hn) hj (J.ord.isTransitive _ (H.inside _ hn)) he
    have step n (hn : n ∈ ZFSet.omega) := P.segment (J.stage _ (H.inside n hn))
      (J.stage _ (H.inside _ (next_nat hn))) (hx _ hn) (hx _ (next_nat hn))
      (H.step _ hn) (fun _ h ↦ he ((tail _ (next_nat hn)).sub h))
    have B : Mixing J := fun _ h ↦ P.mixing _ (he h)
    refine (not_le.mpr hcb) (D.limit E (P.segment I J hi hj h he) he B hij H
      step tail ?_ stop u hu)
    intro n hn
    have hn' := next_nat hn
    exact ih _ (H.inside _ hn') (hx _ hn) (hx _ hn') (H.step _ hn)
      (fun _ h ↦ he ((tail _ hn').sub h)) E

/-- Every upper bound transfers between the designated cuts. -/
theorem upper (hd : DenseBounds K v) (hs : P.Steps v) (hl : P.Settles v)
    (hi : A i) (hj : A j) (h : i ⊆ j) (he : j ⊆ δ) (b : ℝ) :
    (P.segment I J hi hj h he).Upper (v I) (v J) b := by
  intro x hx
  by_contra! hb
  obtain ⟨c, hc, hcb, ⟨D⟩⟩ := hd _ _ hb
  exact (not_le.mpr hcb) (at_bound (I := I) (J := J) (P := P) hd hs hl hi hj h he D x
    (hx.mono fun _ hy ↦ hy.trans hc.le))

end TransferScope

end TopologyByExample.Forcing.CaptureIteration.Plan
