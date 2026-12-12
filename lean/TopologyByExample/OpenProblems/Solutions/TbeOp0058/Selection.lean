/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Induction
public import Mathlib.Topology.UrysohnsLemma

/-!
# Selecting periodic intervals on a dendroid

The allowed real values at a point form translates of a short open interval
by multiples of a fixed period. Two selections on compact pieces can be
aligned by a single period shift on their connected overlap. An open
neighborhood of that overlap then permits interpolation by Urysohn's lemma.
The period is normalized to thirty for the three-set cover construction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

/-- The union of the integer translates of `(a,b)` with period thirty. -/
def Band (a b t : ℝ) : Prop :=
  ∃ n : ℤ, a + 30 * n < t ∧ t < b + 30 * n

variable {a b s t : ℝ}

/-- Adding a multiple of the period preserves a band. -/
theorem Band.shift (h : Band a b t) (k : ℤ) : Band a b (t + 30 * k) := by
  obtain ⟨n, hn, hn'⟩ := h
  exact ⟨n+k, by push_cast; linarith, by push_cast; linarith⟩

/-- Inclusion for intervals nested within one period. -/
theorem Band.mono {a' b' : ℝ} (h : Band a b t) (hl : a' ≤ a) (hr : b ≤ b') :
    Band a' b' t := by
  obtain ⟨n, hn, hn'⟩ := h
  exact ⟨n, by linarith, by linarith⟩

private theorem align (hw : b - a < 15) (hs : Band a b s) (ht : Band a b t) :
    ∃ k : ℤ, |s - (t + 30 * k)| < 15 := by
  obtain ⟨m, hm, hm'⟩ := hs
  obtain ⟨n, hn, hn'⟩ := ht
  refine ⟨m - n, ?_⟩
  push_cast
  rw [abs_lt]
  constructor <;> linarith

private theorem unique_shift {k l : ℤ} (hk : |s - (t + 30 * k)| < 15)
    (hl : |s - (t + 30 * l)| < 15) : k = l := by
  rw [abs_lt] at hk hl
  rcases lt_trichotomy k l with h | h | h
  · have h' : (k : ℝ) + 1 ≤ l := by exact_mod_cast h
    linarith
  · exact h
  · have h' : (l : ℝ) + 1 ≤ k := by exact_mod_cast h
    linarith

private theorem interpolate (hw : b - a < 15) (hs : Band a b s) (ht : Band a b t)
    (hne : |s - t| < 15) {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    Band a b ((1 - u) * s + u * t) := by
  obtain ⟨m, hm, hm'⟩ := hs
  obtain ⟨n, hn, hn'⟩ := ht
  have he : m - n = 0 := unique_shift (s := s) (t := t)
    (by push_cast; rw [abs_lt]; constructor <;> linarith) (by simpa using hne)
  obtain rfl := sub_eq_zero.mp he
  have aux (x y : ℝ) (hx : x < s) (hy : x < t) (hs' : s < y) (ht' : t < y) :
      x < (1 - u) * s + u * t ∧ (1 - u) * s + u * t < y := by
    rcases le_total s t with h | h
    · constructor <;> nlinarith [hu.1, hu.2]
    · constructor <;> nlinarith [hu.1, hu.2]
  exact ⟨_, aux _ _ hm hn hm' hn'⟩

variable {X : Type} [MetricSpace X] {D : Set X} {R : X → ℝ → Prop}

/-- Membership of a continuous real map in a band is an open condition. -/
theorem open_band (a b : ℝ) {f : X → ℝ} (hf : Continuous f) : IsOpen {x | Band a b (f x)} := by
  rw [isOpen_iff_forall_mem_open]
  rintro x ⟨n, hn, hn'⟩
  exact ⟨f ⁻¹' Ioo (a + 30*n) (b + 30*n), fun _ hy ↦ ⟨n, hy⟩, isOpen_Ioo.preimage hf,
    hn, hn'⟩

private theorem common_shift {E : Set X} (he : IsPreconnected E) {f g : X → ℝ}
    (hf : Continuous f) (hg : Continuous g)
    (h : ∀ x ∈ E, ∃ k : ℤ, |f x - (g x + 30 * k)| < 15) :
    ∃ k : ℤ, ∀ x ∈ E, |f x - (g x + 30 * k)| < 15 := by
  rcases E.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨0, by simp⟩
  obtain ⟨k, hk⟩ := h x hx
  let U (n : ℤ) := {y | |f y - (g y + 30 * n)| < 15}
  have hu (n : ℤ) : IsOpen (U n) :=
    isOpen_lt (hf.sub (hg.add continuous_const)).abs continuous_const
  let W := ⋃ n ∈ ({k} : Set ℤ)ᶜ, U n
  have hd : Disjoint (U k) W := by
    apply disjoint_left.mpr
    intro y hy hyw
    obtain ⟨n, hn, he'⟩ := mem_iUnion₂.mp hyw
    exact hn (unique_shift he' hy)
  have hs : E ⊆ U k ∪ W := by
    intro y hy
    obtain ⟨n, hn⟩ := h y hy
    by_cases e : n = k
    · exact .inl (e ▸ hn)
    · exact .inr (mem_iUnion₂.mpr ⟨n, e, hn⟩)
  have hsub := he.subset_left_of_subset_union (hu k)
    (isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hu n) hd hs ⟨x, hx, hk⟩
  exact ⟨k, fun _ hy ↦ hsub hy⟩

/-- Every open constraint on a closed subset of a dendroid whose allowed values
are copies of one nonempty interval of width less than half the period admits a
continuous selection on that subset, defined on the whole ambient space. -/
theorem periodic_selection (hX : IsDendroid X) (hD : IsClosed D)
    (hopen : ∀ f : X → ℝ, Continuous f → IsOpen {x | R x (f x)})
    (hspec : ∀ x ∈ D, ∃ a b : ℝ, a < b ∧ b - a < 15 ∧ ∀ t, R x t ↔ Band a b t) :
    ∃ f : X → ℝ, Continuous f ∧ ∀ x ∈ D, R x (f x) := by
  let P (K : Set X) := ∃ f : X → ℝ, Continuous f ∧ ∀ x ∈ K, R x (f x)
  apply compact_induction hX D hD P
  · intro K hs hk
    rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact ⟨fun _ ↦ 0, continuous_const, by simp⟩
    obtain ⟨a, b, hab, _, he⟩ := hspec x (hs hx)
    refine ⟨fun _ ↦ (a+b)/2, continuous_const, ?_⟩
    intro y hy
    rw [hk hy hx]
    exact (he _).mpr ⟨0, by norm_num; linarith, by norm_num; linarith⟩
  · rintro A B ha hb hA hB hc ⟨f, hf, hfa⟩ ⟨g, hg, hgb⟩
    obtain ⟨k, hk⟩ := common_shift hc hf hg (by
      intro x hx
      obtain ⟨a, b, _, hw, he⟩ := hspec x (ha hx.1)
      exact align hw ((he _).mp (hfa x hx.1)) ((he _).mp (hgb x hx.2)))
    let w := fun x ↦ g x + 30 * (k : ℝ)
    have hw : Continuous w := hg.add continuous_const
    have hwb : ∀ x ∈ B, R x (w x) := by
      intro x hx
      obtain ⟨a, b, _, _, he⟩ := hspec x (hb hx)
      exact (he _).mpr (((he _).mp (hgb x hx)).shift k)
    let U := {x | R x (f x)} ∩ {x | R x (w x)} ∩ {x | |f x - w x| < 15}
    have hu : IsOpen U := ((hopen _ hf).inter (hopen _ hw)).inter
      (isOpen_lt (hf.sub hw).abs continuous_const)
    have hd : Disjoint (A \ U) (B \ U) := disjoint_left.mpr fun x h₁ h₂ ↦
      h₁.2 ⟨⟨hfa x h₁.1, hwb x h₂.1⟩, hk x ⟨h₁.1, h₂.1⟩⟩
    obtain ⟨u, hu₀, hu₁, hub⟩ := exists_continuous_zero_one_of_isClosed
      (hA.sdiff hu) (hB.sdiff hu) hd
    refine ⟨fun x ↦ (1 - u x) * f x + u x * w x,
      ((continuous_const.sub u.continuous).mul hf).add (u.continuous.mul hw), ?_⟩
    intro x hx
    by_cases hxu : x ∈ U
    · obtain ⟨a, b, _, hw', he⟩ := hspec x (union_subset ha hb hx)
      exact (he _).mpr (interpolate hw' ((he _).mp hxu.1.1)
        ((he _).mp hxu.1.2) hxu.2 (hub x))
    rcases hx with hx | hx
    · simpa only [show u x = 0 from hu₀ ⟨hx, hxu⟩, sub_zero, one_mul, zero_mul, add_zero]
        using hfa x hx
    · simpa only [show u x = 1 from hu₁ ⟨hx, hxu⟩, sub_self, zero_mul, one_mul, zero_add]
        using hwb x hx
  · rintro K _ ⟨f, hf, h⟩
    exact ⟨_, hopen f hf, fun x hx ↦ h x hx, fun _ hs _ ↦ ⟨f, hf, fun _ hx ↦ hs hx⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0058
