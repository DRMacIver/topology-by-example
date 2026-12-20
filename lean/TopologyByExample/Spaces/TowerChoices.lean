/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TowerRecursion

/-!
# Realising the requests in the tower

A correct guess at a stage closed under the bounds of countably many
witnesses preserves all the required tests. For a sequence of cover
families this includes the codes of the chosen omissions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.TowerFan

open Coloured (I Oracle parts)
open OrdinalCombinatorics

/-- The first stage of the tower. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

private theorem small_closed (b : I) : (Iic b).Countable := by
  rw [← insert_Iio]
  exact (to_countable (Iio b)).insert b

private theorem meet (o : Oracle) (t : Bool) (B : Set I) (he : Escapes (rows o) t B) :
    ∃ a n, (B ∩ test (!t) (rows o a) n).Infinite := by
  classical
  let A (p : I × ℕ) := test t (rows o p.1) p.2
  have h (F : Finset (I × ℕ)) : ∃ T : Set I,
      T.Countable ∧ T.Infinite ∧ T ⊆ B \ parts A F := by
    let e := (he F).natEmbedding
    exact ⟨range (Subtype.val ∘ e), countable_range _,
      infinite_range_of_injective (Subtype.val_injective.comp e.injective),
      range_subset_iff.mpr fun n ↦ (e n).property⟩
  choose T hc hi hs using h
  have bound (b : I) : ∃ c : I, ∀ F : Finset (I × ℕ),
      (↑F : Set (I × ℕ)) ⊆ Iic b ×ˢ univ → T F ⊆ Iio c := by
    let C := {F : Finset (I × ℕ) | (↑F : Set (I × ℕ)) ⊆ Iic b ×ˢ univ}
    have hC : C.Countable := by
      refine ((countable_ofPred_finite_subset ((small_closed b).prod (countable_univ
        (α := ℕ)))).preimage Finset.coe_injective).mono ?_
      exact fun F hF ↦ ⟨F.finite_toSet, hF⟩
    obtain ⟨c, hc⟩ := exists_bound_of_countable (hC.biUnion fun F _ ↦ hc F)
    exact ⟨c, fun F hf _ hx ↦ hc (mem_iUnion₂.mpr ⟨F, hf, hx⟩)⟩
  choose f hf using bound
  obtain ⟨a, hl, ha, hg⟩ := o.ladder t.toNat B f
  have hesc : Escapes (before (rows o) a) t (B ∩ Iio a) := by
    intro F
    let G := F.image fun p ↦ (p.1.val, p.2)
    let b := G.sup Prod.fst
    have hba : b < a := by
      refine (Finset.sup_lt_iff hl.bot_lt).mpr fun p hp ↦ ?_
      obtain ⟨q, _, rfl⟩ := Finset.mem_image.mp hp
      exact q.1.property
    have hT : T G ⊆ Iio (f b) := hf b G fun _ hp ↦
      ⟨Finset.le_sup (f := Prod.fst) hp, trivial⟩
    refine (hi G).mono fun x (hx : x ∈ T G) ↦
      ⟨⟨(hs G hx).1, (show x < f b from hT hx).trans (ha b hba)⟩, ?_⟩
    intro hmem
    obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp hmem
    exact (hs G hx).2 (mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem _ hp, hxp⟩)
  obtain ⟨n, hn⟩ := (valid o a).hit t _ hg hesc
  exact ⟨a, n, hn.mono (inter_subset_inter inter_subset_left Subset.rfl)⟩

private theorem large (o : Oracle) (B : Set I) (hb : ¬B.Countable) :
    ∃ a, (B ∩ (rows o a).a).Infinite := by
  have he : Escapes (rows o) true B := by
    intro F h
    refine hb ((h.countable.union (F.countable_toSet.biUnion fun p _ ↦
      (rows o p.1).count p.2)).mono fun x hx ↦ ?_)
    by_cases hh : x ∈ parts (fun p : I × ℕ ↦ (rows o p.1).s p.2) F
    · exact Or.inr hh
    exact Or.inl ⟨hx, hh⟩
  obtain ⟨a, _, ha⟩ := meet o true B he
  exact ⟨a, ha⟩

private theorem bounded (o : Oracle) (B : Set I)
    (hb : ∀ i n, (B ∩ (rows o i).s n).Finite) : ∃ a, (B \ (rows o a).a).Finite := by
  classical
  have h : ¬Escapes (rows o) false B := by
    intro he
    obtain ⟨i, n, hi⟩ := meet o false B he
    exact hi (hb i n)
  unfold Escapes at h
  push Not at h
  obtain ⟨F, hf⟩ := h
  let a := F.sup Prod.fst
  have hs (p : I × ℕ) (hp : p ∈ F) : ((rows o p.1).a \ (rows o a).a).Finite :=
    (coherent o).1 _ a (Finset.le_sup (f := Prod.fst) hp)
  refine ⟨a, (hf.union (F.finite_toSet.biUnion hs)).subset ?_⟩
  rintro x ⟨hx, hn⟩
  by_cases hh : x ∈ parts (fun p : I × ℕ ↦ (rows o p.1).a) F
  · obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp hh
    exact Or.inr (mem_iUnion₂.mpr ⟨p, hp, hxp, hn⟩)
  exact Or.inl ⟨hx, hh⟩

private theorem choose_omissions (o : Oracle) (U : ℕ → Set (Set I))
    (hc : ∀ m, ∀ s ∈ U m, s.Countable)
    (hf : ∀ m, ∀ s ∈ U m, ∀ i, ((rows o i).a ∩ s).Finite)
    (he : ∀ m i (E : Finset I), ∃ s ∈ U m, Disjoint s ((rows o i).a ∪ ↑E)) :
    ∃ a, ∀ m, (rows o a).s m ∈ U m := by
  classical
  choose v hv hd using he
  have bound (b : I) : ∃ c : I, ∀ m i (E : Finset I), i ≤ b → (↑E : Set I) ⊆ Iic b →
      insert (o.code m (v m i E)) (v m i E) ⊆ Iio c := by
    let C := {E : Finset I | (↑E : Set I) ⊆ Iic b}
    have hC : C.Countable := by
      refine ((countable_ofPred_finite_subset (small_closed b)).preimage
        Finset.coe_injective).mono ?_
      exact fun E hE ↦ ⟨E.finite_toSet, hE⟩
    have : Countable (Iic b) := (small_closed b).to_subtype
    have : Countable C := hC.to_subtype
    let D (m : ℕ) (i : Iic b) (E : C) := insert (o.code m (v m i E)) (v m i E)
    have hD : (⋃ m, ⋃ i, ⋃ E, D m i E).Countable := countable_iUnion fun m ↦
      countable_iUnion fun i ↦ countable_iUnion fun E ↦ (hc m _ (hv m i E)).insert _
    obtain ⟨c, hc⟩ := exists_bound_of_countable hD
    exact ⟨c, fun m i E hi hE _ hx ↦ hc (mem_iUnion₂.mpr
      ⟨m, ⟨i, hi⟩, mem_iUnion.mpr ⟨⟨E, hE⟩, hx⟩⟩)⟩
  choose f hbound using bound
  obtain ⟨a, V, hl, ha, hg, hV, hcode⟩ := o.covers U hc f
  let C := {E : Set I | E.Finite ∧ E ⊆ Iio a}
  have : Countable C := (countable_ofPred_finite_subset (to_countable _)).to_subtype
  let i₀ : Iio a := ⟨⊥, hl.bot_lt⟩
  have : Nonempty (Iio a × C) := ⟨i₀, ⟨∅, finite_empty, empty_subset _⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Iio a × C)
  let s (n : ℕ) := v n (e n).1 (e n).2.property.1.toFinset
  have hs (n : ℕ) : s n ∈ U n := hv _ _ _
  have hsmall (n : ℕ) : insert (o.code n (s n)) (s n) ⊆ Iio a := by
    let E := (e n).2.property.1.toFinset
    let b := max (e n).1.val (E.sup id)
    have hba : b < a := max_lt (e n).1.property ((Finset.sup_lt_iff hl.bot_lt).mpr
      fun x hx ↦ (e n).2.property.2 ((e n).2.property.1.mem_toFinset.mp hx))
    exact (hbound b n (e n).1 E (le_max_left _ _) (fun _ hx ↦
      (Finset.le_sup (f := id) hx).trans (le_max_right _ _))).trans
        (Iio_subset_Iio (ha b hba).le)
  have fit (i : Iio a) : Fits s (rows o i).a := by
    refine ⟨fun n ↦ hf _ _ (hs n) _, fun E hE ↦ ?_⟩
    let D : C := ⟨E ∩ Iio a, hE.subset inter_subset_left, inter_subset_right⟩
    obtain ⟨n, hn⟩ := he (i, D)
    have h : Disjoint (s n) ((rows o i).a ∪ D.val) := by
      unfold s
      rw [hn]
      simpa only [D.property.1.coe_toFinset] using hd n i D.property.1.toFinset
    refine ⟨n, disjoint_left.mpr fun x hx h' ↦ disjoint_left.mp h hx ?_⟩
    exact h'.imp_right fun hxe ↦ ⟨hxe, hsmall n (mem_insert_of_mem _ hx)⟩
  have hr : Ready (before (rows o) a) s :=
    ⟨fun n ↦ hc _ _ (hs n), (fit i₀).mono (by simp), fit⟩
  have hm := (valid o a).pick V hg ⟨s, hr, fun n ↦ hcode n _ (hs n)
    (hsmall n (mem_insert _ _))⟩
  exact ⟨a, fun n ↦ hV n (hm n)⟩

/-- A tower on the countable ordinals, with tests for boundedness and
simultaneous choices of omissions. -/
structure System where
  /-- Each row consists of a support and a sequence of omissions. -/
  P : I → Row
  /-- The supports increase modulo finite sets, and all omissions fit them. -/
  ordered : Coherent P
  /-- Every uncountable set meets some support infinitely often. -/
  large : ∀ B : Set I, ¬B.Countable → ∃ a, (B ∩ (P a).a).Infinite
  /-- Sets meeting each omission finitely lie in one support modulo finite sets. -/
  bounded : ∀ B : Set I, (∀ i n, (B ∩ (P i).s n).Finite) → ∃ a, (B \ (P a).a).Finite
  /-- The omissions in one row can be chosen from any eligible sequence of families. -/
  choose : ∀ U : ℕ → Set (Set I), (∀ m, ∀ s ∈ U m, s.Countable) →
    (∀ m, ∀ s ∈ U m, ∀ i, ((P i).a ∩ s).Finite) →
    (∀ m i (E : Finset I), ∃ s ∈ U m, Disjoint s ((P i).a ∪ ↑E)) →
    ∃ a, ∀ m, (P a).s m ∈ U m

/-- Diamond yields a tower with simultaneous choices. -/
theorem exists_system (h : Diamond) : Nonempty System := by
  obtain ⟨o⟩ := Coloured.exists_oracle h
  exact ⟨⟨rows o, coherent o, large o, bounded o, choose_omissions o⟩⟩

end TopologyByExample.TowerFan
