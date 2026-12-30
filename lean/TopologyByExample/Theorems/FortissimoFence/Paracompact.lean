/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FortissimoFence.Basic
public import Mathlib.Topology.Compactness.Paracompact

/-!
# Locally finite tail refinements of covers of the Fortissimo fan

Adapted from the supplied Lean argument for O007 by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FortissimoFence

noncomputable section

variable {A : Type*}

local notation "I" => Fortissimo A
local notation "X" => Space A
local notation "pivot" => (Fortissimo.point : I)

theorem paracompact : ParacompactSpace X := by
  classical
  constructor
  intro α s hs he
  have covered (x : X) : ∃ j, x ∈ s j := mem_iUnion.mp (he.symm ▸ mem_univ x)
  choose pick hp using covered
  have ray (i : I) : ∃ J : Set α, J.Finite ∧ ∀ t : T, ∃ j ∈ J, (i, t) ∈ s j := by
    let b := pick (i, none)
    obtain ⟨N, hN⟩ := (op.mp (hs b)).2.2.2.1 i (hp _)
    refine ⟨insert b ((fun d ↦ pick (i, some d)) '' {d | R d ≤ N}),
      ((low N).image _).insert b, ?_⟩
    rintro (_|d)
    · exact ⟨b, mem_insert _ _, hp _⟩
    · rcases le_total N (R d) with h | h
      · exact ⟨b, mem_insert _ _, hN d h⟩
      · exact ⟨_, .inr ⟨d, h, rfl⟩, hp _⟩
  choose J hJ hj using ray
  let E (d : D) := {i : I | (i, some d) ∉ s (pick (pivot, some d))}
  have fe (d) : (E d).Finite :=
    eventually_cofinite.mp ((op.mp (hs _)).2.2.1 d (hp _))
  let V (d : D) := insert (pick (pivot, some d)) ((fun i ↦ pick (i, some d)) '' E d)
  let C := J pivot ∪ ⋃ d ∈ {d | R d ≤ 1}, V d
  have fc : C.Finite := (hJ pivot).union
    ((low 1).biUnion fun d _ ↦ ((fe d).image _).insert _)
  let U := ⋃ j ∈ C, s j
  have hu : IsOpen U := isOpen_biUnion fun j _ ↦ hs j
  have up (t : T) : (pivot, t) ∈ U := by
    obtain ⟨j, h₁, h₂⟩ := hj pivot t
    exact mem_iUnion₂.mpr ⟨j, .inl h₁, h₂⟩
  have init (i : I) (d) (hd : R d ≤ 1) : (i, some d) ∈ U := by
    by_cases h : i ∈ E d
    · exact mem_iUnion₂.mpr ⟨pick (i, some d), .inr (mem_iUnion₂.mpr
        ⟨d, hd, .inr ⟨i, h, rfl⟩⟩), hp _⟩
    · exact mem_iUnion₂.mpr ⟨pick (pivot, some d), .inr (mem_iUnion₂.mpr
        ⟨d, hd, mem_insert _ _⟩), not_not.mp h⟩
  let bad (t : T) := {i : I | (i, t) ∉ U}
  have fb (d) : (bad (some d)).Finite :=
    eventually_cofinite.mp ((op.mp hu).2.2.1 d (up _))
  let B := ⋃ t, bad t
  have cb : B.Countable := by
    refine countable_iUnion ?_
    rintro (_|d)
    · exact mem_cocountable.mp ((op.mp hu).2.2.2.2 (up _))
    · exact (fb d).countable
  have pb : pivot ∉ B := fun h ↦ by obtain ⟨t, ht⟩ := mem_iUnion.mp h; exact ht (up t)
  have : Countable B := cb
  obtain ⟨idx, hi⟩ := Countable.exists_injective_nat B
  let e : B ↪ ℕ := ⟨idx, hi⟩
  let P (i : B) (n : ℕ) := n = e i + 2 ∨ ∃ d : D, R d = n ∧ i.val ∈ bad (some d)
  have pp (i : B) : ∃ n, P i n := ⟨e i + 2, .inl rfl⟩
  let N (i : B) := Nat.find (pp i)
  have nlarge (i : B) : 1 < N i := by
    rcases Nat.find_spec (pp i) with h | ⟨d, h, hd⟩
    · change 1 < Nat.find (pp i)
      rw [h]; omega
    · exact lt_of_not_ge fun hle ↦ hd (init _ d (h.trans_le hle))
  have small (n : ℕ) : {i : B | N i ≤ n}.Finite := by
    have m := (low n).biUnion fun d _ ↦ fb d
    refine (((finite_Iic n).preimage e.injective.injOn).union
      (m.preimage Subtype.val_injective.injOn)).subset ?_
    intro i hi
    change N i ≤ n at hi
    rcases (show P i (N i) from Nat.find_spec (pp i)) with h | ⟨d, h, hd⟩
    · exact .inl (le_trans (Nat.le_add_right _ _) (h.symm.trans_le hi))
    · exact .inr (mem_iUnion₂.mpr ⟨d, h.trans_le hi, hd⟩)
  let tail (i : I) (n : ℕ) : Set X :=
    {x | x.1 = i ∧ ∀ d : D, x.2 = some d → n ≤ R d}
  have ti (i : I) (n : ℕ) (hi : i ≠ pivot) (hn : 0 < n) : IsOpen (tail i n) := by
    apply op.mpr
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · intro j _ h
      exact (hn.not_ge (h.2 z rfl)).elim
    · intro j d e h k
      refine ⟨h.1, fun b hb ↦ ?_⟩
      obtain rfl := Option.some.inj hb
      exact (h.2 d rfl).trans k.2
    · exact fun _ h ↦ (hi h.1.symm).elim
    · intro j h
      exact ⟨n, fun d hd ↦ ⟨h.1, fun b hb ↦ (Option.some.inj hb) ▸ hd⟩⟩
    · exact fun h ↦ (hi h.1.symm).elim
  let W : Set X := {x | ∀ i : B, x.1 = i.val → ∃ d, x.2 = some d ∧ L d + 1 < N i}
  have wo : IsOpen W := by
    refine op.mpr ⟨fun _ _ _ i _ ↦ ⟨z, rfl, nlarge i⟩, ?_, ?_, ?_, ?_⟩
    · intro j d e h k i he
      obtain ⟨b, hb, hl⟩ := h i he
      obtain rfl := Option.some.inj hb
      exact ⟨e, rfl, (Nat.succ_le_succ k.1).trans_lt hl⟩
    · intro d _
      filter_upwards [((small (L d + 1)).image Subtype.val).eventually_cofinite_notMem] with j hj
      intro i e
      exact ⟨d, rfl, lt_of_not_ge fun h ↦ hj ⟨i, h, e.symm⟩⟩
    · intro j h
      refine ⟨0, fun d _ i e ↦ ?_⟩
      obtain ⟨b, hb, _⟩ := h i e
      cases hb
    · intro _
      exact mem_cocountable.mpr (cb.mono fun j hj ↦ by
        by_contra h
        exact hj fun i e ↦ (h ((show i.val = j from e.symm) ▸ i.property)).elim)
  have away (i : B) : Disjoint (tail i.val (N i)) W := by
    refine Set.disjoint_left.mpr ?_
    intro x hx hw
    obtain ⟨d, hd, h⟩ := hw i hx.1
    exact h.not_ge ((hx.2 d hd).trans d.property.2)
  let β := C ⊕ (Σ i : B, J i.val)
  let t : β → Set X := Sum.elim (fun j ↦ s j.val)
    (fun y ↦ tail y.1.val (N y.1) ∩ s y.2.val)
  refine ⟨β, t, ?_, ?_, ?_, ?_⟩
  · rintro (j|⟨i, j⟩)
    · exact hs _
    · exact (ti _ _ (fun h ↦ pb (h ▸ i.property)) (Nat.zero_lt_of_lt (nlarge i))).inter (hs _)
  · refine eq_univ_of_forall ?_
    rintro ⟨i, u⟩
    by_cases h : (i, u) ∈ U
    · obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp h
      exact mem_iUnion.mpr ⟨.inl ⟨j, hj⟩, h⟩
    have hi : i ∈ B := mem_iUnion.mpr ⟨u, h⟩
    let b : B := ⟨i, hi⟩
    obtain ⟨j, hj, hs⟩ := hj i u
    refine mem_iUnion.mpr ⟨.inr ⟨b, ⟨j, hj⟩⟩, ⟨rfl, fun d hd ↦ ?_⟩, hs⟩
    exact Nat.find_min' (pp b) (.inr ⟨d, rfl, show (i, some d) ∉ U by rwa [← hd]⟩)
  · intro x
    have : Finite C := fc
    have fin : (range (Sum.inl : C → β)).Finite := finite_range _
    by_cases h : x ∈ W
    · refine ⟨W, wo.mem_nhds h, fin.subset ?_⟩
      rintro (j|⟨i, j⟩) ⟨y, hy, hz⟩
      · exact ⟨j, rfl⟩
      · exact (Set.disjoint_left.mp (away i) hy.1 hz).elim
    have hx : x.1 ∈ B := by
      by_contra e
      exact h fun i he ↦ (e ((show i.val = x.1 from he.symm) ▸ i.property)).elim
    let i : B := ⟨x.1, hx⟩
    have ht : x ∈ tail x.1 1 := by
      refine ⟨rfl, fun d hd ↦ ?_⟩
      by_contra! h0
      apply h
      exact fun j _ ↦ ⟨d, hd, lt_of_le_of_lt (Nat.succ_le_succ (d.property.1.trans
        (Nat.le_of_lt_succ h0))) (nlarge j)⟩
    have : Finite (J i.val) := hJ i.val
    let v (j : J i.val) : β := .inr ⟨i, j⟩
    refine ⟨_, (ti x.1 1 (fun e ↦ pb (e ▸ hx)) one_pos).mem_nhds ht,
      (fin.union (finite_range v)).subset ?_⟩
    rintro (j|⟨b, j⟩) ⟨y, hy, hz⟩
    · exact .inl ⟨j, rfl⟩
    · have eb : b = i := Subtype.ext (hy.1.1.symm.trans hz.1)
      subst b
      exact .inr ⟨j, rfl⟩
  · rintro (j|⟨i, j⟩)
    · exact ⟨j.val, Subset.rfl⟩
    · exact ⟨j.val, inter_subset_right⟩

end

end TopologyByExample.FortissimoFence
