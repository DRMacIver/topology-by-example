/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderTree
import all TopologyByExample.Spaces.LadderTree
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.RetractGames
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import all TopologyByExample.Theorems.CoverGames

/-!
# The ladder tree with countable exceptional sets

The points are those of the ladder tree. The branches are isolated, and a neighbourhood of
a finite sequence contains all but countably many of the cones over its one-term extensions.
The space is a Lindelöf P-space in which the second player has no winning strategy in the
Menger game.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Order

namespace TopologyByExample.CountableLadderTree

open OrdinalCombinatorics CoverGames LadderTree
open LadderTree.Space (node branch)

/-- The points of the ladder tree. -/
def Space := LadderTree.Space

instance : Inhabited Space := inferInstanceAs (Inhabited LadderTree.Space)

instance : Nontrivial Space := inferInstanceAs (Nontrivial LadderTree.Space)

/-- The points extending a finite sequence. -/
def cone (t : List I) : Set Space := LadderTree.cone t

/-- A set is open if with each finite sequence it contains all but countably many of the
cones over its one-term extensions. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ t, node t ∈ U → ∃ S : Set I, S.Countable ∧ ∀ a ∉ S, cone (t ++ [a]) ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, countable_empty, fun _ _ ↦ subset_univ _⟩
  isOpen_inter U V hU hV := by
    intro t ht
    obtain ⟨S, hS, hs⟩ := hU t ht.1
    obtain ⟨T, hT, ht⟩ := hV t ht.2
    exact ⟨S ∪ T, hS.union hT, fun a ha ↦ subset_inter (hs a fun h ↦ ha (Or.inl h))
      (ht a fun h ↦ ha (Or.inr h))⟩
  isOpen_sUnion 𝒰 h := by
    rintro t ⟨U, hU, ht⟩
    obtain ⟨S, hS, hs⟩ := h U hU t ht
    exact ⟨S, hS, fun a ha ↦ (hs a ha).trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    ∀ t, node t ∈ U → ∃ S : Set I, S.Countable ∧ ∀ a ∉ S, cone (t ++ [a]) ⊆ U := Iff.rfl

/-- The identity map onto the ladder tree. -/
def toTree (x : Space) : LadderTree.Space := x

theorem continuous_toTree : Continuous toTree := by
  refine continuous_def.mpr fun U hU t ht ↦ ?_
  obtain ⟨S, hS, hs⟩ := (LadderTree.isOpen_iff.mp hU).1 t ht
  exact ⟨S, hS.countable, hs⟩

theorem isClopen_cone (t : List I) : IsClopen (cone t) :=
  (LadderTree.isClopen_cone t).preimage continuous_toTree

/-- Branches are isolated. -/
theorem isOpen_branch (d : LimitStage) : IsOpen ({branch d} : Set Space) :=
  fun _ h ↦ (LadderTree.Space.noConfusion (mem_singleton_iff.mp h) :)

instance : PSpace Space where
  isOpen_of_isGδ s hs := by
    obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
    intro t ht
    choose S hS hs using fun n ↦ hu n t (mem_iInter.mp ht n)
    exact ⟨⋃ n, S n, countable_iUnion hS, fun a ha ↦ subset_iInter fun n ↦
      hs n a fun h ↦ ha (mem_iUnion.mpr ⟨n, h⟩)⟩

instance : T2Space Space :=
  T2Space.of_injective_continuous (f := toTree) (fun _ _ h ↦ h) continuous_toTree

instance : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  rintro (t | d) U hx hU
  · obtain ⟨S, hS, hs⟩ := isOpen_iff.mp hU t hx
    have hc : IsClopen (⋃ a ∈ S, cone (t ++ [a])) := by
      refine ⟨⟨?_⟩, isOpen_biUnion fun a _ ↦ (isClopen_cone _).isOpen⟩
      rw [compl_iUnion₂]
      exact isOpen_of_isGδ (.biInter hS fun a _ ↦ (isClopen_cone _).compl.isOpen.isGδ)
    refine ⟨cone t \ ⋃ a ∈ S, cone (t ++ [a]), (isClopen_cone t).diff hc,
      ⟨mem_cone_self t, ?_⟩, ?_⟩
    · intro h
      obtain ⟨a, _, h⟩ := mem_iUnion₂.mp h
      simpa using (mem_cone_node.mp h).length_le
    · rintro y ⟨hy, hn⟩
      obtain rfl | ⟨a, ha⟩ := mem_cone_cases hy
      · exact hx
      · exact hs a (fun h ↦ hn (mem_biUnion h ha)) ha
  · exact ⟨_, ⟨isClosed_singleton, isOpen_branch d⟩, rfl, singleton_subset_iff.mpr hx⟩

/-- The countable ordinals have a least element. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

/-- A limit ordinal below which countably many exceptional sets are closed off: a point is
below it, or is its branch, or lies outside the exceptional set of a sequence below it. -/
private theorem exists_stage (S : List I → Set I) (hS : ∀ t, (S t).Countable) :
    ∃ d : LimitStage, ∀ x : LadderTree.Space, x ≠ branch d → x ∉ lower d.val →
      ∃ t : List I, (∀ b ∈ t, b < d.val) ∧ ∃ a ∉ S t, x ∈ LadderTree.cone (t ++ [a]) := by
  have hbound (a : I) : ∃ b, ∀ t : List I, (∀ c ∈ t, c < a) → S t ⊆ Iio b := by
    obtain ⟨b, hb⟩ := exists_bound_of_countable ((countable_lists a).biUnion fun t _ ↦ hS t)
    exact ⟨b, fun t ht x hx ↦ hb
      (mem_biUnion (show t ∈ {t : List I | ∀ c ∈ t, c < a} from ht) hx)⟩
  choose f hf using hbound
  obtain ⟨d, hd, hdf⟩ :=
    (isClub_limitStages.inter cof_ne (IsClub.diag cof_ne fun a ↦ isClub_Ioi (f a))).nonempty
  refine ⟨⟨d, hd⟩, fun x hx hl ↦ ?_⟩
  obtain ⟨t, ht, a, ha, hxa⟩ := exit ⟨d, hd⟩ hx hl
  obtain ⟨b, hb, htb⟩ := list_bound hd t ht
  exact ⟨t, ht, a, fun h ↦ ((hf b t htb h).trans (hdf b hb)).not_ge ha, hxa⟩

instance : LindelofSpace Space := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U ho hcov ↦ ?_⟩
  choose i hi using fun x ↦ mem_iUnion.mp (hcov (mem_univ x))
  choose S hS hs using fun t ↦ isOpen_iff.mp (ho (i (node t))) t (hi (node t))
  obtain ⟨d, hd⟩ := exists_stage S hS
  refine ⟨i '' insert (branch d) (lower d.val), ((countable_lower _).insert _).image _,
    fun x _ ↦ ?_⟩
  by_cases hx : x ∈ insert (branch d) (lower d.val)
  · exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem i hx, hi x⟩
  obtain ⟨t, ht, a, ha, hxa⟩ := hd x (fun h ↦ hx (Or.inl h)) fun h ↦ hx (Or.inr h)
  exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem i (Or.inr (Or.inl ⟨t, ht, rfl⟩)), hs t a ha hxa⟩

/-- The second player has no winning strategy in the Menger game. -/
theorem not_strategicMenger : ¬Wins .point .fin .history Space := by
  refine fun h ↦ LadderTree.not_strategicMenger (h.simulate id (fun _ ↦ id) fun U hU ↦ ?_)
  exact ⟨U, ⟨hU.1, fun u hu ↦ (hU.2.1 u hu).preimage continuous_toTree, hU.2.2.1, hU.2.2.2⟩,
    id, fun _ ↦ id, fun _ _ _ _ ↦ id⟩

/-- Nonempty open sets contain cones. -/
theorem exists_cone {U : Set Space} (hU : IsOpen U) {t : List I} (ht : node t ∈ U) :
    ∃ a, cone (t ++ [a]) ⊆ U := by
  obtain ⟨S, hS, hs⟩ := isOpen_iff.mp hU t ht
  obtain ⟨a, ha⟩ := exists_bound_of_countable hS
  exact ⟨a, hs a fun h ↦ lt_irrefl a (ha h)⟩

/-- The sequences with at least `n` terms are dense in each cone without branches. -/
theorem not_baire : ¬BaireSpace Space := by
  intro _
  obtain ⟨z⟩ : Nonempty I := inferInstance
  let D (n : ℕ) : Set Space := {x | (entry x n).isSome}
  have ho (n) : IsOpen (D n) := by
    refine isOpen_iff.mpr fun t ht ↦ ⟨∅, countable_empty, fun a _ x hx ↦ ?_⟩
    have hn : n < t.length := by
      change t[n]?.isSome at ht
      simpa using ht
    change (entry x n).isSome
    rw [(mem_cone_append.mp hx).1 n hn]
    rfl
  have hd (n) : Dense (D n) := by
    refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
    cases x with
    | branch d => exact ⟨branch d, hx, rfl⟩
    | node t =>
      obtain ⟨a, ha⟩ := exists_cone hU hx
      refine ⟨node (t ++ [a] ++ List.replicate (n + 1) z),
        ha (mem_cone_node.mpr (List.prefix_append _ _)), ?_⟩
      change (t ++ [a] ++ List.replicate (n + 1) z)[n]?.isSome
      simp
      omega
  obtain ⟨x, hx, hm⟩ := (dense_iInter_of_isOpen_nat ho hd).inter_open_nonempty _
    (isClopen_cone [z, z]).isOpen ⟨_, mem_cone_self _⟩
  cases x with
  | node t =>
    have h : t[t.length]?.isSome := mem_iInter.mp hm t.length
    simp at h
  | branch d =>
    have h0 := Option.some.inj (hx 0 (by simp))
    have h1 := Option.some.inj (hx 1 (by simp))
    exact (rung_strictMono d Nat.zero_lt_one).ne (h0.trans h1.symm)

/-- There is a nonempty limit stage, whose branch is an isolated point. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space := by
  obtain ⟨d, hd⟩ := isClub_limitStages.nonempty
  exact ⟨branch ⟨d, hd⟩, isOpen_branch _⟩

/-! ### The subspace of finite sequences -/

/-- The finite sequences of countable ordinals, as a subspace. -/
abbrev Nodes := {x : Space // ∃ t, x = node t}

instance : Inhabited Nodes := ⟨⟨node [], [], rfl⟩⟩

instance : Nontrivial Nodes := by
  obtain ⟨a⟩ : Nonempty I := inferInstance
  exact ⟨⟨node [], [], rfl⟩, ⟨node [a], [a], rfl⟩, fun h ↦
    List.cons_ne_nil a [] (LadderTree.Space.node.inj (congrArg Subtype.val h)).symm⟩

theorem isClosed_nodes : IsClosed {x : Space | ∃ t, x = node t} := by
  refine ⟨fun t ht ↦ (ht ⟨t, rfl⟩).elim⟩

instance : LindelofSpace Nodes := isLindelof_iff_lindelofSpace.mp isClosed_nodes.isLindelof

instance : PSpace Nodes := PSpace.subtype {x : Space | ∃ t, x = node t}

instance : AnticompactSpace Nodes := anticompactSpace_of_pSpace_of_t1Space

/-- A nonempty open set of finite sequences is infinite. -/
instance : NowhereLocallyCompactSpace Nodes where
  out K hK := by
    by_contra h
    obtain ⟨⟨_, t, rfl⟩, ht⟩ := ne_empty_iff_nonempty.mp h
    obtain ⟨U, hU, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
    have htU : node t ∈ U := by
      change (⟨node t, t, rfl⟩ : Nodes) ∈ Subtype.val ⁻¹' U
      rwa [he]
    obtain ⟨a, ha⟩ := exists_cone hU htU
    let f (n : ℕ) : Nodes := ⟨node (t ++ [a] ++ List.replicate n a), _, rfl⟩
    have hf : Function.Injective f := fun m n h ↦ by
      have := congrArg List.length (LadderTree.Space.node.inj (congrArg Subtype.val h))
      simpa using this
    refine infinite_range_of_injective hf
      ((AnticompactSpace.finite_of_isCompact K hK).subset ?_)
    rintro _ ⟨n, rfl⟩
    refine interior_subset (s := K) ?_
    rw [← he]
    exact ha (mem_cone_node.mpr (List.prefix_append _ _))

/-! ### The product with the finite sequences -/

/-- The product with the subspace of finite sequences. -/
abbrev Product := Space × Nodes

/-- The product is not Baire, as projections are open. -/
theorem not_baire_product : ¬BaireSpace Product := fun _ ↦
  not_baire (baireSpace_of_prod_left (Y := Nodes))

/-- The second player has no winning strategy on the product. -/
theorem not_strategicMenger_product : ¬Wins .point .fin .history Product := fun h ↦
  not_strategicMenger (h.of_retract (i := fun x ↦ (x, default)) (p := Prod.fst)
    (by fun_prop) continuous_fst fun _ ↦ rfl)

end TopologyByExample.CountableLadderTree
