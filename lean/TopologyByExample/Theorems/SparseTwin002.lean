/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Joël Riou. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Joël Riou
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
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

