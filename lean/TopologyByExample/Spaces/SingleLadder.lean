/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SingleChoice
public import TopologyByExample.Spaces.SingleRecursion

/-!
# Coloured ladders with single selections under diamond

The bound on omissions remains available at every later stage. Since each
test of goodness uses only finitely many supports, the selections therefore
remain good at limit stages and for the completed family. To obtain a bound
for a countable set it suffices to guess it above its supremum with just
the one colour that it avoids.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Order

namespace TopologyByExample.Coloured.Single

open OrdinalCombinatorics

/-- The least countable ordinal supplies the initial stage. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

private def support (o : Oracle) (i : I) : Set I := (rows o i).a

private def through (o : Oracle) (j : I) :=
  insert (support o j) (range (fun i : Iio j ↦ support o i))

private theorem through_subset {o : Oracle} {a : I} {D : Set I} (hd : Iic a ⊆ D) :
    through o a ⊆ support o '' D := by
  rintro _ (rfl | ⟨i, rfl⟩)
  · exact mem_image_of_mem _ (hd (mem_Iic.mpr le_rfl))
  exact mem_image_of_mem _ (hd (mem_Iic.mpr (mem_Iio.mp i.property).le))

private theorem extend_good {o : Oracle} {S : ℕ → Set I} {a : I} {D : Set I} (ha : a ∈ D)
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

private theorem persist {o : Oracle} {a : I} (ha : Admissible (rows o a).sel (through o a))
    (h : Good (rows o a).sel (through o a)) : Good (rows o a).sel (range (support o)) := by
  have aux (j : I) : a ≤ j → Good (rows o a).sel (through o j) := by
    refine wellFounded_lt.induction
      (C := fun j ↦ a ≤ j → Good (rows o a).sel (through o j)) j ?_
    intro j ih le
    rcases le.eq_or_lt with rfl | lt
    · exact h
    apply (valid o j).keep _ ⟨⟨a, lt⟩, rfl⟩
    · have hh := ha.mono (through_subset (D := Iio j) (fun _ hi ↦ lt_of_le_of_lt hi lt))
      rw [image_eq_range] at hh
      exact hh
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
    let j := max (hfin.toFinset.sup id) (F.sup Subtype.val)
    have hj : j < a := max_lt ((Finset.sup_lt_iff hl.bot_lt).mpr
      fun _ h ↦ (hfin.mem_toFinset.mp h).1.2)
      ((Finset.sup_lt_iff hl.bot_lt).mpr fun i _ ↦ i.property)
    apply (hg j).not_ge
    refine le_max_of_le_left (Finset.le_sup (f := id) (hfin.mem_toFinset.mpr
      ⟨⟨hf j, hcl j hj⟩, ?_⟩))
    intro hmem
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hmem
    have hij : i.val ≤ j := le_max_of_le_right (Finset.le_sup (f := Subtype.val) hi)
    exact (hg j).not_ge ((show f j < i.val from (valid o i).below hx).le.trans hij)
  obtain ⟨ht, hs, hi⟩ := (valid o a).hit _ _ he inter_subset_right avoid
  exact ⟨a, ht, hi.mono (fun x hx ↦ ⟨(hs hx).1, hx⟩)⟩

private theorem bounded (o : Oracle) (B : Set I) (hc : B.Countable) (n : ℕ)
    (hh : ∀ i, (rows o i).t = n → (B ∩ support o i).Finite) :
    ∃ F : Finset I, (B \ ⋃ i ∈ F, support o i).Finite := by
  classical
  obtain ⟨b, hb⟩ := exists_bound_of_countable hc
  obtain ⟨a, hl, hcl, he⟩ := o.ladder n B (fun _ ↦ b)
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
  exact hi ((hh a ht).subset fun x hx ↦ ⟨hs hx, hx⟩)

/-- Under diamond, coloured supports exist with simultaneous single selections. -/
theorem exists_system (h : Diamond) : Nonempty System := by
  classical
  obtain ⟨o⟩ := exists_oracle h
  have hc (i : I) : (support o i).Countable :=
    (to_countable (Iio i)).mono (valid o i).below
  refine ⟨⟨support o, fun i ↦ (rows o i).t, hc, ?_, unbounded o, bounded o, ?_⟩⟩
  · intro i j hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · rw [inter_comm]
      exact (valid o j).almost ⟨i, hlt⟩
    exact (valid o i).almost ⟨j, hlt⟩
  intro U hu he
  obtain ⟨a, V, hg, hv, S, hs, ha, hw⟩ := realise o (support o) hc U hu he
  rw [image_eq_range] at ha hw
  obtain ⟨hsub, hadm, hgood⟩ := (valid o a).pick V hg ⟨S, hs, ha, hw⟩
  refine ⟨(rows o a).sel, fun m ↦ hv m (hsub m), fun F B N ↦ ?_⟩
  have hadm' : Admissible (rows o a).sel (range (support o)) :=
    hadm.mono ((through_subset (D := univ) (subset_univ _)).trans (image_subset_range _ _))
  have hF : (↑(F.image (support o)) : Set (Set I)) ⊆ range (support o) := by
    intro t ht
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ht
    exact mem_range_self _
  obtain ⟨m, hm, hd⟩ := (persist hadm hgood).avoid hadm' _ hF B N
  refine ⟨m, hm, hd.mono_left (union_subset_union_left _ ?_)⟩
  intro x hx
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
  exact ⟨support o i, Finset.mem_image.mpr ⟨i, hi, rfl⟩, hxi⟩

end TopologyByExample.Coloured.Single
