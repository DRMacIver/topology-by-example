/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Theorems.CompleteProperties

/-!
# A countable iteration of Bing's finite-coordinate construction

Each level provides the finite-support points for the previous one. This
retains the binary separation argument while ensuring the countable chain
condition. The first level gives a large closed discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.IteratedBing

/-- The next level consists of finite sets of tagged subsets of the preceding level. -/
def Level : ℕ → Type
  | 0 => ℝ
  | n + 1 => Finset (ℕ × Set (Level n))

/-- The disjoint union of the levels. -/
structure Space where
  /-- The level number. -/
  level : ℕ
  /-- The point in that level. -/
  point : Level level

/-- The bottom level, indexed by the real numbers. -/
def bottom (r : ℝ) : Space := ⟨0, r⟩

private theorem bottom_injective : Function.Injective bottom := by
  intro r s h
  cases h
  rfl

instance : Nonempty Space := ⟨bottom 0⟩

instance : Nontrivial Space := ⟨bottom 0, bottom 1, bottom_injective.ne zero_ne_one⟩

/-- Coordinates read at level n. -/
abbrev Coord (n : ℕ) := ℕ × Set (Level n)

/-- The evaluations of the indicated coordinates agree. -/
def Matches {n : ℕ} (x : Level n) (D y : Finset (Coord n)) : Prop :=
  ∀ q ∈ D, q ∈ y ↔ x ∈ q.2

open Classical in
instance : TopologicalSpace Space where
  IsOpen U := ∀ n x, (⟨n, x⟩ : Space) ∈ U →
    ∃ D : Finset (Coord n), ∀ y, Matches x D y → (⟨n+1, y⟩ : Space) ∈ U
  isOpen_univ _ _ _ := ⟨∅, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv n x h := by
    obtain ⟨D, hd⟩ := hu n x h.1
    obtain ⟨E, he⟩ := hv n x h.2
    exact ⟨D ∪ E, fun y hy ↦ ⟨hd y fun q hq ↦ hy q (Finset.mem_union_left _ hq),
      he y fun q hq ↦ hy q (Finset.mem_union_right _ hq)⟩⟩
  isOpen_sUnion U hu n x h := by
    obtain ⟨V, hv, hx⟩ := h
    obtain ⟨D, hd⟩ := hu V hv n x hx
    exact ⟨D, fun y hy ↦ mem_sUnion_of_mem (hd y hy) hv⟩

private def support (n : ℕ) (y : Level (n + 1)) : Finset (Coord n) := y

private def tagged (k : ℕ) : Set Space :=
  {p | match p with
    | ⟨0, _⟩ => False
    | ⟨n+1, y⟩ => (k, Set.univ) ∈ support n y}

private theorem tag_open {U : Set Space} {k : ℕ} (h : tagged k ⊆ U) : IsOpen U := by
  intro n x _
  exact ⟨{(k, Set.univ)}, fun y hy ↦ h ((hy (k, Set.univ)
    (Finset.mem_singleton_self _)).mpr trivial)⟩

private theorem missing_tag (x : Space) : ∃ k, x ∉ tagged k := by
  rcases x with ⟨_ | n, x⟩
  · exact ⟨0, id⟩
  let y : Finset (Coord n) := x
  obtain ⟨k, hk⟩ := (y.finite_toSet.image Prod.fst).exists_notMem
  exact ⟨k, fun h ↦ hk ⟨(k, Set.univ), h, rfl⟩⟩

instance : T1Space Space where
  t1 x := by
    obtain ⟨k, hk⟩ := missing_tag x
    exact isOpen_compl_iff.mp (tag_open (k := k) fun _ hy he ↦ hk (he ▸ hy))

/-- Adding every point with a given tag produces an open superset. -/
theorem isGδ_set (S : Set Space) : IsGδ S := by
  have he : S = ⋂ k, S ∪ tagged k := by
    refine Subset.antisymm (subset_iInter fun _ ↦ subset_union_left) ?_
    intro x hx
    obtain ⟨k, hk⟩ := missing_tag x
    exact (mem_iInter.mp hx k).resolve_right hk
  rw [he]
  exact IsGδ.iInter_of_isOpen fun k ↦ tag_open (k := k) subset_union_right

private def side (F G : Set Space) : (n : ℕ) → Set (Level n)
  | 0 => {x | (⟨0,x⟩ : Space) ∈ F}
  | n+1 => {y | (⟨n+1,y⟩ : Space) ∈ F ∨
      ((⟨n+1,y⟩ : Space) ∉ G ∧ (0, side F G n) ∈ support n y)}

/-- One coordinate at each level records the separation on the preceding level. -/
theorem clopen_separator {F G : Set Space} (hf : IsClosed F) (hg : IsClosed G)
    (h : Disjoint F G) : ∃ U, IsClopen U ∧ F ⊆ U ∧ G ⊆ Uᶜ := by
  classical
  let U := {x : Space | x.point ∈ side F G x.level}
  have hfu : F ⊆ U := by
    rintro ⟨_ | n, x⟩ hx
    · exact hx
    · exact Or.inl hx
  have hug : U ⊆ Gᶜ := by
    rintro ⟨_ | n, x⟩ hx
    · exact disjoint_left.mp h hx
    · change _ ∨ _ at hx
      exact hx.elim (fun hx' ↦ disjoint_left.mp h hx') And.left
  refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ?_⟩, hfu, fun _ hg hu ↦ hug hu hg⟩
  · intro n x hx
    have hn : (⟨n, x⟩ : Space) ∈ Fᶜ := fun ha ↦ hx (hfu ha)
    obtain ⟨D, hd⟩ := hf.isOpen_compl n x hn
    refine ⟨insert (0, side F G n) D, fun y hy ↦ ?_⟩
    have hny := hd y fun q hq ↦ hy q (Finset.mem_insert_of_mem hq)
    rintro (hyf | ⟨_, hym⟩)
    · exact hny hyf
    exact hx ((hy _ (Finset.mem_insert_self _ _)).mp hym)
  · intro n x hx
    obtain ⟨D, hd⟩ := hg.isOpen_compl n x (hug hx)
    refine ⟨insert (0, side F G n) D, fun y hy ↦ Or.inr ⟨?_, ?_⟩⟩
    · exact hd y fun q hq ↦ hy q (Finset.mem_insert_of_mem hq)
    · exact (hy _ (Finset.mem_insert_self _ _)).mpr hx

/-- Every pair of disjoint closed sets is separated by a clopen set. -/
theorem ultranormal : UltranormalSpace Space :=
  ⟨fun _ _ ↦ clopen_separator⟩

instance : NormalSpace Space where
  normal _ _ hf hg h := by
    obtain ⟨U, hu, hfu, hgu⟩ := clopen_separator hf hg h
    exact ⟨U, Uᶜ, hu.isOpen, hu.isClosed.isOpen_compl, hfu, hgu, disjoint_compl_right⟩

instance : PerfectlyNormalSpace Space where
  closed_gdelta := fun {_} _ ↦ isGδ_set _

/-- The initial level is closed and discrete. -/
theorem closed_discrete_continuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  have h : tagged 0 ⊆ (range bottom)ᶜ := by
    rintro _ hx ⟨r, rfl⟩
    exact hx
  refine ⟨range bottom, isOpen_compl_iff.mp (tag_open h), ?_, ?_⟩
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    refine ⟨{x} ∪ tagged 0, tag_open subset_union_right, ?_⟩
    exact Subset.antisymm (fun _ hy ↦ hy.1.resolve_right (fun ha ↦ h ha hy.2))
      (singleton_subset_iff.mpr ⟨Or.inl rfl, hx⟩)
  rw [← mk_real]
  exact mk_le_of_injective (f := fun x ↦ (⟨bottom x, mem_range_self _⟩ : range bottom))
    (fun _ _ he ↦ bottom_injective (congrArg Subtype.val he))

private theorem at_level (n : ℕ) (S : Set (Set Space)) (ho : ∀ s ∈ S, IsOpen s)
    (hd : S.PairwiseDisjoint id) : {U ∈ S | ∃ x, (⟨n,x⟩ : Space) ∈ U}.Countable := by
  classical
  let T := {U ∈ S | ∃ x, (⟨n,x⟩ : Space) ∈ U}
  choose x hx using fun i : T ↦ i.property.2
  choose D hD using fun i : T ↦ ho i.val i.property.1 n (x i) (hx i)
  suffices hf : ∀ m : ℕ, {i : T | (D i).card = m}.Finite by
    apply countable_coe_iff.mp
    apply countable_univ_iff.mp
    exact (countable_iUnion fun m ↦ (hf m).countable).mono
      fun i _ ↦ mem_iUnion.mpr ⟨(D i).card, rfl⟩
  intro m
  by_contra hin
  obtain ⟨a, ha⟩ := BingExampleG.compatible_of_bounded
    (fun i : T ↦ {q : Coord n | x i ∈ q.2}) m hin D (fun _ hi ↦ le_of_eq hi)
  obtain ⟨i, hi, j, hj, hij⟩ := ha.nontrivial
  let y := (D i ∪ D j).filter (· ∈ a)
  refine disjoint_left.mp (hd i.property.1 j.property.1 (fun he ↦ hij (Subtype.ext he)))
    (hD i y ?_) (hD j y ?_)
  · intro q hq
    rw [Finset.mem_filter, and_iff_right (Finset.mem_union_left _ hq)]
    exact hi.2 q hq
  · intro q hq
    rw [Finset.mem_filter, and_iff_right (Finset.mem_union_right _ hq)]
    exact hj.2 q hq

/-- Each level meets only countably many members of a disjoint open family. -/
theorem ccc : ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro S hs hd
  apply (countable_iUnion fun n ↦ at_level n S (fun U hu ↦ (hs U hu).1) hd).mono
  intro U hu
  obtain ⟨⟨n,x⟩, hx⟩ := (hs U hu).2
  exact mem_iUnion.mpr ⟨n, hu, x, hx⟩

end TopologyByExample.IteratedBing
