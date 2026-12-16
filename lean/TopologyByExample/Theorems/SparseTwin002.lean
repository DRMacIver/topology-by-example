/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Joël Riou. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Joël Riou
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex
public import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex.MulStruct
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.Logic.Encodable.Basic
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Separation.Regular

/-!
# `TopologyByExample.Theorems.SparseTwin002`

Sparse DAG bundle of 14 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.AlmostDisjointFamily
section _Consolidated_001

/-!
# Infinite maximal almost-disjoint families on the naturals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- An almost-disjoint family consists of infinite sets with finite pairwise intersections. -/
structure IsAlmostDisjointFamily (𝒜 : Set (Set ℕ)) : Prop where
  /-- Each member is infinite. -/
  infinite_members : ∀ A ∈ 𝒜, A.Infinite
  /-- Distinct members meet in a finite set. -/
  finite_inter : 𝒜.Pairwise fun A B => (A ∩ B).Finite

/-- A maximal almost-disjoint family meets every infinite set infinitely in some member. -/
structure IsMaximalAlmostDisjointFamily (𝒜 : Set (Set ℕ)) : Prop
    extends IsAlmostDisjointFamily 𝒜 where
  /-- Every infinite set has infinite intersection with a member. -/
  meets_infinite : ∀ B : Set ℕ, B.Infinite → ∃ A ∈ 𝒜, (A ∩ B).Infinite

/-- Every almost-disjoint family extends to a maximal almost-disjoint family. -/
theorem IsAlmostDisjointFamily.exists_maximal_extension {𝒮 : Set (Set ℕ)}
    (h𝒮 : IsAlmostDisjointFamily 𝒮) :
    ∃ 𝒜, 𝒮 ⊆ 𝒜 ∧ IsMaximalAlmostDisjointFamily 𝒜 := by
  classical
  have hbound : ∀ c ⊆ {𝒜 | IsAlmostDisjointFamily 𝒜},
      IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ {𝒜 | IsAlmostDisjointFamily 𝒜}, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain _
    refine ⟨⋃₀ c, ?_, fun s hs => subset_sUnion_of_mem hs⟩
    constructor
    · intro A hA
      obtain ⟨s, hs, hAs⟩ := hA
      exact (hc hs).infinite_members A hAs
    · intro A hA B hB hAB
      obtain ⟨s, hs, hAs⟩ := hA
      obtain ⟨t, ht, hBt⟩ := hB
      rcases hchain.total hs ht with hst | hts
      · exact (hc ht).finite_inter (hst hAs) hBt hAB
      · exact (hc hs).finite_inter hAs (hts hBt) hAB
  obtain ⟨𝒜, hsub, hmax⟩ := zorn_subset_nonempty
    {𝒜 | IsAlmostDisjointFamily 𝒜} hbound 𝒮 h𝒮
  refine ⟨𝒜, hsub, hmax.1, ?_⟩
  intro B hB
  by_contra hn
  have hfin : ∀ A ∈ 𝒜, (A ∩ B).Finite := by
    intro A hA
    exact not_infinite.mp (fun hi => hn ⟨A, hA, hi⟩)
  have hins : IsAlmostDisjointFamily (insert B 𝒜) := by
    constructor
    · intro A hA
      rcases hA with rfl | hA
      · exact hB
      · exact hmax.1.infinite_members A hA
    · intro C hC D hD hCD
      rcases hC with rfl | hC <;> rcases hD with rfl | hD
      · exact (hCD rfl).elim
      · simpa only [inter_comm] using hfin D hD
      · exact hfin C hC
      · exact hmax.1.finite_inter hC hD hCD
  have hBA : B ∈ 𝒜 := hmax.2 hins (subset_insert B 𝒜) (mem_insert B 𝒜)
  exact hB (by simpa using hfin B hBA)

/-- One column of the standard pairing of pairs of naturals with naturals. -/
def natPairColumn (n : ℕ) : Set ℕ := range (Nat.pair n)

/-- Every pairing column is infinite. -/
theorem infinite_natPairColumn (n : ℕ) : (natPairColumn n).Infinite := by
  apply infinite_range_of_injective
  intro a b hab
  exact (Nat.pair_eq_pair.mp hab).2

/-- Distinct pairing columns are disjoint. -/
theorem disjoint_natPairColumn {m n : ℕ} (hmn : m ≠ n) :
    Disjoint (natPairColumn m) (natPairColumn n) := by
  apply disjoint_left.mpr
  rintro x ⟨a, rfl⟩ ⟨b, hb⟩
  exact hmn (Nat.pair_eq_pair.mp hb).1.symm

/-- The pairing columns form an infinite family. -/
theorem infinite_range_natPairColumn : (range natPairColumn).Infinite := by
  apply infinite_range_of_injective
  intro m n hmn
  by_contra hne
  have hd := disjoint_natPairColumn hne
  have hm : Nat.pair m 0 ∈ natPairColumn m := mem_range_self 0
  exact disjoint_left.mp hd hm (hmn ▸ hm)

/-- The pairing columns form an almost-disjoint family. -/
theorem almostDisjoint_natPairColumns : IsAlmostDisjointFamily (range natPairColumn) := by
  constructor
  · rintro A ⟨n, rfl⟩
    exact infinite_natPairColumn n
  · rintro A ⟨m, rfl⟩ B ⟨n, rfl⟩ hmn
    have hd := disjoint_natPairColumn (fun h => hmn (congrArg natPairColumn h))
    rw [hd.inter_eq]
    exact finite_empty

/-- There exists an infinite maximal almost-disjoint family on the naturals. -/
theorem exists_infinite_maximalAlmostDisjointFamily :
    ∃ 𝒜 : Set (Set ℕ), 𝒜.Infinite ∧ IsMaximalAlmostDisjointFamily 𝒜 := by
  obtain ⟨𝒜, hsub, h𝒜⟩ := almostDisjoint_natPairColumns.exists_maximal_extension
  exact ⟨𝒜, infinite_range_natPairColumn.mono hsub, h𝒜⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableFrontierPlane
section _Consolidated_002

/-!
# Clopen separation in a refinement of the plane

If the image of each closed set differs from its ordinary closure by at most countably
many points, no clopen set separates the inverse images of two parallel vertical lines.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CHScattered

/-- In a bijective planar refinement with countable closure differences, the vertical lines
at zero and one cannot be separated by a clopen set. -/
theorem no_clopen_between_lines {X : Type*} [TopologicalSpace X] (f : X → ℝ × ℝ)
    (hf : Function.Bijective f)
    (hclosed : ∀ F : Set X, IsClosed F → (closure (f '' F) \ f '' F).Countable) :
    ¬ ∃ C : Set X, IsClopen C ∧ {x | (f x).1 = 0} ⊆ C ∧ Disjoint C {x | (f x).1 = 1} := by
  rintro ⟨C, hC, h0, h1⟩
  let S := f '' C
  have hSc : (closure Sᶜ \ Sᶜ).Countable := by
    simpa only [S, image_compl_eq hf] using hclosed Cᶜ hC.compl.isClosed
  have hfront : (frontier S).Countable := by
    apply ((hclosed C hC.isClosed).union hSc).mono
    rw [frontier_eq_closure_inter_closure]
    intro x hx
    by_cases hs : x ∈ S
    · exact Or.inr ⟨hx.2, fun hn ↦ hn hs⟩
    · exact Or.inl ⟨hx.1, hs⟩
  obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ Prod.snd '' frontier S := by
    by_contra! h
    exact Set.not_countable_univ ((hfront.image Prod.snd).mono (fun r _ ↦ h r))
  have hoff (c : ℝ) : (c, r) ∈ (frontier S)ᶜ :=
    fun h ↦ hr ⟨(c, r), h, rfl⟩
  obtain ⟨x, hx⟩ := hf.surjective (0, r)
  have hxs : (0, r) ∈ S := ⟨x, h0 (by change (f x).1 = 0; rw [hx]), hx⟩
  have hys : (1, r) ∉ S := by
    rintro ⟨z, hz, hz'⟩
    exact disjoint_left.mp h1 hz (show (f z).1 = 1 by rw [hz'])
  have hcover := (compl_frontier_eq_union_interior (s := S)).le
  have hd : Disjoint (interior S) (interior Sᶜ) :=
    disjoint_compl_right.mono interior_subset interior_subset
  have hc := hfront.isConnected_compl_of_one_lt_rank (by
    rw [rank_prod', CommSemiring.rank_self]
    exact_mod_cast (by decide : 1 < 1 + 1))
  have hxint := (hcover (hoff 0)).resolve_right (fun h ↦ interior_subset h hxs)
  have hsub := hc.isPreconnected.subset_left_of_subset_union
    isOpen_interior isOpen_interior hd hcover ⟨_, hoff 0, hxint⟩
  exact hys (interior_subset (hsub (hoff 1)))

end TopologyByExample.CHScattered

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.DiscreteFamilies
section _Consolidated_003

/-!
# Discrete families of subsets

A family is discrete if every point has an open neighbourhood meeting at most
one member. For closed members this is equivalent to pairwise disjointness and
closedness of the union of every subfamily. This is the family formulation used
in Rudin's collectionwise-normality proof and in Bing's examples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- Every point has an open neighbourhood meeting at most one member of the family. -/
def IsDiscreteFamily (F : ι → Set X) : Prop :=
  ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧
    ∀ i j, (U ∩ F i).Nonempty → (U ∩ F j).Nonempty → i = j

/-- Distinct members of a discrete family are disjoint. -/
theorem IsDiscreteFamily.pairwiseDisjoint {F : ι → Set X} (hF : IsDiscreteFamily F) :
    Pairwise (fun i j ↦ Disjoint (F i) (F j)) := by
  intro i j hij
  rw [disjoint_left]
  intro x hxi hxj
  obtain ⟨U, -, hxU, hU⟩ := hF x
  exact hij (hU i j ⟨x, hxU, hxi⟩ ⟨x, hxU, hxj⟩)

/-- A discrete family is locally finite. -/
theorem IsDiscreteFamily.locallyFinite {F : ι → Set X} (hF : IsDiscreteFamily F) :
    LocallyFinite F := by
  intro x
  obtain ⟨U, hUo, hxU, hU⟩ := hF x
  refine ⟨U, hUo.mem_nhds hxU, Set.Subsingleton.finite ?_⟩
  intro i hi j hj
  change (F i ∩ U).Nonempty at hi
  change (F j ∩ U).Nonempty at hj
  exact hU i j (by simpa only [inter_comm] using hi) (by simpa only [inter_comm] using hj)

/-- Every subfamily of a discrete family is discrete. -/
theorem IsDiscreteFamily.comp_injective {F : ι → Set X} (hF : IsDiscreteFamily F)
    {κ : Type*} {g : κ → ι} (hg : Function.Injective g) : IsDiscreteFamily (F ∘ g) := by
  intro x
  obtain ⟨U, hUo, hxU, hU⟩ := hF x
  exact ⟨U, hUo, hxU, fun i j hi hj ↦ hg (hU (g i) (g j) hi hj)⟩

/-- A union of any subfamily of a discrete closed family is closed. -/
theorem IsDiscreteFamily.isClosed_biUnion {F : ι → Set X} (hF : IsDiscreteFamily F)
    (hFc : ∀ i, IsClosed (F i)) (J : Set ι) : IsClosed (⋃ i ∈ J, F i) := by
  have hlf := (hF.comp_injective (g := fun i : J ↦ i.val) Subtype.val_injective).locallyFinite
  simpa only [iUnion_subtype, Function.comp_def] using hlf.isClosed_iUnion (fun i ↦ hFc i.val)

/-- Pairwise disjoint sets whose every subfamily has closed union form a discrete family. -/
theorem isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion {F : ι → Set X}
    (hpair : Pairwise (fun i j ↦ Disjoint (F i) (F j)))
    (hclosed : ∀ J : Set ι, IsClosed (⋃ i ∈ J, F i)) :
    IsDiscreteFamily F := by
  classical
  intro x
  by_cases hx : ∃ i, x ∈ F i
  · obtain ⟨i, hxi⟩ := hx
    let U := (⋃ j ∈ ({i}ᶜ : Set ι), F j)ᶜ
    have hxU : x ∈ U := by
      intro hxU
      obtain ⟨j, hji, hxj⟩ := mem_iUnion₂.1 hxU
      exact disjoint_left.1 (hpair (fun h ↦ hji h.symm)) hxi hxj
    refine ⟨U, (hclosed _).isOpen_compl, hxU, ?_⟩
    intro j k hj hk
    have he : ∀ j, (U ∩ F j).Nonempty → j = i := by
      rintro j ⟨y, hyU, hyj⟩
      by_contra hji
      exact hyU (mem_iUnion₂.2 ⟨j, hji, hyj⟩)
    exact (he j hj).trans (he k hk).symm
  · refine ⟨(⋃ i, F i)ᶜ, ?_, ?_, ?_⟩
    · simpa using (hclosed univ).isOpen_compl
    · intro h
      exact hx (mem_iUnion.1 h)
    · rintro i j ⟨y, hyU, hyi⟩ _
      exact False.elim (hyU (mem_iUnion.2 ⟨i, hyi⟩))

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.InfiniteNoetherianSubset
section _Consolidated_004

/-!
# Infinite Noetherian subsets contain cofinite subsets

If a subset `A` of a topological space is infinite and Noetherian as a subspace, a minimal
infinite closed subset `m` of `A` exists, and every proper relatively closed subset of `m` is
finite. Hence every open set meeting `m` contains all but finitely many points of `m`. Such a set
is preconnected, and an injective sequence in it converges to each of its points.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteNoetherianSubset

variable {X : Type*} [TopologicalSpace X]

/-- An infinite Noetherian subset contains an infinite subset on which every open set meeting it
is cofinite. -/
theorem exists_cofinite_subset (A : Set X) [NoetherianSpace A] (hA : A.Infinite) :
    ∃ M ⊆ A, M.Infinite ∧ ∀ u : Set X, IsOpen u → (M ∩ u).Nonempty → (M \ u).Finite := by
  have hinf : (univ : Set A).Infinite := by
    rw [infinite_univ_iff]
    exact hA.to_subtype
  obtain ⟨m, hm, hmin⟩ := (wellFounded_lt (α := Closeds A)).has_min
    {c | (c : Set A).Infinite} ⟨⊤, hinf⟩
  refine ⟨Subtype.val '' (m : Set A), by simp, hm.image Subtype.val_injective.injOn, ?_⟩
  rintro u hu ⟨_, ⟨a, ham, rfl⟩, hau⟩
  let c : Closeds A := ⟨(m : Set A) ∩ (Subtype.val ⁻¹' u)ᶜ,
    m.isClosed.inter (hu.preimage continuous_subtypeVal).isClosed_compl⟩
  have hc : ¬ (c : Set A).Infinite := by
    intro hci
    refine hmin c hci (lt_of_le_of_ne (fun x hx ↦ hx.1) fun h ↦ ?_)
    have : a ∈ (c : Set A) := h ▸ ham
    exact this.2 hau
  have heq : Subtype.val '' (m : Set A) \ u = Subtype.val '' (c : Set A) := by
    ext x
    constructor
    · rintro ⟨⟨y, hy, rfl⟩, hyu⟩
      exact ⟨y, ⟨hy, hyu⟩, rfl⟩
    · rintro ⟨y, ⟨hy, hyu⟩, rfl⟩
      exact ⟨⟨y, hy, rfl⟩, hyu⟩
  rw [heq]
  exact (Set.not_infinite.1 hc).image _

/-- An infinite set on which every open set meeting it is cofinite is preconnected. -/
theorem isPreconnected_of_cofinite {M : Set X} (hM : M.Infinite)
    (h : ∀ u : Set X, IsOpen u → (M ∩ u).Nonempty → (M \ u).Finite) : IsPreconnected M := by
  intro u v hu hv _ hMu hMv
  have hfin : ((M \ u) ∪ (M \ v)).Finite := (h u hu hMu).union (h v hv hMv)
  obtain ⟨x, hxM, hx⟩ := (hM.sdiff hfin).nonempty
  refine ⟨x, hxM, ?_, ?_⟩
  · by_contra hxu
    exact hx (Or.inl ⟨hxM, hxu⟩)
  · by_contra hxv
    exact hx (Or.inr ⟨hxM, hxv⟩)

/-- On an infinite set on which every open set meeting it is cofinite, an injective sequence
converges to every point of the set. -/
theorem tendsto_of_cofinite {M : Set X}
    (h : ∀ u : Set X, IsOpen u → (M ∩ u).Nonempty → (M \ u).Finite) {e : ℕ → X}
    (he : Function.Injective e) (heM : ∀ n, e n ∈ M) {x : X} (hx : x ∈ M) :
    Tendsto e atTop (𝓝 x) := by
  rw [← Nat.cofinite_eq_atTop]
  refine (nhds_basis_opens x).tendsto_right_iff.2 fun u ⟨hxu, hu⟩ ↦ ?_
  have hfin := (h u hu ⟨x, hx, hxu⟩).preimage he.injOn
  refine hfin.subset fun n hn ↦ ⟨heM n, hn⟩

end TopologyByExample.InfiniteNoetherianSubset

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.LindelofSequentialSubcover
section _Consolidated_005

/-!
# Open covers of Lindelöf spaces as sequences of singleton families

In a Lindelöf space every open cover `𝒰` has a countable subcover; enumerating it, we obtain a
sequence `𝒱 : ℕ → Set (Set X)` of subfamilies of `𝒰`, each with at most one member, whose
union covers `X`. Such a sequence is simultaneously `σ`-disjoint, `σ`-discrete, and has every
level finite, so it witnesses at once the weak covering properties defined by `σ`-indexed
refinements (screenability, weak `θ`-refinability, ...).

## Main results

* `TopologyByExample.LindelofSpace.exists_seq_subsingleton_subcover`: the sequence above.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.LindelofSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a Lindelöf space, every open cover `𝒰` is covered by a sequence of subfamilies of `𝒰`,
each having at most one member. -/
theorem exists_seq_subsingleton_subcover [LindelofSpace X] (𝒰 : Set (Set X))
    (h𝒰o : ∀ U ∈ 𝒰, IsOpen U) (h𝒰 : ⋃₀ 𝒰 = univ) :
    ∃ 𝒱 : ℕ → Set (Set X), (∀ n, 𝒱 n ⊆ 𝒰 ∧ (𝒱 n).Subsingleton) ∧ ⋃ n, ⋃₀ 𝒱 n = univ := by
  obtain ⟨𝒲, h𝒲𝒰, h𝒲c, h𝒲⟩ := isLindelof_univ.elim_countable_subcover_image
    (b := 𝒰) (c := id) h𝒰o (by simpa [← sUnion_eq_biUnion] using h𝒰.ge)
  let := h𝒲c.toEncodable
  refine ⟨fun n => {U | ∃ h : U ∈ 𝒲, Encodable.encode (⟨U, h⟩ : 𝒲) = n}, fun n => ⟨?_, ?_⟩, ?_⟩
  · rintro U ⟨hU, -⟩
    exact h𝒲𝒰 hU
  · rintro U ⟨hU, rfl⟩ V ⟨hV, hUV⟩
    exact congrArg Subtype.val (Encodable.encode_injective hUV).symm
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp (h𝒲 (mem_univ x))
    exact mem_iUnion.mpr ⟨Encodable.encode (⟨U, hU⟩ : 𝒲), U, ⟨hU, rfl⟩, hxU⟩

end TopologyByExample.LindelofSpace

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.SecondCountable
section _Consolidated_006

/-!
# Second countability of a topology generated by two topologies

## Main statements

* `TopologyByExample.secondCountableTopology_inf`: if two topologies on the same type are second
  countable, then so is the topology generated by the union of their open sets.

## Tags

second countable, infimum of topologies

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample

/-- If two topologies on the same type are second countable, then so is their infimum (the
topology generated by the union of their open sets). -/
theorem secondCountableTopology_inf {α : Type*} {t₁ t₂ : TopologicalSpace α}
    (h₁ : @SecondCountableTopology α t₁) (h₂ : @SecondCountableTopology α t₂) :
    @SecondCountableTopology α (t₁ ⊓ t₂) := by
  rw [inf_eq_iInf]
  exact secondCountableTopology_iInf fun b ↦ by cases b <;> assumption

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Wip.KanHomotopyGroup
section _Consolidated_007

/-!
# Homotopy groups of Kan complexes

For a Kan complex `X`, a vertex `x` and `n : ℕ`, the relation `SSet.PtSimplex.RelStruct`
on `X.PtSimplex (n + 1) x` is an equivalence relation which does not depend on the index
(`SSet.PtSimplex.RelStruct.symm`, `SSet.PtSimplex.RelStruct.trans`,
`SSet.PtSimplex.RelStruct.relStruct₀`, `SSet.PtSimplex.RelStruct₀.relStruct`). The quotient
`TopologyByExample.KanHomotopy.π n X x` is the `n`-th homotopy group; for each index
`i : Fin (n + 1)` the multiplication given by `SSet.PtSimplex.MulStruct` at index `i` makes
`π (n + 1) X x` a group (`TopologyByExample.KanHomotopy.π.group'`), and the instance uses
`i = Fin.last n`.

## Provenance

The contents of this file are adapted from Joël Riou's Mathlib pull request
"homotopy groups of Kan complexes" (leanprover-community/mathlib4 #42435, branch
`sset-homotopy-group`, files `KanComplex/PtSimplexEquiv.lean` and
`KanComplex/HomotopyGroup.lean`, Apache-2.0), which is not part of our Mathlib pin. Changes:
the homotopy group is the quotient of `X.PtSimplex n x` by the relation
`SSet.PtSimplex.RelStruct₀` (generated equivalence relation) instead of the quotient by
homotopies `Δ[n] ⊗ Δ[1] ⟶ X`, so the material on such homotopies (which needs files that are
not in our pin) is omitted; the dimension-zero cases of symmetry and transitivity are omitted;
names live in the namespace `TopologyByExample.KanHomotopy`.

The adaptation was made by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial

namespace SSet.PtSimplex

variable {X : SSet.{u}} {n : ℕ} {x : X _⦋0⦌}

namespace RelStruct

open MulStruct

variable [KanComplex X]

/-- The symmetry of `RelStruct` (in positive dimension). -/
noncomputable def symm {p q : X.PtSimplex (n + 1) x} {i : Fin (n + 2)}
    (h : RelStruct p q i) : RelStruct q p i := by
  apply Nonempty.some
  obtain rfl | ⟨i, rfl⟩ := i.eq_zero_or_eq_succ
  · exact ⟨relStructCastSuccEquivMulStruct.symm
      (oneMulEqSymm ((relStructCastSuccEquivMulStruct (i := 0) h)))⟩
  · exact ⟨relStructSuccEquivMulStruct.symm
      (mulOneEqSymm (relStructSuccEquivMulStruct h))⟩

/-- The transitivity of `RelStruct` (in positive dimension). -/
noncomputable def trans {p q r : X.PtSimplex (n + 1) x} {i : Fin (n + 2)}
    (h : RelStruct p q i) (h' : RelStruct q r i) : RelStruct p r i := by
  apply Nonempty.some
  obtain rfl | ⟨i, rfl⟩ := i.eq_zero_or_eq_succ
  · exact ⟨relStructCastSuccEquivMulStruct.symm
      (oneMulEqTrans
      ((relStructCastSuccEquivMulStruct (i := 0) h))
      ((relStructCastSuccEquivMulStruct (i := 0) h')))⟩
  · exact ⟨relStructSuccEquivMulStruct.symm
      (mulOneEqTrans (relStructSuccEquivMulStruct h')
      (relStructSuccEquivMulStruct h))⟩

/-- A `RelStruct p q i.succ` structure deduced from a `RelStruct p q i.castSucc` structure. -/
noncomputable def succ {p q : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : RelStruct p q i.castSucc) : RelStruct p q i.succ :=
  relStructSuccEquivMulStruct.symm
    (mulOneEqOfOneMulEq (relStructCastSuccEquivMulStruct h.symm))

/-- A `RelStruct p q i.castSucc` structure deduced from a `RelStruct p q i.succ` structure. -/
noncomputable def ofSucc {p q : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : RelStruct p q i.succ) : RelStruct p q i.castSucc :=
  relStructCastSuccEquivMulStruct.symm
    ((oneMulEqOfMulOneEq (relStructSuccEquivMulStruct h.symm)))

/-- A `RelStruct₀ p q` structure deduced from a `RelStruct p q i` structure. -/
noncomputable def relStruct₀ {p q : X.PtSimplex (n + 1) x} {i : Fin (n + 2)}
    (h : RelStruct p q i) : RelStruct₀ p q := by
  induction i using Fin.induction with
  | zero => exact h
  | succ i hi => exact hi h.ofSucc

end RelStruct

namespace RelStruct₀

variable [KanComplex X]

/-- A `RelStruct p q i` structure deduced from a `RelStruct₀ p q` structure. -/
noncomputable def relStruct {p q : X.PtSimplex (n + 1) x}
    (h : RelStruct₀ p q) (i : Fin (n + 2)) : RelStruct p q i := by
  induction i using Fin.induction with
  | zero => exact h
  | succ i hi => exact hi.succ

end RelStruct₀

/-- Up to `RelStruct₀`, the product given by `MulStruct` is well defined. -/
noncomputable def MulStruct.unique
    [KanComplex X] {p₀₁ p₁₂ p₀₂ p₀₁' p₁₂' p₀₂' : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : MulStruct p₀₁ p₁₂ p₀₂ i)
    (h' : MulStruct p₀₁' p₁₂' p₀₂' i)
    (h₀₁ : RelStruct₀ p₀₁ p₀₁') (h₁₂ : RelStruct₀ p₁₂ p₁₂') :
    RelStruct₀ p₀₂ p₀₂' :=
  RelStruct.relStruct₀
    (relStructSuccEquivMulStruct.symm
      (MulStruct.assoc h' (relStructSuccEquivMulStruct (h₁₂.relStruct i.succ))
        (MulStruct.assoc (relStructSuccEquivMulStruct
          (RelStruct₀.relStruct (RelStruct.symm h₀₁) i.succ)) (MulStruct.oneMul p₁₂ i) h)))

/-- From a `MulStruct p₀₁ p₁₂ p₀₂ i` structure for a Kan complex, one may obtain
a `MulStruct p₀₁ p₁₂ p₀₂' i` structure when `p₀₂` and `p₀₂'` are related. -/
noncomputable def MulStruct.unique'
    [KanComplex X] {p₀₁ p₁₂ p₀₂ p₀₂' : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : MulStruct p₀₁ p₁₂ p₀₂ i) (h₀₂ : RelStruct₀ p₀₂ p₀₂') :
    MulStruct p₀₁ p₁₂ p₀₂' i :=
  MulStruct.assoc' h (MulStruct.mulOne p₁₂ i)
    (relStructSuccEquivMulStruct (RelStruct₀.relStruct (RelStruct.symm h₀₂) i.succ))

end SSet.PtSimplex

namespace TopologyByExample.KanHomotopy

open SSet

/-- The `n`-th homotopy group of a simplicial set `X` at a vertex `x`: the quotient of the
pointed `n`-simplices by the equivalence relation generated by `SSet.PtSimplex.RelStruct₀`.
(It is a group when `n ≥ 1` and `X` is a Kan complex.) -/
def π (n : ℕ) (X : SSet.{u}) (x : X _⦋0⦌) : Type u :=
  Quot (fun p q : X.PtSimplex n x ↦ Nonempty (p.RelStruct₀ q))

namespace π

variable {n : ℕ} {X : SSet.{u}} {x : X _⦋0⦌}

/-- The class of a pointed simplex. -/
def mk (f : X.PtSimplex n x) : π n X x := Quot.mk _ f

lemma mk_surjective : Function.Surjective (π.mk : _ → π n X x) :=
  Quot.mk_surjective

@[elab_as_elim, cases_eliminator, induction_eliminator]
lemma rec {motive : π n X x → Prop}
    (mk : ∀ (f : X.PtSimplex n x), motive (mk f)) (y : π n X x) : motive y := by
  obtain ⟨f, rfl⟩ := y.mk_surjective
  exact mk f

instance : One (π n X x) where
  one := mk .const

lemma one_eq : (1 : π n X x) = mk .const := rfl

variable [KanComplex X]

lemma mk_eq_mk_iff {p q : X.PtSimplex (n + 1) x} :
    mk p = mk q ↔ Nonempty (p.RelStruct₀ q) := by
  refine Quot.eq.trans ⟨fun r ↦ ?_, fun h ↦ Relation.EqvGen.rel _ _ h⟩
  induction r with
  | rel p q h => exact h
  | refl p => exact ⟨.refl _ _⟩
  | symm _ _ _ h => exact ⟨h.some.symm⟩
  | trans _ _ _ _ _ h₁ h₂ => exact ⟨h₁.some.trans h₂.some⟩

lemma mk_eq_mk_iff' {p q : X.PtSimplex (n + 1) x} (i : Fin (n + 2)) :
    mk p = mk q ↔ Nonempty (p.RelStruct q i) :=
  mk_eq_mk_iff.trans ⟨fun ⟨h⟩ ↦ ⟨h.relStruct i⟩, fun ⟨h⟩ ↦ ⟨h.relStruct₀⟩⟩

lemma mk_eq_one_iff (p : X.PtSimplex (n + 1) x) :
    mk p = 1 ↔ Nonempty (p.RelStruct₀ .const) :=
  mk_eq_mk_iff

namespace group

/-- Auxiliary definition for `group.mul`. -/
noncomputable def mul' (p q : X.PtSimplex (n + 1) x) (i : Fin (n + 1)) :
    X.PtSimplex (n + 1) x :=
  (PtSimplex.MulStruct.nonempty p q i).choose

/-- The chosen `MulStruct` structure for `mul'`. -/
noncomputable def mulStruct (p q : X.PtSimplex (n + 1) x) (i : Fin (n + 1)) :
    PtSimplex.MulStruct p q (mul' p q i) i :=
  (PtSimplex.MulStruct.nonempty p q i).choose_spec.some

/-- The multiplication on `π (n + 1) X x`, which depends a priori on `i : Fin (n + 1)`. -/
noncomputable def mul (i : Fin (n + 1)) (g₁ g₂ : π (n + 1) X x) : π (n + 1) X x := by
  refine Quot.lift₂ (fun p q ↦ mk (mul' p q i)) ?_ ?_ g₁ g₂
  · rintro p q q' ⟨h⟩
    rw [mk_eq_mk_iff]
    exact ⟨PtSimplex.MulStruct.unique (mulStruct p q i) (mulStruct p q' i)
      (.refl p 0) h⟩
  · rintro p p' q ⟨h⟩
    rw [mk_eq_mk_iff]
    exact ⟨PtSimplex.MulStruct.unique (mulStruct p q i) (mulStruct p' q i)
      h (.refl q 0)⟩

lemma mul_eq_of_mulStruct {g₁ g₂ g₁₂ : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : PtSimplex.MulStruct g₁ g₂ g₁₂ i) : mul i (mk g₁) (mk g₂) = mk g₁₂ := by
  change mk _ = mk _
  rw [mk_eq_mk_iff]
  exact ⟨PtSimplex.MulStruct.unique (mulStruct g₁ g₂ i) h (.refl g₁ 0) (.refl g₂ 0)⟩

lemma mul_mk_eq_iff {g₁ g₂ g₁₂ : X.PtSimplex (n + 1) x} {i : Fin (n + 1)} :
    mul i (mk g₁) (mk g₂) = mk g₁₂ ↔
      Nonempty (PtSimplex.MulStruct g₁ g₂ g₁₂ i) := by
  constructor
  · intro h
    change mk _ = mk _ at h
    rw [mk_eq_mk_iff] at h
    exact ⟨PtSimplex.MulStruct.unique' (mulStruct g₁ g₂ i) h.some⟩
  · rintro ⟨h⟩
    exact mul_eq_of_mulStruct h

lemma mul_assoc (i : Fin (n + 1)) (g₁ g₂ g₃ : π (n + 1) X x) :
    mul i (mul i g₁ g₂) g₃ = mul i g₁ (mul i g₂ g₃) := by
  induction g₁ with | mk p₁
  induction g₂ with | mk p₂
  induction g₃ with | mk p₃
  exact mul_eq_of_mulStruct
    (PtSimplex.MulStruct.assoc (mulStruct p₁ p₂ i) (mulStruct p₂ p₃ i)
      (mulStruct p₁ (mul' p₂ p₃ i) i))

lemma one_mul (i : Fin (n + 1)) (g : π (n + 1) X x) :
    mul i 1 g = g := by
  obtain ⟨p, rfl⟩ := g.mk_surjective
  exact mul_eq_of_mulStruct (PtSimplex.MulStruct.oneMul p i)

lemma mul_one (i : Fin (n + 1)) (g : π (n + 1) X x) :
    mul i g 1 = g := by
  obtain ⟨p, rfl⟩ := g.mk_surjective
  exact mul_eq_of_mulStruct (PtSimplex.MulStruct.mulOne p i)

lemma exists_left_inverse (i : Fin (n + 1)) (f : π (n + 1) X x) :
    ∃ g, mul i g f = 1 := by
  induction f with | mk p
  obtain ⟨q, ⟨h⟩⟩ := PtSimplex.MulStruct.exists_left_inverse p i
  exact ⟨_, mul_eq_of_mulStruct h⟩

/-- A choice of left inverse. -/
noncomputable def inv (i : Fin (n + 1)) (f : π (n + 1) X x) : π (n + 1) X x :=
  (exists_left_inverse i f).choose

lemma inv_mul (i : Fin (n + 1)) (f : π (n + 1) X x) :
    mul i (inv i f) f = 1 := (exists_left_inverse i f).choose_spec

end group

variable (x) in
/-- The group structure on `π (n + 1) X x` given by the products at the index
`i : Fin (n + 1)`. -/
@[implicit_reducible]
noncomputable def group' (i : Fin (n + 1)) : Group (π (n + 1) X x) where
  mul := group.mul i
  mul_assoc := group.mul_assoc i
  one_mul := group.one_mul i
  mul_one := group.mul_one i
  inv := group.inv i
  inv_mul_cancel _ := group.inv_mul _ _

lemma mul_eq_of_mulStruct' {g₁ g₂ g₁₂ : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : PtSimplex.MulStruct g₁ g₂ g₁₂ i) :
    letI := group' x i
    π.mk g₁ * π.mk g₂ = π.mk g₁₂ :=
  group.mul_eq_of_mulStruct h

noncomputable instance group : Group (π (n + 1) X x) := group' x (Fin.last n)

lemma mul_mk_eq_iff {g₁ g₂ g₁₂ : X.PtSimplex (n + 1) x} :
    mk g₁ * mk g₂ = mk g₁₂ ↔
      Nonempty (PtSimplex.MulStruct g₁ g₂ g₁₂ (Fin.last _)) :=
  group.mul_mk_eq_iff

lemma mul_eq_of_mulStruct {g₁ g₂ g₁₂ : X.PtSimplex (n + 1) x}
    (h : PtSimplex.MulStruct g₁ g₂ g₁₂ (Fin.last _)) :
    π.mk g₁ * π.mk g₂ = π.mk g₁₂ :=
  group.mul_eq_of_mulStruct h

end π

end TopologyByExample.KanHomotopy

end
end _Consolidated_007

-- Source: TopologyByExample.Wip.KanHomotopyHorn
section _Consolidated_008

/-!
# Simplices with pointed faces, and horn filling

Let `X` be a simplicial set with a vertex `x`. An `(n + 2)`-simplex of `X` all of whose
faces are pointed `(n + 1)`-simplices (constant on the boundary with value `x`) is recorded as a
`TopologyByExample.KanHomotopy.Adm`, with its faces indexed by natural numbers (the faces of
index greater than `n + 2` are junk). Relations `SSet.PtSimplex.RelStruct` and
`SSet.PtSimplex.MulStruct` are such simplices with prescribed faces.

In a Kan complex, a family of such simplices indexed by all but one of the faces of an
`(n + 3)`-simplex, with matching faces, has a filler, and the missing face is again a
`TopologyByExample.KanHomotopy.Adm` whose faces are read off from the family
(`TopologyByExample.KanHomotopy.Adm.fill`). Every computation with horns in the homotopy theory
of Kan complexes that we need reduces, through this lemma, to an equality of natural-number
indices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}} {n : ℕ} {x : X _⦋0⦌}

variable (X n x) in
/-- An `(n + 2)`-simplex of `X` whose faces are pointed `(n + 1)`-simplices, with the faces
indexed by natural numbers (those of index greater than `n + 2` carry no information). -/
structure Adm where
  /-- The simplex. -/
  map : Δ[n + 2] ⟶ X
  /-- The faces. -/
  face : ℕ → X.PtSimplex (n + 1) x
  δ_map (j : Fin (n + 3)) : stdSimplex.δ j ≫ map = (face j).map

namespace Adm

/-- The simplex associated with a `RelStruct` structure. -/
def ofRelStruct {f g : X.PtSimplex (n + 1) x} {i : Fin (n + 2)} (r : f.RelStruct g i) :
    Adm X n x where
  map := r.map
  face k := if k = i then f else if k = i + 1 then g else .const
  δ_map j := by
    by_cases h₁ : (j : ℕ) = i
    · obtain rfl : j = i.castSucc := Fin.ext h₁
      rw [r.δ_castSucc_map]
      simp
    by_cases h₂ : (j : ℕ) = i + 1
    · obtain rfl : j = i.succ := Fin.ext h₂
      rw [r.δ_succ_map]
      congr 1
      split_ifs
      simp_all
    simp only [h₁, h₂, ↓reduceIte, RelativeMorphism.const_map]
    rcases Nat.lt_or_gt_of_ne h₁ with h | h
    · exact r.δ_map_of_lt j (Fin.lt_def.2 h)
    · exact r.δ_map_of_gt j (Fin.lt_def.2 (by simp; omega))

/-- The simplex associated with a `MulStruct` structure. -/
def ofMulStruct {f g fg : X.PtSimplex (n + 1) x} {i : Fin (n + 1)} (r : f.MulStruct g fg i) :
    Adm X n x where
  map := r.map
  face k := if k = i then g else if k = i + 1 then fg else if k = i + 2 then f else .const
  δ_map j := by
    by_cases h₁ : (j : ℕ) = i
    · obtain rfl : j = i.castSucc.castSucc := Fin.ext h₁
      rw [r.δ_castSucc_castSucc_map]
      simp
    by_cases h₂ : (j : ℕ) = i + 1
    · obtain rfl : j = i.castSucc.succ := Fin.ext h₂
      rw [r.δ_succ_castSucc_map]
      congr 1
      split_ifs
      simp_all
    by_cases h₃ : (j : ℕ) = i + 2
    · obtain rfl : j = i.succ.succ := Fin.ext h₃
      rw [r.δ_succ_succ_map]
      congr 1
      split_ifs
      simp_all
    simp only [h₁, h₂, h₃, ↓reduceIte, RelativeMorphism.const_map]
    rcases Nat.lt_or_gt_of_ne h₁ with h | h
    · exact r.δ_map_of_lt j (Fin.lt_def.2 h)
    · exact r.δ_map_of_gt j (Fin.lt_def.2 (by simp; omega))

/-- The degenerate simplex `s_i f`. -/
def deg (i : Fin (n + 2)) (f : X.PtSimplex (n + 1) x) : Adm X n x :=
  ofRelStruct (.refl f i)

/-- The constant simplex. -/
def const : Adm X n x :=
  ofRelStruct (.refl (.const : X.PtSimplex (n + 1) x) 0)

lemma deg_face (i : Fin (n + 2)) (f : X.PtSimplex (n + 1) x) (k : ℕ) :
    (deg i f).face k = if k = i then f else if k = i + 1 then f else .const := rfl

lemma ofRelStruct_face {f g : X.PtSimplex (n + 1) x} {i : Fin (n + 2)} (r : f.RelStruct g i)
    (k : ℕ) : (ofRelStruct r).face k = if k = i then f else if k = i + 1 then g else .const :=
  rfl

lemma ofMulStruct_face {f g fg : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (r : f.MulStruct g fg i) (k : ℕ) : (ofMulStruct r).face k =
      if k = i then g else if k = i + 1 then fg else if k = i + 2 then f else .const :=
  rfl

lemma const_face (k : ℕ) : (const : Adm X n x).face k = .const := by
  simp [const, ofRelStruct]

/-- The same simplex, with its faces given by a prescribed function. -/
def withFaces (w : Adm X n x) (p : ℕ → X.PtSimplex (n + 1) x)
    (h : ∀ k : ℕ, k ≤ n + 2 → w.face k = p k) : Adm X n x where
  map := w.map
  face := p
  δ_map j := by rw [w.δ_map, h j (by omega)]

@[simp]
lemma withFaces_face (w : Adm X n x) (p : ℕ → X.PtSimplex (n + 1) x) (h) :
    (w.withFaces p h).face = p := rfl

/-- A `RelStruct` structure read off from a simplex whose faces have the right shape. -/
def toRelStruct (w : Adm X n x) (i : Fin (n + 2)) {f g : X.PtSimplex (n + 1) x}
    (hf : w.face i = f) (hg : w.face (i + 1) = g)
    (h : ∀ k : ℕ, k ≤ n + 2 → k ≠ i → k ≠ i + 1 → w.face k = .const) :
    f.RelStruct g i where
  map := w.map
  δ_castSucc_map := by rw [w.δ_map]; simp [hf]
  δ_succ_map := by rw [w.δ_map]; simp [hg]
  δ_map_of_lt j hj := by
    rw [w.δ_map, h j (by omega) (by simp [Fin.lt_def] at hj; omega)
      (by simp [Fin.lt_def] at hj; omega)]
    rfl
  δ_map_of_gt j hj := by
    rw [w.δ_map, h j (by omega) (by simp [Fin.lt_def] at hj; omega)
      (by simp [Fin.lt_def] at hj; omega)]
    rfl

/-- A `MulStruct` structure read off from a simplex whose faces have the right shape. -/
def toMulStruct (w : Adm X n x) (i : Fin (n + 1)) {f g fg : X.PtSimplex (n + 1) x}
    (hg : w.face i = g) (hfg : w.face (i + 1) = fg) (hf : w.face (i + 2) = f)
    (h : ∀ k : ℕ, k ≤ n + 2 → k ≠ i → k ≠ i + 1 → k ≠ i + 2 → w.face k = .const) :
    f.MulStruct g fg i where
  map := w.map
  δ_castSucc_castSucc_map := by rw [w.δ_map]; simp [hg]
  δ_succ_castSucc_map := by rw [w.δ_map]; simp [hfg]
  δ_succ_succ_map := by rw [w.δ_map]; simp [hf]
  δ_map_of_lt j hj := by
    simp only [Fin.lt_def, Fin.val_castSucc] at hj
    rw [w.δ_map, h j (by omega) (by omega) (by omega) (by omega)]
    rfl
  δ_map_of_gt j hj := by
    simp only [Fin.lt_def, Fin.val_succ] at hj
    rw [w.δ_map, h j (by omega) (by omega) (by omega) (by omega)]
    rfl

/-- Filling a horn of simplices with pointed faces. Given simplices `v q` for the faces
`q ≠ c` of an `(n + 3)`-simplex, with matching faces, the missing face of a filler. -/
noncomputable def fill [KanComplex X] (c : Fin (n + 4)) (v : ℕ → Adm X n x)
    (hv : ∀ i j : ℕ, i < j → j ≤ n + 3 → i ≠ c → j ≠ c →
      (v j).face i = (v i).face (j - 1)) : Adm X n x := by
  let α (j : Fin (n + 4)) (_ : j ≠ c) : Δ[n + 2] ⟶ X := (v j).map
  have hα : horn.IsCompatible α := by
    rw [horn.isCompatible_iff]
    intro j k hj hk hjk
    simp only [α, Adm.δ_map]
    congr 1
    have := hv j k hjk (by omega) (fun h ↦ hj (Fin.ext h)) (fun h ↦ hk (Fin.ext h))
    simp only [Fin.val_pred, Fin.coe_castPred]
    rw [this]
  exact
    { map := stdSimplex.δ c ≫ hα.liftOfKanComplex
      face i := if i < c then (v i).face (c - 1) else (v (i + 1)).face c
      δ_map j := by
        by_cases hjc : (j : ℕ) < c
        · obtain ⟨c, rfl⟩ := Fin.eq_succ_of_ne_zero (Fin.ne_zero_of_lt (a := j.castSucc)
            (Fin.lt_def.2 (by simpa using hjc)))
          have hjc' : j ≤ c := by rw [Fin.le_def]; simp only [Fin.val_succ] at hjc; omega
          rw [← Category.assoc, stdSimplex.δ_comp_δ hjc', Category.assoc,
            hα.δ_liftOfKanComplex _ (fun h ↦ by simp [Fin.ext_iff] at h hjc; omega)]
          simp only [α, Adm.δ_map, hjc, ↓reduceIte]
          simp
        · have hc : (c : ℕ) < n + 3 := by omega
          obtain ⟨c, rfl⟩ := Fin.eq_castSucc_of_ne_last (Fin.ne_of_lt (Fin.lt_def.2 hc))
          have hjc' : c ≤ j := by rw [Fin.le_def]; simp only [Fin.val_castSucc] at hjc; omega
          rw [← Category.assoc, ← stdSimplex.δ_comp_δ hjc', Category.assoc,
            hα.δ_liftOfKanComplex _ (fun h ↦ by simp [Fin.ext_iff] at h; omega)]
          simp only [α, Adm.δ_map, hjc, ↓reduceIte]
          simp }

lemma fill_face [KanComplex X] (c : Fin (n + 4)) (v : ℕ → Adm X n x) (hv) (i : ℕ) :
    (fill c v hv).face i = if i < c then (v i).face (c - 1) else (v (i + 1)).face c := rfl

/-- In a Kan complex, a simplex with pointed faces may be found with any prescribed pointed
faces except one. -/
lemma exists_of_faces [KanComplex X] (c : Fin (n + 3)) (p : ℕ → X.PtSimplex (n + 1) x) :
    ∃ w : Adm X n x, ∀ k : ℕ, k ≤ n + 2 → k ≠ c → w.face k = p k := by
  let α (j : Fin (n + 3)) (_ : j ≠ c) : Δ[n + 1] ⟶ X := (p j).map
  have hα : horn.IsCompatible α := by
    rw [horn.isCompatible_iff]
    intro j k hj hk hjk
    simp [α]
  have hδ (j : Fin (n + 2)) : stdSimplex.δ j ≫ stdSimplex.δ c ≫ hα.liftOfKanComplex =
      SSet.const x := by
    by_cases hjc : (j : ℕ) < c
    · obtain ⟨c, rfl⟩ := Fin.eq_succ_of_ne_zero (Fin.ne_zero_of_lt (a := j.castSucc)
        (Fin.lt_def.2 (by simpa using hjc)))
      have hjc' : j ≤ c := by rw [Fin.le_def]; simp only [Fin.val_succ] at hjc; omega
      rw [← Category.assoc, stdSimplex.δ_comp_δ hjc', Category.assoc,
        hα.δ_liftOfKanComplex _ (fun h ↦ by simp [Fin.ext_iff] at h hjc; omega)]
      simp [α]
    · have hc : (c : ℕ) < n + 2 := by omega
      obtain ⟨c, rfl⟩ := Fin.eq_castSucc_of_ne_last (Fin.ne_of_lt (Fin.lt_def.2 hc))
      have hjc' : c ≤ j := by rw [Fin.le_def]; simp only [Fin.val_castSucc] at hjc; omega
      rw [← Category.assoc, ← stdSimplex.δ_comp_δ hjc', Category.assoc,
        hα.δ_liftOfKanComplex _ (fun h ↦ by simp [Fin.ext_iff] at h; omega)]
      simp [α]
  let q : X.PtSimplex (n + 1) x := .mk (stdSimplex.δ c ≫ hα.liftOfKanComplex) (by
    ext j : 1
    simp only [boundary.ι_ι_assoc, Subcomplex.ofSimplex_ι, comp_const]
    exact hδ j)
  refine ⟨{ map := hα.liftOfKanComplex
            face k := if k = c then q else p k
            δ_map j := ?_ }, fun k _ hkc ↦ by simp [hkc]⟩
  by_cases hj : j = c
  · subst hj
    simp [q]
  · rw [hα.δ_liftOfKanComplex _ hj]
    simp [α, Fin.val_eq_val, hj]

end Adm

end TopologyByExample.KanHomotopy

end
end _Consolidated_008

-- Source: TopologyByExample.Wip.KanHomotopyFaces
section _Consolidated_009

/-!
# Faces indexed by natural numbers, and horn filling for simplices

For a simplicial set `X`, `TopologyByExample.KanHomotopy.fc i s` is the `i`-th face of a
simplex `s : X _⦋d + 1⦌`, with the index a natural number (indices beyond the last one give the
last face). With this convention the first simplicial identity reads
`fc i (fc j s) = fc (j - 1) (fc i s)` for `i < j` (`TopologyByExample.KanHomotopy.fc_fc`), and
the horn-filling property of a Kan complex is stated for families of simplices indexed by
natural numbers (`TopologyByExample.KanHomotopy.exists_fill`). Combinatorial constructions with
horns then reduce to rewriting with conditional identities whose side conditions are
inequalities between natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}}

/-- The `i`-th face of a simplex, with a natural-number index (truncated to the last face). -/
def fc {d : ℕ} (i : ℕ) (s : X _⦋d + 1⦌) : X _⦋d⦌ :=
  X.δ ⟨min i (d + 1), by omega⟩ s

lemma fc_eq {d : ℕ} (i : Fin (d + 2)) (s : X _⦋d + 1⦌) : fc (i : ℕ) s = X.δ i s := by
  have : (⟨min (i : ℕ) (d + 1), by omega⟩ : Fin (d + 2)) = i := Fin.ext (by simp; omega)
  simp only [fc, this]

/-- The first simplicial identity, with natural-number indices. -/
lemma fc_fc {d : ℕ} (s : X _⦋d + 1 + 1⦌) {i j : ℕ} (hij : i < j) (hj : j ≤ d + 2) :
    fc i (fc j s) = fc (j - 1) (fc i s) := by
  obtain ⟨j, rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
  have h₀ := SimplicialObject.δ_comp_δ X (n := d) (i := ⟨i, by omega⟩)
    (j := ⟨j, by omega⟩) (Fin.le_def.2 (by simp; omega))
  have h := congrArg (fun (f : X _⦋d + 1 + 1⦌ ⟶ X _⦋d⦌) ↦ f s) h₀
  simp only [types_comp_apply] at h
  rw [← fc_eq, ← fc_eq, ← fc_eq, ← fc_eq] at h
  simpa using h

/-- The `j`-th degeneracy of a simplex, with a natural-number index (truncated to the last
one). -/
def dg {d : ℕ} (j : ℕ) (s : X _⦋d⦌) : X _⦋d + 1⦌ :=
  X.σ ⟨min j d, by omega⟩ s

lemma dg_eq {d : ℕ} (j : Fin (d + 1)) (s : X _⦋d⦌) : dg (j : ℕ) s = X.σ j s := by
  have : (⟨min (j : ℕ) d, by omega⟩ : Fin (d + 1)) = j := Fin.ext (by simp; omega)
  simp only [dg, this]

lemma fc_dg_self {d : ℕ} (s : X _⦋d⦌) {j : ℕ} (hj : j ≤ d) : fc j (dg j s) = s := by
  have h₀ := SimplicialObject.δ_comp_σ_self X (n := d) (i := ⟨j, by omega⟩)
  have h := congrArg (fun (f : X _⦋d⦌ ⟶ X _⦋d⦌) ↦ f s) h₀
  simp only [types_comp_apply, types_id_apply] at h
  rw [← fc_eq, ← dg_eq] at h
  simpa using h

lemma fc_dg_succ {d : ℕ} (s : X _⦋d⦌) {j : ℕ} (hj : j ≤ d) : fc (j + 1) (dg j s) = s := by
  have h₀ := SimplicialObject.δ_comp_σ_succ X (n := d) (i := ⟨j, by omega⟩)
  have h := congrArg (fun (f : X _⦋d⦌ ⟶ X _⦋d⦌) ↦ f s) h₀
  simp only [types_comp_apply, types_id_apply] at h
  rw [← fc_eq, ← dg_eq] at h
  simpa using h

lemma fc_dg_of_lt {d : ℕ} (s : X _⦋d + 1⦌) {i j : ℕ} (hij : i < j) (hj : j ≤ d + 1) :
    fc i (dg j s) = dg (j - 1) (fc i s) := by
  obtain ⟨j, rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
  have h₀ := SimplicialObject.δ_comp_σ_of_le X (n := d) (i := ⟨i, by omega⟩)
    (j := ⟨j, by omega⟩) (Fin.le_def.2 (by simp; omega))
  have h := congrArg (fun (f : X _⦋d + 1⦌ ⟶ X _⦋d + 1⦌) ↦ f s) h₀
  simp only [types_comp_apply] at h
  rw [← fc_eq, ← fc_eq, ← dg_eq, ← dg_eq] at h
  simpa using h

lemma fc_dg_of_gt {d : ℕ} (s : X _⦋d + 1⦌) {i j : ℕ} (hij : j + 1 < i) (hi : i ≤ d + 2) :
    fc i (dg j s) = dg j (fc (i - 1) s) := by
  obtain ⟨i, rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
  have h₀ := SimplicialObject.δ_comp_σ_of_gt X (n := d) (i := ⟨i, by omega⟩)
    (j := ⟨j, by omega⟩) (Fin.lt_def.2 (by simp; omega))
  have h := congrArg (fun (f : X _⦋d + 1⦌ ⟶ X _⦋d + 1⦌) ↦ f s) h₀
  simp only [types_comp_apply] at h
  rw [← fc_eq, ← fc_eq, ← dg_eq, ← dg_eq] at h
  simpa using h

/-- The degenerate simplex at a vertex. -/
def pt (x : X _⦋0⦌) (d : ℕ) : X _⦋d⦌ := yonedaEquiv (SSet.const x : Δ[d] ⟶ X)

@[simp]
lemma fc_pt (x : X _⦋0⦌) {d : ℕ} (i : ℕ) : fc i (pt x (d + 1)) = pt x d := by
  simp only [fc, pt, ← stdSimplex.yonedaEquiv_δ_comp, comp_const]

@[simp]
lemma dg_pt (x : X _⦋0⦌) {d : ℕ} (j : ℕ) : dg j (pt x d) = pt x (d + 1) := by
  simp only [dg, pt, ← stdSimplex.yonedaEquiv_σ_comp, comp_const]

lemma pt_zero (x : X _⦋0⦌) : pt x 0 = x := by
  rw [pt, ← yonedaEquiv_symm_zero, Equiv.apply_symm_apply]

/-- Horn filling in a Kan complex, for families of simplices indexed by natural numbers. -/
lemma exists_fill [KanComplex X] {d : ℕ} (c : ℕ) (hc : c ≤ d + 2) (v : ℕ → X _⦋d + 1⦌)
    (hv : ∀ i j : ℕ, i < j → j ≤ d + 2 → i ≠ c → j ≠ c → fc i (v j) = fc (j - 1) (v i)) :
    ∃ w : X _⦋d + 1 + 1⦌, ∀ i : ℕ, i ≤ d + 2 → i ≠ c → fc i w = v i := by
  let α (j : Fin (d + 3)) (_ : j ≠ ⟨c, by omega⟩) : Δ[d + 1] ⟶ X := yonedaEquiv.symm (v j)
  have hα : horn.IsCompatible α := by
    rw [horn.isCompatible_iff]
    intro j k hj hk hjk
    simp only [α, stdSimplex.δ_comp_yonedaEquiv_symm]
    congr 1
    have := hv j k hjk (by omega) (fun h ↦ hj (Fin.ext h)) (fun h ↦ hk (Fin.ext h))
    rw [← fc_eq, ← fc_eq]
    simpa using this.symm
  refine ⟨yonedaEquiv hα.liftOfKanComplex, fun i hi hic ↦ ?_⟩
  have hne : (⟨i, by omega⟩ : Fin (d + 3)) ≠ ⟨c, by omega⟩ := fun h ↦ hic (by
    have := congrArg Fin.val h; simpa using this)
  rw [show i = ((⟨i, by omega⟩ : Fin (d + 3)) : ℕ) from rfl, fc_eq,
    ← stdSimplex.yonedaEquiv_δ_comp, hα.δ_liftOfKanComplex _ hne]
  simp [α]

end TopologyByExample.KanHomotopy

end
end _Consolidated_009

-- Source: TopologyByExample.Wip.KanHomotopyDeform
section _Consolidated_010

/-!
# Homotopies of simplices, simplex by simplex

A homotopy of an `l`-simplex `τ` of a simplicial set is recorded, following the combinatorial
description of homotopies of simplicial maps, as the `l + 1` nondegenerate `(l + 1)`-simplices
`h 0, …, h l` of a prism: `h 0` starts at `τ` (its face `0`), consecutive ones share a face,
and the other faces are the homotopies of the faces of `τ`
(`TopologyByExample.KanHomotopy.Ext`). In a Kan complex, homotopies of the faces of `τ` extend
to a homotopy of `τ` (`TopologyByExample.KanHomotopy.exists_ext`): this is the homotopy
extension property, proved by filling `l + 1` horns in turn.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}}

/-- The identities satisfied by the first `J + 1` simplices `h 0, …, h J` of a homotopy of
an `(l + 1)`-simplex `τ`, given homotopies `A` of the `l`-simplices. -/
structure Ext {l : ℕ} (A : X _⦋l⦌ → ℕ → X _⦋l + 1⦌) (τ : X _⦋l + 1⦌) (J : ℕ)
    (h : ℕ → X _⦋l + 1 + 1⦌) : Prop where
  g1 : fc 0 (h 0) = τ
  g2 (j : ℕ) : 1 ≤ j → j ≤ J → fc j (h j) = fc j (h (j - 1))
  g3 (i j : ℕ) : i < j → j ≤ J → fc i (h j) = A (fc i τ) (j - 1)
  g4 (i j : ℕ) : j + 1 < i → i ≤ l + 2 → j ≤ J → fc i (h j) = A (fc (i - 1) τ) j

/-- A family of homotopies of all `(l + 1)`-simplices, compatible with the homotopies `A` of
the `l`-simplices. -/
def LevelGood {l : ℕ} (A : X _⦋l⦌ → ℕ → X _⦋l + 1⦌) (B : X _⦋l + 1⦌ → ℕ → X _⦋l + 1 + 1⦌) :
    Prop :=
  ∀ τ, Ext A τ (l + 1) (B τ)

section

variable {l : ℕ} {A' : X _⦋l⦌ → ℕ → X _⦋l + 1⦌} {A : X _⦋l + 1⦌ → ℕ → X _⦋l + 1 + 1⦌}

lemma LevelGood.g1 (hA : LevelGood A' A) (τ : X _⦋l + 1⦌) : fc 0 (A τ 0) = τ := (hA τ).g1

lemma LevelGood.g2 (hA : LevelGood A' A) (τ : X _⦋l + 1⦌) (j : ℕ) (h₁ : 1 ≤ j)
    (h₂ : j ≤ l + 1) : fc j (A τ j) = fc j (A τ (j - 1)) := (hA τ).g2 j h₁ h₂

lemma LevelGood.g3 (hA : LevelGood A' A) (τ : X _⦋l + 1⦌) (i j : ℕ) (h₁ : i < j)
    (h₂ : j ≤ l + 1) : fc i (A τ j) = A' (fc i τ) (j - 1) := (hA τ).g3 i j h₁ h₂

lemma LevelGood.g4 (hA : LevelGood A' A) (τ : X _⦋l + 1⦌) (i j : ℕ) (h₁ : j + 1 < i)
    (h₂ : i ≤ l + 2) : fc i (A τ j) = A' (fc (i - 1) τ) j := (hA τ).g4 i j h₁ h₂ (by omega)

end

/-- One step of the homotopy extension: the simplex `h (J + 1)`. -/
lemma Ext.step [KanComplex X] {l : ℕ} {A' : X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    {A : X _⦋l + 1⦌ → ℕ → X _⦋l + 1 + 1⦌} (hA : LevelGood A' A) {τ : X _⦋l + 1 + 1⦌}
    {J : ℕ} (hJ : J + 1 ≤ l + 2) {h : ℕ → X _⦋l + 1 + 1 + 1⦌} (hh : Ext A τ J h) :
    ∃ h' : ℕ → X _⦋l + 1 + 1 + 1⦌, Ext A τ (J + 1) h' := by
  obtain ⟨w, hw⟩ := exists_fill (d := l + 1) (J + 2) (by omega)
    (fun i ↦ if i < J + 1 then A (fc i τ) J else if i = J + 1 then fc (J + 1) (h J) else
      A (fc (i - 1) τ) (J + 1)) (by
    intro i j hij hj hic hjc
    split_ifs <;> subst_vars <;> (try (exfalso; omega))
    · rw [hA.g3 _ _ _ (by omega) (by omega), hA.g3 _ _ _ (by omega) (by omega),
        fc_fc _ hij (by omega)]
    · rw [Nat.add_sub_cancel, fc_fc _ (by omega) (by omega), Nat.add_sub_cancel]
      rcases Nat.lt_or_ge i J with hiJ | hiJ
      · rw [hh.g3 _ _ hiJ le_rfl]
        obtain ⟨J, rfl⟩ : ∃ J', J = J' + 1 := ⟨J - 1, by omega⟩
        rw [hA.g2 _ _ (by omega) (by omega)]
      · obtain rfl : i = J := by omega
        rcases Nat.eq_zero_or_pos i with rfl | hi
        · rw [hh.g1, hA.g1]
        · obtain ⟨i, rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
          have e := fc_fc (h i) (i := i + 1) (j := i + 1 + 1) (by omega) (by omega)
          simp only [Nat.add_sub_cancel] at e
          rw [hh.g2 _ (by omega) le_rfl, Nat.add_sub_cancel, ← e,
            hh.g4 _ _ (by omega) (by omega) (by omega), hA.g2 _ _ (by omega) (by omega)]
          rfl
    · rw [hA.g3 _ _ _ (by omega) (by omega), hA.g4 _ _ _ (by omega) (by omega),
        fc_fc _ (show i < j - 1 by omega) (by omega), Nat.add_sub_cancel]
    · rw [hA.g2 _ _ (by omega) (by omega), Nat.add_sub_cancel,
        ← fc_fc _ (show J + 1 < j by omega) (by omega), hh.g4 _ _ (by omega) (by omega) le_rfl]
    · rw [hA.g4 _ _ _ (by omega) (by omega), hA.g4 _ _ _ (by omega) (by omega),
        fc_fc _ (show i - 1 < j - 1 by omega) (by omega)])
  refine ⟨fun j ↦ if j = J + 1 then w else h j, ?_, ?_, ?_, ?_⟩
  · simpa using hh.g1
  · intro j h₁ h₂
    rcases Nat.lt_or_ge j (J + 1) with hj | hj
    · simp only [show j ≠ J + 1 by omega, show j - 1 ≠ J + 1 by omega, ↓reduceIte]
      exact hh.g2 j h₁ (by omega)
    · obtain rfl : j = J + 1 := by omega
      simp only [↓reduceIte, Nat.add_sub_cancel]
      rw [hw _ (by omega) (by omega)]
      simp
  · intro i j h₁ h₂
    rcases Nat.lt_or_ge j (J + 1) with hj | hj
    · simp only [show j ≠ J + 1 by omega, ↓reduceIte]
      exact hh.g3 i j h₁ (by omega)
    · obtain rfl : j = J + 1 := by omega
      simp only [↓reduceIte, Nat.add_sub_cancel]
      rw [hw _ (by omega) (by omega)]
      simp [h₁]
  · intro i j h₁ h₂ h₃
    rcases Nat.lt_or_ge j (J + 1) with hj | hj
    · simp only [show j ≠ J + 1 by omega, ↓reduceIte]
      exact hh.g4 i j h₁ h₂ (by omega)
    · obtain rfl : j = J + 1 := by omega
      simp only [↓reduceIte]
      rw [hw _ (by omega) (by omega)]
      simp [show ¬ i < J + 1 by omega, show i ≠ J + 1 by omega]

/-- The first simplex `h 0` of a homotopy extension. -/
lemma Ext.zero [KanComplex X] {l : ℕ} {A' : X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    {A : X _⦋l + 1⦌ → ℕ → X _⦋l + 1 + 1⦌} (hA : LevelGood A' A) (τ : X _⦋l + 1 + 1⦌) :
    ∃ h : ℕ → X _⦋l + 1 + 1 + 1⦌, Ext A τ 0 h := by
  obtain ⟨w, hw⟩ := exists_fill (d := l + 1) 1 (by omega)
    (fun i ↦ if i = 0 then τ else A (fc (i - 1) τ) 0) (by
    intro i j hij hj hic hjc
    split_ifs <;> subst_vars <;> (try (exfalso; omega))
    · rw [hA.g1]
    · rw [hA.g4 _ _ _ (by omega) (by omega), hA.g4 _ _ _ (by omega) (by omega),
        fc_fc _ (show i - 1 < j - 1 by omega) (by omega)])
  refine ⟨fun _ ↦ w, ?_, fun j h₁ h₂ ↦ by omega, fun i j h₁ h₂ ↦ by omega, ?_⟩
  · rw [hw 0 (by omega) (by omega)]
    simp
  · intro i j h₁ h₂ h₃
    obtain rfl : j = 0 := by omega
    rw [hw i (by omega) (by omega)]
    simp [show i ≠ 0 by omega]

/-- **Homotopy extension**, one simplex at a time: homotopies of the faces of a simplex extend
to a homotopy of the simplex. -/
lemma exists_ext [KanComplex X] {l : ℕ} {A' : X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    {A : X _⦋l + 1⦌ → ℕ → X _⦋l + 1 + 1⦌} (hA : LevelGood A' A) (τ : X _⦋l + 1 + 1⦌) :
    ∃ h : ℕ → X _⦋l + 1 + 1 + 1⦌, Ext A τ (l + 2) h := by
  suffices ∀ J ≤ l + 2, ∃ h : ℕ → X _⦋l + 1 + 1 + 1⦌, Ext A τ J h from this _ le_rfl
  intro J hJ
  induction J with
  | zero => exact Ext.zero hA τ
  | succ J ih =>
    obtain ⟨h, hh⟩ := ih (by omega)
    exact hh.step hA hJ

lemma fc_yonedaEquiv {d : ℕ} (i : ℕ) (hi : i ≤ d + 1) (g : Δ[d + 1] ⟶ X) :
    fc i (yonedaEquiv g) = yonedaEquiv (stdSimplex.δ ⟨i, by omega⟩ ≫ g) := by
  have := fc_eq (⟨i, by omega⟩ : Fin (d + 2)) (yonedaEquiv g)
  simp only at this
  rw [this, stdSimplex.yonedaEquiv_δ_comp]

lemma yonedaEquiv_const (x : X _⦋0⦌) (d : ℕ) :
    yonedaEquiv (SSet.const x : Δ[d] ⟶ X) = pt x d := rfl

/-- The pointed simplex given by a simplex all of whose faces are degenerate at `x`. -/
noncomputable def ptSimplexOf {n : ℕ} (x : X _⦋0⦌) (e : X _⦋n + 1⦌)
    (he : ∀ i, i ≤ n + 1 → fc i e = pt x n) : X.PtSimplex (n + 1) x where
  map := yonedaEquiv.symm e
  comm := by
    ext j : 1
    simp only [boundary.ι_ι_assoc, Subcomplex.ofSimplex_ι, comp_const]
    rw [stdSimplex.δ_comp_yonedaEquiv_symm, ← fc_eq, he j (by omega), pt,
      Equiv.symm_apply_apply]

/-- In a Kan complex in which every pointed `(n + 1)`-simplex is null, the end of a homotopy of
an `(n + 1)`-simplex, when it is a pointed simplex, may be made degenerate at `x`. -/
lemma Ext.fixEnd [KanComplex X] {x : X _⦋0⦌} {n : ℕ} {A : X _⦋n⦌ → ℕ → X _⦋n + 1⦌}
    (hAend : ∀ σ, fc (n + 1) (A σ n) = pt x n) {τ : X _⦋n + 1⦌} {h : ℕ → X _⦋n + 1 + 1⦌}
    (hh : Ext A τ (n + 1) h)
    (hnull : ∀ e : X.PtSimplex (n + 1) x, Nonempty (e.RelStruct₀ .const)) :
    ∃ h' : ℕ → X _⦋n + 1 + 1⦌, Ext A τ (n + 1) h' ∧ fc (n + 2) (h' (n + 1)) = pt x (n + 1) := by
  have key := fc_fc (h n) (i := n + 1) (j := n + 1 + 1) (by omega) (by omega)
  simp only [Nat.add_sub_cancel] at key
  let e := fc (n + 2) (h (n + 1))
  have he (i : ℕ) (hi : i ≤ n + 1) : fc i e = pt x n := by
    rcases Nat.lt_or_ge i (n + 1) with hi' | hi'
    · rw [fc_fc _ (by omega) (by omega), hh.g3 _ _ hi' le_rfl, Nat.add_sub_cancel,
        show n + 2 - 1 = n + 1 by omega, hAend]
    · obtain rfl : i = n + 1 := by omega
      have key' := fc_fc (h (n + 1)) (i := n + 1) (j := n + 1 + 1) (by omega) (by omega)
      simp only [Nat.add_sub_cancel] at key'
      rw [key', hh.g2 _ (by omega) le_rfl, Nat.add_sub_cancel, ← key,
        hh.g4 _ _ (by omega) (by omega) (by omega), hAend]
  obtain ⟨r⟩ := hnull (ptSimplexOf x e he)
  let r' := r.relStruct (Fin.last (n + 1))
  let ρ : X _⦋n + 1 + 1⦌ := yonedaEquiv r'.map
  have hρ₁ (i : ℕ) (hi : i < n + 1) : fc i ρ = pt x (n + 1) := by
    rw [fc_yonedaEquiv i (by omega), r'.δ_map_of_lt _ (Fin.lt_def.2 (by simpa using hi))]
    rfl
  have hρ₂ : fc (n + 1) ρ = e := by
    rw [fc_yonedaEquiv _ (by omega),
      show (⟨n + 1, by omega⟩ : Fin (n + 1 + 2)) = (Fin.last (n + 1)).castSucc from rfl,
      r'.δ_castSucc_map]
    simp [ptSimplexOf]
  have hρ₃ : fc (n + 2) ρ = pt x (n + 1) := by
    rw [fc_yonedaEquiv _ (by omega),
      show (⟨n + 2, by omega⟩ : Fin (n + 1 + 2)) = (Fin.last (n + 1)).succ from rfl,
      r'.δ_succ_map]
    rfl
  obtain ⟨z, hz⟩ := exists_fill (d := n + 1) (n + 2) (by omega)
    (fun i ↦ if i < n + 1 then dg n (fc i (h (n + 1))) else if i = n + 1 then h (n + 1) else ρ)
    (by
      intro i j hij hj hic hjc
      split_ifs <;> subst_vars <;> (try (exfalso; omega))
      · rw [fc_dg_of_lt _ (by omega) (by omega), fc_dg_of_lt _ (by omega) (by omega),
          fc_fc _ hij (by omega)]
      · rw [Nat.add_sub_cancel, fc_dg_self _ (by omega)]
      · obtain rfl : j = n + 3 := by omega
        rw [hρ₁ _ (by omega), show n + 3 - 1 = n + 2 by omega,
          fc_dg_of_gt _ (by omega) (by omega), show n + 2 - 1 = n + 1 by omega]
        have k := fc_fc (h (n + 1)) (i := i) (j := n + 2) (by omega) (by omega)
        simp only [show n + 2 - 1 = n + 1 by omega] at k
        rw [← k, he i (by omega), dg_pt]
      · obtain rfl : j = n + 3 := by omega
        rw [hρ₂, show n + 3 - 1 = n + 2 by omega])
  refine ⟨fun j ↦ if j = n + 1 then fc (n + 2) z else h j, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · simpa using hh.g1
  · intro j h₁ h₂
    rcases Nat.lt_or_ge j (n + 1) with hj | hj
    · simp only [show j ≠ n + 1 by omega, show j - 1 ≠ n + 1 by omega, ↓reduceIte]
      exact hh.g2 j h₁ (by omega)
    · obtain rfl : j = n + 1 := by omega
      simp only [↓reduceIte, Nat.add_sub_cancel, show n ≠ n + 1 by omega]
      have k2 := fc_fc z (i := n + 1) (j := n + 1 + 1) (by omega) (by omega)
      simp only [Nat.add_sub_cancel] at k2
      rw [k2, hz _ (by omega) (by omega)]
      simpa using hh.g2 (n + 1) (by omega) le_rfl
  · intro i j h₁ h₂
    rcases Nat.lt_or_ge j (n + 1) with hj | hj
    · simp only [show j ≠ n + 1 by omega, ↓reduceIte]
      exact hh.g3 i j h₁ (by omega)
    · obtain rfl : j = n + 1 := by omega
      simp only [↓reduceIte]
      rw [fc_fc _ (show i < n + 2 by omega) (by omega), hz _ (by omega) (by omega)]
      simp only [h₁, ↓reduceIte, Nat.add_sub_cancel, show n + 2 - 1 = n + 1 by omega]
      rw [fc_dg_succ _ (by omega), hh.g3 _ _ h₁ le_rfl, Nat.add_sub_cancel]
  · intro i j h₁ h₂ h₃
    simp only [show j ≠ n + 1 by omega, ↓reduceIte]
    exact hh.g4 i j h₁ h₂ h₃
  · simp only [↓reduceIte]
    have k3 := fc_fc z (i := n + 2) (j := n + 3) (by omega) (by omega)
    simp only [show n + 3 - 1 = n + 2 by omega] at k3
    rw [← k3, hz _ (by omega) (by omega)]
    simp only [show ¬ n + 3 < n + 1 by omega, show n + 3 ≠ n + 1 by omega, ↓reduceIte, hρ₃]

/-- Homotopy extension for edges. -/
lemma exists_ext_one [KanComplex X] {A : X _⦋0⦌ → ℕ → X _⦋0 + 1⦌}
    (hA : ∀ v, fc 0 (A v 0) = v) (τ : X _⦋0 + 1⦌) :
    ∃ h : ℕ → X _⦋0 + 1 + 1⦌, Ext A τ 1 h := by
  obtain ⟨w₀, hw₀⟩ := exists_fill (d := 0) 1 (by omega)
    (fun i ↦ if i = 0 then τ else A (fc 1 τ) 0) (by
      intro i j hij hj hic hjc
      obtain rfl : i = 0 := by omega
      obtain rfl : j = 2 := by omega
      simp [hA])
  obtain ⟨w₁, hw₁⟩ := exists_fill (d := 0) 2 (by omega)
    (fun i ↦ if i = 0 then A (fc 0 τ) 0 else fc 1 w₀) (by
      intro i j hij hj hic hjc
      obtain rfl : i = 0 := by omega
      obtain rfl : j = 1 := by omega
      simp only [one_ne_zero, ↓reduceIte, Nat.sub_self, hA]
      rw [fc_fc _ (by omega) (by omega), hw₀ 0 (by omega) (by omega)]
      simp)
  refine ⟨fun j ↦ if j = 0 then w₀ else w₁, ?_, ?_, ?_, ?_⟩
  · simpa using hw₀ 0 (by omega) (by omega)
  · intro j h₁ h₂
    obtain rfl : j = 1 := by omega
    simpa using hw₁ 1 (by omega) (by omega)
  · intro i j h₁ h₂
    obtain rfl : i = 0 := by omega
    obtain rfl : j = 1 := by omega
    simpa using hw₁ 0 (by omega) (by omega)
  · intro i j h₁ h₂ h₃
    obtain rfl : j = 0 := by omega
    obtain rfl : i = 2 := by omega
    simpa using hw₀ 2 (by omega) (by omega)

/-- The constant homotopy of the degenerate simplex at `x`. -/
lemma Ext.pt {x : X _⦋0⦌} {l : ℕ} {A : X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hA : ∀ j, A (pt x l) j = pt x (l + 1)) (J : ℕ) :
    Ext A (pt x (l + 1)) J (fun _ ↦ pt x (l + 1 + 1)) where
  g1 := fc_pt x 0
  g2 j _ _ := by simp
  g3 i j _ _ := by simp [hA]
  g4 i j _ _ _ := by simp [hA]

/-- The faces of the end of a homotopy of an `(n + 1)`-simplex whose faces have homotopies
ending at `x`. -/
lemma Ext.fc_end {n : ℕ} {A : X _⦋n⦌ → ℕ → X _⦋n + 1⦌}
    {τ : X _⦋n + 1⦌} {h : ℕ → X _⦋n + 1 + 1⦌} (hh : Ext A τ (n + 1) h) (i : ℕ)
    (hi : i ≤ n + 1) : fc i (fc (n + 2) (h (n + 1))) = fc (n + 1) (A (fc i τ) n) := by
  rcases Nat.lt_or_ge i (n + 1) with hi' | hi'
  · rw [fc_fc _ (by omega) (by omega), hh.g3 _ _ hi' le_rfl, Nat.add_sub_cancel,
      show n + 2 - 1 = n + 1 by omega]
  · obtain rfl : i = n + 1 := by omega
    have key := fc_fc (h n) (i := n + 1) (j := n + 1 + 1) (by omega) (by omega)
    have key' := fc_fc (h (n + 1)) (i := n + 1) (j := n + 1 + 1) (by omega) (by omega)
    simp only [Nat.add_sub_cancel] at key key'
    rw [key', hh.g2 _ (by omega) le_rfl, Nat.add_sub_cancel, ← key,
      hh.g4 _ _ (by omega) (by omega) (by omega), Nat.add_sub_cancel]

end TopologyByExample.KanHomotopy

end
end _Consolidated_010

-- Source: TopologyByExample.Wip.KanHomotopyEilenberg
section _Consolidated_011

/-!
# Deformation into the Eilenberg subcomplex

Let `X` be a Kan complex with a vertex `x`, such that every vertex is joined to `x` by an edge
and every pointed `k`-simplex is null for `1 ≤ k < m`. Then there are homotopies of all simplices
of dimension at most `m`, compatible with faces, which end at the degenerate simplex at `x` in
dimensions less than `m` and are constant on the degenerate simplices at `x`
(`TopologyByExample.KanHomotopy.exists_isDeformation`). The ends of the homotopies of the
`m`-simplices are pointed simplices: this is the classical deformation of the `m`-skeleton into
the Eilenberg subcomplex of simplices whose `(m - 1)`-skeleton is at `x`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}} (x : X _⦋0⦌)

/-- Homotopies of the simplices of dimension at most `m` deforming them into the Eilenberg
subcomplex. -/
structure IsDeformation (m : ℕ) (H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌) : Prop where
  zero (v : X _⦋0⦌) : fc 0 (H 0 v 0) = v
  level (l : ℕ) : l + 1 ≤ m → LevelGood (H l) (H (l + 1))
  end_ (l : ℕ) : l < m → ∀ τ, fc (l + 1) (H l τ l) = pt x l
  const (l j : ℕ) : H l (pt x l) j = pt x (l + 1)

/-- The homotopies of the vertices, extended by constant families. -/
def baseH (H₀ : X _⦋0⦌ → ℕ → X _⦋0 + 1⦌) : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌
  | 0 => H₀
  | l + 1 => fun _ _ ↦ pt x (l + 1 + 1)

/-- Replacing the homotopies of the `(L + 1)`-simplices. -/
def extendH (H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌) (L : ℕ)
    (N : X _⦋L + 1⦌ → ℕ → X _⦋L + 1 + 1⦌) : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌ :=
  fun l ↦ if h : l = L + 1 then (by subst h; exact N) else H l

lemma extendH_self (H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌) (L : ℕ)
    (N : X _⦋L + 1⦌ → ℕ → X _⦋L + 1 + 1⦌) : extendH H L N (L + 1) = N := by
  simp [extendH]

lemma extendH_of_ne (H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌) (L : ℕ)
    (N : X _⦋L + 1⦌ → ℕ → X _⦋L + 1 + 1⦌) {l : ℕ} (hl : l ≠ L + 1) :
    extendH H L N l = H l := by
  simp [extendH, hl]

variable [KanComplex X]

/-- Existence of the deformation into the Eilenberg subcomplex. -/
theorem exists_isDeformation (m : ℕ)
    (hconn : ∀ v : X _⦋0⦌, ∃ e : X _⦋0 + 1⦌, fc 0 e = v ∧ fc 1 e = pt x 0)
    (hnull : ∀ k, k + 1 < m → ∀ e : X.PtSimplex (k + 1) x, Nonempty (e.RelStruct₀ .const)) :
    ∃ H, IsDeformation x m H := by
  classical
  suffices ∀ L ≤ m, ∃ H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌,
      (∀ v, fc 0 (H 0 v 0) = v) ∧ (∀ l, l + 1 ≤ L → LevelGood (H l) (H (l + 1))) ∧
      (∀ l, l ≤ L → l < m → ∀ τ, fc (l + 1) (H l τ l) = pt x l) ∧
      (∀ l j, H l (pt x l) j = pt x (l + 1)) by
    obtain ⟨H, h₁, h₂, h₃, h₄⟩ := this m le_rfl
    exact ⟨H, h₁, h₂, fun l hl ↦ h₃ l hl.le hl, h₄⟩
  intro L hL
  induction L with
  | zero =>
    let H₀ : X _⦋0⦌ → ℕ → X _⦋0 + 1⦌ := fun v _ ↦
      if v = pt x 0 then pt x (0 + 1) else (hconn v).choose
    refine ⟨baseH x H₀, fun v ↦ ?_, fun l hl ↦ by omega, fun l hl _ v ↦ ?_, fun l j ↦ ?_⟩
    · simp only [baseH, H₀]
      split_ifs with h
      · simp [h]
      · exact (hconn v).choose_spec.1
    · obtain rfl : l = 0 := by omega
      simp only [baseH, H₀]
      split_ifs
      · simp
      · exact (hconn v).choose_spec.2
    · cases l <;> simp [baseH, H₀]
  | succ L ih =>
    obtain ⟨H, h₁, h₂, h₃, h₄⟩ := ih (by omega)
    have spec (τ : X _⦋L + 1⦌) : ∃ h : ℕ → X _⦋L + 1 + 1⦌, Ext (H L) τ (L + 1) h ∧
        (L + 1 < m → fc (L + 2) (h (L + 1)) = pt x (L + 1)) := by
      obtain ⟨h, hh⟩ : ∃ h : ℕ → X _⦋L + 1 + 1⦌, Ext (H L) τ (L + 1) h := by
        cases L with
        | zero => exact exists_ext_one h₁ τ
        | succ l => exact exists_ext (h₂ l le_rfl) τ
      by_cases hm : L + 1 < m
      · obtain ⟨h', hh', he⟩ := hh.fixEnd (h₃ L le_rfl (by omega)) (hnull L hm)
        exact ⟨h', hh', fun _ ↦ he⟩
      · exact ⟨h, hh, fun h ↦ absurd h hm⟩
    let N : X _⦋L + 1⦌ → ℕ → X _⦋L + 1 + 1⦌ := fun τ ↦
      if τ = pt x (L + 1) then fun _ ↦ pt x (L + 1 + 1) else (spec τ).choose
    have hN (τ : X _⦋L + 1⦌) : Ext (H L) τ (L + 1) (N τ) ∧
        (L + 1 < m → fc (L + 2) (N τ (L + 1)) = pt x (L + 1)) := by
      by_cases hτ : τ = pt x (L + 1)
      · subst hτ
        simp only [N, ↓reduceIte]
        exact ⟨Ext.pt (h₄ L) _, fun _ ↦ fc_pt x _⟩
      · simp only [N, hτ, ↓reduceIte]
        exact (spec τ).choose_spec
    refine ⟨extendH H L N, ?_, fun l hl ↦ ?_, fun l hl hlm τ ↦ ?_, fun l j ↦ ?_⟩
    · intro v
      rw [extendH_of_ne H L N (by omega)]
      exact h₁ v
    · rcases Nat.lt_or_ge l L with hl' | hl'
      · rw [extendH_of_ne H L N (by omega), extendH_of_ne H L N (by omega)]
        exact h₂ l (by omega)
      · obtain rfl : l = L := by omega
        rw [extendH_of_ne H l N (by omega), extendH_self]
        exact fun τ ↦ (hN τ).1
    · rcases Nat.lt_or_ge l (L + 1) with hl' | hl'
      · rw [extendH_of_ne H L N (by omega)]
        exact h₃ l (by omega) hlm τ
      · obtain rfl : l = L + 1 := by omega
        rw [extendH_self]
        exact (hN τ).2 hlm
    · by_cases hl : l = L + 1
      · subst hl
        rw [extendH_self]
        simp [N]
      · rw [extendH_of_ne H L N hl]
        exact h₄ l j

end TopologyByExample.KanHomotopy

end
end _Consolidated_011

-- Source: TopologyByExample.Wip.KanHomotopyAbelian
section _Consolidated_012

/-!
# The homotopy groups of a Kan complex are abelian in degrees at least two

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}} {n : ℕ} {x : X _⦋0⦌}

/-- Checks that the faces of a simplex obtained with `Adm.fill`, for families defined by cases,
are the expected ones. Extra rewriting lemmas (for the faces of given simplices) may be passed. -/
syntax "adm_face" (" [" Lean.Parser.Tactic.simpLemma,* "]")? : tactic

macro_rules
  | `(tactic| adm_face) => `(tactic| adm_face [Fin.val_mk])
  | `(tactic| adm_face [$ls,*]) => `(tactic|
      (simp only [Adm.fill_face, Fin.val_mk]
       split_ifs <;>
       (try simp only [Adm.deg_face, Adm.ofMulStruct_face, Adm.ofRelStruct_face, Adm.const_face,
         Adm.withFaces_face, Fin.val_mk, $ls,*]) <;>
       (try split_ifs) <;> first | rfl | omega | (congr 1 <;> omega)))

/-- Checks the compatibility condition of `Adm.fill` for families defined by cases. Extra
rewriting lemmas (for the faces of given simplices) may be passed. -/
syntax "adm_compat" (" [" Lean.Parser.Tactic.simpLemma,* "]")? : tactic

macro_rules
  | `(tactic| adm_compat) => `(tactic| adm_compat [Fin.val_mk])
  | `(tactic| adm_compat [$ls,*]) => `(tactic|
      (intro i j hij hj hic hjc
       simp only [Fin.val_mk] at hic hjc
       try dsimp only
       split_ifs <;>
       (try simp only [Adm.deg_face, Adm.ofMulStruct_face, Adm.ofRelStruct_face, Adm.const_face,
         Adm.withFaces_face, Fin.val_mk, $ls,*]) <;>
       (try split_ifs) <;> first | rfl | omega | (congr 1 <;> omega)))

namespace Adm

variable [KanComplex X]

/-- The products at two consecutive indices are opposite to each other: if `y · w = xx` at the
index `k` and `w · t = xx` at the index `k + 1`, then `t` and `y` are related. -/
noncomputable def swap {y w xx t : X.PtSimplex (n + 1) x} (k : ℕ) (hk : k + 1 ≤ n)
    (m₁ : y.MulStruct w xx ⟨k, by omega⟩) (m₂ : w.MulStruct t xx ⟨k + 1, by omega⟩) :
    t.RelStruct y ⟨k + 1, by omega⟩ :=
  (fill ⟨k + 2, by omega⟩ (fun q ↦
    if q = k then deg ⟨k + 2, by omega⟩ w else
    if q = k + 1 then ofMulStruct m₂ else
    if q = k + 3 then ofMulStruct m₁ else
    if q = k + 4 then deg ⟨k, by omega⟩ w else const) (by adm_compat)).toRelStruct _
    (by adm_face) (by adm_face) (fun q hq h₁ h₂ ↦ by
      simp only at h₁ h₂
      adm_face)

/-- A simplex with faces `a, 1, b, z` at the indices `k, …, k + 3` (and `1` elsewhere), together
with a relation `t · a = 1` at the index `k`, gives the relation `z · t = b` at the index
`k + 1`. -/
noncomputable def mulStructOfFour {a b z t : X.PtSimplex (n + 1) x} (k : ℕ) (hk : k + 1 ≤ n)
    (T : Adm X n x) (hT : T.face = fun q ↦ if q = k then a else if q = k + 2 then b else
      if q = k + 3 then z else .const)
    (m : t.MulStruct a .const ⟨k, by omega⟩) :
    z.MulStruct t b ⟨k + 1, by omega⟩ :=
  (fill ⟨k + 3, by omega⟩ (fun q ↦
    if q = k then deg ⟨k, by omega⟩ a else
    if q = k + 1 then ofMulStruct m else
    if q = k + 2 then T else
    if q = k + 4 then deg ⟨k + 2, by omega⟩ z else const) (by adm_compat [hT])).toMulStruct _
    (by adm_face [hT]) (by adm_face [hT]) (by adm_face [hT]) (fun q hq h₁ h₂ h₃ ↦ by
      simp only at h₁ h₂ h₃
      adm_face [hT])

/-- Transport of a `MulStruct` structure along equalities of its factors. -/
def castMulStruct {f f' g g' fg : X.PtSimplex (n + 1) x} {i : Fin (n + 1)} (hf : f = f')
    (hg : g = g') (m : f.MulStruct g fg i) : f'.MulStruct g' fg i := by
  subst hf hg
  exact m

/-- The basic move of the homotopy addition theorem: given a simplex `T` with pointed faces
`σ₀, …, σ_{n+2}` and a product `r = σ_{k+2} · σ_k` at the index `k`, a simplex whose faces are
those of `T` except that the `k`-th one is constant and the `(k + 2)`-th one is `r`. -/
noncomputable def move (k : ℕ) (hk : k ≤ n) (T : Adm X n x) {r : X.PtSimplex (n + 1) x}
    (m : (T.face (k + 2)).MulStruct (T.face k) r ⟨k, by omega⟩) : Adm X n x :=
  (fill ⟨k + 1, by omega⟩ (fun q ↦
    if q < k then deg ⟨k, by omega⟩ (T.face q) else
    if q = k then deg ⟨k + 1, by omega⟩ (T.face k) else
    if q = k + 2 then T else
    if q = k + 3 then ofMulStruct m else
    if k + 3 < q then deg ⟨k + 1, by omega⟩ (T.face (q - 1)) else const) (by adm_compat)).withFaces
    (fun q ↦ if q = k then .const else if q = k + 2 then r else T.face q)
    (fun q hq ↦ by adm_face)

lemma move_face (k : ℕ) (hk : k ≤ n) (T : Adm X n x) {r : X.PtSimplex (n + 1) x}
    (m : (T.face (k + 2)).MulStruct (T.face k) r ⟨k, by omega⟩) (q : ℕ) :
    (move k hk T m).face q = if q = k then .const else if q = k + 2 then r else T.face q :=
  rfl

end Adm


namespace π

variable [KanComplex X]

lemma group_mul_mk (i : Fin (n + 1)) (p q : X.PtSimplex (n + 1) x) :
    group.mul i (mk p) (mk q) = mk (group.mul' p q i) := rfl

/-- The products at two consecutive indices are opposite to each other. -/
lemma mul_swap (k : ℕ) (hk : k + 1 ≤ n) (a b : π (n + 1) X x) :
    group.mul ⟨k, by omega⟩ a b = group.mul ⟨k + 1, by omega⟩ b a := by
  induction a with | mk y
  induction b with | mk w
  let := group' x (⟨k + 1, by omega⟩ : Fin (n + 1))
  obtain ⟨t, ht⟩ := mk_surjective ((mk w)⁻¹ * mk (group.mul' y w ⟨k, by omega⟩))
  have h₁ : group.mul ⟨k + 1, by omega⟩ (mk w) (mk t) = mk (group.mul' y w ⟨k, by omega⟩) := by
    rw [ht]
    exact mul_inv_cancel_left (mk w) _
  obtain ⟨m₂⟩ := group.mul_mk_eq_iff.1 h₁
  have hty : mk t = mk y :=
    (mk_eq_mk_iff' ⟨k + 1, by omega⟩).2 ⟨Adm.swap k hk (group.mulStruct y w _) m₂⟩
  calc group.mul ⟨k, by omega⟩ (mk y) (mk w) = mk (group.mul' y w ⟨k, by omega⟩) := rfl
    _ = group.mul ⟨k + 1, by omega⟩ (mk w) (mk t) := h₁.symm
    _ = group.mul ⟨k + 1, by omega⟩ (mk w) (mk y) := by rw [hty]

/-- The product at a nonzero index is commutative. -/
lemma mul_comm' (k : ℕ) (hk : k + 1 ≤ n) (a b : π (n + 1) X x) :
    group.mul ⟨k + 1, by omega⟩ a b = group.mul ⟨k + 1, by omega⟩ b a := by
  induction a with | mk a'
  induction b with | mk b'
  obtain ⟨w, hw⟩ := Adm.exists_of_faces ⟨k + 3, by omega⟩
    (fun q ↦ if q = k then a' else if q = k + 2 then b' else .const)
  let z := w.face (k + 3)
  let T := w.withFaces (fun q ↦ if q = k then a' else if q = k + 2 then b' else
    if q = k + 3 then z else .const) (fun q hq ↦ by
      by_cases h : q = k + 3
      · subst h; simp [z]
      · rw [hw q hq (by simpa using h)]
        simp [h])
  have hT : T.face = fun q ↦ if q = k then a' else if q = k + 2 then b' else
      if q = k + 3 then z else .const := rfl
  -- the move at the index `k`
  have hT₂ : T.face (k + 2) = b' := by simp [hT]
  have hT₀ : T.face k = a' := by simp [hT]
  let m := group.mulStruct b' a' ⟨k, by omega⟩
  let T' := Adm.move k (by omega) T (Adm.castMulStruct hT₂.symm hT₀.symm m)
  have h₁ : mk (group.mul' b' a' ⟨k, by omega⟩) = mk z :=
    (mk_eq_mk_iff' ⟨k + 2, by omega⟩).2 ⟨T'.toRelStruct _ (by simp [T', Adm.move_face])
      (by simp only [T', Adm.move_face, hT]; split_ifs <;> first | rfl | omega)
      (fun q hq h₁ h₂ ↦ by
        simp only [T', Adm.move_face, hT]
        split_ifs <;> rfl)⟩
  -- the second relation
  obtain ⟨t, ⟨m₀⟩⟩ := PtSimplex.MulStruct.exists_left_inverse a' ⟨k, by omega⟩
  have h₂ : group.mul ⟨k + 1, by omega⟩ (mk z) (mk t) = mk b' :=
    group.mul_eq_of_mulStruct (Adm.mulStructOfFour k hk T hT m₀)
  have h₃ : group.mul ⟨k, by omega⟩ (mk t) (mk a') = 1 :=
    group.mul_eq_of_mulStruct m₀
  rw [← group_mul_mk, mul_swap k hk] at h₁
  rw [mul_swap k hk] at h₃
  let := group' x (⟨k + 1, by omega⟩ : Fin (n + 1))
  change mk a' * mk b' = mk z at h₁
  change mk z * mk t = mk b' at h₂
  change mk a' * mk t = 1 at h₃
  change mk a' * mk b' = mk b' * mk a'
  rw [eq_inv_of_mul_eq_one_right h₃] at h₂
  rw [h₁, ← h₂, inv_mul_cancel_right]

/-- All the products agree with the product at the last index. -/
lemma group_mul_eq_last (i : Fin (n + 1)) (a b : π (n + 1) X x) :
    group.mul i a b = group.mul (Fin.last n) a b := by
  obtain ⟨k, hk⟩ := i
  obtain ⟨d, hd⟩ : ∃ d, k + d = n := ⟨n - k, by omega⟩
  induction d generalizing k with
  | zero => subst hd; rfl
  | succ d ih =>
    rw [mul_swap k (by omega), mul_comm' k (by omega)]
    exact ih (k + 1) (by omega) (by omega)

/-- The homotopy groups of a Kan complex in degrees at least two are commutative. -/
noncomputable instance commGroup : CommGroup (π (n + 2) X x) where
  mul_comm a b := mul_comm' n le_rfl a b

lemma mul_eq_of_mulStruct_of_index {g₁ g₂ g₁₂ : X.PtSimplex (n + 2) x} {i : Fin (n + 2)}
    (h : PtSimplex.MulStruct g₁ g₂ g₁₂ i) : mk g₁ * mk g₂ = mk g₁₂ := by
  change group.mul _ _ _ = _
  rw [← group_mul_eq_last i]
  exact group.mul_eq_of_mulStruct h

end π

end TopologyByExample.KanHomotopy

end
end _Consolidated_012

-- Source: TopologyByExample.Wip.KanHomotopyAddition
section _Consolidated_013

/-!
# The homotopy addition theorem for Kan complexes

Let `X` be a Kan complex with a vertex `x` and let `n ≥ 2`. If `T` is an `(n + 1)`-simplex of
`X` all of whose faces `σ₀, …, σ_{n+1}` are pointed `n`-simplices, then in the abelian group
`π n X x` the alternating sum of the classes of the faces vanishes:
`∑ᵢ (-1)ⁱ [σᵢ] = 0`, written multiplicatively in
`TopologyByExample.KanHomotopy.Adm.homotopy_addition`.

The proof removes the faces one at a time: `TopologyByExample.KanHomotopy.Adm.move` replaces
the faces `σₖ, σₖ₊₂` by `1, σₖ₊₂ · σₖ` without changing the alternating product, and a simplex
whose only non-constant faces are the last two expresses that these two are homotopic.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}} {n : ℕ} {x : X _⦋0⦌}

lemma prod_range_eq_of_two {M : Type*} [CommMonoid M] {N k : ℕ} (hk : k + 2 < N)
    {F G : ℕ → M} (h : ∀ q, q ≠ k → q ≠ k + 2 → F q = G q)
    (h₂ : F k * F (k + 2) = G k * G (k + 2)) :
    ∏ q ∈ Finset.range N, F q = ∏ q ∈ Finset.range N, G q := by
  have h₁ : k ∈ Finset.range N := Finset.mem_range.2 (by omega)
  have h₂' : k + 2 ∈ (Finset.range N).erase k := by simp; omega
  rw [← Finset.mul_prod_erase _ _ h₁, ← Finset.mul_prod_erase _ _ h₁,
    ← Finset.mul_prod_erase _ _ h₂', ← Finset.mul_prod_erase _ _ h₂',
    ← mul_assoc, ← mul_assoc, h₂]
  congr 1
  refine Finset.prod_congr rfl fun q hq ↦ h q ?_ ?_
  · simp at hq; omega
  · simp at hq; omega

namespace Adm

variable [KanComplex X]

/-- The alternating product of the classes of the faces of a simplex with pointed faces. -/
noncomputable def altProd (T : Adm X (n + 1) x) : π (n + 2) X x :=
  ∏ q ∈ Finset.range (n + 4), (π.mk (T.face q)) ^ ((-1 : ℤ) ^ q)

lemma altProd_move (k : ℕ) (hk : k ≤ n + 1) (T : Adm X (n + 1) x)
    {r : X.PtSimplex (n + 2) x}
    (m : (T.face (k + 2)).MulStruct (T.face k) r ⟨k, by omega⟩) :
    (move k hk T m).altProd = T.altProd := by
  refine prod_range_eq_of_two (k := k) (by omega) (fun q h₁ h₂ ↦ by simp [move_face, h₁, h₂])
    ?_
  simp only [move_face, ↓reduceIte, show k + 2 ≠ k by omega]
  rw [← π.mul_eq_of_mulStruct_of_index m, ← π.one_eq, one_zpow, one_mul, mul_zpow, pow_add,
    neg_one_sq, mul_one, mul_comm]

/-- **Homotopy addition theorem.** -/
theorem homotopy_addition (T : Adm X (n + 1) x) : T.altProd = 1 := by
  suffices ∀ d k, k + d = n + 2 → ∀ T : Adm X (n + 1) x,
      (∀ q < k, T.face q = .const) → T.altProd = 1 from
    this (n + 2) 0 (by omega) T (fun q hq ↦ by omega)
  intro d
  induction d with
  | zero =>
    intro k hk T hT
    subst hk
    have hr : π.mk (T.face (n + 2)) = π.mk (T.face (n + 3)) :=
      (π.mk_eq_mk_iff' ⟨n + 2, by omega⟩).2 ⟨T.toRelStruct _ rfl rfl
        (fun q hq h₁ h₂ ↦ hT q (by simp at h₁ h₂; omega))⟩
    rw [altProd, Finset.prod_range_succ, Finset.prod_range_succ, hr, mul_assoc, ← zpow_add,
      Finset.prod_eq_one (fun q hq ↦ by rw [hT q (by simpa using hq), ← π.one_eq, one_zpow])]
    simp [pow_succ]
  | succ d ih =>
    intro k hk T hT
    let m := π.group.mulStruct (T.face (k + 2)) (T.face k) ⟨k, by omega⟩
    rw [← altProd_move k (by omega) T m]
    refine ih (k + 1) (by omega) _ (fun q hq ↦ ?_)
    rw [move_face]
    split_ifs with h₁ h₂
    · rfl
    · omega
    · exact hT q (by omega)

end Adm

end TopologyByExample.KanHomotopy

end
end _Consolidated_013

-- Source: TopologyByExample.Wip.KanHomotopyVanish
section _Consolidated_014

/-!
# The end of the deformation of a pointed simplex

Given a deformation of the simplices of dimension at most `n + 1` of a Kan complex into the
Eilenberg subcomplex (`TopologyByExample.KanHomotopy.IsDeformation`), the end of the homotopy of
a pointed `(n + 1)`-simplex `σ` is a pointed simplex with the same class as `σ` in the homotopy
group (`TopologyByExample.KanHomotopy.mk_eq_mk_end`): the simplices of the prism are
homotopies, in the sense of `RelStruct`, between consecutive faces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}} {x : X _⦋0⦌}

lemma δ_comp_yonedaEquiv_symm_fc {d : ℕ} (w : X _⦋d + 1⦌) (i : Fin (d + 2)) :
    stdSimplex.δ i ≫ yonedaEquiv.symm w = yonedaEquiv.symm (fc i w) := by
  rw [stdSimplex.δ_comp_yonedaEquiv_symm, fc_eq]

lemma yonedaEquiv_symm_pt (x : X _⦋0⦌) (d : ℕ) :
    yonedaEquiv.symm (pt x d) = (SSet.const x : Δ[d] ⟶ X) := by
  rw [pt, Equiv.symm_apply_apply]

/-- The faces of a pointed simplex are degenerate at the base point. -/
lemma fc_yonedaEquiv_ptSimplex {n : ℕ} (σ : X.PtSimplex (n + 1) x) (i : ℕ) (hi : i ≤ n + 1) :
    fc i (yonedaEquiv σ.map) = pt x n := by
  rw [fc_yonedaEquiv i hi, σ.δ_map]
  rfl

lemma ptSimplexOf_yonedaEquiv {n : ℕ} (σ : X.PtSimplex (n + 1) x) :
    ptSimplexOf x (yonedaEquiv σ.map) (fc_yonedaEquiv_ptSimplex σ) = σ := by
  ext : 1
  simp [ptSimplexOf]

/-- In an `(n + 2)`-simplex whose faces other than `k` and `k + 1` are degenerate at `x`, if
the face `k` is a pointed simplex then so is the face `k + 1`. -/
lemma pointed_succ {n : ℕ} (w : X _⦋n + 1 + 1⦌) (k : ℕ) (hk : k ≤ n + 1)
    (hpt : ∀ i ≤ n + 2, i ≠ k → i ≠ k + 1 → fc i w = pt x (n + 1))
    (ha : ∀ i ≤ n + 1, fc i (fc k w) = pt x n) :
    ∀ i ≤ n + 1, fc i (fc (k + 1) w) = pt x n := by
  intro i hi
  rcases Nat.lt_trichotomy i k with h | rfl | h
  · rw [fc_fc _ (by omega) (by omega), hpt i (by omega) (by omega) (by omega), fc_pt]
  · have := fc_fc w (i := i) (j := i + 1) (by omega) (by omega)
    rw [this, Nat.add_sub_cancel, ha i hi]
  · have := fc_fc w (i := k + 1) (j := i + 1) (by omega) (by omega)
    rw [Nat.add_sub_cancel] at this
    rw [← this, hpt (i + 1) (by omega) (by omega) (by omega), fc_pt]

/-- The `RelStruct` given by an `(n + 2)`-simplex whose faces other than `k` and `k + 1` are
degenerate at `x`. -/
noncomputable def relStructOf {n : ℕ} (w : X _⦋n + 1 + 1⦌) (k : ℕ) (hk : k ≤ n + 1)
    {a b : X _⦋n + 1⦌} (ha : ∀ i ≤ n + 1, fc i a = pt x n) (hb : ∀ i ≤ n + 1, fc i b = pt x n)
    (hwa : fc k w = a) (hwb : fc (k + 1) w = b)
    (hpt : ∀ i ≤ n + 2, i ≠ k → i ≠ k + 1 → fc i w = pt x (n + 1)) :
    (ptSimplexOf x a ha).RelStruct (ptSimplexOf x b hb) ⟨k, by omega⟩ where
  map := yonedaEquiv.symm w
  δ_castSucc_map := by
    rw [δ_comp_yonedaEquiv_symm_fc]
    simp [ptSimplexOf, hwa]
  δ_succ_map := by
    rw [δ_comp_yonedaEquiv_symm_fc]
    simp [ptSimplexOf, hwb]
  δ_map_of_lt j hj := by
    have := Fin.lt_def.1 hj
    simp only [Fin.val_castSucc] at this
    rw [δ_comp_yonedaEquiv_symm_fc, hpt j (by omega) (by omega) (by omega), yonedaEquiv_symm_pt]
  δ_map_of_gt j hj := by
    have := Fin.lt_def.1 hj
    simp only [Fin.val_succ] at this
    rw [δ_comp_yonedaEquiv_symm_fc, hpt j (by omega) (by omega) (by omega), yonedaEquiv_symm_pt]

/-- The class of a pointed simplex is that of the end of its homotopy in a deformation into
the Eilenberg subcomplex. -/
theorem mk_eq_mk_end [KanComplex X] {n : ℕ} {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hH : IsDeformation x (n + 1) H) (σ : X.PtSimplex (n + 1) x) :
    ∃ hφ : ∀ i ≤ n + 1, fc i (fc (n + 2) (H (n + 1) (yonedaEquiv σ.map) (n + 1))) = pt x n,
      π.mk σ = π.mk (ptSimplexOf x _ hφ) := by
  set s := yonedaEquiv σ.map
  set h := H (n + 1) s
  have hE : Ext (H n) s (n + 1) h := hH.level n le_rfl s
  have hs (i : ℕ) (hi : i ≤ n + 1) : fc i s = pt x n := fc_yonedaEquiv_ptSimplex σ i hi
  have hpt (j : ℕ) (hj : j ≤ n + 1) :
      ∀ i ≤ n + 2, i ≠ j → i ≠ j + 1 → fc i (h j) = pt x (n + 1) := by
    intro i hi h₁ h₂
    rcases Nat.lt_or_ge i j with h₃ | h₃
    · rw [hE.g3 i j h₃ hj, hs i (by omega), hH.const]
    · rw [hE.g4 i j (by omega) hi hj, hs (i - 1) (by omega), hH.const]
  have step (j : ℕ) (hj : j ≤ n + 1) (ha : ∀ i ≤ n + 1, fc i (fc j (h j)) = pt x n) :
      ∃ hb : ∀ i ≤ n + 1, fc i (fc (j + 1) (h j)) = pt x n,
        π.mk (ptSimplexOf x _ ha) = π.mk (ptSimplexOf x _ hb) :=
    ⟨pointed_succ _ j hj (hpt j hj) ha, (π.mk_eq_mk_iff' _).2
      ⟨relStructOf (h j) j hj ha _ rfl rfl (hpt j hj)⟩⟩
  have claim (j : ℕ) (hj : j ≤ n + 1) :
      ∃ ha : ∀ i ≤ n + 1, fc i (fc j (h j)) = pt x n, π.mk σ = π.mk (ptSimplexOf x _ ha) := by
    induction j with
    | zero =>
      have e : fc 0 (h 0) = s := hE.g1
      refine ⟨by rw [e]; exact hs, ?_⟩
      conv_lhs => rw [← ptSimplexOf_yonedaEquiv σ]
      congr 1
      ext : 1
      simp [ptSimplexOf, e, s]
    | succ j ih =>
      obtain ⟨ha, e₁⟩ := ih (by omega)
      obtain ⟨hb, e₂⟩ := step j (by omega) ha
      have e : fc (j + 1) (h (j + 1)) = fc (j + 1) (h j) := by
        simpa using hE.g2 (j + 1) (by omega) hj
      refine ⟨by rw [e]; exact hb, e₁.trans (e₂.trans ?_)⟩
      congr 1
      ext : 1
      simp [ptSimplexOf, e]
  obtain ⟨ha, e₁⟩ := claim (n + 1) le_rfl
  obtain ⟨hb, e₂⟩ := step (n + 1) le_rfl ha
  exact ⟨hb, e₁.trans e₂⟩

/-- The end of the homotopy of an `(n + 1)`-simplex in a deformation, as a pointed simplex. -/
noncomputable def endPt {n : ℕ} {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hH : IsDeformation x (n + 1) H) (τ : X _⦋n + 1⦌) : X.PtSimplex (n + 1) x :=
  ptSimplexOf x (fc (n + 2) (H (n + 1) τ (n + 1))) (fun i hi ↦ by
    rw [(hH.level n le_rfl τ).fc_end i hi, hH.end_ n (by omega)])

lemma endPt_map {n : ℕ} {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hH : IsDeformation x (n + 1) H) (τ : X _⦋n + 1⦌) :
    (endPt hH τ).map = yonedaEquiv.symm (fc (n + 2) (H (n + 1) τ (n + 1))) := rfl

/-- The class of a pointed simplex is that of the end of its homotopy. -/
theorem mk_eq_mk_endPt [KanComplex X] {n : ℕ} {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hH : IsDeformation x (n + 1) H) (σ : X.PtSimplex (n + 1) x) :
    π.mk σ = π.mk (endPt hH (yonedaEquiv σ.map)) := by
  obtain ⟨_, h⟩ := mk_eq_mk_end hH σ
  exact h

/-- **The ends of the homotopies of the faces of an `(n + 3)`-simplex satisfy the homotopy
addition relation.** -/
theorem altProd_endPt [KanComplex X] {n : ℕ} {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hH : IsDeformation x (n + 2) H) (y : X _⦋n + 1 + 1 + 1⦌) :
    ∏ q ∈ Finset.range (n + 4), (π.mk (endPt hH (fc q y))) ^ ((-1 : ℤ) ^ q) = 1 := by
  obtain ⟨h, hh⟩ := exists_ext (hH.level (n + 1) le_rfl) y
  let T : Adm X (n + 1) x :=
    { map := yonedaEquiv.symm (fc (n + 4) (h (n + 3)))
      face := fun q ↦ endPt hH (fc q y)
      δ_map := fun j ↦ by
        rw [δ_comp_yonedaEquiv_symm_fc, hh.fc_end j (by omega), endPt_map] }
  exact T.homotopy_addition

end TopologyByExample.KanHomotopy

end
end _Consolidated_014
