/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Spaces.OmegaOne

/-!
# TBE-OP-0657: Guran's two-sided covering condition does not imply `ω`-narrowness

We prove the negation of
`ArhangelskiiTkachenkoGroups1.At5112GuranCountableTwoSidedCoverImpliesOmegaNarrow`
(in `TopologyByExample.OpenProblems`; Open Problem 5.1.12 of Arhangel'skii–Tkachenko): there is
a Hausdorff topological group `G` in which every open neighbourhood `U` of `1` admits a countable
`M` with `U · M · U = G`, but which is not `ω`-narrow.

## The example

For an uncountable type `X`, the group `Equiv.Perm X` carries the topology of pointwise
convergence (with `X` discrete). It is given here by the group filter basis of pointwise
stabilizers `stab A = {g | ∀ a ∈ A, g a = a}` of finite sets `A` (`permFilterBasis`).

* It is a Hausdorff topological group: a permutation fixing every point is the identity.
* Every open `U ∋ 1` contains some `stab A`. Fix a finite `C` disjoint from `A` with as many
  elements as `A`, and put `W = A ∪ C`. By swapping values one at a time, every `g` can be
  multiplied on the left by some `u ∈ stab A` so that `u g` maps `A` into `W`
  (`exists_stab_mul_mem`). Choosing one permutation for each map `A → W` that some permutation
  restricts to gives a finite set `M` with `stab A · M · stab A = Perm X`.
* The stabilizer of one point `a` is an open subgroup whose left cosets are indexed by the image
  of `a`; transpositions show every point is such an image, so uncountably many left translates
  are needed.

The example is the full symmetric group `S(X)`, which is Roelcke precompact: Banakh, Guran and
Ravsky, *Generalizing separability, precompactness and narrowness in topological groups*
(arXiv:2002.06459, Lemma 1), and Uspenskij, *Compactifications of topological groups* (Proc.
Ninth Prague Topological Symposium, 2001, §4). The countable version of the covering property
used here needs only the swapping step.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0657

open TopologyByExample (OmegaOne)

variable {X : Type}

/-- The pointwise stabilizer of a finite set `A` in the symmetric group of `X`. -/
def stab (A : Finset X) : Subgroup (Equiv.Perm X) where
  carrier := {g | ∀ a ∈ A, g a = a}
  mul_mem' {g h} hg hh a ha := by
    simp only [Equiv.Perm.mul_apply, hh a ha, hg a ha]
  one_mem' a _ := rfl
  inv_mem' {g} hg a ha := by
    rw [Equiv.Perm.inv_eq_iff_eq, hg a ha]

theorem mem_stab {A : Finset X} {g : Equiv.Perm X} : g ∈ stab A ↔ ∀ a ∈ A, g a = a := Iff.rfl

theorem stab_anti {A B : Finset X} (h : A ⊆ B) : stab B ≤ stab A :=
  fun _ hg a ha => hg a (h ha)

/-- The group filter basis of pointwise stabilizers of finite sets. -/
@[instance_reducible]
def permFilterBasis (X : Type) : GroupFilterBasis (Equiv.Perm X) where
  sets := range fun A : Finset X => (stab A : Set (Equiv.Perm X))
  nonempty := ⟨_, ∅, rfl⟩
  inter_sets := by
    classical
    rintro _ _ ⟨A, rfl⟩ ⟨B, rfl⟩
    exact ⟨_, ⟨A ∪ B, rfl⟩, subset_inter (stab_anti Finset.subset_union_left)
      (stab_anti Finset.subset_union_right)⟩
  one' := by
    rintro _ ⟨A, rfl⟩
    exact (stab A).one_mem
  mul' := by
    rintro _ ⟨A, rfl⟩
    refine ⟨_, ⟨A, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact (stab A).mul_mem hx hy
  inv' := by
    rintro _ ⟨A, rfl⟩
    exact ⟨_, ⟨A, rfl⟩, fun x hx => (stab A).inv_mem hx⟩
  conj' := by
    rintro x₀ _ ⟨A, rfl⟩
    refine ⟨_, ⟨A.map x₀.symm.toEmbedding, rfl⟩, fun h hh a ha => ?_⟩
    have := hh (x₀.symm a) (Finset.mem_map_of_mem _ ha)
    simp [Equiv.Perm.mul_apply, Equiv.Perm.inv_def, this]

/-- The topology of pointwise convergence on `Equiv.Perm X`. -/
abbrev permTopology (X : Type) : TopologicalSpace (Equiv.Perm X) :=
  (permFilterBasis X).topology

theorem isTopologicalGroup :
    @IsTopologicalGroup (Equiv.Perm X) (permTopology X) _ :=
  (permFilterBasis X).isTopologicalGroup

theorem t2Space : @T2Space (Equiv.Perm X) (permTopology X) := by
  rw [(permFilterBasis X).t2Space_iff_sInter_subset (t := permTopology X) rfl]
  intro g hg
  rw [mem_singleton_iff]
  ext x
  exact hg _ ⟨{x}, rfl⟩ x (Finset.mem_singleton_self x)

theorem stab_mem_nhds (A : Finset X) :
    (stab A : Set (Equiv.Perm X)) ∈ @nhds _ (permTopology X) 1 :=
  (permFilterBasis X).mem_nhds_one ⟨A, rfl⟩

theorem isOpen_stab (A : Finset X) : @IsOpen _ (permTopology X) (stab A : Set (Equiv.Perm X)) :=
  letI := permTopology X
  haveI := isTopologicalGroup (X := X)
  (stab A).isOpen_of_mem_nhds (stab_mem_nhds A)

theorem exists_stab_subset {U : Set (Equiv.Perm X)} (hU : @IsOpen _ (permTopology X) U)
    (h1 : (1 : Equiv.Perm X) ∈ U) : ∃ A : Finset X, (stab A : Set (Equiv.Perm X)) ⊆ U := by
  have hn : U ∈ @nhds _ (permTopology X) 1 := @IsOpen.mem_nhds _ (permTopology X) _ _ hU h1
  obtain ⟨_, ⟨A, rfl⟩, hA⟩ := ((permFilterBasis X).nhds_one_hasBasis.mem_iff).1 hn
  exact ⟨A, hA⟩

/-- The swapping step: if `C` is disjoint from `A` and has at least as many elements, then every
permutation `g` can be multiplied on the left by an element of `stab A` so that the product maps
`A` into `A ∪ C`. -/
theorem exists_stab_mul_mem [DecidableEq X] {A C : Finset X} (hAC : Disjoint A C)
    (hcard : A.card ≤ C.card) (g : Equiv.Perm X) : ∃ u ∈ stab A, ∀ a ∈ A, u (g a) ∈ A ∪ C := by
  -- induction on a finset `B` containing the points of `A` sent outside `A ∪ C`
  suffices H : ∀ B : Finset X, ∀ g : Equiv.Perm X, (∀ a ∈ A, g a ∉ A ∪ C → a ∈ B) →
      ∃ u ∈ stab A, ∀ a ∈ A, u (g a) ∈ A ∪ C from
    H A g fun a ha _ => ha
  intro B
  induction B using Finset.induction_on with
  | empty =>
    intro g hg
    refine ⟨1, (stab A).one_mem, fun a ha => ?_⟩
    by_contra h
    exact Finset.notMem_empty a (hg a ha h)
  | insert b B _ ih =>
    intro g hg
    by_cases hb : b ∈ A ∧ g b ∉ A ∪ C
    · obtain ⟨hbA, hbW⟩ := hb
      -- a point of `C` outside `g '' A`
      have hsub : (A.image g ∩ C) ⊆ (A.image g).erase (g b) := by
        intro x hx
        rw [Finset.mem_inter] at hx
        refine Finset.mem_erase.2 ⟨?_, hx.1⟩
        rintro rfl
        exact hbW (Finset.mem_union_right _ hx.2)
      have hlt : (A.image g ∩ C).card < C.card := by
        calc (A.image g ∩ C).card ≤ ((A.image g).erase (g b)).card := Finset.card_le_card hsub
          _ < (A.image g).card := Finset.card_erase_lt_of_mem (Finset.mem_image_of_mem _ hbA)
          _ ≤ A.card := Finset.card_image_le
          _ ≤ C.card := hcard
      obtain ⟨c, hcC, hcn⟩ : ∃ c ∈ C, c ∉ A.image g ∩ C := by
        by_contra! h
        exact absurd (Finset.card_le_card (fun x hx => h x hx)) (not_le.2 hlt)
      have hcg : c ∉ A.image g := fun h => hcn (Finset.mem_inter.2 ⟨h, hcC⟩)
      have hcA : c ∉ A := fun h => Finset.disjoint_left.1 hAC h hcC
      have hgbA : g b ∉ A := fun h => hbW (Finset.mem_union_left _ h)
      set u₀ := Equiv.swap (g b) c with hu₀
      have hu₀A : u₀ ∈ stab A := fun a ha =>
        Equiv.swap_apply_of_ne_of_ne (fun h => hgbA (h ▸ ha)) (fun h => hcA (h ▸ ha))
      obtain ⟨u, hu, hu'⟩ := ih (u₀ * g) fun a ha haW => by
        have hab : a ≠ b := by
          rintro rfl
          apply haW
          simp [hu₀, Equiv.swap_apply_left, Finset.mem_union_right _ hcC]
        have hga : g a ≠ g b := fun h => hab (g.injective h)
        have hgc : g a ≠ c := fun h => hcg (h ▸ Finset.mem_image_of_mem _ ha)
        have : (u₀ * g) a = g a := by
          simp [hu₀, Equiv.swap_apply_of_ne_of_ne hga hgc]
        rw [this] at haW
        exact (Finset.mem_insert.1 (hg a ha haW)).resolve_left hab
      exact ⟨u * u₀, (stab A).mul_mem hu hu₀A, fun a ha => hu' a ha⟩
    · refine ih g fun a ha haW => ?_
      rcases Finset.mem_insert.1 (hg a ha haW) with rfl | h
      · exact absurd ⟨ha, haW⟩ hb
      · exact h

/-- For a permutation-valued prescription on `A` with values in `W`, a permutation realizing it
(or `1` if there is none). -/
def realize (A W : Finset X) (f : A → W) : Equiv.Perm X :=
  open Classical in
  if h : ∃ m : Equiv.Perm X, ∀ a : A, m a = f a then h.choose else 1

/-- The covering property: for every finite `A`, finitely many double cosets of `stab A`
cover the group. -/
theorem exists_countable_cover [Infinite X] (A : Finset X) :
    ∃ M : Set (Equiv.Perm X), M.Countable ∧ ∀ g : Equiv.Perm X,
      ∃ u₁ ∈ stab A, ∃ m ∈ M, ∃ u₂ ∈ stab A, g = u₁ * m * u₂ := by
  classical
  obtain ⟨C, hCA, hcard⟩ :=
    (Set.Infinite.exists_subset_card_eq (s := ((A : Set X)ᶜ)) (Set.Finite.infinite_compl
      A.finite_toSet) A.card)
  have hAC : Disjoint A C := Finset.disjoint_right.2 fun x hx => hCA hx
  refine ⟨range (realize A (A ∪ C)), countable_range _, fun g => ?_⟩
  obtain ⟨u, hu, huW⟩ := exists_stab_mul_mem hAC hcard.ge g
  set f : A → (A ∪ C : Finset X) := fun a => ⟨u (g a), huW a a.property⟩
  have hex : ∃ m : Equiv.Perm X, ∀ a : A, m a = f a := ⟨u * g, fun a => rfl⟩
  have hm : ∀ a : A, realize A (A ∪ C) f a = u (g a) := by
    intro a
    rw [realize, dite_eq_left_of_eq_true (eq_true hex)]
    exact hex.choose_spec a
  set m := realize A (A ∪ C) f
  refine ⟨u⁻¹, (stab A).inv_mem hu, m, ⟨f, rfl⟩, m⁻¹ * u * g, fun a ha => ?_, by group⟩
  rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, Equiv.Perm.inv_eq_iff_eq]
  exact (hm ⟨a, ha⟩).symm

/-- The symmetric group of an uncountable set is not `ω`-narrow. -/
theorem not_isOmegaNarrowGroup [Uncountable X] :
    ¬ @IsOmegaNarrowGroup (Equiv.Perm X) _ (permTopology X) := by
  classical
  rintro ⟨-, h⟩
  obtain ⟨a₀⟩ : Nonempty X := inferInstance
  obtain ⟨C, hC, hcov⟩ := h _ (isOpen_stab {a₀}) (stab {a₀}).one_mem
  apply not_countable_univ (α := X)
  refine (hC.image fun g : Equiv.Perm X => g a₀).mono fun x _ => ?_
  have hx : Equiv.swap a₀ x ∈ ⋃ g ∈ C, (fun y => g * y) '' (stab {a₀} : Set _) := by
    rw [hcov]; trivial
  simp only [mem_iUnion, mem_image] at hx
  obtain ⟨g, hg, y, hy, hgy⟩ := hx
  refine ⟨g, hg, ?_⟩
  have : (g * y) a₀ = x := by rw [hgy, Equiv.swap_apply_left]
  rwa [Equiv.Perm.mul_apply, hy a₀ (Finset.mem_singleton_self a₀)] at this

/-- The symmetric group of an uncountable set, with the topology of pointwise convergence, is a
counterexample to Guran's question. -/
theorem counterexample [Uncountable X] :
    ¬ @IsOmegaNarrowGroup (Equiv.Perm X) _ (permTopology X) ∧
      @IsTopologicalGroup (Equiv.Perm X) (permTopology X) _ ∧
      @T2Space (Equiv.Perm X) (permTopology X) ∧
      ∀ U : Set (Equiv.Perm X), @IsOpen _ (permTopology X) U → (1 : Equiv.Perm X) ∈ U →
        ∃ M : Set (Equiv.Perm X), M.Countable ∧
          ∀ g, ∃ u₁ ∈ U, ∃ m ∈ M, ∃ u₂ ∈ U, g = u₁ * m * u₂ := by
  refine ⟨not_isOmegaNarrowGroup, isTopologicalGroup, t2Space, fun U hU h1 => ?_⟩
  obtain ⟨A, hA⟩ := exists_stab_subset hU h1
  obtain ⟨M, hM, hcov⟩ := exists_countable_cover A
  refine ⟨M, hM, fun g => ?_⟩
  obtain ⟨u₁, hu₁, m, hm, u₂, hu₂, rfl⟩ := hcov g
  exact ⟨u₁, hA hu₁, m, hm, u₂, hA hu₂, rfl⟩

/-- **TBE-OP-0657.** Guran's question has a negative answer: the symmetric group of `ω₁` with the
topology of pointwise convergence is a Hausdorff topological group in which each open
neighbourhood `U` of `1` admits a countable `M` with `U · M · U = G`, but it is not `ω`-narrow. -/
theorem disproved : ¬ At5112GuranCountableTwoSidedCoverImpliesOmegaNarrow := by
  classical
  intro h
  obtain ⟨hn, hg, ht, hc⟩ := counterexample (X := OmegaOne)
  exact hn (@h (Equiv.Perm OmegaOne) _ (permTopology OmegaOne) hg ht hc)

end TopologyByExample.OpenProblems.Solutions.TbeOp0657
