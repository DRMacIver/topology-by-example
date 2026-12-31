/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Circles

/-!
# A clopen separation away from one point

Use the first neighbourhood missing one of two closed sets to choose a colour.
Only the points different from the specified point need be coloured continuously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b e x y z U k n B D K s : ZFSet.{u}}

theorem hits_trans (hx : Hits x (hood y b)) (hy : Hits y (hood z b)) : Hits x (hood z b) :=
  hits_hood.mpr fun _ h ↦ (hits_hood.mp hx _ h).trans (hits_hood.mp hy _ h)

theorem hits_symm (hx : Hits x (hood y b)) : Hits y (hood x b) :=
  hits_hood.mpr fun _ h ↦ (hits_hood.mp hx _ h).symm

theorem disc_apart (he : IsInjection a ZFSet.omega e)
    (hx : x ⊆ a) (hy : y ⊆ a) (hne : x ≠ y) :
    Late (fun n ↦ ∀ z, Hits z (disc a e x n) → ¬ Hits z (disc a e y n)) := by
  obtain ⟨i, hi, hd⟩ := exists_coordinate hx hy hne
  exact (late_window he hi).mono fun _ _ hw _ hx hy ↦
    hd ((hits_hood.mp hx _ hw).symm.trans (hits_hood.mp hy _ hw))

/-- A coordinate neighbourhood misses D. -/
def Miss (a e D x n : ZFSet.{u}) : Prop :=
  ∀ y ∈ D, ¬ Hits y (disc a e x n)

/-- Every point of K outside D and different from s has a neighbourhood missing D. -/
def OffClosed (a e K s D : ZFSet.{u}) : Prop :=
  ∀ x ∈ K, x ≠ s → x ∉ D → ∃ n ∈ ZFSet.omega, Miss a e D x n

/-- Assign the positive colour when we first miss B no later than we first miss D. -/
def Positive (a e B D x : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, Miss a e B x n ∧ ∀ k ∈ n, ¬ Miss a e D x k

/-- A set clopen relative to the complement of s in K. -/
def Local (V : Set ZFSet.{u}) [TransitiveModel V] (a K s P : ZFSet.{u}) : Prop :=
  ∀ x ∈ K, x ≠ s → ∃ U ∈ basic V a, Hits x U ∧
    ∀ y ∈ K, Hits y U → y ≠ s ∧ (y ∈ P ↔ x ∈ P)

theorem Miss.eqv (hm : Hits y (disc a e x n)) : Miss a e D x n ↔ Miss a e D y n :=
  ⟨fun h _ hz hh ↦ h _ hz (hits_trans hh hm),
    fun h _ hz hh ↦ h _ hz (hits_trans hh (hits_symm hm))⟩

theorem Positive.of_mem (hD : x ∈ D) (hx : x ∈ K) (hs : x ≠ s)
    (hb : OffClosed a e K s B) (h : x ∉ B) : Positive a e B D x := by
  obtain ⟨n, hn, hm⟩ := hb x hx hs h
  exact ⟨n, hn, hm, fun _ _ hd ↦ hd x hD hits_self⟩

theorem Positive.not_mem (h : Positive a e B D x) : x ∉ B := by
  obtain ⟨_, _, hm, _⟩ := h
  exact fun hx ↦ hm x hx hits_self

private theorem positive_transfer (hn : n ∈ ZFSet.omega) (hb : Miss a e B x n)
    (hd : ∀ k ∈ n, ¬ Miss a e D x k) (hy : Hits y (disc a e x n)) :
    Positive a e B D y :=
  ⟨n, hn, (Miss.eqv hy).mp hb, fun _ hk hm ↦
    hd _ hk ((Miss.eqv (disc_mono (omega_subset hn hk) hy)).mpr hm)⟩

theorem positive_local (hb : OffClosed a e K s B) (hd : OffClosed a e K s D)
    (hdis : ∀ x ∈ D, x ∉ B) (hx : x ∈ K) (hs : x ≠ s) :
    Late (fun k ↦ ∀ y, Hits y (disc a e x k) → (Positive a e B D y ↔ Positive a e B D x)) := by
  by_cases h : Positive a e B D x
  · obtain ⟨n, hn, hm, hf⟩ := h
    exact (late_subset hn).mono fun _ _ hk _ hy ↦
      iff_of_true (positive_transfer hn hm hf (disc_mono hk hy)) ⟨n, hn, hm, hf⟩
  have hnot : x ∉ D := fun hD ↦ h (.of_mem hD hx hs hb (hdis x hD))
  obtain ⟨n, hn, hm⟩ := hd x hx hs hnot
  refine (late_subset hn).mono fun _ _ hk y hy ↦ iff_of_false (fun hp ↦ ?_) h
  obtain ⟨m, hmo, hbm, hdm⟩ := hp
  rcases omega_comp hn hmo with hmn | hnm
  · exact h (positive_transfer hmo hbm hdm (hits_symm (disc_mono hmn (disc_mono hk hy))))
  exact hdm n hnm ((Miss.eqv (disc_mono hk hy)).mp hm)

/-- Separate two disjoint relatively closed sets by a relatively clopen set. -/
theorem local_separator (ha : a ∈ V) (he : e ∈ V) (hi : IsInjection a ZFSet.omega e)
    (hK : K ∈ V) (hsub : ∀ x ∈ K, x ⊆ a) (hs : s ∈ K)
    (hB : B ∈ V) (hD : D ∈ V) (hb : OffClosed a e K s B) (hd : OffClosed a e K s D)
    (hdis : ∀ x ∈ D, x ∉ B) (haway : ∀ x ∈ D, x ∈ K ∧ x ≠ s) :
    ∃ P ∈ V, Local V a K s P ∧ D ⊆ P ∧ ∀ x ∈ B, x ∉ P := by
  let P := ZFSet.sep (Positive a e B D) K
  have hm : P ∈ V :=
    sep_mem_of_definable (by unfold Positive Miss disc hood window; zfdef [definable_hits]) hK
  refine ⟨P, hm, ?_, ?_, fun x hx hy ↦ (ZFSet.mem_sep.mp hy).2.not_mem hx⟩
  · intro x hx hne
    obtain ⟨n, hn, hl, hsep⟩ := ((positive_local hb hd hdis hx hne).and
      (disc_apart hi (hsub x hx) (hsub s hs) hne)).exists
    refine ⟨_, disc_mem (s := x) ha hi hn, hits_self, fun y hy hm ↦ ⟨?_, ?_⟩⟩
    · exact fun heq ↦ hsep y hm (heq ▸ hits_self)
    simp only [P, ZFSet.mem_sep, hx, hy, true_and, hl y hm]
  intro x hx
  obtain ⟨hKx, hne⟩ := haway x hx
  exact ZFSet.mem_sep.mpr ⟨hKx, .of_mem hx hKx hne hb (hdis x hx)⟩

end TopologyByExample.Forcing.SplittingLimit.Build
