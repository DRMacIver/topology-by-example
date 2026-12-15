/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularTests
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Conditions made of compatible branch tests

A condition is a finite list of pairwise compatible demands, with no
multiplicities. A stronger condition can replace each demand by a more
specific one. In a finite tuple of conditions we can replace the branches
by numbered slots and record initial segments that distinguish the slots.
Only prefixes of selected branches are needed in the descriptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers.Branches

variable {κ μ : Cardinal.{0}}

/-- A finite collection of pairwise compatible demands. -/
@[ext] structure Condition (f : Family κ μ) where
  /-- The collection. -/
  val : Finset (Demand f)
  /-- Every two demands can be met together. -/
  good : ∀ d ∈ val, ∀ e ∈ val, Compatible d e

variable {f : Family κ μ}

instance : Preorder (Condition f) where
  le p q := ∀ d ∈ p.val, ∃ e ∈ q.val, realizes e ⊆ realizes d
  le_refl _ _ hd := ⟨_, hd, Subset.rfl⟩
  le_trans _ _ _ h₁ h₂ d hd := by
    obtain ⟨e, he, hde⟩ := h₁ d hd
    obtain ⟨g, hg, heg⟩ := h₂ e he
    exact ⟨g, hg, heg.trans hde⟩

/-- No requirements. -/
def emptyCondition (f : Family κ μ) : Condition f := ⟨∅, by simp⟩

theorem emptyCondition_le (p : Condition f) : emptyCondition f ≤ p :=
  fun _ h ↦ (Finset.notMem_empty _ h).elim

/-- A single demand, as a condition. -/
def test (x : Label f) (n : ℕ) : Condition f :=
  ⟨{(x, n)}, by simpa using compatible_self (x, n)⟩

theorem test_mono (x : Label f) : Monotone (test x) := by
  intro m n h d hd
  obtain rfl := Finset.mem_singleton.mp hd
  exact ⟨_, Finset.mem_singleton_self _, realizes_mono x h⟩

theorem test_separate (x y : Label f) (hne : x ≠ y) :
    ∃ n : ℕ, ∀ p, test x n ≤ p → test y n ≤ p → False := by
  obtain ⟨n, hn⟩ := separates hne
  refine ⟨n, fun p hx hy ↦ ?_⟩
  obtain ⟨d, hd, hs⟩ := hx _ (Finset.mem_singleton_self _)
  obtain ⟨e, he, ht⟩ := hy _ (Finset.mem_singleton_self _)
  obtain ⟨u, hu, v, hv, h⟩ := p.good d hd e he
  exact hn ⟨u, hs hu, v, ht hv, h⟩

theorem test_capture (E : Set f.B) (he : κ < #E) :
    ∃ s : f.anchors, ∀ n, ∃ a ∈ E, ∃ m, test (.inr s) n ≤ test (.inl a) m := by
  obtain ⟨s, hs⟩ := captures he
  refine ⟨s, fun n ↦ ?_⟩
  obtain ⟨a, ha, m, hm⟩ := hs n
  refine ⟨a, ha, m, fun d hd ↦ ?_⟩
  obtain rfl := Finset.mem_singleton.mp hd
  exact ⟨_, Finset.mem_singleton_self _, hm⟩

theorem common_extension {p q : Condition f}
    (h : ∀ d ∈ p.val, ∀ e ∈ q.val, Compatible d e) : ∃ r, p ≤ r ∧ q ≤ r := by
  classical
  have hk : ∀ d ∈ p.val ∪ q.val, ∀ e ∈ p.val ∪ q.val, Compatible d e := by
    intro d hd e he
    rcases Finset.mem_union.mp hd with hd | hd <;> rcases Finset.mem_union.mp he with he | he
    · exact p.good d hd e he
    · exact h d hd e he
    · exact compatible_symm (h e he d hd)
    · exact q.good d hd e he
  exact ⟨⟨_, hk⟩, fun d hd ↦ ⟨d, Finset.mem_union_left _ hd, Subset.rfl⟩,
    fun e he ↦ ⟨e, Finset.mem_union_right _ he, Subset.rfl⟩⟩

theorem mk_condition_le (f : Family κ μ) : #(Condition f) ≤ μ := by
  have hi := f.infinite.trans f.le
  have hm : #(Label f) ≤ μ := by
    rw [Label, mk_sum, lift_id, lift_id]
    exact (add_le_add f.mk_B.le (f.mk_anchors.trans f.le)).trans_eq
      (add_eq_self hi)
  refine (mk_le_of_injective (f := Condition.val) (fun _ _ h ↦ Condition.ext h)).trans
    ((mk_finset_le_max_aleph0 _).trans (max_le hi ?_))
  rw [Demand, mk_prod, lift_id, lift_id, mk_nat]
  exact (mul_le_mul' hm hi).trans_eq (mul_eq_self hi)

variable {J : Type} [Finite J]

/-- A demand with slots for ordinary branches. -/
abbrev Slot (f : Family κ μ) (n : ℕ) := (Fin n ⊕ f.anchors) × ℕ

/-- A prefix used by the family at a given level. -/
abbrev Prefix (f : Family κ μ) (t : f.I) :=
  range (fun x : f.B ↦ fun j : Iic t ↦ x.val j.val)

/-- A description shared by tuples of conditions. Distinct slots have distinct prefixes. -/
abbrev Pattern (f : Family κ μ) (J : Type) :=
  Σ n : ℕ, Σ t : f.I, (Fin n → Prefix f t) × (J → Finset (Slot f n))

/-- Substitute the selected branches for the numbered slots of a demand. -/
def decode {n : ℕ} (z : Fin n → f.B) (a : Slot f n) : Demand f :=
  (Sum.map z id a.1, a.2)

/-- The chosen slot values recover the whole tuple. -/
def Describes (p : Pattern f J) (z : Fin p.1 → f.B) (x : J → Condition f) : Prop := by
  classical
  exact Injective p.2.2.1 ∧
    (∀ i j, (p.2.2.1 i).val j = (z i).val j.val) ∧
      ∀ j, (x j).val = (p.2.2.2 j).image (decode z)

theorem mk_pattern_le (f : Family κ μ) (J : Type) [Finite J] : #(Pattern f J) ≤ κ := by
  have hI := f.mk_I
  have hω := f.infinite
  have hs {D : Type} {F : D → Type} (hd : #D ≤ κ) (hf : ∀ d, #(F d) ≤ κ) :
      #(Σ d, F d) ≤ κ := by
    rw [mk_sigma]
    exact (sum_le_mk_mul_iSup _).trans ((mul_le_mul' hd (ciSup_le' hf)).trans_eq
      (mul_eq_self hω))
  have hp {M Q : Type} [Finite M] (hq : #Q ≤ κ) : #(M → Q) ≤ κ := by
    rw [mk_arrow, lift_id, lift_id]
    exact (power_le_power_right hq).trans (pow_le hω (lt_aleph0_of_finite M))
  apply hs (by rw [mk_nat]; exact hω)
  intro n
  apply hs hI
  intro t
  rw [mk_prod, lift_id, lift_id]
  refine (mul_le_mul' (hp (f.prefixes t)) (hp ?_)).trans_eq (mul_eq_self hω)
  refine (mk_finset_le_max_aleph0 _).trans (max_le hω ?_)
  simp only [Slot, mk_prod, mk_sum, lift_id, mk_nat]
  have hsum := (add_le_add ((lt_aleph0_of_finite (Fin n)).le.trans hω)
    f.mk_anchors).trans_eq (add_eq_self hω)
  exact (mul_le_mul' hsum hω).trans_eq (mul_eq_self hω)

private theorem exists_cut {n : ℕ} (z : Fin n → f.B) (hi : Injective z) :
    ∃ t : f.I, Injective (fun i ↦ fun j : Iic t ↦ (z i).val j.val) := by
  let D := {q : Fin n × Fin n // q.1 ≠ q.2}
  have h (q : D) : ∃ j, (z q.val.1).val j ≠ (z q.val.2).val j :=
    Function.ne_iff.mp fun he ↦ q.property (hi (Subtype.ext he))
  choose k hk using h
  obtain ⟨t, ht⟩ := (finite_range k).bddAbove
  refine ⟨t, fun i j he ↦ ?_⟩
  by_contra hne
  let q : D := ⟨(i, j), hne⟩
  exact hk q (congrFun he ⟨k q, ht (mem_range_self q)⟩)

/-- Enumerate the finitely many distinct branch labels and record a prefix
long enough to tell them apart. -/
theorem exists_pattern (x : J → Condition f) :
    ∃ p : Pattern f J, ∃ z, Describes p z x := by
  classical
  let C := ⋃ j, ((x j).val : Set (Demand f))
  let R : Set f.B := Sum.inl ⁻¹' (Prod.fst '' C)
  have hC : C.Finite := finite_iUnion (fun j ↦ (x j).val.finite_toSet)
  have hR : R.Finite := (hC.image Prod.fst).preimage Sum.inl_injective.injOn
  let _ := hR.fintype
  let n := Fintype.card R
  let e : Fin n ≃ R := (Fintype.equivFin R).symm
  let z (i : Fin n) := (e i).val
  have hi : Injective z := Subtype.val_injective.comp e.injective
  obtain ⟨t, ht⟩ := exists_cut z hi
  have h (j : J) (d : (x j).val) : ∃ a : Slot f n, decode z a = d.val := by
    rcases d with ⟨⟨b | s, m⟩, hd⟩
    · have hb : b ∈ R := ⟨(.inl b, m), mem_iUnion.mpr ⟨j, hd⟩, rfl⟩
      exact ⟨(.inl (e.symm ⟨b, hb⟩), m), by simp [decode, z]⟩
    · exact ⟨(.inr s, m), rfl⟩
  choose a ha using h
  let F (j : J) := (x j).val.attach.image (a j)
  let prefixes (i : Fin n) : Prefix f t := ⟨_, mem_range_self (z i)⟩
  refine ⟨⟨n, t, prefixes, F⟩, z, ?_, fun _ _ ↦ rfl, fun j ↦ ?_⟩
  · exact fun _ _ he ↦ ht (congrArg Subtype.val he)
  change (x j).val = (F j).image (decode z)
  ext d
  simp only [F, Finset.image_image, Function.comp_def, Finset.mem_image, ha]
  exact ⟨fun hd ↦ ⟨⟨d, hd⟩, Finset.mem_attach _ _, rfl⟩, fun ⟨u, _, he⟩ ↦ he ▸ u.property⟩

omit [Finite J] in
theorem Describes.unique {p : Pattern f J} {z : Fin p.1 → f.B} {x y : J → Condition f}
    (hx : Describes p z x) (hy : Describes p z y) : x = y :=
  funext fun j ↦ Condition.ext ((hx.2.2 j).trans (hy.2.2 j).symm)

assert_standard_axioms exists_pattern
assert_standard_axioms test_capture
assert_standard_axioms test_separate

end TopologyByExample.Cardinals.Layers.Branches
