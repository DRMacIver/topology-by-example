/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch5
import Engelking.Ch1.Part1

/-!
# `Engelking.Ch5.Part1` (part 1 of 3)

This module consolidates 39 items of the library, each in its own section, in dependency order:

* `Engelking.Ch5.S5_1.I5_1_1`
* `Engelking.Ch5.S5_1.I5_1_10`
* `Engelking.Ch5.S5_1.I5_1_6`
* `Engelking.Ch5.S5_1.I5_1_13`
* `Engelking.Ch5.S5_1.I5_1_15`
* `Engelking.Ch5.S5_1.I5_1_16`
* `Engelking.Ch5.S5_1.I5_1_14`
* `Engelking.Ch5.S5_1.I5_1_17`
* `Engelking.Ch5.S5_1.I5_1_18`
* `Engelking.Ch5.S5_1.I5_1_19`
* `Engelking.Ch5.S5_1.I5_1_22`
* `Engelking.Ch5.S5_1.I5_1_D_X_M_normal`
* `Engelking.Ch5.S5_1.I5_1_24`
* `Engelking.Ch5.S5_1.I5_1_7`
* `Engelking.Ch5.S5_1.I5_1_25`
* `Engelking.Ch5.S5_1.I5_1_26`
* `Engelking.Ch5.S5_1.I5_1_4`
* `Engelking.Ch5.S5_1.I5_1_5`
* `Engelking.Ch5.S5_1.I5_1_D_XM_hereditarily_paracompact`
* `Engelking.Ch5.S5_1.I5_1_32`
* `Engelking.Ch5.S5_1.I5_1_35`
* `Engelking.Ch5.S5_2.I5_2_1`
* `Engelking.Ch5.S5_2.I5_2_2`
* `Engelking.Ch5.S5_2.I5_2_4`
* `Engelking.Ch5.S5_2.I5_2_D_paracompact_implies_countably_paracompact`
* `Engelking.Ch5.S5_2.I5_2_D_star_finite_remarks`
* `Engelking.Ch5.S5_3.I5_3_9`
* `Engelking.Ch5.S5_3.I5_3_5`
* `Engelking.Ch5.S5_3.I5_3_6`
* `Engelking.Ch5.S5_3.I5_3_7`
* `Engelking.Ch5.S5_3.I5_3_8`
* `Engelking.Ch5.S5_3.I5_3_D_remark_inverse_limit`
* `Engelking.Ch5.S5_3.I5_3_D_remark_paracompact_implies_weakly`
* `Engelking.Ch5.S5_3.I5_3_D_remark_strongly_paracompact_implies_paracompact`
* `Engelking.Ch5.S5_3.I5_3_D_remark_weakly_normal_not_cwn`
* `Engelking.Ch5.S5_3.I5_3_D_remark_yasui`
* `Engelking.Ch5.S5_4.I5_4_10`
* `Engelking.Ch5.S5_4.I5_4_3`
* `Engelking.Ch5.S5_4.I5_4_4`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I5_1_1

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.1. A compact space (in the book's sense, which includes the Hausdorff condition) is
paracompact. -/
theorem isParacompact_of_isCompactSpace {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X) :
    IsParacompact X := by
  -- The book's compact space is Hausdorff and quasi-compact, so it is Mathlib's `T2Space` together with
  -- `CompactSpace`. Mathlib shows that a compact space is paracompact, and the glossary bridge adds the
  -- Hausdorff clause.
  obtain ⟨h2, hc⟩ := Engelking.isCompactSpace_iff.1 hX
  exact Engelking.isParacompact_iff.2 ⟨h2, inferInstance⟩

end Engelking

end I5_1_1

section I5_1_10

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.10. A σ-locally finite open cover can be refined by a locally finite cover: the refinement
covers the space, and each of its members lies inside a member of the original cover. -/
theorem exists_locallyFinite_refinement_of_isOpenCover_isSigmaLocallyFiniteFamily
    {X : Type u} [TopologicalSpace X] {S : Type u} {V : S → Set X}
    (hV : IsOpenCover V) (hσ : IsSigmaLocallyFiniteFamily V) :
    ∃ (T : Type u) (B : T → Set X), IsCover B ∧ LocallyFiniteFamily B ∧ IsRefinement B V := by
  obtain ⟨C, hC, hcov⟩ := hσ
  -- Each index `s` gets a level `L s` with `s ∈ C (L s)`.
  choose L hL using hcov
  -- The refinement: `B s` is `V s` minus the members `V t` whose level is strictly smaller than `L s`.
  refine ⟨S, fun s => {y | y ∈ V s ∧ ∀ t, L t < L s → y ∉ V t}, ?_, ?_, ?_⟩
  · -- Covering: among the sets containing `x`, take one of least level.
    refine eq_univ_of_forall fun x => ?_
    have hex : ∃ s, x ∈ V s := by
      have hx : x ∈ ⋃ s, V s := by rw [hV.1]; exact mem_univ x
      exact mem_iUnion.1 hx
    have hne : {n | ∃ s, x ∈ V s ∧ L s = n}.Nonempty := by
      obtain ⟨s, hs⟩ := hex
      exact ⟨L s, s, hs, rfl⟩
    obtain ⟨t0, ht0, hk⟩ := Nat.sInf_mem hne
    refine mem_iUnion.2 ⟨t0, ht0, fun t hlt hxt => ?_⟩
    have hle : sInf {n | ∃ s, x ∈ V s ∧ L s = n} ≤ L t := Nat.sInf_le ⟨t, hxt, rfl⟩
    omega
  · -- Local finiteness.
    intro x
    have hex : ∃ t0, x ∈ V t0 := by
      have hx : x ∈ ⋃ s, V s := by rw [hV.1]; exact mem_univ x
      exact mem_iUnion.1 hx
    obtain ⟨t0, ht0⟩ := hex
    -- Neighbourhoods of `x` meeting finitely many members of each level family.
    have hU : ∀ i : ℕ, ∃ U : Set X, IsNbhd x U ∧ {s : C i | (U ∩ V s).Nonempty}.Finite :=
      fun i => hC i x
    choose U hUx hUfin using hU
    refine ⟨V t0 ∩ ⋂ i ∈ {i : ℕ | i ≤ L t0}, U i, ⟨?_, ?_⟩, ?_⟩
    · exact (hV.2 t0).inter ((Set.finite_le_nat (L t0)).isOpen_biInter fun i _ => (hUx i).1)
    · exact ⟨ht0, mem_iInter₂.2 fun i _ => (hUx i).2⟩
    · refine Set.Finite.subset
        ((Set.finite_le_nat (L t0)).biUnion fun i _ =>
          ((hUfin i).image (fun s : C i => (s : S)))) ?_
      rintro s ⟨y, ⟨hyt0, hyU⟩, hyV, hyt⟩
      -- If the level of `s` were above `L t0`, then `y` would lie outside `V t0`.
      have hks : L s ≤ L t0 := by
        by_contra h
        exact hyt t0 (not_le.1 h) hyt0
      refine mem_iUnion₂.2 ⟨L s, hks, ⟨⟨s, hL s⟩, ⟨y, mem_iInter₂.1 hyU (L s) hks, hyV⟩, rfl⟩⟩

  · -- Refinement.
    intro t
    exact ⟨t, fun _ hy => hy.1⟩

end Engelking

end I5_1_10

section I5_1_6

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.6. Let `X` be a regular space in which every open cover has a locally finite
refinement (the refinement's members are arbitrary sets). Then every open cover `{U_s}_{s ∈ S}` of
`X` has a closed, locally finite cover `{F_s}_{s ∈ S}` with `F_s ⊆ U_s` for every `s`. -/
theorem exists_closed_locallyFinite_cover_shrinking {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X)
    (href : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsCover B ∧ LocallyFiniteFamily B ∧ IsRefinement B A) :
    ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
      ∃ F : S → Set X, IsClosedCover F ∧ LocallyFiniteFamily F ∧ ∀ s, F s ⊆ U s := by
  intro S U hU
  have : RegularSpace X := (isRegularSpace_iff.1 hX).2
  -- Regularity: every point has an open neighbourhood whose closure lies in some member of `U`.
  have hpt : ∀ x : X, ∃ s : S, ∃ V : Set X, x ∈ V ∧ IsOpen V ∧ closure V ⊆ U s := by
    intro x
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hU.1 x
    obtain ⟨V, ⟨hxV, hVo⟩, hcl⟩ := (hasBasis_opens_closure x).mem_iff.1 ((hU.2 s).mem_nhds hs)
    exact ⟨s, V, hxV, hVo, hcl⟩
  choose s V hxV hVo hcl using hpt
  have hVcov : IsOpenCover V := by
    unfold IsOpenCover IsCover
    exact ⟨isCover_iff_forall_exists.2 fun x => ⟨x, hxV x⟩, hVo⟩
  -- Take a locally finite refinement `{B t}` of the open cover `{V x}_{x ∈ X}`.
  obtain ⟨T, B, hBcov, hBlf, hBref⟩ := href X V hVcov
  unfold IsRefinement at hBref
  choose r hr using hBref
  -- Each `closure (B t)` lies in `U (s (r t))`.
  have hBcl : ∀ t, closure (B t) ⊆ U (s (r t)) := fun t =>
    (closure_mono (hr t)).trans (hcl (r t))
  have hG : LocallyFiniteFamily (fun t => closure (B t)) := locallyFiniteFamily_closure hBlf
  -- `F s'` is the union of the closures `closure (B t)` over the `t` assigned to `s'`.
  refine ⟨fun s' => ⋃ t : {t // s (r t) = s'}, closure (B t.1), ?_, ?_, ?_⟩
  · unfold IsClosedCover IsCover
    refine ⟨?_, fun s' => ?_⟩
    · refine eq_univ_of_forall fun x => ?_
      obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hBcov x
      exact mem_iUnion.2 ⟨s (r t), mem_iUnion.2 ⟨⟨t, rfl⟩, subset_closure ht⟩⟩
    · -- A union over a subfamily of a locally finite family is closed.
      have hsub : LocallyFiniteFamily (fun t : {t // s (r t) = s'} => closure (B t.1)) := by
        intro x
        obtain ⟨N, hN, hfin⟩ := hG x
        exact ⟨N, hN, Set.Finite.preimage Subtype.val_injective.injOn hfin⟩
      have h1 := closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily _ hsub
      simp only [closure_closure] at h1
      exact closure_eq_iff_isClosed.1 h1
  · -- Local finiteness: only the `s'` coming from the finitely many relevant `t` can meet a neighbourhood.
    intro x
    obtain ⟨N, hN, hfin⟩ := hG x
    refine ⟨N, hN, (hfin.image (fun t => s (r t))).subset ?_⟩
    rintro s' ⟨y, hyN, hy⟩
    obtain ⟨⟨t, ht⟩, hyt⟩ := mem_iUnion.1 hy
    exact ⟨t, ⟨y, hyN, hyt⟩, ht⟩
  · intro s' y hy
    obtain ⟨⟨t, ht⟩, hyt⟩ := mem_iUnion.1 hy
    subst ht
    exact hBcl t hyt

end Engelking

end I5_1_6

section I5_1_13

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.13. If an open cover of a space has a refinement that is a closed locally finite cover,
then the open cover also has an open barycentric refinement. -/
theorem exists_isOpenCover_isBarycentricRefinement_of_isClosedCover_locallyFinite_refinement
    {X : Type u} [TopologicalSpace X] {S T : Type u} {U : S → Set X} {F : T → Set X}
    (hU : IsOpenCover U) (hF : IsClosedCover F) (hFlf : LocallyFiniteFamily F)
    (hFref : IsRefinement F U) :
    ∃ (R : Type u) (V : R → Set X), IsOpenCover V ∧ IsBarycentricRefinement V U := by
  -- For each `t`, pick an `s t` with `F t ⊆ U (s t)`.
  have hFref' : ∀ t, ∃ s, F t ⊆ U s := hFref
  choose s hs using hFref'
  have hlf : LocallyFinite F := locallyFiniteFamily_iff.1 hFlf
  -- `V x` is the intersection of the `U (s t)` over the `F t` containing `x`, with the
  -- complement of the (closed, by local finiteness) union of the `F t` not containing `x`.
  refine ⟨X, fun x => (⋂ t ∈ {t | x ∈ F t}, U (s t)) ∩ (⋃ t : {t // x ∉ F t}, F t.1)ᶜ, ⟨?_, ?_⟩, ?_⟩
  · refine eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, ?_, ?_⟩
    · exact mem_iInter₂.2 fun t ht => hs t ht
    · intro hmem
      obtain ⟨t, ht⟩ := mem_iUnion.1 hmem
      exact t.2 ht
  · intro x
    refine IsOpen.inter ((hlf.point_finite x).isOpen_biInter fun t _ => hU.2 (s t)) ?_
    have hc : IsClosed (⋃ t : {t // x ∉ F t}, F t.1) :=
      (hlf.comp_injective Subtype.val_injective).isClosed_iUnion fun i => hF.2 i.1
    exact hc.isOpen_compl
  · intro x0
    have h0 : x0 ∈ ⋃ t, F t := by
      rw [hF.1]
      exact mem_univ x0
    obtain ⟨t0, ht0⟩ := mem_iUnion.1 h0
    refine ⟨s t0, fun y hy => ?_⟩
    obtain ⟨x, hx0, hyx⟩ := mem_starOfPoint_iff.1 hy
    -- If `x0 ∈ V x`, then `x ∈ F t0`, since otherwise `x0 ∈ F t0` would lie in the removed union.
    have hxt : x ∈ F t0 := by
      by_contra hn
      exact hx0.2 (mem_iUnion.2 ⟨⟨t0, hn⟩, ht0⟩)
    exact mem_iInter₂.1 hyx.1 t0 hxt

end Engelking

end I5_1_13

section I5_1_15

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.15. If a cover `A` of a set `X` is a barycentric refinement of a cover `B` of `X`, and `B`
is a barycentric refinement of a cover `C` of `X`, then `A` is a star refinement of `C`. The covers are
indexed families (decision D1). The hypothesis `[Nonempty X]` is added (decision D7): for empty `X` the
conclusion fails when the index set of `A` is nonempty and the index set of `C` is empty, and the book's
proof tacitly assumes a point of `X` (it picks a point of `A_{s₀}`). -/
theorem isStarRefinement_of_barycentric_barycentric
    {X : Type u} {S T Z : Type u} {A : S → Set X} {B : T → Set X} {C : Z → Set X} [Nonempty X]
    (hA : IsCover A) (hB : IsCover B) (hC : IsCover C)
    (hAB : IsBarycentricRefinement A B) (hBC : IsBarycentricRefinement B C) :
    IsStarRefinement A C := by
  -- The covers `A` and `B` being covers is not needed for this argument.
  have _hA' : IsCover A := hA
  have _hB' : IsCover B := hB
  unfold IsStarRefinement
  intro s0
  by_cases h : (A s0).Nonempty
  · -- Fix a point `x0` of `A s0`; the cover `B` refined by the star of `x0` gives the target member of `C`.
    obtain ⟨x0, hx0⟩ := h
    obtain ⟨z, hz⟩ := hBC x0
    refine ⟨z, fun y hy => ?_⟩
    obtain ⟨s, ⟨x, hxs0, hxs⟩, hys⟩ := mem_starOfSet_iff.1 hy
    obtain ⟨t, ht⟩ := hAB x
    have hyB : y ∈ B t := ht (mem_starOfPoint_iff.2 ⟨s, hxs, hys⟩)
    have hx0B : x0 ∈ B t := ht (mem_starOfPoint_iff.2 ⟨s0, hxs0, hx0⟩)
    exact hz (mem_starOfPoint_iff.2 ⟨t, hx0B, hyB⟩)
  · -- `A s0` is empty, so its star is empty and any member of `C` works; `C` has one since `X` is nonempty.
    obtain ⟨x⟩ := ‹Nonempty X›
    have hxC : x ∈ ⋃ z, C z := by
      rw [show (⋃ z, C z) = univ from hC]
      exact mem_univ x
    obtain ⟨z, -⟩ := mem_iUnion.1 hxC
    refine ⟨z, fun y hy => ?_⟩
    obtain ⟨s, ⟨x', hx's0, -⟩, -⟩ := mem_starOfSet_iff.1 hy
    exact absurd ⟨x', hx's0⟩ h

end Engelking

end I5_1_15

section I5_1_16

open Set Topology
namespace Engelking

universe u

/-- A member of an open cover of `X` containing a given point. -/
private theorem i516_mem_of_cover {X : Type u} [TopologicalSpace X] {𝓦 : Set (Set X)} (hc : IsOpenCoverSet 𝓦) (x : X) :
    ∃ B ∈ 𝓦, x ∈ B := by
  have hc1 : ⋃₀ 𝓦 = univ := hc.1
  have hx : x ∈ ⋃₀ 𝓦 := by rw [hc1]; trivial
  exact Set.mem_sUnion.1 hx

/-- A member of a family contains its own star. -/
private theorem i516_self_subset_star {X : Type u} [TopologicalSpace X] {𝓦 : Set (Set X)} {B : Set X} (hB : B ∈ 𝓦) :
    B ⊆ starOfSetSet 𝓦 B :=
  fun z hz => mem_starOfSetSet_iff.2 ⟨B, hB, ⟨z, hz, hz⟩, hz⟩

/-- The set `U_{s,i}`: the union of the interiors of those `V` whose star with respect to `W i` lies in `s`.
This is open, and it is the set of points having a neighbourhood `V` with `St(V, W i) ⊆ s`. -/
private def i516_ustar {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X)) (s : Set X) (i : ℕ) : Set X :=
  ⋃ (V : Set X) (_ : starOfSetSet (W i) V ⊆ s), interior V

private theorem i516_isOpen_ustar {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X)) (s : Set X) (i : ℕ) :
    IsOpen (i516_ustar W s i) :=
  isOpen_iUnion fun _ => isOpen_iUnion fun _ => isOpen_interior

private theorem i516_mem_ustar {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} {s : Set X} {i : ℕ} {x : X} :
    x ∈ i516_ustar W s i ↔ ∃ V : Set X, starOfSetSet (W i) V ⊆ s ∧ x ∈ interior V := by
  simp only [i516_ustar, mem_iUnion, exists_prop]

private theorem i516_ustar_subset {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} {s : Set X} {i : ℕ}
    (hc : IsOpenCoverSet (W i)) : i516_ustar W s i ⊆ s := by
  intro x hx
  obtain ⟨V, hV, hxV⟩ := i516_mem_ustar.1 hx
  obtain ⟨B, hB, hxB⟩ := i516_mem_of_cover hc x
  apply hV
  exact mem_starOfSetSet_iff.2 ⟨B, hB, ⟨x, interior_subset hxV, hxB⟩, hxB⟩

/-- Book's claim (6): if `x ∈ U_{s,i}` and `y ∉ U_{s,i+1}`, no member of `W (i+1)` contains both. -/
private theorem i516_key {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} (hcov : ∀ n, IsOpenCoverSet (W n))
    (hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n)) {s : Set X} {i : ℕ} {x y : X}
    (hx : x ∈ i516_ustar W s i) (hy : y ∉ i516_ustar W s (i + 1)) {B : Set X}
    (hB : B ∈ W (i + 1)) (hxB : x ∈ B) (hyB : y ∈ B) : False := by
  obtain ⟨V, hV, hxV⟩ := i516_mem_ustar.1 hx
  obtain ⟨A, hA, hSt⟩ : ∃ A ∈ W i, starOfSetSet (W (i + 1)) B ⊆ A := by
    obtain ⟨⟨A, hA⟩, hSt⟩ := hstar i ⟨B, hB⟩
    exact ⟨A, hA, hSt⟩
  have hxA : x ∈ A := hSt (i516_self_subset_star hB hxB)
  have hAs : A ⊆ s := by
    intro z hz
    apply hV
    exact mem_starOfSetSet_iff.2 ⟨A, hA, ⟨x, interior_subset hxV, hxA⟩, hz⟩
  have hBs : starOfSetSet (W (i + 1)) B ⊆ s := fun z hz => hAs (hSt hz)
  have hBo : IsOpen B := (hcov (i + 1)).2 B hB
  have hBsub : B ⊆ i516_ustar W s (i + 1) := fun z hz =>
    i516_mem_ustar.2 ⟨B, hBs, by rw [hBo.interior_eq]; exact hz⟩
  exact hy (hBsub hyB)

/-- The pieces `V_{s,i} = U_{s,i} \ closure (⋃_{t < s} U_{t,i+1})`, made open by removing a closure. -/
private def i516_below {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X)) (𝒰 : Set (Set X)) (s : ↥𝒰) (i : ℕ) : Set X :=
  ⋃ (t : ↥𝒰) (_ : WellOrderingRel t s), i516_ustar W (t : Set X) (i + 1)

private def i516_piece {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X)) (𝒰 : Set (Set X)) (s : ↥𝒰) (i : ℕ) : Set X :=
  i516_ustar W (s : Set X) i ∩ (closure (i516_below W 𝒰 s i))ᶜ

private theorem i516_mem_piece {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} {𝒰 : Set (Set X)} {s : ↥𝒰} {i : ℕ} {x : X} :
    x ∈ i516_piece W 𝒰 s i ↔
      x ∈ i516_ustar W (s : Set X) i ∧ x ∉ closure (i516_below W 𝒰 s i) :=
  Iff.rfl

private theorem i516_isOpen_piece {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X)) (𝒰 : Set (Set X)) (s : ↥𝒰) (i : ℕ) :
    IsOpen (i516_piece W 𝒰 s i) :=
  (i516_isOpen_ustar W _ i).inter isClosed_closure.isOpen_compl

private theorem i516_piece_not_both {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} {𝒰 : Set (Set X)}
    (hcov : ∀ n, IsOpenCoverSet (W n)) (hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n))
    {s₁ s₂ : ↥𝒰} {i : ℕ} (hr : WellOrderingRel s₁ s₂) {x y : X}
    (hx : x ∈ i516_piece W 𝒰 s₁ i) (hy : y ∈ i516_piece W 𝒰 s₂ i) {B : Set X}
    (hB : B ∈ W (i + 1)) (hxB : x ∈ B) (hyB : y ∈ B) : False := by
  have hsub : i516_ustar W (s₁ : Set X) (i + 1) ⊆ i516_below W 𝒰 s₂ i := fun z hz =>
    mem_iUnion₂.2 ⟨s₁, hr, hz⟩
  have hy' : y ∉ i516_ustar W (s₁ : Set X) (i + 1) := fun hyu =>
    (i516_mem_piece.1 hy).2 (subset_closure (hsub hyu))
  exact i516_key hcov hstar (i516_mem_piece.1 hx).1 hy' hB hxB hyB

private theorem i516_piece_eq {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} {𝒰 : Set (Set X)}
    (hcov : ∀ n, IsOpenCoverSet (W n)) (hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n))
    {s₁ s₂ : ↥𝒰} {i : ℕ} {B : Set X} (hB : B ∈ W (i + 1)) {y₁ y₂ : X}
    (hy₁ : y₁ ∈ i516_piece W 𝒰 s₁ i) (hy₂ : y₂ ∈ i516_piece W 𝒰 s₂ i)
    (h₁ : y₁ ∈ B) (h₂ : y₂ ∈ B) : s₁ = s₂ := by
  by_contra hne
  rcases trichotomous_of WellOrderingRel s₁ s₂ with h | h | h
  · exact i516_piece_not_both hcov hstar h hy₁ hy₂ hB h₁ h₂
  · exact hne h
  · exact i516_piece_not_both hcov hstar h hy₂ hy₁ hB h₂ h₁

/-- Some `U_{s,1}` contains each point. -/
private theorem i516_exists_ustar {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} (𝒰 : Set (Set X))
    (hcov : ∀ n, IsOpenCoverSet (W n)) (hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n))
    (hW0 : W 0 = 𝒰) (x : X) : ∃ (s : ↥𝒰) (i : ℕ), x ∈ i516_ustar W (s : Set X) i := by
  obtain ⟨B, hB, hxB⟩ := i516_mem_of_cover (hcov 1) x
  have hBo : IsOpen B := (hcov 1).2 B hB
  obtain ⟨A, hA, hSt⟩ : ∃ A ∈ W 0, starOfSetSet (W 1) B ⊆ A := by
    obtain ⟨⟨A, hA⟩, hSt⟩ := hstar 0 ⟨B, hB⟩
    exact ⟨A, hA, hSt⟩
  rw [hW0] at hA
  refine ⟨⟨A, hA⟩, 1, i516_mem_ustar.2 ⟨B, hSt, ?_⟩⟩
  rw [hBo.interior_eq]
  exact hxB

/-- Every point lies in some piece `V_{s,i}` (taking the least `s` with `x ∈ U_{s,i}` for some `i`). -/
private theorem i516_exists_piece {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} (𝒰 : Set (Set X))
    (hcov : ∀ n, IsOpenCoverSet (W n)) (hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n))
    (hW0 : W 0 = 𝒰) (x : X) : ∃ (s : ↥𝒰) (i : ℕ), x ∈ i516_piece W 𝒰 s i := by
  have hne : {s : ↥𝒰 | ∃ i : ℕ, x ∈ i516_ustar W (s : Set X) i}.Nonempty := by
    obtain ⟨s, i, hs⟩ := i516_exists_ustar 𝒰 hcov hstar hW0 x
    exact ⟨s, i, hs⟩
  have hwf : WellFounded (WellOrderingRel : ↥𝒰 → ↥𝒰 → Prop) := WellOrderingRel.isWellOrder.wf
  set T := {s : ↥𝒰 | ∃ i : ℕ, x ∈ i516_ustar W (s : Set X) i} with hT
  set s0 := hwf.min T hne with hs0
  have hmem : ∃ i : ℕ, x ∈ i516_ustar W (s0 : Set X) i := hwf.min_mem T hne
  have hmin : ∀ t : ↥𝒰, WellOrderingRel t s0 → ∀ j : ℕ, x ∉ i516_ustar W (t : Set X) j := by
    intro t ht j hj
    have htT : t ∈ T := ⟨j, hj⟩
    exact hwf.not_lt_min T htT ht
  obtain ⟨i, hi⟩ := hmem
  refine ⟨s0, i, i516_mem_piece.2 ⟨hi, fun hcl => ?_⟩⟩
  obtain ⟨B, hB, hxB⟩ := i516_mem_of_cover (hcov (i + 1 + 1)) x
  obtain ⟨z, hzB, hzS⟩ := mem_closure_iff.1 hcl B ((hcov (i + 1 + 1)).2 B hB) hxB
  have hzS' : z ∈ ⋃ (t : ↥𝒰) (_ : WellOrderingRel t s0), i516_ustar W (t : Set X) (i + 1) := hzS
  obtain ⟨t, ht, hzt⟩ := mem_iUnion₂.1 hzS'
  exact i516_key hcov hstar hzt (hmin t ht (i + 1 + 1)) hB hzB hxB

/-- A family of sets indexed by `S` is discrete as an unindexed family when each point has a neighbourhood
meeting at most one member (with distinct indices). -/
private theorem i516_discreteSet_range {X : Type u} [TopologicalSpace X] {S : Type u} (A : S → Set X)
    (h : ∀ x : X, ∃ U : Set X, IsNbhd x U ∧
      ∀ s₁ s₂ : S, (U ∩ A s₁).Nonempty → (U ∩ A s₂).Nonempty → s₁ = s₂) :
    DiscreteSet (Set.range A) := by
  unfold DiscreteSet DiscreteFamily
  intro x
  obtain ⟨U, hU, hsub⟩ := h x
  refine ⟨U, hU, ?_⟩
  rintro ⟨_, ⟨s₁, rfl⟩⟩ h₁ ⟨_, ⟨s₂, rfl⟩⟩ h₂
  have := hsub s₁ s₂ h₁ h₂
  subst this
  rfl

/-- Engelking 5.1.16. If every open cover of a space `X` has an open star refinement, then every open
cover of `X` also has an open σ-discrete refinement. Covers are unindexed families `Set (Set X)`, and
refinement is taken for the unindexed covers, as in the glossary (`IsSigmaDiscreteSet`, `IsRefinement`). -/
theorem exists_isOpenCoverSet_isSigmaDiscreteSet_refinement_of_forall_isOpenStarRefinement
    {X : Type u} [TopologicalSpace X]
    (h : ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
      ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ IsStarRefinementSet 𝒱 𝒰) :
    ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
      ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ IsSigmaDiscreteSet 𝒱 ∧
        IsRefinement (fun V : 𝒱 => (V : Set X)) (fun U : 𝒰 => (U : Set X)) := by
  classical
  have hstep : ∀ 𝒲 : Set (Set X), ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒲 →
      (IsOpenCoverSet 𝒱 ∧ IsStarRefinementSet 𝒱 𝒲) := by
    intro 𝒲
    by_cases hc : IsOpenCoverSet 𝒲
    · obtain ⟨𝒱, h1⟩ := h 𝒲 hc
      exact ⟨𝒱, fun _ => h1⟩
    · exact ⟨∅, fun h' => absurd h' hc⟩
  choose R hR using hstep
  intro 𝒰 h𝒰
  obtain ⟨W, hW0, hWs⟩ : ∃ W : ℕ → Set (Set X), W 0 = 𝒰 ∧ ∀ n, W (n + 1) = R (W n) :=
    ⟨fun n => Nat.rec (motive := fun _ => Set (Set X)) 𝒰 (fun _ 𝒲 => R 𝒲) n, rfl, fun n => rfl⟩
  have hcov : ∀ n, IsOpenCoverSet (W n) := by
    intro n
    induction n with
    | zero => rw [hW0]; exact h𝒰
    | succ n ih => rw [hWs n]; exact (hR _ ih).1
  have hstar : ∀ n, IsStarRefinementSet (W (n + 1)) (W n) := fun n => by
    rw [hWs n]; exact (hR _ (hcov n)).2
  have hcover : IsOpenCoverSet (Set.range (fun p : ↥𝒰 × ℕ => i516_piece W 𝒰 p.1 p.2)) := by
    refine ⟨Set.eq_univ_of_forall fun x => ?_, ?_⟩
    · obtain ⟨s, i, hx⟩ := i516_exists_piece 𝒰 hcov hstar hW0 x
      exact Set.mem_sUnion.2 ⟨i516_piece W 𝒰 s i, ⟨(s, i), rfl⟩, hx⟩
    · rintro _ ⟨p, rfl⟩
      exact i516_isOpen_piece W 𝒰 p.1 p.2
  have hdisc : ∀ i : ℕ, DiscreteSet (Set.range (fun s : ↥𝒰 => i516_piece W 𝒰 s i)) := by
    intro i
    apply i516_discreteSet_range
    intro x
    obtain ⟨B, hB, hxB⟩ := i516_mem_of_cover (hcov (i + 1)) x
    refine ⟨B, ⟨(hcov (i + 1)).2 B hB, hxB⟩, ?_⟩
    rintro s₁ s₂ ⟨y₁, h₁B, hy₁⟩ ⟨y₂, h₂B, hy₂⟩
    exact i516_piece_eq hcov hstar hB hy₁ hy₂ h₁B h₂B
  refine ⟨Set.range (fun p : ↥𝒰 × ℕ => i516_piece W 𝒰 p.1 p.2), hcover, ?_, ?_⟩
  · refine ⟨fun i => Set.range (fun s : ↥𝒰 => i516_piece W 𝒰 s i), hdisc, ?_⟩
    ext V
    constructor
    · rintro ⟨⟨s, i⟩, rfl⟩
      exact Set.mem_iUnion.2 ⟨i, ⟨s, rfl⟩⟩
    · intro hV
      obtain ⟨i, hV'⟩ := Set.mem_iUnion.1 hV
      obtain ⟨s, rfl⟩ := hV'
      exact ⟨(s, i), rfl⟩
  · rintro ⟨V, hV⟩
    obtain ⟨⟨s, i⟩, rfl⟩ := hV
    exact ⟨s, fun z hz => i516_ustar_subset (hcov i) (i516_mem_piece.1 hz).1⟩

end Engelking

end I5_1_16

section I5_1_14

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the sets `V_x` of Engelking 5.1.14, formula (2). The construction is not in the glossary.
/-- Engelking 5.1.14 (formula (2)): given a family `F = {F_t}_{t ∈ T}` and a choice `s : T → S`, the set
attached to a point `x` is the intersection of the members `U_{s(t)}` over the indices `t` with `x ∈ F_t`,
intersected with the complement of the union of the `F_t` over the remaining indices. -/
def barycentricPiece {X : Type u} {S T : Type u} (U : S → Set X) (F : T → Set X) (s : T → S) (x : X) :
    Set X :=
  (⋂ t ∈ {t : T | x ∈ F t}, U (s t)) ∩ (⋃ t ∈ {t : T | x ∉ F t}, F t)ᶜ

/-- Engelking 5.1.14 (remark): if a locally finite open cover of a topological space has a closed locally
finite refinement, then it also has a locally finite open barycentric refinement. -/
theorem exists_locallyFinite_openBarycentric_refinement_of_closedLocallyFinite_refinement
    {X : Type u} [TopologicalSpace X] {S : Type u} {U : S → Set X}
    (hU : IsOpenCover U) (hUlf : LocallyFiniteFamily U)
    (hF : ∃ (T : Type u) (F : T → Set X), IsClosedCover F ∧ LocallyFiniteFamily F ∧ IsRefinement F U) :
    ∃ (V : Type u) (B : V → Set X), IsOpenCover B ∧ LocallyFiniteFamily B ∧ IsRefinement B U ∧
      IsBarycentricRefinement B U := by
  obtain ⟨T, F, hFc, hFlf, hFU⟩ := hF
  choose s hs using hFU
  have hlfF : LocallyFinite F := locallyFiniteFamily_iff.1 hFlf
  have hlfU : LocallyFinite U := locallyFiniteFamily_iff.1 hUlf
  -- Instead of indexing the pieces (2) by points, index them by finite nonempty sets `C` of indices
  -- of `U`: the piece for `C` is the intersection of the `U_u`, `u ∈ C`, minus the union of those `F_t`
  -- whose chosen `s t` lies outside `C`. Local finiteness then comes from that of `U`.
  let Z : {C : Finset S // C.Nonempty} → Set X := fun C =>
    (⋂ u ∈ C.1, U u) ∩ (⋃ t ∈ {t : T | s t ∉ C.1}, F t)ᶜ
  have hclosed : ∀ C : {C : Finset S // C.Nonempty}, IsClosed (⋃ t ∈ {t : T | s t ∉ C.1}, F t) := by
    intro C
    have heq : (⋃ t ∈ {t : T | s t ∉ C.1}, F t) = ⋃ t : {t : T // s t ∉ C.1}, F t.1 := by
      ext y
      simp
    rw [heq]
    exact (hlfF.comp_injective Subtype.val_injective).isClosed_iUnion fun i => hFc.2 i.1
  -- A point of `Z C` lying in `F t` forces `s t ∈ C`.
  have hkey : ∀ C x t, x ∈ Z C → x ∈ F t → s t ∈ C.1 := by
    intro C x t hx hxt
    by_contra hn
    exact hx.2 (mem_iUnion₂.2 ⟨t, hn, hxt⟩)
  have hcovF : ∀ x, ∃ t, x ∈ F t := fun x =>
    mem_iUnion.1 (show x ∈ ⋃ t, F t from by rw [hFc.1]; exact mem_univ x)
  refine ⟨{C : Finset S // C.Nonempty}, Z, ⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · -- cover: `x` lies in the piece indexed by the (finite) set of `u` with `x ∈ U u`.
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨t, ht⟩ := hcovF x
    have hfin : {u | x ∈ U u}.Finite := hlfU.point_finite x
    have hne : (hfin.toFinset).Nonempty := ⟨s t, by simpa using hs t ht⟩
    refine mem_iUnion.2 ⟨⟨hfin.toFinset, hne⟩, ?_, ?_⟩
    · exact mem_iInter₂.2 fun u hu => by simpa using hu
    · intro hx
      obtain ⟨t', ht', hxt'⟩ := mem_iUnion₂.1 hx
      exact ht' (by simpa using hs t' hxt')
  · intro C
    exact IsOpen.inter (isOpen_biInter_finset fun u _ => hU.2 u) (hclosed C).isOpen_compl
  · rw [locallyFiniteFamily_iff]
    intro x
    obtain ⟨O, hO, hfin⟩ := hlfU x
    refine ⟨O, hO, ?_⟩
    have hsub : {C : {C : Finset S // C.Nonempty} | (Z C ∩ O).Nonempty} ⊆
        (fun C : {C : Finset S // C.Nonempty} => ((C.1 : Finset S) : Set S)) ⁻¹'
          𝒫 {u | (U u ∩ O).Nonempty} := by
      rintro C ⟨y, hyZ, hyO⟩ u hu
      exact ⟨y, mem_iInter₂.1 hyZ.1 u hu, hyO⟩
    refine Set.Finite.subset (Set.Finite.preimage ?_ hfin.powerset) hsub
    intro C _ D _ h
    exact Subtype.ext (Finset.coe_injective h)
  · intro C
    obtain ⟨u, hu⟩ := C.2
    exact ⟨u, fun y hy => mem_iInter₂.1 hy.1 u hu⟩
  · intro x
    obtain ⟨t, ht⟩ := hcovF x
    refine ⟨s t, fun y hy => ?_⟩
    obtain ⟨C, hxC, hyC⟩ := mem_starOfPoint_iff.1 hy
    exact mem_iInter₂.1 hyC.1 (s t) (hkey C x t hxC ht)

/-- Engelking 5.1.14 (remark, the family (2)): if `U` is a locally finite open cover, `F` is a closed locally
finite cover refining `U`, and `s` assigns to each index `t` an index with `F_t ⊆ U_{s(t)}`, then the family
of sets of formula (2) is an open barycentric refinement of `U`. The book also says this family is locally finite.
That is false (D3 erratum: on discrete `ℕ` with `U = {ℕ}` and `F = {ℕ, {1}, {2}, …}` the sets (2) are
`{0}, {0,1}, {0,2}, …`), so it is not stated. -/
theorem barycentricPiece_isOpenCover_isBarycentricRefinement
    {X : Type u} [TopologicalSpace X] {S T : Type u} {U : S → Set X} {F : T → Set X} {s : T → S}
    (hU : IsOpenCover U) (hUlf : LocallyFiniteFamily U)
    (hF : IsClosedCover F) (hFlf : LocallyFiniteFamily F) (hs : ∀ t, F t ⊆ U (s t)) :
    IsOpenCover (barycentricPiece U F s) ∧
      IsRefinement (barycentricPiece U F s) U ∧ IsBarycentricRefinement (barycentricPiece U F s) U := by
  -- Local finiteness of `U` is not needed for this part of the argument; the hypothesis is only
  -- referenced here so that the unused-variable linter stays quiet.
  have _hUlf_unused : LocallyFinite U := locallyFiniteFamily_iff.1 hUlf
  have hlf : LocallyFinite F := locallyFiniteFamily_iff.1 hFlf
  -- Membership in `barycentricPiece` unfolds to the two parts of formula (2).
  have hmemV : ∀ x y, y ∈ barycentricPiece U F s x ↔
      (y ∈ ⋂ t ∈ {t : T | x ∈ F t}, U (s t)) ∧ y ∉ ⋃ t ∈ {t : T | x ∉ F t}, F t :=
    fun _ _ => Iff.rfl
  -- The union of the `F t` with `x ∉ F t` is closed, being a union of a locally finite closed family.
  have hclosed : ∀ x, IsClosed (⋃ t ∈ {t : T | x ∉ F t}, F t) := by
    intro x
    have heq : (⋃ t ∈ {t : T | x ∉ F t}, F t) = ⋃ t : {t : T // x ∉ F t}, F t.1 := by
      ext y
      simp
    rw [heq]
    exact (hlf.comp_injective Subtype.val_injective).isClosed_iUnion fun i => hF.2 i.1
  -- `x` lies in `V x`.
  have hmem_self : ∀ x, x ∈ barycentricPiece U F s x := by
    intro x
    rw [hmemV]
    refine ⟨mem_iInter₂.2 fun t' ht' => hs t' ht', fun hx => ?_⟩
    obtain ⟨t', ht', hxt'⟩ := mem_iUnion₂.1 hx
    exact (show x ∉ F t' from ht') hxt'
  -- `V x` is open.
  have hopen : ∀ x, IsOpen (barycentricPiece U F s x) := by
    intro x
    unfold barycentricPiece
    refine IsOpen.inter ((hlf.point_finite x).isOpen_biInter fun t _ => hU.2 (s t)) ?_
    exact (hclosed x).isOpen_compl
  -- Each `x0` lies in some `F t0`; any `V x` containing `x0` forces `x ∈ F t0`.
  have key : ∀ x0 : X, ∃ t0 : T, x0 ∈ F t0 ∧
      ∀ x, x0 ∈ barycentricPiece U F s x → x ∈ F t0 := by
    intro x0
    obtain ⟨t0, ht0⟩ := mem_iUnion.1 (show x0 ∈ ⋃ t, F t from by rw [hF.1]; exact mem_univ x0)
    refine ⟨t0, ht0, fun x hx => ?_⟩
    by_contra hn
    exact ((hmemV x x0).1 hx).2 (mem_iUnion₂.2 ⟨t0, hn, ht0⟩)
  refine ⟨⟨?_, hopen⟩, ?_, ?_⟩
  · exact eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hmem_self x⟩
  · intro x
    obtain ⟨t0, ht0, -⟩ := key x
    exact ⟨s t0, fun y hy => mem_iInter₂.1 ((hmemV x y).1 hy).1 t0 ht0⟩
  · intro x0
    obtain ⟨t0, ht0, hT⟩ := key x0
    refine ⟨s t0, fun y hy => ?_⟩
    obtain ⟨x, hx0, hyx⟩ := mem_starOfPoint_iff.1 hy
    exact mem_iInter₂.1 ((hmemV x y).1 hyx).1 t0 (hT x hx0)

end Engelking

end I5_1_14

section I5_1_17

open Set Topology
namespace Engelking

universe u

/-- Two disjoint closed sets form a discrete family when indexed by `ULift Bool`. -/
private theorem discrete_pair {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    DiscreteFamily (fun b : ULift.{u} Bool => if b.down then A else B) := by
  intro x
  by_cases hx : x ∈ B
  · refine ⟨Aᶜ, ⟨hA.isOpen_compl, Set.disjoint_right.1 hAB hx⟩, ?_⟩
    intro b hb b' hb'
    have hb0 : b.down = false := by
      obtain ⟨y, hy1, hy2⟩ := hb
      cases hbd : b.down
      · rfl
      · simp only [hbd, ↓reduceIte] at hy2
        exact absurd hy2 hy1
    have hb0' : b'.down = false := by
      obtain ⟨y, hy1, hy2⟩ := hb'
      cases hbd : b'.down
      · rfl
      · simp only [hbd, ↓reduceIte] at hy2
        exact absurd hy2 hy1
    exact ULift.ext (hb0.trans hb0'.symm)
  · refine ⟨Bᶜ, ⟨hB.isOpen_compl, hx⟩, ?_⟩
    intro b hb b' hb'
    have hb0 : b.down = true := by
      obtain ⟨y, hy1, hy2⟩ := hb
      cases hbd : b.down
      · simp only [hbd] at hy2
        exact absurd hy2 hy1
      · rfl
    have hb0' : b'.down = true := by
      obtain ⟨y, hy1, hy2⟩ := hb'
      cases hbd : b'.down
      · simp only [hbd] at hy2
        exact absurd hy2 hy1
      · rfl
    exact ULift.ext (hb0.trans hb0'.symm)

/-- Engelking 5.1.17. For a `T₁`-space, collectionwise normality is equivalent to the property that every
discrete family of closed sets has an open expansion whose members are pairwise disjoint. -/
theorem isCollectionwiseNormal_iff_exists_pairwise_disjoint_open_expansion
    {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsCollectionwiseNormal X ↔
      ∀ (S : Type u) (F : S → Set X), (∀ s, IsClosed (F s)) → DiscreteFamily F →
        ∃ U : S → Set X, (∀ s, IsOpen (U s)) ∧ (∀ s, F s ⊆ U s) ∧
          ∀ s s' : S, s ≠ s' → U s ∩ U s' = ∅ := by
  unfold IsCollectionwiseNormal
  constructor
  · rintro ⟨-, h⟩ S F hF hd
    obtain ⟨V, hVo, hVF, hVd⟩ := h S F hF hd
    refine ⟨V, hVo, hVF, fun s s' hne => ?_⟩
    ext x
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hs hs'
    obtain ⟨W, hW, hsub⟩ := hVd x
    have h1 : s ∈ {s | (W ∩ V s).Nonempty} := ⟨x, hW.2, hs⟩
    have h2 : s' ∈ {s | (W ∩ V s).Nonempty} := ⟨x, hW.2, hs'⟩
    exact hne (hsub h1 h2)
  · intro h
    refine ⟨inferInstance, ?_⟩
    intro S F hF hd
    -- Any two disjoint closed sets can be separated by open sets, using the hypothesis
    -- on the two-element discrete family `{A, B}`.
    have sep : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
      intro A B hA hB hAB
      obtain ⟨W, hWo, hWF, hWd⟩ := h (ULift.{u} Bool)
        (fun b => if b.down then A else B)
        (fun b => by show IsClosed (if b.down then A else B); split <;> assumption) (discrete_pair hA hB hAB)
      have hne : ULift.up.{u} true ≠ ULift.up.{u} false := by simp
      have h1 : A ⊆ W (ULift.up true) := by simpa using hWF (ULift.up true)
      have h2 : B ⊆ W (ULift.up false) := by simpa using hWF (ULift.up false)
      exact ⟨W (ULift.up true), W (ULift.up false), hWo _, hWo _, h1, h2,
        Set.disjoint_iff_inter_eq_empty.2 (hWd _ _ hne)⟩
    -- The union of the `F s` is closed, since the family is locally finite.
    have hA : IsClosed (⋃ s, F s) :=
      (locallyFiniteFamily_iff.1 hd.locallyFinite).isClosed_iUnion hF
    obtain ⟨U₀, hU₀o, hU₀F, hU₀d⟩ := h S F hF hd
    have hUnion : IsOpen (⋃ s, U₀ s) := isOpen_iUnion hU₀o
    have hdisj : Disjoint (⋃ s, F s) (⋃ s, U₀ s)ᶜ :=
      Set.disjoint_left.2 fun x hx hx' => by
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        exact hx' (mem_iUnion.2 ⟨s, hU₀F s hs⟩)
    obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
      sep (⋃ s, F s) (⋃ s, U₀ s)ᶜ hA hUnion.isClosed_compl hdisj
    refine ⟨fun s => U₀ s ∩ U, fun s => (hU₀o s).inter hUo,
      fun s => Set.subset_inter (hU₀F s) (fun x hx => hAU (mem_iUnion.2 ⟨s, hx⟩)), ?_⟩
    intro x
    by_cases hx : x ∈ ⋃ s, U₀ s
    · obtain ⟨s0, hs0⟩ := mem_iUnion.1 hx
      refine ⟨U₀ s0, ⟨hU₀o s0, hs0⟩, ?_⟩
      have key : ∀ s, (U₀ s0 ∩ (U₀ s ∩ U)).Nonempty → s = s0 := by
        rintro s ⟨y, hy1, hy2⟩
        by_contra hne
        have hmem : y ∈ U₀ s0 ∩ U₀ s := ⟨hy1, hy2.1⟩
        rw [hU₀d s0 s (Ne.symm hne)] at hmem
        simp at hmem
      intro s hs s' hs'
      exact (key s hs).trans (key s' hs').symm
    · refine ⟨V, ⟨hVo, hBV hx⟩, ?_⟩
      intro s hs s' hs'
      obtain ⟨y, hy1, hy2⟩ := hs
      exact (Set.disjoint_left.1 hUV hy2.2 hy1).elim

end Engelking

end I5_1_17

section I5_1_18

open Set Topology
namespace Engelking

universe u

/-- Private helper: a point of an open set `U` of a paracompact Hausdorff space has an open
neighbourhood whose closure lies in `U`. The argument separates the point from the closed set
`Uᶜ` by a locally finite open refinement of a cover built from Hausdorff separations. -/
private theorem exists_open_closure_subset_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) {x : X} {U : Set X} (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ G : Set X, IsOpen G ∧ x ∈ G ∧ closure G ⊆ U := by
  classical
  have : T2Space X := hX.1
  -- Hausdorff separation of `x` from each point of the closed set `Uᶜ`.
  have hsep : ∀ y ∈ Uᶜ, ∃ N O : Set X, IsOpen N ∧ IsOpen O ∧ x ∈ N ∧ y ∈ O ∧ Disjoint N O :=
    fun y hy => t2_separation (fun h => hy (by rw [← h]; exact hxU))
  choose! N O hNo hOo hxN hyO hdisj using hsep
  -- Open cover: `U` on `U`, and `O y` at the points `y` outside `U`.
  have hA : IsOpenCover (fun y : X => if y ∈ U then U else O y) := by
    refine ⟨Set.eq_univ_of_forall fun p => mem_iUnion.2 ⟨p, ?_⟩, fun y => ?_⟩
    · by_cases hp : p ∈ U
      · simp [hp]
      · simp only [hp, ↓reduceIte]
        exact hyO p hp
    · by_cases hy : y ∈ U
      · simp only [hy, ↓reduceIte]
        exact hU
      · simp only [hy, ↓reduceIte]
        exact hOo y hy
  obtain ⟨T, W, hW, hR, hlf⟩ := hX.2 X _ hA
  unfold IsRefinement at hR
  choose yf hyf using hR
  have hcov : ⋃ t, W t = univ := hW.1
  have hWo : ∀ t, IsOpen (W t) := hW.2
  -- If `W t` meets `Uᶜ`, then its index `yf t` lies outside `U`.
  have hyfC : ∀ t, (W t ∩ Uᶜ).Nonempty → yf t ∈ Uᶜ := by
    rintro t ⟨p, hpW, hpC⟩
    intro hyU
    have hp := hyf t hpW
    simp only [hyU, ↓reduceIte] at hp
    exact hpC hp
  -- Such a `W t` is disjoint from the separating open set `N (yf t)`.
  have hdisjW : ∀ t, (W t ∩ Uᶜ).Nonempty → Disjoint (N (yf t)) (W t) := by
    intro t ht
    have hC := hyfC t ht
    refine Disjoint.mono_right ?_ (hdisj (yf t) hC)
    intro p hp
    have hq := hyf t hp
    have hnU : yf t ∉ U := hC
    simp only [hnU, ↓reduceIte] at hq
    exact hq
  -- Finitely many members of the refinement meet a neighbourhood `M` of `x`.
  obtain ⟨M, hM, hMfin⟩ := hlf x
  obtain ⟨hMo, hxM⟩ := hM
  have hJfin : {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}.Finite :=
    hMfin.subset fun t ht => ht.1
  have hKo : IsOpen (M ∩ ⋂ t ∈ {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}, N (yf t)) :=
    hMo.inter (hJfin.isOpen_biInter fun t ht => hNo (yf t) (hyfC t ht.2))
  have hxK : x ∈ M ∩ ⋂ t ∈ {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}, N (yf t) :=
    ⟨hxM, Set.mem_iInter₂.2 fun t ht => hxN (yf t) (hyfC t ht.2)⟩
  have hKdisj : ∀ t, (W t ∩ Uᶜ).Nonempty →
      Disjoint (M ∩ ⋂ t ∈ {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}, N (yf t)) (W t) := by
    intro t ht
    by_cases hMt : (M ∩ W t).Nonempty
    · have hmem : (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty := ⟨hMt, ht⟩
      exact Disjoint.mono_left
        (fun p hp => Set.mem_iInter₂.1 hp.2 t hmem) (hdisjW t ht)
    · exact Disjoint.mono_left (fun p hp => hp.1)
        (Set.disjoint_left.2 fun p hpM hpW => hMt ⟨p, hpM, hpW⟩)
  -- The union `H` of the members meeting `Uᶜ` is open, contains `Uᶜ`, and misses the `K`.
  have hH : IsOpen (⋃ t ∈ {t : T | (W t ∩ Uᶜ).Nonempty}, W t) :=
    isOpen_biUnion fun t _ => hWo t
  have hUH : Uᶜ ⊆ ⋃ t ∈ {t : T | (W t ∩ Uᶜ).Nonempty}, W t := by
    intro p hp
    have hpU : p ∈ ⋃ t, W t := by
      rw [hcov]
      exact mem_univ p
    obtain ⟨t, htW⟩ := mem_iUnion.1 hpU
    exact mem_biUnion ⟨p, htW, hp⟩ htW
  have hKsub : (M ∩ ⋂ t ∈ {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}, N (yf t)) ⊆
      (⋃ t ∈ {t : T | (W t ∩ Uᶜ).Nonempty}, W t)ᶜ := by
    intro p hp hpH
    obtain ⟨t, ht, hpt⟩ := mem_iUnion₂.1 hpH
    exact Set.disjoint_left.1 (hKdisj t ht) hp hpt
  refine ⟨M ∩ ⋂ t ∈ {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}, N (yf t), hKo, hxK, ?_⟩
  refine (closure_minimal hKsub hH.isClosed_compl).trans ?_
  intro p hp
  by_contra hpU
  exact hp (hUH hpU)

/-- Engelking 5.1.18. Every paracompact space is collectionwise normal: a discrete family of closed
sets can be separated by a discrete family of open sets. -/
theorem isCollectionwiseNormal_of_isParacompact
    {X : Type u} [TopologicalSpace X] (hX : IsParacompact X) :
    IsCollectionwiseNormal X := by
  have hT2 : T2Space X := hX.1
  refine ⟨by have := hT2; infer_instance, ?_⟩
  intro S F _hFc hFd
  -- Step 1: each point has an open neighbourhood `U x` meeting at most one `F s`; by regularity
  -- pick `G x` open with closure inside `U x`, so the closure of `G x` meets at most one `F s`.
  choose U hU hUs using hFd
  have hreg : ∀ x, ∃ G : Set X, IsOpen G ∧ x ∈ G ∧ closure G ⊆ U x := fun x =>
    exists_open_closure_subset_of_isParacompact hX (hU x).1 (hU x).2
  choose G hGo hxG hGcl using hreg
  have hcovG : IsOpenCover G :=
    ⟨Set.eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hxG x⟩, hGo⟩
  -- Step 2: a locally finite open refinement `W` of the cover `G`.
  obtain ⟨T, W, hW, hR, hlf⟩ := hX.2 X G hcovG
  unfold IsRefinement at hR
  choose g hg using hR
  have hcov : ⋃ t, W t = univ := hW.1
  have hWo : ∀ t, IsOpen (W t) := hW.2
  have hlfc : LocallyFinite (fun t => closure (W t)) :=
    (locallyFiniteFamily_iff.1 hlf).closure
  have hWU : ∀ t, closure (W t) ⊆ U (g t) := fun t =>
    (closure_mono (hg t)).trans (hGcl (g t))
  -- Each `closure (W t)` meets at most one `F s`.
  have hsub : ∀ t, {s | (closure (W t) ∩ F s).Nonempty}.Subsingleton := by
    intro t s1 hs1 s2 hs2
    obtain ⟨p, hp1, hp2⟩ := hs1
    obtain ⟨q, hq1, hq2⟩ := hs2
    have h1 : (U (g t) ∩ F s1).Nonempty := ⟨p, hWU t hp1, hp2⟩
    have h2 : (U (g t) ∩ F s2).Nonempty := ⟨q, hWU t hq1, hq2⟩
    exact hUs (g t) h1 h2
  -- Step 3: the open sets `V s`, the complements of the closures disjoint from `F s`.
  have hVc : ∀ s, IsClosed
      (⋃ t : {t : T // Disjoint (closure (W t)) (F s)}, closure (W t.1)) := fun s =>
    (hlfc.comp_injective Subtype.val_injective).isClosed_iUnion fun _ => isClosed_closure
  obtain ⟨V, hV⟩ : ∃ V : S → Set X, ∀ s, V s =
      (⋃ t : {t : T // Disjoint (closure (W t)) (F s)}, closure (W t.1))ᶜ :=
    ⟨_, fun s => rfl⟩
  have hVo : ∀ s, IsOpen (V s) := fun s => by
    rw [hV]
    exact isOpen_compl_iff.2 (hVc s)
  have hFV : ∀ s, F s ⊆ V s := fun s z hz => by
    rw [hV]
    intro hzU
    obtain ⟨t, ht⟩ := mem_iUnion.1 hzU
    exact Set.disjoint_left.1 t.2 ht hz
  -- A member `W t` meeting `V s` forces `closure (W t)` to meet `F s`.
  have key : ∀ t s, (W t ∩ V s).Nonempty → (closure (W t) ∩ F s).Nonempty := by
    rintro t s ⟨p, hpW, hpV⟩
    by_contra hcon
    have hdisj : Disjoint (closure (W t)) (F s) :=
      Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hcon)
    rw [hV] at hpV
    exact absurd
      (mem_iUnion.2 ⟨⟨t, hdisj⟩, subset_closure hpW⟩ :
        p ∈ ⋃ t' : {t' : T // Disjoint (closure (W t')) (F s)}, closure (W t'.1))
      hpV
  refine ⟨V, hVo, hFV, fun y => ?_⟩
  have hy : y ∈ ⋃ t, W t := by
    rw [hcov]
    exact mem_univ y
  obtain ⟨t, hyt⟩ := mem_iUnion.1 hy
  refine ⟨W t, ⟨hWo t, hyt⟩, fun s1 hs1 s2 hs2 => ?_⟩
  exact hsub t (key t s1 hs1) (key t s2 hs2)

end Engelking

end I5_1_18

section I5_1_19

open Set Topology
namespace Engelking

universe u

-- Local finiteness of the closures of a family: if each `W i` lies in some `H x`, then only finitely
-- many `F s` meet `closure (W i)`, since `closure (W i) ⊆ closure (H x)`.
private lemma finite_closure_meet {X : Type u} [TopologicalSpace X] {S ι : Type*} (F : S → Set X)
    (H : X → Set X) (hHF : ∀ x, {s | (closure (H x) ∩ F s).Nonempty}.Finite)
    (W : ι → Set X) (hWH : IsRefinement W H) (i : ι) :
    {s | (closure (W i) ∩ F s).Nonempty}.Finite := by
  obtain ⟨x, hx⟩ := hWH i
  exact (hHF x).subset fun s ⟨y, hy1, hy2⟩ => ⟨y, closure_mono hx hy1, hy2⟩

-- LOCAL DEF: the sets `V_s` of the construction in the proof of 5.1.18. Given sets `F s` and an
-- indexed family `W` of open sets, `V_s` is the complement of the union of the members `W i` whose
-- closure does not meet `F s`.
/-- Engelking 5.1.19. The sets `V_s` of the construction in the proof of 5.1.18: the complement of
the union of the closures of those members `W i` of `W` whose closure misses `F s` (`V_s = X ∖ ⋃{W̄ : W̄ ∩ F_s = ∅}`). -/
def constructionSet {X : Type u} [TopologicalSpace X] {S ι : Type*} (F : S → Set X) (W : ι → Set X)
    (s : S) : Set X :=
  (⋃ (i : ι) (_ : closure (W i) ∩ F s = ∅), closure (W i))ᶜ

/-- Engelking 5.1.19. In the construction of 5.1.18, applied to a locally finite family of closed
sets in a paracompact space, the resulting family `{V_s}` is locally finite. Here the neighbourhoods
`H x` each meet the closure of only finitely many `F s`, and `W` is a locally finite open refinement
of `{H x}`. -/
theorem locallyFiniteFamily_constructionSet
    {X : Type u} [TopologicalSpace X] {S ι : Type*} (hX : IsParacompact X)
    (F : S → Set X) (hF : ∀ s, IsClosed (F s)) (hFl : LocallyFiniteFamily F)
    (H : X → Set X) (hH : ∀ x, IsNbhd x (H x))
    (hHF : ∀ x, {s | (closure (H x) ∩ F s).Nonempty}.Finite)
    (W : ι → Set X) (hW : IsOpenCover W) (hWl : LocallyFiniteFamily W)
    (hWH : IsRefinement W H) :
    LocallyFiniteFamily (constructionSet F W) := by
  have _ := hX
  have _ := hF
  have _ := hFl
  have _ := hH
  intro x
  obtain ⟨O, hO, hOfin⟩ := hWl x
  refine ⟨O, hO, (hOfin.biUnion fun i _ => finite_closure_meet F H hHF W hWH i).subset ?_⟩
  rintro s ⟨y, hyO, hyV⟩
  have hcov : (⋃ i, W i) = univ := hW.1
  obtain ⟨j, hj⟩ := mem_iUnion.1 (show y ∈ ⋃ i, W i by rw [hcov]; exact mem_univ y)
  have hne : (closure (W j) ∩ F s).Nonempty := by
    by_contra hem
    have hem' : closure (W j) ∩ F s = ∅ := Set.not_nonempty_iff_eq_empty.1 hem
    unfold constructionSet at hyV
    exact (mem_compl_iff _ _).1 hyV (mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨hem', subset_closure hj⟩⟩)
  exact mem_iUnion₂.2 ⟨j, ⟨y, hyO, hj⟩, hne⟩

-- NOTE: the book's text says the sets `V_s` are open. For the sets built literally as in 5.1.18
-- they are complements of open unions and so are closed in general; see the translator notes.
/-- Engelking 5.1.19. In the construction of 5.1.18, applied to a locally finite family of closed
sets in a paracompact space, each set `V_s` of the resulting family is open. -/
theorem isOpen_constructionSet
    {X : Type u} [TopologicalSpace X] {S ι : Type*} (hX : IsParacompact X)
    (F : S → Set X) (hF : ∀ s, IsClosed (F s)) (hFl : LocallyFiniteFamily F)
    (H : X → Set X) (hH : ∀ x, IsNbhd x (H x))
    (hHF : ∀ x, {s | (closure (H x) ∩ F s).Nonempty}.Finite)
    (W : ι → Set X) (hW : IsOpenCover W) (hWl : LocallyFiniteFamily W)
    (hWH : IsRefinement W H) (s : S) :
    IsOpen (constructionSet F W s) := by
  have _ := hX
  have _ := hF
  have _ := hFl
  have _ := hH
  have _ := hHF
  have _ := hW
  have _ := hWH
  have hloc : LocallyFinite (fun i => ⋃ (_ : closure (W i) ∩ F s = ∅), closure (W i)) :=
    (locallyFiniteFamily_iff.1 hWl).closure.subset fun i => iUnion_subset fun _ => subset_refl _
  have hgc : ∀ i, IsClosed (⋃ (_ : closure (W i) ∩ F s = ∅), closure (W i)) := by
    intro i
    by_cases h : closure (W i) ∩ F s = ∅
    · simp [h, isClosed_closure]
    · simp [h]
  have hcl : IsClosed (⋃ i, ⋃ (_ : closure (W i) ∩ F s = ∅), closure (W i)) :=
    hloc.isClosed_iUnion hgc
  unfold constructionSet
  exact isOpen_compl_iff.2 hcl

/-- Engelking 5.1.19. In the construction of 5.1.18, applied to a locally finite family of closed
sets in a paracompact space, each closed set `F s` lies in the corresponding set `V s`. -/
theorem subset_constructionSet
    {X : Type u} [TopologicalSpace X] {S ι : Type*} (hX : IsParacompact X)
    (F : S → Set X) (hF : ∀ s, IsClosed (F s)) (hFl : LocallyFiniteFamily F)
    (H : X → Set X) (hH : ∀ x, IsNbhd x (H x))
    (hHF : ∀ x, {s | (closure (H x) ∩ F s).Nonempty}.Finite)
    (W : ι → Set X) (hW : IsOpenCover W) (hWl : LocallyFiniteFamily W)
    (hWH : IsRefinement W H) (s : S) :
    F s ⊆ constructionSet F W s := by
  have _ := hX
  have _ := hF
  have _ := hFl
  have _ := hH
  have _ := hHF
  have _ := hW
  have _ := hWl
  have _ := hWH
  intro y hy
  unfold constructionSet
  intro hmem
  obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
  obtain ⟨hP, hyc⟩ := mem_iUnion.1 hi
  have hyin : y ∈ closure (W i) ∩ F s := ⟨hyc, hy⟩
  rw [hP] at hyin
  simp at hyin

end Engelking

end I5_1_19

section I5_1_22

open Set Topology
namespace Engelking

universe u

/-- Helper: the identity `X_M → X` is continuous, since `X_M` is finer than `X`. -/
private theorem continuous_id_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X) :
    @Continuous (ModifiedSpace X M) X (modifiedSpaceTopology M) _ id :=
  continuous_def.2 fun _ hs => @isOpen_modified_of_isOpen X _ M _ hs

/-- Engelking 5.1.22. The sets `U ∪ K`, with `U` open in `X` and `K` a subset of the complement of `M`,
form a topology on `X`. -/
theorem isTopologyFamily_modifiedTopology {X : Type u} [TopologicalSpace X] (M : Set X) :
    IsTopologyFamily {W : Set X | ∃ U : Set X, IsOpen U ∧ ∃ K : Set X, K ⊆ Mᶜ ∧ W = U ∪ K} := by
  let _ := modifiedTopology M
  exact isTopologyFamily_isOpen

/-- Engelking 5.1.22. The topology of `X_M` is finer than the topology of `X`. -/
theorem finer_modifiedTopology {X : Type u} [TopologicalSpace X] (M : Set X) :
    Finer (modifiedTopology M) (inferInstance : TopologicalSpace X) := by
  intro U hU
  exact isOpen_modified_of_isOpen hU

/-- Engelking 5.1.22. The complement of `M` is open in `X_M`. -/
theorem isOpen_compl_modifiedTopology {X : Type u} [TopologicalSpace X] (M : Set X) :
    IsOpen[modifiedTopology M] Mᶜ := by
  exact ⟨∅, isOpen_empty, Mᶜ, subset_rfl, (empty_union _).symm⟩

/-- Engelking 5.1.22. Every subset of the complement of `M` is open in `X_M`. -/
theorem isOpen_subset_compl_modifiedTopology {X : Type u} [TopologicalSpace X] (M : Set X) :
    ∀ K : Set X, K ⊆ Mᶜ → IsOpen[modifiedTopology M] K := by
  intro K hK
  exact ⟨∅, isOpen_empty, K, hK, (empty_union _).symm⟩

/-- Engelking 5.1.22. The complement of `M`, as a subspace of `X_M`, is discrete. -/
theorem discreteTopology_compl_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X) :
    DiscreteTopology ↥(toModifiedSpace M '' Mᶜ) := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨y, x, hx, rfl⟩
  rw [isOpen_induced_iff]
  refine ⟨{toModifiedSpace M x}, ?_, ?_⟩
  · exact isOpen_subset_compl_modifiedTopology M {x} (singleton_subset_iff.2 hx)
  · ext ⟨z, hz⟩
    simp [Subtype.ext_iff]

/-- Engelking 5.1.22. The set `M` is closed in `X_M`. -/
theorem isClosed_self_modifiedTopology {X : Type u} [TopologicalSpace X] (M : Set X) :
    IsClosed[modifiedTopology M] M :=
  (@isOpen_compl_iff X M (modifiedTopology M)).mp (isOpen_compl_modifiedTopology M)

/-- Engelking 5.1.22. The subspace topology on `M` induced from `X_M` agrees with the one induced from `X`. -/
theorem induced_val_modifiedTopology_eq {X : Type u} [TopologicalSpace X] (M : Set X) :
    TopologicalSpace.induced (Subtype.val : M → X) (modifiedTopology M) =
      TopologicalSpace.induced (Subtype.val : M → X) (inferInstance : TopologicalSpace X) := by
  refine TopologicalSpace.ext_iff.2 fun V => ?_
  simp only [isOpen_induced_iff]
  constructor
  · rintro ⟨W, ⟨U, hU, K, hK, rfl⟩, rfl⟩
    refine ⟨U, hU, ?_⟩
    ext ⟨m, hm⟩
    show m ∈ U ↔ m ∈ U ∪ K
    constructor
    · exact fun h => Or.inl h
    · rintro (h | h)
      · exact h
      · exact absurd hm (hK h)
  · rintro ⟨U, hU, rfl⟩
    exact ⟨U, isOpen_modified_of_isOpen hU, rfl⟩

/-- Engelking 5.1.22. If `X` is a `T₀`-space, so is `X_M`. -/
theorem t0Space_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X) [T0Space X] :
    T0Space (ModifiedSpace X M) := by
  rw [t0Space_iff_inseparable]
  intro x y h
  have h' : Inseparable (id x : X) (id y : X) :=
    h.map (continuous_id_modifiedSpace (X := X) M)
  exact h'.eq

/-- Engelking 5.1.22. If `X` is a `T₁`-space, so is `X_M`. -/
theorem t1Space_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X) [T1Space X] :
    T1Space (ModifiedSpace X M) := by
  constructor
  intro x
  have hopen : @IsOpen (ModifiedSpace X M) (modifiedSpaceTopology M) ({x}ᶜ : Set X) :=
    @isOpen_modified_of_isOpen X _ M _ isOpen_compl_singleton
  exact (@isOpen_compl_iff (ModifiedSpace X M) {x} (modifiedSpaceTopology M)).mp hopen

/-- Engelking 5.1.22. If `X` is a `T₂`-space, so is `X_M`. -/
theorem t2Space_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X) [T2Space X] :
    T2Space (ModifiedSpace X M) := by
  constructor
  intro x y hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := T2Space.t2 (X := X) hxy
  exact ⟨U, V, @isOpen_modified_of_isOpen X _ M U hU, @isOpen_modified_of_isOpen X _ M V hV,
    hxU, hyV, hd⟩

/-- Engelking 5.1.22. If `X` is a regular (`T₃`) space, so is `X_M`. -/
theorem isRegularSpace_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X)
    (h : IsRegularSpace X) : IsRegularSpace (ModifiedSpace X M) := by
  obtain ⟨hT1, hreg⟩ := h
  have := hT1
  refine ⟨t1Space_modifiedSpace M, fun x F hF hx => ?_⟩
  obtain ⟨U, hU, K, hK, hFc⟩ := hF.isOpen_compl
  have hmem : ∀ y : X, y ∉ F ↔ (y ∈ U ∨ y ∈ K) := fun y => Set.ext_iff.1 hFc y
  have hUF : ∀ y : X, y ∈ U → y ∉ F := fun y hyU => (hmem y).2 (Or.inl hyU)
  by_cases hxU : x ∈ U
  · obtain ⟨V1, V2, h1, h2, hx1, hUV2, hd⟩ :=
      hreg x Uᶜ hU.isClosed_compl (fun h' => h' hxU)
    exact ⟨V1, V2, @isOpen_modified_of_isOpen X _ M _ h1, @isOpen_modified_of_isOpen X _ M _ h2,
      hx1, fun y hy => hUV2 (fun hyU => hUF y hyU hy), hd⟩
  · have hxK : x ∈ K := ((hmem x).1 hx).resolve_left hxU
    exact ⟨{x}, {x}ᶜ, isOpen_subset_compl_modifiedTopology M {x} (singleton_subset_iff.2 (hK hxK)),
      @isOpen_modified_of_isOpen X _ M _ isOpen_compl_singleton, mem_singleton x,
      fun y hy hyx => hx (mem_singleton_iff.1 hyx ▸ hy), inter_compl_self _⟩

/-- Engelking 5.1.22. If `X` is a Tychonoff (`T₃½`) space, so is `X_M`. -/
theorem isTychonoff_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X)
    (h : IsTychonoff X) : IsTychonoff (ModifiedSpace X M) := by
  classical
  obtain ⟨hT1, hfun⟩ := h
  have := hT1
  have : T1Space (ModifiedSpace X M) := t1Space_modifiedSpace M
  refine ⟨t1Space_modifiedSpace M, fun x F hF hx => ?_⟩
  obtain ⟨U, hU, K, hK, hFc⟩ := hF.isOpen_compl
  have hmem : ∀ y : X, y ∉ F ↔ (y ∈ U ∨ y ∈ K) := fun y => Set.ext_iff.1 hFc y
  have hUF : ∀ y : X, y ∈ U → y ∉ F := fun y hyU => (hmem y).2 (Or.inl hyU)
  by_cases hxU : x ∈ U
  · obtain ⟨g, hg, hg0, hg1⟩ := hfun x Uᶜ hU.isClosed_compl (fun h' => h' hxU)
    exact ⟨g, hg.comp (continuous_id_modifiedSpace M), hg0,
      fun y hy => hg1 y (fun hyU => hUF y hyU hy)⟩
  · have hxK : x ∈ K := ((hmem x).1 hx).resolve_left hxU
    have hclopen : IsClopen ({x} : Set (ModifiedSpace X M)) :=
      ⟨isClosed_singleton, isOpen_subset_compl_modifiedTopology M {x} (singleton_subset_iff.2 (hK hxK))⟩
    have hfr : ∀ a ∈ frontier ({x} : Set (ModifiedSpace X M)), (0 : unitInterval) = 1 := by
      intro a ha
      simp [hclopen.frontier_eq] at ha
    have hcont : Continuous (Set.piecewise ({x} : Set (ModifiedSpace X M))
        (fun _ => (0 : unitInterval)) (fun _ => (1 : unitInterval))) :=
      Continuous.piecewise hfr continuous_const continuous_const
    refine ⟨Set.piecewise ({x} : Set (ModifiedSpace X M)) (fun _ => (0 : unitInterval))
      (fun _ => (1 : unitInterval)), hcont, by simp [Set.piecewise], fun y hy => ?_⟩
    have hyx : y ∉ ({x} : Set (ModifiedSpace X M)) := fun hyx => hx (mem_singleton_iff.1 hyx ▸ hy)
    simp [Set.piecewise, hyx]

/-! ### A non-normal modified space

The witness is `X = (ℕ ∪ {∞}) × (D ∪ {∞})`, where `D` is an uncountable discrete set, and
`M = X ∖ {(∞, ∞)}`. The space `X` is compact Hausdorff. In `X_M` the points of `{(∞, ∞)}` are
isolated, and the sets `A = {∞} × D` and `B = ℕ × {∞}` are disjoint closed subsets of `X_M` that
cannot be separated. -/

-- LOCAL DEF: the countable discrete space `ℕ`, lifted to `Type u`.
private abbrev CNat : Type u := ULift.{u} ℕ

-- LOCAL DEF: an uncountable set, carrying the discrete topology.
private def CReal : Type u := ULift.{u} ℝ

private instance : TopologicalSpace CReal.{u} := ⊥

private instance : DiscreteTopology CReal.{u} := ⟨rfl⟩

private theorem not_countable_CReal : ¬ (Set.univ : Set CReal.{u}).Countable := by
  intro hc
  apply Cardinal.not_countable_real
  have hinj : Function.Injective (fun x : ℝ => (ULift.up.{u} x : CReal.{u})) :=
    fun x y hxy => congrArg ULift.down hxy
  have := hc.preimage hinj
  exact Set.Countable.mono (fun x _ => Set.mem_preimage.2 (Set.mem_univ _)) this

-- LOCAL DEF: the compact Hausdorff space `X = (ℕ ∪ {∞}) × (D ∪ {∞})`.
private abbrev CProd : Type u := OnePoint.{u} CNat.{u} × OnePoint.{u} CReal.{u}

-- LOCAL DEF: the point `(∞, ∞)`.
private def corner : CProd.{u} := (OnePoint.infty, OnePoint.infty)

-- LOCAL DEF: the subspace `M = X ∖ {(∞, ∞)}`.
private def CSub : Set CProd.{u} := {p | p ≠ corner.{u}}

-- LOCAL DEF: the set `A = {∞} × D`.
private def CA : Set CProd.{u} := {p | p.1 = (OnePoint.infty : OnePoint CNat.{u}) ∧ p.2 ≠ (OnePoint.infty : OnePoint CReal.{u})}

-- LOCAL DEF: the set `B = ℕ × {∞}`.
private def CB : Set CProd.{u} := {p | p.2 = (OnePoint.infty : OnePoint CReal.{u}) ∧ p.1 ≠ (OnePoint.infty : OnePoint CNat.{u})}

/-- Helper: no two open sets of `X` with `A ⊆ U`, `B ⊆ V` are disjoint. -/
private lemma no_separation_CProd (U V : Set CProd.{u}) (hU : IsOpen U) (hV : IsOpen V)
    (hAU : ∀ p : CProd.{u}, p.1 = (OnePoint.infty : OnePoint CNat.{u}) → p.2 ≠ (OnePoint.infty : OnePoint CReal.{u}) → p ∈ U)
    (hBV : ∀ p : CProd.{u}, p.2 = (OnePoint.infty : OnePoint CReal.{u}) → p.1 ≠ (OnePoint.infty : OnePoint CNat.{u}) → p ∈ V)
    (hd : U ∩ V = ∅) : False := by
  -- For each natural `k`, a neighbourhood `v k` of `∞` such that `(k, α) ∈ V` for `α ∈ v k`.
  have hVk : ∀ k : CNat.{u}, ∃ v : Set (OnePoint CReal.{u}), IsOpen v ∧ OnePoint.infty ∈ v ∧
      ∀ α : CReal.{u}, OnePoint.some α ∈ v → ((OnePoint.some k, OnePoint.some α) : CProd.{u}) ∈ V := by
    intro k
    obtain ⟨u', v', -, hv', hku, hvinf, hsub⟩ := isOpen_prod_iff.1 hV (OnePoint.some k) (OnePoint.infty : OnePoint CReal.{u})
      (hBV (OnePoint.some k, (OnePoint.infty : OnePoint CReal.{u})) rfl (OnePoint.coe_ne_infty k))
    exact ⟨v', hv', hvinf, fun α hα => hsub (Set.mk_mem_prod hku hα)⟩
  choose v hvo hvinf hvV using hVk
  -- The complements of the `v k` in `D` are finite.
  have hfin : ∀ k : CNat.{u}, ((OnePoint.some ⁻¹' v k : Set CReal.{u}))ᶜ.Finite := fun k =>
    ((OnePoint.isOpen_iff_of_mem' (hvinf k)).1 (hvo k)).1.finite_of_discrete
  have hcount : (⋃ k : CNat.{u}, ((OnePoint.some ⁻¹' v k : Set CReal.{u}))ᶜ).Countable :=
    Set.countable_iUnion fun k => (hfin k).countable
  -- Hence some `α ∈ D` lies in every `v k`.
  obtain ⟨α, hα⟩ : ∃ α : CReal.{u}, α ∉ ⋃ k : CNat.{u}, ((OnePoint.some ⁻¹' v k : Set CReal.{u}))ᶜ := by
    by_contra hcon
    push Not at hcon
    exact not_countable_CReal (Set.Countable.mono (fun α _ => hcon α) hcount)
  have hαv : ∀ k : CNat.{u}, OnePoint.some α ∈ v k := fun k => by
    by_contra h
    exact hα (Set.mem_iUnion.2 ⟨k, h⟩)
  -- A neighbourhood of `(∞, α)` in `U` contains `u × w`, with `u` a neighbourhood of `∞`.
  obtain ⟨u, w, hu, hw, huinf, hαw, hsubU⟩ := isOpen_prod_iff.1 hU (OnePoint.infty : OnePoint CNat.{u}) (OnePoint.some α)
    (hAU ((OnePoint.infty : OnePoint CNat.{u}), OnePoint.some α) rfl (OnePoint.coe_ne_infty α))
  -- Such a `u` contains some `↑k`, since `ℕ` is infinite.
  obtain ⟨k, hk⟩ : ∃ k : CNat.{u}, OnePoint.some k ∈ u := by
    by_contra hcon
    push Not at hcon
    have hcomp := ((OnePoint.isOpen_iff_of_mem' huinf).1 hu).1
    have huniv : (OnePoint.some ⁻¹' u : Set CNat.{u})ᶜ = Set.univ := by
      ext k
      exact ⟨fun _ => Set.mem_univ _, fun _ => hcon k⟩
    rw [huniv] at hcomp
    exact (Set.infinite_univ (α := CNat.{u})) hcomp.finite_of_discrete
  have h1 : ((OnePoint.some k, OnePoint.some α) : CProd.{u}) ∈ U := hsubU (Set.mk_mem_prod hk hαw)
  have h2 : ((OnePoint.some k, OnePoint.some α) : CProd.{u}) ∈ V := hvV k α (hαv k)
  have h3 : ((OnePoint.some k, OnePoint.some α) : CProd.{u}) ∈ U ∩ V := ⟨h1, h2⟩
  rw [hd] at h3
  exact h3

/-- Helper: the space `X_M` for `X = (ℕ ∪ {∞}) × (D ∪ {∞})` and `M = X ∖ {(∞, ∞)}` is not normal. -/
private lemma not_isNormal_CSub : ¬ IsNormalSpace (ModifiedSpace CProd.{u} CSub.{u}) := by
  intro h
  obtain ⟨-, hsep⟩ := h
  have hAc : IsClosed[modifiedTopology CSub.{u}] CA.{u} := by
    refine (@isOpen_compl_iff CProd.{u} CA.{u} (modifiedTopology CSub.{u})).1 ?_
    refine ⟨{p | p.1 ≠ (OnePoint.infty : OnePoint CNat.{u})}, isOpen_ne.preimage continuous_fst,
      {corner.{u}}, ?_, ?_⟩
    · exact Set.singleton_subset_iff.2 fun h => h rfl
    · ext ⟨a, b⟩
      by_cases ha : a = OnePoint.infty <;> by_cases hb : b = OnePoint.infty <;>
        simp [CA, corner, ha, hb]
  have hBc : IsClosed[modifiedTopology CSub.{u}] CB.{u} := by
    refine (@isOpen_compl_iff CProd.{u} CB.{u} (modifiedTopology CSub.{u})).1 ?_
    refine ⟨{p | p.2 ≠ (OnePoint.infty : OnePoint CReal.{u})}, isOpen_ne.preimage continuous_snd,
      {corner.{u}}, ?_, ?_⟩
    · exact Set.singleton_subset_iff.2 fun h => h rfl
    · ext ⟨a, b⟩
      by_cases ha : a = OnePoint.infty <;> by_cases hb : b = OnePoint.infty <;>
        simp [CB, corner, ha, hb]
  have hdisj : CA.{u} ∩ CB.{u} = ∅ := by
    ext ⟨a, b⟩
    simp only [CA, CB, Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false]
    rintro ⟨⟨_, h2⟩, ⟨h3, _⟩⟩
    exact h2 h3
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hsep CA.{u} CB.{u} hAc hBc hdisj
  obtain ⟨U1, hU1, K1, hK1, rfl⟩ := hU
  obtain ⟨V1, hV1, K2, hK2, rfl⟩ := hV
  have hAU' : ∀ p : CProd.{u}, p.1 = (OnePoint.infty : OnePoint CNat.{u}) → p.2 ≠ (OnePoint.infty : OnePoint CReal.{u}) → p ∈ U1 := by
    intro p h1 h2
    rcases hAU (show p ∈ CA.{u} from ⟨h1, h2⟩) with h | h
    · exact h
    · exact (hK1 h (fun e => h2 (congrArg Prod.snd e))).elim
  have hBV' : ∀ p : CProd.{u}, p.2 = (OnePoint.infty : OnePoint CReal.{u}) → p.1 ≠ (OnePoint.infty : OnePoint CNat.{u}) → p ∈ V1 := by
    intro p h1 h2
    rcases hBV (show p ∈ CB.{u} from ⟨h1, h2⟩) with h | h
    · exact h
    · exact (hK2 h (fun e => h2 (congrArg Prod.fst e))).elim
  have hd : U1 ∩ V1 = ∅ := by
    rw [Set.eq_empty_iff_forall_notMem] at hUV ⊢
    intro p hp
    exact hUV p ⟨Or.inl hp.1, Or.inl hp.2⟩
  exact no_separation_CProd U1 V1 hU1 hV1 hAU' hBV' hd

/-- Helper: the compact Hausdorff space `X` above is normal. -/
private lemma isNormal_CProd : IsNormalSpace CProd.{u} :=
  isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 5.1.22. Normality is not preserved by `X ↦ X_M`: there is a normal space `X` and a subset `M`
such that `X_M` is not normal. -/
theorem not_forall_isNormalSpace_modifiedSpace :
    ¬ ∀ (X : Type u) [TopologicalSpace X] (M : Set X),
      IsNormalSpace X → IsNormalSpace (ModifiedSpace X M) := by
  intro h
  exact not_isNormal_CSub (h CProd.{u} CSub.{u} isNormal_CProd)

/-- Engelking 5.1.22. Normality is not preserved by `X ↦ X_M` even for compact `X`: there is a compact
(Hausdorff, in Engelking's sense) space `X` and a subset `M` such that `X_M` is not normal. -/
theorem not_forall_isCompactSpace_modifiedSpace_isNormalSpace :
    ¬ ∀ (X : Type u) [TopologicalSpace X] (M : Set X),
      Engelking.IsCompactSpace X → IsNormalSpace (ModifiedSpace X M) := by
  intro h
  exact not_isNormal_CSub (h CProd.{u} CSub.{u} ⟨inferInstance, inferInstance⟩)

/-- Engelking 5.1.22. The modified topology is in general different from the original one: for the real
line with the universe lifted to `u`, some `M` gives a topology `X_M` different from that of `X`. -/
theorem exists_modifiedTopology_ne_inferInstance :
    ∃ M : Set (ULift.{u} ℝ),
      modifiedTopology M ≠ (inferInstance : TopologicalSpace (ULift.{u} ℝ)) := by
  refine ⟨∅, fun h => ?_⟩
  have hopen : IsOpen[modifiedTopology (∅ : Set (ULift.{u} ℝ))] ({0} : Set (ULift.{u} ℝ)) :=
    isOpen_subset_compl_modifiedTopology _ {0} (by simp)
  rw [h] at hopen
  exact not_isOpen_singleton (0 : ULift.{u} ℝ) hopen

end Engelking

end I5_1_22

section I5_1_D_X_M_normal

open Set Topology
namespace Engelking

universe u

/-- A subset of the complement of `M` is open in `X_M`. -/
private lemma isOpen_modified_of_subset_compl {X : Type u} [TopologicalSpace X] {M K : Set X}
    (hK : K ⊆ Mᶜ) : IsOpen[modifiedTopology M] K :=
  ⟨∅, isOpen_empty, K, hK, (empty_union K).symm⟩

/-- An open set of `X` intersected with an open set of `X_M` is open in `X_M`. -/
private lemma isOpen_modified_inter {X : Type u} [TopologicalSpace X] {M U S : Set X}
    (hU : IsOpen U) (hS : IsOpen[modifiedTopology M] S) : IsOpen[modifiedTopology M] (U ∩ S) := by
  obtain ⟨W, hW, K, hK, rfl⟩ := hS
  refine ⟨U ∩ W, hU.inter hW, U ∩ K, fun x hx => hK hx.2, ?_⟩
  ext x
  simp only [mem_inter_iff, mem_union]
  tauto

/-- A union of two open sets of `X_M` is open in `X_M`. -/
private lemma isOpen_modified_union {X : Type u} [TopologicalSpace X] {M S T : Set X}
    (hS : IsOpen[modifiedTopology M] S) (hT : IsOpen[modifiedTopology M] T) :
    IsOpen[modifiedTopology M] (S ∪ T) := by
  obtain ⟨W1, hW1, K1, hK1, rfl⟩ := hS
  obtain ⟨W2, hW2, K2, hK2, rfl⟩ := hT
  refine ⟨W1 ∪ W2, hW1.union hW2, K1 ∪ K2, union_subset hK1 hK2, ?_⟩
  ext x
  simp only [mem_union]
  tauto

/-- The complement of a closed set of `X_M` is open in `X_M`. -/
private lemma isOpen_compl_of_isClosed_modified {X : Type u} [TopologicalSpace X] {M B : Set X}
    (hB : IsClosed[modifiedTopology M] B) : IsOpen[modifiedTopology M] Bᶜ :=
  (@isOpen_compl_iff X B (modifiedTopology M)).mpr hB

/-- A closed set of `X_M` meets `M` in a set that is closed in the subspace `M`. -/
private lemma isClosed_preimage_val_of_isClosed {X : Type u} [TopologicalSpace X] {M A : Set X}
    (hA : IsClosed[modifiedTopology M] A) : IsClosed (Subtype.val ⁻¹' A : Set M) := by
  have hc : IsOpen[modifiedTopology M] Aᶜ := (@isOpen_compl_iff X A (modifiedTopology M)).mpr hA
  obtain ⟨U, hU, K, hK, hW⟩ := hc
  have hKe : (Subtype.val ⁻¹' K : Set M) = ∅ := by
    ext ⟨x, hx⟩
    simp only [mem_preimage, mem_empty_iff_false, iff_false]
    exact fun hxK => hK hxK hx
  have hpre : (Subtype.val ⁻¹' Aᶜ : Set M) = Subtype.val ⁻¹' U := by
    rw [hW, preimage_union, hKe, union_empty]
  rw [← isOpen_compl_iff, ← preimage_compl, hpre]
  exact hU.preimage continuous_subtypeVal

/-- If `X` is `T₁`, then so is `X_M`. -/
private lemma t1Space_modified {X : Type u} [TopologicalSpace X] (M : Set X) [T1Space X] :
    T1Space (ModifiedSpace X M) := by
  have hopen : ∀ x : X, IsOpen ({x}ᶜ : Set X) := fun x => isOpen_compl_singleton
  exact ⟨fun x => isOpen_compl_iff.mp (isOpen_modified_of_isOpen (M := M) (hopen x))⟩

/-- Core of 5.1.D.X_M-normal, stated in the underlying set `X`. -/
private lemma separate_closed_modified {X : Type u} [TopologicalSpace X] {M A B : Set X}
    (hA : IsClosed[modifiedTopology M] A) (hB : IsClosed[modifiedTopology M] B) (hd : A ∩ B = ∅)
    (hM : ∀ A₁ B₁ : Set M, IsClosed A₁ → IsClosed B₁ → A₁ ∩ B₁ = ∅ →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Subtype.val '' A₁ ⊆ U ∧ Subtype.val '' B₁ ⊆ V ∧
        U ∩ V = ∅) :
    ∃ U V : Set X, IsOpen[modifiedTopology M] U ∧ IsOpen[modifiedTopology M] V ∧
      A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  have hdisj : Disjoint A B := disjoint_iff_inter_eq_empty.2 hd
  obtain ⟨U0, V0, hU0, hV0, hAU0, hBV0, hUV0⟩ :=
    hM (Subtype.val ⁻¹' A) (Subtype.val ⁻¹' B) (isClosed_preimage_val_of_isClosed hA)
      (isClosed_preimage_val_of_isClosed hB)
      (by rw [← preimage_inter, hd, preimage_empty])
  have hUV' : Disjoint U0 V0 := disjoint_iff_inter_eq_empty.2 hUV0
  have hAU : ∀ a, a ∈ A → ∀ _ : a ∈ M, a ∈ U0 := fun a ha haM =>
    hAU0 (mem_image_of_mem Subtype.val (show (⟨a, haM⟩ : M) ∈ Subtype.val ⁻¹' A from ha))
  have hBV : ∀ b, b ∈ B → ∀ _ : b ∈ M, b ∈ V0 := fun b hb hbM =>
    hBV0 (mem_image_of_mem Subtype.val (show (⟨b, hbM⟩ : M) ∈ Subtype.val ⁻¹' B from hb))
  refine ⟨(U0 ∩ Bᶜ) ∪ (A ∩ Mᶜ), (V0 ∩ Aᶜ) ∪ (B ∩ Mᶜ), ?_, ?_, ?_, ?_, ?_⟩
  · exact isOpen_modified_union (isOpen_modified_inter hU0 (isOpen_compl_of_isClosed_modified hB))
      (isOpen_modified_of_subset_compl inter_subset_right)
  · exact isOpen_modified_union (isOpen_modified_inter hV0 (isOpen_compl_of_isClosed_modified hA))
      (isOpen_modified_of_subset_compl inter_subset_right)
  · intro a ha
    by_cases haM : a ∈ M
    · exact Or.inl ⟨hAU a ha haM, fun haB => disjoint_left.1 hdisj ha haB⟩
    · exact Or.inr ⟨ha, haM⟩
  · intro b hb
    by_cases hbM : b ∈ M
    · exact Or.inl ⟨hBV b hb hbM, fun hbA => disjoint_right.1 hdisj hb hbA⟩
    · exact Or.inr ⟨hb, hbM⟩
  · rw [← disjoint_iff_inter_eq_empty, disjoint_left]
    rintro x (⟨hxU, hxBc⟩ | ⟨hxA, _⟩) (⟨hxV, hxAc⟩ | ⟨hxB, _⟩)
    · exact disjoint_left.1 hUV' hxU hxV
    · exact hxBc hxB
    · exact hxAc hxA
    · exact disjoint_left.1 hdisj hxA hxB

/-- Engelking 5.1.D.X_M-normal. If `X` is a `T₁`-space and any two disjoint closed subsets of the
subspace `M` can be separated in `X` by disjoint open sets, then the modified space `X_M` is normal. -/
theorem isNormalSpace_modifiedSpace_of_separated_closed_subsets
    {X : Type u} [TopologicalSpace X] {M : Set X} (hX : T1Space X)
    (hM : ∀ A₁ B₁ : Set M, IsClosed A₁ → IsClosed B₁ → A₁ ∩ B₁ = ∅ →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Subtype.val '' A₁ ⊆ U ∧ Subtype.val '' B₁ ⊆ V ∧
        U ∩ V = ∅) :
    IsNormalSpace (ModifiedSpace X M) := by
  have _ := hX
  refine ⟨t1Space_modified M, fun A B hA hB hd => ?_⟩
  exact separate_closed_modified (X := X) (M := M) (A := A) (B := B) hA hB hd hM

/-- Engelking 5.1.D.X_M-normal (in particular). If `X` is normal and `M` is a closed subspace of `X`,
then the modified space `X_M` is normal. -/
theorem isNormalSpace_modifiedSpace_of_isNormalSpace_of_isClosed
    {X : Type u} [TopologicalSpace X] {M : Set X} (hX : IsNormalSpace X) (hM : IsClosed M) :
    IsNormalSpace (ModifiedSpace X M) := by
  obtain ⟨hT1, hsep⟩ := hX
  refine isNormalSpace_modifiedSpace_of_separated_closed_subsets hT1 ?_
  intro A₁ B₁ hA₁ hB₁ hd
  have hA₁' : IsClosed (Subtype.val '' A₁ : Set X) := hM.isClosedMap_subtypeVal A₁ hA₁
  have hB₁' : IsClosed (Subtype.val '' B₁ : Set X) := hM.isClosedMap_subtypeVal B₁ hB₁
  have hdisj : Subtype.val '' A₁ ∩ Subtype.val '' B₁ = ∅ := by
    rw [← Set.image_inter Subtype.val_injective, hd, Set.image_empty]
  exact hsep _ _ hA₁' hB₁' hdisj

end Engelking

end I5_1_D_X_M_normal

section I5_1_24

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.24. In a Lindelöf space, a locally finite indexed family of nonempty sets has a
countable index set. -/
theorem countable_index_of_locallyFiniteFamily_of_isLindelofSpace
    {X : Type u} [TopologicalSpace X] {S : Type u} (hX : IsLindelofSpace X)
    {A : S → Set X} (hA : LocallyFiniteFamily A) (hne : ∀ s, (A s).Nonempty) :
    Countable S := by
  -- Each point has a neighbourhood meeting only finitely many members of the family.
  have hLF : LocallyFinite A := locallyFiniteFamily_iff.1 hA
  choose U hUnhds hUfin using hLF
  -- The interiors of these neighbourhoods form an open cover of `X`.
  have hcov : IsOpenCover (fun x : X => interior (U x)) := by
    refine ⟨eq_univ_of_forall fun y => ?_, fun x => isOpen_interior⟩
    exact mem_iUnion.2 ⟨y, mem_interior_iff_mem_nhds.2 (hUnhds y)⟩
  -- Pass to a countable subcover.
  have hH : HasCountableOpenSubcovers X := hX.2
  obtain ⟨T, hTc, hTcov⟩ := hH (fun x : X => interior (U x)) hcov
  -- Every index is caught by one of the finitely many members meeting some `U x`, `x ∈ T`.
  have hsub : (univ : Set S) ⊆ ⋃ x ∈ T, {s | (A s ∩ U x).Nonempty} := by
    intro s _
    obtain ⟨a, ha⟩ := hne s
    have haU : a ∈ ⋃ x ∈ T, interior (U x) := by
      rw [hTcov]
      exact mem_univ a
    obtain ⟨x, hxT, hax⟩ := mem_iUnion₂.1 haU
    exact mem_iUnion₂.2 ⟨x, hxT, show (A s ∩ U x).Nonempty from ⟨a, ha, interior_subset hax⟩⟩
  have hfin : (⋃ x ∈ T, {s | (A s ∩ U x).Nonempty}).Countable :=
    hTc.biUnion fun x _ => (hUfin x).countable
  exact Set.countable_univ_iff.1 (Set.Countable.mono hsub hfin)

/-- Engelking 5.1.24, for an unindexed family. In a Lindelöf space, a locally finite family of
nonempty sets is countable. -/
theorem countable_of_locallyFiniteSet_of_isLindelofSpace
    {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X)
    {𝓐 : Set (Set X)} (hA : LocallyFiniteSet 𝓐) (hne : ∀ A ∈ 𝓐, A.Nonempty) :
    𝓐.Countable :=
  Set.countable_coe_iff.1
    (countable_index_of_locallyFiniteFamily_of_isLindelofSpace hX hA
      (fun A : 𝓐 => hne A.1 A.2))

end Engelking

end I5_1_24

section I5_1_7

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.7. In the situation of the proof of 5.1.6, if the locally finite cover by sets
`A t` is made of open sets, then for each index `σ` the union `V σ` of the sets `A t` with `s t = σ`
is open. -/
theorem isOpen_fiberUnion_of_isOpen {X : Type u} [TopologicalSpace X] {S T : Type u}
    (s : T → S) (A : T → Set X) (hA_open : ∀ t, IsOpen (A t)) (hA_cover : ⋃ t, A t = univ) :
    ∀ σ : S, IsOpen (⋃ t ∈ {t | s t = σ}, A t) := by
  -- The cover property is not needed: a union of open sets is open.
  have _ := hA_cover
  intro σ
  exact isOpen_biUnion fun t _ => hA_open t

/-- Engelking 5.1.7. In the situation of the proof of 5.1.6, if the locally finite cover by sets
`A t` is made of open sets, then for each index `σ` the closure of the union `V σ` of the sets
`A t` with `s t = σ` is the union of the closures of those sets. -/
theorem closure_fiberUnion_eq_iUnion_closure_of_locallyFinite {X : Type u} [TopologicalSpace X]
    {S T : Type u} (s : T → S) (A : T → Set X) (hA_open : ∀ t, IsOpen (A t))
    (hA_cover : ⋃ t, A t = univ) (hA_lf : LocallyFiniteFamily A) :
    ∀ σ : S, closure (⋃ t ∈ {t | s t = σ}, A t) = ⋃ t ∈ {t | s t = σ}, closure (A t) := by
  have _ := hA_open
  have _ := hA_cover
  intro σ
  -- The subfamily indexed by the fibre over `σ` is locally finite, since preimages of finite sets
  -- under the inclusion of the fibre are finite.
  have hsub : LocallyFiniteFamily (fun t : {t // s t = σ} => A t.1) := by
    intro x
    obtain ⟨N, hN, hfin⟩ := hA_lf x
    exact ⟨N, hN, Set.Finite.preimage Subtype.val_injective.injOn hfin⟩
  have h1 := closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily _ hsub
  have e1 : (⋃ t ∈ {t | s t = σ}, A t) = ⋃ t : {t // s t = σ}, A t.1 := by
    ext x
    simp
  have e2 : (⋃ t ∈ {t | s t = σ}, closure (A t)) = ⋃ t : {t // s t = σ}, closure (A t.1) := by
    ext x
    simp
  rw [e1, e2]
  exact h1

/-- Engelking 5.1.7. In a paracompact space, every open cover indexed by `S` has a locally finite
open cover indexed by the same `S` whose members have closures inside the corresponding members of
the given cover. -/
theorem exists_locallyFinite_open_cover_closure_subset {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) {S : Type u} (U : S → Set X) (hU_open : ∀ s, IsOpen (U s))
    (hU_cover : ⋃ s, U s = univ) :
    ∃ V : S → Set X, (∀ s, IsOpen (V s)) ∧ (⋃ s, V s = univ) ∧ LocallyFiniteFamily V ∧
      ∀ s, closure (V s) ⊆ U s := by
  -- Engelking's paracompact spaces are Hausdorff, hence normal and regular.
  have hPC : ParacompactSpace X := (isParacompact_iff.1 hX).2
  have hT2 : T2Space X := (isParacompact_iff.1 hX).1
  have : NormalSpace X := NormalSpace.of_paracompactSpace_r1Space
  have hReg : RegularSpace X := inferInstance
  -- Regularity: every point has an open neighbourhood whose closure lies in some member of `U`.
  have hpt : ∀ x : X, ∃ σ : S, ∃ V : Set X, x ∈ V ∧ IsOpen V ∧ closure V ⊆ U σ := by
    intro x
    obtain ⟨σ, hσ⟩ := mem_iUnion.1 (show x ∈ ⋃ σ, U σ from by rw [hU_cover]; exact mem_univ x)
    obtain ⟨V, ⟨hxV, hVo⟩, hcl⟩ := (hasBasis_opens_closure x).mem_iff.1 ((hU_open σ).mem_nhds hσ)
    exact ⟨σ, V, hxV, hVo, hcl⟩
  choose σ V hxV hVo hcl using hpt
  have hVcov : IsOpenCover V := by
    unfold IsOpenCover IsCover
    exact ⟨eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hxV x⟩, hVo⟩
  -- Take a locally finite open refinement `{B t}` of the open cover `{V x}_{x ∈ X}`.
  obtain ⟨T, B, hBo, hBref, hBlf⟩ := (hX.2 : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ LocallyFiniteFamily B)
    X V hVcov
  unfold IsRefinement at hBref
  choose r hr using hBref
  -- Each `closure (B t)` lies in `U (σ (r t))`.
  have hBcl : ∀ t, closure (B t) ⊆ U (σ (r t)) := fun t =>
    (closure_mono (hr t)).trans (hcl (r t))
  refine ⟨fun τ => ⋃ t ∈ {t | σ (r t) = τ}, B t, ?_, ?_, ?_, ?_⟩
  · -- Each fibre union is open.
    exact isOpen_fiberUnion_of_isOpen (fun t => σ (r t)) B hBo.2 hBo.1
  · -- The fibre unions cover `X`.
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hBo.1 x
    exact mem_iUnion.2 ⟨σ (r t), mem_iUnion₂.2 ⟨t, rfl, ht⟩⟩
  · -- Local finiteness: only the indices `σ (r t)` with `t` near a point can meet a neighbourhood.
    intro x
    obtain ⟨N, hN, hfin⟩ := hBlf x
    refine ⟨N, hN, (hfin.image (fun t => σ (r t))).subset ?_⟩
    rintro τ ⟨y, hyN, hy⟩
    obtain ⟨t, ht, hyt⟩ := mem_iUnion₂.1 hy
    exact ⟨t, ⟨y, hyN, hyt⟩, ht⟩
  · -- The closure of each fibre union is the union of the closures, which lies in `U τ`.
    intro τ
    have h2 := closure_fiberUnion_eq_iUnion_closure_of_locallyFinite (fun t => σ (r t)) B hBo.2
      hBo.1 hBlf τ
    rw [h2]
    refine iUnion₂_subset fun t ht => ?_
    have ht' : σ (r t) = τ := ht
    have := hBcl t
    rw [ht'] at this
    exact this

end Engelking

end I5_1_7

section I5_1_25

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.25. A paracompact space which contains a dense subspace with the Lindelöf property
is itself a Lindelöf space. -/
theorem isLindelofSpace_of_isParacompact_dense_lindelof_subspace {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (A : Set X) (hA : Dense A) (hAL : IsLindelofSpace ↥A) :
    IsLindelofSpace X := by
  -- A paracompact space is Hausdorff and normal, hence regular.
  obtain ⟨hT2, hPC⟩ := isParacompact_iff.1 hX
  have : T2Space X := hT2
  have : ParacompactSpace X := hPC
  have : NormalSpace X := NormalSpace.of_paracompactSpace_r1Space
  refine ⟨isRegularSpace_iff_t3Space.2 (by infer_instance), ?_⟩
  intro S U hU
  -- Step 1: a locally finite open shrinking `{V s}` with `closure (V s) ⊆ U s` (5.1.7).
  obtain ⟨V, _, hVcov, hVlf, hVcl⟩ :=
    exists_locallyFinite_open_cover_closure_subset hX U hU.2 hU.1
  -- Step 2: the indices `s` whose members meet `A` form a countable set (5.1.24 in the
  -- Lindelöf subspace `A`, where the traces `A ∩ V s` are locally finite and nonempty).
  have hLFA : LocallyFinite
      (fun s : {s : S // (A ∩ V s).Nonempty} => (Subtype.val ⁻¹' V s.1 : Set ↥A)) := by
    intro x
    obtain ⟨t, ht, hfin⟩ := locallyFiniteFamily_iff.1 hVlf (x : X)
    refine ⟨Subtype.val ⁻¹' t, continuous_subtypeVal.continuousAt.preimage_mem_nhds ht, ?_⟩
    refine (Set.Finite.preimage Subtype.val_injective.injOn hfin).subset ?_
    intro p hp
    obtain ⟨y, hyV, hyt⟩ := hp
    show (V p.1 ∩ t).Nonempty
    exact ⟨y.1, hyV, hyt⟩
  have hne : ∀ s : {s : S // (A ∩ V s).Nonempty},
      (Subtype.val ⁻¹' V s.1 : Set ↥A).Nonempty := by
    rintro ⟨s, a, ha⟩
    exact ⟨⟨a, ha.1⟩, ha.2⟩
  have hcount : Countable {s : S // (A ∩ V s).Nonempty} :=
    countable_index_of_locallyFiniteFamily_of_isLindelofSpace hAL (locallyFiniteFamily_iff.2 hLFA) hne
  have := hcount
  -- Step 3: the union of the members meeting `A` contains `A`.
  have hAsub : A ⊆ ⋃ s : {s : S // (A ∩ V s).Nonempty}, V s.1 := by
    intro a ha
    have hav : a ∈ ⋃ s, V s := by
      rw [hVcov]
      exact mem_univ a
    obtain ⟨s, has⟩ := mem_iUnion.1 hav
    exact mem_iUnion.2 ⟨⟨s, a, ha, has⟩, has⟩
  -- Step 4: closure commutes with this (locally finite) union, by Engelking 1.1.11.
  have hLF' : LocallyFiniteFamily (fun s : {s : S // (A ∩ V s).Nonempty} => V s.1) := by
    intro x
    obtain ⟨U', hU', hfin⟩ := hVlf x
    exact ⟨U', hU', (Set.Finite.preimage Subtype.val_injective.injOn hfin).subset fun s hs => hs⟩
  have hcl : closure (⋃ s : {s : S // (A ∩ V s).Nonempty}, V s.1)
      = ⋃ s : {s : S // (A ∩ V s).Nonempty}, closure (V s.1) :=
    closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily _ hLF'
  -- Step 5: `X = closure A` lies in the union of closures, which lies in the union of the `U s`.
  refine ⟨Set.range (Subtype.val : {s : S // (A ∩ V s).Nonempty} → S), Set.countable_range _, ?_⟩
  rw [Set.biUnion_range]
  refine eq_univ_of_forall fun x => ?_
  have hxU : x ∈ closure (⋃ s : {s : S // (A ∩ V s).Nonempty}, V s.1) :=
    closure_mono hAsub (hA x)
  rw [hcl] at hxU
  obtain ⟨s, hs⟩ := mem_iUnion.1 hxU
  exact mem_iUnion.2 ⟨s, hVcl s.1 hs⟩

end Engelking

end I5_1_25

section I5_1_26

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.26. A separable paracompact space is a Lindelöf space. -/
theorem isLindelofSpace_of_separable_of_isParacompact
    {X : Type u} [TopologicalSpace X] (hS : Separable X) (hP : IsParacompact X) :
    IsLindelofSpace X := by
  -- A separable space has a countable dense set `A`.
  have : TopologicalSpace.SeparableSpace X := separable_iff.1 hS
  obtain ⟨A, hAc, hAd⟩ := TopologicalSpace.exists_countable_dense X
  -- A paracompact space is T2 and paracompact, hence normal and regular.
  obtain ⟨hT2, hPC⟩ := isParacompact_iff.1 hP
  have : T2Space X := hT2
  have : ParacompactSpace X := hPC
  have : NormalSpace X := NormalSpace.of_paracompactSpace_r1Space
  have : T3Space X := inferInstance
  -- The countable dense set `A` is Lindelöf as a subspace (countable spaces are Lindelöf).
  have : Countable A := hAc.to_subtype
  have hAL : IsLindelofSpace A := isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩
  -- Engelking 5.1.25 applies to the dense Lindelöf subspace `A`.
  exact isLindelofSpace_of_isParacompact_dense_lindelof_subspace hP A hAd hAL

end Engelking

end I5_1_26

section I5_1_4

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.4. In a paracompact space, if each point of a closed set `B` can be separated from a
closed set `A` by a pair of disjoint open sets (one containing `A`, one containing the point), then the
whole of `B` and the whole of `A` can be separated by a pair of disjoint open sets. -/
theorem exists_open_separation_of_isParacompact {X : Type u} [TopologicalSpace X] (hX : IsParacompact X)
    (A B : Set X) (hA : IsClosed A) (hB : IsClosed B)
    (hsep : ∀ x ∈ B, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ x ∈ V ∧ U ∩ V = ∅) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  classical
  -- Closedness of `A` is not needed for this argument.
  have _hAclosed : IsClosed A := hA
  obtain ⟨-, hpara⟩ := hX
  -- Choose, for each point of `B`, its pair of open sets `U x`, `V x`.
  have hsep' : ∀ x : B, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ (x : X) ∈ V ∧ U ∩ V = ∅ :=
    fun x => hsep x x.2
  choose U V hUo hVo hAU hxV hUV using hsep'
  -- The open cover `{V_x}_{x ∈ B} ∪ {X \ B}`, indexed by `Option B`.
  let C : Option B → Set X := fun o => Option.elim o Bᶜ V
  have hCo : IsOpenCover C := by
    refine ⟨Set.eq_univ_of_forall fun y => ?_, fun o => ?_⟩
    · simp only [mem_iUnion]
      by_cases hy : y ∈ B
      · exact ⟨some ⟨y, hy⟩, hxV ⟨y, hy⟩⟩
      · exact ⟨none, hy⟩
    · rcases o with _ | x
      · exact hB.isOpen_compl
      · exact hVo x
  -- Take a locally finite open refinement `{W_t}_{t ∈ T}`.
  obtain ⟨T, W, hWc, hR, hlf⟩ := hpara (Option B) C hCo
  have hlf' : LocallyFinite W := locallyFiniteFamily_iff.1 hlf
  -- Every `W t` meeting `B` lies inside some `V x`, since it cannot lie inside `X \ B`.
  have hkey : ∀ t, (B ∩ W t).Nonempty → ∃ x : B, W t ⊆ V x := by
    intro t ht
    obtain ⟨o, ho⟩ := hR t
    rcases o with _ | x
    · obtain ⟨y, hyB, hyW⟩ := ht
      have hyn : y ∉ B := ho hyW
      exact absurd hyB hyn
    · exact ⟨x, ho⟩
  -- Discard the sets `W t` not meeting `B`.
  obtain ⟨W', hW'1, hW'2⟩ : ∃ W' : T → Set X, (∀ t, (B ∩ W t).Nonempty → W' t = W t) ∧
      (∀ t, ¬ (B ∩ W t).Nonempty → W' t = ∅) :=
    ⟨fun t => if (B ∩ W t).Nonempty then W t else ∅, fun t h => by simp [h], fun t h => by simp [h]⟩
  have hW'sub : ∀ t, W' t ⊆ W t := by
    intro t
    by_cases h : (B ∩ W t).Nonempty
    · rw [hW'1 t h]
    · rw [hW'2 t h]
      exact Set.empty_subset _
  have hW'open : ∀ t, IsOpen (W' t) := by
    intro t
    by_cases h : (B ∩ W t).Nonempty
    · rw [hW'1 t h]
      exact hWc.2 t
    · rw [hW'2 t h]
      exact isOpen_empty
  -- The sets `W' t` still cover `B`.
  have hW'cov : ∀ y ∈ B, ∃ t, y ∈ W' t := by
    intro y hy
    have hyU : y ∈ ⋃ s, W s := by
      rw [hWc.1]
      trivial
    obtain ⟨t, ht⟩ := mem_iUnion.1 hyU
    exact ⟨t, by rw [hW'1 t ⟨y, hy, ht⟩]; exact ht⟩
  -- No `W' t` meets `A` in its closure.
  have hAcl : ∀ t, ∀ y ∈ A, y ∉ closure (W' t) := by
    intro t y hyA hycl
    by_cases h : (B ∩ W t).Nonempty
    · rw [hW'1 t h] at hycl
      obtain ⟨x, hx⟩ := hkey t h
      have hyV : y ∈ closure (V x) := closure_mono hx hycl
      have hne : (closure (V x) ∩ U x).Nonempty := ⟨y, hyV, hAU x hyA⟩
      rw [closure_inter_open_nonempty_iff (hUo x)] at hne
      obtain ⟨z, hzV, hzU⟩ := hne
      have hz : z ∈ U x ∩ V x := ⟨hzU, hzV⟩
      simp [hUV x] at hz
    · rw [hW'2 t h] at hycl
      simp at hycl
  have hlfW' : LocallyFinite W' := hlf'.subset hW'sub
  have hclosed : IsClosed (⋃ t, closure (W' t)) :=
    hlfW'.closure.isClosed_iUnion fun t => isClosed_closure
  refine ⟨(⋃ t, closure (W' t))ᶜ, ⋃ t, W' t, hclosed.isOpen_compl, isOpen_iUnion hW'open, ?_, ?_, ?_⟩
  · intro y hyA hyF
    obtain ⟨t, ht⟩ := mem_iUnion.1 hyF
    exact hAcl t y hyA ht
  · intro y hy
    obtain ⟨t, ht⟩ := hW'cov y hy
    exact mem_iUnion.2 ⟨t, ht⟩
  · ext y
    constructor
    · rintro ⟨hyU, hyV⟩
      obtain ⟨t, ht⟩ := mem_iUnion.1 hyV
      exact hyU (mem_iUnion.2 ⟨t, subset_closure ht⟩)
    · intro h
      simp at h

end Engelking

end I5_1_4

section I5_1_5

open Set Topology
namespace Engelking

universe u

/-- Helper: a closed set and a point outside it are separated by disjoint open sets in a
paracompact space. Apply 5.1.4 with the one-point set `{x}` as `A` and the closed set `F` as `B`,
then swap the roles of the two open sets. -/
private theorem separate_closed_point_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (F : Set X) (hF : IsClosed F) (x : X) (hx : x ∉ F) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ F ⊆ U ∧ x ∈ V ∧ U ∩ V = ∅ := by
  have : T2Space X := hX.1
  have hsep : ∀ y ∈ F, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ {x} ⊆ U ∧ y ∈ V ∧ U ∩ V = ∅ := by
    intro y hy
    have hne : x ≠ y := fun h => hx (h ▸ hy)
    obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := t2_separation hne
    exact ⟨u, v, hu, hv, singleton_subset_iff.2 hxu, hyv, disjoint_iff_inter_eq_empty.1 hd⟩
  obtain ⟨U, V, hU, hV, hxU, hFV, hUV⟩ :=
    exists_open_separation_of_isParacompact hX {x} F isClosed_singleton hF hsep
  exact ⟨V, U, hV, hU, hFV, singleton_subset_iff.1 hxU, by rw [inter_comm]; exact hUV⟩

/-- Engelking 5.1.5. Every paracompact space is normal, in the book's sense of normality, which
includes the T₁ axiom. -/
theorem isNormalSpace_of_isParacompact {X : Type u} [TopologicalSpace X] (h : IsParacompact X) :
    IsNormalSpace X := by
  have : T2Space X := h.1
  refine isNormalSpace_iff.2 ⟨inferInstance, ⟨fun A B hA hB hd => ?_⟩⟩
  have hsep : ∀ x ∈ B, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ x ∈ V ∧ U ∩ V = ∅ := by
    intro x hx
    have hxA : x ∉ A := fun hxA => Set.disjoint_left.1 hd hxA hx
    exact separate_closed_point_of_isParacompact h A hA x hxA
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    exists_open_separation_of_isParacompact h A B hA hB hsep
  exact ⟨U, V, hU, hV, hAU, hBV, disjoint_iff_inter_eq_empty.2 hUV⟩

end Engelking

end I5_1_5

section I5_1_D_XM_hereditarily_paracompact

open Set Topology
namespace Engelking

universe u

/-- A metrizable space is paracompact (Stone's theorem, via Mathlib's pseudo-EMetric version). -/
private theorem paracompactSpace_of_metrizable' (Z : Type u) [TopologicalSpace Z]
    [TopologicalSpace.MetrizableSpace Z] : ParacompactSpace Z := by
  let _ : MetricSpace Z := TopologicalSpace.metrizableSpaceMetric Z
  exact Metric.instParacompactSpace

/-- Engelking 5.1.D.XM-hereditarily-paracompact. A metrizable space is hereditarily paracompact (the
parenthetical example in the item). -/
theorem isHereditarilyParacompact_of_metrizableSpace {X : Type u} [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] : IsHereditarilyParacompact X := by
  rw [isHereditarilyParacompact_iff]
  intro M
  rw [isParacompact_iff]
  exact ⟨inferInstance, paracompactSpace_of_metrizable' M⟩

/-- An open set of `X` is open in `X_M` (as a set of the type `X_M`). -/
private theorem isOpen_mod' {X : Type u} [TopologicalSpace X] {M V : Set X} (h : IsOpen V) :
    @IsOpen (ModifiedSpace X M) (modifiedSpaceTopology M) V := by
  show IsOpen[modifiedTopology M] V
  exact isOpen_modified_of_isOpen h

/-- Every subset of `X ∖ M` is open in `X_M`. -/
private theorem isOpen_mod_of_subset_compl {X : Type u} [TopologicalSpace X] {M K : Set X}
    (hK : K ⊆ Mᶜ) : @IsOpen (ModifiedSpace X M) (modifiedSpaceTopology M) K :=
  (⟨∅, isOpen_empty, K, hK, (empty_union K).symm⟩ : IsOpen[modifiedTopology M] K)

/-- `X_M` is Hausdorff when `X` is. -/
private theorem t2Space_modified' {X : Type u} [TopologicalSpace X] [T2Space X] (M : Set X) :
    T2Space (ModifiedSpace X M) := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := t2_separation (X := X) hxy
  exact ⟨u, v, isOpen_mod' hu, isOpen_mod' hv, hxu, hyv, huv⟩

/-- Core argument: if every subset of `X` is paracompact, then every subspace `A` of `X_M` is
paracompact (as a space in its own right). This is the book's argument for `X_M` with `A` in place of
`X`: refine the open cover on the open set `W` in `X` and add singletons for the points outside `W`. -/
private theorem paracompactSpace_subtype_modified {X : Type u} [TopologicalSpace X] (M : Set X)
    (hX : ∀ B : Set X, ParacompactSpace ↥B) (A : Set (ModifiedSpace X M)) :
    ParacompactSpace ↥A := by
  constructor
  intro ι s hs hcov
  have hrep : ∀ i, ∃ U K : Set X, IsOpen U ∧ K ⊆ Mᶜ ∧
      ∀ a : ↥A, a ∈ s i ↔ (a.1 : X) ∈ U ∪ K := by
    intro i
    obtain ⟨t, ht, hts⟩ := isOpen_induced_iff.1 (hs i)
    obtain ⟨U, hU, K, hK, rfl⟩ := ht
    exact ⟨U, K, hU, hK, fun a => by rw [← hts]; exact Iff.rfl⟩
  choose U K hU hK hsUK using hrep
  obtain ⟨W, hWdef⟩ : ∃ W : Set X, W = ⋃ i, U i := ⟨_, rfl⟩
  have hmemW : ∀ x, x ∈ W ↔ ∃ i, x ∈ U i := by
    intro x
    rw [hWdef, mem_iUnion]
  have hUW : ∀ i, U i ⊆ W := fun i x hx => (hmemW x).2 ⟨i, hx⟩
  have hW : IsOpen W := by
    rw [hWdef]
    exact isOpen_iUnion hU
  -- A point of `A` outside `W` lies in some `K i`, hence outside `M`.
  have hnotM : ∀ a : ↥A, (a.1 : X) ∉ W → (a.1 : X) ∉ M := by
    intro a haW haM
    obtain ⟨i, hi⟩ := mem_iUnion.1 (show a ∈ ⋃ i, s i by rw [hcov]; exact mem_univ _)
    rcases (hsUK i a).1 hi with h | h
    · exact haW (hUW i h)
    · exact hK i h haM
  -- Refine the cover of the open set `W` inside the paracompact space `W`.
  have hVo : ∀ i, IsOpen (Subtype.val ⁻¹' U i : Set ↥W) :=
    fun i => (hU i).preimage continuous_subtypeVal
  have hVc : (⋃ i, (Subtype.val ⁻¹' U i : Set ↥W)) = univ := by
    refine eq_univ_of_forall fun p => ?_
    obtain ⟨i, hi⟩ := (hmemW p.1).1 p.2
    exact mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨κ, z, hzo, hzc, hzl, hzr⟩ := (hX W).locallyFinite_refinement ι _ hVo hVc
  choose O hO hOz using fun j => isOpen_induced_iff.1 (hzo j)
  choose I hI using hzr
  refine ⟨κ ⊕ {a : ↥A // (a.1 : X) ∉ W},
    Sum.elim (fun j => Subtype.val ⁻¹' (O j ∩ W))
      (fun a0 : {a : ↥A // (a.1 : X) ∉ W} => Subtype.val ⁻¹' {(a0.1.1 : X)}), ?_, ?_, ?_, ?_⟩
  · -- openness
    rintro (j | a0)
    · exact (isOpen_mod' (X := X) (M := M) ((hO j).inter hW)).preimage continuous_subtypeVal
    · exact (isOpen_mod_of_subset_compl (X := X) (singleton_subset_iff.2 (hnotM a0.1 a0.2))).preimage
        continuous_subtypeVal
  · -- covering
    refine eq_univ_of_forall fun y => ?_
    by_cases hy : (y.1 : X) ∈ W
    · obtain ⟨j, hj⟩ := mem_iUnion.1 (show (⟨y.1, hy⟩ : ↥W) ∈ ⋃ j, z j by rw [hzc]; exact mem_univ _)
      rw [← hOz j] at hj
      exact mem_iUnion.2 ⟨Sum.inl j, ⟨hj, hy⟩⟩
    · exact mem_iUnion.2 ⟨Sum.inr ⟨y, hy⟩, rfl⟩
  · -- local finiteness
    intro y
    by_cases hy : (y.1 : X) ∈ W
    · obtain ⟨t, ht, hfin⟩ := hzl ⟨y.1, hy⟩
      obtain ⟨u, hu, hut⟩ := (mem_nhds_subtype W ⟨y.1, hy⟩ t).1 ht
      obtain ⟨O', hO'u, hO'o, hO'y⟩ := mem_nhds_iff.1 hu
      have hVopen : IsOpen (Subtype.val ⁻¹' (O' ∩ W) : Set ↥A) :=
        (isOpen_mod' (X := X) (M := M) (hO'o.inter hW)).preimage continuous_subtypeVal
      refine ⟨Subtype.val ⁻¹' (O' ∩ W), hVopen.mem_nhds ⟨hO'y, hy⟩, ?_⟩
      refine (hfin.image Sum.inl).subset ?_
      rintro (j | a0) ⟨a, ha1, ha2⟩
      · simp only [Set.mem_preimage, Sum.elim_inl] at ha1 ha2
        refine ⟨j, ⟨⟨a.1, ha1.2⟩, ?_, hut (hO'u ha2.1)⟩, rfl⟩
        rw [← hOz j]
        exact ha1.1
      · simp only [Set.mem_preimage, Set.mem_singleton_iff, Sum.elim_inr] at ha1 ha2
        have hW' : (a0.1.1 : X) ∈ W := by
          rw [← ha1]
          exact ha2.2
        exact absurd hW' a0.2
    · have hVopen : IsOpen (Subtype.val ⁻¹' {(y.1 : X)} : Set ↥A) :=
        (isOpen_mod_of_subset_compl (X := X) (singleton_subset_iff.2 (hnotM y hy))).preimage
          continuous_subtypeVal
      refine ⟨Subtype.val ⁻¹' {(y.1 : X)}, hVopen.mem_nhds (mem_singleton _), ?_⟩
      refine (Set.finite_singleton (Sum.inr ⟨y, hy⟩)).subset ?_
      rintro (j | a0) ⟨a, ha1, ha2⟩
      · simp only [Set.mem_preimage, Set.mem_singleton_iff, Sum.elim_inl] at ha1 ha2
        have hyW : (y.1 : X) ∈ W := by
          rw [← ha2]
          exact ha1.2
        exact absurd hyW hy
      · simp only [Set.mem_preimage, Set.mem_singleton_iff, Sum.elim_inr] at ha1 ha2
        have h1 : (a0.1.1 : X) = y.1 := ha1.symm.trans ha2
        have h3 : a0 = ⟨y, hy⟩ := Subtype.ext (Subtype.ext h1)
        rw [h3]
        exact mem_singleton _
  · -- refinement
    rintro (j | a0)
    · refine ⟨I j, fun a ha => ?_⟩
      simp only [Set.mem_preimage, Sum.elim_inl] at ha
      have hpz : (⟨a.1, ha.2⟩ : ↥W) ∈ z j := by
        rw [← hOz j]
        exact ha.1
      exact (hsUK (I j) a).2 (mem_union_left _ (hI j hpz))
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (show a0.1 ∈ ⋃ i, s i by rw [hcov]; exact mem_univ _)
      have hKi : (a0.1.1 : X) ∈ K i := by
        rcases (hsUK i a0.1).1 hi with h | h
        · exact absurd (hUW i h) a0.2
        · exact h
      refine ⟨i, fun a ha => ?_⟩
      simp only [Set.mem_preimage, Set.mem_singleton_iff, Sum.elim_inr] at ha
      exact (hsUK i a).2 (mem_union_right _ (by rw [ha]; exact hKi))

/-- Engelking 5.1.D.XM-hereditarily-paracompact. If `X` is hereditarily paracompact, then for every
`M ⊆ X` the modified space `X_M` is hereditarily paracompact. -/
theorem isHereditarilyParacompact_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X)
    (hX : IsHereditarilyParacompact X) : IsHereditarilyParacompact (ModifiedSpace X M) := by
  have hX' : ∀ B : Set X, ParacompactSpace ↥B := fun B =>
    (isParacompact_iff.1 (isHereditarilyParacompact_iff.1 hX B)).2
  have : T2Space X := by
    have : T2Space ↥(univ : Set X) :=
      (isParacompact_iff.1 (isHereditarilyParacompact_iff.1 hX univ)).1
    exact Homeomorph.t2Space (Homeomorph.Set.univ X)
  rw [isHereditarilyParacompact_iff]
  intro A
  rw [isParacompact_iff]
  have := t2Space_modified' M
  exact ⟨inferInstance, paracompactSpace_subtype_modified M hX' A⟩

end Engelking

end I5_1_D_XM_hereditarily_paracompact

section I5_1_32

open Set Topology
namespace Engelking

-- LOCAL DEF: the space `ℙ` of irrationals, defined in this file only.
/-- Engelking 5.1.32. The space `ℙ` of irrational numbers, as a subspace of `ℝ`
(the complement of the rationals, which are the set `M` of the Michael line). -/
abbrev Irrationals : Type := ↥((Set.range (Rat.cast : ℚ → ℝ))ᶜ : Set ℝ)

/-- The underlying real number of a point of the Michael line (the identity on points). -/
private abbrev mlToReal (x : MichaelLine) : ℝ := x

/-- The identity `X_M → X` is continuous, since `X_M` is finer than `X`. -/
private theorem continuous_modified_val {X : Type} [TopologicalSpace X] (M : Set X) :
    @Continuous (ModifiedSpace X M) X (modifiedSpaceTopology M) _ id :=
  continuous_def.2 fun _ hS => @isOpen_modified_of_isOpen X _ M _ hS

private theorem continuous_michaelLine_val :
    @Continuous MichaelLine ℝ (modifiedSpaceTopology (Set.range (Rat.cast : ℚ → ℝ))) _ mlToReal :=
  continuous_modified_val (Set.range (Rat.cast : ℚ → ℝ))

private theorem continuous_irrationals_val : Continuous (Subtype.val : Irrationals → ℝ) :=
  continuous_subtypeVal

/-- The rationals form a closed subset of the Michael line. -/
private theorem isClosed_michaelLine_rat :
    IsClosed {x : MichaelLine | mlToReal x ∈ (Set.range (Rat.cast : ℚ → ℝ))} :=
  isClosed_self_modifiedTopology (Set.range (Rat.cast : ℚ → ℝ))

/-- Engelking 5.1.32. The Michael line `X = ℝ_ℚ` is hereditarily paracompact. The book obtains this
from Example 5.1.22 (the modified topology `X_M` with `M = ℚ`). -/
theorem michaelLine_isHereditarilyParacompact : IsHereditarilyParacompact MichaelLine := by
  exact isHereditarilyParacompact_modifiedSpace _ (isHereditarilyParacompact_of_metrizableSpace (X := ℝ))

/-- Core of the book's argument. If `U` is open in `X × Y` and contains the diagonal `A`, then some
point `(q, y)` with `q` rational lies in the closure of `U`. -/
private theorem exists_rat_mem_closure_of_diagonal_subset (U : Set (MichaelLine × Irrationals))
    (hU : IsOpen U) (hA : ∀ y : Irrationals, (toMichaelLine y.1, y) ∈ U) :
    ∃ (q : ℚ) (y : Irrationals), (toMichaelLine (q : ℝ), y) ∈ closure U := by
  -- For each irrational `y`, a neighbourhood `P y` in `ℙ` such that `{y} × P y ⊆ U`.
  have hP : ∀ y : Irrationals, ∃ P : Set Irrationals, IsOpen P ∧ y ∈ P ∧
      ∀ z ∈ P, (toMichaelLine y.1, z) ∈ U := by
    intro y
    obtain ⟨u, v, -, hv, hau, hyv, huv⟩ := isOpen_prod_iff.1 hU _ _ (hA y)
    exact ⟨v, hv, hyv, fun z hz => huv (mk_mem_prod hau hz)⟩
  choose P hPo hPy hPU using hP
  have : Nonempty Irrationals := ⟨⟨√2, irrational_sqrt_two⟩⟩
  -- A dense sequence `p` in `ℙ`, and for each `y` an index `idx y` with `p (idx y) ∈ P y`.
  obtain ⟨p, hp⟩ := TopologicalSpace.exists_dense_seq Irrationals
  have hidx : ∀ y : Irrationals, ∃ i : ℕ, p i ∈ P y := by
    intro y
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := Dense.exists_mem_open hp (hPo y) ⟨y, hPy y⟩
    exact ⟨i, hi⟩
  choose idx hidx' using hidx
  -- The sets `P_i = {y : idx y = i}` (viewed in `ℝ`) and their closures; `ℝ` is the union of the
  -- closures together with the singletons of rationals, so by Baire one has interior.
  let S : ℕ → Set ℝ := fun i => Subtype.val '' {y : Irrationals | idx y = i}
  let F : ℚ ⊕ ℕ → Set ℝ :=
    Sum.elim (fun q : ℚ => ({(q : ℝ)} : Set ℝ)) (fun i => closure (S i))
  have hFc : ∀ j, IsClosed (F j) := by
    rintro (q | i)
    · exact isClosed_singleton
    · exact isClosed_closure
  have hFU : ⋃ j, F j = univ := by
    refine eq_univ_of_forall fun x => ?_
    by_cases hx : x ∈ Set.range (Rat.cast : ℚ → ℝ)
    · obtain ⟨q, rfl⟩ := hx
      exact mem_iUnion.2 ⟨Sum.inl q, rfl⟩
    · exact mem_iUnion.2 ⟨Sum.inr (idx ⟨x, hx⟩), subset_closure ⟨⟨x, hx⟩, rfl, rfl⟩⟩
  obtain ⟨j, hj⟩ := nonempty_interior_of_iUnion_of_closed hFc hFU
  rcases j with q | i
  · exfalso
    obtain ⟨x, hx⟩ := hj
    have hx' : x ∈ interior ({(q : ℝ)} : Set ℝ) := hx
    rw [interior_singleton] at hx'
    exact hx'
  · obtain ⟨_, ⟨q, rfl⟩, hq⟩ := Dense.exists_mem_open Rat.denseRange_cast isOpen_interior hj
    have hqS : (q : ℝ) ∈ closure (S i) := interior_subset hq
    refine ⟨q, p i, ?_⟩
    rw [mem_closure_iff_nhds]
    intro t ht
    rw [nhds_prod_eq, Filter.mem_prod_iff] at ht
    obtain ⟨s, hs, r, hr, hsr⟩ := ht
    obtain ⟨O, hOs, hOo, hqO⟩ := mem_nhds_iff.1 hs
    obtain ⟨V, hVo, K, hK, hOeq⟩ := (isOpen_michaelLine_iff O).1 hOo
    have hUO : ∀ z : ℝ, z ∈ V → toMichaelLine z ∈ O := fun z hz => by
      rw [hOeq]
      exact Or.inl hz
    have hqV : (q : ℝ) ∈ V := by
      rw [hOeq] at hqO
      rcases hqO with h | h
      · exact h
      · exact (hK h ⟨q, rfl⟩).elim
    obtain ⟨x, hxV, hxS⟩ := mem_closure_iff_nhds.1 hqS V (hVo.mem_nhds hqV)
    obtain ⟨y, hyi, rfl⟩ := hxS
    have hyi' : idx y = i := hyi
    have hsmem : toMichaelLine y.1 ∈ s := hOs (hUO _ hxV)
    have hPmem : p i ∈ P y := by
      have h := hidx' y
      rw [hyi'] at h
      exact h
    have hmemU : (toMichaelLine y.1, p i) ∈ U := hPU y (p i) hPmem
    exact ⟨(toMichaelLine y.1, p i), hsr (mk_mem_prod hsmem (mem_of_mem_nhds hr)), hmemU⟩

/-- Engelking 5.1.32. The product of the Michael line with the irrationals is not normal. -/
theorem not_isNormalSpace_michaelLine_prod_irrationals :
    ¬ IsNormalSpace (MichaelLine × Irrationals) := by
  intro hN
  have hf : Continuous (fun p : MichaelLine × Irrationals => mlToReal p.1) :=
    continuous_michaelLine_val.comp continuous_fst
  have hg : Continuous (fun p : MichaelLine × Irrationals => (p.2 : ℝ)) :=
    continuous_irrationals_val.comp continuous_snd
  have hAc : IsClosed {p : MichaelLine × Irrationals | mlToReal p.1 = (p.2 : ℝ)} :=
    isClosed_eq hf hg
  have hBc : IsClosed
      {p : MichaelLine × Irrationals | mlToReal p.1 ∈ Set.range (Rat.cast : ℚ → ℝ)} :=
    isClosed_michaelLine_rat.preimage continuous_fst
  have hdisj : {p : MichaelLine × Irrationals | mlToReal p.1 = (p.2 : ℝ)} ∩
      {p : MichaelLine × Irrationals | mlToReal p.1 ∈ Set.range (Rat.cast : ℚ → ℝ)} = ∅ := by
    ext p
    constructor
    · rintro ⟨hA, hB⟩
      have hA' : mlToReal p.1 = (p.2 : ℝ) := hA
      have hB' : mlToReal p.1 ∈ Set.range (Rat.cast : ℚ → ℝ) := hB
      exact absurd (by rw [← hA']; exact hB' : (p.2 : ℝ) ∈ Set.range (Rat.cast : ℚ → ℝ)) p.2.2
    · intro h
      exact h.elim
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hN.2 _ _ hAc hBc hdisj
  have hA : ∀ y : Irrationals, (toMichaelLine y.1, y) ∈ U := fun y =>
    hAU (show (toMichaelLine y.1, y) ∈
      {p : MichaelLine × Irrationals | mlToReal p.1 = (p.2 : ℝ)} from rfl)
  obtain ⟨q, y, hmem⟩ := exists_rat_mem_closure_of_diagonal_subset U hU hA
  obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 hmem V hV
    (hBV (show (toMichaelLine (q : ℝ), y) ∈
      {p : MichaelLine × Irrationals | mlToReal p.1 ∈ Set.range (Rat.cast : ℚ → ℝ)} from ⟨q, rfl⟩))
  have hz : z ∈ U ∩ V := ⟨hzU, hzV⟩
  simp [hUV] at hz

end Engelking

end I5_1_32

section I5_1_35

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a continuous closed map with compact fibres whose codomain is paracompact has a
paracompact domain (the locally finite part of the book's argument). -/
private theorem paracompactSpace_of_perfect {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hcm : IsClosedMapping f)
    (hfib : ∀ y : Y, IsCompact (f ⁻¹' {y})) (hY : ParacompactSpace Y) : ParacompactSpace X := by
  refine ⟨fun ι s hs hcov => ?_⟩
  -- each fibre is covered by finitely many of the sets `s i`
  have hS : ∀ y : Y, ∃ F : Finset ι, f ⁻¹' {y} ⊆ ⋃ i ∈ F, s i := fun y =>
    (hfib y).elim_finite_subcover s hs (fun x _ => by rw [hcov]; exact mem_univ x)
  choose S hS using hS
  -- by 1.4.13, a neighbourhood of `y` whose preimage lies in the finite union over `S y`
  have hV : ∀ y : Y, ∃ V : Set Y, IsNbhd y V ∧ f ⁻¹' V ⊆ ⋃ i ∈ S y, s i := fun y =>
    (isClosedMapping_iff_forall_nbhd_preimage_subset hf).1 hcm y _
      (isOpen_biUnion fun i _ => hs i) (hS y)
  choose V hV using hV
  have hVo : ∀ y, IsOpen (V y) := fun y => (hV y).1.1
  have hVcov : ⋃ y, V y = univ := eq_univ_of_forall fun y => mem_iUnion.2 ⟨y, (hV y).1.2⟩
  -- a locally finite open refinement of `{V y}` in `Y`
  obtain ⟨β, W, hWo, hWcov, hWf, hWV⟩ := hY.locallyFinite_refinement Y V hVo hVcov
  choose yb hyb using hWV
  refine ⟨Σ b : β, ↥(S (yb b)), fun p => f ⁻¹' (W p.1) ∩ s p.2.1, ?_, ?_, ?_, ?_⟩
  · exact fun p => ((hWo p.1).preimage hf).inter (hs _)
  · refine eq_univ_of_forall fun x => ?_
    have hx : f x ∈ ⋃ b, W b := by rw [hWcov]; exact mem_univ _
    obtain ⟨b, hb⟩ := mem_iUnion.1 hx
    have hxS : x ∈ ⋃ i ∈ S (yb b), s i := (hV (yb b)).2 (hyb b hb)
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 hxS
    exact mem_iUnion.2 ⟨⟨b, ⟨i, hi⟩⟩, ⟨hb, hxi⟩⟩
  · intro x
    obtain ⟨N, hN, hNf⟩ := hWf (f x)
    refine ⟨f ⁻¹' N, hf.continuousAt.preimage_mem_nhds hN, ?_⟩
    refine (hNf.biUnion fun b _ => Set.finite_range (Sigma.mk b)).subset ?_
    rintro ⟨b, i⟩ ⟨z, ⟨⟨hzW, _⟩, hzN⟩⟩
    exact mem_iUnion₂.2 ⟨b, ⟨f z, hzW, hzN⟩, ⟨i, rfl⟩⟩
  · exact fun p => ⟨p.2.1, Set.inter_subset_right⟩

/-- Engelking 5.1.35. Paracompactness is an inverse invariant of perfect mappings: if `f` is a perfect
mapping of `X` onto a paracompact space `Y`, then `X` is paracompact. -/
theorem isInverseInvariantOf_isParacompact_perfectMappingClass :
    IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsParacompact X) perfectMappingClass := by
  intro X Y _ _ f hf hcont _ hY
  obtain ⟨hT2, hcm, hfib⟩ := hf
  exact isParacompact_iff.2 ⟨hT2, paracompactSpace_of_perfect hcont hcm hfib (isParacompact_iff.1 hY).2⟩

end Engelking

end I5_1_35

section I5_2_1

open Set Topology
namespace Engelking

universe u


/-- (i) to (ii): reindex a countable cover by `ℕ` using `ULift`, then group the refinement by index. -/
private theorem cp_imp_ii {X : Type u} [TopologicalSpace X] (h : IsCountablyParacompact X) :
    ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i := by
  intro U hU
  have hU' : ∀ x, ∃ n, x ∈ U n := isCover_iff_forall_exists.1 hU.1
  have hcov : IsOpenCover (fun i : ULift.{u} ℕ => U i.down) :=
    ⟨isCover_iff_forall_exists.2 fun x => by
      obtain ⟨n, hn⟩ := hU' x
      exact ⟨ULift.up n, hn⟩, fun i => hU.2 i.down⟩
  obtain ⟨T, B, hB, href, hlf⟩ := h.2 (ULift.{u} ℕ) inferInstance _ hcov
  choose f hf using href
  refine ⟨fun n => ⋃ t, ⋃ (_ : (f t).down = n), B t, ⟨?_, ?_⟩, ?_, ?_⟩
  · refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hB.1 x
    exact ⟨(f t).down, mem_iUnion.2 ⟨t, mem_iUnion.2 ⟨rfl, ht⟩⟩⟩
  · intro n
    exact isOpen_iUnion fun t => isOpen_iUnion fun _ => hB.2 t
  · intro x
    obtain ⟨W, hW, hfin⟩ := hlf x
    refine ⟨W, hW, (hfin.image fun t => (f t).down).subset ?_⟩
    intro n hn
    obtain ⟨y, hyW, hyV⟩ := hn
    simp only [mem_iUnion] at hyV
    obtain ⟨t, htn, hyB⟩ := hyV
    exact ⟨t, ⟨y, hyW, hyB⟩, htn⟩
  · intro n y hy
    obtain ⟨t, ht⟩ := mem_iUnion.1 hy
    obtain ⟨htn, hyB⟩ := mem_iUnion.1 ht
    subst htn
    exact hf t hyB

/-- (ii) to (i): a countable cover indexed by `S` is refined by the `ℕ`-indexed one, pulled back along
an injection `S → ℕ`. -/
private theorem ii_imp_cp {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i) :
    IsCountablyParacompact X := by
  refine ⟨inferInstance, fun S hS A hA => ?_⟩
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  let U' : ℕ → Set X := fun n => ⋃ s, ⋃ (_ : e s = n), A s
  have hU'o : ∀ n, IsOpen (U' n) := fun n => isOpen_iUnion fun s => isOpen_iUnion fun _ => hA.2 s
  have hU'c : IsCover U' := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hA.1 x
    exact ⟨e s, mem_iUnion.2 ⟨s, mem_iUnion.2 ⟨rfl, hs⟩⟩⟩
  obtain ⟨V, hVc, hVlf, hVU⟩ := h U' ⟨hU'c, hU'o⟩
  refine ⟨S, fun s => V (e s) ∩ A s, ⟨?_, ?_⟩, fun s => ⟨s, inter_subset_right⟩, ?_⟩
  · refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨n, hn⟩ := isCover_iff_forall_exists.1 hVc.1 x
    obtain ⟨s, hs⟩ := mem_iUnion.1 (hVU n hn)
    obtain ⟨hes, hxA⟩ := mem_iUnion.1 hs
    refine ⟨s, ?_, hxA⟩
    rw [hes]
    exact hn
  · intro s
    exact (hVc.2 (e s)).inter (hA.2 s)
  · intro x
    obtain ⟨W, hW, hfin⟩ := hVlf x
    refine ⟨W, hW, (hfin.preimage he.injOn).subset fun s hs => ?_⟩
    obtain ⟨y, hyW, hyV, -⟩ := hs
    show (W ∩ V (e s)).Nonempty
    exact ⟨y, hyW, hyV⟩

/-- (ii) to (iii). -/
private theorem ii_imp_iii {X : Type u} [TopologicalSpace X]
    (h : ∀ U : ℕ → Set X, IsOpenCover U →
      ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i) :
    ∀ W : ℕ → Set X, Monotone W → (∀ i, IsOpen (W i)) → IsCover W →
      ∃ F : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋃ i, interior (F i) = univ := by
  intro W hW hWo hWc
  obtain ⟨V, hV, hVlf, hVW⟩ := h W ⟨hWc, hWo⟩
  have hVc : IsCover V := hV.1
  have hVo : ∀ j, IsOpen (V j) := hV.2
  refine ⟨fun i => (⋃ j ∈ Ioi i, V j)ᶜ, ?_, ?_, ?_⟩
  · intro i
    exact isClosed_compl_iff.2 (isOpen_biUnion fun j _ => hVo j)
  · intro i x hx
    obtain ⟨j, hxj⟩ := isCover_iff_forall_exists.1 hVc x
    have hji : j ≤ i := by
      by_contra hc
      exact hx (mem_biUnion (mem_Ioi.2 (not_le.1 hc)) hxj)
    exact hW hji (hVW j hxj)
  · refine eq_univ_iff_forall.2 fun x => ?_
    obtain ⟨U, ⟨hUo, hxU⟩, hfin⟩ := hVlf x
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine mem_iUnion.2 ⟨N, ?_⟩
    have hsub : U ⊆ (⋃ j ∈ Ioi N, V j)ᶜ := by
      intro y hy hyV
      obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 hyV
      have hjS : j ∈ {s | (U ∩ V s).Nonempty} := ⟨y, hy, hyj⟩
      have hjN : j ≤ N := hN hjS
      exact absurd hjN (not_le.2 (mem_Ioi.1 hj))
    exact interior_maximal hsub hUo hxU

/-- (iii) to (ii): the book's construction of `V_i = U_i \ ⋃_{j<i} F_j`. -/
private theorem iii_imp_ii {X : Type u} [TopologicalSpace X]
    (h : ∀ W : ℕ → Set X, Monotone W → (∀ i, IsOpen (W i)) → IsCover W →
      ∃ F : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋃ i, interior (F i) = univ)
    (U : ℕ → Set X) (hU : IsOpenCover U) :
    ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i := by
  classical
  have hWmono : Monotone (fun i => ⋃ j ∈ Iic i, U j) := by
    intro a b hab x hx
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
    exact mem_iUnion₂.2 ⟨j, (mem_Iic.2 ((mem_Iic.1 hj).trans hab)), hxj⟩
  have hWo : ∀ i, IsOpen (⋃ j ∈ Iic i, U j) := fun i => isOpen_biUnion fun j _ => hU.2 j
  have hWc : IsCover (fun i => ⋃ j ∈ Iic i, U j) := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨j, hj⟩ := isCover_iff_forall_exists.1 hU.1 x
    exact ⟨j, mem_iUnion₂.2 ⟨j, mem_Iic.2 le_rfl, hj⟩⟩
  obtain ⟨F, hFc, hFW, hFint⟩ := h _ hWmono hWo hWc
  refine ⟨fun i => U i ∩ (⋃ j ∈ Iio i, F j)ᶜ, ⟨?_, ?_⟩, ?_, ?_⟩
  · refine isCover_iff_forall_exists.2 fun x => ?_
    have hex : ∃ i, x ∈ U i := isCover_iff_forall_exists.1 hU.1 x
    refine ⟨Nat.find hex, ⟨Nat.find_spec hex, fun hx => ?_⟩⟩
    obtain ⟨j, hj, hxF⟩ := mem_iUnion₂.1 hx
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 (hFW j hxF)
    exact Nat.find_min hex (lt_of_le_of_lt (mem_Iic.1 hk) (mem_Iio.1 hj)) hxk
  · intro i
    exact (hU.2 i).inter ((Set.finite_Iio i).isClosed_biUnion fun j _ => hFc j).isOpen_compl
  · intro x
    have hx : x ∈ ⋃ i, interior (F i) := by
      rw [hFint]
      exact mem_univ x
    obtain ⟨j, hxj⟩ := mem_iUnion.1 hx
    refine ⟨interior (F j), And.intro isOpen_interior hxj,
      (Set.finite_Iic j).subset fun i hi => ?_⟩
    obtain ⟨y, hy1, hy2⟩ := hi
    show i ∈ Iic j
    rw [mem_Iic]
    by_contra hlt
    exact hy2.2 (mem_iUnion₂.2 ⟨j, mem_Iio.2 (not_le.1 hlt), interior_subset hy1⟩)
  · intro i
    exact inter_subset_left

/-- (iii) to (iv): pass to complements, and apply (iii) to the increasing open sets `(F i)ᶜ`. -/
private theorem iii_imp_iv {X : Type u} [TopologicalSpace X]
    (h : ∀ W : ℕ → Set X, Monotone W → (∀ i, IsOpen (W i)) → IsCover W →
      ∃ F : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋃ i, interior (F i) = univ) :
    ∀ F : ℕ → Set X, Antitone F → (∀ i, IsClosed (F i)) → ⋂ i, F i = ∅ →
      ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋂ i, closure (W i) = ∅ := by
  intro F hFa hFc hFe
  have hW : Monotone (fun i => (F i)ᶜ) := fun a b hab => compl_subset_compl.2 (hFa hab)
  have hWo : ∀ i, IsOpen ((F i)ᶜ) := fun i => (hFc i).isOpen_compl
  have hWc : IsCover (fun i => (F i)ᶜ) := by
    show ⋃ i, (F i)ᶜ = univ
    rw [← compl_iInter, hFe, compl_empty]
  obtain ⟨G, hGc, hGW, hGint⟩ := h _ hW hWo hWc
  refine ⟨fun i => (G i)ᶜ, fun i => (hGc i).isOpen_compl, fun i x hx hg => hGW i hg hx, ?_⟩
  simp only [closure_compl]
  rw [← compl_iUnion, hGint, compl_univ]

/-- (iv) to (iii): pass to complements, and apply (iv) to the decreasing closed sets `(W i)ᶜ`. -/
private theorem iv_imp_iii {X : Type u} [TopologicalSpace X]
    (h : ∀ F : ℕ → Set X, Antitone F → (∀ i, IsClosed (F i)) → ⋂ i, F i = ∅ →
      ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋂ i, closure (W i) = ∅) :
    ∀ W : ℕ → Set X, Monotone W → (∀ i, IsOpen (W i)) → IsCover W →
      ∃ F : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋃ i, interior (F i) = univ := by
  intro W hWm hWo hWc
  have hFa : Antitone (fun i => (W i)ᶜ) := fun a b hab => compl_subset_compl.2 (hWm hab)
  have hWc' : ⋃ i, W i = univ := hWc
  have hempty : ⋂ i, (W i)ᶜ = ∅ := by
    rw [← compl_iUnion, hWc', compl_univ]
  obtain ⟨G, hGo, hFG, hcl⟩ := h _ hFa (fun i => (hWo i).isClosed_compl) hempty
  refine ⟨fun i => (G i)ᶜ, fun i => isClosed_compl_iff.2 (hGo i),
    fun i x hx => by_contra fun hw => hx (hFG i hw), ?_⟩
  simp only [interior_compl]
  rw [← compl_iInter, hcl, compl_empty]

/-- Engelking 5.2.1. For a Hausdorff space `X`, the following are equivalent: (i) `X` is countably
paracompact; (ii) every countable open cover of `X` has a locally finite open cover `V` such that each
`V i` lies in `U i`; (iii) for every increasing sequence `W` of open sets covering `X`, there are closed sets
`F i ⊆ W i` whose interiors cover `X`; (iv) for every decreasing sequence `F` of closed sets with empty
intersection, there are open sets `W i ⊇ F i` whose closures have empty intersection. -/
theorem countablyParacompact_tfae {X : Type u} [TopologicalSpace X] [T2Space X] :
    List.TFAE
      [ IsCountablyParacompact X,
        ∀ U : ℕ → Set X, IsOpenCover U →
          ∃ V : ℕ → Set X, IsOpenCover V ∧ LocallyFiniteFamily V ∧ ∀ i, V i ⊆ U i,
        ∀ W : ℕ → Set X, Monotone W → (∀ i, IsOpen (W i)) → IsCover W →
          ∃ F : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋃ i, interior (F i) = univ,
        ∀ F : ℕ → Set X, Antitone F → (∀ i, IsClosed (F i)) → ⋂ i, F i = ∅ →
          ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋂ i, closure (W i) = ∅ ] := by
  tfae_have 1 → 2 := cp_imp_ii
  tfae_have 2 → 3 := ii_imp_iii
  tfae_have 3 → 2 := iii_imp_ii
  tfae_have 2 → 1 := ii_imp_cp
  tfae_have 3 → 4 := iii_imp_iv
  tfae_have 4 → 3 := iv_imp_iii
  tfae_finish

end Engelking

end I5_2_1

section I5_2_2

open Set Topology
namespace Engelking

universe u

/-- Helper: in a countably paracompact space, every countable open cover `G` (indexed by `ℕ`) has a
locally finite open shrinking `V n ⊆ G n` that still covers the space. -/
private theorem cp_locallyFinite_shrink {X : Type u} [TopologicalSpace X]
    (hcp : IsCountablyParacompact X) (G : ℕ → Set X) (hGo : ∀ n, IsOpen (G n))
    (hGc : ⋃ n, G n = univ) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (∀ n, V n ⊆ G n) ∧ (⋃ n, V n = univ) ∧
      ∀ x, {n | x ∈ V n}.Finite := by
  have hcovA : (⋃ k : ULift.{u} ℕ, G k.down) = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ n, G n := by rw [hGc]; exact mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨ULift.up n, hn⟩
  have hA : IsOpenCover (fun k : ULift.{u} ℕ => G k.down) :=
    ⟨hcovA, fun k => hGo k.down⟩
  obtain ⟨T, B, hBcov, hBref, hBlf⟩ :=
    hcp.2 (ULift.{u} ℕ) inferInstance (fun k : ULift.{u} ℕ => G k.down) hA
  have hBU : ⋃ t, B t = univ := hBcov.1
  have hBo : ∀ t, IsOpen (B t) := hBcov.2
  have hk' : ∀ t, ∃ s : ULift.{u} ℕ, B t ⊆ G s.down := hBref
  choose k hk using hk'
  refine ⟨fun n => ⋃ (t : T) (_ : (k t).down = n), B t,
    fun n => isOpen_iUnion fun t => isOpen_iUnion fun _ => hBo t, ?_, ?_, ?_⟩
  · intro n
    dsimp only
    refine iUnion_subset fun t => iUnion_subset fun (h : (k t).down = n) => ?_
    rw [← h]
    exact hk t
  · dsimp only
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ t, B t := by rw [hBU]; exact mem_univ x
    obtain ⟨t, ht⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨(k t).down, mem_iUnion.2 ⟨t, mem_iUnion.2 ⟨rfl, ht⟩⟩⟩
  · intro x
    obtain ⟨U, hU, hfin⟩ := hBlf x
    refine (hfin.image (fun t => (k t).down)).subset ?_
    intro n hn
    have hn' : x ∈ ⋃ t, ⋃ (_ : (k t).down = n), B t := hn
    obtain ⟨t, ht⟩ := mem_iUnion.1 hn'
    obtain ⟨hkt, hxt⟩ := mem_iUnion.1 ht
    exact ⟨t, ⟨x, hU.2, hxt⟩, hkt⟩

/-- Helper (Dowker's trick): if every decreasing sequence of closed sets with empty intersection can be
enclosed in open sets with empty intersection, then every countable open cover `U` of a normal space has a
locally finite open shrinking `V n ⊆ U n` covering the space. -/
private theorem exists_locallyFinite_open_refinement {X : Type u} [TopologicalSpace X] [NormalSpace X]
    (H : ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → (∀ n, F (n + 1) ⊆ F n) → (⋂ n, F n) = ∅ →
        ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ (∀ n, F n ⊆ W n) ∧ (⋂ n, W n) = ∅)
    (U : ℕ → Set X) (hUo : ∀ n, IsOpen (U n)) (hUc : ⋃ n, U n = univ) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (∀ n, V n ⊆ U n) ∧ (⋃ n, V n = univ) ∧
      ∀ x, ∃ N : Set X, IsOpen N ∧ x ∈ N ∧ {n | (N ∩ V n).Nonempty}.Finite := by
  classical
  -- W i = U 0 ∪ ... ∪ U i, an increasing open sequence
  obtain ⟨W, hWdef⟩ : ∃ W : ℕ → Set X, ∀ i, W i = ⋃ (j : ℕ) (_ : j ≤ i), U j := ⟨_, fun i => rfl⟩
  have hWo : ∀ i, IsOpen (W i) := fun i => by
    rw [hWdef]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hUo j
  have hWmono : ∀ i j, i ≤ j → W i ⊆ W j := fun i j hij => by
    rw [hWdef, hWdef]
    exact iUnion_subset fun k => iUnion_subset fun hk =>
      subset_iUnion_of_subset k (subset_iUnion_of_subset (hk.trans hij) subset_rfl)
  have hWcov : ∀ x, ∃ i, x ∈ W i := fun x => by
    have hx : x ∈ ⋃ n, U n := by rw [hUc]; exact mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 hx
    refine ⟨j, ?_⟩
    rw [hWdef]
    exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨le_rfl, hj⟩⟩
  -- closed decreasing sequence (W i)ᶜ with empty intersection, enclosed by H
  obtain ⟨Z, hZo, hFZ, hZe⟩ := H (fun i => (W i)ᶜ) (fun i => (hWo i).isClosed_compl)
    (fun n => compl_subset_compl.2 (hWmono n (n + 1) (Nat.le_succ n)))
    (by
      apply Set.eq_empty_iff_forall_notMem.2
      intro x hx
      obtain ⟨i, hi⟩ := hWcov x
      exact (mem_iInter.1 hx i) hi)
  -- shrink with closures: open Y i ⊇ (W i)ᶜ with closure (Y i) ⊆ Z i
  have hY : ∀ i, ∃ Y : Set X, IsOpen Y ∧ (W i)ᶜ ⊆ Y ∧ closure Y ⊆ Z i := fun i =>
    normal_exists_closure_subset (hWo i).isClosed_compl (hZo i) (hFZ i)
  choose Y hYo hYsup hYcl using hY
  have hcl : ∀ x, ∃ m, x ∉ closure (Y m) := fun x => by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    have hx : x ∈ ⋂ n, Z n := mem_iInter.2 fun m => hYcl m (hcon m)
    rw [hZe] at hx
    simp at hx
  -- V i = U i ∖ (F 0 ∪ ... ∪ F (i-1)), with F j = (Y j)ᶜ
  obtain ⟨V, hVdef⟩ : ∃ V : ℕ → Set X, ∀ i, V i = U i ∩ ⋂ j ∈ Finset.range i, Y j :=
    ⟨_, fun i => rfl⟩
  have hVo : ∀ i, IsOpen (V i) := fun i => by
    rw [hVdef]
    exact (hUo i).inter (isOpen_biInter_finset fun j _ => hYo j)
  have hVU : ∀ i, V i ⊆ U i := fun i => by
    rw [hVdef]
    exact inter_subset_left
  have hVY : ∀ m n, m < n → V n ⊆ Y m := fun m n hmn x hx => by
    rw [hVdef] at hx
    exact mem_iInter₂.1 hx.2 m (Finset.mem_range.2 hmn)
  have hVcov : ⋃ n, V n = univ := by
    apply eq_univ_of_forall
    intro x
    have hex : ∃ i, x ∈ U i := by
      have hx : x ∈ ⋃ n, U n := by rw [hUc]; exact mem_univ x
      exact mem_iUnion.1 hx
    refine mem_iUnion.2 ⟨Nat.find hex, ?_⟩
    rw [hVdef]
    refine ⟨Nat.find_spec hex, mem_iInter₂.2 fun j hj => ?_⟩
    have hjlt : j < Nat.find hex := Finset.mem_range.1 hj
    apply hYsup j
    rw [Set.mem_compl_iff]
    intro hw
    rw [hWdef] at hw
    obtain ⟨k, hk⟩ := mem_iUnion.1 hw
    obtain ⟨hkj, hxk⟩ := mem_iUnion.1 hk
    exact Nat.find_min hex (lt_of_le_of_lt hkj hjlt) hxk
  refine ⟨V, hVo, hVU, hVcov, ?_⟩
  intro x
  obtain ⟨m, hm⟩ := hcl x
  refine ⟨(closure (Y m))ᶜ, isClosed_closure.isOpen_compl, hm, ?_⟩
  refine (Set.finite_Iic m).subset ?_
  rintro n ⟨y, hyN, hyV⟩
  rw [Set.mem_Iic]
  by_contra hnm
  rw [Set.mem_compl_iff] at hyN
  exact hyN (subset_closure (hVY m n (not_le.1 hnm) hyV))

/-- Engelking 5.2.2. A normal space is countably paracompact if and only if every decreasing sequence of
closed sets with empty intersection can be enclosed in a sequence of open sets with empty intersection.
The sequence is indexed from `0` (the book indexes from `1`), and inclusion `⊆` is the book's `⊂`. -/
theorem isCountablyParacompact_iff_of_closed_decreasing_sequence {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) :
    IsCountablyParacompact X ↔
      ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → (∀ n, F (n + 1) ⊆ F n) → (⋂ n, F n) = ∅ →
        ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ (∀ n, F n ⊆ W n) ∧ (⋂ n, W n) = ∅ := by
  obtain ⟨hT1, hN⟩ := isNormalSpace_iff.1 hX
  constructor
  · intro hcp F hFc hFd hF
    have hAnt : Antitone F := antitone_nat_of_succ_le hFd
    have hGc : ⋃ n, (F n)ᶜ = univ := by
      apply eq_univ_of_forall
      intro x
      have hxF : x ∉ ⋂ n, F n := by rw [hF]; simp
      simp only [mem_iInter, not_forall] at hxF
      obtain ⟨n, hn⟩ := hxF
      exact mem_iUnion.2 ⟨n, hn⟩
    obtain ⟨V, hVo, hVG, hVcov, hVfin⟩ :=
      cp_locallyFinite_shrink hcp (fun n => (F n)ᶜ) (fun n => (hFc n).isOpen_compl) hGc
    refine ⟨fun n => ⋃ (j : ℕ) (_ : n < j), V j,
      fun n => isOpen_iUnion fun j => isOpen_iUnion fun _ => hVo j, ?_, ?_⟩
    · intro n x hx
      obtain ⟨j, hj⟩ := mem_iUnion.1 (show x ∈ ⋃ j, V j by rw [hVcov]; exact mem_univ x)
      have hnj : n < j := by
        by_contra hle
        exact hVG j hj (hAnt (not_lt.1 hle) hx)
      exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨hnj, hj⟩⟩
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      obtain ⟨M, hM⟩ := (hVfin x).bddAbove
      have hxM : x ∈ ⋃ (j : ℕ) (_ : M < j), V j := mem_iInter.1 hx M
      obtain ⟨j, hj⟩ := mem_iUnion.1 hxM
      obtain ⟨hMj, hxj⟩ := mem_iUnion.1 hj
      have hjM : j ≤ M := hM (show j ∈ {n | x ∈ V n} from hxj)
      omega
  · intro H
    have : T1Space X := hT1
    have : NormalSpace X := hN
    refine ⟨inferInstance, fun S hS A hA => ?_⟩
    have hcov : ⋃ s, A s = univ := hA.1
    rcases isEmpty_or_nonempty S with hSe | hSne
    · have hXe : ∀ x : X, False := fun x => by
        have hx : x ∈ ⋃ s, A s := by rw [hcov]; exact mem_univ x
        obtain ⟨s, _⟩ := mem_iUnion.1 hx
        exact isEmptyElim s
      exact ⟨S, A, hA, fun t => ⟨t, subset_rfl⟩, fun x => (hXe x).elim⟩
    · obtain ⟨f, hf⟩ := exists_surjective_nat S
      have hUc : ⋃ n, A (f n) = univ := by
        apply eq_univ_of_forall
        intro x
        have hx : x ∈ ⋃ s, A s := by rw [hcov]; exact mem_univ x
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        obtain ⟨n, rfl⟩ := hf s
        exact mem_iUnion.2 ⟨n, hs⟩
      obtain ⟨V, hVo, hVU, hVcov, hVfin⟩ :=
        exists_locallyFinite_open_refinement H (fun n => A (f n)) (fun n => hA.2 (f n)) hUc
      refine ⟨ULift.{u} ℕ, fun k => V k.down, ⟨?_, fun k => hVo k.down⟩,
        fun k => ⟨f k.down, hVU k.down⟩, ?_⟩
      · show ⋃ k : ULift.{u} ℕ, V k.down = univ
        apply eq_univ_of_forall
        intro x
        have hx : x ∈ ⋃ n, V n := by rw [hVcov]; exact mem_univ x
        obtain ⟨n, hn⟩ := mem_iUnion.1 hx
        exact mem_iUnion.2 ⟨ULift.up n, hn⟩
      · intro x
        obtain ⟨N, hNo, hxN, hfin⟩ := hVfin x
        refine ⟨N, ⟨hNo, hxN⟩, ?_⟩
        exact Set.Finite.preimage (fun _ _ _ _ h => ULift.down_injective h) hfin

end Engelking

end I5_2_2

section I5_2_4

open Set Topology
namespace Engelking

universe u

/-- A set is functionally open once it is the set of points where a continuous real function is
nonzero. -/
private lemma fo_of_ne_zero {X : Type u} [TopologicalSpace X] {A : Set X} {p : X → ℝ}
    (hp : Continuous p) (hA : ∀ x, x ∈ A ↔ p x ≠ 0) : IsFunctionallyOpen A := by
  rw [isFunctionallyOpen_iff_exists_real]
  refine ⟨p, hp, ?_⟩
  ext x
  simp [hA x]

/-- For a real number `c`, `max c 0` is nonzero exactly when `c` is positive. -/
private lemma max_ne_zero_iff_pos {c : ℝ} : max c 0 ≠ 0 ↔ 0 < c := by
  constructor
  · intro h
    by_contra hc
    exact h (max_eq_right (not_lt.1 hc))
  · intro h
    rw [max_eq_left h.le]
    exact h.ne'

/-- Summability of the weights `2^{-(i+1)}`. -/
private lemma summable_half_pow : Summable (fun i : ℕ => (1/2 : ℝ)^(i+1)) := by
  have h := summable_geometric_two.mul_left (1/2 : ℝ)
  convert h using 1
  funext i
  ring

/-- Each weighted term `2^{-(i+1)} g_i(x)` is dominated by its weight. -/
private lemma norm_weighted_le {X : Type u} (g : ℕ → X → ℝ) (hg : ∀ i x, 0 ≤ g i x ∧ g i x ≤ 1)
    (i : ℕ) (x : X) : ‖(1/2 : ℝ)^(i+1) * g i x‖ ≤ (1/2 : ℝ)^(i+1) := by
  rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (by positivity) (hg i x).1)]
  exact mul_le_of_le_one_right (by positivity) (hg i x).2

private lemma summable_weighted_I5_2_4 {X : Type u} (g : ℕ → X → ℝ) (hg : ∀ i x, 0 ≤ g i x ∧ g i x ≤ 1)
    (x : X) : Summable (fun i : ℕ => (1/2 : ℝ)^(i+1) * g i x) :=
  Summable.of_norm_bounded summable_half_pow (fun i => norm_weighted_le g hg i x)

/-- The averaged function `∑ 2^{-(i+1)} g_i` is continuous. -/
private lemma continuous_weighted_sum {X : Type u} [TopologicalSpace X] (g : ℕ → X → ℝ)
    (hgc : ∀ i, Continuous (g i)) (hg : ∀ i x, 0 ≤ g i x ∧ g i x ≤ 1) :
    Continuous (fun x => ∑' i, (1/2 : ℝ)^(i+1) * g i x) :=
  continuous_tsum (fun i => continuous_const.mul (hgc i)) summable_half_pow
    (fun i x => norm_weighted_le g hg i x)

/-- If `g_i(x) = 0` for `i < m`, then the averaged sum at `x` is at most `2^{-m}`. -/
private lemma weighted_sum_tail_le {X : Type u} (g : ℕ → X → ℝ) (hg : ∀ i x, 0 ≤ g i x ∧ g i x ≤ 1)
    (x : X) (m : ℕ) (hm : ∀ i < m, g i x = 0) :
    ∑' i, (1/2 : ℝ)^(i+1) * g i x ≤ (1/2 : ℝ)^m := by
  rw [← Summable.sum_add_tsum_nat_add m (summable_weighted_I5_2_4 g hg x)]
  have h0 : ∑ i ∈ Finset.range m, (1/2 : ℝ)^(i+1) * g i x = 0 :=
    Finset.sum_eq_zero fun i hi => by rw [hm i (Finset.mem_range.1 hi), mul_zero]
  rw [h0, zero_add]
  have hle : ∑' i : ℕ, (1/2 : ℝ)^(i+m+1) * g (i+m) x
      ≤ ∑' i : ℕ, (1/2 : ℝ)^(m+1) * (1/2 : ℝ)^i := by
    refine Summable.tsum_le_tsum (fun i => ?_) ((summable_nat_add_iff m).2 (summable_weighted_I5_2_4 g hg x))
      ((summable_geometric_two).mul_left _)
    calc (1/2 : ℝ)^(i+m+1) * g (i+m) x ≤ (1/2 : ℝ)^(i+m+1) :=
          mul_le_of_le_one_right (by positivity) (hg _ _).2
      _ = (1/2 : ℝ)^(m+1) * (1/2 : ℝ)^i := by ring
  rw [tsum_mul_left, tsum_geometric_two] at hle
  have e : (1/2 : ℝ)^(m+1) * 2 = (1/2 : ℝ)^m := by ring
  exact hle.trans_eq e

/-- A positive weighted sum: if `g_j(x) > 0` then the averaged sum at `x` is positive. -/
private lemma weighted_sum_pos {X : Type u} (g : ℕ → X → ℝ) (hg : ∀ i x, 0 ≤ g i x ∧ g i x ≤ 1)
    (j : ℕ) (x : X) (hgpos : 0 < g j x) : 0 < ∑' i, (1/2 : ℝ)^(i+1) * g i x :=
  lt_of_lt_of_le (mul_pos (by positivity) hgpos)
    ((summable_weighted_I5_2_4 g hg x).le_tsum j (fun k _ => mul_nonneg (by positivity) (hg k x).1))

/-- Pick the least `n` with `1/(n+1) ≤ t`. -/
private lemma exists_least_inv (t : ℝ) (ht : 0 < t) :
    ∃ n : ℕ, 1 / ((n:ℝ) + 1) ≤ t ∧ ∀ m < n, ¬ 1 / ((m:ℝ) + 1) ≤ t := by
  classical
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt ht
  have hex : ∃ n : ℕ, 1 / ((n:ℝ) + 1) ≤ t := ⟨n, hn.le⟩
  exact ⟨Nat.find hex, Nat.find_spec hex, fun m hm => Nat.find_min hex hm⟩

/-- The key inequality `2^{-(n+1)} < 1/(n+1)`. -/
private lemma half_pow_lt_inv (n : ℕ) : (1/2 : ℝ)^(n+1) < 1 / ((n:ℝ) + 1) := by
  have h2 : (n:ℝ) + 1 < 2 ^ (n + 1) := by exact_mod_cast Nat.lt_two_pow_self (n := n + 1)
  rw [one_div_pow]
  exact one_div_lt_one_div_of_lt (by positivity) h2

/-- The lower threshold `1/(k+2)`. -/
private noncomputable def lowT (k : ℕ) : ℝ := 1 / ((k:ℝ) + 2)

/-- The upper threshold: `2` for `k = 0` (no constraint, as the book's `F_0 = ∅`), and `1/k`
otherwise. -/
private noncomputable def upT (k : ℕ) : ℝ := if k = 0 then 2 else 1 / (k:ℝ)

private lemma upT_of_ne_zero {k : ℕ} (hk : k ≠ 0) : upT k = 1 / (k:ℝ) := by
  unfold upT
  simp only [hk, ite_false]

/-- The sets `U_j ∩ {lowT k < f} ∩ {f < upT k}`, written as the nonzero set of a continuous
real function. -/
private noncomputable def piece_I5_2_4 {X : Type u} (g : ℕ → X → ℝ) (f : X → ℝ) (k j : ℕ) : Set X :=
  {x | g j x * max (f x - lowT k) 0 * max (upT k - f x) 0 ≠ 0}

private lemma mem_piece_I5_2_4 {X : Type u} {g : ℕ → X → ℝ} {f : X → ℝ} {k j : ℕ} {x : X} :
    x ∈ piece_I5_2_4 g f k j ↔ g j x ≠ 0 ∧ lowT k < f x ∧ f x < upT k := by
  unfold piece_I5_2_4
  rw [mem_ofPred_eq, mul_ne_zero_iff, mul_ne_zero_iff, max_ne_zero_iff_pos,
    max_ne_zero_iff_pos, sub_pos, sub_pos, and_assoc]

private lemma piece_fo {X : Type u} [TopologicalSpace X] (g : ℕ → X → ℝ)
    (hgc : ∀ j, Continuous (g j)) (f : X → ℝ) (hfc : Continuous f) (k j : ℕ) :
    IsFunctionallyOpen (piece_I5_2_4 g f k j) :=
  fo_of_ne_zero (p := fun x => g j x * max (f x - lowT k) 0 * max (upT k - f x) 0)
    (((hgc j).mul ((hfc.sub continuous_const).max continuous_const)).mul
      ((continuous_const.sub hfc).max continuous_const))
    (fun _ => Iff.rfl)

/-- Two pieces with indices `k + 2 ≤ m` are disjoint. -/
private lemma piece_disjoint {X : Type u} (g : ℕ → X → ℝ) (f : X → ℝ) (k m j i : ℕ)
    (hkm : k + 2 ≤ m) : Disjoint (piece_I5_2_4 g f k j) (piece_I5_2_4 g f m i) := by
  rw [Set.disjoint_left]
  intro x h1 h2
  rw [mem_piece_I5_2_4] at h1 h2
  have hm0 : m ≠ 0 := by omega
  have hcast : (k:ℝ) + 2 ≤ (m:ℝ) := by exact_mod_cast hkm
  have hle : upT m ≤ lowT k := by
    rw [upT_of_ne_zero hm0]
    unfold lowT
    exact one_div_le_one_div_of_le (by positivity) hcast
  linarith [h1.2.1, h2.2.2]

/-- Engelking's `U_i = {g_i ≠ 0}` with `g_i : X → [0,1]` continuous. -/
private lemma exists_real_indicators {X : Type u} [TopologicalSpace X] (U : ℕ → Set X)
    (hU : ∀ i, IsFunctionallyOpen (U i)) :
    ∃ g : ℕ → X → ℝ, (∀ j, Continuous (g j)) ∧ (∀ j x, 0 ≤ g j x ∧ g j x ≤ 1) ∧
      ∀ j x, x ∈ U j ↔ g j x ≠ 0 := by
  have hU' : ∀ j, ∃ G : X → unitInterval, Continuous G ∧ (U j)ᶜ = G ⁻¹' {0} :=
    fun j => hU j
  choose G hGc hGeq using hU'
  refine ⟨fun j x => ((G j x : unitInterval) : ℝ), fun j => ?_, fun j x => ?_, fun j x => ?_⟩
  · exact continuous_subtypeVal.comp (hGc j)
  · exact ⟨(G j x).2.1, (G j x).2.2⟩
  · have h : x ∈ (U j)ᶜ ↔ x ∈ G j ⁻¹' {0} := by rw [hGeq j]
    simp only [mem_compl_iff, mem_preimage, mem_singleton_iff] at h
    constructor
    · intro hx hz
      exact (h.2 (Subtype.ext hz)) hx
    · intro hz
      by_contra hx
      exact hz (by simp [h.1 hx])

/-- The averaged function `x ↦ ∑ 2^{-(i+1)} g_i(x)`. -/
private noncomputable def avgf {X : Type u} (g : ℕ → X → ℝ) (x : X) : ℝ :=
  ∑' i, (1/2 : ℝ)^(i+1) * g i x

/-- The witnesses for a point: a least `n` with `1/(n+1) ≤ f x` and an index `j ≤ n` with
`x ∈ U_j`, where `f = ∑ 2^{-(i+1)} g_i`. -/
private lemma exists_index {X : Type u} [TopologicalSpace X] (U : ℕ → Set X) (hcover : IsCover U)
    (g : ℕ → X → ℝ) (hg : ∀ j x, 0 ≤ g j x ∧ g j x ≤ 1) (hmem : ∀ j x, x ∈ U j ↔ g j x ≠ 0)
    (f : X → ℝ) (hf : ∀ x, f x = ∑' i, (1/2 : ℝ)^(i+1) * g i x) (x : X) :
    ∃ n j : ℕ, j ≤ n ∧ x ∈ U j ∧ lowT n < f x ∧ f x < upT n := by
  obtain ⟨j0, hj0⟩ := isCover_iff_forall_exists.1 hcover x
  have hpos : 0 < f x := by
    have hgpos : 0 < g j0 x := lt_of_le_of_ne (hg j0 x).1 (Ne.symm ((hmem j0 x).1 hj0))
    rw [hf]
    exact weighted_sum_pos g hg j0 x hgpos
  obtain ⟨n, hn, hmin⟩ := exists_least_inv (f x) hpos
  have hj : ∃ j, j ≤ n ∧ x ∈ U j := by
    by_contra hcon
    simp only [not_exists, not_and] at hcon
    have hz : ∀ i < n + 1, g i x = 0 := by
      intro i hi
      by_contra hne
      exact hcon i (by omega) ((hmem i x).2 hne)
    have h1 : f x ≤ (1/2 : ℝ)^(n+1) := by
      rw [hf]
      exact weighted_sum_tail_le g hg x (n+1) hz
    have h3 := half_pow_lt_inv n
    linarith
  obtain ⟨j, hjn, hxj⟩ := hj
  refine ⟨n, j, hjn, hxj, ?_, ?_⟩
  · unfold lowT
    exact lt_of_lt_of_le (one_div_lt_one_div_of_lt (by positivity) (by linarith)) hn
  · unfold upT
    by_cases hn0 : n = 0
    · simp only [hn0, ite_true]
      have h0 : f x ≤ (1/2 : ℝ)^0 := by
        rw [hf]
        exact weighted_sum_tail_le g hg x 0 (fun i hi => absurd hi (Nat.not_lt_zero i))
      rw [pow_zero] at h0
      linarith
    · simp only [hn0, ite_false]
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      have h4 := not_le.1 (hmin m (by omega))
      push_cast
      exact h4

/-- Engelking 5.2.4. Any countable cover of a space by functionally open sets has a countable
star-finite refinement that also consists of functionally open sets. The cover is indexed by `ℕ`,
as in the book's `{U_i}_{i=1}^∞`; the index is shifted to start at `0`. -/
theorem exists_countable_starFinite_functionallyOpen_refinement {X : Type u} [TopologicalSpace X]
    (U : ℕ → Set X) (hcover : IsCover U) (hU : ∀ i, IsFunctionallyOpen (U i)) :
    ∃ (T : Type u) (B : T → Set X), Countable T ∧ IsCover B ∧ IsRefinement B U ∧
      IsStarFinite B ∧ ∀ t, IsFunctionallyOpen (B t) := by
  obtain ⟨g, hgc, hg01, hmem⟩ := exists_real_indicators U hU
  have hfc : Continuous (avgf g) := continuous_weighted_sum g hgc hg01
  refine ⟨ULift.{u} {p : ℕ × ℕ // p.2 ≤ p.1}, fun t => piece_I5_2_4 g (avgf g) t.down.1.1 t.down.1.2,
    inferInstance, ?_, ?_, ?_, fun t => piece_fo g hgc (avgf g) hfc _ _⟩
  · apply isCover_iff_forall_exists.2
    intro x
    obtain ⟨n, j, hjn, hxj, h1, h2⟩ := exists_index U hcover g hg01 hmem (avgf g) (fun _ => rfl) x
    exact ⟨ULift.up ⟨(n, j), hjn⟩, mem_piece_I5_2_4.2 ⟨(hmem j x).1 hxj, h1, h2⟩⟩
  · unfold IsRefinement
    intro t
    exact ⟨t.down.1.2, fun x hx => (hmem _ _).2 (mem_piece_I5_2_4.1 hx).1⟩
  · intro t0
    have hφ : Function.Injective (fun s : ULift.{u} {p : ℕ × ℕ // p.2 ≤ p.1} => s.down.1) := by
      intro s s' h
      exact ULift.ext (Subtype.ext h)
    have hfin : ((Set.Iic (t0.down.1.1 + 1)) ×ˢ (Set.Iic (t0.down.1.1 + 1))).Finite :=
      (Set.finite_Iic _).prod (Set.finite_Iic _)
    refine (Set.Finite.preimage hφ.injOn hfin).subset ?_
    rintro s ⟨x, hx1, hx2⟩
    have hx1' : x ∈ piece_I5_2_4 g (avgf g) s.down.1.1 s.down.1.2 := hx1
    have hx2' : x ∈ piece_I5_2_4 g (avgf g) t0.down.1.1 t0.down.1.2 := hx2
    have hk : s.down.1.1 ≤ t0.down.1.1 + 1 := by
      by_contra hc
      have hc' := not_le.1 hc
      have hd := piece_disjoint g (avgf g) t0.down.1.1 s.down.1.1 t0.down.1.2 s.down.1.2 (by omega)
      exact Set.disjoint_left.1 hd hx2' hx1'
    simp only [Set.mem_preimage, Set.mem_prod, Set.mem_Iic]
    exact ⟨hk, le_trans s.down.2 hk⟩

end Engelking

end I5_2_4

section I5_2_D_paracompact_implies_countably_paracompact

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.2.D.paracompact-implies-countably-paracompact.
Every paracompact space is countably paracompact. -/
theorem isCountablyParacompact_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) :
    IsCountablyParacompact X :=
  IsParacompact.isCountablyParacompact hX

/-- Engelking 5.2.D.paracompact-implies-countably-paracompact.
Every countably compact space is countably paracompact. -/
theorem isCountablyParacompact_of_isCountablyCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCountablyCompactSpace X) :
    IsCountablyParacompact X := by
  refine ⟨hX.1, fun S hS A hA => ?_⟩
  -- A countable open cover has a finite subcover; the finite subfamily is the refinement.
  obtain ⟨𝒱, h𝒱sub, h𝒱fin, h𝒱cov⟩ :=
    hX.2 (Set.range A) (Set.countable_range A)
      (by rintro _ ⟨s, rfl⟩; exact hA.2 s)
      (by rw [Set.sUnion_range]; exact hA.1)
  have : Finite 𝒱 := h𝒱fin.to_subtype
  refine ⟨𝒱, fun t => t.1, ⟨?_, fun t => ?_⟩, fun t => ?_, locallyFiniteFamily_iff.2 (locallyFinite_of_finite _)⟩
  · apply Set.eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; exact mem_univ x
    obtain ⟨V, hV, hxV⟩ := hx
    exact mem_iUnion.2 ⟨⟨V, hV⟩, hxV⟩
  · obtain ⟨s, hs⟩ := h𝒱sub t.2
    show IsOpen t.1
    rw [← hs]
    exact hA.2 s
  · obtain ⟨s, hs⟩ := h𝒱sub t.2
    exact ⟨s, hs.symm.subset⟩

end Engelking

end I5_2_D_paracompact_implies_countably_paracompact

section I5_2_D_star_finite_remarks

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.2.D.star-finite-remarks. Every star-finite family of subsets of a topological space is
point-finite. -/
theorem pointFinite_of_isStarFinite_remark {X : Type u} [TopologicalSpace X] {S : Type*}
    (A : S → Set X) (h : IsStarFinite A) :
    PointFinite A := by
  exact h.pointFinite

/-- Engelking 5.2.D.star-finite-remarks. A star-finite family of subsets of a topological space need not be
locally finite: there is a topological space with a star-finite family of its subsets that is not locally finite. -/
theorem exists_isStarFinite_not_locallyFiniteFamily_remark :
    ∃ (X : Type u) (_ : TopologicalSpace X) (S : Type u) (A : S → Set X),
      IsStarFinite A ∧ ¬ LocallyFiniteFamily A := by
  refine ⟨ULift.{u} ℕ, ⊤, ULift.{u} ℕ, fun s => ({s} : Set (ULift.{u} ℕ)), ?_, ?_⟩
  · -- The singletons are pairwise disjoint, so each `A s₀` meets only `A s₀` itself.
    intro s₀
    apply (Set.finite_singleton s₀).subset
    rintro s ⟨x, hx1, hx2⟩
    simp only [mem_singleton_iff] at hx1 hx2 ⊢
    exact hx1.symm.trans hx2
  · -- The space is indiscrete, so the only neighbourhood of a point is the whole space,
    -- and that meets every one of the infinitely many singletons.
    intro h
    obtain ⟨U, hU, hfin⟩ := h (ULift.up 0)
    have hUu : U = univ := by
      rcases (TopologicalSpace.isOpen_top_iff U).1 hU.1 with h0 | h0
      · exact absurd (h0 ▸ hU.2 : ULift.up 0 ∈ (∅ : Set (ULift.{u} ℕ))) (Set.notMem_empty _)
      · exact h0
    have hall : {s : ULift.{u} ℕ | (U ∩ {s}).Nonempty} = univ := by
      ext s
      simp [hUu]
    rw [hall] at hfin
    exact Set.infinite_univ hfin

/-- Engelking 5.2.D.star-finite-remarks. A star-finite open cover of a topological space is locally finite. -/
theorem locallyFiniteFamily_of_isStarFinite_isOpenCover_remark {X : Type u} [TopologicalSpace X] {S : Type*}
    (A : S → Set X) (hA : IsOpenCover A) (h : IsStarFinite A) :
    LocallyFiniteFamily A := by
  exact h.locallyFiniteFamily_of_isOpenCover hA

end Engelking

end I5_2_D_star_finite_remarks

section I5_3_9

open Set Topology
namespace Engelking

universe u

/-- Layer `n` of the sets reachable from `A₀` in `𝒜` by a chain of length at most `n + 1`. -/
private def starLayer {X : Type u} (𝒜 : Set (Set X)) (A₀ : Set X) : ℕ → Set (Set X)
  | 0 => {A₀}
  | n + 1 => {B | B ∈ 𝒜 ∧ ∃ C ∈ starLayer 𝒜 A₀ n, (C ∩ B).Nonempty}

private lemma starLayer_subset {X : Type u} (𝒜 : Set (Set X)) (A₀ : Set X) (hA₀ : A₀ ∈ 𝒜) :
    ∀ n, starLayer 𝒜 A₀ n ⊆ 𝒜
  | 0 => by simp [starLayer, hA₀]
  | n + 1 => fun B hB => by
    simp only [starLayer, mem_ofPred_eq] at hB
    exact hB.1

/-- Each layer is countable: it is covered by the countably many members of `𝒜` meeting a given earlier
member, and there are countably many such members because the family is star-countable. -/
private lemma starLayer_countable {X : Type u} (𝒜 : Set (Set X)) (hstar : IsStarCountableSet 𝒜)
    (A₀ : Set X) (hA₀ : A₀ ∈ 𝒜) : ∀ n, (starLayer 𝒜 A₀ n).Countable
  | 0 => by simp [starLayer]
  | n + 1 => by
    have hstar' := hstar
    unfold IsStarCountableSet IsStarCountable at hstar'
    have key : starLayer 𝒜 A₀ (n + 1) ⊆
        ⋃ C ∈ starLayer 𝒜 A₀ n, {B | B ∈ 𝒜 ∧ (B ∩ C).Nonempty} := by
      intro B hB
      simp only [starLayer, mem_ofPred_eq] at hB
      obtain ⟨hB𝒜, C, hC, hne⟩ := hB
      refine mem_iUnion₂.2 ⟨C, hC, hB𝒜, ?_⟩
      rw [Set.inter_comm]
      exact hne
    refine Set.Countable.mono key (Set.Countable.biUnion (starLayer_countable 𝒜 hstar A₀ hA₀ n) ?_)
    intro C hC
    have h := hstar' ⟨C, starLayer_subset 𝒜 A₀ hA₀ n hC⟩
    refine (h.image Subtype.val).mono ?_
    rintro B ⟨hB𝒜, hne⟩
    exact ⟨⟨B, hB𝒜⟩, hne, rfl⟩

/-- A chain (a list of members of `𝒜` with consecutive members meeting) from `A` to `B` gives a
`ReflTransGen` path from `A` to `B` in the relation "both in `𝒜` and meeting". -/
private lemma reflTransGen_of_isChain {X : Type u} (𝒜 : Set (Set X)) :
    ∀ (l : List (Set X)), List.IsChain (fun C D : Set X => (C ∩ D).Nonempty) l →
      (∀ C ∈ l, C ∈ 𝒜) → ∀ A B : Set X, l.head? = some A → l.getLast? = some B →
        Relation.ReflTransGen (fun C D : Set X => C ∈ 𝒜 ∧ D ∈ 𝒜 ∧ (C ∩ D).Nonempty) A B
  | [], _, _, A, _, hA, _ => by simp at hA
  | [C], _, hmem, A, B, hA, hB => by
    simp at hA hB
    subst hA
    subst hB
    exact Relation.ReflTransGen.refl
  | C :: D :: t, hch, hmem, A, B, hA, hB => by
    rw [List.isChain_cons_cons] at hch
    have hB' : (D :: t).getLast? = some B := by
      rw [← hB]
      simp
    have ih := reflTransGen_of_isChain 𝒜 (D :: t) hch.2 (fun E hE => hmem E (List.mem_cons_of_mem _ hE))
      D B rfl hB'
    have hA' : C = A := by simpa using hA
    subst hA'
    exact Relation.ReflTransGen.head ⟨hmem C (by simp), hmem D (by simp), hch.1⟩ ih

private lemma exists_layer_of_reflTransGen {X : Type u} (𝒜 : Set (Set X)) (A₀ : Set X) {B : Set X}
    (h : Relation.ReflTransGen (fun C D : Set X => C ∈ 𝒜 ∧ D ∈ 𝒜 ∧ (C ∩ D).Nonempty) A₀ B) :
    ∃ n, B ∈ starLayer 𝒜 A₀ n := by
  induction h with
  | refl => exact ⟨0, mem_singleton A₀⟩
  | tail _ hbc ih =>
    obtain ⟨n, hn⟩ := ih
    obtain ⟨_, hc, hne⟩ := hbc
    refine ⟨n + 1, ?_⟩
    simp only [starLayer, mem_ofPred_eq]
    exact ⟨hc, _, hn, hne⟩

/-- Engelking 5.3.9. A connected family of sets whose members are star-countable (in the sense of
5.2.D.star-finite, unindexed version) is countable as a family. -/
theorem countable_of_isConnectedFamily_of_isStarCountableSet {X : Type u} (𝒜 : Set (Set X))
    (hconn : IsConnectedFamily 𝒜) (hstar : IsStarCountableSet 𝒜) : 𝒜.Countable := by
  rcases 𝒜.eq_empty_or_nonempty with h | ⟨A₀, hA₀⟩
  · simp [h]
  · have hcov : 𝒜 ⊆ ⋃ n, starLayer 𝒜 A₀ n := by
      intro B hB
      have hc := hconn A₀ hA₀ B hB
      unfold IsChainFromTo at hc
      obtain ⟨l, hmem, hhead, hlast, hch⟩ := hc
      have hR := reflTransGen_of_isChain 𝒜 l hch hmem A₀ B hhead hlast
      exact mem_iUnion.2 (exists_layer_of_reflTransGen 𝒜 A₀ hR)
    exact Set.Countable.mono hcov (Set.countable_iUnion fun n => starLayer_countable 𝒜 hstar A₀ hA₀ n)

end Engelking

end I5_3_9

section I5_3_5

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.5. In a weakly paracompact space, every open cover can be shrunk, index by index,
to a point-finite open cover: for an open cover `U` indexed by `S`, there is a point-finite open cover
`V` indexed by the same `S` with each `V s` contained in `U s`. -/
theorem exists_pointFinite_openCover_subset_of_isWeaklyParacompact {X : Type u} [TopologicalSpace X]
    (hX : IsWeaklyParacompact X) {S : Type*} (U : S → Set X) (hU : IsOpenCover U) :
    ∃ V : S → Set X, IsOpenCover V ∧ PointFinite V ∧ ∀ s, V s ⊆ U s := by
  -- The glossary's weak paracompactness indexes covers by `Type u`, so first re-index `U` by the
  -- points of `X`: pick for each `x` an index `τ x` with `x ∈ U (τ x)`. Take a point-finite open
  -- refinement `B`, assign to each `B t` an index `σ t` with `B t ⊆ U (σ t)`, and let `V s` be the
  -- union of the members assigned to `s`.
  obtain ⟨-, hW⟩ := hX
  have hcov : ∀ x : X, ∃ s, x ∈ U s := fun x => by
    have hc := hU.1
    unfold IsCover at hc
    have hx : x ∈ ⋃ s, U s := by rw [hc]; exact Set.mem_univ x
    exact Set.mem_iUnion.1 hx
  choose τ hτ using hcov
  have hWc : IsOpenCover (fun x : X => U (τ x)) :=
    ⟨Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ⟨x, hτ x⟩, fun x => hU.2 (τ x)⟩
  obtain ⟨T, B, hBc, hR, hpf⟩ := hW X (fun x : X => U (τ x)) hWc
  have hR' : ∀ t, ∃ s, B t ⊆ U s := fun t => by
    obtain ⟨x, hx⟩ := hR t
    exact ⟨τ x, hx⟩
  choose σ hσ using hR'
  refine ⟨fun s => ⋃ t ∈ {t | σ t = s}, B t, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- covering
    refine Set.eq_univ_of_forall fun x => ?_
    have h1 : x ∈ ⋃ t, B t := by
      have hc := hBc.1
      unfold IsCover at hc
      rw [hc]
      exact Set.mem_univ x
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 h1
    exact Set.mem_iUnion.2 ⟨σ t, Set.mem_iUnion₂.2 ⟨t, rfl, ht⟩⟩
  · -- openness
    intro s
    exact isOpen_biUnion fun t _ => hBc.2 t
  · -- point-finiteness
    intro x
    refine ((hpf x).image σ).subset fun s hs => ?_
    obtain ⟨t, ht1, ht2⟩ := Set.mem_iUnion₂.1 hs
    exact ⟨t, ht2, ht1⟩
  · -- shrinking
    intro s x hx
    obtain ⟨t, ht1, ht2⟩ := Set.mem_iUnion₂.1 hx
    have hs : σ t = s := ht1
    exact hs ▸ hσ t ht2

end Engelking

end I5_3_5

section I5_3_6

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.6. Let `f : X → Y` be a closed mapping of a weakly paracompact space `X` onto a space `Y`.
If an open cover `{U_s}_{s ∈ S}` of `Y` is a countable union of point-finite subfamilies (the subfamilies
being given by index sets `F i ⊆ S`, with every index lying in some `F i`), then it has a point-finite open
refinement. The cover and the refinement are indexed families (decision D1), and the refinement is indexed by a
type in `Type u` (decision D6). -/
theorem exists_pointFinite_openRefinement_of_isClosedMapping_surjective_of_isWeaklyParacompact
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsWeaklyParacompact X) (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f)
    {S : Type u} (U : S → Set Y) (hU : IsOpenCover U)
    (hrep : ∃ F : ℕ → Set S, (∀ i, PointFinite (fun s : F i => U s)) ∧ ⋃ i, F i = univ) :
    ∃ (T : Type u) (B : T → Set Y), IsOpenCover B ∧ IsRefinement B U ∧ PointFinite B := by
  classical
  obtain ⟨F, hFpf, hFcov⟩ := hrep
  -- `Ui i` is the union of the members of the i-th point-finite subfamily.
  obtain ⟨Ui, hUi⟩ : ∃ Ui : ℕ → Set Y, ∀ i, Ui i = ⋃ s ∈ F i, U s := ⟨_, fun i => rfl⟩
  have hUopen : ∀ i, IsOpen (Ui i) := fun i => by
    rw [hUi i]
    exact isOpen_biUnion fun s _ => hU.2 s
  have hUcov : ⋃ i, Ui i = univ := by
    refine Set.eq_univ_of_forall fun y => ?_
    have hc : ⋃ s, U s = univ := hU.1
    have hy : y ∈ ⋃ s, U s := by rw [hc]; exact Set.mem_univ y
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hy
    have hc' : ⋃ i, F i = univ := hFcov
    have hs' : s ∈ ⋃ i, F i := by rw [hc']; exact Set.mem_univ s
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hs'
    exact Set.mem_iUnion.2 ⟨i, by rw [hUi i]; exact Set.mem_iUnion₂.2 ⟨s, hi, hs⟩⟩
  -- The open cover `{f⁻¹(Ui)}` of `X` is shrunk to a point-finite open cover `V`.
  have hXc : ⋃ i, f ⁻¹' Ui i = univ := by
    refine Set.eq_univ_of_forall fun x => ?_
    have hy : f x ∈ ⋃ i, Ui i := by rw [hUcov]; exact Set.mem_univ _
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hy
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  have hXcov : IsOpenCover (fun i => f ⁻¹' Ui i) := ⟨hXc, fun i => (hUopen i).preimage hf.1⟩
  obtain ⟨V, hVc, hVpf, hVsub⟩ :=
    exists_pointFinite_openCover_subset_of_isWeaklyParacompact hX (fun i => f ⁻¹' Ui i) hXcov
  have hVcov : ⋃ i, V i = univ := hVc.1
  -- The closed sets `E k = X \ ⋃_{i ≥ k} V i`, increasing in `k`, covering `X`.
  obtain ⟨E, hEmem⟩ : ∃ E : ℕ → Set X, ∀ (k : ℕ) (x : X), x ∈ E k ↔ ∀ i, k ≤ i → x ∉ V i :=
    ⟨fun k => {x | ∀ i, k ≤ i → x ∉ V i}, fun k x => Iff.rfl⟩
  have hEc : ∀ k, IsClosed (E k) := by
    intro k
    have : E k = ⋂ i, ⋂ (_ : k ≤ i), (V i)ᶜ := by
      ext x
      rw [hEmem]
      simp
    rw [this]
    exact isClosed_iInter fun i => isClosed_iInter fun _ => (hVc.2 i).isClosed_compl
  have hEmono : ∀ k k' : ℕ, k ≤ k' → E k ⊆ E k' := by
    intro k k' hkk' x hx
    exact (hEmem k' x).2 fun i hi => (hEmem k x).1 hx i (le_trans hkk' hi)
  have hEcover : ∀ x : X, ∃ k, x ∈ E k := by
    intro x
    obtain ⟨b, hb⟩ := (hVpf x).bddAbove
    refine ⟨b + 1, (hEmem (b + 1) x).2 fun i hi hxi => ?_⟩
    have : i ≤ b := hb hxi
    omega
  -- `f(E k) ⊆ ⋃_{i<k} Ui i`.
  have hfE : ∀ (k : ℕ) (x : X), x ∈ E k → ∃ j, j < k ∧ f x ∈ Ui j := by
    intro k x hx
    have hxV : x ∈ ⋃ i, V i := by rw [hVcov]; exact Set.mem_univ x
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hxV
    refine ⟨j, ?_, hVsub j hj⟩
    by_contra hkj
    exact ((hEmem k x).1 hx) j (by omega) hj
  refine ⟨{p : S × ℕ // p.1 ∈ F p.2}, fun p => U p.1.1 \ f '' E p.1.2, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- covering: for `y`, take the least `i` with `y ∈ Ui i`.
    refine Set.eq_univ_of_forall fun y => ?_
    have hex : ∃ i, y ∈ Ui i := by
      have hy : y ∈ ⋃ i, Ui i := by rw [hUcov]; exact Set.mem_univ y
      exact Set.mem_iUnion.1 hy
    have hi := Nat.find_spec hex
    have hmin : ∀ j, j < Nat.find hex → y ∉ Ui j := fun j hj => Nat.find_min hex hj
    have hnot : y ∉ f '' E (Nat.find hex) := by
      rintro ⟨x, hx, rfl⟩
      obtain ⟨j, hj, hfj⟩ := hfE _ x hx
      exact hmin j hj hfj
    rw [hUi (Nat.find hex)] at hi
    obtain ⟨s, hs, hys⟩ := Set.mem_iUnion₂.1 hi
    exact Set.mem_iUnion.2 ⟨⟨(s, Nat.find hex), hs⟩, Set.mem_sdiff_of_mem hys hnot⟩
  · intro p
    exact (hU.2 p.1.1).sdiff (hf.2 _ (hEc p.1.2))
  · intro p
    exact ⟨p.1.1, Set.sdiff_subset⟩
  · -- point-finiteness: `y = f x` with `x ∈ E k`; only indices below `k` can contain `y`.
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    obtain ⟨k, hk⟩ := hEcover x
    have hfin : (⋃ i ∈ Set.Iio k,
        (fun s : S => (s, i)) '' (Subtype.val '' {s : F i | f x ∈ U s})).Finite :=
      Set.Finite.biUnion (Set.finite_Iio k) fun i _ =>
        ((hFpf i (f x)).image Subtype.val).image (fun s : S => (s, i))
    refine Set.Finite.of_finite_image (f := Subtype.val) (hfin.subset ?_)
      (fun a _ b _ h => Subtype.val_injective h)
    rintro q ⟨⟨⟨s, i⟩, hsF⟩, hp, rfl⟩
    obtain ⟨hpU, hpE⟩ := (Set.mem_sdiff _).1 hp
    have hik : i < k := by
      by_contra hik
      exact hpE ⟨x, hEmono k i (by omega) hk, rfl⟩
    exact Set.mem_iUnion₂.2 ⟨i, hik, ⟨s, ⟨⟨s, hsF⟩, hpU, rfl⟩, rfl⟩⟩

end Engelking

end I5_3_6

section I5_3_7

open Set Topology
namespace Engelking

universe u

/-- Auxiliary set for the inductive step. `wSet f U G s` consists of the points `x` with `f x ∈ U s`
such that every point of the fibre over `f x` lies in some `G t` with `s ≤ t`. -/
private def wSet {X Y S : Type*} [LinearOrder S] (f : X → Y) (U : S → Set Y) (G : S → Set X) (s : S) :
    Set X :=
  {x | f x ∈ U s ∧ ∀ w, f w = f x → ∃ t, s ≤ t ∧ w ∈ G t}

private lemma mem_wSet_iff {X Y S : Type*} [LinearOrder S] {f : X → Y} {U : S → Set Y}
    {G : S → Set X} {s : S} {x : X} :
    x ∈ wSet f U G s ↔ f x ∈ U s ∧ ∀ w, f w = f x → ∃ t, s ≤ t ∧ w ∈ G t :=
  Iff.rfl

/-- A family which is an open point-finite cover of `X` refining `f⁻¹(U)`. -/
private abbrev GoodFam {X Y S : Type*} [TopologicalSpace X] (f : X → Y) (U : S → Set Y)
    (G : S → Set X) : Prop :=
  IsOpenCover G ∧ PointFinite G ∧ ∀ s, G s ⊆ f ⁻¹' U s

private lemma isOpen_wSet {X Y S : Type*} [TopologicalSpace X] [TopologicalSpace Y] [LinearOrder S]
    {f : X → Y} (hf : IsClosedMapping f) {U : S → Set Y} (hU : ∀ s, IsOpen (U s))
    {G : S → Set X} (hG : ∀ t, IsOpen (G t)) (s : S) : IsOpen (wSet f U G s) := by
  have hE : IsClosed {w : X | ∀ t, s ≤ t → w ∉ G t} := by
    have h : {w : X | ∀ t, s ≤ t → w ∉ G t} = ⋂ t, ⋂ (_ : s ≤ t), (G t)ᶜ := by
      ext w
      simp
    rw [h]
    exact isClosed_iInter fun t => isClosed_iInter fun _ => (hG t).isClosed_compl
  have hfE : IsClosed (f '' {w : X | ∀ t, s ≤ t → w ∉ G t}) := hf.2 _ hE
  have h : wSet f U G s = f ⁻¹' U s ∩ f ⁻¹' (f '' {w : X | ∀ t, s ≤ t → w ∉ G t})ᶜ := by
    ext x
    rw [mem_wSet_iff]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨h1, ?_⟩
      rintro ⟨w, hw, hfw⟩
      obtain ⟨t, ht, hwt⟩ := h2 w hfw
      exact hw t ht hwt
    · rintro ⟨h1, h2⟩
      refine ⟨h1, fun w hfw => ?_⟩
      by_contra hc
      exact h2 ((Set.mem_image _ _ _).2 ⟨w, fun t ht hwt => hc ⟨t, ht, hwt⟩, hfw⟩)
  rw [h]
  exact ((hU s).preimage hf.1).inter (hfE.isOpen_compl.preimage hf.1)

private lemma cover_wSet {X Y S : Type*} [TopologicalSpace X] [TopologicalSpace Y] [LinearOrder S]
    [WellFoundedLT S]
    {f : X → Y} {U : S → Set Y} (hU : IsOpenCover U) {G : S → Set X} (hG : IsOpenCover G)
    (hGU : ∀ t, G t ⊆ f ⁻¹' U t) : ⋃ s, wSet f U G s = univ := by
  have hGc : ⋃ t, G t = univ := hG.1
  have hUc : ⋃ s, U s = univ := hU.1
  refine Set.eq_univ_of_forall fun x => ?_
  have hne : ({s : S | f x ∈ U s}).Nonempty := by
    have hx : f x ∈ ⋃ s, U s := by rw [hUc]; exact mem_univ _
    obtain ⟨s, hs⟩ := mem_iUnion.1 hx
    exact ⟨s, hs⟩
  obtain ⟨s, hs, hmin⟩ := WellFounded.has_min wellFounded_lt _ hne
  refine mem_iUnion.2 ⟨s, ?_⟩
  refine mem_wSet_iff.2 ⟨hs, fun w hfw => ?_⟩
  have hw : w ∈ ⋃ t, G t := by rw [hGc]; exact mem_univ _
  obtain ⟨t, hwt⟩ := mem_iUnion.1 hw
  refine ⟨t, ?_, hwt⟩
  by_contra hlt
  push Not at hlt
  have h1 : f x ∈ U t := by
    rw [← hfw]
    exact hGU t hwt
  exact hmin t h1 hlt

/-- One inductive step: from an open point-finite cover `G` of `X` refining `f⁻¹(U)`, produce the next
such cover `G'` with `G' s ⊆ wSet f U G s` (the book's (9), together with (7) and (8)). -/
private lemma exists_good_next {X Y S : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [LinearOrder S] [WellFoundedLT S]
    (hX : IsWeaklyParacompact X) {f : X → Y} (hf : IsClosedMapping f) {U : S → Set Y}
    (hU : IsOpenCover U) {G : S → Set X} (hG : GoodFam f U G) :
    ∃ G' : S → Set X, GoodFam f U G' ∧ ∀ s, G' s ⊆ wSet f U G s := by
  have hWc : IsOpenCover (wSet f U G) :=
    ⟨cover_wSet hU hG.1 hG.2.2, fun s => isOpen_wSet hf hU.2 hG.1.2 s⟩
  obtain ⟨V, hVc, hVpf, hVsub⟩ :=
    exists_pointFinite_openCover_subset_of_isWeaklyParacompact hX _ hWc
  exact ⟨V, ⟨hVc, hVpf, fun s x hx => (mem_wSet_iff.1 (hVsub s hx)).1⟩, fun s => hVsub s⟩

/-- The whole sequence of covers `H 0, H 1, …` (the book's `𝒢_1, 𝒢_2, …`, indexed from `0`). -/
private lemma exists_levels {X Y S : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [LinearOrder S] [WellFoundedLT S]
    (hX : IsWeaklyParacompact X) {f : X → Y} (hf : IsClosedMapping f) {U : S → Set Y}
    (hU : IsOpenCover U) :
    ∃ H : ℕ → S → Set X, (∀ n, GoodFam f U (H n)) ∧ ∀ n s, H (n + 1) s ⊆ wSet f U (H n) s := by
  have hpre : IsOpenCover (fun s => f ⁻¹' U s) := by
    refine ⟨Set.eq_univ_of_forall fun x => ?_, fun s => (hU.2 s).preimage hf.1⟩
    have hc : ⋃ s, U s = univ := hU.1
    have hx : f x ∈ ⋃ s, U s := by rw [hc]; exact mem_univ _
    obtain ⟨s, hs⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨s, hs⟩
  obtain ⟨G0, hG0c, hG0pf, hG0sub⟩ :=
    exists_pointFinite_openCover_subset_of_isWeaklyParacompact hX _ hpre
  have hstep : ∀ G : {G : S → Set X // GoodFam f U G},
      ∃ G' : {G : S → Set X // GoodFam f U G}, ∀ s, G'.1 s ⊆ wSet f U G.1 s := by
    intro G
    obtain ⟨G', hG', hsub⟩ := exists_good_next hX hf hU G.2
    exact ⟨⟨G', hG'⟩, hsub⟩
  choose step hstep' using hstep
  let seq : ℕ → {G : S → Set X // GoodFam f U G} := fun n =>
    Nat.rec (motive := fun _ => {G : S → Set X // GoodFam f U G})
      ⟨G0, hG0c, hG0pf, hG0sub⟩ (fun _ g => step g) n
  exact ⟨fun n => (seq n).1, fun n => (seq n).2, fun n s => hstep' (seq n) s⟩

/-- The indexed refinement of the book's proof of 5.3.7: a cover `W` of `Y` indexed by `S × ℕ`,
refining `U`, whose members with a fixed second index form a point-finite family. -/
private lemma exists_indexed_refinement {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {S : Type u} [LinearOrder S] [WellFoundedLT S]
    (hX : IsWeaklyParacompact X) (f : X → Y) (hf : IsClosedMapping f)
    (hsurj : Function.Surjective f) (U : S → Set Y) (hU : IsOpenCover U) :
    ∃ W : S × ℕ → Set Y, IsOpenCover W ∧ (∀ p, W p ⊆ U p.1) ∧
      ∀ n, PointFinite (fun s : S => W (s, n)) := by
  obtain ⟨H, hH, hHnext⟩ := exists_levels hX hf hU
  have hcovH : ∀ n, ⋃ s, H n s = univ := fun n => (hH n).1.1
  have hpf : ∀ n, PointFinite (H n) := fun n => (hH n).2.1
  have hsub : ∀ n s, H n s ⊆ f ⁻¹' U s := fun n s => (hH n).2.2 s
  have hopen : ∀ n s, IsOpen (H n s) := fun n s => (hH n).1.2 s
  -- The covering property: every fibre lies inside a single member `H n s`.
  have hcover : ∀ y : Y, ∃ (s : S) (n : ℕ), ∀ z : X, f z = y → z ∈ H n s := by
    intro y
    obtain ⟨P, hP⟩ : ∃ P : Set S, ∀ s, s ∈ P ↔
        ∃ (j : ℕ) (z : X), f z = y ∧ ∀ t, s < t → z ∉ H j t :=
      ⟨{s : S | ∃ (j : ℕ) (z : X), f z = y ∧ ∀ t, s < t → z ∉ H j t}, fun s => Iff.rfl⟩
    have hPne : P.Nonempty := by
      obtain ⟨z0, hz0⟩ := hsurj y
      have hz : z0 ∈ ⋃ t, H 0 t := by rw [hcovH 0]; exact mem_univ _
      obtain ⟨t0, ht0⟩ := mem_iUnion.1 hz
      obtain ⟨m, _, hmax⟩ := Set.exists_max_image {t | z0 ∈ H 0 t} id (hpf 0 z0) ⟨t0, ht0⟩
      refine ⟨m, (hP m).2 ⟨0, z0, hz0, fun t ht hzt => ?_⟩⟩
      exact absurd (show t ≤ m from hmax t hzt) (not_le.2 ht)
    obtain ⟨s0, hs0, hmin⟩ := WellFounded.has_min wellFounded_lt P hPne
    obtain ⟨i1, x, hx, hxesc⟩ := (hP s0).1 hs0
    -- Claim A: every fibre point meets, on every level, some index at least `s0`.
    have hA : ∀ z : X, f z = y → ∀ j : ℕ, ∃ t, s0 ≤ t ∧ z ∈ H j t := by
      intro z hz j
      have hz' : z ∈ ⋃ t, H j t := by rw [hcovH j]; exact mem_univ _
      obtain ⟨t0, ht0⟩ := mem_iUnion.1 hz'
      obtain ⟨m, hm, hmax⟩ := Set.exists_max_image {t | z ∈ H j t} id (hpf j z) ⟨t0, ht0⟩
      by_contra hcon
      push Not at hcon
      have hlt : m < s0 := by
        by_contra h
        exact hcon m (not_lt.1 h) hm
      have hnP : m ∉ P := fun hmP => hmin m hmP hlt
      rw [hP m] at hnP
      have hex : ∃ t, m < t ∧ z ∈ H j t := by
        by_contra hc
        push Not at hc
        exact hnP ⟨j, z, hz, hc⟩
      obtain ⟨t, hmt, hzt⟩ := hex
      exact absurd (show t ≤ m from hmax t hzt) (not_le.2 hmt)
    have hB : ∀ z : X, f z = y → z ∈ H (i1 + 1) s0 := by
      intro z hz
      obtain ⟨t, hst, hzt⟩ := hA z hz (i1 + 1)
      have hw := mem_wSet_iff.1 (hHnext i1 t hzt)
      obtain ⟨t', htt', hxt'⟩ := hw.2 x (hx.trans hz.symm)
      have ht's : t' ≤ s0 := by
        by_contra h
        exact hxesc t' (not_le.1 h) hxt'
      have heq : t = s0 := le_antisymm (htt'.trans ht's) hst
      rw [heq] at hzt
      exact hzt
    exact ⟨s0, i1 + 1, hB⟩
  obtain ⟨W, hW⟩ : ∃ W : S × ℕ → Set Y, ∀ (p : S × ℕ) (y : Y),
      y ∈ W p ↔ ∀ z : X, f z = y → z ∈ H p.2 p.1 :=
    ⟨fun p => {y | ∀ z : X, f z = y → z ∈ H p.2 p.1}, fun p y => Iff.rfl⟩
  have hWeq : ∀ p, W p = (f '' (H p.2 p.1)ᶜ)ᶜ := by
    intro p
    ext y
    rw [hW, mem_compl_iff, mem_image]
    constructor
    · rintro hy ⟨z, hz, hfz⟩
      exact hz (hy z hfz)
    · intro hy z hfz
      by_contra hc
      exact hy ⟨z, hc, hfz⟩
  have hWopen : ∀ p, IsOpen (W p) := by
    intro p
    rw [hWeq p]
    exact (hf.2 _ (hopen p.2 p.1).isClosed_compl).isOpen_compl
  have hWc : IsOpenCover W := by
    refine ⟨Set.eq_univ_of_forall fun y => ?_, hWopen⟩
    obtain ⟨s, n, hsn⟩ := hcover y
    exact mem_iUnion.2 ⟨(s, n), (hW (s, n) y).2 hsn⟩
  refine ⟨W, hWc, ?_, ?_⟩
  · rintro ⟨s, n⟩ y hy
    obtain ⟨z, rfl⟩ := hsurj y
    exact hsub n s ((hW (s, n) (f z)).1 hy z rfl)
  · intro n y
    obtain ⟨z, rfl⟩ := hsurj y
    exact (hpf n z).subset fun s hs => (hW (s, n) (f z)).1 hs z rfl

/-- Engelking 5.3.7 (Worrell's theorem). If a weakly paracompact space admits a closed mapping
onto a Hausdorff space, then the target space is weakly paracompact. -/
theorem isWeaklyParacompact_of_surjective_isClosedMapping {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsWeaklyParacompact X) (hY : T2Space Y)
    (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f) :
    IsWeaklyParacompact Y := by
  classical
  refine ⟨hY, fun S U hU => ?_⟩
  -- A well-ordering of the index set, as in the book.
  let hlo : LinearOrder S := linearOrderOfSTO WellOrderingRel
  have hwf : WellFoundedLT S := ⟨fun a => (WellOrderingRel.isWellOrder (α := S)).wf.apply a⟩
  obtain ⟨W, hWc, hWsub, hWpf⟩ := exists_indexed_refinement hX f hf hsurj U hU
  -- Each second-coordinate slice of `W` is point-finite.
  have hF : ∀ n : ℕ, PointFinite (fun p : ↥({q : S × ℕ | q.2 = n} : Set (S × ℕ)) => W p) := by
    intro n y
    refine Set.Finite.of_finite_image
      (f := fun p : ↥({q : S × ℕ | q.2 = n} : Set (S × ℕ)) => p.1.1)
      ((hWpf n y).subset ?_) ?_
    · rintro _ ⟨p, hp, rfl⟩
      have hp2 : (p : S × ℕ).2 = n := p.2
      have hpn : (((p : S × ℕ).1, n) : S × ℕ) = (p : S × ℕ) := Prod.ext rfl hp2.symm
      show y ∈ W ((p : S × ℕ).1, n)
      rw [hpn]
      exact hp
    · intro p _ q _ hpq
      have hp2 : (p : S × ℕ).2 = n := p.2
      have hq2 : (q : S × ℕ).2 = n := q.2
      exact Subtype.ext (Prod.ext hpq (hp2.trans hq2.symm))
  obtain ⟨T, B, hB, hBref, hBpf⟩ :=
    exists_pointFinite_openRefinement_of_isClosedMapping_surjective_of_isWeaklyParacompact
      hX f hf hsurj W hWc
      ⟨fun n => {q : S × ℕ | q.2 = n}, hF, Set.eq_univ_of_forall fun q => mem_iUnion.2 ⟨q.2, rfl⟩⟩
  refine ⟨T, B, hB, fun t => ?_, hBpf⟩
  obtain ⟨p, hp⟩ := hBref t
  exact ⟨p.1, hp.trans (hWsub p)⟩

end Engelking

end I5_3_7

section I5_3_8

open Set Topology
namespace Engelking

universe u

/-- Chains can be enlarged: a chain in a subfamily is a chain in the family. -/
private theorem isChainFromTo_mono' {X : Type u} {𝒜 𝒟 : Set (Set X)} {P Q : Set X} (h : 𝒟 ⊆ 𝒜)
    (hc : IsChainFromTo 𝒟 P Q) : IsChainFromTo 𝒜 P Q := by
  obtain ⟨l, hl, hh, hlast, hch⟩ := hc
  exact ⟨l, fun C hC => h (hl C hC), hh, hlast, hch⟩

/-- Two chains joined through an overlap give a chain. -/
private theorem isChainFromTo_trans' {X : Type u} {𝒜 : Set (Set X)} {P A B Q : Set X}
    (h₁ : IsChainFromTo 𝒜 P A) (h₂ : IsChainFromTo 𝒜 B Q) (hAB : (A ∩ B).Nonempty) :
    IsChainFromTo 𝒜 P Q := by
  obtain ⟨l₁, hl₁, hh₁, hlast₁, hch₁⟩ := h₁
  obtain ⟨l₂, hl₂, hh₂, hlast₂, hch₂⟩ := h₂
  have hne₁ : l₁ ≠ [] := by rintro rfl; simp at hh₁
  have hne₂ : l₂ ≠ [] := by rintro rfl; simp at hh₂
  refine ⟨l₁ ++ l₂, ?_, ?_, ?_, ?_⟩
  · intro C hC
    rcases List.mem_append.1 hC with h | h
    · exact hl₁ C h
    · exact hl₂ C h
  · rw [List.head?_append_of_ne_nil _ hne₁, hh₁]
  · rw [List.getLast?_append_of_ne_nil _ hne₂, hlast₂]
  · refine hch₁.append hch₂ ?_
    intro x hx y hy
    rw [hlast₁] at hx
    rw [hh₂] at hy
    simp only [Option.mem_def, Option.some.injEq] at hx hy
    subst hx hy
    exact hAB

/-- For a chain of connected subfamilies, the union is a connected subfamily of `𝒜`. -/
private theorem sUnion_chain_connected {X : Type u} {𝒜 : Set (Set X)} (c : Set (Set (Set X)))
    (hc : c ⊆ {𝒟 : Set (Set X) | 𝒟 ⊆ 𝒜 ∧ IsConnectedFamily 𝒟})
    (hch : IsChain (· ⊆ ·) c) :
    (⋃₀ c) ⊆ 𝒜 ∧ IsConnectedFamily (⋃₀ c) := by
  refine ⟨?_, ?_⟩
  · intro C hC
    obtain ⟨𝒟, h𝒟, hC𝒟⟩ := Set.mem_sUnion.1 hC
    have e : 𝒟 ⊆ 𝒜 ∧ IsConnectedFamily 𝒟 := hc h𝒟
    exact e.1 hC𝒟
  · intro A hA B hB
    obtain ⟨𝒟₁, h₁, hA₁⟩ := Set.mem_sUnion.1 hA
    obtain ⟨𝒟₂, h₂, hB₂⟩ := Set.mem_sUnion.1 hB
    have e₁ : 𝒟₁ ⊆ 𝒜 ∧ IsConnectedFamily 𝒟₁ := hc h₁
    have e₂ : 𝒟₂ ⊆ 𝒜 ∧ IsConnectedFamily 𝒟₂ := hc h₂
    rcases hch.total h₁ h₂ with h | h
    · exact isChainFromTo_mono' (subset_sUnion_of_mem h₂)
        (e₂.2 A (h hA₁) B hB₂)
    · exact isChainFromTo_mono' (subset_sUnion_of_mem h₁)
        (e₁.2 A hA₁ B (h hB₂))

/-- Engelking 5.3.8. Every family `𝒜` of sets is the union of its components: the union of all
components of `𝒜` (as a family of sets) is `𝒜` itself. -/
theorem sUnion_components_eq_self {X : Type u} (𝒜 : Set (Set X)) :
    ⋃₀ {𝒞 : Set (Set X) | IsComponentOf 𝒜 𝒞} = 𝒜 := by
  apply Set.Subset.antisymm
  · intro A hA
    obtain ⟨𝒞, h𝒞, hA𝒞⟩ := Set.mem_sUnion.1 hA
    have h : IsComponentOf 𝒜 𝒞 := h𝒞
    exact h.1 hA𝒞
  · intro A hA
    obtain ⟨m, hxm, hmax⟩ := zorn_subset_nonempty
      {𝒟 : Set (Set X) | 𝒟 ⊆ 𝒜 ∧ IsConnectedFamily 𝒟}
      (fun c hc hch _ => by
        obtain ⟨hS₁, hS₂⟩ := sUnion_chain_connected c hc hch
        exact ⟨⋃₀ c, ⟨hS₁, hS₂⟩, fun s hs => subset_sUnion_of_mem hs⟩)
      {A}
      (by
        refine ⟨singleton_subset_iff.2 hA, ?_⟩
        intro P hP Q hQ
        rw [Set.mem_singleton_iff.1 hP, Set.mem_singleton_iff.1 hQ]
        exact isChainFromTo_self (Set.mem_singleton A))
    have hcomp : IsComponentOf 𝒜 m :=
      ⟨hmax.1.1, hmax.1.2, fun 𝒟 h1 h2 h3 =>
        Set.Subset.antisymm (hmax.2 (show 𝒟 ∈ {𝒟 : Set (Set X) | 𝒟 ⊆ 𝒜 ∧ IsConnectedFamily 𝒟} from
          ⟨h1, h2⟩) h3) h3⟩
    exact Set.mem_sUnion.2 ⟨m, hcomp, hxm (Set.mem_singleton A)⟩

/-- Engelking 5.3.8. Distinct components of a family `𝒜` are disjoint: if `𝒜₁` and `𝒜₂` are distinct
components of `𝒜`, then the unions of their members have empty intersection. -/
theorem sUnion_inter_sUnion_eq_empty_of_isComponentOf_ne {X : Type u} {𝒜 𝒜₁ 𝒜₂ : Set (Set X)}
    (h₁ : IsComponentOf 𝒜 𝒜₁) (h₂ : IsComponentOf 𝒜 𝒜₂) (hne : 𝒜₁ ≠ 𝒜₂) :
    (⋃₀ 𝒜₁) ∩ (⋃₀ 𝒜₂) = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨hx1, hx2⟩
  obtain ⟨A, hA, hxA⟩ := Set.mem_sUnion.1 hx1
  obtain ⟨B, hB, hxB⟩ := Set.mem_sUnion.1 hx2
  have hAB : (A ∩ B).Nonempty := ⟨x, hxA, hxB⟩
  have hBA : (B ∩ A).Nonempty := by rw [Set.inter_comm]; exact hAB
  have hsub : 𝒜₁ ∪ 𝒜₂ ⊆ 𝒜 := Set.union_subset h₁.1 h₂.1
  have hconn : IsConnectedFamily (𝒜₁ ∪ 𝒜₂) := by
    have c₁ : IsConnectedFamily 𝒜₁ := h₁.2.1
    have c₂ : IsConnectedFamily 𝒜₂ := h₂.2.1
    have up₁ : ∀ {P Q : Set X}, IsChainFromTo 𝒜₁ P Q → IsChainFromTo (𝒜₁ ∪ 𝒜₂) P Q :=
      fun h => isChainFromTo_mono' Set.subset_union_left h
    have up₂ : ∀ {P Q : Set X}, IsChainFromTo 𝒜₂ P Q → IsChainFromTo (𝒜₁ ∪ 𝒜₂) P Q :=
      fun h => isChainFromTo_mono' Set.subset_union_right h
    intro P hP Q hQ
    rcases (Set.mem_union P 𝒜₁ 𝒜₂).1 hP with hP | hP <;>
      rcases (Set.mem_union Q 𝒜₁ 𝒜₂).1 hQ with hQ | hQ
    · exact up₁ (c₁ P hP Q hQ)
    · exact isChainFromTo_trans' (up₁ (c₁ P hP A hA)) (up₂ (c₂ B hB Q hQ)) hAB
    · exact isChainFromTo_trans' (up₂ (c₂ P hP B hB)) (up₁ (c₁ A hA Q hQ)) hBA
    · exact up₂ (c₂ P hP Q hQ)
  have m₁ : 𝒜₁ ∪ 𝒜₂ = 𝒜₁ :=
    h₁.2.2 (𝒜₁ ∪ 𝒜₂) hsub hconn Set.subset_union_left
  have m₂ : 𝒜₁ ∪ 𝒜₂ = 𝒜₂ :=
    h₂.2.2 (𝒜₁ ∪ 𝒜₂) hsub hconn Set.subset_union_right
  exact hne (m₁.symm.trans m₂)

end Engelking

end I5_3_8

section I5_3_D_remark_inverse_limit

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-inverse-limit (cited: Problem 5.5.4(c)). The limit of an inverse sequence of
weakly paracompact spaces need not be weakly paracompact: there is an inverse sequence `S` indexed by the
positive integers, with every term weakly paracompact, whose limit `S.Limit` is not weakly paracompact. -/
def Cited.exists_inverseSequence_limit_not_isWeaklyParacompact : Prop :=
  ∃ (X : ℕ+ → Type u) (_ : ∀ i, TopologicalSpace (X i)) (S : InverseSequence X),
    (∀ i, IsWeaklyParacompact (X i)) ∧ ¬ IsWeaklyParacompact S.Limit

end Engelking

end I5_3_D_remark_inverse_limit

section I5_3_D_remark_paracompact_implies_weakly

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-paracompact-implies-weakly. Every paracompact space is weakly paracompact. -/
theorem isWeaklyParacompact_of_isParacompact {X : Type u} [TopologicalSpace X]
    (h : IsParacompact X) : IsWeaklyParacompact X := by
  -- Same Hausdorff property and refinements; a locally finite refinement is point-finite,
  -- which is the glossary bridge `IsParacompact.isWeaklyParacompact`.
  exact IsParacompact.isWeaklyParacompact h

/-- Engelking 5.3.D.remark-paracompact-implies-weakly (cited: Example 5.3.4 and Problem 5.5.3(c)).
The converse fails: some weakly paracompact space is not paracompact. -/
def Cited.exists_isWeaklyParacompact_not_isParacompact.{w} : Prop :=
  ∃ (X : Type w) (_ : TopologicalSpace X), IsWeaklyParacompact X ∧ ¬ IsParacompact X

end Engelking

end I5_3_D_remark_paracompact_implies_weakly

section I5_3_D_remark_strongly_paracompact_implies_paracompact

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-strongly-paracompact-implies-paracompact (cited: Exercise 5.3.F(b) and Exercise 6.1.E).
Every strongly paracompact space is paracompact. The book does not prove this in the text. -/
def Cited.isParacompact_of_isStronglyParacompact : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsStronglyParacompact X → IsParacompact X

/-- Engelking 5.3.D.remark-strongly-paracompact-implies-paracompact (cited: Exercise 5.3.F(b) and Exercise 6.1.E).
The converse fails: some paracompact space is not strongly paracompact. The book does not prove this in the text. -/
def Cited.exists_isParacompact_not_isStronglyParacompact : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X), IsParacompact X ∧ ¬ IsStronglyParacompact X

/-- Engelking 5.3.D.remark-strongly-paracompact-implies-paracompact (a consequence, with the cited fact as a
hypothesis). A strongly paracompact space is normal: it is paracompact by the cited fact, and paracompact
Hausdorff spaces are normal. -/
theorem isNormalSpace_of_isStronglyParacompact
    (hcited : Cited.isParacompact_of_isStronglyParacompact.{u}) :
    ∀ (X : Type u) [TopologicalSpace X], IsStronglyParacompact X → IsNormalSpace X := by
  intro X _ hX
  -- Strongly paracompact gives paracompact by the cited fact; paracompact Hausdorff spaces are normal.
  obtain ⟨h2, hpar⟩ := (isParacompact_iff.1 (hcited X hX))
  rw [isNormalSpace_iff]
  exact ⟨inferInstance, inferInstance⟩

end Engelking

end I5_3_D_remark_strongly_paracompact_implies_paracompact

section I5_3_D_remark_weakly_normal_not_cwn

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-weakly-normal-not-cwn (cited: Problem 5.5.3(c)). There exist weakly paracompact normal
spaces which are not collectionwise normal. The book does not prove this in the text; it relies on the problem. -/
def Cited.exists_isWeaklyParacompact_isNormal_not_isCollectionwiseNormal.{w} : Prop :=
  ∃ (X : Type w) (_ : TopologicalSpace X), IsWeaklyParacompact X ∧ IsNormalSpace X ∧ ¬ IsCollectionwiseNormal X

end Engelking

end I5_3_D_remark_weakly_normal_not_cwn

section I5_3_D_remark_yasui

open Set Topology
namespace Engelking

universe w

/-- Engelking 5.3.D.remark-yasui (cited: Yasui [1967]). Let `X` be a regular space with a locally finite
closed cover `{F_s}` by strongly paracompact subspaces, such that the boundary (frontier) of each `F_s` in `X`
has the local Lindelöf property: every point of the boundary has a neighbourhood, within the boundary, whose
closure is a Lindelöf space. Then `X` is strongly paracompact. The book does not prove this in the text; it
relies on Yasui's result. -/
def Cited.isStronglyParacompact_of_locallyFinite_closedCover_boundary_locallyLindelof : Prop :=
  ∀ (X : Type w) [TopologicalSpace X] (S : Type w) (F : S → Set X),
    IsRegularSpace X →
    IsClosedCover F →
    LocallyFiniteFamily F →
    (∀ s, IsStronglyParacompact ↥(F s)) →
    (∀ s, ∀ x : ↥(frontier (F s)), ∃ U : Set ↥(frontier (F s)),
        IsNbhd x U ∧ IsLindelofSpace ↥(closure U)) →
    IsStronglyParacompact X

end Engelking

end I5_3_D_remark_yasui

section I5_4_10

open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u}

/-- If `W (k+1)` star refines `W k`, then for a member `A` of `W (k+1)` there is one member of `W k`
containing every member of `W (k+1)` that meets `A`. -/
private theorem star_member_sub {W : ℕ → Set (Set X)} {k : ℕ} (h : IsStarRefinementSet (W (k + 1)) (W k))
    {A : Set X} (hA : A ∈ W (k + 1)) :
    ∃ C ∈ W k, ∀ A' ∈ W (k + 1), (A ∩ A').Nonempty → A' ⊆ C := by
  unfold IsStarRefinementSet IsStarRefinement at h
  obtain ⟨⟨C, hC⟩, hsub⟩ := h ⟨A, hA⟩
  refine ⟨C, hC, fun A' hA' hne y hy => hsub ?_⟩
  exact mem_starOfSet_iff.2 ⟨⟨A', hA'⟩, hne, hy⟩

/-- The pairs of points that lie together in some member of `W k`. -/
private def devRel (W : ℕ → Set (Set X)) (k : ℕ) : Set (X × X) :=
  {p | ∃ A ∈ W k, p.1 ∈ A ∧ p.2 ∈ A}

private theorem devRel_refl {W : ℕ → Set (Set X)} (hcov : ∀ k, ⋃₀ W k = univ) (k : ℕ) (x : X) :
    (x, x) ∈ devRel W k := by
  have hx : x ∈ ⋃₀ W k := by rw [hcov k]; exact mem_univ x
  obtain ⟨A, hA, hxA⟩ := hx
  exact ⟨A, hA, hxA, hxA⟩

private theorem devRel_swap (W : ℕ → Set (Set X)) (k : ℕ) {p : X × X} (hp : p ∈ devRel W k) :
    Prod.swap p ∈ devRel W k := by
  obtain ⟨A, hA, h1, h2⟩ := hp
  exact ⟨A, hA, h2, h1⟩

private theorem devRel_succ_subset {W : ℕ → Set (Set X)} (hstar : ∀ k, IsStarRefinementSet (W (k + 1)) (W k))
    (k : ℕ) : devRel W (k + 1) ⊆ devRel W k := by
  rintro ⟨x, y⟩ ⟨A, hA, hx, hy⟩
  obtain ⟨C, hC, hsub⟩ := star_member_sub (hstar k) hA
  exact ⟨C, hC, hsub A hA ⟨x, hx, hx⟩ hx, hsub A hA ⟨x, hx, hx⟩ hy⟩

private theorem devRel_comp_subset {W : ℕ → Set (Set X)} (hstar : ∀ k, IsStarRefinementSet (W (k + 1)) (W k))
    (k : ℕ) : ∀ p : X × X, (∃ z : X, (p.1, z) ∈ devRel W (k + 1) ∧ (z, p.2) ∈ devRel W (k + 1)) →
      p ∈ devRel W k := by
  rintro ⟨x, y⟩ ⟨z, ⟨A, hA, hxA, hzA⟩, ⟨A', hA', hzA', hyA'⟩⟩
  obtain ⟨C, hC, hsub⟩ := star_member_sub (hstar k) hA
  have hA'C : A' ⊆ C := hsub A' hA' ⟨z, hzA, hzA'⟩
  exact ⟨C, hC, hsub A hA ⟨x, hxA, hxA⟩ hxA, hA'C hyA'⟩

/-- The uniform basis generated by the relations `devRel W k`. -/
private def devBasis (W : ℕ → Set (Set X)) (hanti : Antitone (devRel W)) : FilterBasis (X × X) where
  sets := {s | ∃ k, devRel W k = s}
  nonempty := ⟨devRel W 0, 0, rfl⟩
  inter_sets := by
    rintro _ _ ⟨a, rfl⟩ ⟨b, rfl⟩
    exact ⟨devRel W (max a b), ⟨max a b, rfl⟩,
      Set.subset_inter (hanti (le_max_left a b)) (hanti (le_max_right a b))⟩

private theorem devBasis_hasBasis {W : ℕ → Set (Set X)} (hanti : Antitone (devRel W)) :
    (devBasis W hanti).filter.HasBasis (fun _ : ℕ => True) (devRel W) := by
  rw [Filter.hasBasis_iff]
  intro t
  rw [FilterBasis.mem_filter_iff]
  constructor
  · rintro ⟨s, ⟨k, rfl⟩, hs⟩
    exact ⟨k, trivial, hs⟩
  · rintro ⟨k, -, hk⟩
    exact ⟨devRel W k, ⟨k, rfl⟩, hk⟩

end Helpers

/-- Engelking 5.4.10. A topological space is metrizable exactly when it is a `T₀`-space and has a development
`W 0, W 1, …` such that each `W (i+1)` is a star refinement of `W i`. -/
theorem isMetrizable_iff_t0_and_exists_development_starRefinement (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔
      (T0Space X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W ∧ ∀ i : ℕ, IsStarRefinementSet (W (i + 1)) (W i)) := by
  constructor
  · -- Forward: a metric gives the development of balls of radii `(1/4)^k`.
    rintro ⟨ρ, hρ, hτ⟩
    have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 ⟨ρ, hρ, hτ⟩
    have hP : IsPseudometric ρ := hρ.1
    have hopen : ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U := fun U => by
      rw [← isOpen_metricTopology_iff, hτ]
    have hball : ∀ (x : X) (r : ℝ), IsOpen (openBall ρ x r) := by
      intro x r
      rw [hopen]
      intro y hy
      have hy' : ρ x y < r := hy
      refine ⟨r - ρ x y, by linarith, fun z hz => ?_⟩
      show ρ x z < r
      have := hP.2.2.2 x y z
      linarith
    have hcov : ∀ k : ℕ, ⋃₀ (Set.range (fun x : X => openBall ρ x ((1 / 4 : ℝ) ^ k))) = univ := by
      intro k
      refine eq_univ_of_forall fun x => ⟨openBall ρ x ((1 / 4 : ℝ) ^ k), ⟨x, rfl⟩, ?_⟩
      show ρ x x < (1 / 4 : ℝ) ^ k
      rw [hP.1 x]
      positivity
    have hdev : IsDevelopment (fun k : ℕ => Set.range (fun x : X => openBall ρ x ((1 / 4 : ℝ) ^ k))) := by
      refine ⟨fun k => ⟨hcov k, ?_⟩, ?_⟩
      · rintro _ ⟨x, rfl⟩
        exact hball x _
      · intro x U hU
        obtain ⟨hUo, hxU⟩ := hU
        obtain ⟨r, hr, hUr⟩ := (hopen U).1 hUo x hxU
        obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < r / 2 by positivity)
          (show (1 / 4 : ℝ) < 1 by norm_num)
        refine ⟨n, fun y hy => hUr y ?_⟩
        obtain ⟨A, hA, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
        obtain ⟨z, rfl⟩ := hA
        have h1 : ρ z x < (1 / 4 : ℝ) ^ n := hxA
        have h2 : ρ z y < (1 / 4 : ℝ) ^ n := hyA
        have h3 := hP.2.2.2 x z y
        have h4 := hP.2.2.1 x z
        linarith
    refine ⟨inferInstance, fun k : ℕ => Set.range (fun x : X => openBall ρ x ((1 / 4 : ℝ) ^ k)), hdev, ?_⟩
    intro k
    unfold IsStarRefinementSet IsStarRefinement
    rintro ⟨B, x, rfl⟩
    refine ⟨⟨openBall ρ x ((1 / 4 : ℝ) ^ k), ⟨x, rfl⟩⟩, fun y hy => ?_⟩
    obtain ⟨⟨A, z, rfl⟩, ⟨w, hwB, hwA⟩, hyA⟩ := mem_starOfSet_iff.1 hy
    have hxw : ρ x w < (1 / 4 : ℝ) ^ (k + 1) := hwB
    have hzw : ρ z w < (1 / 4 : ℝ) ^ (k + 1) := hwA
    have hzy : ρ z y < (1 / 4 : ℝ) ^ (k + 1) := hyA
    have hs : (1 / 4 : ℝ) ^ k = 4 * (1 / 4 : ℝ) ^ (k + 1) := by
      rw [pow_succ]; ring
    have hs0 : (0 : ℝ) < (1 / 4 : ℝ) ^ (k + 1) := by positivity
    show ρ x y < (1 / 4 : ℝ) ^ k
    have t1 := hP.2.2.2 x w y
    have t2 := hP.2.2.2 w z y
    have t3 := hP.2.2.1 w z
    linarith
  · -- Backward: the development with star refinements gives uniform structure, hence metrizability.
    rintro ⟨hT0, W, hdev, hstar⟩
    have hcov : ∀ k, ⋃₀ W k = univ := fun k => hdev.1 k |>.1
    have hanti : Antitone (devRel W) := antitone_nat_of_succ_le fun k => devRel_succ_subset hstar k
    let B := devBasis W hanti
    let C : UniformSpace.Core X := UniformSpace.Core.mkOfBasis B
      (fun r hr x => by
        obtain ⟨k, rfl⟩ := hr
        exact devRel_refl hcov k x)
      (fun r hr => by
        obtain ⟨k, rfl⟩ := hr
        exact ⟨devRel W k, ⟨k, rfl⟩, fun p hp => devRel_swap W k hp⟩)
      (fun r hr => by
        obtain ⟨k, rfl⟩ := hr
        exact ⟨devRel W (k + 1), ⟨k + 1, rfl⟩, fun p hp => devRel_comp_subset hstar k p hp⟩)
    have hpre : ∀ (x : X) (k : ℕ), Prod.mk x ⁻¹' devRel W k = starOfPointSet (W k) x := by
      intro x k
      ext y
      rw [mem_starOfPointSet_iff]
      exact Iff.rfl
    have hstar_nhds : ∀ (x : X) (k : ℕ), starOfPointSet (W k) x ∈ nhds x := by
      intro x k
      have hx : x ∈ ⋃₀ W k := by rw [hcov k]; exact mem_univ x
      obtain ⟨A, hA, hxA⟩ := hx
      have hAsub : A ⊆ starOfPointSet (W k) x := fun y hy => mem_starOfPointSet_iff.2 ⟨A, hA, hxA, hy⟩
      have hAn : A ∈ nhds x := ((hdev.1 k).2 A hA).mem_nhds hxA
      exact Filter.mem_of_superset hAn hAsub
    have hnhds : ∀ (x : X) (S : Set X), S ∈ nhds x ↔ ∃ k, starOfPointSet (W k) x ⊆ S := by
      intro x S
      constructor
      · intro hS
        obtain ⟨V, hVS, hVo, hxV⟩ := mem_nhds_iff.1 hS
        obtain ⟨k, hk⟩ := hdev.2 x V ⟨hVo, hxV⟩
        exact ⟨k, hk.trans hVS⟩
      · rintro ⟨k, hk⟩
        exact Filter.mem_of_superset (hstar_nhds x k) hk
    have hcomap : ∀ (x : X) (S : Set X),
        S ∈ Filter.comap (Prod.mk x) (devBasis W hanti).filter ↔ ∃ k, starOfPointSet (W k) x ⊆ S := by
      intro x S
      refine (((devBasis_hasBasis hanti).comap (Prod.mk x)).mem_iff).trans ?_
      simp only [true_and, hpre]
    have htop : C.toTopologicalSpace = ‹TopologicalSpace X› := by
      refine TopologicalSpace.ext_nhds fun x => ?_
      rw [C.nhds_toTopologicalSpace x]
      exact Filter.ext fun S => (hcomap x S).trans (hnhds x S).symm
    have hcount : (devBasis W hanti).filter.IsCountablyGenerated :=
      (devBasis_hasBasis hanti).isCountablyGenerated
    have : TopologicalSpace.PseudoMetrizableSpace X :=
      ⟨⟨UniformSpace.ofCore C, htop, hcount⟩⟩
    have : T0Space X := hT0
    exact isMetrizable_iff_metrizableSpace.2 inferInstance

end Engelking

end I5_4_10

section I5_4_3

open Set Topology
namespace Engelking

universe u

/-- Unfolding of membership in `maximalMembers`. -/
private theorem mem_maximalMembers_iff' {X : Type u} {𝒜 : Set (Set X)} {A : Set X} :
    A ∈ maximalMembers 𝒜 ↔ A ∈ 𝒜 ∧ ∀ A' ∈ 𝒜, A ⊆ A' → A' = A :=
  Iff.rfl

/-- Engelking 5.4.3. For a point-regular base `𝓑`, the family `𝓑^m` of maximal members of `𝓑` is contained in `𝓑`. -/
theorem IsPointRegularBase.maximalMembers_subset {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (_h : IsPointRegularBase 𝓑) : maximalMembers 𝓑 ⊆ 𝓑 := by
  intro A hA
  exact (mem_maximalMembers_iff'.1 hA).1

/-- Engelking 5.4.3. For a point-regular base `𝓑`, the family `𝓑^m` of maximal members of `𝓑` covers the space. -/
theorem IsPointRegularBase.sUnion_maximalMembers_eq_univ {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (_h : IsPointRegularBase 𝓑) : ⋃₀ maximalMembers 𝓑 = univ := by
  obtain ⟨hB, hfin⟩ := _h
  refine eq_univ_of_forall fun x => ?_
  rw [mem_sUnion]
  by_contra hno
  -- every member containing `x` is properly contained in some member containing `x`
  have nonmax : ∀ A ∈ 𝓑, x ∈ A → ∃ A' ∈ 𝓑, A ⊆ A' ∧ A' ≠ A := by
    intro A hA hxA
    by_contra hc
    push Not at hc
    exact hno ⟨A, mem_maximalMembers_iff'.2 ⟨hA, hc⟩, hxA⟩
  obtain ⟨A0, hA0B, hxA0⟩ : ∃ A ∈ 𝓑, x ∈ A := by
    obtain ⟨A, hAB, hA⟩ := hB.2 univ isOpen_univ ⟨x, mem_univ x⟩
    have hx : x ∈ ⋃₀ A := by
      rw [← hA]
      exact mem_univ x
    obtain ⟨t, htA, hxt⟩ := hx
    exact ⟨t, hAB htA, hxt⟩
  have hU0 : IsNbhd x A0 := ⟨hB.1 A0 hA0B, hxA0⟩
  have hSfin := hfin x A0 hU0
  -- the finite set of members containing `x` and meeting `X \ A0` is nonempty
  have hSne : ({A ∈ 𝓑 | x ∈ A ∧ (A ∩ A0ᶜ).Nonempty}).Nonempty := by
    obtain ⟨A', hA'B, hsub, hne⟩ := nonmax A0 hA0B hxA0
    refine ⟨A', hA'B, hsub hxA0, ?_⟩
    by_contra hc
    apply hne
    apply Set.Subset.antisymm _ hsub
    intro y hy
    by_contra hy'
    exact hc ⟨y, hy, hy'⟩
  obtain ⟨M, hMS, hMmax⟩ := hSfin.exists_maximal hSne
  obtain ⟨hMB, hxM, hMne⟩ : M ∈ 𝓑 ∧ x ∈ M ∧ (M ∩ A0ᶜ).Nonempty := hMS
  obtain ⟨A', hA'B, hsub, hne⟩ := nonmax M hMB hxM
  have hA'S : A' ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ A0ᶜ).Nonempty} := by
    obtain ⟨y, hyM, hyA⟩ := hMne
    exact ⟨hA'B, hsub hxM, ⟨y, hsub hyM, hyA⟩⟩
  have hle : A' ⊆ M := hMmax hA'S hsub
  exact hne (Set.Subset.antisymm hle hsub)

/-- Engelking 5.4.3. For a regular base `𝓑`, the family `𝓑^m` of maximal members of `𝓑` covers the space. -/
theorem IsRegularBase.sUnion_maximalMembers_eq_univ {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (_h : IsRegularBase 𝓑) : ⋃₀ maximalMembers 𝓑 = univ :=
  IsPointRegularBase.sUnion_maximalMembers_eq_univ (IsRegularBase.isPointRegularBase _h)

/-- Engelking 5.4.3. For a point-regular base `𝓑`, the family `𝓑^m` of maximal members of `𝓑` is point-finite. -/
theorem IsPointRegularBase.maximalMembers_pointFinite {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (_h : IsPointRegularBase 𝓑) : PointFiniteSet (maximalMembers 𝓑) := by
  obtain ⟨hB, hfin⟩ := _h
  unfold PointFiniteSet
  intro x
  by_cases hx : ∃ U ∈ maximalMembers 𝓑, x ∈ U
  · obtain ⟨U, hUm, hxU⟩ := hx
    obtain ⟨hUB, -⟩ := mem_maximalMembers_iff'.1 hUm
    have hT := hfin x U ⟨hB.1 U hUB, hxU⟩
    refine (hT.insert U).subset ?_
    intro A hA
    obtain ⟨hAm, hxA⟩ := hA
    obtain ⟨hAB, hAmax⟩ := mem_maximalMembers_iff'.1 hAm
    rw [Set.mem_insert_iff]
    by_cases hAU : A = U
    · exact Or.inl hAU
    · right
      refine ⟨hAB, hxA, ?_⟩
      by_contra hc
      have hsub : A ⊆ U := fun y hy => by
        by_contra hyU
        exact hc ⟨y, hy, hyU⟩
      exact hAU (hAmax U hUB hsub).symm
  · refine Set.finite_empty.subset ?_
    intro A hA
    obtain ⟨hAm, hxA⟩ := hA
    exact absurd ⟨A, hAm, hxA⟩ hx

/-- Engelking 5.4.3. For a regular base `𝓑`, the family `𝓑^m` of maximal members of `𝓑` is locally finite. -/
theorem IsRegularBase.maximalMembers_locallyFinite {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (_h : IsRegularBase 𝓑) : LocallyFiniteSet (maximalMembers 𝓑) := by
  have hcov := IsRegularBase.sUnion_maximalMembers_eq_univ _h
  obtain ⟨hB, hreg⟩ := _h
  unfold LocallyFiniteSet LocallyFiniteFamily
  intro x
  obtain ⟨U, hUm, hxU⟩ : ∃ U ∈ maximalMembers 𝓑, x ∈ U := by
    have hx : x ∈ ⋃₀ maximalMembers 𝓑 := by
      rw [hcov]
      exact mem_univ x
    exact hx
  obtain ⟨hUB, hUmax⟩ := mem_maximalMembers_iff'.1 hUm
  obtain ⟨V, hV, -, hfinV⟩ := hreg x U ⟨hB.1 U hUB, hxU⟩
  refine ⟨V, hV, ?_⟩
  have hpre : (Subtype.val ⁻¹' insert U {A ∈ 𝓑 | (A ∩ V).Nonempty ∧ (A ∩ Uᶜ).Nonempty} :
      Set (maximalMembers 𝓑)).Finite :=
    Set.Finite.preimage Subtype.val_injective.injOn (hfinV.insert U)
  refine hpre.subset ?_
  intro s hs
  obtain ⟨y, hyV, hys⟩ := hs
  show (s : Set X) ∈ insert U {A ∈ 𝓑 | (A ∩ V).Nonempty ∧ (A ∩ Uᶜ).Nonempty}
  obtain ⟨hsB, hsmax⟩ := mem_maximalMembers_iff'.1 s.2
  by_cases hsU : (s : Set X) = U
  · rw [Set.mem_insert_iff]
    exact Or.inl hsU
  · rw [Set.mem_insert_iff]
    right
    refine ⟨hsB, ⟨y, hys, hyV⟩, ?_⟩
    by_contra hc
    have hsub : (s : Set X) ⊆ U := fun z hz => by
      by_contra hzU
      exact hc ⟨z, hz, hzU⟩
    exact hsU (hsmax U hUB hsub).symm

end Engelking

end I5_4_3

section I5_4_4

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.4.4. (Base modification lemma, base part.) Let `𝓑` be a base for a `T₁`-space `X`, and let
`𝓑' ⊆ 𝓑` be a point-finite cover of `X`. Then `(𝓑 \ 𝓑') ∪ 𝓘(X)` is again a base for `X`, where `𝓘(X)` is the
family of open one-point sets. -/
theorem isBase_diff_union_openSingletons
    (X : Type u) [TopologicalSpace X] [T1Space X]
    {𝓑 𝓑' : Set (Set X)} (hB : IsBase 𝓑) (hsub : 𝓑' ⊆ 𝓑)
    (_hcov : IsCoverSet 𝓑') (hpf : PointFiniteSet 𝓑') :
    IsBase ((𝓑 \ 𝓑') ∪ openSingletons X) := by
  -- the covering property of `𝓑'` is not needed for this part
  rw [isBase_iff_forall_isNbhd] at hB ⊢
  obtain ⟨hBopen, hBnb⟩ := hB
  refine ⟨?_, ?_⟩
  · rintro U (⟨hU, -⟩ | hU)
    · exact hBopen U hU
    · exact (mem_openSingletons_iff.1 hU).1
  · intro x U hU
    by_cases hsing : IsOpen ({x} : Set X)
    · -- an open singleton is a member of the new family and lies in `U`
      exact ⟨{x}, Set.mem_union_right _ (mem_openSingletons_iff.2 ⟨hsing, x, rfl⟩),
        Set.mem_singleton x, Set.singleton_subset_iff.2 hU.2⟩
    · -- `G` is the intersection of the finitely many members of `𝓑'` containing `x`
      have hfin : ({A | A ∈ 𝓑' ∧ x ∈ A}).Finite := hpf x
      set G : Set X := ⋂₀ {A | A ∈ 𝓑' ∧ x ∈ A} with hGdef
      have hGopen : IsOpen G :=
        hfin.isOpen_sInter fun t ht => hBopen t (hsub ht.1)
      have hxG : x ∈ G := fun t ht => ht.2
      -- `G` contains a point `y ≠ x`, since otherwise `G = {x}` would be open
      obtain ⟨y, hyG, hyx⟩ : ∃ y ∈ G, y ≠ x := by
        by_contra hc
        have hc' : ∀ y ∈ G, y = x := fun y hy => by
          by_contra h
          exact hc ⟨y, hy, h⟩
        apply hsing
        have hGeq : G = {x} :=
          Set.Subset.antisymm (fun y hy => hc' y hy) (Set.singleton_subset_iff.2 hxG)
        rw [← hGeq]
        exact hGopen
      -- the neighbourhood `U \ {y}` of `x` (open since `X` is `T₁`)
      have hnb : IsNbhd x (U ∩ {y}ᶜ) :=
        ⟨hU.1.inter isOpen_compl_singleton, hU.2, Set.mem_compl_singleton_iff.2 (Ne.symm hyx)⟩
      obtain ⟨V, hVB, hxV, hVsub⟩ := hBnb x _ hnb
      -- `V` is not in `𝓑'`: every member of `𝓑'` containing `x` also contains `y`
      have hVnot : V ∉ 𝓑' := by
        intro hV'
        have hyV : y ∈ V := Set.mem_sInter.1 hyG V ⟨hV', hxV⟩
        exact (Set.mem_compl_singleton_iff.1 (hVsub hyV).2) rfl
      exact ⟨V, Set.mem_union_left _ ⟨hVB, hVnot⟩, hxV,
        hVsub.trans Set.inter_subset_left⟩

/-- Engelking 5.4.4. (Base modification lemma, point-regular part.) In the situation of the previous statement,
if `𝓑` is a point-regular base for a `T₁`-space `X`, then `(𝓑 \ 𝓑') ∪ 𝓘(X)` is also a point-regular base. -/
theorem isPointRegularBase_diff_union_openSingletons
    (X : Type u) [TopologicalSpace X] [T1Space X]
    {𝓑 𝓑' : Set (Set X)} (hB : IsPointRegularBase 𝓑) (hsub : 𝓑' ⊆ 𝓑)
    (hcov : IsCoverSet 𝓑') (hpf : PointFiniteSet 𝓑') :
    IsPointRegularBase ((𝓑 \ 𝓑') ∪ openSingletons X) := by
  obtain ⟨hB0, hfin⟩ := hB
  refine ⟨isBase_diff_union_openSingletons X hB0 hsub hcov hpf, fun x U hU => ?_⟩
  refine (hfin x U hU).subset ?_
  intro A hA
  obtain ⟨hAmem, hxA, hne⟩ := hA
  rcases hAmem with ⟨hAB, -⟩ | hAo
  · exact ⟨hAB, hxA, hne⟩
  · -- an open singleton `{z}` meeting `X \ U` and containing `x` cannot exist, as `x ∈ U`
    exfalso
    obtain ⟨z, rfl⟩ := (mem_openSingletons_iff.1 hAo).2
    obtain ⟨w, hwz, hwU⟩ := hne
    have hwx : w = x := (Set.mem_singleton_iff.1 hwz).trans (Set.mem_singleton_iff.1 hxA).symm
    rw [hwx] at hwU
    exact hwU hU.2

/-- Engelking 5.4.4. (Base modification lemma, regular part.) In the situation of the first statement,
if `𝓑` is a regular base for a `T₁`-space `X`, then `(𝓑 \ 𝓑') ∪ 𝓘(X)` is also a regular base. -/
theorem isRegularBase_diff_union_openSingletons
    (X : Type u) [TopologicalSpace X] [T1Space X]
    {𝓑 𝓑' : Set (Set X)} (hB : IsRegularBase 𝓑) (hsub : 𝓑' ⊆ 𝓑)
    (hcov : IsCoverSet 𝓑') (hpf : PointFiniteSet 𝓑') :
    IsRegularBase ((𝓑 \ 𝓑') ∪ openSingletons X) := by
  obtain ⟨hB0, hreg⟩ := hB
  refine ⟨isBase_diff_union_openSingletons X hB0 hsub hcov hpf, fun x U hU => ?_⟩
  obtain ⟨V, hV, hVU, hfin⟩ := hreg x U hU
  refine ⟨V, hV, hVU, hfin.subset ?_⟩
  intro A hA
  obtain ⟨hAmem, hne1, hne2⟩ := hA
  rcases hAmem with ⟨hAB, -⟩ | hAo
  · exact ⟨hAB, hne1, hne2⟩
  · -- an open singleton `{z}` meeting `V` and `X \ U` cannot exist, as `V ⊆ U`
    exfalso
    obtain ⟨z, rfl⟩ := (mem_openSingletons_iff.1 hAo).2
    obtain ⟨y, hyz, hyV⟩ := hne1
    obtain ⟨w, hwz, hwU⟩ := hne2
    have hwy : w = y := (Set.mem_singleton_iff.1 hwz).trans (Set.mem_singleton_iff.1 hyz).symm
    rw [hwy] at hwU
    exact hwU (hVU hyV)

end Engelking

end I5_4_4
