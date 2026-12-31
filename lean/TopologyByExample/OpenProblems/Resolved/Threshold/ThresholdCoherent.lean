/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Ladders.MovingBounds

/-!
# Coherent colourings with avoidance requirements

Extend a coherent sequence of finite colourings of countable ordinals
by resolving any conflicts in order of a countable enumeration.
An unused colour then allows a simultaneous avoidance requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Threshold

open OrdinalCombinatorics Opit2Ch01To17 Order

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {q : ℕ}

/-- Agreement up to a finite set below b. -/
def Agree (b : Ω) (f g : Ω → Fin q) : Prop :=
  {x | x < b ∧ f x ≠ g x}.Finite

/-- Points requested for colour i should not get colour i. -/
def Avoids (b : Ω) (R : Fin q → Set Ω) (f : Ω → Fin q) : Prop :=
  ∀ i, {x | x < b ∧ x ∈ R i ∧ f x = i}.Finite

/-- Coherence over an initial segment of the ordinals. -/
def Thread {a : Ω} (h : Iio a → Ω → Fin q) : Prop :=
  ∀ u v, u.val ≤ v.val → Agree u.val (h u) (h v)

private theorem differences {a : Ω} {h : Iio a → Ω → Fin q} (ht : Thread h)
    (u v : Iio a) : {x | x < u.val ∧ x < v.val ∧ h u x ≠ h v x}.Finite := by
  rcases le_total u.val v.val with huv | hvu
  · exact (ht u v huv).subset fun _ hx ↦ ⟨hx.1, hx.2.2⟩
  · exact (ht v u hvu).subset fun _ hx ↦ ⟨hx.2.1, Ne.symm hx.2.2⟩

private theorem extend [NeZero q] {a : Ω} (h : Iio a → Ω → Fin q) (ht : Thread h) :
    ∃ f : Ω → Fin q, ∀ b : Iio a, Agree b.val (h b) f := by
  classical
  let e := codeBelow a
  have hm (x : Ω) (hx : ∃ b : Iio a, x < b.val) :
      ∃ b : Iio a, x < b.val ∧ ∀ c : Iio a, x < c.val → e b ≤ e c := by
    have H : ∃ n, ∃ b : Iio a, x < b.val ∧ e b = n :=
      ⟨_, hx.choose, hx.choose_spec, rfl⟩
    obtain ⟨b, hb, he⟩ := Nat.find_spec H
    exact ⟨b, hb, fun c hc ↦ he ▸ Nat.find_min' H ⟨c, hc, rfl⟩⟩
  let f (x : Ω) := if hx : ∃ b : Iio a, x < b.val then h (hm x hx).choose x else 0
  refine ⟨f, fun b ↦ ?_⟩
  let C := e ⁻¹' Iic (e b)
  have hc : C.Finite := (finite_Iic _).preimage e.injective.injOn
  refine (hc.biUnion fun v _ ↦ differences ht b v).subset ?_
  rintro x ⟨hx, hn⟩
  have he : ∃ c : Iio a, x < c.val := ⟨b, hx⟩
  have hh := (hm x he).choose_spec
  exact mem_biUnion (show (hm x he).choose ∈ C from hh.2 b hx)
    ⟨hx, hh.1, by simpa only [f, dite_eq_left he] using hn⟩

private theorem extension [NeZero q] {a : Ω} (h : Iio a → Ω → Fin q) (R : Fin q → Set Ω) :
    ∃ f : Ω → Fin q, Thread h →
      (∀ b : Iio a, Agree b.val (h b) f) ∧
      ((∃ j, R j = ∅) → (∀ b : Iio a, Avoids b.val R (h b)) →
        ∀ i, ∀ x ∈ R i, f x ≠ i) := by
  classical
  by_cases ht : Thread h
  · obtain ⟨g, hg⟩ := extend h ht
    by_cases hR : (∃ j, R j = ∅) ∧ (∀ b : Iio a, Avoids b.val R (h b))
    · obtain ⟨⟨j, hj⟩, hr⟩ := hR
      let f (x : Ω) := if x ∈ R (g x) then j else g x
      refine ⟨f, fun _ ↦ ⟨fun b ↦ ?_, fun _ _ i x hx he ↦ ?_⟩⟩
      · refine ((hg b).union (finite_iUnion (hr b))).subset ?_
        rintro x ⟨hx, hn⟩
        by_cases he : h b x = g x
        · right
          refine mem_iUnion.mpr ⟨g x, hx, ?_, he⟩
          by_contra H
          exact hn (he.trans (by simp [f, H]))
        · exact Or.inl ⟨hx, he⟩
      · unfold f at he
        split at he
        · subst i
          exact (hj ▸ hx : x ∈ (∅ : Set Ω))
        · subst i
          contradiction
    · exact ⟨g, fun _ ↦ ⟨hg, fun hj hr ↦ (hR ⟨hj, hr⟩).elim⟩⟩
  · exact ⟨fun _ ↦ 0, fun ht' ↦ (ht ht').elim⟩

/-- A colouring of each initial segment, coherent modulo finite sets. -/
def Coherent (c : Ω → Ω → Fin q) : Prop :=
  ∀ b a, b ≤ a → Agree b (c b) (c a)

theorem avoid_requirements [NeZero q] (R : Ω → Fin q → Set Ω) :
    ∃ c : Ω → Ω → Fin q, Coherent c ∧ ∀ a, (∃ j, R a j = ∅) →
      (∀ b < a, Avoids b (R a) (c b)) → ∀ i, ∀ x ∈ R a i, c a x ≠ i := by
  classical
  have hw : WellFounded ((· < ·) : Ω → Ω → Prop) := wellFounded_lt
  let c := hw.fix fun a f ↦ (extension (fun b : Iio a ↦ f b.val b.property) (R a)).choose
  have he (a : Ω) : c a = (extension (fun b : Iio a ↦ c b.val) (R a)).choose := hw.fix_eq _ _
  have hs (a : Ω) := (extension (fun b : Iio a ↦ c b.val) (R a)).choose_spec
  simp only [← he] at hs
  have hc : Coherent c := by
    intro b a h
    induction a using hw.induction generalizing b with
    | h a ih =>
      rcases h.eq_or_lt with rfl | h
      · simp [Agree]
      · exact (hs a (fun u v huv ↦ ih v.val v.property u.val huv)).1 ⟨b, h⟩
  exact ⟨c, hc, fun a hj hr ↦ (hs a (fun u v huv ↦ hc _ _ huv)).2 hj
    fun b ↦ hr b.val b.property⟩

end TopologyByExample.OpenProblems.Resolved.Threshold
