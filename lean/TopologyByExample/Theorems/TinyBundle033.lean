/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Spaces.NovakInvolution
public import TopologyByExample.Spaces.SparseTwin028
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle003
public import TopologyByExample.Theorems.TinyBundle020
public import TopologyByExample.Theorems.TinyBundle022
public import TopologyByExample.Theorems.TinyBundle023

/-!
# `TopologyByExample.Theorems.TinyBundle033`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.HalfDiscArcs
section _Consolidated_001

/-!
# Local arcs in the half-disc topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.HalfDisc

/-- Each open half-disc is arc connected. -/
theorem injectivelyPathConnectedSpace_disc (x : ℝ) {r : ℝ}
    (hr : 0 < r) : InjectivelyPathConnectedSpace (disc x r) := by
  have he : disc x r = ofPlane '' planeDisc x r := by
    ext p
    exact ⟨fun hp ↦ ⟨p.toPlane, hp, ofPlane_toPlane p⟩,
      by rintro ⟨q, hq, rfl⟩; exact (ofPlane_mem_disc_iff hq.2.le).mpr hq⟩
  rw [he]
  apply injectivelyPathConnectedSpace_image_of_continuousOn
    (continuousOn_ofPlane (V := planeDisc x r) (fun q hq ↦ hq.2))
  · intro z hz w hw h
    simpa only [toPlane_ofPlane hz.2.le, toPlane_ofPlane hw.2.le] using congrArg toPlane h
  · exact injectivelyPathConnectedSpace_of_starConvex (starConvex_planeDisc x hr)

/-- The open half-disc with its centre adjoined is arc connected. -/
theorem injectivelyPathConnectedSpace_insert_disc (x : ℝ) {r : ℝ} (hr : 0 < r) :
    InjectivelyPathConnectedSpace (insert (axisPt x) (disc x r) : Set HalfDisc) := by
  let S : Set HalfDisc := insert (axisPt x) (disc x r)
  have hc : ofPlane (x, r / 2) ∈ disc x r := ofPlane_mem_disc (half_pos hr) (by linarith)
  let c : S := ⟨_, mem_insert_of_mem _ hc⟩
  have hub (y : S) : ArcJoined y c := by
    rcases y.property with hy | hy
    · let f (t : unitInterval) := ofPlane (x, r / 2 * t)
      have hf : Continuous f := (continuous_ofPlane_vertical x).comp (by fun_prop)
      have hm (t : unitInterval) : f t ∈ S := by
        rcases (unitInterval.nonneg t).eq_or_lt with ht | ht
        · left
          simp only [f, ← ht, mul_zero, axisPt]
        · right
          exact ofPlane_mem_disc (by positivity) (by nlinarith [unitInterval.le_one t])
      let γ : Path y c :=
        { toFun := fun t ↦ ⟨f t, hm t⟩
          continuous_toFun := hf.subtype_mk _
          source' := Subtype.ext (by simpa [f, axisPt] using hy.symm)
          target' := Subtype.ext (by simp [f, c]) }
      intro _
      refine ⟨γ, fun s t h ↦ Subtype.ext ?_⟩
      have he := congrArg (fun w : S ↦ w.val.toPlane.2) h
      change (ofPlane (x, r / 2 * (s : ℝ))).toPlane.2 =
        (ofPlane (x, r / 2 * (t : ℝ))).toPlane.2 at he
      rw [toPlane_ofPlane (mul_nonneg (half_pos hr).le s.property.1),
        toPlane_ofPlane (mul_nonneg (half_pos hr).le t.property.1)] at he
      exact mul_left_cancel₀ (half_pos hr).ne' he
    · have harc : ArcJoined (⟨y.val, hy⟩ : disc x r) ⟨_, hc⟩ :=
        (injectivelyPathConnectedSpace_disc x hr).exists_injective_path _ _
      exact harc.map (f := Set.inclusion (subset_insert (axisPt x) (disc x r)))
        (by fun_prop) (Set.inclusion_injective _)
  exact ⟨fun y z ↦ (hub y).trans (hub z).symm⟩

/-- The half-disc topology is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace HalfDisc := by
  refine ⟨fun p U hU hp ↦ ?_⟩
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨r, hr, hrs⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hp)
    exact ⟨_, isOpen_insert_disc x hr, mem_insert _ _, hrs,
        injectivelyPathConnectedSpace_insert_disc x hr⟩
  · let : LocallyInjectivelyPathConnectedSpace (ℝ × ℝ)
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
    let : LocallyInjectivelyPathConnectedSpace {q : ℝ × ℝ // 0 < q.2} :=
      locallyInjectivelyPathConnectedSpace_open (isOpen_lt continuous_const continuous_snd)
    let q : {q : ℝ × ℝ // 0 < q.2} := ⟨p.toPlane, p.snd_nonneg.lt_of_ne (Ne.symm h)⟩
    have he : ofUpper q = p := ofPlane_toPlane p
    exact he ▸ LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_ofUpper q hU
        (he ▸ hp)

end TopologyByExample.HalfDisc
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.NovakDisjointSupports
section _Consolidated_002

/-!
# `TopologyByExample.Theorems.NovakDisjointSupports`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.NovakUltrafilterEmbedding
section _Consolidated_001

/-!
# Extending a sequence of ultrafilters

Disjoint supports make the extension injective, a step toward finding a copy
of beta N in each infinite closed subset of beta N.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.NovakUltrafilterEmbedding

universe u
variable {α β : Type u}

/-- Extend a family of ultrafilters by taking ultrafilter limits. -/
def extension (p : α → Ultrafilter β) (u : Ultrafilter α) : Ultrafilter β := u >>= p

/-- Membership in the extension is decided by membership along the family. -/
theorem mem_extension (p : α → Ultrafilter β) (u : Ultrafilter α) (s : Set β) :
    s ∈ extension p u ↔ {a | s ∈ p a} ∈ u := Iff.rfl

/-- The extension is continuous. -/
theorem continuous_extension (p : α → Ultrafilter β) : Continuous (extension p) := by
  apply ultrafilterBasis_is_basis.continuous_iff.mpr
  rintro _ ⟨s, rfl⟩
  exact ultrafilter_isOpen_basic {a | s ∈ p a}

/-- The extension agrees with the original family on principal ultrafilters. -/
theorem extension_pure (p : α → Ultrafilter β) (a : α) : extension p (pure a) = p a :=
  pure_bind a p

/-- Disjoint supports let a union encode an arbitrary set of indices. -/
theorem union_mem_iff (p : α → Ultrafilter β) (A : α → Set β)
    (hA : Pairwise (fun a b ↦ Disjoint (A a) (A b))) (hp : ∀ a, A a ∈ p a) (s : Set α) (a : α) :
    (⋃ b ∈ s, A b) ∈ p a ↔ a ∈ s := by
  classical
  constructor
  · intro hu
    by_contra ha
    have hd : Disjoint (A a) (⋃ b ∈ s, A b) := by
      simp only [disjoint_iUnion_right]
      intro b hb
      exact hA (fun he ↦ ha (he ▸ hb))
    have he := inter_mem (hp a) hu
    rw [hd.eq_bot] at he
    exact (empty_notMem (p a).toFilter) he
  · intro ha
    exact mem_of_superset (hp a) (subset_iUnion₂_of_subset a ha subset_rfl)

/-- A family with pairwise disjoint supports extends injectively. -/
theorem extension_injective (p : α → Ultrafilter β) (A : α → Set β)
    (hA : Pairwise (fun a b ↦ Disjoint (A a) (A b))) (hp : ∀ a, A a ∈ p a) :
    Function.Injective (extension p) := by
  intro u v huv
  ext s
  have hm (w : Ultrafilter α) : (⋃ b ∈ s, A b) ∈ extension p w ↔ s ∈ w := by
    rw [mem_extension]
    have he : {a | (⋃ b ∈ s, A b) ∈ p a} = s := by
      ext a
      exact union_mem_iff p A hA hp s a
    rw [he]
  exact (hm u).symm.trans ((congrArg (fun w ↦ (⋃ b ∈ s, A b) ∈ w) huv).to_iff.trans (hm v))

/-- If the original family lies in a closed set, so does its extension. -/
theorem extension_mem (p : α → Ultrafilter β) {S : Set (Ultrafilter β)}
    (hS : IsClosed S) (hp : ∀ a, p a ∈ S) (u : Ultrafilter α) : extension p u ∈ S := by
  refine denseRange_pure.induction_on (p := fun u ↦ extension p u ∈ S) u
    (hS.preimage (continuous_extension p)) ?_
  intro a
  rw [extension_pure]
  exact hp a

/-- Disjointly supported points in a closed subset of beta N give the full cardinality. -/
theorem cardinal_closed_of_disjoint_supports {S : Set (Ultrafilter ℕ)} (hS : IsClosed S)
    (p : ℕ → Ultrafilter ℕ) (hpS : ∀ n, p n ∈ S) (A : ℕ → Set ℕ)
    (hA : Pairwise (fun a b ↦ Disjoint (A a) (A b))) (hpA : ∀ n, A n ∈ p n) :
    Cardinal.mk S = 2 ^ Cardinal.continuum := by
  have hc : Cardinal.mk (Ultrafilter ℕ) = 2 ^ Cardinal.continuum := by
    rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat, Cardinal.two_power_aleph0]
  apply le_antisymm
  · exact hc ▸ Cardinal.mk_subtype_le (fun x ↦ x ∈ S)
  · rw [← hc]
    let f : Ultrafilter ℕ → S := fun u ↦ ⟨extension p u, extension_mem p hS hpS u⟩
    exact Cardinal.mk_le_of_injective (f := f) fun u v he ↦
      extension_injective p A hA hpA (congrArg Subtype.val he)

end TopologyByExample.NovakUltrafilterEmbedding

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.NovakDisjointSupports
section _Consolidated_002

/-!
# Disjoint supports in an infinite set of ultrafilters

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.NovakDisjointSupports

/-- Every infinite collection of ultrafilters contains a disjointly supported sequence. -/
theorem exists_disjoint_supports {S : Set (Ultrafilter ℕ)} (hS : S.Infinite) :
    ∃ (p : ℕ → Ultrafilter ℕ) (A : ℕ → Set ℕ),
      (∀ n, p n ∈ S) ∧ (∀ n, A n ∈ p n) ∧
        Pairwise (fun a b ↦ Disjoint (A a) (A b)) := by
  obtain ⟨p, A, hpA, hA⟩ := StoneCechNaturals.exists_disjoint_supports hS
  exact ⟨fun n ↦ (p n).val, A, fun n ↦ (p n).property, hpA, hA⟩

/-- Every infinite closed subset of beta N has cardinality two to the continuum. -/
theorem cardinal_infinite_closed {S : Set (Ultrafilter ℕ)} (hS : IsClosed S)
    (hI : S.Infinite) : Cardinal.mk S = 2 ^ Cardinal.continuum := by
  obtain ⟨p, A, hpS, hpA, hA⟩ := exists_disjoint_supports hI
  exact NovakUltrafilterEmbedding.cardinal_closed_of_disjoint_supports hS p hpS A hA hpA

end TopologyByExample.NovakDisjointSupports

end
end _Consolidated_002

end _Consolidated_002

-- Source: TopologyByExample.Theorems.StoneCechRemainderCopies
section _Consolidated_003

/-!
# Clopen copies of the remainder avoiding a point

An injective map of the naturals induces a clopen embedding of their remainder.
Choosing one of two disjoint infinite supports gives such a copy avoiding any
prescribed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.StoneCechRemainder

/-- Injective maps of the naturals send free ultrafilters to free ultrafilters. -/
def mapInjection (q : ℕ → ℕ) (hq : Function.Injective q) (u : StoneCechRemainder) :
    StoneCechRemainder := ⟨u.val.map q, by
  rintro ⟨n, hn⟩
  have hmem : q ⁻¹' {n} ∈ u.val := by
    apply Ultrafilter.mem_map.mp
    rw [← hn]
    simp
  exact notMem_of_finite u ((finite_singleton n).preimage hq.injOn) hmem⟩

/-- The induced map on the remainder is continuous. -/
theorem continuous_mapInjection (q : ℕ → ℕ) (hq : Function.Injective q) :
    Continuous (mapInjection q hq) :=
  ((StoneCechNaturals.continuous_map_nat q).comp continuous_subtypeVal).subtype_mk _

/-- A left inverse of a map of naturals induces a left inverse on ultrafilters. -/
theorem map_leftInverse (q r : ℕ → ℕ) (hr : Function.LeftInverse r q) (u : Ultrafilter ℕ) :
    (u.map q).map r = u := by
  rw [Ultrafilter.map_map, hr.comp_eq_id, Ultrafilter.map_id]

/-- The induced map identifies the remainder with the basic set of its support. -/
theorem range_mapInjection (q r : ℕ → ℕ) (hr : Function.LeftInverse r q) :
    range (mapInjection q hr.injective) = basicSet (range q) := by
  ext v
  constructor
  · rintro ⟨u, rfl⟩
    change q ⁻¹' range q ∈ u.val
    exact univ_mem' fun n ↦ mem_range_self n
  · intro hv
    have hmap : (v.val.map r).map q = v.val := by
      apply Ultrafilter.coe_injective
      change Filter.map q (Filter.map r (v.val : Filter ℕ)) = (v.val : Filter ℕ)
      rw [Filter.map_map]
      have he : (q ∘ r) =ᶠ[(v.val : Filter ℕ)] id := mem_of_superset hv (by
        rintro n ⟨k, rfl⟩
        exact congrArg q (hr k))
      exact (Filter.map_congr he).trans Filter.map_id
    have hfree : v.val.map r ∉ range (pure : ℕ → Ultrafilter ℕ) := by
      rintro ⟨n, hn⟩
      have he := congrArg (Ultrafilter.map q) hn
      rw [Ultrafilter.map_pure, hmap] at he
      exact v.property ⟨q n, he⟩
    exact ⟨⟨v.val.map r, hfree⟩, Subtype.ext hmap⟩

/-- An injective map of naturals induces a clopen embedding of the remainder. -/
theorem isOpenEmbedding_mapInjection (q r : ℕ → ℕ) (hr : Function.LeftInverse r q) :
    IsOpenEmbedding (mapInjection q hr.injective) := by
  have hi : Function.Injective (mapInjection q hr.injective) := by
    intro u v h
    have he := congrArg (fun z : StoneCechRemainder ↦ z.val.map r) h
    exact Subtype.ext ((map_leftInverse q r hr u.val).symm.trans
      (he.trans (map_leftInverse q r hr v.val)))
  exact ⟨(continuous_mapInjection q hr.injective).isClosedEmbedding hi |>.isEmbedding,
    by rw [range_mapInjection q r hr]; exact (isClopen_basicSet _).isOpen⟩

/-- Every punctured remainder contains a clopen copy of the whole remainder. -/
theorem exists_isOpenEmbedding_punctured (p : StoneCechRemainder) :
    ∃ f : StoneCechRemainder → SpecialPoints.Punctured p, IsOpenEmbedding f := by
  classical
  have hc : ∃ k : ℕ, natPairColumn k ∉ p.val := by
    by_cases h0 : natPairColumn 0 ∈ p.val
    · refine ⟨1, fun h1 ↦ ?_⟩
      have hn := Ultrafilter.nonempty_of_mem (inter_mem h0 h1)
      rw [(disjoint_natPairColumn (by decide : 0 ≠ 1)).inter_eq] at hn
      exact not_nonempty_empty hn
    · exact ⟨0, h0⟩
  obtain ⟨k, hk⟩ := hc
  let q := Nat.pair k
  let r : ℕ → ℕ := fun n ↦ (Nat.unpair n).2
  have hr : Function.LeftInverse r q := fun n ↦ by simp [r, q]
  have hp (u : StoneCechRemainder) : mapInjection q hr.injective u ≠ p := by
    intro he
    have hm : natPairColumn k ∈ (mapInjection q hr.injective u).val := by
      change q ⁻¹' natPairColumn k ∈ u.val
      exact univ_mem' fun n ↦ by simp [q, natPairColumn]
    exact hk (he ▸ hm)
  let f : StoneCechRemainder → SpecialPoints.Punctured p :=
    fun u ↦ ⟨mapInjection q hr.injective u, hp u⟩
  refine ⟨f, (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).of_comp f ?_⟩
  exact isOpenEmbedding_mapInjection q r hr

end TopologyByExample.StoneCechRemainder
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.RemainderParovicenko
section _Consolidated_004

/-!
# Parovičenko's conditions for the Stone–Čech remainder

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.StoneCechRemainder
open ClopenPatterns

/-- The canonical remainder has no isolated points. -/
instance : PerfectSpace StoneCechRemainder where
  univ_preperfect := by
    apply preperfect_iff_nhds.mpr
    intro u _ V hV
    obtain ⟨_, ⟨A, rfl⟩, hu, hAV⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp hV
    obtain ⟨v, hv, hne⟩ := exists_ne_mem_basic u hu
    exact ⟨v, ⟨hAV hv, mem_univ _⟩, hne⟩

/-- Disjoint countable unions of clopens in the canonical remainder admit a clopen separator. -/
theorem countableSeparation : CountableSeparation StoneCechRemainder := by
  intro U V hd
  choose A hA using fun n ↦ exists_basic_eq_of_isClopen (U n).isClopen
  choose B hB using fun n ↦ exists_basic_eq_of_isClopen (V n).isClopen
  have hc (n m) : (A n ∩ B m).Finite := by
    by_contra hn
    obtain ⟨p, hp⟩ := basic_nonempty_of_infinite hn
    have hpA : p ∈ (U n : Set StoneCechRemainder) :=
      hA n ▸ mem_of_superset hp inter_subset_left
    have hpB : p ∈ (V m : Set StoneCechRemainder) :=
      hB m ▸ mem_of_superset hp inter_subset_right
    exact disjoint_left.mp hd (mem_iUnion.mpr ⟨n, hpA⟩) (mem_iUnion.mpr ⟨m, hpB⟩)
  obtain ⟨C, hAC, hBC⟩ := exists_almost_separator A B hc
  refine ⟨⟨basicSet C, isClopen_basicSet C⟩, ?_, ?_⟩
  · apply iUnion_subset
    intro n
    rw [← hA n]
    exact (basic_subset_iff _ _).mpr (hAC n)
  · apply iUnion_subset
    intro n p hp
    have hpB : B n ∈ p.val := by
      change p ∈ basicSet (B n)
      rwa [hB n]
    have hpC : Cᶜ ∈ p.val := mem_of_almostSubset
      ((not_mem_range_pure_iff_le_cofinite p.val).mp p.property) hpB (hBC n)
    exact Ultrafilter.compl_mem_iff_notMem.mp hpC

/-- Nonempty G-deltas in the remainder contain nonempty basic open sets. -/
theorem nonemptyGdeltaInterior : NonemptyGdeltaInterior StoneCechRemainder := by
  intro s hs hn
  obtain ⟨U, hU, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hs
  obtain ⟨p, hp⟩ := hn
  have hpU n : p ∈ U n := mem_iInter.mp hp n
  have ha n : ∃ A : Set ℕ, p ∈ basicSet A ∧ basicSet A ⊆ U n := by
    obtain ⟨_, ⟨A, rfl⟩, hpA, hAU⟩ :=
      isTopologicalBasis_basic.mem_nhds_iff.mp ((hU n).mem_nhds (hpU n))
    exact ⟨A, hpA, hAU⟩
  choose A hpA hAU using ha
  obtain ⟨B, hB, hBA⟩ := exists_infinite_common_support
    ((not_mem_range_pure_iff_le_cofinite p.val).mp p.property) hpA
  have hBs : basicSet B ⊆ ⋂ n, U n := by
    intro q hq
    apply mem_iInter.mpr
    intro n
    exact hAU n (hBA q.val
      ((not_mem_range_pure_iff_le_cofinite q.val).mp q.property) hq n)
  exact (basic_nonempty_of_infinite hB).mono
    ((isClopen_basicSet B).isOpen.subset_interior_iff.mpr hBs)

/-- Nonempty G-deltas in the remainder have infinite interior. -/
theorem infiniteGdeltaInterior : InfiniteGdeltaInterior StoneCechRemainder :=
  nonemptyGdeltaInterior.infinite

/-- The canonical remainder satisfies the open-F-sigma formulation of the F-space condition. -/
theorem disjointOpenFsigmaClosures : DisjointOpenFsigmaClosures StoneCechRemainder :=
  countableSeparation.disjointOpenFsigmaClosures

/-- The remainder has a base of size at most continuum. -/
theorem weightAtMost_continuum : WeightAtMost StoneCechRemainder continuum := by
  refine ⟨range basicSet, isTopologicalBasis_basic, ?_⟩
  calc
    #(range basicSet) ≤ #(Set ℕ) := mk_range_le
    _ = continuum := by rw [mk_set, mk_nat, two_power_aleph0]

/-- Every base for the remainder has at least continuum many members. -/
theorem continuum_le_cardinal_basis {B : Set (Set StoneCechRemainder)}
    (hB : IsTopologicalBasis B) : continuum ≤ #B := by
  classical
  let U (f : ℕ → Bool) := basicSet (range (StoneCechNaturals.branchCode f))
  have hp (f : ℕ → Bool) : branchPoint f ∈ U f := StoneCechNaturals.range_branchCode_mem f
  choose V hVB hpV hVU using fun f : ℕ → Bool ↦ hB.mem_nhds_iff.mp
    ((isClopen_basicSet _).isOpen.mem_nhds (hp f))
  let v : (ℕ → Bool) → B := fun f ↦ ⟨V f, hVB f⟩
  have hi : Function.Injective v := by
    intro f g he
    by_contra hfg
    have hv : V f = V g := congrArg Subtype.val he
    have hp' : branchPoint f ∈ U g := hVU g (hv ▸ hpV f)
    exact disjoint_left.mp (pairwise_disjoint_branch_basic hfg) (hp f) hp'
  calc
    continuum = #(ℕ → Bool) := by simp [two_power_aleph0]
    _ ≤ #B := mk_le_of_injective hi

/-- The canonical remainder has weight exactly continuum. -/
theorem hasWeight_continuum : HasWeight StoneCechRemainder continuum :=
  ⟨weightAtMost_continuum, fun _ ↦ continuum_le_cardinal_basis⟩

end TopologyByExample.StoneCechRemainder
end

end _Consolidated_004
