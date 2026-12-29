/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Tests
public import TopologyByExample.Forcing.FreeQSet.Hechler
public import TopologyByExample.Forcing.FreeQSet.Free

/-!
# Agreement of the coordinate filters over a finite family of extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u v

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {ι : Type v} [Finite ι] {O δ : ZFSet.{u}} {R z x : ι → ZFSet.{u}}
  {V : ι → Set ZFSet.{u}} [∀ i, TransitiveModel (V i)]
  {d : ∀ i, Presentation (V i) O (R i) (z i)}

/-- Extend a tuple whose visible parts match, hitting a dense set on one side. -/
private theorem meet_side (i : ι) (hc : ∀ j, Compares (d i) (d j) δ)
    (hr : (d i).Reflects) (hx : ∀ j, x j ∈ O)
    (ha : ∀ j, Matches (V i) (V j) (z i) (z j) δ (x i) (x j))
    {D : ZFSet.{u}} (hd : D ∈ V i) (dense : ∀ a ∈ O, ∃ b ∈ D, ZFSet.pair b a ∈ R i) :
    ∃ r ∈ D, ZFSet.pair r (x i) ∈ R i ∧ ∀ j, ∃ s, ZFSet.pair s (x j) ∈ R j ∧
      Matches (V i) (V j) (z i) (z j) δ r s := by
  rcases (d i).cases with h | h | h
  · have h' (j) := ((hc j).hechler h).1
    obtain ⟨r, hr, hp, he⟩ := meet_hechler (W := V) (q := x)
      ((d i).hechler h).2.2 (fun j ↦ ((d j).hechler (h' j)).2.2)
      (d i).he (d i).mem (d i).ordinal_mem (d i).pre (hx i) hx
      (fun j ↦ (match_hechler h (h' j)).mp (ha j)) hd dense
    refine ⟨r, hr, hp, fun j ↦ ?_⟩
    obtain ⟨s, hs, hm⟩ := he j
    exact ⟨s, hs, (match_hechler h (h' j)).mpr hm⟩
  · have h' (j) := ((hc j).free h).1
    obtain ⟨r, hr, hp, he⟩ := meet_free (W := V) (q := x)
      ((d i).free h).2.2.2 (fun j ↦ ((d j).free (h' j)).2.2.2)
      (d i).he (d i).mem (d i).ordinal_mem (d i).pre (fun j ↦ ((hc j).free h).2.1)
      ((d i).free h).1 (fun j ↦ ((d j).free (h' j)).1) (hx i) hx
      (fun j ↦ (match_free h (h' j)).mp (ha j)) hd dense
    refine ⟨r, hr, hp, fun j ↦ ?_⟩
    obtain ⟨s, hs, hm⟩ := he j
    exact ⟨s, hs, (match_free h (h' j)).mpr hm⟩
  · have h' (j) := ((hc j).separate h).1
    obtain ⟨U, hu, hn, hs⟩ := hr h
    have hp (j) : x j ∈ aleph1In (V j) := by rw [(d j).ordinal]; exact hx j
    have pre := (d i).pre
    rw [← (d i).ordinal] at pre dense
    obtain ⟨r, hr, hp, he⟩ := meet_q (W := V) (q := x)
      ((d i).separate h).2.2.2 (fun j ↦ ((d j).separate (h' j)).2.2.2)
      (d i).he (d i).hs (fun j ↦ (d j).hs) (fun j ↦ ((d j).separate (h' j)).1.1)
      pre hu hn hs (fun j ↦ ((hc j).separate h).2.1) (hp i) hp
      (fun j ↦ (match_sep h (h' j) (hx i) (hx j)).mp (ha j)) hd dense
    refine ⟨r, hr, hp, fun j ↦ ?_⟩
    obtain ⟨s, hs, hm⟩ := he j
    exact ⟨s, hs, (match_sep h (h' j) ((d i).pre.left hp) ((d j).pre.left hs)).mpr hm⟩

/-- The tuple has a common visible part. -/
@[expose] def SameView (V : ι → Set ZFSet.{u}) (z : ι → ZFSet.{u}) (δ : ZFSet.{u})
    (x : ι → ZFSet.{u}) : Prop :=
  ∃ t, ∀ i, View (V i) (z i) δ (x i) t

private theorem meet_all (hc : ∀ i j, Compares (d i) (d j) δ)
    (hr : ∀ i, (d i).Reflects) (hx : ∀ i, x i ∈ O) (ha : SameView V z δ x)
    (i : ι) (D : ZFSet.{u}) (hd : D ∈ V i)
    (dense : ∀ a ∈ O, ∃ b ∈ D, ZFSet.pair b a ∈ R i) :
    ∃ y, (∀ j, ZFSet.pair (y j) (x j) ∈ R j) ∧ SameView V z δ y ∧ y i ∈ D := by
  classical
  obtain ⟨a, h⟩ := ha
  obtain ⟨r, hr, hp, he⟩ := meet_side i (hc i) (hr i) hx
    (fun j ↦ ⟨a, h i, h j⟩) hd dense
  choose s hs hm using he
  obtain ⟨t, ht, -⟩ := hm i
  refine ⟨Function.update s i r, fun j ↦ ?_, ⟨t, fun j ↦ ?_⟩, by simpa using hr⟩
  · by_cases hji : j = i
    · subst j
      simpa using hp
    rw [Function.update_of_ne hji]
    exact hs j
  · by_cases hji : j = i
    · subst j
      simpa using ht
    rw [Function.update_of_ne hji]
    obtain ⟨u, hu, hv⟩ := hm j
    exact (d i).unique ((d i).pre.left hp) hu ht ▸ hv

/-- Coordinate generics can be chosen in agreement below the cut and with a cofinal
supply of tuples of matching conditions. -/
theorem exists_coordinate [Nonempty ι] (hc : ∀ i j, Compares (d i) (d j) δ)
    (hr : ∀ i, (d i).Reflects) (hv : ∀ i, (V i).Countable) (hx : ∀ i, x i ∈ O)
    (ha : SameView V z δ x) :
    ∃ g : ι → ZFSet.{u}, (∀ i, Hechler.IsGenericSet (V i) O (R i) (g i)) ∧
      (∀ i, x i ∈ g i) ∧ (∀ i j, ∀ t ∈ δ, t ∈ g i → t ∈ g j) ∧
      ∀ p : ι → ZFSet.{u}, (∀ i, p i ∈ g i) → ∃ q, (∀ i, q i ∈ g i) ∧
        (∀ i, ZFSet.pair (q i) (p i) ∈ R i) ∧ SameView V z δ q := by
  obtain ⟨g, hg, h₁, h₂, h₃, -⟩ := Pairing.exists_family
    (K := δ) (A := SameView V z δ) hv (fun i ↦ (d i).ordinal_mem) (fun i ↦ (d i).mem)
    (fun i ↦ (d i).pre) (fun _ hp hm i D hd hdense ↦ by
      obtain ⟨y, hy, hs, hmem⟩ := meet_all hc hr hp hm i D hd hdense
      have pre := (d i).pre
      exact ⟨y, hy, hs, y i, hmem, pre.refl _ (pre.left (hy i))⟩)
    (fun _ hp ⟨a, h⟩ i j _ ht ↦ (hc i j).test (hp i) (hp j) ⟨a, h i, h j⟩ ht)
    (fun (_ : Empty) _ ↦ True) (fun _ _ _ k ↦ nomatch k) hx ha
  exact ⟨g, hg, h₁, h₂, h₃⟩

end TopologyByExample.Forcing.FreeQSet
