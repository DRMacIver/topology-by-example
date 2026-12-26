/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Recurrence.Changes

/-!
# The least closed Borel array

Inactivity at a tuple means that the current approximation is closed
at that tuple, so all stages are below it there. Apply the descent in
arity to get a single countable stage closed at all tuples. A separate
induction on stages gives the required minimality, without supposing
the comparison array to be Borel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRecurrence

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CaptureRank

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {I X T A B C D E F H K x y z p q r t m n l s f α β γ : ZFSet.{u}}
  {G : Set ZFSet.{u}}
variable {L : Orders M.carrier} {R : Step M.carrier}

/-- Closure at one parameter. -/
def Stable (L : Orders M.carrier) (T : ZFSet.{u}) (R : Step M.carrier) (A t : ZFSet.{u}) : Prop :=
  ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (L.poset n hn) G →
    Happens (R.out A n) G t → Happens (L.layer T A n) G t

namespace Approx

variable (h : Approx L (tuples M.carrier X m) R H) (hl : Laws L X m R)
include h hl

/-- Inactivity means closure at this tuple. -/
theorem stable_iff (hα : α ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m) :
    Stable L (tuples M.carrier X m) R (apply H α) t ↔
      ¬ Active L (tuples M.carrier X m) R H α t := by
  constructor
  · rintro hs ⟨n, hn, p, hp, hh⟩
    rw [L.eq _ hn] at hp
    obtain ⟨G, hg, hp'⟩ := exists_generic M _ hp
    obtain ⟨ha, hb⟩ := (h.change hl hα hn hg ht).mp ⟨_, hp', hh⟩
    exact hb (hs _ hn _ hg ha)
  · intro hn n hi G hg hh
    by_contra hc
    obtain ⟨p, hp, he⟩ := (h.change hl hα hi hg ht).mpr ⟨hh, hc⟩
    exact hn ⟨_, hi, p, by rw [L.eq _ hi]; exact hg.subset hp, he⟩

/-- Once closed, the state bounds every subsequent state at this parameter. -/
theorem bound (ha : A ∈ M.carrier) (hA : Good L X m A) (ht : t ∈ tuples M.carrier X m)
    (hs : Stable L (tuples M.carrier X m) R A t) (hα : α ∈ aleph1In M.carrier) :
    Below L (tuples M.carrier X m) (apply H α) A t := by
  revert hα
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα n hn G hg hh
    obtain ⟨β, hβ, he⟩ := (h.interpret hl hα hn).mp hh
    have hv := smaller hα hβ
    exact hs _ hn _ hg (hl.mono _ (apply_mem h.mem (trans aleph1In_mem hv))
      (h.good hl hv) _ ha hA t ht (ih _ hβ hv) _ hn _ hg he)

/-- Activity persists downwards. -/
theorem persistent :
    Persistent M.carrier X m (Active L (tuples M.carrier X m) R H) := by
  intro β hβ α hα t ht hh
  by_contra hn
  have hv := smaller hβ hα
  have hs := (h.stable_iff hl hv ht).mpr hn
  have ha := apply_mem h.mem (trans aleph1In_mem hv)
  have hb := h.bound hl ha (h.good hl hv) ht hs hβ
  refine (h.stable_iff hl hβ ht).mp ?_ hh
  intro n hi G hg he
  have hh' := hs _ hi _ hg (hl.mono _ (apply_mem h.mem (trans aleph1In_mem hβ))
    (h.good hl hβ) _ ha (h.good hl hv) _ ht hb _ hi _ hg he)
  obtain ⟨γ, hγ, hv'⟩ := (h.interpret hl hv hi).mp hh'
  exact (h.interpret hl hβ hi).mpr ⟨_, sub_stage hβ hα hγ, hv'⟩

/-- Simultaneous stabilisation at a countable rank. -/
theorem stabilizes : ∃ α ∈ aleph1In M.carrier, ∀ t ∈ tuples M.carrier X m,
    Stable L (tuples M.carrier X m) R (apply H α) t := by
  obtain ⟨α, hα, hh⟩ := stop hl.vertices hl.arity h.def_active (h.persistent hl) fun l hl' f hf ↦ by
    obtain ⟨δ, hδ, h⟩ := h.thin_active hl hl' hf
    exact ⟨_, hδ, h _ hδ (fun _ h ↦ h)⟩
  exact ⟨_, hα, fun _ ht ↦ (h.stable_iff hl hα ht).mpr (hh _ ht)⟩

end Approx

/-- Satisfaction of a predicate at every true coordinate of an array. -/
def Holds (L : Orders M.carrier) (T : ZFSet.{u}) (a : ZFSet.{u} → ZFSet.{u})
    (Q : ZFSet.{u} → Set ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ G, IsGeneric (L.poset n hn) G →
    ∀ t ∈ T, Happens (a n) G t → Q n G t

/-- A closed array reached by the countable approximations. -/
structure Solution (L : Orders M.carrier) (X m : ZFSet.{u}) (R : Step M.carrier)
    (A : ZFSet.{u}) : Prop where
  /-- The array is internal. -/
  mem : A ∈ M.carrier
  /-- Its coordinates are Borel. -/
  good : Good L X m A
  /-- Every output already holds. -/
  stable : ∀ t ∈ tuples M.carrier X m, Stable L (tuples M.carrier X m) R A t
  /-- Its true coordinates obey every invariant of the step. -/
  ind : ∀ Q : ZFSet.{u} → Set ZFSet.{u} → ZFSet.{u} → Prop,
    (∀ B ∈ M.carrier, Good L X m B →
      Holds L (tuples M.carrier X m) (L.layer (tuples M.carrier X m) B) Q →
      Holds L (tuples M.carrier X m) (R.out B) Q) →
    Holds L (tuples M.carrier X m) (L.layer (tuples M.carrier X m) A) Q

/-- A Borel solution exists. -/
theorem solve (hl : Laws L X m R) : ∃ A, Solution L X m R A := by
  obtain ⟨H, h⟩ := approximate L (tuples_mem _ hl.vertices _ (trans omega_mem hl.arity)) R
  obtain ⟨α, hα, hh⟩ := h.stabilizes hl
  refine ⟨_, apply_mem h.mem (trans aleph1In_mem hα), h.good hl hα, hh, fun Q hi ↦ ?_⟩
  clear hh
  revert hα
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα n hn G hg t ht he
    obtain ⟨β, hβ, hb⟩ := (h.interpret hl hα hn).mp he
    have hv := smaller hα hβ
    exact hi _ (apply_mem h.mem (trans aleph1In_mem hv)) (h.good hl hv)
      (ih _ hβ hv) _ hn _ hg _ ht hb

end TopologyByExample.Forcing.CaptureRecurrence
