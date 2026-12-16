/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.Polish.Bundle05
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle02

/-!
# `TopologyByExample.Theorems.Polish.Bundle02`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ArithmeticProgressionBiconnected
section _Consolidated_001

/-!
# Connected partitions of arithmetic progression spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ArithProgSpace

variable {M : ModulusSet}

/-- Every set meeting every residue class for every positive modulus is preconnected. -/
theorem isPreconnected_of_meets_progressions {s : Set (ArithProgSpace M)}
    (hs : ∀ a : ℕ, 0 < a → ∀ b : ArithProgSpace M, (prog a b ∩ s).Nonempty) :
    IsPreconnected s := by
  have hd : Dense s := dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ by
    obtain ⟨a, ha, -, has⟩ := hU x hx
    exact (hs a (M.pos ha) x).mono (inter_subset_inter_left _ has)
  have hcl {U : Set (ArithProgSpace M)} (hU : IsOpen U) :
      closure U ⊆ closure (U ∩ s) := by
    apply closure_minimal _ isClosed_closure
    intro x hx
    exact hU.inter_closure ⟨hx, hd x⟩
  apply isPreconnected_iff_preconnectedSpace.mpr
  apply preconnectedSpace_of_closure_inter_closure
  intro u v hu hv ⟨x, hx⟩ ⟨y, hy⟩
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨a, ha, -, haU⟩ := hU x.val hx
  obtain ⟨b, hb, -, hbV⟩ := hV y.val hy
  have hab := Nat.mul_pos (M.pos ha) (M.pos hb)
  obtain ⟨z, hz, hzs⟩ := hs (a * b) hab (mk _ hab)
  have hz₀ : a * b ∣ z.val := by
    simpa [mem_prog, Nat.ModEq, Nat.dvd_iff_mod_eq_zero] using hz
  refine ⟨⟨z, hzs⟩, ?_⟩
  have hr : range (Subtype.val : s → ArithProgSpace M) = s := Subtype.range_coe
  simp only [mem_inter_iff, closure_subtype, image_preimage_eq_inter_range, hr]
  exact ⟨hcl hU (closure_mono haU (mem_closure_prog_of_dvd (M.pos ha) _
    ((dvd_mul_right a b).trans hz₀))), hcl hV (closure_mono hbV (mem_closure_prog_of_dvd
      (M.pos hb) _ ((dvd_mul_left b a).trans hz₀)))⟩

/-- The initial portion of each block between consecutive squares. -/
def squareBlocks (M : ModulusSet) : Set (ArithProgSpace M) :=
  {x | ∃ n : ℕ, n ^ 2 ≤ x.val ∧ x.val < n ^ 2 + n}

private theorem meets_squareBlocks_and_compl (a : ℕ) (ha : 0 < a) (b : ArithProgSpace M) :
    (prog a b ∩ squareBlocks M).Nonempty ∧ (prog a b ∩ (squareBlocks M)ᶜ).Nonempty := by
  let n := a * (b.val + 1)
  have hbn : b.val < n := by
    have h := Nat.le_mul_of_pos_left (b.val + 1) ha
    omega
  have hb := b.val_pos
  have hn : n ≡ 0 [MOD a] := by simp [n, Nat.ModEq]
  have hn₂ : n ^ 2 ≡ 0 [MOD a] := by simpa using hn.pow 2
  refine ⟨⟨mk (n ^ 2 + b.val) (by positivity), ?_, n, by simp, ?_⟩,
    ⟨mk (n ^ 2 + n + b.val) (by positivity), ?_, ?_⟩⟩
  · simpa using hn₂.add_right b.val
  · simpa using hbn
  · simpa using (hn₂.add hn).add_right b.val
  · rintro ⟨m, h₁, h₂⟩
    simp only [val_mk] at h₁ h₂
    rcases le_or_gt m n with hm | hm
    · have : m ^ 2 + m ≤ n ^ 2 + n := by gcongr
      omega
    · have : (n + 1) ^ 2 ≤ m ^ 2 := by gcongr; omega
      nlinarith

private theorem not_subsingleton_of_meets_progressions {s : Set (ArithProgSpace M)}
    (hs : ∀ a : ℕ, 0 < a → ∀ b : ArithProgSpace M, (prog a b ∩ s).Nonempty) :
    ¬ s.Subsingleton := by
  obtain ⟨x, hx, hxs⟩ := hs 2 two_pos (mk 1 one_pos)
  obtain ⟨y, hy, hys⟩ := hs 2 two_pos (mk 2 two_pos)
  intro h
  rw [h hxs hys] at hx
  have := (Nat.ModEq.symm hx).trans hy
  norm_num [Nat.ModEq] at this

/-- Splitting each block between consecutive squares gives a partition into two
nondegenerate connected sets. -/
theorem not_biconnected (M : ModulusSet) : ¬ BiconnectedSpace (ArithProgSpace M) := by
  intro _
  have h₁ := fun a ha (b : ArithProgSpace M) ↦ (meets_squareBlocks_and_compl a ha b).1
  have h₂ := fun a ha (b : ArithProgSpace M) ↦ (meets_squareBlocks_and_compl a ha b).2
  exact (BiconnectedSpace.subsingleton_or_subsingleton (isPreconnected_of_meets_progressions h₁)
    (isPreconnected_of_meets_progressions h₂) disjoint_compl_right).elim
    (not_subsingleton_of_meets_progressions h₁) (not_subsingleton_of_meets_progressions h₂)

end TopologyByExample.ArithProgSpace

/-- The Golomb space is not biconnected. -/
theorem TopologyByExample.GolombSpace.not_biconnected : ¬ BiconnectedSpace GolombSpace :=
  ArithProgSpace.not_biconnected golombModuli

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BiconnectedPCoherent
section _Consolidated_002

/-!
# Biconnected P-spaces are coherent

Call `d ≠ a` a *partner* of `a` if `a` lies in the closure of `{d}`; then `{a, d}` is a
connected set with two points.

* In a biconnected space at most one point has infinitely many partners: two such points `a ≠ b`
  would give disjoint connected pairs `{a, d}` and `{b, d'}`.
* In a P-space, if `D` is a countably infinite subset of a compact set `K`, some `a ∈ K` has
  infinitely many partners in `D`. Otherwise each `a ∈ K` has an open neighbourhood, the
  intersection of the countably many complements of the closures `cl {d}` with `d ∈ D` not a
  partner, which meets `D` in a finite set; finitely many of these cover `K ⊇ D`.

Let `K₁, K₂` be compact. If `K₁ ∩ K₂` is infinite, the two facts give a common point `c` of `K₁`
and `K₂` with infinitely many partners. For each open `U ∋ c` the set `K₁ \ U` is finite: an
infinite countable subset of it would yield a point with infinitely many partners in it, which
must be `c`, whose partners lie in `U`. So every open cover of `K₁ ∩ K₂` has a finite subcover:
one member containing `c` and finitely many more. Hence `K₁ ∩ K₂` is compact, and a biconnected
P-space is coherent.

The declarations are in the namespace `TopologyByExample.BiconnectedPCoherent`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BiconnectedPCoherent

variable {X : Type*} [TopologicalSpace X]

/-- The partners of `a`: the points `d ≠ a` with `a` in the closure of `{d}`. -/
def partners (a : X) : Set X := {d | d ≠ a ∧ a ∈ closure ({d} : Set X)}

/-- A point and one of its partners form a preconnected set. -/
theorem isPreconnected_pair {a d : X} (h : a ∈ closure ({d} : Set X)) :
    IsPreconnected ({a, d} : Set X) :=
  isPreconnected_singleton.subset_closure (by simp)
    (insert_subset h (singleton_subset_iff.mpr (subset_closure rfl)))

/-- In a biconnected space at most one point has infinitely many partners. -/
theorem eq_of_infinite [BiconnectedSpace X] {a b : X} (ha : (partners a).Infinite)
    (hb : (partners b).Infinite) : a = b := by
  by_contra hab
  obtain ⟨d, ⟨hda, hd⟩, hdb⟩ := (ha.sdiff (finite_singleton b)).nonempty
  obtain ⟨d', ⟨hdb', hd'⟩, hd'ad⟩ := (hb.sdiff (toFinite ({a, d} : Set X))).nonempty
  simp only [mem_singleton_iff] at hdb
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at hd'ad
  have hdis : Disjoint ({a, d} : Set X) {b, d'} := by
    simp only [disjoint_insert_left, disjoint_singleton_left, mem_insert_iff,
      mem_singleton_iff, not_or]
    exact ⟨⟨hab, Ne.symm hd'ad.1⟩, hdb, Ne.symm hd'ad.2⟩
  rcases BiconnectedSpace.subsingleton_or_subsingleton (isPreconnected_pair hd)
    (isPreconnected_pair hd') hdis with h | h
  · exact hda (h (mem_insert_of_mem _ rfl) (mem_insert _ _))
  · exact hdb' (h (mem_insert_of_mem _ rfl) (mem_insert _ _))

/-- In a P-space a countably infinite subset of a compact set contains infinitely many partners
of some point of the compact set. -/
theorem exists_infinite_partners [PSpace X] {K D : Set X} (hK : IsCompact K) (hDK : D ⊆ K)
    (hDc : D.Countable) (hDi : D.Infinite) : ∃ a ∈ K, (partners a ∩ D).Infinite := by
  by_contra hne
  push Not at hne
  let W : X → Set X := fun a ↦ ⋂ d ∈ {d | d ∈ D ∧ a ∉ closure ({d} : Set X)},
    (closure ({d} : Set X))ᶜ
  have hWo (a : X) : IsOpen (W a) := isOpen_of_isGδ (IsGδ.biInter_of_isOpen
    (hDc.mono (sep_subset D fun d ↦ a ∉ closure ({d} : Set X)))
    fun _ _ ↦ isClosed_closure.isOpen_compl)
  have haW (a : X) : a ∈ W a := by
    simp only [W, mem_iInter₂]
    exact fun _ hd ↦ hd.2
  have hWD (a : X) : W a ∩ D ⊆ insert a (partners a ∩ D) := by
    rintro d ⟨hdW, hdD⟩
    by_cases hda : d = a
    · exact Or.inl hda
    refine Or.inr ⟨⟨hda, ?_⟩, hdD⟩
    by_contra hcl
    exact mem_iInter₂.mp hdW d ⟨hdD, hcl⟩ (subset_closure rfl)
  obtain ⟨t, htK, hcov⟩ := hK.elim_nhds_subcover W fun a _ ↦ (hWo a).mem_nhds (haW a)
  refine hDi ((t.finite_toSet.biUnion fun a ha ↦
    (hne a (htK a ha)).insert a).subset fun d hd ↦ ?_)
  obtain ⟨a, ha, hdW⟩ := mem_iUnion₂.mp (hcov (hDK hd))
  exact mem_biUnion ha (hWD a ⟨hdW, hd⟩)

/-- An infinite set contains a countably infinite subset. -/
theorem exists_countable_infinite {Y : Type*} {s : Set Y} (hs : s.Infinite) :
    ∃ D ⊆ s, D.Countable ∧ D.Infinite := by
  refine ⟨range fun n ↦ (hs.natEmbedding s n : Y), ?_, countable_range _,
    infinite_range_of_injective (Subtype.val_injective.comp (hs.natEmbedding s).injective)⟩
  rintro _ ⟨n, rfl⟩
  exact (hs.natEmbedding s n).property

/-- In a biconnected P-space, a compact set misses only finitely many points of each open set
around the point with infinitely many partners. -/
theorem finite_diff [BiconnectedSpace X] [PSpace X] {K U : Set X} {c : X} (hK : IsCompact K)
    (hc : (partners c).Infinite) (hU : IsOpen U) (hcU : c ∈ U) : (K \ U).Finite := by
  by_contra hinf
  obtain ⟨D, hDs, hDc, hDi⟩ := exists_countable_infinite hinf
  obtain ⟨a, -, ha⟩ := exists_infinite_partners hK (hDs.trans sdiff_subset) hDc hDi
  have hac : a = c := eq_of_infinite (ha.mono inter_subset_left) hc
  obtain ⟨d, ⟨-, hd⟩, hdD⟩ := ha.nonempty
  obtain ⟨y, hyU, hy⟩ := mem_closure_iff.mp hd U hU (hac ▸ hcU)
  rw [mem_singleton_iff] at hy
  exact (hDs hdD).2 (hy ▸ hyU)

/-- Every biconnected P-space is coherent. -/
theorem coherentSpace [BiconnectedSpace X] [PSpace X] : CoherentSpace X := by
  refine ⟨fun K₁ K₂ hK₁ _ hK₂ _ ↦ ?_⟩
  by_cases hfin : (K₁ ∩ K₂).Finite
  · exact hfin.isCompact
  obtain ⟨D, hDs, hDc, hDi⟩ := exists_countable_infinite hfin
  obtain ⟨a, haK, ha⟩ := exists_infinite_partners hK₁ (hDs.trans inter_subset_left) hDc hDi
  obtain ⟨b, hbK, hb⟩ := exists_infinite_partners hK₂ (hDs.trans inter_subset_right) hDc hDi
  have hab : a = b := eq_of_infinite (ha.mono inter_subset_left) (hb.mono inter_subset_left)
  have hc : (partners a).Infinite := ha.mono inter_subset_left
  refine isCompact_of_finite_subcover fun U hUo hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ⟨haK, hab ▸ hbK⟩)
  have hF : ((K₁ ∩ K₂) \ U i).Finite :=
    (finite_diff hK₁ hc (hUo i) hi).subset (sdiff_subset_sdiff_left inter_subset_left)
  obtain ⟨t, ht⟩ := hF.isCompact.elim_finite_subcover U hUo (sdiff_subset.trans hcov)
  classical
  refine ⟨insert i t, fun x hx ↦ ?_⟩
  by_cases hxU : x ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self i t) hxU
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht ⟨hx, hxU⟩)
    exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj

end TopologyByExample.BiconnectedPCoherent

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.BiconnectedProducts
section _Consolidated_003

/-!
# Biconnected products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A biconnected binary product has a factor with at most one point. -/
theorem subsingleton_or_subsingleton_of_biconnected_prod {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [BiconnectedSpace (X × Y)] :
    Subsingleton X ∨ Subsingleton Y := by
  by_contra! h
  let : Nontrivial X := h.1
  let : Nontrivial Y := h.2
  let : PreconnectedSpace X := preconnectedSpace_of_prod_left (Y := Y)
  obtain ⟨v, w, hvw⟩ := exists_pair_ne Y
  let f (y : Y) (x : X) : X × Y := (x, y)
  have hc (y : Y) : IsPreconnected (range (f y)) :=
    isPreconnected_range (continuous_id.prodMk continuous_const)
  have hd : Disjoint (range (f v)) (range (f w)) := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨z, h⟩
    exact hvw (congrArg Prod.snd h).symm
  have hn (y : Y) (hs : (range (f y)).Subsingleton) : False := by
    obtain ⟨x, z, hxz⟩ := exists_pair_ne X
    exact hxz (congrArg Prod.fst (hs (mem_range_self x) (mem_range_self z)))
  exact (BiconnectedSpace.subsingleton_or_subsingleton (hc v) (hc w) hd).elim (hn v) (hn w)

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.BiconnectedWellFiltered
section _Consolidated_004

/-!
# Biconnected spaces are well-filtered

A biconnected space is a connected space that contains no two disjoint connected sets with more
than one point each. Every such space is well-filtered; no separation axiom is assumed.

Suppose a filtered family `𝒦` of compact saturated sets and an open set `U` witness the contrary:
`⋂₀ 𝒦 ⊆ U`, yet no member of `𝒦` lies in `U`. Zorn's lemma gives an irreducible closed set `A`
disjoint from `U` that meets every member of `𝒦`, and `A` is not the closure of one of its points.
Call a set *big* if it contains a nonempty relatively open subset of `A`.

* A set whose complement is not big meets `A` in a dense subset of `A`, which is connected and has
  more than one point. As the space is biconnected, of a set and its complement one is big, and a
  set that is not big contains no connected set with more than one point.
* Hence every big set contains `K ∩ A` for some `K ∈ 𝒦`: otherwise a second application of Zorn's
  lemma gives an irreducible closed set that is not big and meets every member of `𝒦`; it is a
  single point, which then lies in `⋂₀ 𝒦 ⊆ U` and in `A`.
* The complements of the points are big and have an intersection that is not big. Take a family
  `𝒮` of big sets of least cardinality whose intersection `N` is not big, and index it by the
  initial ordinal of its cardinality. By recursion choose `M i ∈ 𝒦` with `M i ∩ A` inside the
  `i`-th member of `𝒮`, outside `N`, and inside `M j ∩ A` for all `j < i`; the intersection of
  the earlier traces is big because there are fewer of them than members of `𝒮`. The traces
  `M i ∩ A` form a decreasing family of nonempty compact sets with empty intersection.
* A decreasing family of nonempty sets indexed by a well-order, with empty intersection, is split
  by some set `E`: both `E` and its complement meet every member
  (`exists_forall_inter_nonempty_and_diff_nonempty`). One of the two is not big, so it lies in a
  closed set that is not big and meets every trace. A third application of Zorn's lemma gives a
  point in every trace, a contradiction.

## Main results

* `exists_forall_inter_nonempty_and_diff_nonempty`: the splitting lemma for well-ordered
  decreasing families.
* `BiconnectedSpace.wellFilteredSpace`: every biconnected space is well-filtered.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample

universe u

/-- A decreasing family of nonempty sets indexed by a well-order, with empty intersection, is
split by some set: the set and its complement both meet every member of the family. -/
theorem exists_forall_inter_nonempty_and_diff_nonempty {ι α : Type*} [LinearOrder ι]
    [WellFoundedLT ι] {T : ι → Set α} (hanti : Antitone T) (hne : ∀ i, (T i).Nonempty)
    (hempty : ∀ x, ∃ i, x ∉ T i) :
    ∃ E : Set α, ∀ i, (T i ∩ E).Nonempty ∧ (T i \ E).Nonempty := by
  -- `ρ x` is the least index whose set omits `x`.
  let ρ : α → ι := fun x ↦ wellFounded_lt.min {i | x ∉ T i} (hempty x)
  have hρ_notMem (x : α) : x ∉ T (ρ x) := wellFounded_lt.min_mem {i | x ∉ T i} (hempty x)
  have hρ_lt {x : α} {i : ι} (hx : x ∈ T i) : i < ρ x := by
    by_contra h
    exact hρ_notMem x (hanti (not_lt.1 h) hx)
  have hρ_mem {x : α} {i : ι} (hi : i < ρ x) : x ∈ T i := by
    by_contra h
    exact wellFounded_lt.not_lt_min {i | x ∉ T i} h hi
  -- `s i` is the least value of `ρ` on `T i`; it is the least value of `ρ` above `i`.
  let s : ι → ι := fun i ↦ wellFounded_lt.min (ρ '' T i) ((hne i).image ρ)
  have hs_mem (i : ι) : ∃ x ∈ T i, ρ x = s i :=
    wellFounded_lt.min_mem (ρ '' T i) ((hne i).image ρ)
  have hs_le {i : ι} {x : α} (hx : x ∈ T i) : s i ≤ ρ x :=
    not_lt.1 (wellFounded_lt.not_lt_min (ρ '' T i) (mem_image_of_mem ρ hx))
  have hs_lt (i : ι) : i < s i := by
    obtain ⟨x, hx, hxs⟩ := hs_mem i
    exact hxs ▸ hρ_lt hx
  have hs_strict {j₁ j₂ : ι} (h₂ : j₂ ∈ range ρ) (hlt : j₁ < j₂) : s j₁ < s j₂ := by
    obtain ⟨y, rfl⟩ := h₂
    exact (hs_le (hρ_mem hlt)).trans_lt (hs_lt _)
  have hs_inj {j₁ j₂ : ι} (h₁ : j₁ ∈ range ρ) (h₂ : j₂ ∈ range ρ) (h : s j₁ = s j₂) :
      j₁ = j₂ := by
    rcases lt_trichotomy j₁ j₂ with hlt | heq | hgt
    · exact absurd h (hs_strict h₂ hlt).ne
    · exact heq
    · exact absurd h (hs_strict h₁ hgt).ne'
  -- A predicate on the indices that `s` flips on the range of `ρ`.
  obtain ⟨P, hP⟩ : ∃ P : ι → Prop, ∀ m, P m ↔ ∀ j, j < m → j ∈ range ρ → s j = m → ¬P j :=
    ⟨wellFounded_lt.fix fun m ih ↦ ∀ j (hj : j < m), j ∈ range ρ → s j = m → ¬ih j hj,
      fun m ↦ by rw [WellFounded.fix_eq]⟩
  have hPs {j : ι} (hj : j ∈ range ρ) : P (s j) ↔ ¬P j := by
    rw [hP (s j)]
    refine ⟨fun h ↦ h j (hs_lt j) hj rfl, fun h j' _ hj' hjj' ↦ ?_⟩
    rwa [hs_inj hj' hj hjj']
  refine ⟨{x | P (ρ x)}, fun i ↦ ?_⟩
  obtain ⟨x, hx, hxs⟩ := hs_mem i
  obtain ⟨x', hx', hxs'⟩ := hs_mem (s i)
  have hx'i : x' ∈ T i := hanti (hs_lt i).le hx'
  have hsi : s i ∈ range ρ := ⟨x, hxs⟩
  by_cases h : P (s i)
  · refine ⟨⟨x, hx, ?_⟩, ⟨x', hx'i, ?_⟩⟩
    · rwa [mem_ofPred_eq, hxs]
    · rw [mem_ofPred_eq, hxs']
      exact fun h' ↦ (hPs hsi).1 h' h
  · refine ⟨⟨x', hx'i, ?_⟩, ⟨x, hx, ?_⟩⟩
    · rw [mem_ofPred_eq, hxs']
      exact (hPs hsi).2 h
    · rwa [mem_ofPred_eq, hxs]

variable {X : Type u} [TopologicalSpace X]

/-- Every biconnected space is well-filtered. -/
theorem BiconnectedSpace.wellFilteredSpace [BiconnectedSpace X] : WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦 U hU hsub := by
    by_contra hcon
    push Not at hcon
    have hmeetU : ∀ K ∈ 𝒦, (K ∩ Uᶜ).Nonempty := fun K hK ↦ by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty] at hempty
      exact hcon K hK (sdiff_eq_empty.1 hempty)
    obtain ⟨A, hAU, hAcl, hAirr, hAmeet⟩ :=
      exists_irreducible_closed_inter_nonempty h𝒦ne h𝒦dir h𝒦 hU.isClosed_compl hmeetU
    -- A point common to all members of `𝒦` cannot lie in `A`.
    have hcommon {c : X} (hcA : c ∈ A) (hc : ∀ K ∈ 𝒦, c ∈ K) : False := hAU hcA (hsub hc)
    -- `A` is not the closure of one of its points.
    have hgen {a : X} (haA : a ∈ A) (hsubA : A ⊆ closure {a}) : False :=
      hcommon haA fun K hK ↦ by
        obtain ⟨y, hyK, hyA⟩ := hAmeet K hK
        exact isSaturated_iff_forall_specLE.1 (h𝒦 K hK).2 y hyK a (hsubA hyA)
    -- A set is big if it contains a nonempty relatively open subset of `A`.
    let Big : Set X → Prop := fun D ↦ ∃ O, IsOpen O ∧ (A ∩ O).Nonempty ∧ A ∩ O ⊆ D
    have big_inter {D D' : Set X} (h : Big D) (h' : Big D') : Big (D ∩ D') := by
      obtain ⟨O, hO, hne, hOD⟩ := h
      obtain ⟨O', hO', hne', hOD'⟩ := h'
      exact ⟨O ∩ O', hO.inter hO', hAirr.2 O O' hO hO' hne hne',
        fun x hx ↦ ⟨hOD ⟨hx.1, hx.2.1⟩, hOD' ⟨hx.1, hx.2.2⟩⟩⟩
    have big_univ : Big univ := ⟨univ, isOpen_univ, by simpa using hAirr.1, subset_univ _⟩
    have big_nonempty {D : Set X} (h : Big D) : D.Nonempty := by
      obtain ⟨O, -, ⟨x, hx⟩, hOD⟩ := h
      exact ⟨x, hOD hx⟩
    have not_big_of_disjoint {D D' : Set X} (h : Big D) (hd : Disjoint D D') : ¬Big D' :=
      fun h' ↦ by
        obtain ⟨x, hx⟩ := big_nonempty (big_inter h h')
        exact Set.disjoint_left.1 hd hx.1 hx.2
    -- If the complement of `D` is not big then `A ∩ D` is dense in `A`.
    have dense_part (D : Set X) (hD : ¬Big Dᶜ) :
        IsPreconnected (A ∩ D) ∧ ¬(A ∩ D).Subsingleton := by
      have hdense (O : Set X) (hO : IsOpen O) (hne : (A ∩ O).Nonempty) : ∃ z ∈ A ∩ O, z ∈ D := by
        by_contra h
        push Not at h
        exact hD ⟨O, hO, hne, h⟩
      refine ⟨IsPreirreducible.isPreconnected ?_, fun hss ↦ ?_⟩
      · rintro u v hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
        obtain ⟨z, hz, hzD⟩ := hdense (u ∩ v) (hu.inter hv)
          (hAirr.2 u v hu hv ⟨x, hx.1, hxu⟩ ⟨y, hy.1, hyv⟩)
        exact ⟨z, ⟨hz.1, hzD⟩, hz.2⟩
      · obtain ⟨z, hz, hzD⟩ := hdense univ isOpen_univ (by simpa using hAirr.1)
        refine hgen hz.1 fun y hy ↦ mem_closure_iff.2 fun o ho hyo ↦ ?_
        obtain ⟨w, hw, hwD⟩ := hdense o ho ⟨y, hy, hyo⟩
        have hwz : w = z := hss ⟨hw.1, hwD⟩ ⟨hz.1, hzD⟩
        exact ⟨z, hwz ▸ hw.2, rfl⟩
    have big_or (D : Set X) : Big D ∨ Big Dᶜ := by
      by_contra h
      push Not at h
      obtain ⟨hP, hPn⟩ := dense_part D h.2
      obtain ⟨hQ, hQn⟩ := dense_part Dᶜ (by rw [compl_compl]; exact h.1)
      have hd : Disjoint (A ∩ D) (A ∩ Dᶜ) := Set.disjoint_left.2 fun x hx hx' ↦ hx'.2 hx.2
      rcases BiconnectedSpace.subsingleton_or_subsingleton hP hQ hd with h | h
      exacts [hPn h, hQn h]
    have subsingleton_of_not_big {D : Set X} (hD : ¬Big D) (hpre : IsPreconnected D) :
        D.Subsingleton := by
      obtain ⟨hQ, hQn⟩ := dense_part Dᶜ (by rwa [compl_compl])
      have hd : Disjoint D (A ∩ Dᶜ) := Set.disjoint_left.2 fun x hx hx' ↦ hx'.2 hx
      exact (BiconnectedSpace.subsingleton_or_subsingleton hpre hQ hd).resolve_right hQn
    -- An irreducible closed set that is not big cannot meet every member of a family of
    -- subsets of `A` unless the family has a common point.
    have exists_common {ℱ : Set (Set X)} (hℱne : ℱ.Nonempty) (hℱdir : DirectedOn (· ⊇ ·) ℱ)
        (hℱ : ∀ K ∈ ℱ, IsCompact K) {O : Set X} (hO : IsOpen O) (hne : (A ∩ O).Nonempty)
        (hmeet : ∀ K ∈ ℱ, (K ∩ (A ∩ Oᶜ)).Nonempty) : ∃ c ∈ A, ∀ K ∈ ℱ, c ∈ K := by
      obtain ⟨B, hBsub, -, hBirr, hBmeet⟩ := exists_irreducible_closed_inter_nonempty_of_isCompact
        hℱne hℱdir hℱ (hAcl.inter hO.isClosed_compl) hmeet
      have hBnb : ¬Big B := not_big_of_disjoint ⟨O, hO, hne, inter_subset_right⟩
        (Set.disjoint_left.2 fun x hxO hxB ↦ (hBsub hxB).2 hxO)
      have hBss : B.Subsingleton := subsingleton_of_not_big hBnb hBirr.2.isPreconnected
      obtain ⟨c, hc⟩ := hBirr.1
      refine ⟨c, (hBsub hc).1, fun K hK ↦ ?_⟩
      obtain ⟨y, hyK, hyB⟩ := hBmeet K hK
      exact hBss hyB hc ▸ hyK
    -- Every big set contains the trace on `A` of a member of `𝒦`.
    have exists_trace_subset {D : Set X} (h : Big D) : ∃ K ∈ 𝒦, K ∩ A ⊆ D := by
      obtain ⟨O, hO, hne, hOD⟩ := h
      by_contra hno
      push Not at hno
      have hmeet : ∀ K ∈ 𝒦, (K ∩ (A ∩ Oᶜ)).Nonempty := fun K hK ↦ by
        by_contra hempty
        refine hno K hK fun x hx ↦ hOD ⟨hx.2, ?_⟩
        by_contra hxO
        exact hempty ⟨x, hx.1, hx.2, hxO⟩
      obtain ⟨c, hcA, hc⟩ := exists_common h𝒦ne h𝒦dir (fun K hK ↦ (h𝒦 K hK).1) hO hne hmeet
      exact hcommon hcA hc
    have big_trace {K : Set X} (hK : K ∈ 𝒦) : Big (K ∩ A) := by
      refine (big_or (K ∩ A)).resolve_right fun h ↦ ?_
      obtain ⟨K', hK', hsub'⟩ := exists_trace_subset h
      obtain ⟨K'', hK'', h1, h2⟩ := h𝒦dir K hK K' hK'
      obtain ⟨x, hxK, hxA⟩ := hAmeet K'' hK''
      exact hsub' ⟨h2 hxK, hxA⟩ ⟨h1 hxK, hxA⟩
    have big_compl_singleton (a : X) : Big {a}ᶜ := by
      refine (big_or {a}ᶜ).resolve_right fun h ↦ ?_
      rw [compl_compl] at h
      obtain ⟨O, hO, ⟨b, hb⟩, hOa⟩ := h
      obtain rfl : b = a := hOa hb
      refine hgen hb.1 fun y hy ↦ mem_closure_iff.2 fun o ho hyo ↦ ?_
      obtain ⟨z, hz⟩ := hAirr.2 O o hO ho ⟨b, hb⟩ ⟨y, hy, hyo⟩
      have hzb : z = b := hOa ⟨hz.1, hz.2.1⟩
      exact ⟨b, hzb ▸ hz.2.2, rfl⟩
    -- A family of big sets of least cardinality whose intersection is not big.
    let Bad : Set (Set (Set X)) := {𝒮 | (∀ S ∈ 𝒮, Big S) ∧ ¬Big (⋂₀ 𝒮)}
    have hBad : Bad.Nonempty := by
      refine ⟨range fun a : X ↦ ({a}ᶜ : Set X), ?_, fun h ↦ ?_⟩
      · rintro _ ⟨a, rfl⟩
        exact big_compl_singleton a
      · obtain ⟨x, hx⟩ := big_nonempty h
        exact hx _ ⟨x, rfl⟩ rfl
    obtain ⟨𝒮, h𝒮, h𝒮min⟩ : ∃ 𝒮 ∈ Bad, ∀ 𝒮' ∈ Bad, #𝒮 ≤ #𝒮' :=
      ⟨Function.argminOn (fun 𝒮 : Set (Set X) ↦ #𝒮) Bad hBad, Function.argminOn_mem _ _ hBad,
        fun 𝒮' h' ↦ Function.argminOn_le (fun 𝒮 : Set (Set X) ↦ #𝒮) Bad h'⟩
    have hsmall (𝒮' : Set (Set X)) (h' : ∀ S ∈ 𝒮', Big S) (hlt : #𝒮' < #𝒮) : Big (⋂₀ 𝒮') := by
      by_contra hnb
      exact (h𝒮min 𝒮' ⟨h', hnb⟩).not_gt hlt
    have hNnb : ¬Big (⋂₀ 𝒮) := h𝒮.2
    have hNc : Big (⋂₀ 𝒮)ᶜ := (big_or _).resolve_left hNnb
    -- Index the family by the initial ordinal of its cardinality.
    obtain ⟨e⟩ : Nonempty ((#𝒮).ord.ToType ≃ 𝒮) := Cardinal.eq.1 (mk_ord_toType _)
    have hIio (i : (#𝒮).ord.ToType) : #(Iio i) < #𝒮 := by
      have h := mk_Iio_lt i (by simp)
      rwa [mk_ord_toType] at h
    have hι : Nonempty (#𝒮).ord.ToType := by
      by_contra hemp
      rw [not_nonempty_iff] at hemp
      have h𝒮e : 𝒮 = ∅ := eq_empty_of_forall_notMem fun S hS ↦ hemp.false (e.symm ⟨S, hS⟩)
      exact hNnb (by rw [h𝒮e, sInter_empty]; exact big_univ)
    -- The recursion step.
    have key (i : (#𝒮).ord.ToType) (f : ∀ j, j < i → Set X) (hf : ∀ j hj, f j hj ∈ 𝒦) :
        ∃ K, K ∈ 𝒦 ∧ K ∩ A ⊆ (e i : Set X) ∩ (⋂₀ 𝒮)ᶜ ∧ ∀ j hj, K ∩ A ⊆ f j hj := by
      have hfam : Big (⋂₀ range fun j : Iio i ↦ f j j.property ∩ A) := by
        refine hsmall _ ?_ (mk_range_le.trans_lt (hIio i))
        rintro _ ⟨j, rfl⟩
        exact big_trace (hf j j.property)
      obtain ⟨K, hK, hKsub⟩ :=
        exists_trace_subset (big_inter (big_inter (h𝒮.1 _ (e i).property) hNc) hfam)
      exact ⟨K, hK, fun x hx ↦ (hKsub hx).1,
        fun j hj x hx ↦ ((hKsub hx).2 _ ⟨⟨j, hj⟩, rfl⟩).1⟩
    classical
    obtain ⟨M, hMeq⟩ : ∃ M : (#𝒮).ord.ToType → Set X, ∀ i, M i =
        if h : ∃ K, K ∈ 𝒦 ∧ K ∩ A ⊆ (e i : Set X) ∩ (⋂₀ 𝒮)ᶜ ∧ ∀ j, j < i → K ∩ A ⊆ M j
        then h.choose else ∅ := by
      exact ⟨wellFounded_lt.fix fun i f ↦
        if h : ∃ K, K ∈ 𝒦 ∧ K ∩ A ⊆ (e i : Set X) ∩ (⋂₀ 𝒮)ᶜ ∧ ∀ j hj, K ∩ A ⊆ f j hj
        then h.choose else ∅, fun i ↦ WellFounded.fix_eq _ _ i⟩
    have hM (i : (#𝒮).ord.ToType) :
        M i ∈ 𝒦 ∧ M i ∩ A ⊆ (e i : Set X) ∩ (⋂₀ 𝒮)ᶜ ∧ ∀ j, j < i → M i ∩ A ⊆ M j := by
      induction i using WellFoundedLT.induction with
      | ind i ih =>
        have h := key i (fun j _ ↦ M j) fun j hj ↦ (ih j hj).1
        rw [hMeq i, dite_eq_left h]
        exact h.choose_spec
    -- The traces form a decreasing family of nonempty compact sets with empty intersection.
    let T : (#𝒮).ord.ToType → Set X := fun i ↦ M i ∩ A
    have hTanti : Antitone T := fun i j hij x hx ↦ by
      rcases hij.eq_or_lt with rfl | hlt
      · exact hx
      · exact ⟨(hM j).2.2 i hlt hx, hx.2⟩
    have hTne (i : (#𝒮).ord.ToType) : (T i).Nonempty := hAmeet _ (hM i).1
    have hTempty (x : X) : ∃ i, x ∉ T i := by
      by_contra h
      push Not at h
      obtain ⟨i⟩ := hι
      refine ((hM i).2.1 (h i)).2 fun S hS ↦ ?_
      obtain ⟨j, hj⟩ := e.surjective ⟨S, hS⟩
      have hxj : x ∈ (e j : Set X) := ((hM j).2.1 (h j)).1
      rwa [hj] at hxj
    obtain ⟨E, hE⟩ := exists_forall_inter_nonempty_and_diff_nonempty hTanti hTne hTempty
    obtain ⟨E', hE'nb, hE'meet⟩ : ∃ E' : Set X, ¬Big E' ∧ ∀ i, (T i ∩ E').Nonempty := by
      rcases big_or E with h | h
      · exact ⟨Eᶜ, not_big_of_disjoint h disjoint_compl_right, fun i ↦ (hE i).2⟩
      · exact ⟨E, not_big_of_disjoint h disjoint_compl_left, fun i ↦ (hE i).1⟩
    obtain ⟨O, hO, hOne, hOsub⟩ := (big_or E').resolve_left hE'nb
    have hTdir : DirectedOn (· ⊇ ·) (range T) := by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
      exact ⟨T (max i j), ⟨_, rfl⟩, hTanti (le_max_left i j), hTanti (le_max_right i j)⟩
    have hTcomp : ∀ K ∈ range T, IsCompact K := by
      rintro _ ⟨i, rfl⟩
      exact (h𝒦 _ (hM i).1).1.inter_right hAcl
    have hTmeet : ∀ K ∈ range T, (K ∩ (A ∩ Oᶜ)).Nonempty := by
      rintro _ ⟨i, rfl⟩
      obtain ⟨x, hxT, hxE⟩ := hE'meet i
      exact ⟨x, hxT, hxT.2, fun hxO ↦ hOsub ⟨hxT.2, hxO⟩ hxE⟩
    obtain ⟨c, -, hc⟩ := exists_common (range_nonempty T) hTdir hTcomp hO hOne hTmeet
    obtain ⟨i, hi⟩ := hTempty c
    exact hi (hc _ ⟨i, rfl⟩)

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CantorBendixsonRank
section _Consolidated_005

/-!
# Finite Cantor–Bendixson rank

For a subset `s` of a topological space `X`, the *derived set* `cbDerivedSet s` is the set of
points of `s` that are not isolated in `s`, i.e. `{x ∈ s | x ∈ closure (s \ {x})}`. Iterating
`cbDerivedSet` finitely many times defines `cbDerivedSetIter n s`.

A space `X` has *finite Cantor–Bendixson rank* (`FiniteCantorBendixsonRankSpace X`) if
`cbDerivedSetIter n Set.univ = ∅` for some `n : ℕ`.

## Main statements

* `TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff`: homeomorphism invariance.
* `TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology`: every discrete space has
  finite Cantor–Bendixson rank.
* `TopologyByExample.finiteCantorBendixsonRankSpace_of_finite_of_t0Space`: every finite `T₀` space
  has finite Cantor–Bendixson rank.
* `TopologyByExample.scatteredSpace_of_finiteCantorBendixsonRankSpace`: every space of finite
  Cantor–Bendixson rank is scattered.
* `TopologyByExample.zeroDimensionalSpace_of_regularSpace_of_normalSpace_of_finiteCBRank`: every
  regular, normal space of finite Cantor–Bendixson rank is zero-dimensional.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The Cantor–Bendixson derived set of `s`: the points of `s` that are not isolated in `s`. -/
def cbDerivedSet (s : Set X) : Set X :=
  {x ∈ s | x ∈ closure (s \ {x})}

/-- The `n`-th iterated Cantor–Bendixson derived set of `s`. -/
def cbDerivedSetIter : ℕ → Set X → Set X
  | 0, s => s
  | n + 1, s => cbDerivedSet (cbDerivedSetIter n s)

/-- A topological space has *finite Cantor–Bendixson rank* if some finite iterate of the derived
set of `Set.univ` is empty. -/
@[mk_iff]
class FiniteCantorBendixsonRankSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Some finite derived set is empty. -/
  exists_cbDerivedSetIter_eq_empty : ∃ n : ℕ, cbDerivedSetIter n (univ : Set X) = ∅

private theorem cbDerivedSet_subset (s : Set X) : cbDerivedSet s ⊆ s :=
  fun _ hx ↦ hx.1

private theorem cbDerivedSetIter_succ_eq (k : ℕ) (s : Set X) :
    cbDerivedSetIter (k + 1) s = cbDerivedSetIter k (cbDerivedSet s) := by
  induction k with
  | zero => rfl
  | succ m hm =>
    change cbDerivedSet (cbDerivedSetIter (m + 1) s) =
      cbDerivedSet (cbDerivedSetIter m (cbDerivedSet s))
    rw [hm]

private theorem cbDerivedSet_image (e : X ≃ₜ Y) (s : Set X) :
    cbDerivedSet (e '' s) = e '' cbDerivedSet s := by
  ext y
  obtain ⟨x, rfl⟩ := e.surjective y
  simp only [cbDerivedSet, mem_ofPred_eq, mem_image, e.injective.eq_iff, exists_eq_right]
  refine and_congr Iff.rfl ?_
  have hdiff : e '' s \ {e x} = e '' (s \ {x}) := by
    ext z
    obtain ⟨w, rfl⟩ := e.surjective z
    simp [e.injective.eq_iff]
  rw [hdiff, ← e.image_closure]
  exact ⟨fun ⟨w, hw, hwx⟩ ↦ e.injective hwx ▸ hw, fun hx ↦ ⟨x, hx, rfl⟩⟩

private theorem cbDerivedSetIter_image (e : X ≃ₜ Y) (n : ℕ) (s : Set X) :
    cbDerivedSetIter n (e '' s) = e '' cbDerivedSetIter n s := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change cbDerivedSet (cbDerivedSetIter n (e '' s)) = e '' cbDerivedSet (cbDerivedSetIter n s)
    rw [ih, cbDerivedSet_image]

/-- Homeomorphism invariance of `FiniteCantorBendixsonRankSpace`. -/
theorem Homeomorph.finiteCantorBendixsonRankSpace_iff (e : X ≃ₜ Y) :
    FiniteCantorBendixsonRankSpace X ↔ FiniteCantorBendixsonRankSpace Y := by
  rw [TopologyByExample.finiteCantorBendixsonRankSpace_iff,
    TopologyByExample.finiteCantorBendixsonRankSpace_iff]
  refine exists_congr fun n ↦ ?_
  have huniv : (univ : Set Y) = e '' (univ : Set X) := by
    rw [image_univ, e.range_coe]
  rw [huniv, cbDerivedSetIter_image, image_eq_empty]

/-- Every discrete space has finite Cantor–Bendixson rank (at most `1`). -/
theorem finiteCantorBendixsonRankSpace_of_discreteTopology [DiscreteTopology X] :
    FiniteCantorBendixsonRankSpace X := by
  refine ⟨1, ?_⟩
  ext x
  simp only [cbDerivedSetIter, cbDerivedSet, mem_ofPred_eq, mem_univ, true_and, mem_empty_iff_false,
    iff_false]
  rw [(isClosed_discrete _).closure_eq]
  simp

/-- Every space of finite Cantor–Bendixson rank is scattered. -/
theorem scatteredSpace_of_finiteCantorBendixsonRankSpace [FiniteCantorBendixsonRankSpace X] :
    ScatteredSpace X := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  have hsub : ∀ k : ℕ, s ⊆ cbDerivedSetIter k (univ : Set X) := by
    intro k
    induction k with
    | zero => exact subset_univ s
    | succ k ih =>
      intro x hxs
      refine ⟨ih hxs, ?_⟩
      have hacc : x ∈ closure (s \ {x}) := by
        rw [mem_closure_iff_nhds]
        intro U hU
        obtain ⟨y, ⟨hyU, hys⟩, hyx⟩ := accPt_iff_nhds.mp (hs x hxs) U hU
        exact ⟨y, hyU, hys, hyx⟩
      exact closure_mono (sdiff_subset_sdiff_left ih) hacc
  exact subset_empty_iff.mp (hn ▸ hsub n)

/-- Every finite `T₀` space has finite Cantor–Bendixson rank. -/
theorem finiteCantorBendixsonRankSpace_of_finite_of_t0Space [Finite X] [T0Space X] :
    FiniteCantorBendixsonRankSpace X := by
  cases nonempty_fintype X
  have : ScatteredSpace X := inferInstance
  suffices h : ∀ (k : ℕ) (s : Set X), s.ncard ≤ k → cbDerivedSetIter k s = ∅ by
    exact ⟨Fintype.card X, h (Fintype.card X) univ (by simp)⟩
  intro k
  induction k with
  | zero =>
    intro s hs
    have : s = ∅ := (Set.ncard_eq_zero (Set.toFinite s)).mp (Nat.eq_zero_of_le_zero hs)
    simpa [cbDerivedSetIter] using this
  | succ k ih =>
    intro s hs
    rcases s.eq_empty_or_nonempty with rfl | hne
    · have hemp : cbDerivedSet (∅ : Set X) = ∅ := by simp [cbDerivedSet]
      rw [cbDerivedSetIter_succ_eq, hemp]
      exact ih ∅ (by simp)
    · obtain ⟨x, hxs, U, hU, hUs⟩ := scatteredSpace_iff_exists_isolated.mp ‹_› s hne
      have hx_not : x ∉ cbDerivedSet s := by
        rintro ⟨-, hxcl⟩
        obtain ⟨y, hyU, hys, hyx⟩ := mem_closure_iff_nhds.mp hxcl U hU
        exact hyx (mem_singleton_iff.mp (hUs ⟨hyU, hys⟩))
      have hssub : cbDerivedSet s ⊂ s :=
        ssubset_iff_subset_ne.mpr ⟨cbDerivedSet_subset s, fun heq ↦ hx_not (heq.symm ▸ hxs)⟩
      have hlt : (cbDerivedSet s).ncard < s.ncard := Set.ncard_lt_ncard hssub (Set.toFinite s)
      rw [cbDerivedSetIter_succ_eq]
      exact ih (cbDerivedSet s) (Nat.le_of_lt_succ (lt_of_lt_of_le hlt hs))

/-- A point lies outside `cbDerivedSet univ` if and only if its singleton is open. -/
private theorem not_mem_cbDerivedSet_univ_iff_isOpen_singleton {x : X} :
    x ∉ cbDerivedSet (univ : Set X) ↔ IsOpen ({x} : Set X) := by
  simp only [cbDerivedSet, mem_ofPred_eq, mem_univ, true_and, mem_closure_iff_nhds]
  constructor
  · intro h
    push Not at h
    obtain ⟨U, hU, hdisj⟩ := h
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
    have heq : V = {x} := by
      refine subset_antisymm (fun y hyV ↦ ?_) (singleton_subset_iff.mpr hxV)
      by_contra hyx
      exact (Set.eq_empty_iff_forall_notMem.mp hdisj) y ⟨hVU hyV, mem_univ y, hyx⟩
    exact heq ▸ hVo
  · intro hopen h
    obtain ⟨y, hyx, -, hyne⟩ := h {x} (hopen.mem_nhds rfl)
    exact hyne (mem_singleton_iff.mp hyx)

/-- `cbDerivedSet univ` is always closed. -/
private theorem isClosed_cbDerivedSet_univ : IsClosed (cbDerivedSet (univ : Set X)) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hxopen : IsOpen ({x} : Set X) := not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hx
  exact ⟨{x}, singleton_subset_iff.mpr hx, hxopen, rfl⟩

/-- For any subset `D` of `X`, the derived set inside the subtype `D` corresponds to `cbDerivedSet`
in `X`. -/
private theorem cbDerivedSet_subtype_val {D : Set X} (s : Set D) :
    Subtype.val '' cbDerivedSet s = cbDerivedSet (Subtype.val '' s) := by
  ext x
  constructor
  · rintro ⟨⟨x, hxD⟩, ⟨hxs, hxcl⟩, rfl⟩
    refine ⟨⟨⟨x, hxD⟩, hxs, rfl⟩, ?_⟩
    rw [mem_closure_iff]
    intro U hUo hxU
    have hpre : IsOpen (Subtype.val ⁻¹' U : Set D) := hUo.preimage continuous_subtypeVal
    obtain ⟨y, hyU, hys, hyx⟩ := mem_closure_iff.mp hxcl _ hpre hxU
    exact ⟨y.val, hyU, ⟨y, hys, rfl⟩, fun h ↦ hyx (Subtype.ext h)⟩
  · rintro ⟨⟨⟨x, hxD⟩, hxs, rfl⟩, hxcl⟩
    refine ⟨⟨x, hxD⟩, ⟨hxs, ?_⟩, rfl⟩
    rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨y, hyW, ⟨z, hzs, rfl⟩, hzx⟩ := mem_closure_iff.mp hxcl W hWo hxU
    exact ⟨z, hyW, hzs, fun h ↦ hzx (congrArg Subtype.val h)⟩

private theorem cbDerivedSetIter_subtype_val {D : Set X} (n : ℕ) (s : Set D) :
    Subtype.val '' cbDerivedSetIter n s = cbDerivedSetIter n (Subtype.val '' s) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change Subtype.val '' cbDerivedSet (cbDerivedSetIter n s) =
      cbDerivedSet (cbDerivedSetIter n (Subtype.val '' s))
    rw [cbDerivedSet_subtype_val, ih]

/-- A closed subspace of a normal space is normal. -/
private theorem normalSpace_of_isClosed {D : Set X} [NormalSpace X] (hD : IsClosed D) :
    NormalSpace D := by
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  have hs' : IsClosed (Subtype.val '' s) := hD.isClosedEmbedding_subtypeVal.isClosedMap _ hs
  have ht' : IsClosed (Subtype.val '' t) := hD.isClosedEmbedding_subtypeVal.isClosedMap _ ht
  have hdisj : Disjoint (Subtype.val '' s) (Subtype.val '' t) :=
    Set.disjoint_image_of_injective Subtype.val_injective hst
  obtain ⟨U, V, hUo, hVo, hsU, htV, hUV⟩ := normal_separation hs' ht' hdisj
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hUo.preimage continuous_subtypeVal,
    hVo.preimage continuous_subtypeVal, fun a ha ↦ hsU ⟨a, ha, rfl⟩,
    fun b hb ↦ htV ⟨b, hb, rfl⟩, hUV.preimage Subtype.val⟩

/-- Every regular, normal space of finite Cantor–Bendixson rank is zero-dimensional. -/
theorem zeroDimensionalSpace_of_regularSpace_of_normalSpace_of_finiteCBRank
    [RegularSpace X] [NormalSpace X] [FiniteCantorBendixsonRankSpace X] :
    ZeroDimensionalSpace X := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  suffices h : ∀ (n : ℕ) (Y : Type _) [TopologicalSpace Y] [RegularSpace Y] [NormalSpace Y],
      cbDerivedSetIter n (univ : Set Y) = ∅ → ZeroDimensionalSpace Y from
    h n X hn
  intro n
  induction n with
  | zero =>
    intro Y _ _ _ h0
    have : IsEmpty Y := ⟨fun y ↦ by
      have : y ∈ (∅ : Set Y) := h0 ▸ mem_univ y
      exact this⟩
    exact inferInstance
  | succ n ih =>
    intro Y _ _ _ hn1
    let D : Set Y := cbDerivedSet (univ : Set Y)
    have hD_closed : IsClosed D := isClosed_cbDerivedSet_univ
    have : RegularSpace D := inferInstance
    have : NormalSpace D := normalSpace_of_isClosed hD_closed
    have hDn : cbDerivedSetIter n (univ : Set D) = ∅ := by
      have himg : Subtype.val '' cbDerivedSetIter n (univ : Set D) = ∅ := by
        rw [cbDerivedSetIter_subtype_val, Subtype.coe_image_univ, ← cbDerivedSetIter_succ_eq, hn1]
      exact image_eq_empty.mp himg
    have hD_zd : ZeroDimensionalSpace D := ih D hDn
    rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
    intro x
    refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨W, ⟨hWclop, hxW⟩, hWs⟩ ↦
      hWclop.isOpen.mem_nhds hxW |> fun h ↦ Filter.mem_of_superset h hWs⟩⟩
    obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
    by_cases hxD : x ∈ D
    · obtain ⟨C, ⟨hCnhds, hCcl⟩, hCU⟩ := (closed_nhds_basis x).mem_iff.mp (hUo.mem_nhds hxU)
      obtain ⟨V, hVC, hVo, hxV⟩ := mem_nhds_iff.mp hCnhds
      have hVclU : closure V ⊆ U := (closure_minimal hVC hCcl).trans hCU
      have hVD_open : IsOpen (Subtype.val ⁻¹' V : Set D) := hVo.preimage continuous_subtypeVal
      obtain ⟨K, ⟨hKclop, hxK⟩, hKsub⟩ :=
        (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp hD_zd ⟨x, hxD⟩).mem_iff.mp
          (hVD_open.mem_nhds hxV)
      let K' : Set Y := Subtype.val '' K
      let L' : Set Y := Subtype.val '' Kᶜ
      have hK'_closed : IsClosed K' :=
        hD_closed.isClosedEmbedding_subtypeVal.isClosedMap _ hKclop.isClosed
      have hL'_closed : IsClosed L' :=
        hD_closed.isClosedEmbedding_subtypeVal.isClosedMap _ hKclop.isOpen.isClosed_compl
      have hdisj : Disjoint K' (L' ∪ Vᶜ) := by
        rw [Set.disjoint_left]
        rintro z ⟨w, hwK, rfl⟩ (⟨w', hw'K, heq⟩ | hzVc)
        · exact hw'K ((Subtype.ext heq) ▸ hwK)
        · exact hzVc (hKsub hwK)
      obtain ⟨G, H, hGo, hHo, hKG, hLVH, hGH⟩ :=
        normal_separation hK'_closed (hL'_closed.union hVo.isClosed_compl) hdisj
      have hxG : x ∈ G := hKG ⟨⟨x, hxD⟩, hxK, rfl⟩
      have hGU : G ⊆ U := fun z hzG ↦ by
        have hz_notH : z ∉ H := Set.disjoint_left.mp hGH hzG
        have hzV : z ∈ V := by_contra fun hzVc ↦ hz_notH (hLVH (Or.inr hzVc))
        exact hVclU (subset_closure hzV)
      have hG_closed : IsClosed G := by
        rw [← closure_eq_iff_isClosed]
        refine subset_antisymm (fun z hzcl ↦ ?_) subset_closure
        by_cases hzD : z ∈ D
        · have hz_notH : z ∉ H := fun hzH ↦ by
            obtain ⟨w, hwH, hwG⟩ := mem_closure_iff.mp hzcl H hHo hzH
            exact Set.disjoint_left.mp hGH hwG hwH
          have hzK : ⟨z, hzD⟩ ∈ K := by_contra fun hzKc ↦
            hz_notH (hLVH (Or.inl ⟨⟨z, hzD⟩, hzKc, rfl⟩))
          exact hKG ⟨⟨z, hzD⟩, hzK, rfl⟩
        · have hz_open : IsOpen ({z} : Set Y) :=
            not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hzD
          obtain ⟨w, hwz, hwG⟩ := mem_closure_iff.mp hzcl {z} hz_open rfl
          exact (mem_singleton_iff.mp hwz) ▸ hwG
      exact ⟨G, ⟨⟨hG_closed, hGo⟩, hxG⟩, hGU.trans hUs⟩
    · have hx_open : IsOpen ({x} : Set Y) :=
        not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hxD
      obtain ⟨C, ⟨hCnhds, hCcl⟩, hCx⟩ := (closed_nhds_basis x).mem_iff.mp (hx_open.mem_nhds rfl)
      have hxeq : C = {x} :=
        subset_antisymm hCx (singleton_subset_iff.mpr (mem_of_mem_nhds hCnhds))
      have hx_closed : IsClosed ({x} : Set Y) := hxeq ▸ hCcl
      exact ⟨{x}, ⟨⟨hx_closed, hx_open⟩, rfl⟩, (singleton_subset_iff.mpr hxU).trans hUs⟩

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CoherentBaire
section _Consolidated_006

/-!
# Hausdorff separation in coherent first-countable Baire spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [BaireSpace X]

private theorem subsingleton_of_preirreducible_baire [PreirreducibleSpace X] :
    Subsingleton X := by
  constructor
  intro x y
  by_contra h
  obtain ⟨U, hU, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  have hd : Dense (⋂ n, U n) :=
    dense_iInter_of_isOpen (fun n ↦ (hU n).2) fun n ↦ (hU n).2.dense ⟨x, (hU n).1⟩
  obtain ⟨z, hz, hzU⟩ := dense_iff_inter_open.mp hd {x}ᶜ isOpen_compl_singleton ⟨y, Ne.symm h⟩
  have hzx : z ≠ x := hz
  obtain ⟨n, hn⟩ := hb.mem_iff.mp (isOpen_compl_singleton.mem_nhds hzx.symm)
  exact hn (mem_iInter.mp hzU n) rfl

private theorem select_separated (W : ℕ → Set X) (ho : ∀ n, IsOpen (W n))
    (ha : Antitone W) (hne : ∀ n, (W n).Nonempty) (hem : ∀ x, ∃ n, x ∉ W n) :
    ∃ u : ℕ → X, (∀ n, u n ∈ W n) ∧ ¬ IsCompact (range u) := by
  let R := {T : Set X // IsOpen T ∧ ∀ i, (T ∩ W i).Nonempty}
  let cut (s : R) (n : ℕ) : R :=
    ⟨s.val ∩ W n, s.property.1.inter (ho n), fun i ↦ by
      obtain ⟨x, hx, hx'⟩ := s.property.2 (max n i)
      exact ⟨x, ⟨hx, ha (le_max_left _ _) hx'⟩, ha (le_max_right _ _) hx'⟩⟩
  have step (n : ℕ) (s : R) :
      ∃ (t : R) (A : Set X), t.val ⊆ s.val ∧ IsOpen A ∧ A.Nonempty ∧ A ⊆ s.val ∧
        A ⊆ W n ∧ Disjoint A t.val := by
    let v := cut s n
    have hv : ¬ IsPreirreducible v.val := by
      intro hi
      have : PreirreducibleSpace v.val := isPreirreducible_iff_preirreducibleSpace.mp hi
      have : BaireSpace v.val := v.property.1.baireSpace
      have : Subsingleton v.val := subsingleton_of_preirreducible_baire
      obtain ⟨x, hx, _⟩ := v.property.2 0
      obtain ⟨m, hm⟩ := hem x
      obtain ⟨y, hy, hy'⟩ := v.property.2 m
      have eq : y = x := congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : v.val) ⟨x, hx⟩)
      exact hm (eq ▸ hy')
    unfold IsPreirreducible at hv
    push Not at hv
    obtain ⟨A, B, hA, hB, hna, hnb, hd⟩ := hv
    by_cases h : ∀ i, (v.val ∩ A ∩ W i).Nonempty
    · refine ⟨⟨v.val ∩ A, v.property.1.inter hA, h⟩, v.val ∩ B, fun _ hx ↦ hx.1.1,
        v.property.1.inter hB, hnb, fun _ hx ↦ hx.1.1, fun _ hx ↦ hx.1.2, ?_⟩
      exact disjoint_left.mpr fun x hx hy ↦ (eq_empty_iff_forall_notMem.mp hd x) ⟨hx.1, hy.2, hx.2⟩
    · push Not at h
      obtain ⟨m, hm⟩ := h
      exact ⟨cut s m, v.val ∩ A, inter_subset_left, v.property.1.inter hA, hna,
        fun _ hx ↦ hx.1.1, fun _ hx ↦ hx.1.2, disjoint_left.mpr fun x hx hy ↦
          (eq_empty_iff_forall_notMem.mp hm x) ⟨hx, hy.2⟩⟩
  choose nextStep O hsub hopen hn hs hw hd using step
  let s : ℕ → R := Nat.rec ⟨univ, isOpen_univ, fun i ↦ by simpa using hne i⟩ nextStep
  have hanti : Antitone (fun i ↦ (s i).val) := antitone_nat_of_succ_le fun i ↦ hsub i (s i)
  let A (i : ℕ) := O i (s i)
  have hdisj : Pairwise (fun i j ↦ Disjoint (A i) (A j)) := by
    have aux (i j : ℕ) (h : i < j) : Disjoint (A i) (A j) :=
      (hd i (s i)).mono_right ((hs j (s j)).trans (hanti (show i + 1 ≤ j from h)))
    intro i j hij
    exact (lt_or_gt_of_ne hij).elim (aux i j) fun h ↦ (aux j i h).symm
  choose u hu using fun i ↦ hn i (s i)
  refine ⟨u, fun i ↦ hw i (s i) (hu i), fun hc ↦ ?_⟩
  obtain ⟨I, hI⟩ := hc.elim_finite_subcover A (fun i ↦ hopen i (s i))
    (range_subset_iff.mpr fun i ↦ mem_iUnion.mpr ⟨i, hu i⟩)
  obtain ⟨i, hi⟩ := I.finite_toSet.exists_notMem
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hI (mem_range_self i))
  exact disjoint_left.mp (hdisj (show i ≠ j from fun h ↦ hi (h ▸ hj))) (hu i) hj'


/-- In a coherent first-countable Baire $T_1$ space, distinct points have disjoint
neighbourhoods. Otherwise the intersections of shrinking neighbourhoods supply a
sequence converging to both points whose range fails to be compact. -/
theorem t2Space_of_t1_firstCountable_coherent_baire [CoherentSpace X] : T2Space X := by
  constructor
  intro x y hne
  by_contra h
  obtain ⟨U, hU, hu⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  obtain ⟨V, hV, hv⟩ := (nhds_basis_opens y).exists_antitone_subbasis
  let W (n : ℕ) := U n ∩ V n
  have ho (n : ℕ) : IsOpen (W n) := (hU n).2.inter (hV n).2
  have ha : Antitone W := fun _ _ hij ↦ inter_subset_inter (hu.antitone hij) (hv.antitone hij)
  have hn (n : ℕ) : (W n).Nonempty := by
    by_contra he
    exact h ⟨U n, V n, (hU n).2, (hV n).2, (hU n).1, (hV n).1,
      disjoint_left.mpr fun z hz hz' ↦ he ⟨z, hz, hz'⟩⟩
  have hem (z : X) : ∃ n, z ∉ W n := by
    by_cases hz : x = z
    · subst z
      obtain ⟨n, h'⟩ := hv.mem_iff.mp (isOpen_compl_singleton.mem_nhds hne.symm)
      exact ⟨n, fun hz ↦ h' hz.2 rfl⟩
    · obtain ⟨n, h'⟩ := hu.mem_iff.mp (isOpen_compl_singleton.mem_nhds hz)
      exact ⟨n, fun hz ↦ h' hz.1 rfl⟩
  obtain ⟨u, hw, hnc⟩ := select_separated W ho ha hn hem
  have h₁ : Tendsto u atTop (𝓝 x) := by
    intro S hS
    obtain ⟨n, hn⟩ := hu.mem_iff.mp hS
    exact eventually_atTop.mpr ⟨n, fun m hm ↦ hn (ha hm (hw m)).1⟩
  have h₂ : Tendsto u atTop (𝓝 y) := by
    intro S hS
    obtain ⟨n, hn⟩ := hv.mem_iff.mp hS
    exact eventually_atTop.mpr ⟨n, fun m hm ↦ hn (ha hm (hw m)).2⟩
  have hsat (A : Set X) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  have hc := CoherentSpace.isCompact_inter _ _ h₁.isCompact_insert_range (hsat _)
    h₂.isCompact_insert_range (hsat _)
  have he : insert x (range u) ∩ insert y (range u) = range u := by
    ext z
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  exact hnc (he ▸ hc)

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
section _Consolidated_007

/-!
# Covering, scattered, and biconnected obstructions

This file proves three ZFC implication theorems used in the 30-property study:

* `TopologyByExample.stronglyConnectedSpace_of_compactSpace_of_scatteredSpace`:
  every compact connected scattered space is strongly connected.
* `TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace`:
  every T₁, locally connected, biconnected space is hyperconnected (`PreirreducibleSpace`).
* `TopologyByExample.compactSpace_of_paracompactSpace_of_scatteredSpace_of_hasDispersionPoint`:
  every paracompact scattered space with a dispersion point is compact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-! ### Compact connected scattered spaces are strongly connected -/

/-- Every compact connected scattered space is strongly connected. -/
theorem stronglyConnectedSpace_of_compactSpace_of_scatteredSpace [CompactSpace X]
    [PreconnectedSpace X] [ScatteredSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x₁ x₂ ↦ ?_⟩
  by_contra hne
  wlog hlt : f x₁ < f x₂ generalizing x₁ x₂
  · exact this x₂ x₁ (Ne.symm hne) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne))
  set a : ℝ := f x₁
  set b : ℝ := f x₂
  have hIcc_sub : Icc a b ⊆ range f := by
    have hpc : IsPreconnected (range f) :=
      isPreconnected_univ.image f f.continuous.continuousOn |> fun h ↦ by simpa using h
    exact hpc.Icc_subset ⟨x₁, rfl⟩ ⟨x₂, rfl⟩
  let ℱ : Set (Set X) := {K | IsClosed K ∧ Icc a b ⊆ f '' K}
  have huniv_mem : (univ : Set X) ∈ ℱ := ⟨isClosed_univ, by simpa using hIcc_sub⟩
  have hchain : ∀ c ⊆ ℱ, IsChain (· ⊇ ·) c → c.Nonempty →
      ∃ lb ∈ ℱ, ∀ K ∈ c, lb ⊆ K := by
    intro c hc hch hc_ne
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun K hK ↦ (hc hK).1, ?_⟩,
      fun K hK ↦ sInter_subset_of_mem hK⟩
    intro y hy
    have hclosed : ∀ K : c, IsClosed (K.val ∩ f ⁻¹' {y}) := fun K ↦
      (hc K.property).1.inter (isClosed_singleton.preimage f.continuous)
    have hfip : ∀ t : Finset c, (⋂ K ∈ t, K.val ∩ f ⁻¹' {y}).Nonempty := by
      intro t
      rcases t.eq_empty_or_nonempty with rfl | ht_ne
      · obtain ⟨x, hx⟩ := hIcc_sub hy
        exact ⟨x, by simp⟩
      obtain ⟨K₀, hK₀t, hK₀min⟩ :=
        Finset.exists_minimalFor (f := fun K : c ↦ K.val) t ht_ne
      obtain ⟨x, hxK₀, hfx⟩ := (hc K₀.property).2 hy
      refine ⟨x, mem_iInter₂.mpr fun K hKt ↦ ⟨?_, hfx⟩⟩
      by_cases hEq : K = K₀
      · subst hEq; exact hxK₀
      · rcases hch K.property K₀.property (fun h ↦ hEq (Subtype.ext h)) with hsub | hsub
        · exact hsub hxK₀
        · exact (hK₀min hKt hsub) hxK₀
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (ι := Finset c)
      (t := fun t ↦ ⋂ K ∈ t, K.val ∩ f ⁻¹' {y})
      (by
        intro t₁ t₂
        classical
        refine ⟨t₁ ∪ t₂, ?_, ?_⟩
        · intro x hx
          simp only [mem_iInter] at hx ⊢
          intro K hK
          exact hx K (Finset.mem_union_left t₂ hK)
        · intro x hx
          simp only [mem_iInter] at hx ⊢
          intro K hK
          exact hx K (Finset.mem_union_right t₁ hK))
      hfip
      (fun t ↦ (isClosed_biInter fun K _ ↦ hclosed K).isCompact)
      (fun t ↦ isClosed_biInter fun K _ ↦ hclosed K)
    obtain ⟨K₀, hK₀⟩ := hc_ne
    have hmem : ∀ K ∈ c, x ∈ K ∧ f x = y := by
      intro K hK
      have hx' := mem_iInter.mp hx ({⟨K, hK⟩} : Finset c)
      exact mem_iInter₂.mp hx' ⟨K, hK⟩ (Finset.mem_singleton_self _)
    exact ⟨x, mem_sInter.mpr fun K hK ↦ (hmem K hK).1, (hmem K₀ hK₀).2⟩
  obtain ⟨K, -, hKmin⟩ := zorn_superset_nonempty ℱ
    (fun c hc hch hc_ne ↦ hchain c hc (fun A hA B hB hAB ↦ (hch hA hB hAB).symm) hc_ne)
    univ huniv_mem
  have hKℱ : K ∈ ℱ := hKmin.prop
  have hKne : K.Nonempty := by
    obtain ⟨x, hxK, _⟩ := hKℱ.2 (left_mem_Icc.mpr hlt.le)
    exact ⟨x, hxK⟩
  obtain ⟨x₀, hx₀K, U, hUnhds, hUK⟩ := ScatteredSpace.exists_isolated hKne
  obtain ⟨O, hOU, hOo, hx₀O⟩ := mem_nhds_iff.mp hUnhds
  let K' : Set X := K \ {x₀}
  have hK'closed : IsClosed K' := by
    have heq : K' = K ∩ Oᶜ := by
      ext x
      simp only [K', Set.mem_sdiff, mem_inter_iff, mem_compl_iff]
      constructor
      · rintro ⟨hxK, hxne⟩
        exact ⟨hxK, fun hxO ↦ hxne (mem_singleton_iff.mp (hUK ⟨hOU hxO, hxK⟩))⟩
      · rintro ⟨hxK, hxO⟩
        refine ⟨hxK, fun h ↦ hxO (h ▸ hx₀O)⟩
    rw [heq]
    exact hKℱ.1.inter hOo.isClosed_compl
  have hK'sub : K' ⊆ K := sdiff_subset
  have hK'ne : K' ≠ K := fun h ↦ by
    have : x₀ ∈ K' := h ▸ hx₀K
    exact this.2 rfl
  have hnot_mem : K' ∉ ℱ := fun hmem ↦
    hK'ne (subset_antisymm hK'sub (hKmin.2 hmem hK'sub))
  have hnot_Icc : ¬ Icc a b ⊆ f '' K' := fun hsub ↦ hnot_mem ⟨hK'closed, hsub⟩
  rw [not_subset] at hnot_Icc
  obtain ⟨y, hyIcc, hy_not⟩ := hnot_Icc
  have hfy : f x₀ = y := by
    obtain ⟨x, hxK, hfx⟩ := hKℱ.2 hyIcc
    by_cases hx : x = x₀
    · exact hx ▸ hfx
    · exact (hy_not ⟨x, ⟨hxK, hx⟩, hfx⟩).elim
  have hclosed_img : IsClosed (f '' K') :=
    (hK'closed.isCompact.image f.continuous).isClosed
  have hopen_compl : IsOpen ((f '' K')ᶜ) := hclosed_img.isOpen_compl
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen_compl y hy_not
  have h_exists_near : ∃ z ∈ Icc a b, z ≠ y ∧ dist z y < ε := by
    by_cases hya : a < y
    · let δ : ℝ := min (ε / 2) ((y - a) / 2)
      have hδ : 0 < δ := lt_min (half_pos hε) (half_pos (sub_pos.mpr hya))
      refine ⟨y - δ, ⟨by linarith [min_le_right (ε / 2) ((y - a) / 2)],
        by linarith [hyIcc.2]⟩, by linarith, ?_⟩
      rw [Real.dist_eq, show y - δ - y = -δ by ring, abs_neg, abs_of_pos hδ]
      exact (min_le_left _ _).trans_lt (half_lt_self hε)
    · have hya_eq : y = a := le_antisymm (not_lt.mp hya) hyIcc.1
      let δ : ℝ := min (ε / 2) ((b - a) / 2)
      have hδ : 0 < δ := lt_min (half_pos hε) (half_pos (sub_pos.mpr hlt))
      refine ⟨y + δ, ⟨by linarith [hyIcc.1],
        by linarith [min_le_right (ε / 2) ((b - a) / 2), hya_eq]⟩, by linarith, ?_⟩
      rw [Real.dist_eq, show y + δ - y = δ by ring, abs_of_pos hδ]
      exact (min_le_left _ _).trans_lt (half_lt_self hε)
  obtain ⟨z, hzIcc, hzne, hzdist⟩ := h_exists_near
  have hz_not : z ∉ f '' K' := hball hzdist
  obtain ⟨x, hxK, hfx⟩ := hKℱ.2 hzIcc
  have hxx₀ : x ≠ x₀ := fun h ↦ hzne (by rw [← hfx, h, hfy])
  exact hz_not ⟨x, ⟨hxK, hxx₀⟩, hfx⟩

/-! ### T₁ locally connected biconnected spaces are hyperconnected -/

/-- Every T₁, locally connected, biconnected space is hyperconnected. -/
theorem preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace [T1Space X]
    [LocallyConnectedSpace X] [BiconnectedSpace X] : PreirreducibleSpace X := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
  by_contra hdisj
  rw [not_nonempty_iff_eq_empty, univ_inter] at hdisj
  rw [univ_inter] at hUne hVne
  obtain ⟨u, huU⟩ := hUne
  obtain ⟨v, hvV⟩ := hVne
  have huv : u ≠ v := fun h ↦ by
    subst h
    have : u ∈ U ∩ V := ⟨huU, hvV⟩
    rw [hdisj] at this
    exact this
  have hno_iso : ∀ x : X, ¬ IsOpen ({x} : Set X) := by
    intro x hx
    have hclopen : IsClopen ({x} : Set X) := ⟨isClosed_singleton, hx⟩
    rcases isClopen_iff.mp hclopen with hemp | huniv
    · exact (singleton_nonempty x).ne_empty hemp
    · have hu_eq : u = x := mem_singleton_iff.mp (huniv ▸ mem_univ u)
      have hv_eq : v = x := mem_singleton_iff.mp (huniv ▸ mem_univ v)
      exact huv (hu_eq.trans hv_eq.symm)
  let U₀ : Set X := connectedComponentIn U u
  let V₀ : Set X := connectedComponentIn V v
  have hU₀o : IsOpen U₀ := hUo.connectedComponentIn
  have hV₀o : IsOpen V₀ := hVo.connectedComponentIn
  have huU₀ : u ∈ U₀ := mem_connectedComponentIn huU
  have hvV₀ : v ∈ V₀ := mem_connectedComponentIn hvV
  have hU₀sub : U₀ ⊆ U := connectedComponentIn_subset U u
  have hV₀sub : V₀ ⊆ V := connectedComponentIn_subset V v
  have hU₀pc : IsPreconnected U₀ := isPreconnected_connectedComponentIn
  have hV₀pc : IsPreconnected V₀ := isPreconnected_connectedComponentIn
  have hU₀V₀ : Disjoint U₀ V₀ := disjoint_iff_inter_eq_empty.mpr <|
    eq_empty_of_subset (inter_subset_inter hU₀sub hV₀sub) hdisj
  have hU₀nontriv : ¬ U₀.Subsingleton := fun hs ↦ by
    have heq : U₀ = {u} :=
      Set.Subset.antisymm (fun x hx ↦ hs hx huU₀) (singleton_subset_iff.mpr huU₀)
    exact hno_iso u (heq ▸ hU₀o)
  have hV₀nontriv : ¬ V₀.Subsingleton := fun hs ↦ by
    have heq : V₀ = {v} :=
      Set.Subset.antisymm (fun x hx ↦ hs hx hvV₀) (singleton_subset_iff.mpr hvV₀)
    exact hno_iso v (heq ▸ hV₀o)
  have hV₀sub_compl : V₀ ⊆ U₀ᶜ := hU₀V₀.subset_compl_left
  let C : Set X := connectedComponentIn (U₀ᶜ) v
  have hvC : v ∈ C := mem_connectedComponentIn (hV₀sub_compl hvV₀)
  have hCsub : C ⊆ U₀ᶜ := connectedComponentIn_subset (U₀ᶜ) v
  have hV₀subC : V₀ ⊆ C :=
    hV₀pc.subset_connectedComponentIn hvV₀ hV₀sub_compl
  have hCpc : IsPreconnected C := isPreconnected_connectedComponentIn
  have hCnontriv : ¬ C.Subsingleton := fun hs ↦ hV₀nontriv (hs.anti hV₀subC)
  have hCclosed : IsClosed C := by
    dsimp only [C]
    rw [connectedComponentIn_eq_image (hV₀sub_compl hvV₀)]
    exact hU₀o.isClosed_compl.isClosedEmbedding_subtypeVal.isClosedMap _
      isClosed_connectedComponent
  have hU₀sub_complC : U₀ ⊆ Cᶜ := fun x hx hxC ↦ hCsub hxC hx
  have hcomplC_nontriv : ¬ (Cᶜ : Set X).Subsingleton := fun hs ↦ hU₀nontriv (hs.anti hU₀sub_complC)
  have hcomplC_pc : IsPreconnected (Cᶜ : Set X) := by
    intro G H hGo hHo hsub hGne hHne
    by_contra hGH
    rw [not_nonempty_iff_eq_empty] at hGH
    have hG'o : IsOpen (G ∩ Cᶜ) := hGo.inter hCclosed.isOpen_compl
    have hH'o : IsOpen (H ∩ Cᶜ) := hHo.inter hCclosed.isOpen_compl
    have hU₀_or : U₀ ⊆ G ∨ U₀ ⊆ H := by
      rcases hU₀pc.subset_or_subset hG'o hH'o
        (by
          rw [Set.disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
          rintro x ⟨⟨hxG, hxC⟩, ⟨hxH, -⟩⟩
          have : x ∈ Cᶜ ∩ (G ∩ H) := ⟨hxC, hxG, hxH⟩
          rw [hGH] at this
          exact this)
        (fun x hxU₀ ↦ by
          rcases hsub (hU₀sub_complC hxU₀) with hxG | hxH
          · exact Or.inl ⟨hxG, hU₀sub_complC hxU₀⟩
          · exact Or.inr ⟨hxH, hU₀sub_complC hxU₀⟩) with h1 | h2
      · exact Or.inl (h1.trans inter_subset_left)
      · exact Or.inr (h2.trans inter_subset_left)
    wlog hU₀G : U₀ ⊆ G generalizing G H
    · exact this H G hHo hGo (by rwa [union_comm]) hHne hGne (by rwa [inter_comm H G])
        hH'o hG'o hU₀_or.symm (hU₀_or.resolve_left hU₀G)
    obtain ⟨h₀, hh₀C, hh₀H⟩ := hHne
    let H' : Set X := H ∩ Cᶜ
    let G' : Set X := G ∩ Cᶜ
    have hh₀H' : h₀ ∈ H' := ⟨hh₀H, hh₀C⟩
    let K : Set X := connectedComponentIn H' h₀
    have hKo : IsOpen K := hH'o.connectedComponentIn
    have hh₀K : h₀ ∈ K := mem_connectedComponentIn hh₀H'
    have hKsubH' : K ⊆ H' := connectedComponentIn_subset H' h₀
    have hKpc : IsPreconnected K := isPreconnected_connectedComponentIn
    have hKdisjG' : Disjoint K G' := by
      rw [Set.disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
      rintro x ⟨hxK, hxG'⟩
      have hxH' := hKsubH' hxK
      have : x ∈ Cᶜ ∩ (G ∩ H) := ⟨hxH'.2, hxG'.1, hxH'.1⟩
      rw [hGH] at this
      exact this
    have hKsubU₀c : K ⊆ U₀ᶜ := fun x hxK hxU₀ ↦
      Set.disjoint_left.mp hKdisjG' hxK ⟨hU₀G hxU₀, hU₀sub_complC hxU₀⟩
    have hKclosed_in_H' : ∀ x ∈ H', x ∈ closure K → x ∈ K := by
      intro x hxH' hxcl
      have hKcl : IsClosed ((Subtype.val : H' → X) ⁻¹' K) := by
        have hcomp : ((Subtype.val : H' → X) ⁻¹' K) =
            connectedComponent (⟨h₀, hh₀H'⟩ : H') := by
          ext ⟨y, hy⟩
          change (y ∈ connectedComponentIn H' h₀) ↔ _
          rw [connectedComponentIn_eq_image hh₀H']
          exact ⟨fun ⟨a, ha, hay⟩ ↦ (show a = ⟨y, hy⟩ from Subtype.ext hay) ▸ ha,
            fun hyc ↦ ⟨⟨y, hy⟩, hyc, rfl⟩⟩
        rw [hcomp]
        exact isClosed_connectedComponent
      have hmem_cl : (⟨x, hxH'⟩ : H') ∈ closure ((Subtype.val : H' → X) ⁻¹' K) := by
        rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
        have himg : Subtype.val '' ((Subtype.val : H' → X) ⁻¹' K) = K := by
          ext y
          simp only [mem_image, mem_preimage, Subtype.exists, exists_and_right, exists_eq_right]
          exact ⟨fun ⟨_, hy⟩ ↦ hy, fun hy ↦ ⟨hKsubH' hy, hy⟩⟩
        rw [himg]
        exact hxcl
      rw [hKcl.closure_eq] at hmem_cl
      exact hmem_cl
    have hcl_sub : closure K ⊆ C ∪ K := by
      intro x hxcl
      by_cases hxC : x ∈ C
      · exact Or.inl hxC
      · rcases hsub hxC with hxG | hxH
        · exfalso
          have hxG' : x ∈ G' := ⟨hxG, hxC⟩
          obtain ⟨y, hyG', hyK⟩ := mem_closure_iff.mp hxcl G' hG'o hxG'
          exact Set.disjoint_left.mp hKdisjG' hyK hyG'
        · exact Or.inr (hKclosed_in_H' x ⟨hxH, hxC⟩ hxcl)
    have hcl_meets_C : (closure K ∩ C).Nonempty := by
      by_contra hno
      rw [not_nonempty_iff_eq_empty] at hno
      have hKclosed : IsClosed K := by
        rw [← closure_eq_iff_isClosed]
        apply subset_antisymm _ subset_closure
        intro x hxcl
        rcases hcl_sub hxcl with hxC | hxK
        · exfalso
          have : x ∈ closure K ∩ C := ⟨hxcl, hxC⟩
          rw [hno] at this
          exact this
        · exact hxK
      rcases isClopen_iff.mp ⟨hKclosed, hKo⟩ with hemp | huniv
      · exact (hemp ▸ hh₀K).elim
      · have : v ∈ K := huniv ▸ mem_univ v
        exact (hKsubH' this).2 hvC
    have hCK_pc : IsPreconnected (C ∪ K) := by
      have hKcl_pc : IsPreconnected (closure K) := hKpc.closure
      have hC_cl_pc : IsPreconnected (C ∪ closure K) :=
        hCpc.union' (inter_comm C (closure K) ▸ hcl_meets_C) hKcl_pc
      have heq : C ∪ closure K = C ∪ K := by
        apply subset_antisymm
        · exact union_subset subset_union_left hcl_sub
        · exact union_subset_union_right C subset_closure
      exact heq ▸ hC_cl_pc
    have hCK_sub : C ∪ K ⊆ U₀ᶜ := union_subset hCsub hKsubU₀c
    have hKsubC : K ⊆ C :=
      subset_union_right.trans (hCK_pc.subset_connectedComponentIn (Or.inl hvC) hCK_sub)
    exact (hKsubH' hh₀K).2 (hKsubC hh₀K)
  exact (BiconnectedSpace.partition_subsingleton C (Cᶜ) hCpc hcomplC_pc
    disjoint_compl_right (union_compl_self C)).elim hCnontriv hcomplC_nontriv

/-! ### Paracompact scattered spaces with a dispersion point are compact -/

/-- Every paracompact scattered space with a dispersion point is compact. -/
theorem compactSpace_of_paracompactSpace_of_scatteredSpace_of_hasDispersionPoint
    [ParacompactSpace X] [ScatteredSpace X] [HasDispersionPoint X] : CompactSpace X := by
  have : PreconnectedSpace X := HasDispersionPoint.toPreconnectedSpace
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  by_contra hno_fin
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ :=
    paracompactSpace_iff_sets.mp ‹ParacompactSpace X› (range U)
      (by rintro _ ⟨i, rfl⟩; exact hUo i)
      (by simpa only [sUnion_range] using eq_univ_of_univ_subset hUcov)
  obtain ⟨Np, hNp_nhds, hNp_fin⟩ := hVlf p
  obtain ⟨N, hNsub, hNo, hpN⟩ := mem_nhds_iff.mp hNp_nhds
  let V₀ : Set (Set X) := {v ∈ V | (v ∩ N).Nonempty}
  have hV₀_fin : V₀.Finite := by
    have hsub : V₀ ⊆ Subtype.val '' {v : V | (v.val ∩ Np).Nonempty} := by
      rintro v ⟨hvV, x, hxv, hxN⟩
      exact ⟨⟨v, hvV⟩, ⟨x, hxv, hNsub hxN⟩, rfl⟩
    exact (hNp_fin.image Subtype.val).subset hsub
  have hnot_cov : ⋃₀ V₀ ≠ univ := by
    intro hcov
    have hchoice : ∀ v : V₀, ∃ i : ι, v.val ⊆ U i := by
      rintro ⟨v, hvV, -⟩
      obtain ⟨_, ⟨i, rfl⟩, hvi⟩ := hVref v hvV
      exact ⟨i, hvi⟩
    choose f hf using hchoice
    classical
    let s : Finset ι :=
      hV₀_fin.toFinset.attach.image (fun v ↦ f ⟨v.val, hV₀_fin.mem_toFinset.mp v.property⟩)
    apply hno_fin
    refine ⟨s, fun x _ ↦ ?_⟩
    obtain ⟨v, hvV₀, hxv⟩ := mem_sUnion.mp (hcov ▸ mem_univ x)
    refine mem_iUnion₂.mpr ⟨f ⟨v, hvV₀⟩, ?_, hf ⟨v, hvV₀⟩ hxv⟩
    exact Finset.mem_image.mpr ⟨⟨v, hV₀_fin.mem_toFinset.mpr hvV₀⟩, Finset.mem_attach _ _, rfl⟩
  have hne_compl : (⋃₀ V₀)ᶜ.Nonempty := nonempty_compl.mpr hnot_cov
  obtain ⟨z, hz⟩ := hne_compl
  obtain ⟨W, hWV, hzW⟩ := mem_sUnion.mp (hVcov ▸ mem_univ z)
  have hW_disj : Disjoint W N := by
    rw [Set.disjoint_iff_inter_eq_empty]
    by_contra hne
    exact hz (mem_sUnion.mpr ⟨W, ⟨hWV, ne_empty_iff_nonempty.mp hne⟩, hzW⟩)
  have hWo : IsOpen W := hVo W hWV
  obtain ⟨x₀, hx₀W, G, hGnhds, hGW⟩ := ScatteredSpace.exists_isolated (s := W) ⟨z, hzW⟩
  obtain ⟨O, hOG, hOo, hx₀O⟩ := mem_nhds_iff.mp hGnhds
  have hx₀_eq : O ∩ W = {x₀} :=
    subset_antisymm (fun y ⟨hyO, hyW⟩ ↦ hGW ⟨hOG hyO, hyW⟩)
      (singleton_subset_iff.mpr ⟨hx₀O, hx₀W⟩)
  have hx₀_open : IsOpen ({x₀} : Set X) := hx₀_eq ▸ hOo.inter hWo
  have hx₀_ne_p : x₀ ≠ p := fun h ↦ by
    subst h
    exact Set.disjoint_left.mp hW_disj hx₀W hpN
  have hx₀_closed : IsClosed ({x₀} : Set X) := by
    rw [← closure_eq_iff_isClosed]
    apply subset_antisymm _ subset_closure
    intro y hycl
    have hyp : y ≠ p := fun h ↦ by
      subst h
      obtain ⟨w, hwN, hwx₀⟩ := mem_closure_iff.mp hycl N hNo hpN
      rw [mem_singleton_iff] at hwx₀
      subst hwx₀
      exact Set.disjoint_left.mp hW_disj hx₀W hwN
    have hpc_pair : IsPreconnected ({x₀, y} : Set X) := by
      intro A B hAo hBo hsub hAne hBne
      by_cases hyA : y ∈ A
      · obtain ⟨w, hwA, hwx₀⟩ := mem_closure_iff.mp hycl A hAo hyA
        have hwx₀' : w = x₀ := mem_singleton_iff.mp hwx₀
        have hx₀A : x₀ ∈ A := hwx₀' ▸ hwA
        obtain ⟨b, hbpair, hbB⟩ := hBne
        rcases hbpair with hbx | hby
        · exact ⟨b, Or.inl hbx, hbx ▸ hx₀A, hbB⟩
        · exact ⟨b, Or.inr hby, hby ▸ hyA, hbB⟩
      · have hyB : y ∈ B := (hsub (Or.inr rfl)).resolve_left hyA
        obtain ⟨w, hwB, hwx₀⟩ := mem_closure_iff.mp hycl B hBo hyB
        have hwx₀' : w = x₀ := mem_singleton_iff.mp hwx₀
        have hx₀B : x₀ ∈ B := hwx₀' ▸ hwB
        obtain ⟨a, hapair, haA⟩ := hAne
        rcases hapair with hax | hay
        · exact ⟨a, Or.inl hax, haA, hax ▸ hx₀B⟩
        · exact (hyA (hay ▸ haA)).elim
    have hpair_sub : ({x₀, y} : Set X) ⊆ ({p}ᶜ : Set X) := by
      rintro w (rfl | rfl)
      · exact hx₀_ne_p
      · exact hyp
    have hss := hp ({x₀, y}) hpair_sub hpc_pair
    exact mem_singleton_iff.mpr (hss (Or.inr rfl) (Or.inl rfl))
  rcases isClopen_iff.mp ⟨hx₀_closed, hx₀_open⟩ with hemp | huniv
  · exact (singleton_nonempty x₀).ne_empty hemp
  · exact hx₀_ne_p (mem_singleton_iff.mp (huniv ▸ mem_univ p)).symm

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CompleteBernsteinSpace
section _Consolidated_008

/-!
# The complete Bernstein space over a topological space

Given any topological space `X`, `CompleteBernsteinSpace X` adjoins a copy of the doubly-punctured
Bernstein plane `BernsteinPlane.carrier \ {p₀, p₁}` between every ordered pair of distinct points
of `X`, attaching the two punctures `p₀` and `p₁` to the two endpoints with the same collar and
internal-edge topology as `CompleteArcSpace X`.

Because every metric ball in `BernsteinPlane.carrier` is preconnected while `BernsteinPlane.carrier`
itself is totally path disconnected, `CompleteBernsteinSpace X` turns any nonempty totally path
disconnected space `X` into a connected, locally connected, totally path disconnected space while
preserving Hausdorffness, normality, complete normality, and closed-hereditary failures.

## Main results

* `TopologyByExample.CompleteBernsteinSpace.isClosedEmbedding_vertex`: `X` embeds as a closed
  subspace of `CompleteBernsteinSpace X`.
* `TopologyByExample.CompleteBernsteinSpace.isOpenEmbedding_edgePt`: each open edge embeds openly.
* `TopologyByExample.CompleteBernsteinSpace.t1Space`,
  `TopologyByExample.CompleteBernsteinSpace.t2Space`,
  `TopologyByExample.CompleteBernsteinSpace.t25Space`,
  `TopologyByExample.CompleteBernsteinSpace.functionallyHausdorffSpace`,
  `TopologyByExample.CompleteBernsteinSpace.regularSpace`,
  `TopologyByExample.CompleteBernsteinSpace.completelyRegularSpace`,
  `TopologyByExample.CompleteBernsteinSpace.normalSpace`,
  `TopologyByExample.CompleteBernsteinSpace.completelyNormalSpace`: separation transfers.
* `TopologyByExample.CompleteBernsteinSpace.countablyMetacompactSpace`: countable metacompactness
  passes from `X` to `CompleteBernsteinSpace X`.
* `TopologyByExample.CompleteBernsteinSpace.preconnectedSpace`,
  `TopologyByExample.CompleteBernsteinSpace.connectedSpace`,
  `TopologyByExample.CompleteBernsteinSpace.locallyConnectedSpace`,
  `TopologyByExample.CompleteBernsteinSpace.totallyPathDisconnectedSpace`: connectedness, local
  connectedness, and total path disconnectedness.
* `TopologyByExample.CompleteBernsteinSpace.not_biconnectedSpace`,
  `TopologyByExample.CompleteBernsteinSpace.not_stronglyConnectedSpace`: non-biconnectedness and
  non-strong connectedness for nontrivial inputs.
* `TopologyByExample.CompleteBernsteinSpace.not_t25Space_of_not`,
  `TopologyByExample.CompleteBernsteinSpace.not_functionallyHausdorffSpace_of_not`,
  `TopologyByExample.CompleteBernsteinSpace.not_regularSpace_of_not`,
  `TopologyByExample.CompleteBernsteinSpace.not_completelyRegularSpace_of_not`,
  `TopologyByExample.CompleteBernsteinSpace.not_countablyMetacompactSpace_of_not`,
  `TopologyByExample.CompleteBernsteinSpace.not_completelyNormalSpace_of_not`,
  `TopologyByExample.CompleteBernsteinSpace.not_perfectlyNormalSpace_of_not`: subspace and
  closed-hereditary failures pass from `X` to `CompleteBernsteinSpace X`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CompleteBernsteinSpace

/-- Ordered pairs of distinct points of `X`, indexing the Bernstein edges of
`CompleteBernsteinSpace X`. -/
abbrev Edge (X : Type*) : Type _ := { p : X × X // p.1 ≠ p.2 }

/-- The underlying Bernstein plane carrier. -/
abbrev Bernstein : Type := BernsteinPlane.carrier

/-- First chosen attachment point in `Bernstein`, lying on the vertical line `x = 0`. -/
def p₀ : Bernstein :=
  ⟨(BernsteinPlane.meets (BernsteinPlane.vertical 0)).choose,
    (BernsteinPlane.meets (BernsteinPlane.vertical 0)).choose_spec.2⟩

/-- Second chosen attachment point in `Bernstein`, lying on the vertical line `x = 1`. -/
def p₁ : Bernstein :=
  ⟨(BernsteinPlane.meets (BernsteinPlane.vertical 1)).choose,
    (BernsteinPlane.meets (BernsteinPlane.vertical 1)).choose_spec.2⟩

theorem p₀_fst : p₀.val.1 = 0 :=
  (BernsteinPlane.meets (BernsteinPlane.vertical 0)).choose_spec.1

theorem p₁_fst : p₁.val.1 = 1 :=
  (BernsteinPlane.meets (BernsteinPlane.vertical 1)).choose_spec.1

/-- The two attachment points `p₀` and `p₁` are distinct. -/
theorem p₀_ne_p₁ : p₀ ≠ p₁ := by
  intro h
  have h1 : p₀.val.1 = p₁.val.1 := congrArg (fun z : Bernstein ↦ z.val.1) h
  rw [p₀_fst, p₁_fst] at h1
  norm_num at h1

/-- Distance between the two attachment points `p₀` and `p₁`. -/
def d₀ : ℝ := dist p₀ p₁

theorem d₀_pos : 0 < d₀ := dist_pos.2 p₀_ne_p₁

/-- The doubly-punctured Bernstein plane used as the interior of each edge. -/
abbrev OpenB : Type := { w : Bernstein // w ≠ p₀ ∧ w ≠ p₁ }

/-- Every metric ball in `Bernstein` is preconnected. -/
theorem isPreconnected_ball (z : Bernstein) (r : ℝ) :
    IsPreconnected (Metric.ball z r) :=
  BernsteinPlane.isPreconnected_ball z r

/-- `Bernstein` is preconnected. -/
theorem preconnectedSpace_bernstein : PreconnectedSpace Bernstein :=
  Subtype.preconnectedSpace BernsteinPlane.isPreconnected_carrier

/-- `Bernstein` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_bernstein : TotallyPathDisconnectedSpace Bernstein :=
  BernsteinPlane.totally_path_disconnected

/-- `OpenB` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_openB : TotallyPathDisconnectedSpace OpenB := by
  let _ : TotallyPathDisconnectedSpace Bernstein := totallyPathDisconnectedSpace_bernstein
  exact TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal

end CompleteBernsteinSpace

/-- The complete Bernstein space over `X`, joining every ordered pair of distinct points of `X`
by a copy of the doubly-punctured Bernstein plane. -/
def CompleteBernsteinSpace (X : Type*) : Type _ :=
  X ⊕ (CompleteBernsteinSpace.Edge X × CompleteBernsteinSpace.OpenB)

namespace CompleteBernsteinSpace

variable {X : Type*}

/-- Inclusion of the vertex set `X` into `CompleteBernsteinSpace X`. -/
def vertex (x : X) : CompleteBernsteinSpace X := Sum.inl x

/-- Inclusion of an open Bernstein edge interior `OpenB` along `e : Edge X`. -/
def edgePt (e : Edge X) (s : OpenB) : CompleteBernsteinSpace X := Sum.inr (e, s)

theorem vertex_injective : Function.Injective (vertex : X → CompleteBernsteinSpace X) :=
  Sum.inl_injective

theorem edgePt_injective (e : Edge X) : Function.Injective (edgePt e) :=
  fun _ _ h ↦ Prod.mk.inj (Sum.inr.inj h) |>.2

theorem vertex_ne_edgePt (x : X) (e : Edge X) (s : OpenB) : vertex x ≠ edgePt e s :=
  Sum.inl_ne_inr

theorem edgePt_eq_iff {e₁ e₂ : Edge X} {s₁ s₂ : OpenB} :
    edgePt e₁ s₁ = edgePt e₂ s₂ ↔ e₁ = e₂ ∧ s₁ = s₂ :=
  ⟨fun h ↦ Prod.mk.inj (Sum.inr.inj h), fun ⟨h1, h2⟩ ↦ by subst h1; subst h2; rfl⟩

instance nonempty [Nonempty X] : Nonempty (CompleteBernsteinSpace X) :=
  ⟨vertex (Classical.arbitrary X)⟩

instance nontrivial [Nontrivial X] : Nontrivial (CompleteBernsteinSpace X) :=
  vertex_injective.nontrivial

/-- If `X` is nontrivial, `CompleteBernsteinSpace X` is not a subsingleton. -/
theorem not_subsingleton [Nontrivial X] : ¬Subsingleton (CompleteBernsteinSpace X) :=
  not_subsingleton_iff_nontrivial.2 inferInstance

/-! ### Topology on `CompleteBernsteinSpace X` -/

variable [TopologicalSpace X]

/-- The open-set predicate defining the topology on `CompleteBernsteinSpace X`. -/
def IsOpenSet (W : Set (CompleteBernsteinSpace X)) : Prop :=
  IsOpen (vertex ⁻¹' W) ∧
  (∀ e : Edge X, IsOpen (edgePt e ⁻¹' W)) ∧
  (∀ x, vertex x ∈ W → ∀ y (hxy : x ≠ y),
    (∃ ε : ℝ, 0 < ε ∧ ∀ s : OpenB, dist s.val p₀ < ε → edgePt ⟨(x, y), hxy⟩ s ∈ W) ∧
    (∃ ε : ℝ, 0 < ε ∧ ∀ s : OpenB, dist s.val p₁ < ε → edgePt ⟨(y, x), hxy.symm⟩ s ∈ W)) ∧
  (∀ x, vertex x ∈ W → ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ vertex ⁻¹' W ∧
    ∀ u ∈ U, ∀ v ∈ U, ∀ (huv : u ≠ v), ∀ s : OpenB, edgePt ⟨(u, v), huv⟩ s ∈ W)

instance instTopologicalSpace : TopologicalSpace (CompleteBernsteinSpace X) where
  IsOpen := IsOpenSet
  isOpen_univ := by
    refine ⟨isOpen_univ, fun _ ↦ isOpen_univ, fun _ _ _ _ ↦ ⟨⟨1, one_pos, fun _ _ ↦ trivial⟩,
      ⟨1, one_pos, fun _ _ ↦ trivial⟩⟩, fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _,
      fun _ _ _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter W₁ W₂ h₁ h₂ := by
    refine ⟨h₁.1.inter h₂.1, fun e ↦ (h₁.2.1 e).inter (h₂.2.1 e), fun x hx y hxy ↦ ?_,
      fun x hx ↦ ?_⟩
    · obtain ⟨⟨ε₁, hε₁, h₁out⟩, ⟨δ₁, hδ₁, h₁in⟩⟩ := h₁.2.2.1 x hx.1 y hxy
      obtain ⟨⟨ε₂, hε₂, h₂out⟩, ⟨δ₂, hδ₂, h₂in⟩⟩ := h₂.2.2.1 x hx.2 y hxy
      refine ⟨⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun s hs ↦
        ⟨h₁out s (lt_of_lt_of_le hs (min_le_left _ _)),
         h₂out s (lt_of_lt_of_le hs (min_le_right _ _))⟩⟩,
        ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun s hs ↦
          ⟨h₁in s (lt_of_lt_of_le hs (min_le_left _ _)),
           h₂in s (lt_of_lt_of_le hs (min_le_right _ _))⟩⟩⟩
    · obtain ⟨U₁, hU₁, hx₁, hsub₁, hedge₁⟩ := h₁.2.2.2 x hx.1
      obtain ⟨U₂, hU₂, hx₂, hsub₂, hedge₂⟩ := h₂.2.2.2 x hx.2
      exact ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hx₁, hx₂⟩,
        inter_subset_inter hsub₁ hsub₂,
        fun u hu v hv huv s ↦ ⟨hedge₁ u hu.1 v hv.1 huv s, hedge₂ u hu.2 v hv.2 huv s⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun e ↦ ?_, fun x hx y hxy ↦ ?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (hS W hW).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (hS W hW).2.1 e
    · obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 hx
      obtain ⟨⟨ε₁, hε₁, hout⟩, ⟨ε₂, hε₂, hin⟩⟩ := (hS W hW).2.2.1 x hxW y hxy
      exact ⟨⟨ε₁, hε₁, fun s hs ↦ mem_sUnion.2 ⟨W, hW, hout s hs⟩⟩,
        ⟨ε₂, hε₂, fun s hs ↦ mem_sUnion.2 ⟨W, hW, hin s hs⟩⟩⟩
    · obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 hx
      obtain ⟨U, hU, hxU, hsub, hedge⟩ := (hS W hW).2.2.2 x hxW
      exact ⟨U, hU, hxU, hsub.trans (preimage_mono (subset_sUnion_of_mem hW)),
        fun u hu v hv huv s ↦ mem_sUnion.2 ⟨W, hW, hedge u hu v hv huv s⟩⟩

theorem isOpen_iff {W : Set (CompleteBernsteinSpace X)} : IsOpen W ↔ IsOpenSet W := Iff.rfl

theorem continuous_vertex : Continuous (vertex : X → CompleteBernsteinSpace X) :=
  continuous_def.2 fun _ hW ↦ hW.1

theorem continuous_edgePt (e : Edge X) : Continuous (edgePt e) :=
  continuous_def.2 fun _ hW ↦ hW.2.1 e

/-- A set containing no vertices is open whenever its trace on every open edge is open. -/
theorem isOpen_of_disjoint_range_vertex {W : Set (CompleteBernsteinSpace X)}
    (hdisj : ∀ x, vertex x ∉ W) (hedge : ∀ e : Edge X, IsOpen (edgePt e ⁻¹' W)) :
    IsOpen W := by
  refine ⟨?_, hedge, fun x hx ↦ (hdisj x hx).elim, fun x hx ↦ (hdisj x hx).elim⟩
  have hpre : vertex ⁻¹' W = ∅ := eq_empty_of_forall_notMem hdisj
  rw [hpre]
  exact isOpen_empty

/-- A general open neighbourhood of `vertex '' U`: it contains all internal edges inside the
sub-neighbourhoods `N x` (`x ∈ U`) and collars of radius `ε u v` around endpoints in `U`. -/
def halfEdgeNbhd (U : Set X) (N : X → Set X) (ε : X → X → ℝ) : Set (CompleteBernsteinSpace X) :=
  { z | match z with
    | Sum.inl x => x ∈ U
    | Sum.inr (e, s) =>
      (∃ x ∈ U, e.val.1 ∈ N x ∧ e.val.2 ∈ N x) ∨
      (e.val.1 ∈ U ∧ dist s.val p₀ < ε e.val.1 e.val.2) ∨
      (e.val.2 ∈ U ∧ dist s.val p₁ < ε e.val.2 e.val.1) }

omit [TopologicalSpace X] in
theorem preimage_vertex_halfEdgeNbhd (U : Set X) (N : X → Set X) (ε : X → X → ℝ) :
    vertex ⁻¹' halfEdgeNbhd U N ε = U := rfl

theorem isOpen_halfEdgeNbhd {U : Set X} {N : X → Set X} {ε : X → X → ℝ}
    (hU : IsOpen U) (hN_open : ∀ x ∈ U, IsOpen (N x)) (hN_mem : ∀ x ∈ U, x ∈ N x)
    (hN_sub : ∀ x ∈ U, N x ⊆ U) (hε : ∀ u ∈ U, ∀ v, u ≠ v → 0 < ε u v) :
    IsOpen (halfEdgeNbhd U N ε) := by
  refine ⟨hU, fun e ↦ ?_, fun x hx y hxy ↦ ?_, fun x hx ↦ ?_⟩
  · have hset : edgePt e ⁻¹' halfEdgeNbhd U N ε =
        { s : OpenB | ∃ x ∈ U, e.val.1 ∈ N x ∧ e.val.2 ∈ N x } ∪
        ({ s : OpenB | e.val.1 ∈ U } ∩ { s : OpenB | dist s.val p₀ < ε e.val.1 e.val.2 }) ∪
        ({ s : OpenB | e.val.2 ∈ U } ∩ { s : OpenB | dist s.val p₁ < ε e.val.2 e.val.1 }) := by
      ext s
      change ((∃ x ∈ U, e.val.1 ∈ N x ∧ e.val.2 ∈ N x) ∨
        (e.val.1 ∈ U ∧ dist s.val p₀ < ε e.val.1 e.val.2) ∨
        (e.val.2 ∈ U ∧ dist s.val p₁ < ε e.val.2 e.val.1)) ↔
        (((∃ x ∈ U, e.val.1 ∈ N x ∧ e.val.2 ∈ N x) ∨
          (e.val.1 ∈ U ∧ dist s.val p₀ < ε e.val.1 e.val.2)) ∨
          (e.val.2 ∈ U ∧ dist s.val p₁ < ε e.val.2 e.val.1))
      exact or_assoc.symm
    rw [hset]
    exact (isOpen_const.union
      (isOpen_const.inter
        (isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const))).union
      (isOpen_const.inter
        (isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const))
  · exact ⟨⟨ε x y, hε x hx y hxy, fun _ hs ↦ Or.inr (Or.inl ⟨hx, hs⟩)⟩,
      ⟨ε x y, hε x hx y hxy, fun _ hs ↦ Or.inr (Or.inr ⟨hx, hs⟩)⟩⟩
  · exact ⟨N x, hN_open x hx, hN_mem x hx, hN_sub x hx,
      fun _ hu _ hv _ _ ↦ Or.inl ⟨x, hx, hu, hv⟩⟩

/-- Canonical open lift of an open set `U ⊆ X` with collar radius `r`. -/
def openLiftWith (U : Set X) (r : ℝ) : Set (CompleteBernsteinSpace X) :=
  halfEdgeNbhd U (fun _ ↦ U) (fun _ _ ↦ r)

theorem isOpen_openLiftWith {U : Set X} (hU : IsOpen U) {r : ℝ} (hr : 0 < r) :
    IsOpen (openLiftWith U r) :=
  isOpen_halfEdgeNbhd hU (fun _ _ ↦ hU) (fun _ hx ↦ hx) (fun _ _ ↦ subset_rfl)
    (fun _ _ _ _ ↦ hr)

omit [TopologicalSpace X] in
theorem preimage_vertex_openLiftWith (U : Set X) (r : ℝ) :
    vertex ⁻¹' openLiftWith U r = U := rfl

/-! ### Embeddings of vertices and open edges -/

/-- The vertex map `X → CompleteBernsteinSpace X` is a closed embedding. -/
theorem isClosedEmbedding_vertex : IsClosedEmbedding (vertex : X → CompleteBernsteinSpace X) := by
  refine ⟨⟨⟨?_⟩, vertex_injective⟩, ?_⟩
  · ext U
    rw [isOpen_induced_iff]
    refine ⟨fun hU ↦ ⟨openLiftWith U (d₀ / 2), isOpen_openLiftWith hU (half_pos d₀_pos),
      preimage_vertex_openLiftWith U (d₀ / 2)⟩, ?_⟩
    rintro ⟨W, hW, rfl⟩
    exact hW.1
  · rw [← isOpen_compl_iff]
    refine isOpen_of_disjoint_range_vertex (fun x hx ↦ hx (mem_range_self x)) fun e ↦ ?_
    have hpre : edgePt e ⁻¹' (range vertex)ᶜ = univ := by
      ext s
      simp only [mem_preimage, mem_compl_iff, mem_range, mem_univ, iff_true]
      rintro ⟨x, hx⟩
      exact vertex_ne_edgePt x e s hx
    rw [hpre]
    exact isOpen_univ

/-- Each open edge `OpenB → CompleteBernsteinSpace X` is an open embedding. -/
theorem isOpenEmbedding_edgePt (e : Edge X) : IsOpenEmbedding (edgePt e) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_edgePt e)
    (edgePt_injective e) fun P hP ↦ ?_
  refine isOpen_of_disjoint_range_vertex ?_ fun e' ↦ ?_
  · rintro x ⟨s, _, hs⟩
    exact vertex_ne_edgePt x e s hs.symm
  · by_cases he : e' = e
    · subst he
      rwa [preimage_image_eq _ (edgePt_injective e')]
    · have hpre : edgePt e' ⁻¹' (edgePt e '' P) = ∅ := by
        ext s
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨t, _, ht⟩
        exact he (edgePt_eq_iff.1 ht).1.symm
      rw [hpre]
      exact isOpen_empty

/-! ### T₁ and Hausdorff separation -/

/-- `CompleteBernsteinSpace X` is T₁ whenever `X` is T₁. -/
instance t1Space [T1Space X] : T1Space (CompleteBernsteinSpace X) where
  t1 z := by
    rw [← isOpen_compl_iff]
    rcases z with x | ⟨e, s⟩
    · change IsOpen ({vertex x}ᶜ : Set (CompleteBernsteinSpace X))
      refine ⟨?_, fun e ↦ ?_, fun y hy w hwy ↦ ?_, fun y hy ↦ ?_⟩
      · have hpre : vertex ⁻¹' ({vertex x}ᶜ) = ({x}ᶜ : Set X) := by
          ext u
          simp [vertex_injective.eq_iff]
        rw [hpre]
        exact isClosed_singleton.isOpen_compl
      · have hpre : edgePt e ⁻¹' ({vertex x}ᶜ) = univ := by
          ext t
          exact iff_of_true (vertex_ne_edgePt x e t).symm trivial
        rw [hpre]
        exact isOpen_univ
      · refine ⟨⟨1, one_pos, fun t _ ↦ (vertex_ne_edgePt x _ t).symm⟩,
          ⟨1, one_pos, fun t _ ↦ (vertex_ne_edgePt x _ t).symm⟩⟩
      · refine ⟨{x}ᶜ, isClosed_singleton.isOpen_compl, ?_, ?_,
          fun _ _ _ _ _ t ↦ (vertex_ne_edgePt x _ t).symm⟩
        · exact fun h ↦ hy (congrArg vertex h)
        · intro u hu hux
          exact hu (vertex_injective hux)
    · change IsOpen ({edgePt e s}ᶜ : Set (CompleteBernsteinSpace X))
      refine ⟨?_, fun e' ↦ ?_, fun y _ w hwy ↦ ?_, fun y _ ↦ ?_⟩
      · have hpre : vertex ⁻¹' ({edgePt e s}ᶜ) = univ := by
          ext u
          exact iff_of_true (vertex_ne_edgePt u e s) trivial
        rw [hpre]
        exact isOpen_univ
      · by_cases he : e' = e
        · subst he
          have hpre : edgePt e' ⁻¹' ({edgePt e' s}ᶜ) = ({s}ᶜ : Set OpenB) := by
            ext t
            simp [edgePt_eq_iff]
          rw [hpre]
          exact isClosed_singleton.isOpen_compl
        · have hpre : edgePt e' ⁻¹' ({edgePt e s}ᶜ) = univ := by
            ext t
            simp [edgePt_eq_iff, he]
          rw [hpre]
          exact isOpen_univ
      · refine ⟨⟨dist s.val p₀, dist_pos.2 s.property.1, fun t ht heq ↦ ?_⟩,
          ⟨dist s.val p₁, dist_pos.2 s.property.2, fun t ht heq ↦ ?_⟩⟩
        · obtain ⟨_, rfl⟩ := edgePt_eq_iff.1 heq
          exact lt_irrefl _ ht
        · obtain ⟨_, rfl⟩ := edgePt_eq_iff.1 heq
          exact lt_irrefl _ ht
      · by_cases hy1 : y = e.val.1
        · refine ⟨{e.val.2}ᶜ, isClosed_singleton.isOpen_compl, ?_,
            fun u _ ↦ vertex_ne_edgePt u e s, fun u _ v hv huv t heq ↦ ?_⟩
          · rw [hy1]
            exact e.property
          · obtain ⟨he', _⟩ := edgePt_eq_iff.1 heq
            exact hv (congrArg (fun p : Edge X ↦ p.val.2) he')
        · refine ⟨{e.val.1}ᶜ, isClosed_singleton.isOpen_compl, hy1,
            fun u _ ↦ vertex_ne_edgePt u e s, fun u hu v _ huv t heq ↦ ?_⟩
          obtain ⟨he', _⟩ := edgePt_eq_iff.1 heq
          exact hu (congrArg (fun p : Edge X ↦ p.val.1) he')

omit [TopologicalSpace X] in
theorem disjoint_openLiftWith {U V : Set X} (hUV : Disjoint U V) {r : ℝ} (hr : r ≤ d₀ / 2) :
    Disjoint (openLiftWith U r) (openLiftWith V r) := by
  rw [disjoint_left]
  intro z hzU hzV
  rcases z with x | ⟨e, s⟩
  · exact disjoint_left.1 hUV hzU hzV
  · rcases hzU with ⟨_, _, huU, hvU⟩ | ⟨huU, hsU⟩ | ⟨hvU, hsU⟩
    · rcases hzV with ⟨_, _, huV, _⟩ | ⟨huV, _⟩ | ⟨hvV, _⟩
      · exact disjoint_left.1 hUV huU huV
      · exact disjoint_left.1 hUV huU huV
      · exact disjoint_left.1 hUV hvU hvV
    · rcases hzV with ⟨_, _, huV, _⟩ | ⟨huV, _⟩ | ⟨_, hsV⟩
      · exact disjoint_left.1 hUV huU huV
      · exact disjoint_left.1 hUV huU huV
      · have htri : d₀ ≤ dist s.val p₀ + dist s.val p₁ := by
          simpa [d₀, dist_comm] using dist_triangle p₀ s.val p₁
        linarith
    · rcases hzV with ⟨_, _, _, hvV⟩ | ⟨_, hsV⟩ | ⟨hvV, _⟩
      · exact disjoint_left.1 hUV hvU hvV
      · have htri : d₀ ≤ dist s.val p₀ + dist s.val p₁ := by
          simpa [d₀, dist_comm] using dist_triangle p₀ s.val p₁
        linarith
      · exact disjoint_left.1 hUV hvU hvV

private theorem t2Separation_vertex_edgePt [T2Space X] (x : X) (e : Edge X) (s : OpenB) :
    ∃ U V : Set (CompleteBernsteinSpace X), IsOpen U ∧ IsOpen V ∧
      vertex x ∈ U ∧ edgePt e s ∈ V ∧ Disjoint U V := by
  have hx1 : ∃ U₁ : Set X, IsOpen U₁ ∧ x ∈ U₁ ∧ (e.val.1 ∈ U₁ → e.val.1 = x) := by
    by_cases h : e.val.1 = x
    · exact ⟨univ, isOpen_univ, trivial, fun _ ↦ h⟩
    · obtain ⟨U₁, V₁, hU₁, _, hxU₁, heV₁, hdisj⟩ := t2_separation (Ne.symm h)
      exact ⟨U₁, hU₁, hxU₁, fun heU₁ ↦ (disjoint_left.1 hdisj heU₁ heV₁).elim⟩
  have hx2 : ∃ U₂ : Set X, IsOpen U₂ ∧ x ∈ U₂ ∧ (e.val.2 ∈ U₂ → e.val.2 = x) := by
    by_cases h : e.val.2 = x
    · exact ⟨univ, isOpen_univ, trivial, fun _ ↦ h⟩
    · obtain ⟨U₂, V₂, hU₂, _, hxU₂, heV₂, hdisj⟩ := t2_separation (Ne.symm h)
      exact ⟨U₂, hU₂, hxU₂, fun heU₂ ↦ (disjoint_left.1 hdisj heU₂ heV₂).elim⟩
  obtain ⟨U₁, hU₁, hxU₁, h1⟩ := hx1
  obtain ⟨U₂, hU₂, hxU₂, h2⟩ := hx2
  let U : Set X := U₁ ∩ U₂
  have hU : IsOpen U := hU₁.inter hU₂
  have hxU : x ∈ U := ⟨hxU₁, hxU₂⟩
  have hnotBoth : ¬(e.val.1 ∈ U ∧ e.val.2 ∈ U) := by
    rintro ⟨he1, he2⟩
    exact e.property ((h1 he1.1).trans (h2 he2.2).symm)
  let r : ℝ := min (dist s.val p₀) (dist s.val p₁) / 2
  have hs0 : 0 < dist s.val p₀ := dist_pos.2 s.property.1
  have hs1 : 0 < dist s.val p₁ := dist_pos.2 s.property.2
  have hr_pos : 0 < r := half_pos (lt_min hs0 hs1)
  have hr_lt0 : r < dist s.val p₀ := by
    have hle : min (dist s.val p₀) (dist s.val p₁) ≤ dist s.val p₀ := min_le_left _ _
    change min (dist s.val p₀) (dist s.val p₁) / 2 < dist s.val p₀
    linarith
  have hr_lt1 : r < dist s.val p₁ := by
    have hle : min (dist s.val p₀) (dist s.val p₁) ≤ dist s.val p₁ := min_le_right _ _
    change min (dist s.val p₀) (dist s.val p₁) / 2 < dist s.val p₁
    linarith
  let P : Set OpenB := { t : OpenB | r < dist t.val p₀ ∧ r < dist t.val p₁ }
  have hP : IsOpen P :=
    (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)).inter
      (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const))
  refine ⟨openLiftWith U r, edgePt e '' P, isOpen_openLiftWith hU hr_pos,
    (isOpenEmbedding_edgePt e).isOpenMap P hP, hxU, ⟨s, ⟨hr_lt0, hr_lt1⟩, rfl⟩, ?_⟩
  rw [disjoint_left]
  rintro _ hzU ⟨t, ⟨ht0, ht1⟩, rfl⟩
  rcases hzU with ⟨_, _, he1, he2⟩ | ⟨_, hlt⟩ | ⟨_, hlt⟩
  · exact hnotBoth ⟨he1, he2⟩
  · linarith
  · linarith

/-- `CompleteBernsteinSpace X` is Hausdorff whenever `X` is Hausdorff. -/
instance t2Space [T2Space X] : T2Space (CompleteBernsteinSpace X) where
  t2 z₁ z₂ hne := by
    rcases z₁ with x₁ | ⟨e₁, s₁⟩ <;> rcases z₂ with x₂ | ⟨e₂, s₂⟩
    · have hx : x₁ ≠ x₂ := fun h ↦ hne (congrArg vertex h)
      obtain ⟨U, V, hU, hV, hx₁, hx₂, hUV⟩ := t2_separation hx
      exact ⟨openLiftWith U (d₀ / 2), openLiftWith V (d₀ / 2),
        isOpen_openLiftWith hU (half_pos d₀_pos), isOpen_openLiftWith hV (half_pos d₀_pos),
        hx₁, hx₂, disjoint_openLiftWith hUV le_rfl⟩
    · exact t2Separation_vertex_edgePt x₁ e₂ s₂
    · obtain ⟨U, V, hU, hV, hx₂, hs₁, hUV⟩ := t2Separation_vertex_edgePt x₂ e₁ s₁
      exact ⟨V, U, hV, hU, hs₁, hx₂, hUV.symm⟩
    · by_cases he : e₁ = e₂
      · subst he
        have hs : s₁ ≠ s₂ := fun h ↦ hne (congrArg (edgePt e₁) h)
        obtain ⟨P, Q, hP, hQ, hs₁, hs₂, hPQ⟩ := t2_separation hs
        refine ⟨edgePt e₁ '' P, edgePt e₁ '' Q,
          (isOpenEmbedding_edgePt e₁).isOpenMap P hP,
          (isOpenEmbedding_edgePt e₁).isOpenMap Q hQ,
          ⟨s₁, hs₁, rfl⟩, ⟨s₂, hs₂, rfl⟩, ?_⟩
        exact disjoint_image_of_injective (edgePt_injective e₁) hPQ
      · refine ⟨edgePt e₁ '' univ, edgePt e₂ '' univ,
          (isOpenEmbedding_edgePt e₁).isOpenMap univ isOpen_univ,
          (isOpenEmbedding_edgePt e₂).isOpenMap univ isOpen_univ,
          ⟨s₁, trivial, rfl⟩, ⟨s₂, trivial, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro _ ⟨t₁, _, rfl⟩ ⟨t₂, _, ht⟩
        exact he (edgePt_eq_iff.1 ht).1.symm

/-! ### Normality and complete normality -/

private theorem exists_collar_avoiding_closed {F : Set (CompleteBernsteinSpace X)} (hF : IsClosed F)
    {U : Set X} (hUF : ∀ x ∈ U, vertex x ∉ F) :
    ∃ ε : X → X → ℝ,
      (∀ u ∈ U, ∀ v, u ≠ v → 0 < ε u v ∧ ε u v ≤ d₀ / 4) ∧
      (∀ u ∈ U, ∀ v, ∀ huv : u ≠ v, ∀ s : OpenB,
        dist s.val p₀ ≤ ε u v → edgePt ⟨(u, v), huv⟩ s ∉ F) ∧
      (∀ u ∈ U, ∀ v, ∀ huv : u ≠ v, ∀ s : OpenB,
        dist s.val p₁ ≤ ε u v → edgePt ⟨(v, u), huv.symm⟩ s ∉ F) := by
  classical
  have hex : ∀ u v : X, ∃ r : ℝ,
      0 < r ∧ r ≤ d₀ / 4 ∧
      (u ∈ U → ∀ huv : u ≠ v,
        (∀ s : OpenB, dist s.val p₀ ≤ r → edgePt ⟨(u, v), huv⟩ s ∉ F) ∧
        (∀ s : OpenB, dist s.val p₁ ≤ r → edgePt ⟨(v, u), huv.symm⟩ s ∉ F)) := by
    intro u v
    by_cases h : u ∈ U ∧ u ≠ v
    · obtain ⟨hu, huv⟩ := h
      obtain ⟨⟨δ₁, hδ₁, hout⟩, ⟨δ₂, hδ₂, hin⟩⟩ := hF.isOpen_compl.2.2.1 u (hUF u hu) v huv
      let r : ℝ := min (min δ₁ δ₂ / 2) (d₀ / 4)
      have hmin_pos : 0 < min δ₁ δ₂ := lt_min hδ₁ hδ₂
      have hr_pos : 0 < r := lt_min (half_pos hmin_pos) (by linarith [d₀_pos])
      have hr_le : r ≤ d₀ / 4 := min_le_right _ _
      have hr_lt₁ : r < δ₁ := by
        have h1 : r ≤ min δ₁ δ₂ / 2 := min_le_left _ _
        have h2 : min δ₁ δ₂ ≤ δ₁ := min_le_left _ _
        linarith
      have hr_lt₂ : r < δ₂ := by
        have h1 : r ≤ min δ₁ δ₂ / 2 := min_le_left _ _
        have h2 : min δ₁ δ₂ ≤ δ₂ := min_le_right _ _
        linarith
      refine ⟨r, hr_pos, hr_le, fun _ huv' ↦ ⟨fun s hs ↦ ?_, fun s hs ↦ ?_⟩⟩
      · exact hout s (lt_of_le_of_lt hs hr_lt₁)
      · exact hin s (lt_of_le_of_lt hs hr_lt₂)
    · refine ⟨d₀ / 4, by linarith [d₀_pos], le_rfl, fun hu huv ↦ (h ⟨hu, huv⟩).elim⟩
  choose ε hε_pos hε_le hε_avoid using hex
  exact ⟨ε, fun u _ v _ ↦ ⟨hε_pos u v, hε_le u v⟩,
    fun u hu v huv s hs ↦ (hε_avoid u v hu huv).1 s hs,
    fun u hu v huv s hs ↦ (hε_avoid u v hu huv).2 s hs⟩

private theorem exists_internal_nbhd_avoiding_closed
    {F : Set (CompleteBernsteinSpace X)} (hF : IsClosed F)
    {U : Set X} (hU : IsOpen U) (hUF : ∀ x ∈ U, vertex x ∉ F) :
    ∃ N : X → Set X,
      (∀ x ∈ U, IsOpen (N x)) ∧
      (∀ x ∈ U, x ∈ N x) ∧
      (∀ x ∈ U, N x ⊆ U) ∧
      (∀ x ∈ U, ∀ u ∈ N x, ∀ v ∈ N x, ∀ huv : u ≠ v, ∀ s : OpenB,
        edgePt ⟨(u, v), huv⟩ s ∉ F) := by
  classical
  have hex : ∀ x : X, ∃ N : Set X,
      x ∈ U → IsOpen N ∧ x ∈ N ∧ N ⊆ U ∧
        ∀ u ∈ N, ∀ v ∈ N, ∀ huv : u ≠ v, ∀ s : OpenB, edgePt ⟨(u, v), huv⟩ s ∉ F := by
    intro x
    by_cases hx : x ∈ U
    · obtain ⟨V, hV, hxV, _, hedge⟩ := hF.isOpen_compl.2.2.2 x (hUF x hx)
      exact ⟨V ∩ U, fun _ ↦ ⟨hV.inter hU, ⟨hxV, hx⟩, inter_subset_right,
        fun u hu v hv huv s ↦ hedge u hu.1 v hv.1 huv s⟩⟩
    · exact ⟨∅, fun h ↦ (hx h).elim⟩
  choose N hN using hex
  exact ⟨N, fun x hx ↦ (hN x hx).1, fun x hx ↦ (hN x hx).2.1,
    fun x hx ↦ (hN x hx).2.2.1, fun x hx ↦ (hN x hx).2.2.2⟩

/-- Core separation lemma: separated subsets of `CompleteBernsteinSpace X` whose vertex traces
admit disjoint open neighbourhoods in `X` admit disjoint open neighbourhoods in
`CompleteBernsteinSpace X`. -/
private theorem exists_disjoint_open_of_separated_and_vertex_sep
    {A B : Set (CompleteBernsteinSpace X)} (hAB : Disjoint (closure A) B)
    (hBA : Disjoint A (closure B))
    {U₀ V₀ : Set X} (hU₀ : IsOpen U₀) (hV₀ : IsOpen V₀) (hUV₀ : Disjoint U₀ V₀)
    (hAU₀ : vertex ⁻¹' A ⊆ U₀) (hBV₀ : vertex ⁻¹' B ⊆ V₀) :
    ∃ G_A G_B : Set (CompleteBernsteinSpace X), IsOpen G_A ∧ IsOpen G_B ∧
      A ⊆ G_A ∧ B ⊆ G_B ∧ Disjoint G_A G_B := by
  let U_A : Set X := U₀ \ (vertex ⁻¹' closure B)
  let U_B : Set X := V₀ \ (vertex ⁻¹' closure A)
  have hU_A : IsOpen U_A := hU₀.sdiff (isClosed_closure.preimage continuous_vertex)
  have hU_B : IsOpen U_B := hV₀.sdiff (isClosed_closure.preimage continuous_vertex)
  have hU_disj : Disjoint U_A U_B := hUV₀.mono sdiff_subset sdiff_subset
  have hA_sub : vertex ⁻¹' A ⊆ U_A := fun x hx ↦ ⟨hAU₀ hx, disjoint_left.1 hBA hx⟩
  have hB_sub : vertex ⁻¹' B ⊆ U_B := fun x hx ↦ ⟨hBV₀ hx, disjoint_right.1 hAB hx⟩
  have hUA_avoid : ∀ x ∈ U_A, vertex x ∉ closure B := fun _ hx ↦ hx.2
  have hUB_avoid : ∀ x ∈ U_B, vertex x ∉ closure A := fun _ hx ↦ hx.2
  obtain ⟨N, hN_open, hN_mem, hN_sub, hN_avoid⟩ :=
    exists_internal_nbhd_avoiding_closed isClosed_closure hU_A hUA_avoid
  obtain ⟨M, hM_open, hM_mem, hM_sub, hM_avoid⟩ :=
    exists_internal_nbhd_avoiding_closed isClosed_closure hU_B hUB_avoid
  obtain ⟨εA, hεA_bd, hεA_out, hεA_in⟩ :=
    exists_collar_avoiding_closed isClosed_closure hUA_avoid
  obtain ⟨εB, hεB_bd, hεB_out, hεB_in⟩ :=
    exists_collar_avoiding_closed isClosed_closure hUB_avoid
  let O_A : Set (CompleteBernsteinSpace X) := halfEdgeNbhd U_A N εA
  let O_B : Set (CompleteBernsteinSpace X) := halfEdgeNbhd U_B M εB
  have hOA_open : IsOpen O_A :=
    isOpen_halfEdgeNbhd hU_A hN_open hN_mem hN_sub fun u hu v huv ↦ (hεA_bd u hu v huv).1
  have hOB_open : IsOpen O_B :=
    isOpen_halfEdgeNbhd hU_B hM_open hM_mem hM_sub fun u hu v huv ↦ (hεB_bd u hu v huv).1
  have hO_disj : Disjoint O_A O_B := by
    rw [disjoint_left]
    intro z hzA hzB
    rcases z with x | ⟨e, s⟩
    · exact disjoint_left.1 hU_disj hzA hzB
    · rcases hzA with ⟨x, hx, huN, hvN⟩ | ⟨huA, hsA⟩ | ⟨hvA, hsA⟩
      · have huA : e.val.1 ∈ U_A := hN_sub x hx huN
        have hvA : e.val.2 ∈ U_A := hN_sub x hx hvN
        rcases hzB with ⟨y, hy, huM, _⟩ | ⟨huB, _⟩ | ⟨hvB, _⟩
        · exact disjoint_left.1 hU_disj huA (hM_sub y hy huM)
        · exact disjoint_left.1 hU_disj huA huB
        · exact disjoint_left.1 hU_disj hvA hvB
      · rcases hzB with ⟨y, hy, huM, _⟩ | ⟨huB, _⟩ | ⟨hvB, hsB⟩
        · exact disjoint_left.1 hU_disj huA (hM_sub y hy huM)
        · exact disjoint_left.1 hU_disj huA huB
        · have h1 := (hεA_bd e.val.1 huA e.val.2 e.property).2
          have h2 := (hεB_bd e.val.2 hvB e.val.1 e.property.symm).2
          have htri : d₀ ≤ dist s.val p₀ + dist s.val p₁ := by
            simpa [d₀, dist_comm] using dist_triangle p₀ s.val p₁
          linarith [d₀_pos]
      · rcases hzB with ⟨y, hy, _, hvM⟩ | ⟨huB, hsB⟩ | ⟨hvB, _⟩
        · exact disjoint_left.1 hU_disj hvA (hM_sub y hy hvM)
        · have h1 := (hεA_bd e.val.2 hvA e.val.1 e.property.symm).2
          have h2 := (hεB_bd e.val.1 huB e.val.2 e.property).2
          have htri : d₀ ≤ dist s.val p₀ + dist s.val p₁ := by
            simpa [d₀, dist_comm] using dist_triangle p₀ s.val p₁
          linarith [d₀_pos]
        · exact disjoint_left.1 hU_disj hvA hvB
  have hcl_OB_A : ∀ e : Edge X, Disjoint (closure (edgePt e ⁻¹' O_B)) (edgePt e ⁻¹' A) := by
    intro e
    by_cases hM_both : ∃ y ∈ U_B, e.val.1 ∈ M y ∧ e.val.2 ∈ M y
    · obtain ⟨y, hy, huM, hvM⟩ := hM_both
      rw [disjoint_right]
      intro s hsA _
      exact hM_avoid y hy e.val.1 huM e.val.2 hvM e.property s (subset_closure hsA)
    · let F : Set OpenB :=
        ({ s : OpenB | e.val.1 ∈ U_B } ∩ { s : OpenB | dist s.val p₀ ≤ εB e.val.1 e.val.2 }) ∪
        ({ s : OpenB | e.val.2 ∈ U_B } ∩ { s : OpenB | dist s.val p₁ ≤ εB e.val.2 e.val.1 })
      have hF_closed : IsClosed F :=
        (isClosed_const.inter
          (isClosed_le (continuous_subtypeVal.dist continuous_const) continuous_const)).union
          (isClosed_const.inter
            (isClosed_le (continuous_subtypeVal.dist continuous_const) continuous_const))
      have hsub_F : edgePt e ⁻¹' O_B ⊆ F := by
        intro s hs
        rcases hs with hboth | ⟨huB, hlt⟩ | ⟨hvB, hlt⟩
        · exact (hM_both hboth).elim
        · exact Or.inl ⟨huB, hlt.le⟩
        · exact Or.inr ⟨hvB, hlt.le⟩
      refine (disjoint_left.2 fun s hsF hsA ↦ ?_).mono_left (closure_minimal hsub_F hF_closed)
      rcases hsF with ⟨huB, hle⟩ | ⟨hvB, hle⟩
      · exact hεB_out e.val.1 huB e.val.2 e.property s hle (subset_closure hsA)
      · exact hεB_in e.val.2 hvB e.val.1 e.property.symm s hle (subset_closure hsA)
  have hcl_OA_B : ∀ e : Edge X, Disjoint (closure (edgePt e ⁻¹' O_A)) (edgePt e ⁻¹' B) := by
    intro e
    by_cases hN_both : ∃ x ∈ U_A, e.val.1 ∈ N x ∧ e.val.2 ∈ N x
    · obtain ⟨x, hx, huN, hvN⟩ := hN_both
      rw [disjoint_right]
      intro s hsB _
      exact hN_avoid x hx e.val.1 huN e.val.2 hvN e.property s (subset_closure hsB)
    · let F : Set OpenB :=
        ({ s : OpenB | e.val.1 ∈ U_A } ∩ { s : OpenB | dist s.val p₀ ≤ εA e.val.1 e.val.2 }) ∪
        ({ s : OpenB | e.val.2 ∈ U_A } ∩ { s : OpenB | dist s.val p₁ ≤ εA e.val.2 e.val.1 })
      have hF_closed : IsClosed F :=
        (isClosed_const.inter
          (isClosed_le (continuous_subtypeVal.dist continuous_const) continuous_const)).union
          (isClosed_const.inter
            (isClosed_le (continuous_subtypeVal.dist continuous_const) continuous_const))
      have hsub_F : edgePt e ⁻¹' O_A ⊆ F := by
        intro s hs
        rcases hs with hboth | ⟨huA, hlt⟩ | ⟨hvA, hlt⟩
        · exact (hN_both hboth).elim
        · exact Or.inl ⟨huA, hlt.le⟩
        · exact Or.inr ⟨hvA, hlt.le⟩
      refine (disjoint_left.2 fun s hsF hsB ↦ ?_).mono_left (closure_minimal hsub_F hF_closed)
      rcases hsF with ⟨huA, hle⟩ | ⟨hvA, hle⟩
      · exact hεA_out e.val.1 huA e.val.2 e.property s hle (subset_closure hsB)
      · exact hεA_in e.val.2 hvA e.val.1 e.property.symm s hle (subset_closure hsB)
  have hedge_sep : ∀ e : Edge X, ∃ P Q : Set OpenB, IsOpen P ∧ IsOpen Q ∧
      edgePt e ⁻¹' A ⊆ P ∧ edgePt e ⁻¹' B ⊆ Q ∧ Disjoint P Q := by
    intro e
    have h1 : Disjoint (closure (edgePt e ⁻¹' A)) (edgePt e ⁻¹' B) :=
      (hAB.preimage (edgePt e)).mono_left ((continuous_edgePt e).closure_preimage_subset A)
    have h2 : Disjoint (edgePt e ⁻¹' A) (closure (edgePt e ⁻¹' B)) :=
      (hBA.preimage (edgePt e)).mono_right ((continuous_edgePt e).closure_preimage_subset B)
    exact separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
  choose P₀ Q₀ hP₀ hQ₀ hAP₀ hBQ₀ hPQ₀ using hedge_sep
  let P : Edge X → Set OpenB := fun e ↦ P₀ e \ closure (edgePt e ⁻¹' O_B)
  let Q : Edge X → Set OpenB := fun e ↦ Q₀ e \ closure (edgePt e ⁻¹' O_A)
  have hP_open : ∀ e, IsOpen (P e) := fun e ↦ (hP₀ e).sdiff isClosed_closure
  have hQ_open : ∀ e, IsOpen (Q e) := fun e ↦ (hQ₀ e).sdiff isClosed_closure
  let G_A : Set (CompleteBernsteinSpace X) := O_A ∪ ⋃ e : Edge X, edgePt e '' P e
  let G_B : Set (CompleteBernsteinSpace X) := O_B ∪ ⋃ e : Edge X, edgePt e '' Q e
  refine ⟨G_A, G_B,
    hOA_open.union (isOpen_iUnion fun e ↦ (isOpenEmbedding_edgePt e).isOpenMap _ (hP_open e)),
    hOB_open.union (isOpen_iUnion fun e ↦ (isOpenEmbedding_edgePt e).isOpenMap _ (hQ_open e)),
    ?_, ?_, ?_⟩
  · intro z hz
    rcases z with x | ⟨e, s⟩
    · exact Or.inl (hA_sub hz)
    · exact Or.inr (mem_iUnion.2 ⟨e, s, ⟨hAP₀ e hz, disjoint_right.1 (hcl_OB_A e) hz⟩, rfl⟩)
  · intro z hz
    rcases z with x | ⟨e, s⟩
    · exact Or.inl (hB_sub hz)
    · exact Or.inr (mem_iUnion.2 ⟨e, s, ⟨hBQ₀ e hz, disjoint_right.1 (hcl_OA_B e) hz⟩, rfl⟩)
  · rw [disjoint_left]
    intro z hzA hzB
    rcases hzA with hzOA | hzPA
    · rcases hzB with hzOB | hzQB
      · exact disjoint_left.1 hO_disj hzOA hzOB
      · obtain ⟨e, s, ⟨_, hsnot⟩, rfl⟩ := mem_iUnion.1 hzQB
        exact hsnot (subset_closure hzOA)
    · obtain ⟨e₁, s₁, ⟨hsP, hsnot⟩, rfl⟩ := mem_iUnion.1 hzPA
      rcases hzB with hzOB | hzQB
      · exact hsnot (subset_closure hzOB)
      · obtain ⟨e₂, s₂, ⟨hsQ, _⟩, heq⟩ := mem_iUnion.1 hzQB
        obtain ⟨rfl, rfl⟩ := edgePt_eq_iff.1 heq
        exact disjoint_left.1 (hPQ₀ e₂) hsP hsQ

/-- `CompleteBernsteinSpace X` is normal whenever `X` is normal. -/
instance normalSpace [NormalSpace X] : NormalSpace (CompleteBernsteinSpace X) where
  normal A B hA hB hAB := by
    have hA' : IsClosed (vertex ⁻¹' A) := hA.preimage continuous_vertex
    have hB' : IsClosed (vertex ⁻¹' B) := hB.preimage continuous_vertex
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ :=
      normal_separation hA' hB' (hAB.preimage vertex)
    exact exists_disjoint_open_of_separated_and_vertex_sep
      (by rwa [hA.closure_eq]) (by rwa [hB.closure_eq]) hU₀ hV₀ hUV₀ hAU₀ hBV₀

/-- `CompleteBernsteinSpace X` is completely normal whenever `X` is completely normal. -/
instance completelyNormalSpace [CompletelyNormalSpace X] :
    CompletelyNormalSpace (CompleteBernsteinSpace X) where
  completely_normal A B hAB hBA := by
    have h1 : Disjoint (closure (vertex ⁻¹' A)) (vertex ⁻¹' B) :=
      (hAB.preimage vertex).mono_left (continuous_vertex.closure_preimage_subset A)
    have h2 : Disjoint (vertex ⁻¹' A) (closure (vertex ⁻¹' B)) :=
      (hBA.preimage vertex).mono_right (continuous_vertex.closure_preimage_subset B)
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    exact separatedNhds_iff_disjoint.1
      (exists_disjoint_open_of_separated_and_vertex_sep hAB hBA hU₀ hV₀ hUV₀ hAU₀ hBV₀)

/-! ### Edge maps, connectedness, and local connectedness -/

/-- The canonical continuous map from `Bernstein` onto the closed edge `e : Edge X`. -/
def edgeMap (e : Edge X) (w : Bernstein) : CompleteBernsteinSpace X :=
  if h0 : w = p₀ then vertex e.val.1
  else if h1 : w = p₁ then vertex e.val.2
  else edgePt e ⟨w, h0, h1⟩

omit [TopologicalSpace X] in
theorem edgeMap_p₀ (e : Edge X) : edgeMap e p₀ = vertex e.val.1 := by
  simp [edgeMap]

omit [TopologicalSpace X] in
theorem edgeMap_p₁ (e : Edge X) : edgeMap e p₁ = vertex e.val.2 := by
  simp [edgeMap, p₀_ne_p₁.symm]

omit [TopologicalSpace X] in
theorem edgeMap_of_mem_openB (e : Edge X) (s : OpenB) :
    edgeMap e s.val = edgePt e s := by
  simp [edgeMap, s.property.1, s.property.2]

theorem continuous_edgeMap (e : Edge X) : Continuous (edgeMap e) := by
  rw [continuous_def]
  intro W hW
  rw [isOpen_iff_mem_nhds]
  intro w hw
  by_cases h0 : w = p₀
  · subst h0
    have hv : vertex e.val.1 ∈ W := by simpa [edgeMap] using hw
    obtain ⟨⟨ε, hε, hout⟩, _⟩ := hW.2.2.1 e.val.1 hv e.val.2 e.property
    let r : ℝ := min ε d₀
    have hr : 0 < r := lt_min hε d₀_pos
    refine Filter.mem_of_superset (Metric.ball_mem_nhds p₀ hr) fun q hq ↦ ?_
    change edgeMap e q ∈ W
    by_cases hq0 : q = p₀
    · simpa [edgeMap, hq0] using hv
    · have hq1 : q ≠ p₁ := by
        intro heq
        subst heq
        have hlt : dist p₁ p₀ < d₀ := lt_of_lt_of_le hq (min_le_right _ _)
        rw [dist_comm] at hlt
        exact lt_irrefl _ hlt
      have hq_lt : dist q p₀ < ε := lt_of_lt_of_le hq (min_le_left _ _)
      simpa [edgeMap, hq0, hq1] using hout ⟨q, hq0, hq1⟩ hq_lt
  · by_cases h1 : w = p₁
    · subst h1
      have hv : vertex e.val.2 ∈ W := by simpa [edgeMap, p₀_ne_p₁.symm] using hw
      obtain ⟨_, ⟨ε, hε, hin⟩⟩ := hW.2.2.1 e.val.2 hv e.val.1 e.property.symm
      let r : ℝ := min ε d₀
      have hr : 0 < r := lt_min hε d₀_pos
      refine Filter.mem_of_superset (Metric.ball_mem_nhds p₁ hr) fun q hq ↦ ?_
      change edgeMap e q ∈ W
      have hq0 : q ≠ p₀ := by
        intro heq
        subst heq
        have hlt : dist p₀ p₁ < d₀ := lt_of_lt_of_le hq (min_le_right _ _)
        exact lt_irrefl _ hlt
      by_cases hq1 : q = p₁
      · rw [hq1, edgeMap_p₁]; exact hv
      · have hq_lt : dist q p₁ < ε := lt_of_lt_of_le hq (min_le_left _ _)
        have heq : (⟨(e.val.1, e.val.2), e.property.symm.symm⟩ : Edge X) = e := rfl
        have hmem := hin ⟨q, hq0, hq1⟩ hq_lt
        simpa [edgeMap, hq0, hq1, heq] using hmem
    · have hpt : edgePt e ⟨w, h0, h1⟩ ∈ W := by simpa [edgeMap, h0, h1] using hw
      obtain ⟨U, hU, hpre⟩ := isOpen_induced_iff.1 (hW.2.1 e)
      have hwU : w ∈ U := by
        have : (⟨w, h0, h1⟩ : OpenB) ∈ Subtype.val ⁻¹' U := hpre.symm ▸ hpt
        exact this
      let S : Set Bernstein := U ∩ ({p₀, p₁}ᶜ : Set Bernstein)
      have hS : IsOpen S :=
        hU.inter (isClosed_singleton.union isClosed_singleton).isOpen_compl
      have hwS : w ∈ S := ⟨hwU, by simp [h0, h1]⟩
      refine Filter.mem_of_superset (hS.mem_nhds hwS) fun q ⟨hqU, hqnot⟩ ↦ ?_
      have hq0 : q ≠ p₀ := fun h ↦ hqnot (Or.inl h)
      have hq1 : q ≠ p₁ := fun h ↦ hqnot (Or.inr h)
      have hmem : (⟨q, hq0, hq1⟩ : OpenB) ∈ edgePt e ⁻¹' W := hpre ▸ hqU
      simpa [edgeMap, hq0, hq1] using hmem

/-- `CompleteBernsteinSpace X` is preconnected. -/
instance preconnectedSpace : PreconnectedSpace (CompleteBernsteinSpace X) := by
  let _ : PreconnectedSpace Bernstein := preconnectedSpace_bernstein
  refine ⟨?_⟩
  rcases isEmpty_or_nonempty X with hE | ⟨⟨x₀⟩⟩
  · have hEmpty : IsEmpty (CompleteBernsteinSpace X) :=
      ⟨fun z ↦ match z with
        | Sum.inl x => hE.false x
        | Sum.inr (e, _) => hE.false e.val.1⟩
    exact (Set.subsingleton_of_subsingleton (s := univ)).isPreconnected
  · refine isPreconnected_of_forall (vertex x₀) fun z _ ↦ ?_
    have hvv : ∀ x : X, ∃ S : Set (CompleteBernsteinSpace X),
        IsPreconnected S ∧ vertex x₀ ∈ S ∧ vertex x ∈ S := fun x ↦ by
      by_cases h : x₀ = x
      · subst h
        exact ⟨{vertex x₀}, isPreconnected_singleton, rfl, rfl⟩
      · refine ⟨range (edgeMap ⟨(x₀, x), h⟩),
          isPreconnected_range (continuous_edgeMap _),
          ⟨p₀, edgeMap_p₀ _⟩, ⟨p₁, edgeMap_p₁ _⟩⟩
    rcases z with x | ⟨e, s⟩
    · obtain ⟨S, hS, h0, hx⟩ := hvv x
      exact ⟨S, subset_univ _, h0, hx, hS⟩
    · obtain ⟨S₁, hS₁, h0, h1⟩ := hvv e.val.1
      let S₂ : Set (CompleteBernsteinSpace X) := range (edgeMap e)
      have hS₂ : IsPreconnected S₂ := isPreconnected_range (continuous_edgeMap e)
      have hv1 : vertex e.val.1 ∈ S₂ := ⟨p₀, edgeMap_p₀ e⟩
      have hs2 : edgePt e s ∈ S₂ := ⟨s.val, edgeMap_of_mem_openB e s⟩
      exact ⟨S₁ ∪ S₂, subset_univ _, Or.inl h0, Or.inr hs2,
        hS₁.union' ⟨vertex e.val.1, h1, hv1⟩ hS₂⟩

/-- `CompleteBernsteinSpace X` is connected whenever `X` is nonempty. -/
instance connectedSpace [Nonempty X] : ConnectedSpace (CompleteBernsteinSpace X) where
  isPreconnected_univ := preconnectedSpace.isPreconnected_univ
  toNonempty := inferInstance

/-- `CompleteBernsteinSpace X` is locally connected. -/
instance locallyConnectedSpace : LocallyConnectedSpace (CompleteBernsteinSpace X) := by
  classical
  let _ : PreconnectedSpace Bernstein := preconnectedSpace_bernstein
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro z S hS
  obtain ⟨W, hWS, hW, hzW⟩ := mem_nhds_iff.1 hS
  rcases z with x | ⟨e, s⟩
  · obtain ⟨U, hU, hxU, hUW, hUedge⟩ := hW.2.2.2 x hzW
    have hex : ∀ u v : X, ∃ r : ℝ, 0 < r ∧ r ≤ d₀ / 2 ∧
        (u ∈ U → ∀ huv : u ≠ v,
          (∀ t : OpenB, dist t.val p₀ < r → edgePt ⟨(u, v), huv⟩ t ∈ W) ∧
          (∀ t : OpenB, dist t.val p₁ < r → edgePt ⟨(v, u), huv.symm⟩ t ∈ W)) := by
      intro u v
      by_cases h : u ∈ U ∧ u ≠ v
      · obtain ⟨hu, huv⟩ := h
        obtain ⟨⟨ε₁, hε₁, hout⟩, ⟨ε₂, hε₂, hin⟩⟩ := hW.2.2.1 u (hUW hu) v huv
        let r : ℝ := min (min ε₁ ε₂) (d₀ / 2)
        refine ⟨r, lt_min (lt_min hε₁ hε₂) (half_pos d₀_pos), min_le_right _ _,
          fun _ _ ↦ ⟨fun t ht ↦ ?_, fun t ht ↦ ?_⟩⟩
        · exact hout t (lt_of_lt_of_le ht ((min_le_left _ _).trans (min_le_left _ _)))
        · exact hin t (lt_of_lt_of_le ht ((min_le_left _ _).trans (min_le_right _ _)))
      · exact ⟨d₀ / 2, half_pos d₀_pos, le_rfl, fun hu huv ↦ (h ⟨hu, huv⟩).elim⟩
    choose ε hε_pos hε_le hε_mem using hex
    let C : Set (CompleteBernsteinSpace X) := halfEdgeNbhd U (fun _ ↦ U) ε
    have hC_open : IsOpen C :=
      isOpen_halfEdgeNbhd hU (fun _ _ ↦ hU) (fun _ hu ↦ hu) (fun _ _ ↦ subset_rfl)
        (fun u _ v _ ↦ hε_pos u v)
    have hC_sub : C ⊆ W := by
      intro w hw
      rcases w with u | ⟨e', t⟩
      · exact hUW hw
      · rcases hw with ⟨_, _, huU, hvU⟩ | ⟨huU, hlt⟩ | ⟨hvU, hlt⟩
        · exact hUedge e'.val.1 huU e'.val.2 hvU e'.property t
        · exact (hε_mem e'.val.1 e'.val.2 huU e'.property).1 t hlt
        · exact (hε_mem e'.val.2 e'.val.1 hvU e'.property.symm).2 t hlt
    have hconn_vert : ∀ u ∈ U, ∃ T ⊆ C, vertex x ∈ T ∧ vertex u ∈ T ∧ IsPreconnected T :=
      fun u hu ↦ by
        by_cases hxu : x = u
        · subst hxu
          exact ⟨{vertex x}, singleton_subset_iff.2 hxU, rfl, rfl, isPreconnected_singleton⟩
        · refine ⟨range (edgeMap ⟨(x, u), hxu⟩), ?_,
            ⟨p₀, edgeMap_p₀ _⟩, ⟨p₁, edgeMap_p₁ _⟩,
            isPreconnected_range (continuous_edgeMap _)⟩
          rintro _ ⟨q, rfl⟩
          by_cases hq0 : q = p₀
          · rw [hq0, edgeMap_p₀]; exact hxU
          · by_cases hq1 : q = p₁
            · rw [hq1, edgeMap_p₁]; exact hu
            · simp only [edgeMap, hq0, hq1, ↓reduceDIte]
              exact Or.inl ⟨x, hxU, hxU, hu⟩
    have hC_conn : IsPreconnected C := by
      refine isPreconnected_of_forall (vertex x) fun w hw ↦ ?_
      rcases w with u | ⟨e', t⟩
      · exact hconn_vert u hw
      · rcases hw with ⟨_, _, huU, hvU⟩ | ⟨huU, hlt⟩ | ⟨hvU, hlt⟩
        · obtain ⟨T₁, hT₁C, hxT₁, huT₁, hT₁⟩ := hconn_vert e'.val.1 huU
          let T₂ : Set (CompleteBernsteinSpace X) := range (edgeMap e')
          have hT₂C : T₂ ⊆ C := by
            rintro _ ⟨q, rfl⟩
            by_cases hq0 : q = p₀
            · rw [hq0, edgeMap_p₀]; exact huU
            · by_cases hq1 : q = p₁
              · rw [hq1, edgeMap_p₁]; exact hvU
              · simp only [edgeMap, hq0, hq1, ↓reduceDIte]
                exact Or.inl ⟨e'.val.1, huU, huU, hvU⟩
          exact ⟨T₁ ∪ T₂, union_subset hT₁C hT₂C, Or.inl hxT₁,
            Or.inr ⟨t.val, edgeMap_of_mem_openB e' t⟩,
            hT₁.union' ⟨vertex e'.val.1, huT₁, ⟨p₀, edgeMap_p₀ e'⟩⟩
              (isPreconnected_range (continuous_edgeMap e'))⟩
        · obtain ⟨T₁, hT₁C, hxT₁, huT₁, hT₁⟩ := hconn_vert e'.val.1 huU
          let r := ε e'.val.1 e'.val.2
          let T₂ : Set (CompleteBernsteinSpace X) := edgeMap e' '' Metric.ball p₀ r
          have hT₂C : T₂ ⊆ C := by
            rintro _ ⟨q, hq, rfl⟩
            by_cases hq0 : q = p₀
            · rw [hq0, edgeMap_p₀]; exact huU
            · have hq1 : q ≠ p₁ := by
                intro heq
                subst heq
                have hle : r ≤ d₀ / 2 := hε_le e'.val.1 e'.val.2
                have hlt' : dist p₁ p₀ < r := hq
                rw [dist_comm] at hlt'
                change d₀ < r at hlt'
                linarith [d₀_pos]
              simp only [edgeMap, hq0, hq1, ↓reduceDIte]
              exact Or.inr (Or.inl ⟨huU, hq⟩)
          have hT₂ : IsPreconnected T₂ :=
            (isPreconnected_ball p₀ r).image _ (continuous_edgeMap e').continuousOn
          have hv1 : vertex e'.val.1 ∈ T₂ :=
            ⟨p₀, Metric.mem_ball_self (hε_pos e'.val.1 e'.val.2), edgeMap_p₀ e'⟩
          have ht2 : edgePt e' t ∈ T₂ := ⟨t.val, hlt, edgeMap_of_mem_openB e' t⟩
          exact ⟨T₁ ∪ T₂, union_subset hT₁C hT₂C, Or.inl hxT₁, Or.inr ht2,
            hT₁.union' ⟨vertex e'.val.1, huT₁, hv1⟩ hT₂⟩
        · obtain ⟨T₁, hT₁C, hxT₁, hvT₁, hT₁⟩ := hconn_vert e'.val.2 hvU
          let r := ε e'.val.2 e'.val.1
          let T₂ : Set (CompleteBernsteinSpace X) := edgeMap e' '' Metric.ball p₁ r
          have hT₂C : T₂ ⊆ C := by
            rintro _ ⟨q, hq, rfl⟩
            have hq0 : q ≠ p₀ := by
              intro heq
              subst heq
              have hle : r ≤ d₀ / 2 := hε_le e'.val.2 e'.val.1
              have hlt' : dist p₀ p₁ < r := hq
              change d₀ < r at hlt'
              linarith [d₀_pos]
            by_cases hq1 : q = p₁
            · rw [hq1, edgeMap_p₁]; exact hvU
            · simp only [edgeMap, hq0, hq1, ↓reduceDIte]
              exact Or.inr (Or.inr ⟨hvU, hq⟩)
          have hT₂ : IsPreconnected T₂ :=
            (isPreconnected_ball p₁ r).image _ (continuous_edgeMap e').continuousOn
          have hv2 : vertex e'.val.2 ∈ T₂ :=
            ⟨p₁, Metric.mem_ball_self (hε_pos e'.val.2 e'.val.1), edgeMap_p₁ e'⟩
          have ht2 : edgePt e' t ∈ T₂ := ⟨t.val, hlt, edgeMap_of_mem_openB e' t⟩
          exact ⟨T₁ ∪ T₂, union_subset hT₁C hT₂C, Or.inl hxT₁, Or.inr ht2,
            hT₁.union' ⟨vertex e'.val.2, hvT₁, hv2⟩ hT₂⟩
    exact ⟨C, hC_open.mem_nhds hxU, hC_conn, hC_sub.trans hWS⟩
  · obtain ⟨U, hU, hpre⟩ := isOpen_induced_iff.1 (hW.2.1 e)
    have hsU : s.val ∈ U := by
      have : s ∈ Subtype.val ⁻¹' U := hpre.symm ▸ hzW
      exact this
    have hO_open : IsOpen (U ∩ ({p₀, p₁}ᶜ : Set Bernstein)) :=
      hU.inter (isClosed_singleton.union isClosed_singleton).isOpen_compl
    have hsO : s.val ∈ U ∩ ({p₀, p₁}ᶜ : Set Bernstein) :=
      ⟨hsU, by simp [s.property.1, s.property.2]⟩
    obtain ⟨δ, hδ_pos, hδ_sub⟩ := Metric.isOpen_iff.1 hO_open s.val hsO
    let B : Set Bernstein := Metric.ball s.val δ
    let P : Set OpenB := Subtype.val ⁻¹' B
    have hP_open : IsOpen P := Metric.isOpen_ball.preimage continuous_subtypeVal
    have hP_sub : P ⊆ edgePt e ⁻¹' W := fun t ht ↦ by
      have : t.val ∈ U := (hδ_sub ht).1
      exact hpre ▸ this
    have himg : edgePt e '' P = edgeMap e '' B := by
      ext z
      constructor
      · rintro ⟨t, ht, rfl⟩
        exact ⟨t.val, ht, edgeMap_of_mem_openB e t⟩
      · rintro ⟨q, hq, rfl⟩
        have hqnot := (hδ_sub hq).2
        have hq0 : q ≠ p₀ := fun h ↦ hqnot (Or.inl h)
        have hq1 : q ≠ p₁ := fun h ↦ hqnot (Or.inr h)
        exact ⟨⟨q, hq0, hq1⟩, hq, (edgeMap_of_mem_openB e ⟨q, hq0, hq1⟩).symm⟩
    refine ⟨edgePt e '' P,
      ((isOpenEmbedding_edgePt e).isOpenMap P hP_open).mem_nhds
        ⟨s, Metric.mem_ball_self hδ_pos, rfl⟩,
      ?_, ?_⟩
    · rw [himg]
      exact (isPreconnected_ball s.val δ).image _ (continuous_edgeMap e).continuousOn
    · rintro _ ⟨t, ht, rfl⟩
      exact hWS (hP_sub ht)

/-! ### Total path disconnectedness -/

/-- `CompleteBernsteinSpace X` is totally path disconnected whenever `X` is totally path
disconnected. -/
instance totallyPathDisconnectedSpace [TotallyPathDisconnectedSpace X] :
    TotallyPathDisconnectedSpace (CompleteBernsteinSpace X) where
  eq_of_joined a b h := by
    obtain ⟨γ⟩ := h
    by_cases hedge : ∃ (t₀ : unitInterval) (e : Edge X) (s : OpenB), γ t₀ = edgePt e s
    · obtain ⟨t₀, e, s, ht₀⟩ := hedge
      let _ : TotallyPathDisconnectedSpace OpenB := totallyPathDisconnectedSpace_openB
      let K : Set unitInterval := γ ⁻¹' {edgePt e s}
      have hK_closed : IsClosed K := isClosed_singleton.preimage γ.continuous
      have hK_open : IsOpen K := by
        rw [isOpen_iff_mem_nhds]
        intro t ht
        have hγt : γ t = edgePt e s := ht
        have hV_open : IsOpen (γ ⁻¹' range (edgePt e)) :=
          (isOpenEmbedding_edgePt e).isOpen_range.preimage γ.continuous
        obtain ⟨δ, hδ_pos, hδ_sub⟩ :=
          Metric.isOpen_iff.1 hV_open t ⟨s, hγt.symm⟩
        refine Filter.mem_of_superset (Metric.ball_mem_nhds t hδ_pos) fun t' ht' ↦ ?_
        have hball_conv : Convex ℝ (Subtype.val '' Metric.ball t δ) := by
          have heq : (Subtype.val '' Metric.ball t δ : Set ℝ) =
              Metric.ball t.val δ ∩ Set.Icc (0 : ℝ) 1 := by
            ext r
            constructor
            · rintro ⟨q, hq, rfl⟩
              exact ⟨hq, q.property⟩
            · rintro ⟨hq, hr⟩
              exact ⟨⟨r, hr⟩, hq, rfl⟩
          rw [heq]
          exact (convex_ball t.val δ).inter (convex_Icc 0 1)
        let seg : unitInterval → unitInterval := fun r ↦
          ⟨(1 - r.val) * t.val + r.val * t'.val, by
            have hmem := hball_conv ⟨t, Metric.mem_ball_self hδ_pos, rfl⟩
              ⟨t', ht', rfl⟩ (sub_nonneg.2 r.property.2) r.property.1 (by ring)
            rcases hmem with ⟨q, _, hq⟩
            simpa [smul_eq_mul] using hq ▸ q.property⟩
        have hseg_cont : Continuous seg :=
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
        have hseg_mem : ∀ r : unitInterval, seg r ∈ Metric.ball t δ := fun r ↦ by
          have hmem := hball_conv ⟨t, Metric.mem_ball_self hδ_pos, rfl⟩
            ⟨t', ht', rfl⟩ (sub_nonneg.2 r.property.2) r.property.1 (by ring)
          rcases hmem with ⟨q, hq, hqeq⟩
          have hq' : q = seg r := Subtype.ext (by simpa [seg, smul_eq_mul] using hqeq)
          exact hq' ▸ hq
        have hlift : ∀ r : unitInterval, ∃ w : OpenB, edgePt e w = γ (seg r) :=
          fun r ↦ hδ_sub (hseg_mem r)
        choose f hf using hlift
        have hf_cont : Continuous f := by
          rw [(isOpenEmbedding_edgePt e).isInducing.continuous_iff]
          have hcomp : (edgePt e ∘ f) = γ ∘ seg := funext hf
          rw [hcomp]
          exact γ.continuous.comp hseg_cont
        have hf0 : f 0 = s := by
          apply edgePt_injective e
          rw [hf 0]
          have h0 : seg 0 = t := Subtype.ext (by simp [seg])
          rw [h0, hγt]
        have hf1 : edgePt e (f 1) = γ t' := by
          rw [hf 1]
          have h1 : seg 1 = t' := Subtype.ext (by simp [seg])
          rw [h1]
        have hjoined : Joined (f 0) (f 1) :=
          ⟨{ toFun := f, continuous_toFun := hf_cont, source' := rfl, target' := rfl }⟩
        have heq : f 0 = f 1 := TotallyPathDisconnectedSpace.eq_of_joined _ _ hjoined
        change γ t' = edgePt e s
        rw [← hf1, ← heq, hf0]
      have hK_univ : K = univ := IsClopen.eq_univ ⟨hK_closed, hK_open⟩ ⟨t₀, ht₀⟩
      have h0 : γ 0 = edgePt e s := by
        have : (0 : unitInterval) ∈ K := hK_univ ▸ mem_univ 0
        exact this
      have h1 : γ 1 = edgePt e s := by
        have : (1 : unitInterval) ∈ K := hK_univ ▸ mem_univ 1
        exact this
      exact γ.source.symm.trans (h0.trans (h1.symm.trans γ.target))
    · push Not at hedge
      have hlift : ∀ t : unitInterval, ∃ x : X, vertex x = γ t := fun t ↦ by
        rcases hγt : γ t with x | ⟨e, s⟩
        · exact ⟨x, rfl⟩
        · exact (hedge t e s hγt).elim
      choose f hf using hlift
      have hf_cont : Continuous f := by
        rw [isClosedEmbedding_vertex.isInducing.continuous_iff]
        have hcomp : (vertex ∘ f) = γ := funext hf
        rw [hcomp]
        exact γ.continuous
      have hjoined : Joined (f 0) (f 1) :=
        ⟨{ toFun := f, continuous_toFun := hf_cont, source' := rfl, target' := rfl }⟩
      have heq : f 0 = f 1 := TotallyPathDisconnectedSpace.eq_of_joined _ _ hjoined
      exact γ.source.symm.trans
        ((hf 0).symm.trans ((congrArg vertex heq).trans ((hf 1).trans γ.target)))

/-! ### Non-biconnectedness and non-strong connectedness -/

/-- Auxiliary interior point on the vertical line `x = 2`. -/
private def q₁ : Bernstein :=
  ⟨(BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose,
    (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.2⟩

/-- Auxiliary interior point on the vertical line `x = 3`. -/
private def q₂ : Bernstein :=
  ⟨(BernsteinPlane.meets (BernsteinPlane.vertical 3)).choose,
    (BernsteinPlane.meets (BernsteinPlane.vertical 3)).choose_spec.2⟩

private theorem q₁_fst : q₁.val.1 = 2 :=
  (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.1

private theorem q₂_fst : q₂.val.1 = 3 :=
  (BernsteinPlane.meets (BernsteinPlane.vertical 3)).choose_spec.1

private theorem ball_nontrivial (z : Bernstein) {r : ℝ} (hr : 0 < r) :
    (Metric.ball z r).Nontrivial := by
  let c : ℝ × ℝ := (z.val.1 + r / 2, z.val.2)
  have hc_open : IsOpen (Metric.ball c (r / 4)) := Metric.isOpen_ball
  obtain ⟨w, hw_ball, hw_car⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
    (Metric.ball c (r / 4)) hc_open ⟨c, Metric.mem_ball_self (by linarith)⟩
  have hzc : dist z.val c = r / 2 := by
    rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    simp [c, abs_of_pos (half_pos hr), (half_pos hr).le]
  have hwz : dist w z.val < r := by
    have h1 : dist w c < r / 4 := hw_ball
    have h2 : dist c z.val = r / 2 := by rw [dist_comm, hzc]
    have htri : dist w z.val ≤ dist w c + dist c z.val := dist_triangle w c z.val
    linarith
  have hw_ne : (⟨w, hw_car⟩ : Bernstein) ≠ z := by
    intro heq
    have h1 : w = z.val := congrArg Subtype.val heq
    rw [h1] at hw_ball
    have : dist z.val c < r / 4 := hw_ball
    linarith
  exact ⟨z, Metric.mem_ball_self hr, ⟨w, hw_car⟩, hwz, hw_ne.symm⟩

/-- For any nontrivial `X`, `CompleteBernsteinSpace X` is not biconnected. -/
theorem not_biconnectedSpace [Nontrivial X] : ¬BiconnectedSpace (CompleteBernsteinSpace X) := by
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let e : Edge X := ⟨(x, y), hxy⟩
  let B₁ : Set Bernstein := Metric.ball q₁ (1 / 3)
  let B₂ : Set Bernstein := Metric.ball q₂ (1 / 3)
  have hdist_fst : ∀ a b : Bernstein, |a.val.1 - b.val.1| ≤ dist a b := fun a b ↦ by
    change |a.val.1 - b.val.1| ≤ dist a.val b.val
    rw [Prod.dist_eq, ← Real.dist_eq]
    exact le_max_left _ _
  have hB₁_avoid : ∀ w ∈ B₁, w ≠ p₀ ∧ w ≠ p₁ := fun w hw ↦ by
    have h1 : |w.val.1 - q₁.val.1| ≤ dist w q₁ := hdist_fst w q₁
    have hlt : dist w q₁ < 1 / 3 := hw
    rw [q₁_fst] at h1
    constructor
    · intro heq; subst heq; rw [p₀_fst] at h1; norm_num at h1; linarith
    · intro heq; subst heq; rw [p₁_fst] at h1; norm_num at h1; linarith
  have hB₂_avoid : ∀ w ∈ B₂, w ≠ p₀ ∧ w ≠ p₁ := fun w hw ↦ by
    have h1 : |w.val.1 - q₂.val.1| ≤ dist w q₂ := hdist_fst w q₂
    have hlt : dist w q₂ < 1 / 3 := hw
    rw [q₂_fst] at h1
    constructor
    · intro heq; subst heq; rw [p₀_fst] at h1; norm_num at h1; linarith
    · intro heq; subst heq; rw [p₁_fst] at h1; norm_num at h1; linarith
  have hdisj_B : Disjoint B₁ B₂ := by
    rw [disjoint_left]
    intro w hw1 hw2
    have h1 : |w.val.1 - q₁.val.1| ≤ dist w q₁ := hdist_fst w q₁
    have h2 : |w.val.1 - q₂.val.1| ≤ dist w q₂ := hdist_fst w q₂
    have hlt1 : dist w q₁ < 1 / 3 := hw1
    have hlt2 : dist w q₂ < 1 / 3 := hw2
    rw [q₁_fst] at h1
    rw [q₂_fst] at h2
    have h1' := abs_le.1 (h1.trans hlt1.le)
    have h2' := abs_le.1 (h2.trans hlt2.le)
    linarith
  have hdisj : Disjoint (edgeMap e '' B₁) (edgeMap e '' B₂) := by
    rw [disjoint_left]
    rintro _ ⟨w₁, hw₁, rfl⟩ ⟨w₂, hw₂, heq⟩
    have ha1 := hB₁_avoid w₁ hw₁
    have ha2 := hB₂_avoid w₂ hw₂
    simp only [edgeMap, ha1.1, ha1.2, ha2.1, ha2.2, ↓reduceDIte] at heq
    have hw : w₁ = w₂ := congrArg Subtype.val (edgePt_eq_iff.1 heq).2.symm
    exact disjoint_left.1 hdisj_B hw₁ (hw ▸ hw₂)
  have hnt₁ : (edgeMap e '' B₁).Nontrivial := by
    obtain ⟨a, ha, b, hb, hab⟩ := ball_nontrivial q₁ (r := 1 / 3) (by norm_num)
    refine ⟨edgeMap e a, ⟨a, ha, rfl⟩, edgeMap e b, ⟨b, hb, rfl⟩, fun heq ↦ hab ?_⟩
    have ha' := hB₁_avoid a ha
    have hb' := hB₁_avoid b hb
    simp only [edgeMap, ha'.1, ha'.2, hb'.1, hb'.2, ↓reduceDIte] at heq
    exact congrArg Subtype.val (edgePt_eq_iff.1 heq).2
  have hnt₂ : (edgeMap e '' B₂).Nontrivial := by
    obtain ⟨a, ha, b, hb, hab⟩ := ball_nontrivial q₂ (r := 1 / 3) (by norm_num)
    refine ⟨edgeMap e a, ⟨a, ha, rfl⟩, edgeMap e b, ⟨b, hb, rfl⟩, fun heq ↦ hab ?_⟩
    have ha' := hB₂_avoid a ha
    have hb' := hB₂_avoid b hb
    simp only [edgeMap, ha'.1, ha'.2, hb'.1, hb'.2, ↓reduceDIte] at heq
    exact congrArg Subtype.val (edgePt_eq_iff.1 heq).2
  have hsub := BiconnectedSpace.subsingleton_or_subsingleton
    ((isPreconnected_ball q₁ (1 / 3)).image _ (continuous_edgeMap e).continuousOn)
    ((isPreconnected_ball q₂ (1 / 3)).image _ (continuous_edgeMap e).continuousOn)
    hdisj
  rcases hsub with hs | hs
  · exact hnt₁.not_subsingleton hs
  · exact hnt₂.not_subsingleton hs

/-- For any nontrivial T₁ space `X`, `CompleteBernsteinSpace X` is not strongly connected. -/
theorem not_stronglyConnectedSpace [T1Space X] [Nontrivial X] :
    ¬StronglyConnectedSpace (CompleteBernsteinSpace X) := by
  classical
  intro hSC
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let e : Edge X := ⟨(x, y), hxy⟩
  have hdist_fst : ∀ a b : Bernstein, |a.val.1 - b.val.1| ≤ dist a b := fun a b ↦ by
    change |a.val.1 - b.val.1| ≤ dist a.val b.val
    rw [Prod.dist_eq, ← Real.dist_eq]
    exact le_max_left _ _
  have hq1_ne0 : q₁ ≠ p₀ := by
    intro heq
    have h1 : q₁.val.1 = p₀.val.1 := congrArg (fun z : Bernstein ↦ z.val.1) heq
    rw [q₁_fst, p₀_fst] at h1
    norm_num at h1
  have hq1_ne1 : q₁ ≠ p₁ := by
    intro heq
    have h1 : q₁.val.1 = p₁.val.1 := congrArg (fun z : Bernstein ↦ z.val.1) heq
    rw [q₁_fst, p₁_fst] at h1
    norm_num at h1
  let q₁' : OpenB := ⟨q₁, hq1_ne0, hq1_ne1⟩
  let g : OpenB → ℝ := fun s ↦ max 0 (1 / 3 - dist s.val q₁)
  have hg_cont : Continuous g :=
    continuous_const.max (continuous_const.sub (continuous_subtypeVal.dist continuous_const))
  let f : CompleteBernsteinSpace X → ℝ := fun z ↦
    match z with
    | Sum.inl _ => 0
    | Sum.inr (e', s) => if e' = e then g s else 0
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hU
    by_cases h0U : (0 : ℝ) ∈ U
    · refine ⟨?_, fun e' ↦ ?_, fun z _ w hzw ↦ ?_, fun z _ ↦ ?_⟩
      · have hpre : vertex ⁻¹' (f ⁻¹' U) = univ := by
          ext u; exact iff_of_true h0U trivial
        rw [hpre]
        exact isOpen_univ
      · by_cases he' : e' = e
        · subst he'
          have hpre : edgePt e ⁻¹' (f ⁻¹' U) = g ⁻¹' U := by
            ext s
            change f (edgePt e s) ∈ U ↔ g s ∈ U
            simp [f, edgePt]
          rw [hpre]
          exact hU.preimage hg_cont
        · have hpre : edgePt e' ⁻¹' (f ⁻¹' U) = univ := by
            ext s
            change f (edgePt e' s) ∈ U ↔ True
            simp [f, edgePt, he', h0U]
          rw [hpre]
          exact isOpen_univ
      · refine ⟨⟨1 / 3, by norm_num, fun s hs ↦ ?_⟩, ⟨1 / 3, by norm_num, fun s hs ↦ ?_⟩⟩
        · change f (edgePt ⟨(z, w), hzw⟩ s) ∈ U
          dsimp only [f, edgePt]
          split_ifs with heq
          · have hdist_p0 : 2 ≤ dist p₀ q₁ := by
              have h := hdist_fst p₀ q₁
              rw [p₀_fst, q₁_fst] at h
              norm_num at h
              exact h
            have htri : dist p₀ q₁ ≤ dist p₀ s.val + dist s.val q₁ := dist_triangle p₀ s.val q₁
            rw [dist_comm p₀ s.val] at htri
            have hge : 1 / 3 ≤ dist s.val q₁ := by linarith
            have hg0 : g s = 0 := max_eq_left (by linarith)
            rwa [hg0]
          · exact h0U
        · change f (edgePt ⟨(w, z), hzw.symm⟩ s) ∈ U
          dsimp only [f, edgePt]
          split_ifs with heq
          · have hdist_p1 : 1 ≤ dist p₁ q₁ := by
              have h := hdist_fst p₁ q₁
              rw [p₁_fst, q₁_fst] at h
              norm_num at h
              exact h
            have htri : dist p₁ q₁ ≤ dist p₁ s.val + dist s.val q₁ := dist_triangle p₁ s.val q₁
            rw [dist_comm p₁ s.val] at htri
            have hge : 1 / 3 ≤ dist s.val q₁ := by linarith
            have hg0 : g s = 0 := max_eq_left (by linarith)
            rwa [hg0]
          · exact h0U
      · by_cases hzx : z = x
        · refine ⟨{y}ᶜ, isClosed_singleton.isOpen_compl, ?_, fun _ _ ↦ h0U,
            fun u _ v hv huv s ↦ ?_⟩
          · rw [hzx]; exact hxy
          · change f (edgePt ⟨(u, v), huv⟩ s) ∈ U
            have hne : (⟨(u, v), huv⟩ : Edge X) ≠ e := fun heq ↦
              hv (congrArg (fun p : Edge X ↦ p.val.2) heq)
            simp [f, edgePt, hne, h0U]
        · refine ⟨{x}ᶜ, isClosed_singleton.isOpen_compl, hzx, fun _ _ ↦ h0U,
            fun u hu v _ huv s ↦ ?_⟩
          change f (edgePt ⟨(u, v), huv⟩ s) ∈ U
          have hne : (⟨(u, v), huv⟩ : Edge X) ≠ e := fun heq ↦
            hu (congrArg (fun p : Edge X ↦ p.val.1) heq)
          simp [f, edgePt, hne, h0U]
    · refine isOpen_of_disjoint_range_vertex (fun u hu ↦ h0U hu) fun e' ↦ ?_
      by_cases he' : e' = e
      · subst he'
        have hpre : edgePt e ⁻¹' (f ⁻¹' U) = g ⁻¹' U := by
          ext s
          change f (edgePt e s) ∈ U ↔ g s ∈ U
          simp [f, edgePt]
        rw [hpre]
        exact hU.preimage hg_cont
      · have hpre : edgePt e' ⁻¹' (f ⁻¹' U) = ∅ := by
          ext s
          change f (edgePt e' s) ∈ U ↔ False
          simp [f, edgePt, he', h0U]
        rw [hpre]
        exact isOpen_empty
  have heq := hSC.apply_eq_apply ⟨f, hf_cont⟩ (vertex x) (edgePt e q₁')
  change (0 : ℝ) = if e = e then max 0 (1 / 3 - dist q₁ q₁) else 0 at heq
  simp only [↓reduceIte, dist_self, sub_zero] at heq
  have hmax : max (0 : ℝ) (1 / 3) = 1 / 3 := max_eq_right (by norm_num)
  rw [hmax] at heq
  norm_num at heq

/-! ### Urysohn, regular, functionally Hausdorff, and completely regular transfers -/

/-- Closed collar neighbourhood of a closed vertex set `K ⊆ X` with radii `ε u v`. -/
def closedHalfEdgeNbhd (K : Set X) (ε : X → X → ℝ) : Set (CompleteBernsteinSpace X) :=
  { z | match z with
    | Sum.inl x => x ∈ K
    | Sum.inr (e, s) =>
      (e.val.1 ∈ K ∧ e.val.2 ∈ K) ∨
      (e.val.1 ∈ K ∧ dist s.val p₀ ≤ ε e.val.1 e.val.2) ∨
      (e.val.2 ∈ K ∧ dist s.val p₁ ≤ ε e.val.2 e.val.1) }

theorem isClosed_closedHalfEdgeNbhd {K : Set X} (hK : IsClosed K) {ε : X → X → ℝ}
    (hε : ∀ u ∈ K, ∀ v, u ≠ v → ε u v ≤ d₀ / 2) :
    IsClosed (closedHalfEdgeNbhd K ε) := by
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun e ↦ ?_, fun x hx y hxy ↦ ?_, fun x hx ↦ ?_⟩
  · have hpre : vertex ⁻¹' (closedHalfEdgeNbhd K ε)ᶜ = Kᶜ := rfl
    rw [hpre]
    exact hK.isOpen_compl
  · rw [preimage_compl, ← isClosed_compl_iff, compl_compl]
    have hset : edgePt e ⁻¹' closedHalfEdgeNbhd K ε =
        { s : OpenB | e.val.1 ∈ K ∧ e.val.2 ∈ K } ∪
        ({ s : OpenB | e.val.1 ∈ K } ∩ { s : OpenB | dist s.val p₀ ≤ ε e.val.1 e.val.2 }) ∪
        ({ s : OpenB | e.val.2 ∈ K } ∩ { s : OpenB | dist s.val p₁ ≤ ε e.val.2 e.val.1 }) := by
      ext s
      change ((e.val.1 ∈ K ∧ e.val.2 ∈ K) ∨
        (e.val.1 ∈ K ∧ dist s.val p₀ ≤ ε e.val.1 e.val.2) ∨
        (e.val.2 ∈ K ∧ dist s.val p₁ ≤ ε e.val.2 e.val.1)) ↔
        (((e.val.1 ∈ K ∧ e.val.2 ∈ K) ∨
          (e.val.1 ∈ K ∧ dist s.val p₀ ≤ ε e.val.1 e.val.2)) ∨
          (e.val.2 ∈ K ∧ dist s.val p₁ ≤ ε e.val.2 e.val.1))
      exact or_assoc.symm
    rw [hset]
    exact (isClosed_const.union
      (isClosed_const.inter
        (isClosed_le (continuous_subtypeVal.dist continuous_const) continuous_const))).union
      (isClosed_const.inter
        (isClosed_le (continuous_subtypeVal.dist continuous_const) continuous_const))
  · have hxK : x ∉ K := hx
    refine ⟨⟨d₀ / 2, half_pos d₀_pos, fun s hs hmem ↦ ?_⟩,
      ⟨d₀ / 2, half_pos d₀_pos, fun s hs hmem ↦ ?_⟩⟩
    · rcases hmem with ⟨hx', _⟩ | ⟨hx', _⟩ | ⟨hyK, hle⟩
      · exact hxK hx'
      · exact hxK hx'
      · have hbd := hε y hyK x hxy.symm
        have htri : d₀ ≤ dist s.val p₀ + dist s.val p₁ := by
          simpa [d₀, dist_comm] using dist_triangle p₀ s.val p₁
        linarith
    · rcases hmem with ⟨_, hx'⟩ | ⟨hyK, hle⟩ | ⟨hx', _⟩
      · exact hxK hx'
      · have hbd := hε y hyK x hxy.symm
        have htri : d₀ ≤ dist s.val p₀ + dist s.val p₁ := by
          simpa [d₀, dist_comm] using dist_triangle p₀ s.val p₁
        linarith
      · exact hxK hx'
  · refine ⟨Kᶜ, hK.isOpen_compl, hx, subset_rfl, fun u hu v hv _ _ hmem ↦ ?_⟩
    rcases hmem with ⟨huK, _⟩ | ⟨huK, _⟩ | ⟨hvK, _⟩
    · exact hu huK
    · exact hu huK
    · exact hv hvK

/-- A closed subset of `OpenB` staying bounded away from `p₀` and `p₁` embeds as a closed subset
of `CompleteBernsteinSpace X` whenever `X` is T₁. -/
theorem isClosed_edgePt_image_of_away [T1Space X] (e : Edge X) {C : Set OpenB} (hC : IsClosed C)
    {a : ℝ} (ha : 0 < a) (haway : ∀ s ∈ C, a ≤ dist s.val p₀ ∧ a ≤ dist s.val p₁) :
    IsClosed (edgePt e '' C) := by
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun e' ↦ ?_, fun x _ y _ ↦ ?_, fun x _ ↦ ?_⟩
  · have hpre : vertex ⁻¹' (edgePt e '' C)ᶜ = univ := by
      ext u
      simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
      rintro ⟨s, _, hs⟩
      exact vertex_ne_edgePt u e s hs.symm
    rw [hpre]
    exact isOpen_univ
  · by_cases he : e' = e
    · subst he
      have hpre : edgePt e' ⁻¹' (edgePt e' '' C)ᶜ = Cᶜ := by
        ext s
        simp [(edgePt_injective e').mem_set_image]
      rw [hpre]
      exact hC.isOpen_compl
    · have hpre : edgePt e' ⁻¹' (edgePt e '' C)ᶜ = univ := by
        ext s
        simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
        rintro ⟨t, _, ht⟩
        exact he (edgePt_eq_iff.1 ht).1.symm
      rw [hpre]
      exact isOpen_univ
  · refine ⟨⟨a, ha, fun s hs hmem ↦ ?_⟩, ⟨a, ha, fun s hs hmem ↦ ?_⟩⟩
    · rcases hmem with ⟨t, htC, ht⟩
      obtain ⟨_, rfl⟩ := edgePt_eq_iff.1 ht
      linarith [(haway t htC).1]
    · rcases hmem with ⟨t, htC, ht⟩
      obtain ⟨_, rfl⟩ := edgePt_eq_iff.1 ht
      linarith [(haway t htC).2]
  · by_cases hx1 : x = e.val.1
    · refine ⟨{e.val.2}ᶜ, isClosed_singleton.isOpen_compl, ?_, fun u _ hmem ↦ ?_,
        fun u _ v hv huv s hmem ↦ ?_⟩
      · rw [hx1]; exact e.property
      · rcases hmem with ⟨t, _, ht⟩
        exact vertex_ne_edgePt u e t ht.symm
      · rcases hmem with ⟨t, _, ht⟩
        obtain ⟨he', _⟩ := edgePt_eq_iff.1 ht
        exact hv (congrArg (fun p : Edge X ↦ p.val.2) he'.symm)
    · refine ⟨{e.val.1}ᶜ, isClosed_singleton.isOpen_compl, hx1, fun u _ hmem ↦ ?_,
        fun u hu v _ huv s hmem ↦ ?_⟩
      · rcases hmem with ⟨t, _, ht⟩
        exact vertex_ne_edgePt u e t ht.symm
      · rcases hmem with ⟨t, _, ht⟩
        obtain ⟨he', _⟩ := edgePt_eq_iff.1 ht
        exact hu (congrArg (fun p : Edge X ↦ p.val.1) he'.symm)

private theorem t25Separation_vertex_edgePt [T25Space X] (x : X) (e : Edge X) (s : OpenB) :
    ∃ U ∈ 𝓝 (vertex x), ∃ V ∈ 𝓝 (edgePt e s), Disjoint (closure U) (closure V) := by
  have hx1 : ∃ U₁ : Set X, IsOpen U₁ ∧ x ∈ U₁ ∧ (e.val.1 ∈ closure U₁ → e.val.1 = x) := by
    by_cases h : e.val.1 = x
    · exact ⟨univ, isOpen_univ, trivial, fun _ ↦ h⟩
    · obtain ⟨S₁, hS₁, T₁, hT₁, hdisj⟩ := exists_nhds_disjoint_closure (Ne.symm h)
      obtain ⟨U₁, hU₁S, hU₁, hxU₁⟩ := mem_nhds_iff.1 hS₁
      exact ⟨U₁, hU₁, hxU₁, fun heU₁ ↦
        (disjoint_left.1 hdisj (closure_mono hU₁S heU₁)
          (subset_closure (mem_of_mem_nhds hT₁))).elim⟩
  have hx2 : ∃ U₂ : Set X, IsOpen U₂ ∧ x ∈ U₂ ∧ (e.val.2 ∈ closure U₂ → e.val.2 = x) := by
    by_cases h : e.val.2 = x
    · exact ⟨univ, isOpen_univ, trivial, fun _ ↦ h⟩
    · obtain ⟨S₂, hS₂, T₂, hT₂, hdisj⟩ := exists_nhds_disjoint_closure (Ne.symm h)
      obtain ⟨U₂, hU₂S, hU₂, hxU₂⟩ := mem_nhds_iff.1 hS₂
      exact ⟨U₂, hU₂, hxU₂, fun heU₂ ↦
        (disjoint_left.1 hdisj (closure_mono hU₂S heU₂)
          (subset_closure (mem_of_mem_nhds hT₂))).elim⟩
  obtain ⟨U₁, hU₁, hxU₁, h1⟩ := hx1
  obtain ⟨U₂, hU₂, hxU₂, h2⟩ := hx2
  let U : Set X := U₁ ∩ U₂
  have hU : IsOpen U := hU₁.inter hU₂
  have hxU : x ∈ U := ⟨hxU₁, hxU₂⟩
  have hnotBoth : ¬(e.val.1 ∈ closure U ∧ e.val.2 ∈ closure U) := by
    rintro ⟨he1, he2⟩
    exact e.property
      ((h1 (closure_mono inter_subset_left he1)).trans
        (h2 (closure_mono inter_subset_right he2)).symm)
  let r : ℝ := min (min (dist s.val p₀) (dist s.val p₁)) d₀ / 4
  have hs0 : 0 < dist s.val p₀ := dist_pos.2 s.property.1
  have hs1 : 0 < dist s.val p₁ := dist_pos.2 s.property.2
  have hr_pos : 0 < r := by
    have hm : 0 < min (min (dist s.val p₀) (dist s.val p₁)) d₀ := lt_min (lt_min hs0 hs1) d₀_pos
    change 0 < min (min (dist s.val p₀) (dist s.val p₁)) d₀ / 4
    linarith
  have hr_le : r ≤ d₀ / 2 := by
    have hm : min (min (dist s.val p₀) (dist s.val p₁)) d₀ ≤ d₀ := min_le_right _ _
    change min (min (dist s.val p₀) (dist s.val p₁)) d₀ / 4 ≤ d₀ / 2
    linarith [d₀_pos]
  have h2r_lt0 : 2 * r < dist s.val p₀ := by
    have hm : min (min (dist s.val p₀) (dist s.val p₁)) d₀ ≤ dist s.val p₀ :=
      (min_le_left _ _).trans (min_le_left _ _)
    change 2 * (min (min (dist s.val p₀) (dist s.val p₁)) d₀ / 4) < dist s.val p₀
    linarith
  have h2r_lt1 : 2 * r < dist s.val p₁ := by
    have hm : min (min (dist s.val p₀) (dist s.val p₁)) d₀ ≤ dist s.val p₁ :=
      (min_le_left _ _).trans (min_le_right _ _)
    change 2 * (min (min (dist s.val p₀) (dist s.val p₁)) d₀ / 4) < dist s.val p₁
    linarith
  let P : Set OpenB := { t : OpenB | 2 * r < dist t.val p₀ ∧ 2 * r < dist t.val p₁ }
  let C : Set OpenB := { t : OpenB | 2 * r ≤ dist t.val p₀ ∧ 2 * r ≤ dist t.val p₁ }
  have hP_open : IsOpen P :=
    (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)).inter
      (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const))
  have hC_closed : IsClosed C :=
    (isClosed_le continuous_const (continuous_subtypeVal.dist continuous_const)).inter
      (isClosed_le continuous_const (continuous_subtypeVal.dist continuous_const))
  have hcl_U : closure (openLiftWith U r) ⊆ closedHalfEdgeNbhd (closure U) (fun _ _ ↦ r) := by
    refine closure_minimal ?_ (isClosed_closedHalfEdgeNbhd isClosed_closure fun _ _ _ _ ↦ hr_le)
    intro z hz
    rcases z with u | ⟨e', t⟩
    · exact subset_closure hz
    · rcases hz with ⟨_, _, hu, hv⟩ | ⟨hu, hlt⟩ | ⟨hv, hlt⟩
      · exact Or.inl ⟨subset_closure hu, subset_closure hv⟩
      · exact Or.inr (Or.inl ⟨subset_closure hu, hlt.le⟩)
      · exact Or.inr (Or.inr ⟨subset_closure hv, hlt.le⟩)
  have hcl_V : closure (edgePt e '' P) ⊆ edgePt e '' C := by
    refine closure_minimal (image_mono fun t ht ↦ ⟨ht.1.le, ht.2.le⟩) ?_
    exact isClosed_edgePt_image_of_away e hC_closed (by linarith) fun _ ht ↦ ht
  refine ⟨openLiftWith U r, (isOpen_openLiftWith hU hr_pos).mem_nhds hxU,
    edgePt e '' P, ((isOpenEmbedding_edgePt e).isOpenMap P hP_open).mem_nhds
      ⟨s, ⟨h2r_lt0, h2r_lt1⟩, rfl⟩, ?_⟩
  refine Disjoint.mono hcl_U hcl_V ?_
  rw [disjoint_left]
  rintro _ hzU ⟨t, ⟨ht0, ht1⟩, rfl⟩
  rcases hzU with ⟨he1, he2⟩ | ⟨_, hle⟩ | ⟨_, hle⟩
  · exact hnotBoth ⟨he1, he2⟩
  · linarith
  · linarith

/-- `CompleteBernsteinSpace X` is Urysohn (T₂½) whenever `X` is Urysohn. -/
instance t25Space [T25Space X] : T25Space (CompleteBernsteinSpace X) := by
  refine t25Space_of_exists_nhds_disjoint_closure fun z₁ z₂ hne ↦ ?_
  rcases z₁ with x₁ | ⟨e₁, s₁⟩ <;> rcases z₂ with x₂ | ⟨e₂, s₂⟩
  · have hx : x₁ ≠ x₂ := fun h ↦ hne (congrArg vertex h)
    obtain ⟨S, hS, T, hT, hST⟩ := exists_nhds_disjoint_closure hx
    obtain ⟨U, hUS, hU, hx₁⟩ := mem_nhds_iff.1 hS
    obtain ⟨V, hVT, hV, hx₂⟩ := mem_nhds_iff.1 hT
    have hUV : Disjoint (closure U) (closure V) :=
      hST.mono (closure_mono hUS) (closure_mono hVT)
    let r : ℝ := d₀ / 4
    have hr_pos : 0 < r := by change 0 < d₀ / 4; linarith [d₀_pos]
    have hr_le : r ≤ d₀ / 2 := by change d₀ / 4 ≤ d₀ / 2; linarith [d₀_pos]
    have hcl_U : closure (openLiftWith U r) ⊆ closedHalfEdgeNbhd (closure U) (fun _ _ ↦ r) := by
      refine closure_minimal ?_ (isClosed_closedHalfEdgeNbhd isClosed_closure fun _ _ _ _ ↦ hr_le)
      intro z hz
      rcases z with u | ⟨e, s⟩
      · exact subset_closure hz
      · rcases hz with ⟨_, _, hu, hv⟩ | ⟨hu, hlt⟩ | ⟨hv, hlt⟩
        · exact Or.inl ⟨subset_closure hu, subset_closure hv⟩
        · exact Or.inr (Or.inl ⟨subset_closure hu, hlt.le⟩)
        · exact Or.inr (Or.inr ⟨subset_closure hv, hlt.le⟩)
    have hcl_V : closure (openLiftWith V r) ⊆ closedHalfEdgeNbhd (closure V) (fun _ _ ↦ r) := by
      refine closure_minimal ?_ (isClosed_closedHalfEdgeNbhd isClosed_closure fun _ _ _ _ ↦ hr_le)
      intro z hz
      rcases z with u | ⟨e, s⟩
      · exact subset_closure hz
      · rcases hz with ⟨_, _, hu, hv⟩ | ⟨hu, hlt⟩ | ⟨hv, hlt⟩
        · exact Or.inl ⟨subset_closure hu, subset_closure hv⟩
        · exact Or.inr (Or.inl ⟨subset_closure hu, hlt.le⟩)
        · exact Or.inr (Or.inr ⟨subset_closure hv, hlt.le⟩)
    refine ⟨openLiftWith U r, (isOpen_openLiftWith hU hr_pos).mem_nhds hx₁,
      openLiftWith V r, (isOpen_openLiftWith hV hr_pos).mem_nhds hx₂, ?_⟩
    refine Disjoint.mono hcl_U hcl_V ?_
    rw [disjoint_left]
    intro z hzU hzV
    rcases z with u | ⟨e, s⟩
    · exact disjoint_left.1 hUV hzU hzV
    · rcases hzU with ⟨huU, hvU⟩ | ⟨huU, hsU⟩ | ⟨hvU, hsU⟩
      · rcases hzV with ⟨huV, _⟩ | ⟨huV, _⟩ | ⟨hvV, _⟩
        · exact disjoint_left.1 hUV huU huV
        · exact disjoint_left.1 hUV huU huV
        · exact disjoint_left.1 hUV hvU hvV
      · rcases hzV with ⟨huV, _⟩ | ⟨huV, _⟩ | ⟨_, hsV⟩
        · exact disjoint_left.1 hUV huU huV
        · exact disjoint_left.1 hUV huU huV
        · have htri : d₀ ≤ dist s.val p₀ + dist s.val p₁ := by
            simpa [d₀, dist_comm] using dist_triangle p₀ s.val p₁
          change dist s.val p₀ ≤ d₀ / 4 at hsU
          change dist s.val p₁ ≤ d₀ / 4 at hsV
          linarith [d₀_pos]
      · rcases hzV with ⟨_, hvV⟩ | ⟨_, hsV⟩ | ⟨hvV, _⟩
        · exact disjoint_left.1 hUV hvU hvV
        · have htri : d₀ ≤ dist s.val p₀ + dist s.val p₁ := by
            simpa [d₀, dist_comm] using dist_triangle p₀ s.val p₁
          change dist s.val p₁ ≤ d₀ / 4 at hsU
          change dist s.val p₀ ≤ d₀ / 4 at hsV
          linarith [d₀_pos]
        · exact disjoint_left.1 hUV hvU hvV
  · exact t25Separation_vertex_edgePt x₁ e₂ s₂
  · obtain ⟨U, hU, V, hV, hUV⟩ := t25Separation_vertex_edgePt x₂ e₁ s₁
    exact ⟨V, hV, U, hU, hUV.symm⟩
  · let r₁ : ℝ := min (dist s₁.val p₀) (dist s₁.val p₁) / 2
    let r₂ : ℝ := min (dist s₂.val p₀) (dist s₂.val p₁) / 2
    have hr₁_pos : 0 < r₁ := half_pos (lt_min (dist_pos.2 s₁.property.1) (dist_pos.2 s₁.property.2))
    have hr₂_pos : 0 < r₂ := half_pos (lt_min (dist_pos.2 s₂.property.1) (dist_pos.2 s₂.property.2))
    by_cases he : e₁ = e₂
    · subst he
      have hs : s₁ ≠ s₂ := fun h ↦ hne (congrArg (edgePt e₁) h)
      let r : ℝ := min (min r₁ r₂) (dist s₁ s₂ / 3)
      have hr_pos : 0 < r := lt_min (lt_min hr₁_pos hr₂_pos) (by linarith [dist_pos.2 hs])
      have haway₁ : ∀ t ∈ Metric.closedBall s₁ r, r₁ ≤ dist t.val p₀ ∧ r₁ ≤ dist t.val p₁ := by
        intro t ht
        have htr : dist t.val s₁.val ≤ r := ht
        have hr_le₁ : r ≤ r₁ := (min_le_left _ _).trans (min_le_left _ _)
        have h1 : 2 * r₁ ≤ dist s₁.val p₀ := by
          have : min (dist s₁.val p₀) (dist s₁.val p₁) ≤ dist s₁.val p₀ := min_le_left _ _
          change 2 * (min (dist s₁.val p₀) (dist s₁.val p₁) / 2) ≤ dist s₁.val p₀
          linarith
        have h2 : 2 * r₁ ≤ dist s₁.val p₁ := by
          have : min (dist s₁.val p₀) (dist s₁.val p₁) ≤ dist s₁.val p₁ := min_le_right _ _
          change 2 * (min (dist s₁.val p₀) (dist s₁.val p₁) / 2) ≤ dist s₁.val p₁
          linarith
        have ht0 : dist s₁.val p₀ ≤ dist s₁.val t.val + dist t.val p₀ := dist_triangle _ _ _
        have ht1 : dist s₁.val p₁ ≤ dist s₁.val t.val + dist t.val p₁ := dist_triangle _ _ _
        rw [dist_comm s₁.val t.val] at ht0 ht1
        constructor <;> linarith
      have haway₂ : ∀ t ∈ Metric.closedBall s₂ r, r₂ ≤ dist t.val p₀ ∧ r₂ ≤ dist t.val p₁ := by
        intro t ht
        have htr : dist t.val s₂.val ≤ r := ht
        have hr_le₂ : r ≤ r₂ := (min_le_left _ _).trans (min_le_right _ _)
        have h1 : 2 * r₂ ≤ dist s₂.val p₀ := by
          have : min (dist s₂.val p₀) (dist s₂.val p₁) ≤ dist s₂.val p₀ := min_le_left _ _
          change 2 * (min (dist s₂.val p₀) (dist s₂.val p₁) / 2) ≤ dist s₂.val p₀
          linarith
        have h2 : 2 * r₂ ≤ dist s₂.val p₁ := by
          have : min (dist s₂.val p₀) (dist s₂.val p₁) ≤ dist s₂.val p₁ := min_le_right _ _
          change 2 * (min (dist s₂.val p₀) (dist s₂.val p₁) / 2) ≤ dist s₂.val p₁
          linarith
        have ht0 : dist s₂.val p₀ ≤ dist s₂.val t.val + dist t.val p₀ := dist_triangle _ _ _
        have ht1 : dist s₂.val p₁ ≤ dist s₂.val t.val + dist t.val p₁ := dist_triangle _ _ _
        rw [dist_comm s₂.val t.val] at ht0 ht1
        constructor <;> linarith
      have hcl₁ : closure (edgePt e₁ '' Metric.ball s₁ r) ⊆
          edgePt e₁ '' Metric.closedBall s₁ r :=
        closure_minimal (image_mono Metric.ball_subset_closedBall)
          (isClosed_edgePt_image_of_away e₁ Metric.isClosed_closedBall hr₁_pos haway₁)
      have hcl₂ : closure (edgePt e₁ '' Metric.ball s₂ r) ⊆
          edgePt e₁ '' Metric.closedBall s₂ r :=
        closure_minimal (image_mono Metric.ball_subset_closedBall)
          (isClosed_edgePt_image_of_away e₁ Metric.isClosed_closedBall hr₂_pos haway₂)
      refine ⟨edgePt e₁ '' Metric.ball s₁ r,
        ((isOpenEmbedding_edgePt e₁).isOpenMap _ Metric.isOpen_ball).mem_nhds
          ⟨s₁, Metric.mem_ball_self hr_pos, rfl⟩,
        edgePt e₁ '' Metric.ball s₂ r,
        ((isOpenEmbedding_edgePt e₁).isOpenMap _ Metric.isOpen_ball).mem_nhds
          ⟨s₂, Metric.mem_ball_self hr_pos, rfl⟩,
        Disjoint.mono hcl₁ hcl₂ ?_⟩
      rw [disjoint_left]
      rintro _ ⟨t₁, ht₁, rfl⟩ ⟨t₂, ht₂, heq⟩
      obtain ⟨_, rfl⟩ := edgePt_eq_iff.1 heq
      have h1 : dist t₂ s₁ ≤ r := ht₁
      have h2 : dist t₂ s₂ ≤ r := ht₂
      have h3 : r ≤ dist s₁ s₂ / 3 := min_le_right _ _
      have htri : dist s₁ s₂ ≤ dist s₁ t₂ + dist t₂ s₂ := dist_triangle _ _ _
      rw [dist_comm s₁ t₂] at htri
      linarith [dist_pos.2 hs]
    · have haway₁ : ∀ t ∈ Metric.closedBall s₁ r₁, r₁ ≤ dist t.val p₀ ∧ r₁ ≤ dist t.val p₁ := by
        intro t ht
        have htr : dist t.val s₁.val ≤ r₁ := ht
        have h1 : 2 * r₁ ≤ dist s₁.val p₀ := by
          have : min (dist s₁.val p₀) (dist s₁.val p₁) ≤ dist s₁.val p₀ := min_le_left _ _
          change 2 * (min (dist s₁.val p₀) (dist s₁.val p₁) / 2) ≤ dist s₁.val p₀
          linarith
        have h2 : 2 * r₁ ≤ dist s₁.val p₁ := by
          have : min (dist s₁.val p₀) (dist s₁.val p₁) ≤ dist s₁.val p₁ := min_le_right _ _
          change 2 * (min (dist s₁.val p₀) (dist s₁.val p₁) / 2) ≤ dist s₁.val p₁
          linarith
        have ht0 : dist s₁.val p₀ ≤ dist s₁.val t.val + dist t.val p₀ := dist_triangle _ _ _
        have ht1 : dist s₁.val p₁ ≤ dist s₁.val t.val + dist t.val p₁ := dist_triangle _ _ _
        rw [dist_comm s₁.val t.val] at ht0 ht1
        constructor <;> linarith
      have haway₂ : ∀ t ∈ Metric.closedBall s₂ r₂, r₂ ≤ dist t.val p₀ ∧ r₂ ≤ dist t.val p₁ := by
        intro t ht
        have htr : dist t.val s₂.val ≤ r₂ := ht
        have h1 : 2 * r₂ ≤ dist s₂.val p₀ := by
          have : min (dist s₂.val p₀) (dist s₂.val p₁) ≤ dist s₂.val p₀ := min_le_left _ _
          change 2 * (min (dist s₂.val p₀) (dist s₂.val p₁) / 2) ≤ dist s₂.val p₀
          linarith
        have h2 : 2 * r₂ ≤ dist s₂.val p₁ := by
          have : min (dist s₂.val p₀) (dist s₂.val p₁) ≤ dist s₂.val p₁ := min_le_right _ _
          change 2 * (min (dist s₂.val p₀) (dist s₂.val p₁) / 2) ≤ dist s₂.val p₁
          linarith
        have ht0 : dist s₂.val p₀ ≤ dist s₂.val t.val + dist t.val p₀ := dist_triangle _ _ _
        have ht1 : dist s₂.val p₁ ≤ dist s₂.val t.val + dist t.val p₁ := dist_triangle _ _ _
        rw [dist_comm s₂.val t.val] at ht0 ht1
        constructor <;> linarith
      have hcl₁ : closure (edgePt e₁ '' Metric.ball s₁ r₁) ⊆
          edgePt e₁ '' Metric.closedBall s₁ r₁ :=
        closure_minimal (image_mono Metric.ball_subset_closedBall)
          (isClosed_edgePt_image_of_away e₁ Metric.isClosed_closedBall hr₁_pos haway₁)
      have hcl₂ : closure (edgePt e₂ '' Metric.ball s₂ r₂) ⊆
          edgePt e₂ '' Metric.closedBall s₂ r₂ :=
        closure_minimal (image_mono Metric.ball_subset_closedBall)
          (isClosed_edgePt_image_of_away e₂ Metric.isClosed_closedBall hr₂_pos haway₂)
      refine ⟨edgePt e₁ '' Metric.ball s₁ r₁,
        ((isOpenEmbedding_edgePt e₁).isOpenMap _ Metric.isOpen_ball).mem_nhds
          ⟨s₁, Metric.mem_ball_self hr₁_pos, rfl⟩,
        edgePt e₂ '' Metric.ball s₂ r₂,
        ((isOpenEmbedding_edgePt e₂).isOpenMap _ Metric.isOpen_ball).mem_nhds
          ⟨s₂, Metric.mem_ball_self hr₂_pos, rfl⟩,
        Disjoint.mono hcl₁ hcl₂ ?_⟩
      rw [disjoint_left]
      rintro _ ⟨t₁, _, rfl⟩ ⟨t₂, _, heq⟩
      exact he (edgePt_eq_iff.1 heq).1.symm

/-- `CompleteBernsteinSpace X` is regular whenever `X` is regular and T₁.
(The T₁ assumption is necessary: inseparable vertices force every neighbourhood of a vertex to
contain the whole connecting edge, destroying regularity at interior edge points.) -/
instance regularSpace [RegularSpace X] [T1Space X] : RegularSpace (CompleteBernsteinSpace X) := by
  classical
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun z S hS ↦ ?_
  obtain ⟨W, hWS, hW, hzW⟩ := mem_nhds_iff.1 hS
  rcases z with x | ⟨e, s⟩
  · obtain ⟨U₀, hU₀, hxU₀, hU₀W, hU₀edge⟩ := hW.2.2.2 x hzW
    obtain ⟨K, hK_nhds, hK_closed, hKU₀⟩ := exists_mem_nhds_isClosed_subset (hU₀.mem_nhds hxU₀)
    obtain ⟨U, hUK, hU_open, hxU⟩ := mem_nhds_iff.1 hK_nhds
    have hKW : ∀ u ∈ K, vertex u ∈ W := fun u hu ↦ hU₀W (hKU₀ hu)
    obtain ⟨ε, hε_bd, hε_out, hε_in⟩ :=
      exists_collar_avoiding_closed hW.isClosed_compl (fun u hu hnot ↦ hnot (hKW u hu))
    let V : Set (CompleteBernsteinSpace X) := halfEdgeNbhd U (fun _ ↦ U) ε
    let C : Set (CompleteBernsteinSpace X) := closedHalfEdgeNbhd K ε
    have hV_open : IsOpen V :=
      isOpen_halfEdgeNbhd hU_open (fun _ _ ↦ hU_open) (fun _ hu ↦ hu) (fun _ _ ↦ subset_rfl)
        (fun u hu v huv ↦ (hε_bd u (hUK hu) v huv).1)
    have hC_closed : IsClosed C :=
      isClosed_closedHalfEdgeNbhd hK_closed fun u hu v huv ↦
        (hε_bd u hu v huv).2.trans (by linarith [d₀_pos])
    have hVC : V ⊆ C := by
      intro w hw
      rcases w with u | ⟨e', t⟩
      · exact hUK hw
      · rcases hw with ⟨_, _, huU, hvU⟩ | ⟨huU, hlt⟩ | ⟨hvU, hlt⟩
        · exact Or.inl ⟨hUK huU, hUK hvU⟩
        · exact Or.inr (Or.inl ⟨hUK huU, hlt.le⟩)
        · exact Or.inr (Or.inr ⟨hUK hvU, hlt.le⟩)
    have hCW : C ⊆ W := by
      intro w hw
      rcases w with u | ⟨e', t⟩
      · exact hKW u hw
      · rcases hw with ⟨huK, hvK⟩ | ⟨huK, hle⟩ | ⟨hvK, hle⟩
        · exact hU₀edge e'.val.1 (hKU₀ huK) e'.val.2 (hKU₀ hvK) e'.property t
        · exact of_not_not (hε_out e'.val.1 huK e'.val.2 e'.property t hle)
        · exact of_not_not (hε_in e'.val.2 hvK e'.val.1 e'.property.symm t hle)
    exact ⟨C, Filter.mem_of_superset (hV_open.mem_nhds hxU) hVC, hC_closed, hCW.trans hWS⟩
  · obtain ⟨δ, hδ_pos, hδ_sub⟩ := Metric.isOpen_iff.1 (hW.2.1 e) s hzW
    let r₀ : ℝ := min (dist s.val p₀) (dist s.val p₁) / 2
    have hr₀_pos : 0 < r₀ := half_pos (lt_min (dist_pos.2 s.property.1) (dist_pos.2 s.property.2))
    let r : ℝ := min (δ / 2) r₀
    have hr_pos : 0 < r := lt_min (half_pos hδ_pos) hr₀_pos
    have haway : ∀ t ∈ Metric.closedBall s r, r₀ ≤ dist t.val p₀ ∧ r₀ ≤ dist t.val p₁ := by
      intro t ht
      have htr : dist t.val s.val ≤ r := ht
      have hr_le : r ≤ r₀ := min_le_right _ _
      have h1 : 2 * r₀ ≤ dist s.val p₀ := by
        have : min (dist s.val p₀) (dist s.val p₁) ≤ dist s.val p₀ := min_le_left _ _
        change 2 * (min (dist s.val p₀) (dist s.val p₁) / 2) ≤ dist s.val p₀
        linarith
      have h2 : 2 * r₀ ≤ dist s.val p₁ := by
        have : min (dist s.val p₀) (dist s.val p₁) ≤ dist s.val p₁ := min_le_right _ _
        change 2 * (min (dist s.val p₀) (dist s.val p₁) / 2) ≤ dist s.val p₁
        linarith
      have ht0 : dist s.val p₀ ≤ dist s.val t.val + dist t.val p₀ := dist_triangle _ _ _
      have ht1 : dist s.val p₁ ≤ dist s.val t.val + dist t.val p₁ := dist_triangle _ _ _
      rw [dist_comm s.val t.val] at ht0 ht1
      constructor <;> linarith
    refine ⟨edgePt e '' Metric.closedBall s r,
      Filter.mem_of_superset
        (((isOpenEmbedding_edgePt e).isOpenMap _ Metric.isOpen_ball).mem_nhds
          ⟨s, Metric.mem_ball_self hr_pos, rfl⟩)
        (image_mono Metric.ball_subset_closedBall),
      isClosed_edgePt_image_of_away e Metric.isClosed_closedBall hr₀_pos haway, ?_⟩
    rintro _ ⟨t, ht, rfl⟩
    have hlt : dist t s < δ :=
      lt_of_le_of_lt ht (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ_pos))
    exact hWS (hδ_sub hlt)

/-- Continuous interpolation weight on `Bernstein`, equal to `0` near `p₀` and `1` near `p₁`. -/
def edgeWeight (w : Bernstein) : ℝ :=
  min 1 (max 0 ((dist w p₀ - d₀ / 4) / (d₀ / 4)))

private theorem continuous_edgeWeight : Continuous edgeWeight :=
  continuous_const.min
    (continuous_const.max
      (((continuous_id.dist continuous_const).sub continuous_const).div_const _))

private theorem edgeWeight_mem_Icc (w : Bernstein) : 0 ≤ edgeWeight w ∧ edgeWeight w ≤ 1 :=
  ⟨le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩

private theorem edgeWeight_eq_zero {w : Bernstein} (hw : dist w p₀ ≤ d₀ / 4) :
    edgeWeight w = 0 := by
  have h1 : (dist w p₀ - d₀ / 4) / (d₀ / 4) ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith [d₀_pos])
  rw [edgeWeight, max_eq_left h1, min_eq_right zero_le_one]

private theorem edgeWeight_eq_one {w : Bernstein} (hw : dist w p₁ ≤ d₀ / 4) :
    edgeWeight w = 1 := by
  have htri : d₀ ≤ dist w p₀ + dist w p₁ := by
    simpa [d₀, dist_comm] using dist_triangle p₀ w p₁
  have hdiv : 1 ≤ (dist w p₀ - d₀ / 4) / (d₀ / 4) := by
    rw [le_div_iff₀ (by linarith [d₀_pos])]
    linarith [d₀_pos]
  rw [edgeWeight, max_eq_right (zero_le_one.trans hdiv), min_eq_left hdiv]

/-- Extension of a real-valued function on `X` to `CompleteBernsteinSpace X` by linear
interpolation along `edgeWeight` on each Bernstein edge. -/
def liftReal (g : X → ℝ) : CompleteBernsteinSpace X → ℝ := fun z ↦
  match z with
  | Sum.inl x => g x
  | Sum.inr (e, s) => (1 - edgeWeight s.val) * g e.val.1 + edgeWeight s.val * g e.val.2

omit [TopologicalSpace X] in
theorem liftReal_vertex (g : X → ℝ) (x : X) : liftReal g (vertex x) = g x := rfl

/-- Any continuous real-valued function on `X` extends continuously to
`CompleteBernsteinSpace X`. -/
theorem continuous_liftReal {g : X → ℝ} (hg : Continuous g) : Continuous (liftReal g) := by
  rw [continuous_def]
  intro W hW
  refine ⟨hW.preimage hg, fun e ↦ ?_, fun x hx y hxy ↦ ?_, fun x hx ↦ ?_⟩
  · have hcont : Continuous (fun s : OpenB ↦ liftReal g (edgePt e s)) :=
      ((continuous_const.sub (continuous_edgeWeight.comp continuous_subtypeVal)).mul
        continuous_const).add
        ((continuous_edgeWeight.comp continuous_subtypeVal).mul continuous_const)
    exact hW.preimage hcont
  · have hxW : g x ∈ W := hx
    refine ⟨⟨d₀ / 4, by linarith [d₀_pos], fun s hs ↦ ?_⟩,
      ⟨d₀ / 4, by linarith [d₀_pos], fun s hs ↦ ?_⟩⟩
    · change (1 - edgeWeight s.val) * g x + edgeWeight s.val * g y ∈ W
      rw [edgeWeight_eq_zero hs.le]
      simpa using hxW
    · change (1 - edgeWeight s.val) * g y + edgeWeight s.val * g x ∈ W
      rw [edgeWeight_eq_one hs.le]
      simpa using hxW
  · obtain ⟨δ, hδ_pos, hδ_sub⟩ := Metric.isOpen_iff.1 hW (g x) hx
    let U : Set X := g ⁻¹' Metric.ball (g x) δ
    refine ⟨U, Metric.isOpen_ball.preimage hg, Metric.mem_ball_self hδ_pos,
      fun u hu ↦ hδ_sub hu, fun u hu v hv _ s ↦ ?_⟩
    change (1 - edgeWeight s.val) * g u + edgeWeight s.val * g v ∈ W
    have hw := edgeWeight_mem_Icc s.val
    have hconv := (convex_ball (g x) δ) hu hv (sub_nonneg.2 hw.2) hw.1 (by ring)
    exact hδ_sub (by simpa [smul_eq_mul] using hconv)

/-- A continuous bump function supported inside a ball of radius `r` around `s` on a single edge
`e` of `CompleteBernsteinSpace X`. -/
private def edgeBump (e : Edge X) (s : OpenB) (r : ℝ) : CompleteBernsteinSpace X → ℝ :=
  letI := Classical.decEq (Edge X)
  fun z ↦
    match z with
    | Sum.inl _ => 0
    | Sum.inr (e', t) => if e' = e then max 0 (r - dist t.val s.val) else 0

private theorem continuous_edgeBump [T1Space X] (e : Edge X) (s : OpenB) {r : ℝ}
    (hr0 : r < dist s.val p₀) (hr1 : r < dist s.val p₁) :
    Continuous (edgeBump e s r) := by
  classical
  let g : OpenB → ℝ := fun t ↦ max 0 (r - dist t.val s.val)
  have hg_cont : Continuous g :=
    continuous_const.max (continuous_const.sub (continuous_subtypeVal.dist continuous_const))
  rw [continuous_def]
  intro U hU
  by_cases h0U : (0 : ℝ) ∈ U
  · refine ⟨?_, fun e' ↦ ?_, fun z _ w hzw ↦ ?_, fun z _ ↦ ?_⟩
    · have hpre : vertex ⁻¹' (edgeBump e s r ⁻¹' U) = univ := by
        ext u; exact iff_of_true h0U trivial
      rw [hpre]
      exact isOpen_univ
    · by_cases he' : e' = e
      · rw [he']
        have hpre : edgePt e ⁻¹' (edgeBump e s r ⁻¹' U) = g ⁻¹' U := by
          ext t
          change edgeBump e s r (edgePt e t) ∈ U ↔ g t ∈ U
          simp [edgeBump, edgePt, g]
        rw [hpre]
        exact hU.preimage hg_cont
      · have hpre : edgePt e' ⁻¹' (edgeBump e s r ⁻¹' U) = univ := by
          ext t
          change edgeBump e s r (edgePt e' t) ∈ U ↔ True
          simp [edgeBump, edgePt, he', h0U]
        rw [hpre]
        exact isOpen_univ
    · refine ⟨⟨dist s.val p₀ - r, by linarith, fun t ht ↦ ?_⟩,
        ⟨dist s.val p₁ - r, by linarith, fun t ht ↦ ?_⟩⟩
      · change edgeBump e s r (edgePt ⟨(z, w), hzw⟩ t) ∈ U
        dsimp only [edgeBump, edgePt]
        split_ifs
        · have htri : dist s.val p₀ ≤ dist s.val t.val + dist t.val p₀ := dist_triangle _ _ _
          rw [dist_comm s.val t.val] at htri
          have hg0 : max 0 (r - dist t.val s.val) = 0 := max_eq_left (by linarith)
          rwa [hg0]
        · exact h0U
      · change edgeBump e s r (edgePt ⟨(w, z), hzw.symm⟩ t) ∈ U
        dsimp only [edgeBump, edgePt]
        split_ifs
        · have htri : dist s.val p₁ ≤ dist s.val t.val + dist t.val p₁ := dist_triangle _ _ _
          rw [dist_comm s.val t.val] at htri
          have hg0 : max 0 (r - dist t.val s.val) = 0 := max_eq_left (by linarith)
          rwa [hg0]
        · exact h0U
    · by_cases hzx : z = e.val.1
      · refine ⟨{e.val.2}ᶜ, isClosed_singleton.isOpen_compl, ?_, fun _ _ ↦ h0U,
          fun u _ v hv huv t ↦ ?_⟩
        · rw [hzx]; exact e.property
        · change edgeBump e s r (edgePt ⟨(u, v), huv⟩ t) ∈ U
          have hne : (⟨(u, v), huv⟩ : Edge X) ≠ e := fun heq ↦
            hv (congrArg (fun p : Edge X ↦ p.val.2) heq)
          simp [edgeBump, edgePt, hne, h0U]
      · refine ⟨{e.val.1}ᶜ, isClosed_singleton.isOpen_compl, hzx, fun _ _ ↦ h0U,
          fun u hu v _ huv t ↦ ?_⟩
        change edgeBump e s r (edgePt ⟨(u, v), huv⟩ t) ∈ U
        have hne : (⟨(u, v), huv⟩ : Edge X) ≠ e := fun heq ↦
          hu (congrArg (fun p : Edge X ↦ p.val.1) heq)
        simp [edgeBump, edgePt, hne, h0U]
  · refine isOpen_of_disjoint_range_vertex (fun u hu ↦ h0U hu) fun e' ↦ ?_
    by_cases he' : e' = e
    · rw [he']
      have hpre : edgePt e ⁻¹' (edgeBump e s r ⁻¹' U) = g ⁻¹' U := by
        ext t
        change edgeBump e s r (edgePt e t) ∈ U ↔ g t ∈ U
        simp [edgeBump, edgePt, g]
      rw [hpre]
      exact hU.preimage hg_cont
    · have hpre : edgePt e' ⁻¹' (edgeBump e s r ⁻¹' U) = ∅ := by
        ext t
        change edgeBump e s r (edgePt e' t) ∈ U ↔ False
        simp [edgeBump, edgePt, he', h0U]
      rw [hpre]
      exact isOpen_empty

/-- `CompleteBernsteinSpace X` is functionally Hausdorff whenever `X` is functionally Hausdorff. -/
instance functionallyHausdorffSpace [FunctionallyHausdorffSpace X] :
    FunctionallyHausdorffSpace (CompleteBernsteinSpace X) := by
  rw [functionallyHausdorffSpace_iff_real]
  intro z₁ z₂ hne
  have sepEdge : ∀ (e : Edge X) (s : OpenB) (z : CompleteBernsteinSpace X),
      edgePt e s ≠ z → ∃ f : C(CompleteBernsteinSpace X, ℝ), f (edgePt e s) ≠ f z := by
    intro e s z hz
    let r₀ : ℝ := min (dist s.val p₀) (dist s.val p₁) / 2
    have hr₀_pos : 0 < r₀ := half_pos (lt_min (dist_pos.2 s.property.1) (dist_pos.2 s.property.2))
    have hr₀_0 : r₀ < dist s.val p₀ := by
      have : min (dist s.val p₀) (dist s.val p₁) ≤ dist s.val p₀ := min_le_left _ _
      change min (dist s.val p₀) (dist s.val p₁) / 2 < dist s.val p₀
      linarith [dist_pos.2 s.property.1]
    have hr₀_1 : r₀ < dist s.val p₁ := by
      have : min (dist s.val p₀) (dist s.val p₁) ≤ dist s.val p₁ := min_le_right _ _
      change min (dist s.val p₀) (dist s.val p₁) / 2 < dist s.val p₁
      linarith [dist_pos.2 s.property.2]
    rcases z with x | ⟨e', t⟩
    · refine ⟨⟨edgeBump e s r₀, continuous_edgeBump e s hr₀_0 hr₀_1⟩, ?_⟩
      change edgeBump e s r₀ (edgePt e s) ≠ 0
      simp only [edgeBump, edgePt, ↓reduceIte, dist_self, sub_zero, max_eq_right hr₀_pos.le]
      exact hr₀_pos.ne'
    · by_cases he : e' = e
      · subst he
        have hst : s ≠ t := fun h ↦ hz (congrArg (edgePt e') h)
        let r : ℝ := min r₀ (dist t.val s.val / 2)
        have hd_pos : 0 < dist t.val s.val := dist_pos.2 (fun h ↦ hst (Subtype.ext h.symm))
        have hr_pos : 0 < r := lt_min hr₀_pos (half_pos hd_pos)
        have hr_0 : r < dist s.val p₀ := lt_of_le_of_lt (min_le_left _ _) hr₀_0
        have hr_1 : r < dist s.val p₁ := lt_of_le_of_lt (min_le_left _ _) hr₀_1
        refine ⟨⟨edgeBump e' s r, continuous_edgeBump e' s hr_0 hr_1⟩, ?_⟩
        change edgeBump e' s r (edgePt e' s) ≠ edgeBump e' s r (edgePt e' t)
        have hval1 : edgeBump e' s r (edgePt e' s) = r := by
          simp [edgeBump, edgePt, hr_pos.le]
        have hval2 : edgeBump e' s r (edgePt e' t) = 0 := by
          have hle : r ≤ dist t.val s.val := (min_le_right _ _).trans (by linarith)
          simp [edgeBump, edgePt, sub_nonpos.2 hle]
        rw [hval1, hval2]
        exact hr_pos.ne'
      · refine ⟨⟨edgeBump e s r₀, continuous_edgeBump e s hr₀_0 hr₀_1⟩, ?_⟩
        change edgeBump e s r₀ (edgePt e s) ≠ edgeBump e s r₀ (edgePt e' t)
        have hval1 : edgeBump e s r₀ (edgePt e s) = r₀ := by
          simp [edgeBump, edgePt, hr₀_pos.le]
        have hval2 : edgeBump e s r₀ (edgePt e' t) = 0 := by
          simp [edgeBump, edgePt, he]
        rw [hval1, hval2]
        exact hr₀_pos.ne'
  rcases z₁ with x₁ | ⟨e₁, s₁⟩
  · rcases z₂ with x₂ | ⟨e₂, s₂⟩
    · have hx : x₁ ≠ x₂ := fun h ↦ hne (congrArg vertex h)
      obtain ⟨g, hg⟩ := functionallyHausdorffSpace_iff_real.1 ‹_› x₁ x₂ hx
      exact ⟨⟨liftReal g, continuous_liftReal g.continuous⟩, hg⟩
    · obtain ⟨f, hf⟩ := sepEdge e₂ s₂ (vertex x₁) hne.symm
      exact ⟨f, hf.symm⟩
  · exact sepEdge e₁ s₁ z₂ hne

private def collarRamp (t r : ℝ) : ℝ :=
  min 1 (max 0 ((t - r / 2) / (r / 2)))

private theorem continuous_collarRamp (r : ℝ) : Continuous (fun t : ℝ ↦ collarRamp t r) :=
  continuous_const.min (continuous_const.max ((continuous_id.sub continuous_const).div_const _))

private theorem collarRamp_Icc (t r : ℝ) : 0 ≤ collarRamp t r ∧ collarRamp t r ≤ 1 :=
  ⟨le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩

private theorem collarRamp_zero {t r : ℝ} (hr : 0 < r) (hle : t ≤ r / 2) :
    collarRamp t r = 0 := by
  have h1 : (t - r / 2) / (r / 2) ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (by linarith) (half_pos hr).le
  rw [collarRamp, max_eq_left h1, min_eq_right zero_le_one]

private theorem collarRamp_one {t r : ℝ} (hr : 0 < r) (hle : r ≤ t) :
    collarRamp t r = 1 := by
  have h1 : 1 ≤ (t - r / 2) / (r / 2) := by
    rw [le_div_iff₀ (half_pos hr)]
    linarith
  rw [collarRamp, max_eq_right (zero_le_one.trans h1), min_eq_left h1]

private theorem completelyRegular_vertex [CompletelyRegularSpace X] (x : X)
    {F : Set (CompleteBernsteinSpace X)} (hF : IsClosed F) (hzF : vertex x ∉ F) :
    ∃ f : CompleteBernsteinSpace X → unitInterval, Continuous f ∧ f (vertex x) = 0 ∧
      EqOn f 1 F := by
  classical
  obtain ⟨U₀, hU₀, hxU₀, hU₀F, hU₀edge⟩ := hF.isOpen_compl.2.2.2 x hzF
  obtain ⟨g, hg_cont, hgx, hgU₀⟩ :=
    CompletelyRegularSpace.completely_regular x U₀ᶜ hU₀.isClosed_compl (fun h ↦ h hxU₀)
  let g₁ : X → ℝ := fun u ↦ min 1 (2 * (g u : ℝ))
  have hg₁_cont : Continuous g₁ :=
    continuous_const.min (continuous_const.mul (continuous_subtypeVal.comp hg_cont))
  have hg₁_Icc : ∀ u, 0 ≤ g₁ u ∧ g₁ u ≤ 1 := fun u ↦
    ⟨le_min zero_le_one (by linarith [(g u).property.1]), min_le_left _ _⟩
  let K : Set X := { u : X | (g u : ℝ) ≤ 1 / 2 }
  have hKU₀ : K ⊆ U₀ := fun u hu ↦ by
    by_contra hnot
    have h1 : (g u : ℝ) = 1 := congrArg Subtype.val (hgU₀ hnot)
    change (g u : ℝ) ≤ 1 / 2 at hu
    linarith
  have hKF : ∀ u ∈ K, vertex u ∉ F := fun u hu ↦ hU₀F (hKU₀ hu)
  have hg₁_eq_one_of_notMem : ∀ u, u ∉ K → g₁ u = 1 := fun u hu ↦ by
    have hgt : 1 / 2 < (g u : ℝ) := lt_of_not_ge hu
    exact min_eq_left (by linarith)
  obtain ⟨ε, hε_bd, hε_out, hε_in⟩ := exists_collar_avoiding_closed hF hKF
  let fR : CompleteBernsteinSpace X → ℝ := fun z ↦
    match z with
    | Sum.inl u => g₁ u
    | Sum.inr (e', t) =>
      if e'.val.1 ∈ K ∧ e'.val.2 ∈ K then
        (1 - edgeWeight t.val) * g₁ e'.val.1 + edgeWeight t.val * g₁ e'.val.2
      else if e'.val.1 ∈ K then
        (1 - collarRamp (dist t.val p₀) (ε e'.val.1 e'.val.2)) * g₁ e'.val.1 +
          collarRamp (dist t.val p₀) (ε e'.val.1 e'.val.2)
      else if e'.val.2 ∈ K then
        (1 - collarRamp (dist t.val p₁) (ε e'.val.2 e'.val.1)) * g₁ e'.val.2 +
          collarRamp (dist t.val p₁) (ε e'.val.2 e'.val.1)
      else 1
  have hfR_Icc : ∀ z, 0 ≤ fR z ∧ fR z ≤ 1 := fun z ↦ by
    rcases z with u | ⟨e', t⟩
    · exact hg₁_Icc u
    · dsimp only [fR]
      split_ifs
      · have hw := edgeWeight_mem_Icc t.val
        have h1 := hg₁_Icc e'.val.1
        have h2 := hg₁_Icc e'.val.2
        constructor <;> nlinarith
      · have hr := collarRamp_Icc (dist t.val p₀) (ε e'.val.1 e'.val.2)
        have h1 := hg₁_Icc e'.val.1
        constructor <;> nlinarith
      · have hr := collarRamp_Icc (dist t.val p₁) (ε e'.val.2 e'.val.1)
        have h2 := hg₁_Icc e'.val.2
        constructor <;> nlinarith
      · exact ⟨zero_le_one, le_rfl⟩
  have hfR_cont : Continuous fR := by
    rw [continuous_def]
    intro W hW
    refine ⟨hW.preimage hg₁_cont, fun e' ↦ ?_, fun u hu w huw ↦ ?_, fun u hu ↦ ?_⟩
    · have hcont : Continuous (fun t : OpenB ↦ fR (edgePt e' t)) := by
        dsimp only [fR, edgePt]
        split_ifs
        · exact ((continuous_const.sub (continuous_edgeWeight.comp continuous_subtypeVal)).mul
            continuous_const).add
            ((continuous_edgeWeight.comp continuous_subtypeVal).mul continuous_const)
        · exact ((continuous_const.sub ((continuous_collarRamp _).comp
            (continuous_subtypeVal.dist continuous_const))).mul continuous_const).add
            ((continuous_collarRamp _).comp (continuous_subtypeVal.dist continuous_const))
        · exact ((continuous_const.sub ((continuous_collarRamp _).comp
            (continuous_subtypeVal.dist continuous_const))).mul continuous_const).add
            ((continuous_collarRamp _).comp (continuous_subtypeVal.dist continuous_const))
        · exact continuous_const
      exact hW.preimage hcont
    · have huW : g₁ u ∈ W := hu
      by_cases huK : u ∈ K
      · have hε_pos := (hε_bd u huK w huw).1
        refine ⟨⟨min (d₀ / 4) (ε u w / 2), lt_min (by linarith [d₀_pos]) (half_pos hε_pos),
          fun t ht ↦ ?_⟩,
          ⟨min (d₀ / 4) (ε u w / 2), lt_min (by linarith [d₀_pos]) (half_pos hε_pos),
            fun t ht ↦ ?_⟩⟩
        · change fR (edgePt ⟨(u, w), huw⟩ t) ∈ W
          dsimp only [fR, edgePt]
          by_cases hwK : w ∈ K
          · simp only [huK, hwK, and_self, ↓reduceIte]
            rw [edgeWeight_eq_zero (lt_of_lt_of_le ht (min_le_left _ _)).le]
            simpa using huW
          · simp only [huK, hwK, and_false, ↓reduceIte]
            rw [collarRamp_zero hε_pos (lt_of_lt_of_le ht (min_le_right _ _)).le]
            simpa using huW
        · change fR (edgePt ⟨(w, u), huw.symm⟩ t) ∈ W
          dsimp only [fR, edgePt]
          by_cases hwK : w ∈ K
          · simp only [hwK, huK, and_self, ↓reduceIte]
            rw [edgeWeight_eq_one (lt_of_lt_of_le ht (min_le_left _ _)).le]
            simpa using huW
          · simp only [hwK, huK, false_and, ↓reduceIte]
            rw [collarRamp_zero hε_pos (lt_of_lt_of_le ht (min_le_right _ _)).le]
            simpa using huW
      · have h1W : (1 : ℝ) ∈ W := hg₁_eq_one_of_notMem u huK ▸ huW
        refine ⟨⟨d₀ / 2, half_pos d₀_pos, fun t ht ↦ ?_⟩,
          ⟨d₀ / 2, half_pos d₀_pos, fun t ht ↦ ?_⟩⟩
        · change fR (edgePt ⟨(u, w), huw⟩ t) ∈ W
          dsimp only [fR, edgePt]
          by_cases hwK : w ∈ K
          · simp only [huK, hwK, false_and, ↓reduceIte]
            have htri : d₀ ≤ dist t.val p₀ + dist t.val p₁ := by
              simpa [d₀, dist_comm] using dist_triangle p₀ t.val p₁
            have hbd := hε_bd w hwK u huw.symm
            rw [collarRamp_one hbd.1 (by linarith [d₀_pos])]
            simpa using h1W
          · simp only [huK, hwK, false_and, ↓reduceIte]
            exact h1W
        · change fR (edgePt ⟨(w, u), huw.symm⟩ t) ∈ W
          dsimp only [fR, edgePt]
          by_cases hwK : w ∈ K
          · simp only [hwK, huK, and_false, ↓reduceIte]
            have htri : d₀ ≤ dist t.val p₀ + dist t.val p₁ := by
              simpa [d₀, dist_comm] using dist_triangle p₀ t.val p₁
            have hbd := hε_bd w hwK u huw.symm
            rw [collarRamp_one hbd.1 (by linarith [d₀_pos])]
            simpa using h1W
          · simp only [hwK, huK, false_and, ↓reduceIte]
            exact h1W
    · obtain ⟨δ, hδ_pos, hδ_sub⟩ := Metric.isOpen_iff.1 hW (g₁ u) hu
      by_cases hu1 : g₁ u = 1
      · refine ⟨g₁ ⁻¹' Metric.ball (g₁ u) δ, Metric.isOpen_ball.preimage hg₁_cont,
          Metric.mem_ball_self hδ_pos, fun v hv ↦ hδ_sub hv, fun a ha b hb hab t ↦ ?_⟩
        have h1ball : (1 : ℝ) ∈ Metric.ball (g₁ u) δ := by
          rw [hu1]; exact Metric.mem_ball_self hδ_pos
        change fR (edgePt ⟨(a, b), hab⟩ t) ∈ W
        dsimp only [fR, edgePt]
        split_ifs
        · have hw := edgeWeight_mem_Icc t.val
          exact hδ_sub (by simpa [smul_eq_mul] using
            (convex_ball (g₁ u) δ) ha hb (sub_nonneg.2 hw.2) hw.1 (by ring))
        · have hr := collarRamp_Icc (dist t.val p₀) (ε a b)
          exact hδ_sub (by simpa [smul_eq_mul] using
            (convex_ball (g₁ u) δ) ha h1ball (sub_nonneg.2 hr.2) hr.1 (by ring))
        · have hr := collarRamp_Icc (dist t.val p₁) (ε b a)
          exact hδ_sub (by simpa [smul_eq_mul] using
            (convex_ball (g₁ u) δ) hb h1ball (sub_nonneg.2 hr.2) hr.1 (by ring))
        · exact hδ_sub h1ball
      · have hgu_lt : (g u : ℝ) < 1 / 2 := by
          by_contra hge
          exact hu1 (min_eq_left (by linarith [not_lt.1 hge]))
        let U₁ : Set X := { v : X | (g v : ℝ) < 1 / 2 }
        have hU₁_open : IsOpen U₁ :=
          isOpen_lt (continuous_subtypeVal.comp hg_cont) continuous_const
        refine ⟨U₁ ∩ (g₁ ⁻¹' Metric.ball (g₁ u) δ),
          hU₁_open.inter (Metric.isOpen_ball.preimage hg₁_cont),
          ⟨hgu_lt, Metric.mem_ball_self hδ_pos⟩,
          fun v hv ↦ hδ_sub hv.2, fun a ha b hb hab t ↦ ?_⟩
        have haK : a ∈ K := show (g a : ℝ) ≤ 1 / 2 from le_of_lt ha.1
        have hbK : b ∈ K := show (g b : ℝ) ≤ 1 / 2 from le_of_lt hb.1
        change fR (edgePt ⟨(a, b), hab⟩ t) ∈ W
        dsimp only [fR, edgePt]
        simp only [haK, hbK, and_self, ↓reduceIte]
        have hw := edgeWeight_mem_Icc t.val
        exact hδ_sub (by simpa [smul_eq_mul] using
          (convex_ball (g₁ u) δ) ha.2 hb.2 (sub_nonneg.2 hw.2) hw.1 (by ring))
  refine ⟨fun z ↦ ⟨fR z, hfR_Icc z⟩, hfR_cont.subtype_mk _, ?_, fun y hyF ↦ ?_⟩
  · apply Subtype.ext
    change min 1 (2 * (g x : ℝ)) = 0
    rw [congrArg Subtype.val hgx]
    norm_num
  · apply Subtype.ext
    change fR y = 1
    rcases y with u | ⟨e', t⟩
    · exact hg₁_eq_one_of_notMem u (fun hu ↦ hKF u hu hyF)
    · dsimp only [fR]
      by_cases h1 : e'.val.1 ∈ K
      · by_cases h2 : e'.val.2 ∈ K
        · exact (hU₀edge e'.val.1 (hKU₀ h1) e'.val.2 (hKU₀ h2) e'.property t hyF).elim
        · simp only [h1, h2, and_false, ↓reduceIte]
          have hgt : ε e'.val.1 e'.val.2 < dist t.val p₀ := by
            by_contra hle
            exact hε_out e'.val.1 h1 e'.val.2 e'.property t (not_lt.1 hle) hyF
          rw [collarRamp_one (hε_bd e'.val.1 h1 e'.val.2 e'.property).1 hgt.le]
          ring
      · by_cases h2 : e'.val.2 ∈ K
        · simp only [h1, h2, false_and, ↓reduceIte]
          have hgt : ε e'.val.2 e'.val.1 < dist t.val p₁ := by
            by_contra hle
            exact hε_in e'.val.2 h2 e'.val.1 e'.property.symm t (not_lt.1 hle) hyF
          rw [collarRamp_one (hε_bd e'.val.2 h2 e'.val.1 e'.property.symm).1 hgt.le]
          ring
        · simp only [h1, h2, false_and, ↓reduceIte]

private theorem completelyRegular_edgePt [T1Space X] (e : Edge X) (s : OpenB)
    {F : Set (CompleteBernsteinSpace X)} (hF : IsClosed F) (hzF : edgePt e s ∉ F) :
    ∃ f : CompleteBernsteinSpace X → unitInterval, Continuous f ∧ f (edgePt e s) = 0 ∧
      EqOn f 1 F := by
  obtain ⟨δ, hδ_pos, hδ_sub⟩ := Metric.isOpen_iff.1 (hF.isOpen_compl.2.1 e) s hzF
  let r₀ : ℝ := min (dist s.val p₀) (dist s.val p₁) / 2
  have hr₀_pos : 0 < r₀ := half_pos (lt_min (dist_pos.2 s.property.1) (dist_pos.2 s.property.2))
  let r : ℝ := min δ r₀
  have hr_pos : 0 < r := lt_min hδ_pos hr₀_pos
  have hr0 : r < dist s.val p₀ := by
    have h1 : r ≤ min (dist s.val p₀) (dist s.val p₁) / 2 := min_le_right _ _
    have h2 : min (dist s.val p₀) (dist s.val p₁) ≤ dist s.val p₀ := min_le_left _ _
    linarith [dist_pos.2 s.property.1]
  have hr1 : r < dist s.val p₁ := by
    have h1 : r ≤ min (dist s.val p₀) (dist s.val p₁) / 2 := min_le_right _ _
    have h2 : min (dist s.val p₀) (dist s.val p₁) ≤ dist s.val p₁ := min_le_right _ _
    linarith [dist_pos.2 s.property.2]
  let fR : CompleteBernsteinSpace X → ℝ := fun z ↦ 1 - min 1 (edgeBump e s r z / r)
  have hfR_cont : Continuous fR :=
    continuous_const.sub
      (continuous_const.min ((continuous_edgeBump e s hr0 hr1).div_const r))
  have hfR_Icc : ∀ z, 0 ≤ fR z ∧ fR z ≤ 1 := fun z ↦ by
    have hnn : 0 ≤ edgeBump e s r z := by
      rcases z with _ | ⟨e', t⟩
      · exact le_rfl
      · dsimp only [edgeBump]
        split_ifs
        · exact le_max_left _ _
        · exact le_rfl
    have hdiv : 0 ≤ edgeBump e s r z / r := div_nonneg hnn hr_pos.le
    exact ⟨sub_nonneg.2 (min_le_left _ _), sub_le_self _ (le_min zero_le_one hdiv)⟩
  refine ⟨fun z ↦ ⟨fR z, hfR_Icc z⟩, hfR_cont.subtype_mk _, ?_, fun y hyF ↦ ?_⟩
  · apply Subtype.ext
    change 1 - min 1 (edgeBump e s r (edgePt e s) / r) = 0
    have hb : edgeBump e s r (edgePt e s) = r := by
      simp [edgeBump, edgePt, hr_pos.le]
    rw [hb, div_self hr_pos.ne', min_self, sub_self]
  · apply Subtype.ext
    change 1 - min 1 (edgeBump e s r y / r) = 1
    have hb : edgeBump e s r y = 0 := by
      rcases y with _ | ⟨e', t⟩
      · rfl
      · dsimp only [edgeBump]
        split_ifs with he'
        · subst he'
          have hge : r ≤ dist t.val s.val := by
            by_contra hlt
            have hltδ : dist t s < δ := lt_of_lt_of_le (not_le.1 hlt) (min_le_left _ _)
            exact hδ_sub hltδ hyF
          exact max_eq_left (sub_nonpos.2 hge)
        · rfl
    rw [hb, zero_div, min_eq_right zero_le_one, sub_zero]

/-- `CompleteBernsteinSpace X` is completely regular whenever `X` is completely regular and T₁. -/
instance completelyRegularSpace [CompletelyRegularSpace X] [T1Space X] :
    CompletelyRegularSpace (CompleteBernsteinSpace X) :=
  ⟨fun z _ hF hzF ↦
    match z with
    | Sum.inl x => completelyRegular_vertex x hF hzF
    | Sum.inr (e, s) => completelyRegular_edgePt e s hF hzF⟩

/-! ### Countable metacompactness transfer -/

/-- `CompleteBernsteinSpace X` is countably metacompact whenever `X` is countably metacompact. -/
instance countablyMetacompactSpace [CountablyMetacompactSpace X] :
    CountablyMetacompactSpace (CompleteBernsteinSpace X) := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  let UX : Set (Set X) := (fun u ↦ vertex ⁻¹' u) '' U
  have hUX_count : UX.Countable := hUc.image _
  have hUX_open : ∀ u ∈ UX, IsOpen u := by
    rintro _ ⟨u, hu, rfl⟩
    exact (hUo u hu).1
  have hUX_cover : ⋃₀ UX = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU ▸ mem_univ (vertex x) : vertex x ∈ ⋃₀ U)
    exact mem_sUnion.2 ⟨vertex ⁻¹' u, ⟨u, hu, rfl⟩, hxu⟩
  obtain ⟨W, hWo, hWcov, hWpf, hWref⟩ :=
    CountablyMetacompactSpace.pointFinite_refinement UX hUX_count hUX_open hUX_cover
  have hu_of : ∀ w : W, ∃ u ∈ U, (w : Set X) ⊆ vertex ⁻¹' u := fun w ↦ by
    obtain ⟨v, ⟨u, hu, rfl⟩, hwv⟩ := hWref w w.property
    exact ⟨u, hu, hwv⟩
  choose uOf huOf_mem huOf_sub using hu_of
  have hthick : ∀ w : W, ∃ G : Set (CompleteBernsteinSpace X),
      IsOpen G ∧ G ⊆ uOf w ∧
      (∀ x, vertex x ∈ G ↔ x ∈ (w : Set X)) ∧
      (∀ e s, edgePt e s ∈ G → e.val.1 ∈ (w : Set X) ∨ e.val.2 ∈ (w : Set X)) := by
    intro w
    have hN_ex : ∀ x : X, ∃ N : Set X,
        x ∈ (w : Set X) → IsOpen N ∧ x ∈ N ∧ N ⊆ (w : Set X) ∧
          ∀ a ∈ N, ∀ b ∈ N, ∀ hab : a ≠ b, ∀ s : OpenB, edgePt ⟨(a, b), hab⟩ s ∈ uOf w := by
      intro x
      by_cases hx : x ∈ (w : Set X)
      · obtain ⟨V, hV, hxV, _, hedge⟩ :=
          (hUo (uOf w) (huOf_mem w)).2.2.2 x (huOf_sub w hx)
        exact ⟨V ∩ (w : Set X), fun _ ↦ ⟨hV.inter (hWo w w.property), ⟨hxV, hx⟩,
          inter_subset_right, fun a ha b hb hab s ↦ hedge a ha.1 b hb.1 hab s⟩⟩
      · exact ⟨∅, fun h ↦ (hx h).elim⟩
    choose N hN using hN_ex
    have hε_ex : ∀ a b : X, ∃ r : ℝ, 0 < r ∧
        (a ∈ (w : Set X) → ∀ hab : a ≠ b,
          (∀ s : OpenB, dist s.val p₀ < r → edgePt ⟨(a, b), hab⟩ s ∈ uOf w) ∧
          (∀ s : OpenB, dist s.val p₁ < r → edgePt ⟨(b, a), hab.symm⟩ s ∈ uOf w)) := by
      intro a b
      by_cases h : a ∈ (w : Set X) ∧ a ≠ b
      · obtain ⟨ha, hab⟩ := h
        obtain ⟨⟨δ₁, hδ₁, hout⟩, ⟨δ₂, hδ₂, hin⟩⟩ :=
          (hUo (uOf w) (huOf_mem w)).2.2.1 a (huOf_sub w ha) b hab
        exact ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun _ _ ↦
          ⟨fun s hs ↦ hout s (lt_of_lt_of_le hs (min_le_left _ _)),
           fun s hs ↦ hin s (lt_of_lt_of_le hs (min_le_right _ _))⟩⟩
      · exact ⟨1, one_pos, fun ha hab ↦ (h ⟨ha, hab⟩).elim⟩
    choose ε hε_pos hε_mem using hε_ex
    let G : Set (CompleteBernsteinSpace X) := halfEdgeNbhd (w : Set X) N ε
    refine ⟨G, isOpen_halfEdgeNbhd (hWo w w.property)
        (fun x hx ↦ (hN x hx).1) (fun x hx ↦ (hN x hx).2.1) (fun x hx ↦ (hN x hx).2.2.1)
        (fun a _ b _ ↦ hε_pos a b),
      ?_, fun _ ↦ Iff.rfl, fun e s hs ↦ ?_⟩
    · intro z hz
      rcases z with x | ⟨e, s⟩
      · exact huOf_sub w hz
      · rcases hz with ⟨x, hx, ha, hb⟩ | ⟨ha, hlt⟩ | ⟨hb, hlt⟩
        · exact (hN x hx).2.2.2 e.val.1 ha e.val.2 hb e.property s
        · exact (hε_mem e.val.1 e.val.2 ha e.property).1 s hlt
        · exact (hε_mem e.val.2 e.val.1 hb e.property.symm).2 s hlt
    · rcases hs with ⟨x, hx, ha, _⟩ | ⟨ha, _⟩ | ⟨hb, _⟩
      · exact Or.inl ((hN x hx).2.2.1 ha)
      · exact Or.inl ha
      · exact Or.inr hb
  choose G hG_open hG_sub hG_vert hG_edge using hthick
  have hedge_ref : ∀ e : Edge X, ∃ V : Set (Set OpenB),
      (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ s : OpenB, { v : V | s ∈ (v : Set OpenB) }.Finite) ∧
      (∀ v ∈ V, ∃ u ∈ U, edgePt e '' v ⊆ u) := by
    intro e
    let Ue : Set (Set OpenB) := (fun u ↦ edgePt e ⁻¹' u) '' U
    have hUe_open : ∀ v ∈ Ue, IsOpen v := by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).2.1 e
    have hUe_cov : ⋃₀ Ue = univ := by
      refine eq_univ_of_forall fun s ↦ ?_
      obtain ⟨u, hu, hsu⟩ := mem_sUnion.1 (hU ▸ mem_univ (edgePt e s) : edgePt e s ∈ ⋃₀ U)
      exact mem_sUnion.2 ⟨edgePt e ⁻¹' u, ⟨u, hu, rfl⟩, hsu⟩
    obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ :=
      MetacompactSpace.pointFinite_refinement Ue hUe_open hUe_cov
    refine ⟨V, hVo, hVcov, hVpf, fun v hv ↦ ?_⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVref v hv
    exact ⟨u, hu, image_subset_iff.2 hvu⟩
  choose Ve hVe_open hVe_cov hVe_pf hVe_ref using hedge_ref
  let V₁ : Set (Set (CompleteBernsteinSpace X)) := range G
  let V₂ : Set (Set (CompleteBernsteinSpace X)) :=
    ⋃ e : Edge X, (fun v : Set OpenB ↦ edgePt e '' v) '' Ve e
  refine ⟨V₁ ∪ V₂, ?_, ?_, ?_, ?_⟩
  · rintro v (⟨w, rfl⟩ | hv)
    · exact hG_open w
    · obtain ⟨e, v', hv', rfl⟩ := mem_iUnion.1 hv
      exact (isOpenEmbedding_edgePt e).isOpenMap v' (hVe_open e v' hv')
  · refine eq_univ_of_forall fun z ↦ ?_
    rcases z with x | ⟨e, s⟩
    · obtain ⟨w, hw, hxw⟩ := mem_sUnion.1 (hWcov ▸ mem_univ x : x ∈ ⋃₀ W)
      exact mem_sUnion.2 ⟨G ⟨w, hw⟩, Or.inl (mem_range_self _), (hG_vert ⟨w, hw⟩ x).2 hxw⟩
    · obtain ⟨v, hv, hsv⟩ := mem_sUnion.1 (hVe_cov e ▸ mem_univ s : s ∈ ⋃₀ Ve e)
      exact mem_sUnion.2 ⟨edgePt e '' v, Or.inr (mem_iUnion.2 ⟨e, v, hv, rfl⟩), ⟨s, hsv, rfl⟩⟩
  · intro z
    have hV₁_fin : { v ∈ V₁ | z ∈ v }.Finite := by
      have hW_fin : { w : W | z ∈ G w }.Finite := by
        rcases z with x | ⟨e, s⟩
        · convert hWpf x using 1
          ext w
          exact hG_vert w x
        · exact ((hWpf e.val.1).union (hWpf e.val.2)).subset fun w hw ↦ hG_edge w e s hw
      refine (hW_fin.image G).subset ?_
      rintro v ⟨⟨w, rfl⟩, hzv⟩
      exact ⟨w, hzv, rfl⟩
    have hV₂_fin : { v ∈ V₂ | z ∈ v }.Finite := by
      rcases z with x | ⟨e, s⟩
      · change { v ∈ V₂ | vertex x ∈ v }.Finite
        have hempty : { v ∈ V₂ | vertex x ∈ v } = ∅ := by
          ext v
          simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
          intro hv hxv
          obtain ⟨e, v', _, rfl⟩ := mem_iUnion.1 hv
          rcases hxv with ⟨s, _, hs⟩
          exact vertex_ne_edgePt x e s hs.symm
        rw [hempty]
        exact finite_empty
      · change { v ∈ V₂ | edgePt e s ∈ v }.Finite
        refine ((hVe_pf e s).image (fun v : Ve e ↦ edgePt e '' (v : Set OpenB))).subset ?_
        rintro v ⟨hv, hzv⟩
        obtain ⟨e', v', hv', rfl⟩ := mem_iUnion.1 hv
        obtain ⟨s', hs', heq⟩ := hzv
        obtain ⟨rfl, rfl⟩ := edgePt_eq_iff.1 heq
        exact ⟨⟨v', hv'⟩, hs', rfl⟩
    have hsub : { v : ↥(V₁ ∪ V₂) | z ∈ (v : Set (CompleteBernsteinSpace X)) } ⊆
        Subtype.val ⁻¹' ({ v ∈ V₁ | z ∈ v } ∪ { v ∈ V₂ | z ∈ v }) := by
      rintro ⟨v, hv | hv⟩ hzv
      · exact Or.inl ⟨hv, hzv⟩
      · exact Or.inr ⟨hv, hzv⟩
    exact ((hV₁_fin.union hV₂_fin).preimage Subtype.val_injective.injOn).subset hsub
  · rintro v (⟨w, rfl⟩ | hv)
    · exact ⟨uOf w, huOf_mem w, hG_sub w⟩
    · obtain ⟨e, v', hv', rfl⟩ := mem_iUnion.1 hv
      exact hVe_ref e v' hv'

/-! ### Subspace and closed-hereditary negative transfers -/

/-- If `X` is not Urysohn (T₂½), neither is `CompleteBernsteinSpace X`. -/
theorem not_t25Space_of_not (h : ¬T25Space X) : ¬T25Space (CompleteBernsteinSpace X) := fun _ ↦
  h (t25Space_of_exists_nhds_disjoint_closure fun x y hxy ↦ by
    obtain ⟨U, hU, V, hV, hUV⟩ := exists_nhds_disjoint_closure (vertex_injective.ne hxy)
    refine ⟨vertex ⁻¹' U, continuous_vertex.continuousAt.preimage_mem_nhds hU,
      vertex ⁻¹' V, continuous_vertex.continuousAt.preimage_mem_nhds hV, ?_⟩
    exact (hUV.preimage vertex).mono (continuous_vertex.closure_preimage_subset U)
      (continuous_vertex.closure_preimage_subset V))

/-- If `X` is not functionally Hausdorff, neither is `CompleteBernsteinSpace X`. -/
theorem not_functionallyHausdorffSpace_of_not (h : ¬FunctionallyHausdorffSpace X) :
    ¬FunctionallyHausdorffSpace (CompleteBernsteinSpace X) := fun _ ↦
  h (FunctionallyHausdorffSpace.of_injective_continuous vertex_injective continuous_vertex)

/-- If `X` is not regular, neither is `CompleteBernsteinSpace X`. -/
theorem not_regularSpace_of_not (h : ¬RegularSpace X) :
    ¬RegularSpace (CompleteBernsteinSpace X) := fun _ ↦
  h isClosedEmbedding_vertex.isInducing.regularSpace

/-- If `X` is not completely regular, neither is `CompleteBernsteinSpace X`. -/
theorem not_completelyRegularSpace_of_not (h : ¬CompletelyRegularSpace X) :
    ¬CompletelyRegularSpace (CompleteBernsteinSpace X) := fun _ ↦
  h isClosedEmbedding_vertex.isInducing.completelyRegularSpace

/-- If `X` is not countably metacompact, neither is `CompleteBernsteinSpace X`. -/
theorem not_countablyMetacompactSpace_of_not (h : ¬CountablyMetacompactSpace X) :
    ¬CountablyMetacompactSpace (CompleteBernsteinSpace X) := fun _ ↦
  h isClosedEmbedding_vertex.countablyMetacompactSpace

/-- If `X` is not completely normal, neither is `CompleteBernsteinSpace X`. -/
theorem not_completelyNormalSpace_of_not (h : ¬CompletelyNormalSpace X) :
    ¬CompletelyNormalSpace (CompleteBernsteinSpace X) := fun _ ↦
  h isClosedEmbedding_vertex.isInducing.completelyNormalSpace

/-- If `X` is not perfectly normal, neither is `CompleteBernsteinSpace X`. -/
theorem not_perfectlyNormalSpace_of_not (h : ¬PerfectlyNormalSpace X) :
    ¬PerfectlyNormalSpace (CompleteBernsteinSpace X) := fun _ ↦
  h isClosedEmbedding_vertex.isInducing.perfectlyNormalSpace

end CompleteBernsteinSpace

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.CountableBaireCoherence
section _Consolidated_009

/-!
# Hausdorff separation in countable coherent Baire spaces with compact open bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableCoherentCore

variable {X : Type*} [TopologicalSpace X] [T1Space X] [Countable X] [BaireSpace X]

private theorem isolated {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ x ∈ U, IsOpen ({x} : Set X) := by
  let I := {x : X // ¬IsOpen ({x} : Set X)}
  have hd (i : I) : Dense ({i.val}ᶜ : Set X) := by
    apply dense_iff_inter_open.mpr
    intro V hv hn
    by_contra h
    have he : V ⊆ {i.val} := by
      intro y hy
      by_contra hh
      exact h ⟨y, hy, hh⟩
    obtain ⟨y, hy⟩ := hn
    exact i.property (Subset.antisymm he (singleton_subset_iff.mpr
      ((show y = i.val from he hy) ▸ hy)) ▸ hv)
  obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp
    (dense_iInter_of_isOpen (fun i : I ↦ isOpen_compl_singleton) hd) U ho hn
  exact ⟨x, hx, by_contra fun h ↦ mem_iInter.mp hx' (⟨x, h⟩ : I) rfl⟩

/-- Countable coherent Baire T₁ spaces with a compact open basis are Hausdorff. -/
theorem t2Space_of_baire [CoherentSpace X] [PrespectralSpace X] : T2Space X := by
  constructor
  intro x y hxy
  by_contra h
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have aux (n : ℕ) : ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧
      IsCompact (U ∩ V) ∧ e n ∉ U ∩ V := by
    have step (a b : X) (h : a ≠ b) : ∃ K : Set X, IsOpen K ∧ a ∈ K ∧ IsCompact K ∧ b ∉ K := by
      obtain ⟨K, ⟨ho, hk⟩, ha, hs⟩ :=
        PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
          (show a ∈ ({b}ᶜ : Set X) from h) isOpen_compl_singleton
      exact ⟨K, ho, ha, hk, fun hb ↦ hs hb rfl⟩
    by_cases hn : x = e n
    · obtain ⟨K, ho, hy, hk, hn⟩ := step y (e n) (hn ▸ hxy.symm)
      exact ⟨univ, K, isOpen_univ, ho, trivial, hy, by simpa, fun h ↦ hn h.2⟩
    obtain ⟨K, ho, hx, hk, hn⟩ := step x (e n) hn
    exact ⟨K, univ, ho, isOpen_univ, hx, trivial, by simpa, fun h ↦ hn h.1⟩
  choose U V hu hv hx hy hc hn using aux
  have step (n : ℕ) : ∃ z, (∀ i ≤ n, z ∈ U i ∩ V i) ∧ IsOpen ({z} : Set X) := by
    let A := ⋂ i ∈ Finset.range (n+1), U i
    let B := ⋂ i ∈ Finset.range (n+1), V i
    have ha : IsOpen A := isOpen_biInter_finset fun i _ ↦ hu i
    have hb : IsOpen B := isOpen_biInter_finset fun i _ ↦ hv i
    have hab : (A ∩ B).Nonempty := by
      by_contra hm
      exact h ⟨A, B, ha, hb, mem_iInter₂.mpr fun i _ ↦ hx i, mem_iInter₂.mpr fun i _ ↦ hy i,
        disjoint_left.mpr fun z hz hz' ↦ hm ⟨z, hz, hz'⟩⟩
    obtain ⟨z, ⟨hz, hz'⟩, ho⟩ := isolated (ha.inter hb) hab
    exact ⟨z, fun i hi ↦ ⟨mem_iInter₂.mp hz i (Finset.mem_range.mpr (by omega)),
      mem_iInter₂.mp hz' i (Finset.mem_range.mpr (by omega))⟩, ho⟩
  choose s hs ho using step
  obtain ⟨φ, hφ, ht⟩ := exists_subsequence_converging_at_cluster_points s
  let t := s ∘ φ
  have hev (i : ℕ) : ∀ᶠ n in atTop, t n ∈ U i ∩ V i :=
    (hφ.eventually (eventually_ge_atTop i)).mono fun n h ↦ hs (φ n) i h
  obtain ⟨z, _, hz⟩ := (hc 0).exists_mapClusterPt_of_frequently (hev 0).frequently
  obtain ⟨i, rfl⟩ := he z
  have sat (A : Set X) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  have hK := CoherentSpace.isCompact_inter _ _ (hc i) (sat _)
    (ht _ hz).isCompact_insert_range (sat _)
  obtain ⟨w, hw, hw'⟩ := hK.exists_mapClusterPt_of_frequently
    ((hev i).mono fun n h ↦ ⟨h, Or.inr (mem_range_self n)⟩).frequently
  rcases hw.2 with rfl | ⟨n, rfl⟩
  · exact hn i hw.1
  obtain ⟨j, hj⟩ := he (t n)
  have heq := (ht _ hw').eventually ((ho (φ n)).mem_nhds (mem_singleton (t n)))
  obtain ⟨m, hm, hm'⟩ := (heq.and (hev j)).exists
  exact hn j (hj.symm ▸ (show t m = t n from hm) ▸ hm')

end TopologyByExample.CountableCoherentCore

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CountableComplementExtensionBiconnected
section _Consolidated_010

/-!
# Connected rays in the countable complement extension of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CountableComplementExtension

/-- A continuous injective real function induces a continuous self-map of the countable
complement extension. -/
theorem continuous_lift_of_injective {f : ℝ → ℝ} (hf : Continuous f) (hi : Function.Injective f) :
    Continuous (fun x : CountableComplementExtension ↦ toReal.symm (f (toReal x))) := by
  apply continuous_def.mpr
  intro U hU
  obtain ⟨V, hV, C, hC, rfl⟩ := isOpen_iff.mp hU
  simpa only [preimage_sdiff, preimage_preimage, Function.comp_def, Equiv.apply_symm_apply] using
    isOpen_preimage_diff (hV.preimage hf) (hC.preimage hi)

/-- The positive and negative real rays contain disjoint nondegenerate connected subsets. -/
theorem not_biconnected : ¬ BiconnectedSpace CountableComplementExtension := by
  let f (x : CountableComplementExtension) := toReal.symm (Real.exp (toReal x))
  let g (x : CountableComplementExtension) := toReal.symm (-Real.exp (toReal x))
  have hf : Continuous f := continuous_lift_of_injective Real.continuous_exp Real.exp_injective
  have hg : Continuous g := continuous_lift_of_injective Real.continuous_exp.neg
    (neg_injective.comp Real.exp_injective)
  have hfi : Function.Injective f := toReal.symm.injective.comp (Real.exp_injective.comp
    toReal.injective)
  have hgi : Function.Injective g := toReal.symm.injective.comp (neg_injective.comp
    (Real.exp_injective.comp toReal.injective))
  let : PreconnectedSpace CountableComplementExtension := preconnectedSpace
  have hd : Disjoint (range f) (range g) := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, h⟩
    have he := toReal.symm.injective h
    change -Real.exp (toReal y) = Real.exp (toReal x) at he
    linarith [Real.exp_pos (toReal x), Real.exp_pos (toReal y)]
  intro _
  obtain ⟨x, y, hxy⟩ : ∃ x y : CountableComplementExtension, x ≠ y :=
    ⟨toReal.symm 0, toReal.symm 1, toReal.symm.injective.ne zero_ne_one⟩
  rcases BiconnectedSpace.subsingleton_or_subsingleton (isPreconnected_range hf)
      (isPreconnected_range hg) hd with h | h
  · exact hxy (hfi (h (mem_range_self x) (mem_range_self y)))
  · exact hxy (hgi (h (mem_range_self x) (mem_range_self y)))

end TopologyByExample.CountableComplementExtension

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.IrrationalSlopeBiconnected
section _Consolidated_011

/-!
# Connected sets confined to disjoint intervals of the irrational-slope axis

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.IrrationalSlope

/-- Points whose two projections lie strictly between fixed endpoints. -/
def overInterval (a b : ℝ) : Set IrrationalSlope := {p | a < p.proj false ∧ p.proj true < b}

/-- Confining both projections to the open interval defines an open subset. -/
theorem isOpen_overInterval (a b : ℝ) : IsOpen (overInterval a b) := by
  intro p hp
  let r := min (p.proj false - a) (b - p.proj true)
  have hr : 0 < r := lt_min (sub_pos.mpr hp.1) (sub_pos.mpr hp.2)
  refine ⟨r, hr, ?_⟩
  rintro q (rfl | ⟨hy, i, hi⟩)
  · exact hp
  have hL : p.proj false ≤ p.proj i := by cases i <;> simp [p.proj_false_le_proj_true]
  have hR : p.proj i ≤ p.proj true := by cases i <;> simp [p.proj_false_le_proj_true]
  obtain ⟨hl, hu⟩ := abs_lt.mp hi
  change a < q.proj false ∧ q.proj true < b
  rw [proj_of_y_eq_zero hy, proj_of_y_eq_zero hy]
  constructor <;> linarith [min_le_left (p.proj false - a) (b - p.proj true),
    min_le_right (p.proj false - a) (b - p.proj true)]

/-- The points whose two projections belong to a given open interval form a connected set. -/
theorem isPreconnected_overInterval (a b : ℝ) : IsPreconnected (overInterval a b) := by
  apply isPreconnected_iff_preconnectedSpace.mpr
  apply preconnectedSpace_of_closure_inter_closure
  intro U V hU hV hUn hVn
  let s := overInterval a b
  have ho := (isOpen_overInterval a b).isOpenEmbedding_subtypeVal.isOpenMap
  obtain ⟨p, hp⟩ := hUn
  obtain ⟨p', hp'⟩ := hVn
  obtain ⟨ε, hε, heU⟩ := ho _ hU p.val (mem_image_of_mem _ hp)
  obtain ⟨δ, hδ, hdV⟩ := ho _ hV p'.val (mem_image_of_mem _ hp')
  let α := p.val.proj false
  let β := p'.val.proj false
  have haα : a < α := p.property.1
  have hbα : α < b := p.val.proj_false_le_proj_true.trans_lt p.property.2
  have haβ : a < β := p'.property.1
  have hbβ : β < b := p'.val.proj_false_le_proj_true.trans_lt p'.property.2
  let r := min (min ε δ) (min (min α β - a) (b - max α β))
  have hr : 0 < r := lt_min (lt_min hε hδ)
    (lt_min (sub_pos.mpr (lt_min haα haβ)) (sub_pos.mpr (max_lt hbα hbβ)))
  obtain ⟨q, hq₀, hq₁⟩ := exists_proj_near (min_le_max (a := α) (b := β)) hr
  have hqs : q ∈ s := by
    obtain ⟨hl, _⟩ := abs_lt.mp hq₀
    obtain ⟨_, hu⟩ := abs_lt.mp hq₁
    constructor
    · linarith [(min_le_right _ _ : r ≤ _).trans (min_le_left _ _)]
    · linarith [(min_le_right _ _ : r ≤ _).trans (min_le_right _ _)]
  refine ⟨⟨q, hqs⟩, ?_⟩
  have hru : r ≤ ε := (min_le_left _ _).trans (min_le_left _ _)
  have hrv : r ≤ δ := (min_le_left _ _).trans (min_le_right _ _)
  rw [mem_inter_iff, closure_subtype, closure_subtype]
  rcases le_total α β with h | h
  · rw [min_eq_left h] at hq₀
    rw [max_eq_right h] at hq₁
    exact ⟨closure_mono heU (mem_closure_nhd (hq₀.trans_le hru)),
      closure_mono hdV (mem_closure_nhd (hq₁.trans_le hrv))⟩
  · rw [min_eq_right h] at hq₀
    rw [max_eq_left h] at hq₁
    exact ⟨closure_mono heU (mem_closure_nhd (hq₁.trans_le hru)),
      closure_mono hdV (mem_closure_nhd (hq₀.trans_le hrv))⟩

/-- The regions over two disjoint intervals obstruct biconnectedness. -/
theorem not_biconnected : ¬ BiconnectedSpace IrrationalSlope := by
  intro _
  have hd : Disjoint (overInterval 0 3) (overInterval 3 6) := by
    apply Set.disjoint_left.mpr
    intro p h₁ h₂
    exact (p.proj_false_le_proj_true.trans_lt h₁.2).not_gt h₂.1
  have hsub := BiconnectedSpace.subsingleton_or_subsingleton
    (isPreconnected_overInterval 0 3) (isPreconnected_overInterval 3 6) hd
  have haxis {a b : ℝ} {q : ℚ} (h₁ : a < q) (h₂ : (q : ℝ) < b) :
      mk q 0 le_rfl ∈ overInterval a b := by
    change a < (mk q 0 le_rfl).proj false ∧ (mk q 0 le_rfl).proj true < b
    simpa [proj] using And.intro h₁ h₂
  rcases hsub with h | h
  · have he := congrArg x (h (haxis (q := 1) (by norm_num) (by norm_num))
      (haxis (q := 2) (by norm_num) (by norm_num)))
    norm_num at he
  · have he := congrArg x (h (haxis (q := 4) (by norm_num) (by norm_num))
      (haxis (q := 5) (by norm_num) (by norm_num)))
    norm_num at he

end TopologyByExample.IrrationalSlope

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.PolishCutCover
section _Consolidated_012

/-!
# A countable path cover of local cut points

In each member of a countable basis, choose a path for every pair of points
of a fixed countable dense set that can be joined there. Every local cut point
lies on one of these paths.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private theorem meets_side [T1Space X] {V W A B : Set X} {x : X}
    (hv : IsPreconnected V) (hx : x ∈ V) (hw : IsOpen W) (hxw : x ∈ W)
    (ha : IsOpen A) (hb : IsOpen B) (hcov : V \ {x} ⊆ A ∪ B)
    (hne : ((V \ {x}) ∩ A).Nonempty) (hdis : ¬ ((V \ {x}) ∩ (A ∩ B)).Nonempty) :
    ((W \ {x}) ∩ A).Nonempty := by
  obtain ⟨a, ⟨hav, hax⟩, haa⟩ := hne
  have hsub : V ⊆ (A \ {x}) ∪ (B ∪ W) := by
    intro z hz
    by_cases he : z = x
    · exact Or.inr (Or.inr (he.symm ▸ hxw))
    rcases hcov ⟨hz, he⟩ with h | h
    · exact Or.inl ⟨h, he⟩
    · exact Or.inr (Or.inl h)
  obtain ⟨z, hzv, ⟨hza, hzx⟩, hz⟩ := hv _ _ (ha.sdiff isClosed_singleton) (hb.union hw)
    hsub ⟨a, hav, haa, hax⟩ ⟨x, hx, Or.inr hxw⟩
  rcases hz with hzb | hzw
  · exact (hdis ⟨z, ⟨hzv, hzx⟩, hza, hzb⟩).elim
  · exact ⟨z, ⟨hzw, hzx⟩, hza⟩

/-- A locally connected Polish space in which every point disconnects some
connected open neighbourhood is σ-compact. -/
theorem sigmaCompact_of_locallyConnected_localCut [IsCompletelyMetrizableSpace X]
    [SeparableSpace X] [LocallyConnectedSpace X]
    (hcut : ∀ x : X, ∃ V : Set X, IsOpen V ∧ IsPreconnected V ∧ x ∈ V ∧
      ¬ IsPreconnected (V \ {x})) : SigmaCompactSpace X := by
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense X
  let := upgradeIsCompletelyMetrizable X
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  obtain ⟨B, hb, _, hbase⟩ := exists_countable_basis X
  have := hd.to_subtype
  have := hb.to_subtype
  let I := {i : B × D × D // JoinedIn i.1.val i.2.1.val i.2.2.val}
  let K (i : I) : Set X := range i.property.somePath
  have hcomp := isSigmaCompact_iUnion_of_isCompact K
    (fun i ↦ isCompact_range i.property.somePath.continuous)
  suffices hcover : (⋃ i, K i) = univ by
    exact isSigmaCompact_univ_iff.mp (hcover ▸ hcomp)
  apply eq_univ_of_forall
  intro x
  obtain ⟨V, hv, hconn, hx, hnot⟩ := hcut x
  unfold IsPreconnected at hnot
  push Not at hnot
  obtain ⟨A, C, ha, hc, hcov, hna, hnc, hdis⟩ := hnot
  rw [← not_nonempty_iff_eq_empty] at hdis
  obtain ⟨U, hu, hxu, huv⟩ := hbase.exists_subset_of_mem_open hx hv
  have hw := (hbase.isOpen hu).pathComponentIn x
  have hxw := mem_pathComponentIn_self hxu
  have hw' := hw.sdiff (isClosed_singleton (x := x))
  obtain ⟨a, had, ⟨haw, _⟩, haa⟩ := hdense.exists_mem_open (hw'.inter ha)
    (meets_side hconn hx hw hxw ha hc hcov hna hdis)
  obtain ⟨c, hcd, ⟨hcw, _⟩, hcc⟩ := hdense.exists_mem_open (hw'.inter hc)
    (meets_side hconn hx hw hxw hc ha (by rwa [union_comm]) hnc
      (by rwa [inter_comm C A]))
  have hj : JoinedIn U a c := (show JoinedIn U x a from haw).symm.trans hcw
  let i : I := ⟨(⟨U, hu⟩, ⟨a, had⟩, ⟨c, hcd⟩), hj⟩
  refine mem_iUnion.mpr ⟨i, ?_⟩
  change x ∈ range hj.somePath
  by_contra hmiss
  have hsub : range hj.somePath ⊆ V \ {x} := by
    rintro _ ⟨t, rfl⟩
    exact ⟨huv (hj.somePath_mem t), fun e ↦ hmiss ⟨t, e⟩⟩
  obtain ⟨z, hz, hzac⟩ := isPreconnected_range hj.somePath.continuous A C ha hc
    (hsub.trans hcov) ⟨a, ⟨0, hj.somePath.source⟩, haa⟩ ⟨c, ⟨1, hj.somePath.target⟩, hcc⟩
  exact hdis ⟨z, hsub hz, hzac⟩

end TopologyByExample.PolishSpaces

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PolishSmallContinuum
section _Consolidated_013

/-!
# Small connected sets through points of continua

Boundary bumping gives a nondegenerate connected set through each point of a
nondegenerate continuum inside any prescribed neighbourhood of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.PolishSpaces

/-- Every neighbourhood of a point on a nondegenerate compact connected set
contains a nondegenerate connected set through that point. -/
theorem exists_small_preconnected {X : Type*} [TopologicalSpace X] [T2Space X]
    {K U : Set X} {x : X} (hK : IsCompact K) (hc : IsConnected K) (hn : ¬ K.Subsingleton)
    (hx : x ∈ K) (hU : U ∈ 𝓝 x) :
    ∃ S ⊆ U, x ∈ S ∧ IsPreconnected S ∧ ¬ S.Subsingleton := by
  by_cases h : K ⊆ interior U
  · exact ⟨K, h.trans interior_subset, hx, hc.isPreconnected, hn⟩
  obtain ⟨z, hzK, hzU⟩ := not_subset.mp h
  have hd : Disjoint (K \ interior U) {x} :=
    disjoint_singleton_right.mpr fun hx' ↦ hx'.2 (mem_interior_iff_mem_nhds.mpr hU)
  obtain ⟨V, W, hV, hW, hKV, hxW, hVW⟩ := SeparatedNhds.of_isCompact_isCompact
    (hK.diff isOpen_interior) isCompact_singleton hd
  have hx' : x ∈ K \ V := ⟨hx, hVW.notMem_of_mem_right (hxW rfl)⟩
  obtain ⟨y, hy, hyV⟩ := connectedComponentIn_diff_inter_closure_nonempty hc.isPreconnected
    hK hV ⟨z, hzK, hKV ⟨hzK, hzU⟩⟩ hx'
  refine ⟨connectedComponentIn (K \ V) x, (connectedComponentIn_subset _ _).trans ?_,
    mem_connectedComponentIn hx', isPreconnected_connectedComponentIn, fun hs ↦ ?_⟩
  · exact fun a ha ↦ interior_subset (by_contra fun haU ↦ ha.2 (hKV ⟨ha.1, haU⟩))
  · exact (hVW.closure_left hW).notMem_of_mem_left hyV
      (hs (mem_connectedComponentIn hx') hy ▸ hxW rfl)

end TopologyByExample.PolishSpaces

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.PolishHomogeneousDispersion
section _Consolidated_014

/-!
# Local connectedness from a countable dispersion set

In a homogeneous space containing a nondegenerate continuum, each point belongs to
a nondegenerate connected subset of every neighbourhood. A countable dispersion
set and a countable basis therefore give a countable network of connected sets.
The Baire property gives a point with a basis of connected neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

/-- A homogeneous second-countable regular Hausdorff Baire space with a countable
dispersion set is locally connected if it contains a nondegenerate continuum. -/
theorem locallyConnected_of_homogeneous_cds_not_punctiform {X : Type*} [TopologicalSpace X]
    [T2Space X] [RegularSpace X] [SecondCountableTopology X] [BaireSpace X]
    [HomogeneousSpace X] [HasCountableDispersionSet X] (hn : ¬ PunctiformSpace X) :
    LocallyConnectedSpace X := by
  obtain ⟨K, hk, hc, hne⟩ : ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ ¬ K.Subsingleton := by
    by_contra! h
    exact hn ⟨h⟩
  obtain ⟨a, ha, b, hb, hab⟩ := not_subsingleton_iff.mp hne
  have : Nonempty X := ⟨a⟩
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨B, hB, _, hbase⟩ := exists_countable_basis X
  have := hd.to_subtype
  have := hB.to_subtype
  let F (i : B × D) := closure (connectedComponentIn i.1.val i.2.val)
  have hdense : Dense (⋂ i, (frontier (F i))ᶜ) := by
    refine dense_iInter_of_isOpen (fun _ ↦ isClosed_frontier.isOpen_compl) fun i ↦ ?_
    rw [← interior_eq_empty_iff_dense_compl]
    exact interior_frontier isClosed_closure
  obtain ⟨x, hx⟩ := hdense.nonempty
  obtain ⟨e, he⟩ := HomogeneousSpace.out a x
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro y U hU
  obtain ⟨f, hf⟩ := HomogeneousSpace.out x y
  obtain ⟨V, hv, hxv, hsub⟩ := hbase.exists_closure_subset
    (show f ⁻¹' U ∈ 𝓝 x from f.continuous.continuousAt.preimage_mem_nhds (hf.symm ▸ hU))
  obtain ⟨S, hsv, hxs, hs, hsn⟩ := exists_small_preconnected (hk.image e.continuous)
    (IsConnected.image ⟨⟨a, ha⟩, hc⟩ e e.continuous.continuousOn)
    (fun h ↦ hab (e.injective (h (mem_image_of_mem e ha) (mem_image_of_mem e hb))))
    (show x ∈ e '' K from ⟨a, ha, he⟩) ((hbase.isOpen hv).mem_nhds hxv)
  obtain ⟨d, hds, hdd⟩ : (S ∩ D).Nonempty := by
    by_contra h
    exact hsn (ht S (fun z hz hz' ↦ h ⟨z, hz, hz'⟩) hs)
  let i : B × D := (⟨V, hv⟩, ⟨d, hdd⟩)
  have hxi : x ∈ F i := subset_closure (hs.subset_connectedComponentIn hds hsv hxs)
  have hmem : x ∈ interior (F i) := by
    by_contra h
    exact mem_iInter.mp hx i ⟨subset_closure hxi, h⟩
  refine ⟨f '' F i, ?_, isPreconnected_connectedComponentIn.closure.image f
    f.continuous.continuousOn, image_subset_iff.mpr ?_⟩
  · rw [← hf]
    exact f.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hmem)
  · exact (closure_mono (connectedComponentIn_subset V d)).trans hsub

end TopologyByExample.PolishSpaces

end

end _Consolidated_014
