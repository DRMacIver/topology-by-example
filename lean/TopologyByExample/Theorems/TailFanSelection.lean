/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TailFan
public import TopologyByExample.Theorems.CountableExceptions
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Omega-Rothberger selection on a fan under CH

Choose the column heights so that each function is eventually dominated
by all but countably many columns. At step n insist on all strings of
length n in the first n rows. The maximum threshold for these nodes gives
one function to dominate, leaving countably many exceptional columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.TailFan

/-- Every function is eventually bounded by all but countably many columns. -/
def Dominating (w : Branch → ℕ → ℕ) : Prop :=
  ∀ g : ℕ → ℕ, {b | ¬∀ᶠ n in atTop, g n ≤ w b n}.Countable

/-- Under CH enumerate the functions in order type ω₁ and take a diagonal
bound on each countable initial segment. -/
theorem exists_dominating (hCH : continuum.{0} = aleph 1) :
    ∃ w : Branch → ℕ → ℕ, Dominating w := by
  classical
  have hc : #Branch = #OmegaOne := by
    simp only [Branch, mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0,
      OrdinalCardinalities.omegaOne, hCH]
  have hg : #OmegaOne = #(ℕ → ℕ) := by
    simp only [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0,
      OrdinalCardinalities.omegaOne, hCH]
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  obtain ⟨g⟩ := Cardinal.eq.mp hg
  have bound (a : OmegaOne) : ∃ f : ℕ → ℕ, ∀ b ≤ a, ∀ᶠ n in atTop, g b n ≤ f n := by
    have : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
    have : Nonempty (Iic a) := ⟨⟨a, self_mem_Iic⟩⟩
    obtain ⟨u, hu⟩ := exists_surjective_nat (Iic a)
    refine ⟨fun n ↦ (Finset.range (n + 1)).sup fun i ↦ g (u i).val n, fun b hb ↦ ?_⟩
    obtain ⟨i, hi⟩ := hu ⟨b, hb⟩
    refine (eventually_ge_atTop i).mono fun n hn ↦ ?_
    have h := Finset.le_sup (f := fun j ↦ g (u j).val n)
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))
    simpa only [hi] using h
  choose f hf using bound
  refine ⟨fun b ↦ f (e b), fun u ↦ ?_⟩
  obtain ⟨a, rfl⟩ := g.surjective u
  refine ((OmegaOne.countable_Iic a).preimage e.injective).mono fun b hb ↦ ?_
  exact le_of_not_ge fun he ↦ hb (hf (e b) a he)

open Space CoverGames

/-- At step n, insist on the first n terms of an enumeration of the protected
points and on all length n nodes in the first n rows. -/
theorem omegaRothberger {w : Branch → ℕ → ℕ} (hw : Dominating w) :
    Wins .omega .one .sequence (Space w) := by
  classical
  have : Nonempty (Space w) := ⟨tip⟩
  apply omegaRothberger_of_countable_exceptions
  intro U hu A ha
  let C := A ∪ insert tip (range (fun p : ℕ × Label ↦ (node p.1 p.2 : Space w)))
  have hc : C.Countable := ha.union ((countable_range _).insert _)
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hc
  let D (n : ℕ) := Fin (n + 1) × (Fin n → Bool)
  let L (n : ℕ) (p : D n) : Space w := node p.1.val ⟨n, p.2⟩
  choose V hv hs using fun n ↦ (hu n).2.2.2 _
    (((finite_Iic n).image e).union (finite_range (L n)))
  have hit (x) (hx : x ∈ C) : ∀ᶠ n in atTop, x ∈ V n := by
    obtain ⟨i, rfl⟩ := he hx
    exact (eventually_ge_atTop i).mono fun n hn ↦ hs n (Or.inl ⟨i, hn, rfl⟩)
  choose t ht using fun n (p : D n) ↦
    (isOpen_iff.mp ((hu n).2.1 _ (hv n))).2 p.1.val ⟨n, p.2⟩ (hs n (Or.inr (mem_range_self p)))
  let g (n : ℕ) := Finset.univ.sup (t n)
  let E := {b | ¬∀ᶠ n in atTop, g n ≤ w b n}
  let B : Set (Space w) := ⋃ k, leaf k '' E
  refine ⟨V, B, hv, countable_iUnion fun k ↦ (hw g).image _, ?_⟩
  rintro x (hx | hx)
  · exact hit _ (Or.inl hx)
  cases x with
  | tip => exact hit _ (Or.inr (Or.inl rfl))
  | node k s => exact hit _ (Or.inr (Or.inr ⟨(k, s), rfl⟩))
  | leaf k b =>
    have hb : ∀ᶠ n in atTop, g n ≤ w b n :=
      by_contra fun hn ↦ hx (mem_iUnion.mpr ⟨k, ⟨b, hn, rfl⟩⟩)
    filter_upwards [eventually_ge_atTop k, hb] with n hn h
    let p : D n := (⟨k, Nat.lt_succ_of_le hn⟩, fun i ↦ b i.val)
    exact ht n p b (fun _ ↦ rfl) ((Finset.le_sup (f := t n) (Finset.mem_univ p)).trans h)

end TopologyByExample.TailFan
