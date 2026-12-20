/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredFan
public import TopologyByExample.Spaces.ColouredChoice
public import TopologyByExample.Spaces.ColouredRecursion

/-!
# The coloured ladder fan under diamond

Every finite subfamily of the supports appears at some stage. Consequently
the simultaneous avoidance conditions preserved by the recursion hold for
the entire family. The two ladder requirements follow by guessing either
an unbounded set at a limit point or a countable set above its bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.Coloured

open OrdinalCombinatorics

/-- The least countable ordinal supplies the initial stage. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

private def support (o : Oracle) (i : I) : Set I := (rows o i).a

private def through (o : Oracle) (j : I) :=
  insert (support o j) (range (fun i : Iio j ↦ support o i))

private theorem extend_good {o : Oracle} {S : ℕ → Options} {a : I} {D : Set I} (ha : a ∈ D)
    (h : ∀ j ∈ D, a ≤ j → Good S (through o j)) : Good S (support o '' D) := by
  classical
  intro F hF
  choose f hf he using fun s : F ↦ hF s.property
  let G := insert a (Finset.univ.image f)
  have ha' : a ∈ G := Finset.mem_insert_self _ _
  let j := G.max' ⟨a, ha'⟩
  have hj : j ∈ D := by
    rcases Finset.mem_insert.mp (show j ∈ G from Finset.max'_mem _ _) with e | hm
    · exact e.symm ▸ ha
    obtain ⟨s, _, e⟩ := Finset.mem_image.mp hm
    exact e ▸ hf s
  apply h j hj (Finset.le_max' G a ha') F
  intro s hs
  let t : F := ⟨s, hs⟩
  have le : f t ≤ j := Finset.le_max' G _ (Finset.mem_insert_of_mem
    (Finset.mem_image.mpr ⟨t, Finset.mem_univ _, rfl⟩))
  rcases le.eq_or_lt with e | lt
  · exact Or.inl ((he t).symm.trans (congrArg _ e))
  exact Or.inr ⟨⟨f t, lt⟩, he t⟩

private theorem persist {o : Oracle} {a : I}
    (h : Good (rows o a).sel (through o a)) : Good (rows o a).sel (range (support o)) := by
  have aux (j : I) : a ≤ j → Good (rows o a).sel (through o j) := by
    refine wellFounded_lt.induction (C := fun j ↦ a ≤ j → Good (rows o a).sel (through o j)) j ?_
    · intro j ih le
      rcases le.eq_or_lt with rfl | lt
      · exact h
      apply (valid o j).keep _ ⟨⟨a, lt⟩, rfl⟩
      have hh := extend_good (o := o) (S := (rows o a).sel) (a := a) (D := Iio j) lt
        (fun k hk ↦ ih k hk)
      rw [image_eq_range] at hh
      exact hh
  rw [← image_univ]
  exact extend_good (mem_univ a) (fun j _ ↦ aux j)

private theorem unbounded (o : Oracle) (B : Set I) (hn : ¬B.Countable) (n : ℕ) :
    ∃ i, (rows o i).t = n ∧ (B ∩ support o i).Infinite := by
  classical
  have above (b : I) : ∃ c ∈ B, b < c := by
    obtain ⟨b', hb⟩ := exists_gt b
    obtain ⟨c, hc, hbc⟩ := isCofinal_of_uncountable hn b'
    exact ⟨c, hc, hb.trans_le hbc⟩
  choose f hf hg using above
  obtain ⟨a, hl, hcl, he⟩ := o.ladder n B f
  have avoid (F : Finset (Iio a)) :
      ((B ∩ Iio a) \ parts (fun i : Iio a ↦ support o i) F).Infinite := by
    intro hfin
    let G := insert ⊥ (hfin.toFinset ∪ F.image Subtype.val)
    have hbot : (⊥ : I) ∈ G := Finset.mem_insert_self _ _
    let j := G.max' ⟨⊥, hbot⟩
    have hj : j < a := by
      rcases Finset.mem_insert.mp (show j ∈ G from Finset.max'_mem _ _) with e | hm
      · exact e.symm ▸ hl.bot_lt
      rcases Finset.mem_union.mp hm with hb | hi
      · exact (hfin.mem_toFinset.mp hb).1.2
      obtain ⟨i, _, e⟩ := Finset.mem_image.mp hi
      exact e ▸ i.property
    apply (hg j).not_ge
    apply Finset.le_max' G
    refine Finset.mem_insert_of_mem (Finset.mem_union_left _ (hfin.mem_toFinset.mpr
      ⟨⟨hf j, hcl j hj⟩, ?_⟩))
    intro hmem
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hmem
    have hij : i.val ≤ j := Finset.le_max' G _ (Finset.mem_insert_of_mem
      (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨i, hi, rfl⟩)))
    exact (hg j).not_ge ((show f j < i.val from (valid o i).below hx).le.trans hij)
  obtain ⟨ht, hs, hi⟩ := (valid o a).hit _ _ he inter_subset_right avoid
  exact ⟨a, ht, hi.mono (fun x hx ↦ ⟨(hs hx).1, hx⟩)⟩

private theorem bounded (o : Oracle) (B : Set I) (hc : B.Countable) (n : ℕ)
    (hh : ∀ i, n < (rows o i).t → (B ∩ support o i).Finite) :
    ∃ F : Finset I, (B \ ⋃ i ∈ F, support o i).Finite := by
  classical
  obtain ⟨b, hb⟩ := exists_bound_of_countable hc
  obtain ⟨a, hl, hcl, he⟩ := o.ladder (n+1) B (fun _ ↦ b)
  have hba : B ⊆ Iio a := hb.trans (Iio_subset_Iio (hcl ⊥ hl.bot_lt).le)
  rw [inter_eq_self_of_subset_left hba] at he
  by_contra hn
  have avoid (F : Finset (Iio a)) :
      (B \ parts (fun i : Iio a ↦ support o i) F).Infinite := by
    intro hfin
    apply hn
    refine ⟨F.image Subtype.val, hfin.subset fun x hx ↦ ⟨hx.1, fun hm ↦ hx.2 ?_⟩⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
    exact mem_iUnion₂.mpr ⟨i.val, Finset.mem_image.mpr ⟨i, hi, rfl⟩, hxi⟩
  obtain ⟨ht, hs, hi⟩ := (valid o a).hit _ _ he hba avoid
  exact hi ((hh a (by rw [ht]; exact Nat.lt_succ_self _)).subset fun x hx ↦ ⟨hs hx, hx⟩)

/-- Diamond gives a system of almost disjoint coloured supports with simultaneous choices. -/
theorem exists_system (h : Diamond) : Nonempty System := by
  obtain ⟨o⟩ := exists_oracle h
  refine ⟨⟨⟨support o, fun i ↦ (rows o i).t,
    fun i ↦ (to_countable (Iio i)).mono (valid o i).below, ?_, unbounded o, bounded o⟩, ?_⟩⟩
  · intro i j hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · rw [inter_comm]
      exact (valid o j).almost ⟨i, hlt⟩
    exact (valid o i).almost ⟨j, hlt⟩
  intro U hc he
  obtain ⟨a, V, hg, hv, S, hs, hw⟩ := realise o (support o) U hc he
  rw [image_eq_range] at hw
  obtain ⟨hsub, hgood⟩ := (valid o a).pick V hg ⟨S, hs, hw⟩
  exact ⟨(rows o a).sel, fun m ↦ (hsub m).trans (hv m), persist hgood⟩

/-- A coloured ladder fan chosen under diamond. -/
abbrev Space (h : Diamond) := Fan (Classical.choice (exists_system h)).toSupports

end TopologyByExample.Coloured
