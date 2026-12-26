/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideLindelof
import all TopologyByExample.Spaces.WideRows

/-!
# Simultaneous finite variations in a wide matrix

Permutations which interchange the successors of specified initial segments
preserve cones. Thus finitely many copies of a row obtained by such permutations
can decide any given countable family of requests simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.WideLindelof

open OrdinalCombinatorics

/-- Change the bit at a single height of a column. -/
def toggle (a : I) (x : Column) : Column := {b | if b = a then b ∉ x else b ∈ x}

private theorem toggle_cut (a : I) (x : Column) : toggle a x ∩ Iio a = x ∩ Iio a := by
  ext b
  by_cases he : b = a
  · simp [he]
  simp [toggle, he]

open Classical in
/-- Interchange the two immediate successors precisely at the listed stems. -/
def switch (a : I) (u : Condition) (x : Column) : Column :=
  if ∃ r ∈ u, x ∩ Iio a = r.stem.val then toggle a x else x

private theorem low_switch (a : I) (u : Condition) (x : Column) :
    switch a u x ∩ Iio a = x ∩ Iio a := by
  unfold switch
  split
  · exact toggle_cut _ _
  rfl

private theorem switch_twice (a : I) (u : Condition) (x : Column) :
    switch a u (switch a u x) = x := by
  conv_lhs => rw [switch, low_switch]
  unfold switch
  split
  · ext b
    by_cases h : b = a <;> simp [toggle, h]
  rfl

private theorem switch_cut (a : I) (u : Condition) {x y : Column} {b : I}
    (h : x ∩ Iio b = y ∩ Iio b) :
    switch a u x ∩ Iio b = switch a u y ∩ Iio b := by
  rcases le_total b a with hb | hb
  · rw [cut_mono hb (low_switch a u x), cut_mono hb (low_switch a u y), h]
  unfold switch
  rw [cut_mono hb h]
  split
  · ext c
    have he := Set.ext_iff.mp h c
    by_cases hc : c = a
    · subst c
      by_cases hh : a < b
      · have eq : a ∈ x ↔ a ∈ y := by simpa [hh] using he
        simpa [toggle, hh] using not_congr eq
      simp [hh]
    simpa [toggle, hc] using he
  exact h

open Classical in
private def moveRule (a : I) (u : Condition) (r : Rule) : Rule :=
  if r.stem.val ⊆ Iio r.ht then rule r.ht (switch a u r.stem.val) r.bit else r

private theorem move_cone (a : I) (u : Condition) (r : Rule) (x : Column) :
    x ∈ (moveRule a u r).cone ↔ switch a u x ∈ r.cone := by
  unfold moveRule
  split
  · rename_i h
    change x ∩ Iio r.ht = switch a u r.stem.val ∩ Iio r.ht ↔
      switch a u x ∩ Iio r.ht = r.stem.val
    constructor
    · intro he
      simpa only [switch_twice, inter_eq_self_of_subset_left h] using switch_cut a u he
    · intro he
      rw [← switch_twice a u x]
      exact switch_cut a u (he.trans (inter_eq_self_of_subset_left h).symm)
  rename_i h
  have empty (z : Column) : z ∉ r.cone := by
    intro he
    apply h
    rw [← show z ∩ Iio r.ht = r.stem.val from he]
    exact inter_subset_right
  exact iff_of_false (empty _) (empty _)

open Classical in
private def moveCondition (a : I) (u p : Condition) : Condition :=
  p.image (moveRule a u)

private theorem move_realizes (a : I) (u p : Condition) (y : Row) :
    Realizes y (moveCondition a u p) ↔ Realizes (y ∘ switch a u) p := by
  classical
  have bit (r : Rule) : (moveRule a u r).bit = r.bit := by
    unfold moveRule
    split <;> rfl
  constructor
  · intro h r hr x hx
    have he := h _ (Finset.mem_image.mpr ⟨r, hr, rfl⟩) (switch a u x)
      ((move_cone _ _ _ _).mpr (by rwa [switch_twice]))
    exact he.trans (bit r)
  intro h r hr x hx
  obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hr
  have he := h s hs (switch a u x) ((move_cone _ _ _ _).mp hx)
  simpa only [Function.comp_apply, switch_twice, bit] using he

private def moveRequest (a : I) (u : Condition) (Q : Request) : Request :=
  ⟨moveCondition a u '' Q.val, Q.property.image _⟩

private theorem move_decides (a : I) (u : Condition) (y : Row) (Q : Request)
    (h : Decides y (moveRequest a u Q).val) : Decides (y ∘ switch a u) Q.val := by
  have twice (z : Row) : (z ∘ switch a u) ∘ switch a u = z := by
    ext
    simp [switch_twice]
  rcases h with ⟨_, ⟨p, hp, rfl⟩, he⟩ | ⟨p, hp, hn⟩
  · exact Or.inl ⟨p, hp, (move_realizes _ _ _ _).mp he⟩
  refine Or.inr ⟨moveCondition a u p, (move_realizes _ _ _ _).mpr (by rwa [twice]),
    fun q hq z hz he ↦ ?_⟩
  exact hn _ ⟨q, hq, rfl⟩ _ ((move_realizes _ _ _ _).mp hz)
    ((move_realizes _ _ _ _).mpr (by rwa [twice]))

/-- Rows can be chosen together with all variations at finitely many stems. -/
def Matrix.HasVariations (m : Matrix) : Prop :=
  ∀ (p : Seed) (a : I) (F : Condition), ∃ y, Realizes y p.val ∧
    ∀ u ⊆ F, y ∘ switch a u ∈ range m.row

private abbrev Task := Seed × I × Condition

private theorem task_size : #Task ≤ 𝔠 := by
  have hp : #Seed ≤ 𝔠 := (mk_le_of_injective (Subtype.val_injective (p :=
    fun p : Condition ↦ ∃ y, Realizes y p))).trans mk_conditions
  have hi : #I ≤ 𝔠 := mk_index.le.trans (aleph_one_le_iff.mpr aleph0_lt_continuum)
  rw [Task, mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id]
  exact (mul_le_mul' hp ((mul_le_mul' hi mk_conditions).trans_eq
    continuum_mul_self)).trans_eq continuum_mul_self

private theorem task_rows (p : Seed) (a : I) (F : Condition)
    (T : Set Request) (ht : T.Countable) :
    ∃ y, Realizes y p.val ∧ ∀ u ⊆ F, ∀ Q ∈ T, Decides (y ∘ switch a u) Q.val := by
  classical
  have hc := F.powerset.finite_toSet.countable.biUnion
    (fun u _ ↦ ht.image (moveRequest a u))
  obtain ⟨y, hy, hd⟩ := decide_many p hc
  refine ⟨y, hy, fun u hu Q hQ ↦ move_decides a u y Q (hd _ ?_)⟩
  exact mem_iUnion₂.mpr ⟨u, Finset.mem_powerset.mpr hu, Q, hQ, rfl⟩

/-- Under CH, schedule all finite variations together with the ordinary requests. -/
theorem exists_matrix_with_variations (ch : continuum.{0} = ℵ₁) :
    ∃ m : Matrix, m.HasVariations := by
  classical
  have ht : #Task ≤ #I := task_size.trans_eq (ch.trans mk_index.symm)
  have hq : #Request ≤ #I := (countable_sets mk_conditions).trans_eq (ch.trans mk_index.symm)
  obtain ⟨s⟩ := ht
  obtain ⟨q⟩ := hq
  let _ : Nonempty Seed := ⟨⟨∅, fun _ ↦ false, by simp [Realizes]⟩⟩
  let job := Function.invFun s
  have hj : Function.Surjective job := Function.invFun_surjective s.injective
  choose y hy hd using fun i : I ↦ task_rows (job i).1 (job i).2.1 (job i).2.2 _
    ((to_countable (Iio i)).preimage q.injective)
  have hs (i : I) : ∃ f : ℕ → Condition, (∀ n, f n ⊆ (job i).2.2) ∧
      ∀ u ⊆ (job i).2.2, ∃ n, f n = u := by
    let D := ↥(job i).2.2.powerset
    let _ : Nonempty D := ⟨⟨∅, Finset.mem_powerset.mpr (Finset.empty_subset _)⟩⟩
    obtain ⟨f, hf⟩ := exists_surjective_nat D
    refine ⟨fun n ↦ (f n).val, fun n ↦ Finset.mem_powerset.mp (f n).property, fun u hu ↦ ?_⟩
    obtain ⟨n, he⟩ := hf ⟨u, Finset.mem_powerset.mpr hu⟩
    exact ⟨n, congrArg Subtype.val he⟩
  choose f hf hsur using hs
  have he : #(I × ℕ) = #I := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_index, mul_aleph0_eq aleph0_lt_aleph_one.le]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  let row (j : I) := y (e j).1 ∘ switch (job (e j).1).2.1 (f (e j).1 (e j).2)
  have packet (p : Seed) (a : I) (F : Condition) :
      ∃ z, Realizes z p.val ∧ ∀ u ⊆ F, z ∘ switch a u ∈ range row := by
    obtain ⟨i, hi⟩ := hj (p, a, F)
    refine ⟨y i, by simpa only [hi] using hy i, fun u hu ↦ ?_⟩
    obtain ⟨n, hn⟩ := hsur i u (by simpa only [hi] using hu)
    exact ⟨e.symm (i, n), by simp only [row, Equiv.apply_symm_apply, hi, hn]⟩
  refine ⟨⟨row, ?_, ?_⟩, packet⟩
  · intro p
    obtain ⟨z, hz, hu⟩ := packet p (Classical.arbitrary I) ∅
    obtain ⟨j, hj⟩ := hu ∅ (Finset.empty_subset _)
    refine ⟨j, ?_⟩
    have ee : row j = z := by
      rw [hj]
      ext
      simp [switch]
    rwa [ee]
  intro Q
  obtain ⟨b, hb⟩ := exists_bound_of_countable
    (((countable_Iic (q Q)).prod (countable_univ (α := ℕ))).preimage e.injective)
  refine ⟨b, fun j hj ↦ hd (e j).1 _ (hf _ _) Q ?_⟩
  change q Q < (e j).1
  exact lt_of_not_ge fun h ↦ hj.not_ge (le_of_lt (hb (show e j ∈ Iic (q Q) ×ˢ
    (univ : Set ℕ) from ⟨h, mem_univ _⟩)))

end TopologyByExample.WideLindelof
