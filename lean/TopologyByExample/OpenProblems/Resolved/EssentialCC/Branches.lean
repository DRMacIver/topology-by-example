/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.EssentialCC.Characters

/-!
# Countably many branch patterns

Code all countable initial segments by countable ordinals. The resulting
branches are pairwise almost disjoint, so each countable family of them
induces only countably many membership patterns. This gives a common coding
for the entire coefficient array of each sequence in our group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.EssentialCC

open FinallyDense

/-- The set indexing the branches. -/
abbrev Branch := OmegaOne → Bool

/-- Pairwise almost disjoint uncountable sets of countable ordinals. -/
structure Family where
  /-- The uncountable support assigned to each branch. -/
  arm : Branch → Set OmegaOne
  large : ∀ f, ¬ (arm f).Countable
  thin : ∀ f g, f ≠ g → (arm f ∩ arm g).Countable

theorem exists_family (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : Nonempty Family := by
  have hc (i : OmegaOne) : #(Iio i → Bool) ≤ #OmegaOne := by
    have := (OmegaOne.countable_Iio i).to_subtype
    rw [mk_arrow, lift_id, lift_id, mk_bool, mk_omegaOne, ← hCH, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  let c (i : OmegaOne) := Classical.choice
    (show Nonempty ((Iio i → Bool) ↪ OmegaOne) from hc i)
  obtain ⟨e⟩ : Nonempty ((OmegaOne × OmegaOne) ↪ OmegaOne) := by
    change #(OmegaOne × OmegaOne) ≤ #OmegaOne
    rw [mk_prod, lift_id, mk_omegaOne, mul_eq_self (aleph0_le_aleph 1)]
  let p (f : Branch) (i : OmegaOne) := e (i, c i (fun j ↦ f j))
  refine ⟨fun f ↦ range (p f), fun f hf ↦ ?_, fun f g hfg ↦ ?_⟩
  · have hi : Injective (p f) := fun i j h ↦ congrArg Prod.fst (e.injective h)
    have hs : (univ : Set OmegaOne).Countable :=
      (hf.preimage hi).mono fun i _ ↦ mem_range_self (f := p f) i
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hs
    obtain ⟨b, hb⟩ := exists_gt a
    exact hb.not_ge (ha (mem_univ b))
  · obtain ⟨j, hj⟩ := Function.ne_iff.mp hfg
    apply ((OmegaOne.countable_Iic j).image (p f)).mono
    rintro _ ⟨⟨i, rfl⟩, k, hk⟩
    have : k = i := congrArg Prod.fst (e.injective hk)
    subst k
    have hh : (fun j : Iio i ↦ g j) = (fun j : Iio i ↦ f j) :=
      (c i).injective (congrArg Prod.snd (e.injective hk))
    exact ⟨i, show i ≤ j from le_of_not_gt (fun h ↦ hj (congrFun hh ⟨j,h⟩).symm), rfl⟩

variable (L : Family)

/-- Membership in the branches of a given subfamily. -/
def profile (A : Set Branch) (i : OmegaOne) : Set Branch := {f ∈ A | i ∈ L.arm f}

private theorem profile_mono {A D : Set Branch} (h : A ⊆ D) {i j : OmegaOne}
    (he : profile L D i = profile L D j) : profile L A i = profile L A j := by
  ext f
  constructor
  · rintro ⟨hf, hi⟩
    exact ⟨hf, (show f ∈ profile L D j by rw [← he]; exact ⟨h hf, hi⟩).2⟩
  · rintro ⟨hf, hj⟩
    exact ⟨hf, (show f ∈ profile L D i by rw [he]; exact ⟨h hf, hj⟩).2⟩

private theorem profile_countable (A : Set Branch) (hA : A.Countable) :
    (range (profile L A)).Countable := by
  let C := ⋃ f ∈ A, ⋃ g ∈ A \ {f}, L.arm f ∩ L.arm g
  have hc : C.Countable := hA.biUnion fun f _ ↦ (hA.mono sdiff_subset).biUnion
    fun g hg ↦ L.thin f g (Ne.symm hg.2)
  apply (((hA.image (fun f ↦ ({f} : Set Branch))).union
    (hc.image (profile L A))).insert ∅).mono
  rintro _ ⟨i, rfl⟩
  by_cases hi : i ∈ C
  · exact .inr (.inr (mem_image_of_mem _ hi))
  by_cases he : profile L A i = ∅
  · exact .inl he
  obtain ⟨f, hf⟩ := ne_empty_iff_nonempty.mp he
  refine .inr (.inl ⟨f, hf.1, ?_⟩)
  ext g
  constructor
  · rintro rfl
    exact hf
  · intro hg
    by_contra hgf
    exact hi (mem_iUnion₂.mpr ⟨f, hf.1, mem_iUnion₂.mpr ⟨g, ⟨hg.1, hgf⟩, hf.2, hg.2⟩⟩)

/-- Ambient product. -/
abbrev K := OmegaOne → UnitAddCircle × UnitAddCircle

variable (X : OmegaOne → Dual)

/-- The two characters used at a given coordinate. -/
def cell (i : OmegaOne) : B →+ UnitAddCircle × UnitAddCircle := (char (X i)).prod bit

/-- A coefficient may depend on a countable family of branches. Its two
evaluations prescribe the coordinates up to countably many exceptions. -/
def group : AddSubgroup K where
  carrier := {x | ∃ A : Set Branch, A.Countable ∧ ∃ b : OmegaOne → B,
    (∀ i j, profile L A i = profile L A j → b i = b j) ∧
    {i | x i ≠ cell X i (b i)}.Countable}
  zero_mem' := by
    refine ⟨∅, countable_empty, 0, fun _ _ _ ↦ rfl, ?_⟩
    simp
  add_mem' := by
    rintro x y ⟨A, hA, b, hb, hx⟩ ⟨D, hD, c, hc, hy⟩
    refine ⟨A ∪ D, hA.union hD, b + c, fun i j h ↦ congrArg₂ (· + ·)
      (hb i j (profile_mono L subset_union_left h))
      (hc i j (profile_mono L subset_union_right h)), (hx.union hy).mono ?_⟩
    intro i hi
    by_contra hn
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hn
    exact hi ((congrArg₂ (· + ·) hn.1 hn.2).trans (map_add _ _ _).symm)
  neg_mem' := by
    rintro x ⟨A, hA, b, hb, hx⟩
    refine ⟨A, hA, -b, fun i j h ↦ congrArg Neg.neg (hb i j h), hx.mono ?_⟩
    exact fun i hi he ↦ hi ((congrArg Neg.neg he).trans (map_neg _ _).symm)

theorem small_mem {x : K} (hx : {i | x i ≠ 0}.Countable) : x ∈ group L X := by
  refine ⟨∅, countable_empty, 0, fun _ _ _ ↦ rfl, ?_⟩
  simpa using hx

/-- Each branch gives one full pattern in the second coordinate. -/
theorem branch_mem (f : Branch) (b : B) :
    (fun i ↦ cell X i ((L.arm f).indicator (fun _ ↦ b) i)) ∈ group L X := by
  refine ⟨{f}, countable_singleton _, (L.arm f).indicator (fun _ ↦ b), ?_, by simp⟩
  intro i j he
  have hh := Set.ext_iff.mp he f
  simp only [profile, mem_ofPred_eq, mem_singleton_iff, true_and] at hh
  classical
  simp [indicator, hh]

/-- Simultaneously code every term by a countable array. Every other row of
coefficients indexed by the same code again defines an element of the group. -/
theorem code_sequence (x : ℕ → group L X) :
    ∃ (p : OmegaOne → ℕ) (s : Array) (E : Set OmegaOne), E.Countable ∧
      (∀ n i, i ∉ E → (x n).val i = cell X i (s n (p i))) ∧
      ∀ b : ℕ → B, ∀ y : K, {i | y i ≠ cell X i (b (p i))}.Countable → y ∈ group L X := by
  choose A hA v hv he using
    (show ∀ n, ∃ A : Set Branch, A.Countable ∧ ∃ b : OmegaOne → B,
      (∀ i j, profile L A i = profile L A j → b i = b j) ∧
      {i | (x n).val i ≠ cell X i (b i)}.Countable from fun n ↦ (x n).property)
  let D := ⋃ n, A n
  have hD : D.Countable := countable_iUnion hA
  have : Countable (range (profile L D)) := (profile_countable L D hD).to_subtype
  obtain ⟨e, hE⟩ := exists_injective_nat (range (profile L D))
  let p (i) := e ⟨profile L D i, mem_range_self i⟩
  let s (n k : ℕ) := v n (invFun p k)
  let E := ⋃ n, {i | (x n).val i ≠ cell X i (v n i)}
  refine ⟨p, s, E, countable_iUnion he, ?_, fun b y hy ↦
    ⟨D, hD, fun i ↦ b (p i), fun i j h ↦ congrArg b (congrArg e (Subtype.ext h)), hy⟩⟩
  intro n i hi
  have hx : (x n).val i = cell X i (v n i) :=
    by_contra fun h ↦ hi (mem_iUnion.mpr ⟨n, h⟩)
  have h : profile L D i = profile L D (invFun p (p i)) := congrArg Subtype.val
    (hE (show p i = p (invFun p (p i)) from (invFun_eq (mem_range_self i)).symm))
  exact hx.trans (congrArg _ (hv n _ _ (profile_mono L (subset_iUnion A n) h)))

end TopologyByExample.OpenProblems.Resolved.EssentialCC
