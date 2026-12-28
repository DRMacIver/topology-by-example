/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundedPrefixes
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.BasisMultiplicityComparisons
import all TopologyByExample.Theorems.SmallNetworkBases

/-!
# Finite heights for bounded prefixes

A σ-locally countable base need not give a σ-point-finite base or a
σ-locally finite k-network. Use isolated points with a prescribed last
depth and apply the common point lemma to finitely many tests per branch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.FinitePrefixBounds

open BoundedPrefixes (Branch Colour Agree Fits)

/-- A branch, or a sequence of bounds equipped with a height. -/
inductive Space
  | path (x : Branch)
  | dot (b : Branch) (m : ℕ)

open Space

instance : Nontrivial Space := ⟨path ⊥, dot ⊥ 0, by simp⟩

/-- Neighbourhood of a branch specified by its first n coordinates. -/
def cylinder (x : Branch) (n : ℕ) : Set Space :=
  {p | match p with
    | path y => Agree n x y
    | dot b m => n ≤ m ∧ Fits n x b}

private theorem self_mem (x : Branch) (n : ℕ) : path x ∈ cylinder x n :=
  fun _ _ ↦ rfl

private theorem deeper (x : Branch) {n m : ℕ} (h : n ≤ m) :
    cylinder x m ⊆ cylinder x n := by
  rintro (y | ⟨b, j⟩) hy
  · exact fun i hi ↦ hy i (hi.trans_le h)
  exact ⟨h.trans hy.1, fun i hi ↦ hy.2.1 i (hi.trans_le h),
    fun i hi ↦ hy.2.2 i (hi.trans_le h)⟩

private theorem move {x y : Branch} {n : ℕ} (h : Agree n x y) :
    cylinder y n ⊆ cylinder x n := by
  rintro (z | ⟨b, m⟩) hz
  · exact fun i hi ↦ (h i hi).trans (hz i hi)
  exact ⟨hz.1, fun i hi ↦ (h i hi).trans_le (hz.2.1 i hi),
    fun i hi ↦ (hz.2.2 i hi).trans_eq (h _ hi).symm⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x, path x ∈ U → ∃ n, cylinder x n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv := by
    rintro x ⟨hx, hy⟩
    obtain ⟨n, hn⟩ := hu x hx
    obtain ⟨m, hm⟩ := hv x hy
    exact ⟨max n m, subset_inter ((deeper _ (le_max_left _ _)).trans hn)
      ((deeper _ (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion _ h := by
    intro x hx
    obtain ⟨U, hu, hU⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := h U hu x hU
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

private theorem isOpen_cylinder (x : Branch) (n : ℕ) : IsOpen (cylinder x n) :=
  fun _ h ↦ ⟨n, move h⟩

private theorem isOpen_dot (b : Branch) (m : ℕ) : IsOpen ({dot b m} : Set Space) :=
  fun _ h ↦ by simp at h

instance : T1Space Space where
  t1 p := by
    apply isOpen_compl_iff.mp
    intro x hx
    cases p with
    | path y =>
      have ne : x ≠ y := fun h ↦ hx (congrArg path h)
      obtain ⟨i, hi⟩ := Function.ne_iff.mp ne
      refine ⟨i + 1, fun z hz he ↦ ?_⟩
      obtain rfl : z = path y := he
      exact hi (hz i (Nat.lt_succ_self i))
    | dot b m =>
      refine ⟨m + 1, fun z hz he ↦ ?_⟩
      obtain rfl : z = dot b m := he
      exact Nat.not_succ_le_self _ hz.1

/-- Branches differing only at their first digit can share arbitrarily high dots. -/
theorem not_t2 : ¬T2Space Space := by
  intro h
  obtain ⟨a, ha⟩ := exists_gt (⊥ : OmegaOne)
  let x : Branch := fun i ↦ if i = 0 then ⊥ else a
  let y : Branch := fun _ ↦ a
  have hne : path x ≠ path y := by
    intro he
    exact ha.ne (congrFun (path.inj he) 0)
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hne
  obtain ⟨m, hm⟩ := hu _ hx
  obtain ⟨n, hn⟩ := hv _ hy
  refine disjoint_left.mp hd (hm (show dot y (max m n) ∈ cylinder x m from ?_)) (hn ?_)
  · refine ⟨le_max_left _ _, fun i _ ↦ ?_, fun i _ ↦ le_rfl⟩
    by_cases he : i = 0 <;> simp [x, y, he]
  exact ⟨le_max_right _ _, fun _ _ ↦ le_rfl, fun _ _ ↦ le_rfl⟩

/-- The cylinders of each depth together with the dot singletons form a development. -/
theorem developable : Develop.Developable Space := by
  let V (n : ℕ) : Space → Set Space
    | path x => cylinder x n
    | dot b m => {dot b m}
  refine ⟨V, ?_, ?_⟩
  · rintro n (x | ⟨b, m⟩)
    · exact ⟨isOpen_cylinder _ _, self_mem _ _⟩
    exact ⟨isOpen_dot _ _, rfl⟩
  rintro (x | ⟨b, m⟩) U hu
  · obtain ⟨n, hn⟩ := (isOpen_interior : IsOpen (interior U)) _ (mem_interior_iff_mem_nhds.mpr hu)
    refine ⟨n, ?_⟩
    rintro (y | ⟨b, m⟩) h
    · exact (move fun i hi ↦ (h i hi).symm).trans (hn.trans interior_subset)
    cases mem_singleton_iff.mp h
  refine ⟨m + 1, ?_⟩
  rintro (y | ⟨a, j⟩) h
  · exact (Nat.not_succ_le_self _ h.1).elim
  exact singleton_subset_iff.mpr ((mem_singleton_iff.mp h) ▸ mem_of_mem_nhds hu)

private theorem small (n : ℕ) (b : Branch) :
    ((fun x ↦ cylinder x n) '' {x | ∀ i < n, x i ≤ b i}).Countable := by
  let extend (q : Fin n → OmegaOne) : Branch := fun i ↦ if h : i < n then q ⟨i, h⟩ else ⊥
  apply ((countable_pi (fun i : Fin n ↦ OmegaOne.countable_Iic (b i))).image
    (fun q ↦ cylinder (extend q) n)).mono
  rintro _ ⟨x, hx, rfl⟩
  let a : Fin n → OmegaOne := fun i ↦ x i
  have h : Agree n x (extend a) := fun i hi ↦ by simp [extend, hi, a]
  exact ⟨a, fun i ↦ hx i i.isLt, Subset.antisymm (move h) (move fun i hi ↦ (h i hi).symm)⟩

private def layer : ℕ ⊕ ℕ → Set (Set Space)
  | .inl n => range (fun x ↦ cylinder x n)
  | .inr m => range (fun b ↦ {dot b m})

private theorem near (i : ℕ ⊕ ℕ) (p : Space) :
    ∃ V ∈ 𝓝 p, {U ∈ layer i | (U ∩ V).Nonempty}.Countable := by
  rcases i with n | m
  · rcases p with x | ⟨b, j⟩
    · refine ⟨_, (isOpen_cylinder x (n + 1)).mem_nhds (self_mem _ _),
        (small n (fun i ↦ max (x i) (x (i + 1)))).mono ?_⟩
      rintro _ ⟨⟨y, rfl⟩, z, hy, hx⟩
      refine ⟨y, fun i hi ↦ ?_, rfl⟩
      cases z with
      | path z =>
        exact ((hy i hi).trans (hx i (Nat.lt_succ_of_lt hi)).symm).le.trans (le_max_left _ _)
      | dot b m =>
        exact ((hy.2.1 i hi).trans (hx.2.2 i (Nat.succ_lt_succ hi))).trans (le_max_right _ _)
    refine ⟨_, (isOpen_dot b j).mem_nhds rfl, (small n b).mono ?_⟩
    rintro _ ⟨⟨x, rfl⟩, z, hx, hz⟩
    obtain rfl : z = dot b j := hz
    exact ⟨x, hx.2.1, rfl⟩
  rcases p with x | ⟨b, j⟩
  · refine ⟨_, (isOpen_cylinder x (m + 1)).mem_nhds (self_mem _ _), countable_empty.mono ?_⟩
    rintro _ ⟨⟨b, rfl⟩, z, hz, hx⟩
    obtain rfl : z = dot b m := hz
    exact (Nat.not_succ_le_self _ hx.1).elim
  refine ⟨_, (isOpen_dot b j).mem_nhds rfl, (countable_singleton {dot b j}).mono ?_⟩
  rintro _ ⟨⟨a, rfl⟩, z, ha, hb⟩
  exact congrArg singleton ((show z = dot a m from ha).symm.trans hb)

/-- Neighbourhoods of depth n+1 meet only countably many depth n cylinders. -/
theorem sigmaLocallyCountable : HasSigmaLocallyCountableBase Space := by
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ ⊕ ℕ)
  refine ⟨fun i ↦ layer (f i), ?_, fun _ ↦ near _⟩
  rw [hf.iUnion_comp]
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro U hU
    obtain ⟨i, hi⟩ := mem_iUnion.mp hU
    rcases i with n | m
    · obtain ⟨x, rfl⟩ := hi
      exact isOpen_cylinder _ _
    obtain ⟨b, rfl⟩ := hi
    exact isOpen_dot _ _
  rintro (x | ⟨b, m⟩) U hx ho
  · obtain ⟨n, hn⟩ := ho x hx
    exact ⟨_, mem_iUnion.mpr ⟨.inl n, mem_range_self x⟩, self_mem _ _, hn⟩
  exact ⟨{dot b m}, mem_iUnion.mpr ⟨.inr m, mem_range_self b⟩, rfl, singleton_subset_iff.mpr hx⟩

private theorem number (U : Set Space) :
    ∃ c : Colour, ∀ (x y : Branch), U.Nonempty → U ⊆ cylinder x 1 → U ⊆ cylinder y 1 →
      c x = c y → x 0 = y 0 := by
  by_cases h : U.Nonempty
  · obtain ⟨p, hp⟩ := h
    have bound : ∃ a : OmegaOne, ∀ x : Branch, U ⊆ cylinder x 1 → x 0 ≤ a := by
      cases p with
      | path y => exact ⟨y 0, fun x hx ↦ (hx hp 0 Nat.zero_lt_one).le⟩
      | dot b m => exact ⟨b 0, fun x hx ↦ (hx hp).2.1 0 Nat.zero_lt_one⟩
    obtain ⟨a, ha⟩ := bound
    obtain ⟨f, hf⟩ := countable_iff_exists_injOn.mp (OmegaOne.countable_Iic a)
    exact ⟨fun x ↦ f (x 0), fun x y _ hx hy ↦ hf (ha x hx) (ha y hy)⟩
  exact ⟨fun _ ↦ 0, fun _ _ he ↦ (h he).elim⟩

/-- No σ-point-finite collection can cover a neighbourhood of each branch by finitely
many members contained in the depth-one cylinder of that branch. -/
theorem obstruction (B : ℕ → Set (Set Space))
    (hp : ∀ n z, {U ∈ B n | z ∈ U}.Finite)
    (cover : ∀ x, ∃ F ⊆ ⋃ n, B n, F.Finite ∧ ⋃₀ F ∈ 𝓝 (path x) ∧ ⋃₀ F ⊆ cylinder x 1) :
    False := by
  classical
  choose F hb hf ho hs using cover
  choose d hd using fun x ↦ (isOpen_interior :
    IsOpen (interior (⋃₀ F x))) x (mem_interior_iff_mem_nhds.mpr (ho x))
  choose I hi he using fun x ↦ finite_subset_iUnion (hf x) (hb x)
  choose k hk using fun x ↦ (hi x).bddAbove
  choose c hc using number
  let L (x : Branch) := insert d (insert k ((hf x).toFinset.image c))
  obtain ⟨x, b, t, hinj, h⟩ := BoundedPrefixes.common_dot (fun y ↦ d y + 1)
    (fun _ ↦ Nat.zero_lt_succ _) L
  have colours (i : ℕ) (f : Colour) (hf : f ∈ L (x i)) : t f = f (x i) := (h i).2 f hf
  let p := dot b (t d)
  have present (i : ℕ) : p ∈ ⋃₀ F (x i) := by
    apply interior_subset
    apply hd
    have hfit := (h i).1
    exact ⟨(colours i d (Finset.mem_insert_self ..)).ge,
      fun j hj ↦ hfit.1 j (Nat.lt_succ_of_lt hj),
      fun j hj ↦ hfit.2 j (Nat.lt_succ_of_lt hj)⟩
  choose U hu hu' using fun i ↦ mem_sUnion.mp (present i)
  have same (i) {V} (hv : V ∈ F (x i)) : t (c V) = c V (x i) :=
    colours _ _ (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem _ ((hf _).mem_toFinset.mpr hv))))
  have distinct : Injective U := by
    intro i j eq
    apply hinj
    have hj : U i ∈ F (x j) := eq.symm ▸ hu j
    exact hc _ _ _ ⟨p, hu' i⟩ ((subset_sUnion_of_mem (hu i)).trans (hs _))
      ((subset_sUnion_of_mem hj).trans (hs _)) ((same i (hu i)).symm.trans (same j hj))
  apply infinite_range_of_injective distinct
  apply ((finite_Iic (t k)).biUnion fun n _ ↦ hp n p).subset
  rintro _ ⟨i, rfl⟩
  obtain ⟨n, hn, hB⟩ := mem_iUnion₂.mp (he _ (hu i))
  have hl := colours i k (Finset.mem_insert_of_mem (Finset.mem_insert_self ..))
  exact mem_iUnion₂.mpr ⟨n, (hk _ hn).trans_eq hl.symm, hB, hu' i⟩

/-- A σ-point-finite base would give forbidden one-element families. -/
theorem not_sigmaPointFinite : ¬HasSigmaPointFiniteBase Space := by
  rintro ⟨B, hb, hp⟩
  apply obstruction B hp
  intro x
  obtain ⟨U, hu, hx, hs⟩ := hb.isOpen_iff.mp (isOpen_cylinder x 1) (path x) (self_mem _ _)
  exact ⟨{U}, singleton_subset_iff.mpr hu, finite_singleton _, by
    rw [sUnion_singleton]
    exact ⟨(hb.isOpen hu).mem_nhds hx, hs⟩⟩

/-- The cover by depth-one cylinders and dot singletons has no point-finite refinement. -/
theorem not_metacompact : ¬MetacompactSpace Space := by
  intro h
  let C := {U : Set Space | IsOpen U ∧ ∀ x, path x ∈ U → U ⊆ cylinder x 1}
  have hc : ⋃₀ C = univ := by
    apply eq_univ_of_forall
    rintro (x | ⟨b, m⟩)
    · refine mem_sUnion.mpr ⟨cylinder x 1, ⟨isOpen_cylinder _ _, ?_⟩, self_mem _ _⟩
      exact fun _ hx ↦ move fun i hi ↦ (hx i hi).symm
    exact mem_sUnion.mpr ⟨{dot b m}, ⟨isOpen_dot _ _, by simp⟩, rfl⟩
  obtain ⟨B, ho, hb, hp, hr⟩ := h.pointFinite_refinement C (fun _ hU ↦ hU.1) hc
  apply obstruction (fun _ ↦ B)
  · intro _ z
    exact ((hp z).image Subtype.val).subset fun U hU ↦ ⟨⟨U, hU.1⟩, hU.2, rfl⟩
  intro x
  obtain ⟨V, hv, hx⟩ := Refinements.member hb (path x)
  obtain ⟨U, hu, hs⟩ := hr _ hv
  exact ⟨{V}, singleton_subset_iff.mpr (mem_iUnion.mpr ⟨0, hv⟩), finite_singleton _, by
    rw [sUnion_singleton]
    exact ⟨(ho _ hv).mem_nhds hx, hs.trans (hu.2 _ (hs hx))⟩⟩

/-- Finite unions of members of a σ-locally finite k-network would give the same obstruction. -/
theorem not_sigmaLocallyFiniteKNetwork : ¬SigmaLocallyFiniteKNetwork Space := by
  rintro ⟨B, hk, hl⟩
  have : FirstCountableTopology Space := sigmaLocallyCountable.pointCountable.firstCountable
  refine obstruction B (fun n z ↦ ?_) fun x ↦
    finite_union_mem_nhds hk hl (isOpen_cylinder _ _) (self_mem _ _)
  exact (((hl n).point_finite z).image Subtype.val).subset
    fun U h ↦ ⟨⟨U, h.1⟩, h.2, rfl⟩

end TopologyByExample.FinitePrefixBounds
