/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ForkTools
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.Category
import Mathlib.Data.Set.Card

/-!
# A meagre contractible P-space with finite compact subsets

The three-point space has two isolated tips and a common specialisation. Its points
are encoded by `some false`, `some true` and `none` respectively. Take finitely supported
functions on the countable ordinals, based at the first tip. Neighbourhoods require
agreement on countably many coordinates where the function takes a tip value.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

/-- Finite deviations from the first tip, with countable coordinate restrictions. -/
@[ext]
structure ForkPower where
  /-- The function assigning a point of the three-point space to each ordinal. -/
  val : OmegaOne → Option Bool
  /-- Only finitely many coordinates differ from the first tip. -/
  finite_support : {i | val i ≠ some false}.Finite

namespace ForkPower

/-- The point taking the first tip at every coordinate. -/
def origin : ForkPower := ⟨fun _ ↦ some false, by simp⟩

instance : Nonempty ForkPower := ⟨origin⟩

/-- A cylinder about `x` requires agreement at the tip coordinates of `x` in `D`. -/
def cylinder (x : ForkPower) (D : Set OmegaOne) : Set ForkPower :=
  {y | ∀ i ∈ D, x.val i ≠ none → y.val i = x.val i}

variable {x y : ForkPower} {D : Set OmegaOne}

private theorem self_mem (x : ForkPower) (D : Set OmegaOne) : x ∈ cylinder x D :=
  fun _ _ _ ↦ rfl

private theorem cylinder_anti {E : Set OmegaOne} (h : D ⊆ E) :
    cylinder x E ⊆ cylinder x D := fun _ hy i hi ↦ hy i (h hi)

instance : TopologicalSpace ForkPower where
  IsOpen U := ∀ x ∈ U, ∃ D : Set OmegaOne, D.Countable ∧ cylinder x D ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, countable_empty, subset_univ _⟩
  isOpen_inter _ _ hU hV := by
    intro x hx
    obtain ⟨D, hD, hDU⟩ := hU x hx.1
    obtain ⟨E, hE, hEV⟩ := hV x hx.2
    exact ⟨D ∪ E, hD.union hE, subset_inter
      (cylinder_anti subset_union_left |>.trans hDU)
      (cylinder_anti subset_union_right |>.trans hEV)⟩
  isOpen_sUnion S hS := by
    rintro x ⟨U, hU, hx⟩
    obtain ⟨D, hD, h⟩ := hS U hU x hx
    exact ⟨D, hD, h.trans (subset_sUnion_of_mem hU)⟩

/-- The countably restricted cylinders form a neighbourhood basis. -/
theorem isOpen_iff {U : Set ForkPower} :
    IsOpen U ↔ ∀ x ∈ U, ∃ D : Set OmegaOne, D.Countable ∧ cylinder x D ⊆ U := Iff.rfl

/-- Every countably restricted cylinder is open. -/
theorem isOpen_cylinder (x : ForkPower) (hD : D.Countable) : IsOpen (cylinder x D) := by
  refine isOpen_iff.mpr fun y hy ↦ ⟨D, hD, fun z hz i hi h ↦ ?_⟩
  have he := hy i hi h
  exact (hz i hi (he.symm ▸ h)).trans he

instance : PSpace ForkPower where
  isOpen_of_isGδ U hU := by
    obtain ⟨V, ho, rfl⟩ := hU.eq_iInter_nat
    refine isOpen_iff.mpr fun x hx ↦ ?_
    choose D hD hV using fun n ↦ (isOpen_iff.mp (ho n)) x (mem_iInter.mp hx n)
    exact ⟨⋃ n, D n, countable_iUnion hD, subset_iInter fun n ↦
      (cylinder_anti (subset_iUnion D n)).trans (hV n)⟩

/-- A point specialises to another if the latter has only replaced tips by common
specialisations. -/
theorem specializes_iff :
    y ⤳ x ↔ ∀ i, x.val i ≠ none → y.val i = x.val i := by
  constructor
  · intro h i
    exact h.mem_open (isOpen_cylinder x (countable_singleton i)) (self_mem _ _) i rfl
  intro h
  refine specializes_iff_forall_open.mpr fun U ho hx ↦ ?_
  obtain ⟨D, _, hD⟩ := isOpen_iff.mp ho x hx
  exact hD fun i _ ↦ h i

instance : AnticompactSpace ForkPower := by
  refine anticompactSpace_of_finite_specializations fun x ↦ ?_
  let S := {i | x.val i ≠ some false}
  have : Finite S := x.finite_support.to_subtype
  let f (y : ForkPower) (i : S) := y.val i
  refine Set.Finite.of_injOn (f := f) (mapsTo_univ _ _) ?_ (finite_univ)
  intro y hy z hz he
  apply ForkPower.ext
  funext i
  by_cases hi : i ∈ S
  · exact congrFun he ⟨i, hi⟩
  have hx : x.val i = some false := not_not.mp hi
  have hn : x.val i ≠ none := by rw [hx]; simp
  exact (specializes_iff.mp hy i hn).trans (specializes_iff.mp hz i hn).symm

/-- Keep each common value, using the common specialisation on all disagreements. -/
def meet (x y : ForkPower) : ForkPower where
  val i := if x.val i = y.val i then x.val i else none
  finite_support := by
    refine (x.finite_support.union y.finite_support).subset ?_
    intro i hi
    by_contra he
    obtain ⟨hx, hy⟩ := not_or.mp he
    have hx' : x.val i = some false := not_not.mp hx
    have hy' : y.val i = some false := not_not.mp hy
    exact hi (by simp [hx', hy'])

private theorem meet_left (x y : ForkPower) : x ⤳ meet x y := by
  refine specializes_iff.mpr fun i hi ↦ ?_
  simp only [meet] at hi ⊢
  split <;> simp_all

private theorem meet_right (x y : ForkPower) : y ⤳ meet x y := by
  refine specializes_iff.mpr fun i hi ↦ ?_
  simp only [meet] at hi ⊢
  split <;> simp_all

/-- Meeting with a fixed point continuously selects a common specialisation. -/
theorem continuous_meet (x : ForkPower) : Continuous (meet x) := by
  refine continuous_def.mpr fun U ho ↦ isOpen_iff.mpr fun y hy ↦ ?_
  obtain ⟨D, hD, hDU⟩ := isOpen_iff.mp ho (meet x y) hy
  refine ⟨D, hD, fun z hz ↦ hDU ?_⟩
  intro i hi he
  have h := specializes_iff.mp (meet_right x y) i he
  have h' := hz i hi (h.symm ▸ he)
  simp only [meet, h']

instance : ContractibleSpace ForkPower :=
  contractibleSpace_of_common_specialization origin (meet origin) (continuous_meet origin)
    (meet_right origin) (meet_left origin)

/-- Each point of a cylinder joins its centre through their common specialisation. -/
theorem isPathConnected_cylinder (x : ForkPower) (D : Set OmegaOne) :
    IsPathConnected (cylinder x D) := by
  refine ⟨x, self_mem _ _, fun y hy ↦ ?_⟩
  have hm : meet x y ∈ cylinder x D := by
    intro i hi h
    simp [meet, hy i hi h]
  exact ((meet_left x y).joinedIn (self_mem _ _) hm).trans
    ((meet_right x y).joinedIn hy hm).symm

instance : LocallyPathConnectedSpace ForkPower where
  path_connected_basis x := by
    rw [hasBasis_self]
    intro U hU
    obtain ⟨V, hVU, ho, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨D, hD, hDV⟩ := isOpen_iff.mp ho x hx
    exact ⟨cylinder x D, (isOpen_cylinder x hD).mem_nhds (self_mem _ _),
      isPathConnected_cylinder x D, hDV.trans hVU⟩

private noncomputable def mark (x : ForkPower) (D : Set OmegaOne) (hD : D.Finite) : ForkPower := by
  classical
  refine ⟨fun i ↦ if i ∈ D then some true else x.val i, (hD.union x.finite_support).subset ?_⟩
  intro i hi
  by_cases h : i ∈ D
  · exact Or.inl h
  exact Or.inr (fun he ↦ hi ((ite_eq_right h).trans he))

private theorem mark_mem (x : ForkPower) (hD : D.Finite) {i : OmegaOne} (hi : i ∈ D) :
    (mark x D hD).val i = some true := by
  simp [mark, hi]

private theorem mark_notMem (x : ForkPower) (hD : D.Finite) {i : OmegaOne} (hi : i ∉ D) :
    (mark x D hD).val i = x.val i := by
  simp [mark, hi]

private noncomputable def initial (a : OmegaOne) :=
  cylinder (mark origin {a} (finite_singleton a)) (Iic a)

private theorem initial_disjoint {a b : OmegaOne} (h : a < b) :
    Disjoint (initial a) (initial b) := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  have ha : (mark origin {a} (finite_singleton a)).val a = some true :=
    mark_mem _ _ rfl
  have hb : (mark origin {b} (finite_singleton b)).val a = some false :=
    mark_notMem _ _ (show a ∉ ({b} : Set OmegaOne) from h.ne)
  have he := hx a (mem_Iic.mpr le_rfl) (by rw [ha]; simp)
  have he' := hy a (mem_Iic.mpr h.le) (by rw [hb]; simp)
  cases (he.trans ha).symm.trans (he'.trans hb)

/-- Prescribe the first appearance of the second tip at each countable ordinal. -/
theorem not_ccc :
    ¬∀ S : Set (Set ForkPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  refine not_ccc_of_disjoint_opens initial (fun a ↦ isOpen_cylinder _ (OmegaOne.countable_Iic a))
    (fun _ ↦ ⟨_, self_mem _ _⟩) ?_
  intro a b h
  exact h.lt_or_gt.elim initial_disjoint fun h' ↦ (initial_disjoint h').symm

/-- The space is nonseparable. -/
theorem not_separable : ¬ TopologicalSpace.SeparableSpace ForkPower :=
  fun _ ↦ not_ccc countableChainCondition_of_separableSpace

private def level (n : ℕ) : Set ForkPower :=
  {x | ∃ s : Set OmegaOne, s.Finite ∧ s.ncard = n ∧ ∀ i ∈ s, x.val i = some true}

private theorem isOpen_level (n : ℕ) : IsOpen (level n) := by
  refine isOpen_iff.mpr ?_
  rintro x ⟨s, hs, hn, hx⟩
  refine ⟨s, hs.countable, fun y hy ↦ ⟨s, hs, hn, fun i hi ↦ ?_⟩⟩
  exact (hy i hi (by rw [hx i hi]; simp)).trans (hx i hi)

private theorem dense_level (n : ℕ) : Dense (level n) := by
  intro x
  refine mem_closure_iff.mpr fun U ho hx ↦ ?_
  obtain ⟨D, hD, hU⟩ := isOpen_iff.mp ho x hx
  have hi : Dᶜ.Infinite := by
    intro h
    exact not_countable_univ (α := OmegaOne) (by simpa using hD.union h.countable)
  obtain ⟨s, hs, hf, hn⟩ := hi.exists_subset_ncard_eq n
  refine ⟨mark x s hf, hU ?_, s, hf, hn, fun _ h ↦ mark_mem _ _ h⟩
  exact fun _ h _ ↦ mark_notMem _ _ (fun he ↦ hs he h)

/-- Prescribing at least `n` second tips gives open dense sets with empty intersection. -/
theorem meagre : IsMeagre (univ : Set ForkPower) := by
  refine (isMeagre_iUnion (f := fun n ↦ (level n)ᶜ) fun n ↦
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_level n, dense_level n⟩).2.isMeagre).mono
    ?_
  intro x _
  let S := {i | x.val i ≠ some false}
  refine mem_iUnion.mpr ⟨S.ncard + 1, ?_⟩
  rintro ⟨s, _, hn, hs⟩
  have hsub : s ⊆ S := fun i hi ↦ by
    change x.val i ≠ some false
    rw [hs i hi]
    simp
  exact Nat.not_succ_le_self S.ncard (hn.ge.trans (ncard_le_ncard hsub x.finite_support))

/-- A nonempty space meagre in itself cannot be Baire. -/
theorem not_baire : ¬ BaireSpace ForkPower :=
  fun _ ↦ not_isMeagre_univ_of_baireSpace meagre

end ForkPower

end TopologyByExample
