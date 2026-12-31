/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsAxesCoding
import all TopologyByExample.Theorems.AlphaProductsStrongBlocks

/-!
# Disjoint supports with increasing heights

First use simultaneous selection on the coded coordinates. Then
extract disjoint blocks after forgetting the side tags. A fresh
coordinate is eventually nonzero and converges inside any block
whose height reaches that coordinate's side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Cardinal

namespace TopologyByExample.Alpha.Axes

open TopologyByExample.Alpha.Matrix Crossed CardinalCharacteristics

variable {I J : Type} {P : Supports I} {Q : Supports J}
  {x : Tuple} {s : Candidates} {B : ℕ → Set D}

/-- Only the second part of a support index changes when more supports are added. -/
def liftIndex (f : I → J) (i : ℕ × I) : ℕ × J := (i.1, f i.2)

/-- A feasible request remains feasible when we consider only earlier supports. -/
theorem Possible.restrict (h : Possible Q x s) (f : I → J)
    (hf : ∀ i, Q (liftIndex f i) = P i) : Possible P x s := by
  apply Strong.Feasible.restrict h (liftIndex f)
  rintro (_ | _) j <;> simp only [tagged, hf] <;> rfl

/-- Existing resolutions remain valid when new supports are added. -/
theorem Resolves.extend (h : Resolves P x s B) (f : I → J)
    (hf : ∀ i, Q (liftIndex f i) = P i) : Resolves Q x s B := by
  obtain ⟨v, hv, ht, hr⟩ := h
  refine ⟨v, hv, ht, fun k b ↦ (hr k b).imp_left ?_⟩
  rintro ⟨A, ha, hh⟩
  refine ⟨A, ?_, hh⟩
  rcases ha with h | h | ⟨j, hj, rfl⟩
  · exact .inl h
  · exact .inr (.inl h)
  exact .inr (.inr ⟨liftIndex f j, hj, (hf j).symm⟩)

/-- Form the next blocks of supports by height after decoding the cells. -/
theorem choose_blocks (hi : #(ℕ × I) < pseudoIntersectionNumber) (hs : Possible P x s) :
    ∃ B : ℕ → Set D, (∀ a, RowFinite (B a)) ∧ Pairwise (Disjoint on B) ∧
      (∀ j a, (P j ∩ B a).Finite) ∧ Resolves P x s B := by
  obtain ⟨v, E, hv, ht, he, ho, hm⟩ :=
    Strong.choose_tuples (tagged P) (encode x) (encode ∘ s) hi hs
  let G (n) := unpack '' E n
  have hg (n) : (G n).Finite := (he n).image unpack
  have hrow (d : D) : ∀ᶠ n in atTop, Disjoint (G n) (row d.1) := by
    refine (ho (.inr d)).mono fun n hn ↦ disjoint_left.mpr ?_
    rintro _ ⟨z, hz, rfl⟩ hr
    exact disjoint_left.mp hn hz (show z ∈ row d.1 from hr)
  have hold (j : ℕ × I) : ∀ᶠ n in atTop, Disjoint (G n) (P j) := by
    refine ((ho (.inl (false, j))).and (ho (.inl (true, j)))).mono fun n hn ↦
      disjoint_left.mpr ?_
    rintro _ ⟨z, hz, rfl⟩ hp
    rcases le_or_gt (tag z) j.1 with h | h
    · exact disjoint_left.mp hn.1 hz ⟨hp, h⟩
    exact disjoint_left.mp hn.2 hz ⟨hp, h⟩
  have hpt (d : D) : ∀ᶠ n in atTop, d ∉ G n := (hrow d).mono fun _ h hd ↦
    disjoint_left.mp h hd rfl
  obtain ⟨φ, hφ, hv', hd⟩ := Strong.separate_blocks hv hg hpt
  let B a := ⋃ t, G (φ (Nat.pair a t))
  have sub (a) : B a ⊆ ⋃ n, G n := iUnion_subset fun _ ↦ subset_iUnion G _
  have hstab : Stable x (s ∘ v) := stable_of_encode ht
  refine ⟨B, fun a k ↦ (Strong.union_meets hg (hrow (k, 0))).subset
    (inter_subset_inter Subset.rfl (sub a)), ?_, fun j a ↦
    (Strong.union_meets hg (hold j)).subset (inter_subset_inter Subset.rfl (sub a)),
    v ∘ φ, hv', fun k b d ↦ hφ.tendsto_atTop.eventually (hstab k b d), fun k b ↦ ?_⟩
  · intro a b h
    refine disjoint_left.mpr fun d ha hb ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp ha
    obtain ⟨l, hl⟩ := mem_iUnion.mp hb
    exact disjoint_left.mp (hd (show Nat.pair a j ≠ Nat.pair b l from
      fun h' ↦ h (Nat.pair_eq_pair.mp h').1)) hj hl
  rcases hm (coord k b) with ⟨A, ha, hh⟩ | hnew
  · obtain ⟨T, ht, hT⟩ := old_of_encode P ha
    simp only [comp_apply, encode_coord] at hh
    exact .inl ⟨T, ht, hφ.tendsto_atTop.eventually (hh.mono fun _ h ↦ hT _ h)⟩
  simp only [comp_apply, encode_coord] at hnew
  have hf : ∀ᶠ n in atTop, s (v n) k b ∈ G n := hnew.mono fun n hn ↦
    ⟨_, hn, unpack_pack b _⟩
  have hne : ∀ᶠ n in atTop, s (v n) k b ≠ origin :=
    (hf.and (hpt origin)).mono fun n hh eq ↦ hh.2 (eq ▸ hh.1)
  refine .inr ⟨hφ.tendsto_atTop.eventually hne, fun a ↦ ?_⟩
  have hp : Tendsto (Nat.pair a) atTop atTop :=
    tendsto_atTop_mono (Nat.right_le_pair a) tendsto_id
  exact ((hφ.tendsto_atTop.comp hp).eventually hf).mono fun t hh ↦ mem_iUnion.mpr ⟨t, hh⟩

end TopologyByExample.Alpha.Axes
