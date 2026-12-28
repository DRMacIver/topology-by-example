/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPHeights
public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.WellOrderUpperSets

/-!
# Countable suprema and an endpoint

On the successor of the continuum with an extra endpoint, require open sets
to be upper, inaccessible by countable suprema and distinct from the
endpoint singleton. Every closed subspace is closed under countable suprema.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.CountableSuprema

open RankedP

/-- The initial ordinal of the successor of the continuum, including its endpoint. -/
def Space : Type := WithTop Height

instance : LinearOrder Space := inferInstanceAs (LinearOrder (WithTop Height))
instance : OrderTop Space := inferInstanceAs (OrderTop (WithTop Height))
instance : WellFoundedLT Space := inferInstanceAs (WellFoundedLT (WithTop Height))

/-- Include an ordinal below the endpoint. -/
def pt (a : Height) : Space := WithTop.some a

theorem pt_lt {a b : Height} : pt a < pt b ↔ a < b := WithTop.coe_lt_coe
theorem pt_lt_top (a : Height) : pt a < ⊤ := WithTop.coe_lt_top _

theorem eq_or_pt (x : Space) : x = ⊤ ∨ ∃ a, x = pt a := by
  exact WithTop.recTopCoe
    (motive := fun t : WithTop Height ↦ t = ⊤ ∨ ∃ a, t = WithTop.some a)
    (.inl rfl) (fun a ↦ .inr ⟨a, rfl⟩) x

theorem nonempty : Nonempty Space := ⟨⊤⟩

theorem point : Nonempty Height := by
  rw [Height, Ordinal.nonempty_toType_iff, ne_eq, ord_eq_zero]
  exact (continuum_pos.trans (Order.lt_succ _)).ne'

theorem nontrivial : Nontrivial Space := point.elim fun a ↦ ⟨pt a, ⊤, (pt_lt_top _).ne⟩

/-- Upper sets which are distinct from the endpoint singleton and whose
complements admit upper bounds for sequences. -/
def Admissible (U : Set Space) : Prop :=
  IsUpperSet U ∧ (⊤ ∈ U → ∃ a, pt a ∈ U) ∧
    ∀ f : ℕ → Space, (∀ n, f n ∉ U) → ∃ b ∉ U, ∀ n, f n ≤ b

instance : TopologicalSpace Space where
  IsOpen := Admissible
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ point.elim fun a ↦ ⟨a, trivial⟩,
    fun _ h ↦ (h 0 trivial).elim⟩
  isOpen_inter U V hu hv := by
    rcases hu.1.total hv.1 with h | h
    · rwa [inter_eq_left.mpr h]
    · rwa [inter_eq_right.mpr h]
  isOpen_sUnion S hs := by
    refine ⟨isUpperSet_sUnion (fun U h ↦ (hs U h).1), ?_, ?_⟩
    · rintro ⟨U, hu, hx⟩
      obtain ⟨a, ha⟩ := (hs U hu).2.1 hx
      exact ⟨a, mem_sUnion.mpr ⟨U, hu, ha⟩⟩
    intro f hf
    obtain ⟨b, hb, hmin⟩ := wellFounded_lt.has_min
      {b : Space | ∀ n, f n ≤ b} ⟨⊤, fun _ ↦ le_top⟩
    refine ⟨b, ?_, hb⟩
    rintro ⟨U, hu, hx⟩
    obtain ⟨c, hc, hfc⟩ := (hs U hu).2.2 f (fun n hn ↦ hf n (mem_sUnion.mpr ⟨U, hu, hn⟩))
    exact hc ((hs U hu).1 (le_of_not_gt (hmin c hfc)) hx)

theorem isOpen_above (a : Height) : IsOpen (Ioi (pt a)) := by
  refine ⟨IsUpperSet.Ioi _, fun _ ↦ ?_, fun f h ↦ ?_⟩
  · obtain ⟨b, hb⟩ := bound_height (I := Unit) (mk_le_aleph0.trans aleph0_le_continuum)
      (fun _ ↦ a)
    exact ⟨b, pt_lt.mpr (hb ())⟩
  exact ⟨pt a, lt_irrefl (pt a), fun n ↦ le_of_not_gt (h n)⟩

theorem noetherian : NoetherianSpace Space :=
  noetherianSpace_of_isOpen_isUpperSet fun _ h ↦ h.1

/-- Each closed subspace is Baire, since open sets are upper and every
sequence in the closed subspace has an upper bound there. -/
theorem completelyBaire : CompletelyBaire Space := by
  intro F hf
  have upper {U : Set F} (hu : IsOpen U) : IsUpperSet U := by
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    exact fun _ _ h hx ↦ hv.1 h hx
  constructor
  intro V ho hd
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  choose u hm hv using fun n ↦ (hd n).inter_open_nonempty U hu hn
  obtain ⟨b, hb, h⟩ := hf.isOpen_compl.2.2 (fun n ↦ (u n).val)
    (fun n hn ↦ hn (u n).property)
  refine ⟨⟨b, by_contra hb⟩, upper hu (h 0) (hm 0), mem_iInter.mpr fun n ↦ ?_⟩
  exact upper (ho n) (h n) (hv n)

end TopologyByExample.CountableSuprema
