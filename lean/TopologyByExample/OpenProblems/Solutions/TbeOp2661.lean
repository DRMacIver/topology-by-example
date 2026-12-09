/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.TeichmullerTukey
public import Mathlib.Topology.Compactness.NhdsKer
public import TopologyByExample.OpenProblems.GeneralAndOrdered

/-!
# TBE-OP-2661: iterated de Groot duals are eventually periodic

We prove `GeneralAndOrdered.LawsonMisloveIteratedDualTopologyStabilizes`: for every topology `t`,
`dualTopology^[4] t = dualTopology^[2] t`, where the dual topology `tᵈ` has the compact saturated
sets of `t` as a closed subbase. The `T₀` hypothesis of the problem is not needed. This is a
theorem of Kovár (2001; journal version 2003).

## Proof

Write `𝒦(t)` for the family of compact saturated sets of `t` (`compactSaturated t`).

* A set is saturated exactly when it is closed under generalization, and `x ⤳ y` holds in `tᵈ`
  iff `y ⤳ x` holds in `t` (`specializes_dual_iff`). Hence `t` and `tᵈᵈ` have the same saturated
  sets, and every closure of a point in `t` is compact and saturated in `tᵈ`.
* (Burdick) If `C` is compact in `t` and `P ∈ 𝒦(tᵈ)`, then `C ∩ P` is compact in `t`
  (`isCompact_inter_of_mem_compactSaturated_dual`).
* If `C` is compact in `t` and a subfamily of `𝒦(tᵈ)` has the finite intersection property
  relative to `C`, then it meets `C` (`inter_sInter_nonempty`). Enlarge the family to a maximal
  one with this property (Teichmüller–Tukey). For each member `M`, compactness of `M` in `tᵈ`
  gives a point `ξ ∈ M` whose closure may be added to the family, hence already belongs to it;
  compactness of `C` in `t` then gives a point of `C` in all these closures, which lie in the
  respective members since the members are closed under specialization in `t`.
* By Alexander's subbase theorem, `𝒦(t) ⊆ 𝒦(tᵈᵈ)` (`compactSaturated_subset_dual_dual`).
  Applied to `t` this gives that `tᵈᵈᵈ` is finer than `tᵈ`, so `𝒦(tᵈᵈᵈ) ⊆ 𝒦(tᵈ)`; applied to `tᵈ`
  it gives the reverse inclusion. Equal subbases give `tᵈᵈᵈᵈ = tᵈᵈ`.

The argument follows Lemmas 2.1–2.3, Theorem 2.4 and Corollaries 2.5–2.6 of J. Kovár, *Sequence
of dualizations of topological spaces is finite*, Proc. Ninth Prague Topological Symposium
(2001), with a maximality argument in place of the transfinite construction of Lemma 2.3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2661

universe u

variable {X : Type u}

/-! ### Saturated sets -/

/-- A set is saturated iff it equals its neighbourhood kernel. -/
theorem isSaturatedSet_iff_nhdsKer [TopologicalSpace X] {K : Set X} :
    IsSaturatedSet K ↔ nhdsKer K = K := by
  rw [nhdsKer_def]
  exact eq_comm

/-- A set is saturated iff it is closed under generalization. -/
theorem isSaturatedSet_iff_specializes [TopologicalSpace X] {K : Set X} :
    IsSaturatedSet K ↔ ∀ ⦃x y : X⦄, x ⤳ y → y ∈ K → x ∈ K := by
  rw [isSaturatedSet_iff_nhdsKer]
  refine ⟨fun h x y hxy hy => h ▸ mem_nhdsKer_iff_specializes.2 ⟨y, hy, hxy⟩, fun h => ?_⟩
  refine (Subset.antisymm (fun x hx => ?_) subset_nhdsKer)
  obtain ⟨y, hy, hxy⟩ := mem_nhdsKer_iff_specializes.1 hx
  exact h hxy hy

/-- The neighbourhood kernel of any set is saturated. -/
theorem isSaturatedSet_nhdsKer [TopologicalSpace X] (s : Set X) : IsSaturatedSet (nhdsKer s) :=
  isSaturatedSet_iff_nhdsKer.2 (nhdsKer_nhdsKer s)

/-- The compact saturated subsets of `(X, t)`: the closed subbase of `dualTopology t`. -/
def compactSaturated (t : TopologicalSpace X) : Set (Set X) :=
  {K | @IsCompact X t K ∧ @IsSaturatedSet X t K}

/-- The dual topology depends only on the family of compact saturated sets. -/
theorem dualTopology_congr {t s : TopologicalSpace X}
    (h : compactSaturated t = compactSaturated s) : dualTopology t = dualTopology s := by
  have h' : ∀ K, (@IsCompact X t K ∧ @IsSaturatedSet X t K) ↔
      (@IsCompact X s K ∧ @IsSaturatedSet X s K) := fun K => Set.ext_iff.1 h K
  unfold dualTopology
  congr 1
  ext U
  constructor
  · rintro ⟨K, hK, hKs, rfl⟩
    exact ⟨K, ((h' K).1 ⟨hK, hKs⟩).1, ((h' K).1 ⟨hK, hKs⟩).2, rfl⟩
  · rintro ⟨K, hK, hKs, rfl⟩
    exact ⟨K, ((h' K).2 ⟨hK, hKs⟩).1, ((h' K).2 ⟨hK, hKs⟩).2, rfl⟩

/-- Every compact saturated set of `t` is closed in the dual topology. -/
theorem isClosed_dual_of_mem {t : TopologicalSpace X} {K : Set X}
    (hK : K ∈ compactSaturated t) : IsClosed[dualTopology t] K :=
  @IsClosed.mk X (dualTopology t) K (isOpen_generateFrom_of_mem ⟨K, hK.1, hK.2, rfl⟩)

/-! ### Specialization in the dual topology -/

/-- The dual topology reverses the specialization preorder. -/
theorem specializes_dual_iff {t : TopologicalSpace X} {x y : X} :
    @Specializes X (dualTopology t) x y ↔ @Specializes X t y x := by
  constructor
  · intro h
    have hK : nhdsKer {x} ∈ compactSaturated t :=
      ⟨isCompact_singleton.nhdsKer, isSaturatedSet_nhdsKer _⟩
    have hy : y ∈ nhdsKer {x} :=
      @Specializes.mem_closed X (dualTopology t) _ _ _ h (isClosed_dual_of_mem hK)
        (subset_nhdsKer rfl)
    exact mem_nhdsKer_singleton.1 hy
  · intro h
    rw [@specializes_iff_forall_open X (dualTopology t)]
    intro s hs hys
    induction hs with
    | basic s hs =>
      obtain ⟨K, -, hKs, rfl⟩ := hs
      exact fun hxK => hys (isSaturatedSet_iff_specializes.1 hKs h hxK)
    | univ => trivial
    | inter s₁ s₂ _ _ ih₁ ih₂ => exact ⟨ih₁ hys.1, ih₂ hys.2⟩
    | sUnion S _ ih =>
      obtain ⟨s, hs, hys⟩ := hys
      exact ⟨s, hs, ih s hs hys⟩

/-- A set is saturated in the second dual topology iff it is saturated in the original one. -/
theorem isSaturatedSet_dual_dual_iff {t : TopologicalSpace X} {K : Set X} :
    @IsSaturatedSet X (dualTopology (dualTopology t)) K ↔ @IsSaturatedSet X t K := by
  rw [@isSaturatedSet_iff_specializes X (dualTopology (dualTopology t)),
    @isSaturatedSet_iff_specializes X t]
  simp only [specializes_dual_iff]

/-- A set saturated in the dual topology is closed under specialization in `t`. -/
theorem mem_of_specializes_of_isSaturatedSet_dual {t : TopologicalSpace X} {P : Set X}
    (hP : @IsSaturatedSet X (dualTopology t) P) {x y : X} (hxy : @Specializes X t x y)
    (hx : x ∈ P) : y ∈ P :=
  (@isSaturatedSet_iff_specializes X (dualTopology t) P).1 hP (specializes_dual_iff.2 hxy) hx

/-- The closure of a point is compact and saturated in the dual topology. -/
theorem closure_singleton_mem_compactSaturated_dual (t : TopologicalSpace X) (x : X) :
    @closure X t {x} ∈ compactSaturated (dualTopology t) := by
  have h : @closure X t {x} = @nhdsKer X (dualTopology t) {x} := by
    ext y
    rw [@mem_nhdsKer_singleton X (dualTopology t), specializes_dual_iff,
      @specializes_iff_mem_closure X t]
  rw [h]
  exact ⟨@IsCompact.nhdsKer X (dualTopology t) _ (@isCompact_singleton X (dualTopology t) x),
    @isSaturatedSet_nhdsKer X (dualTopology t) _⟩

/-! ### Compactness -/

/-- A compact set meets the intersection of a nonempty directed family of closed sets if it meets
every member. -/
theorem inter_iInter_nonempty_of_directed (τ : TopologicalSpace X) {ι : Type*} [Nonempty ι]
    {s : Set X} (hs : @IsCompact X τ s) (f : ι → Set X) (hf : ∀ i, IsClosed[τ] (f i))
    (hd : Directed (· ⊇ ·) f) (hne : ∀ i, (s ∩ f i).Nonempty) : (s ∩ ⋂ i, f i).Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty, ← disjoint_iff_inter_eq_empty] at h
  obtain ⟨i, hi⟩ := @IsCompact.elim_directed_family_closed X τ _ ι _ hs f hf h hd
  exact (disjoint_iff_inter_eq_empty.1 hi ▸ hne i).ne_empty rfl

/-- **Burdick's lemma.** The intersection of a compact set with a set that is compact and
saturated in the dual topology is compact. -/
theorem isCompact_inter_of_mem_compactSaturated_dual {t : TopologicalSpace X} {C P : Set X}
    (hC : @IsCompact X t C) (hP : P ∈ compactSaturated (dualTopology t)) :
    @IsCompact X t (C ∩ P) := by
  intro f hf hfCP
  have hfC : C ∈ f := mem_of_superset (le_principal_iff.1 hfCP) inter_subset_left
  have hfP : P ∈ f := mem_of_superset (le_principal_iff.1 hfCP) inter_subset_right
  have hne : Nonempty f.sets := ⟨⟨univ, univ_mem⟩⟩
  -- A point of `P` above some point of `C ∩ closure A` for every `A ∈ f`.
  obtain ⟨x, hxP, hx⟩ : (P ∩ ⋂ A : f.sets, @nhdsKer X t (C ∩ @closure X t A.val)).Nonempty := by
    refine inter_iInter_nonempty_of_directed (dualTopology t) hP.1 _ (fun A => ?_) ?_ ?_
    · exact isClosed_dual_of_mem ⟨(hC.inter_right (@isClosed_closure X t _)).nhdsKer,
        @isSaturatedSet_nhdsKer X t _⟩
    · intro A B
      refine ⟨⟨A.val ∩ B.val, inter_mem A.property B.property⟩, ?_, ?_⟩ <;>
        refine @nhdsKer_mono X t _ _ (inter_subset_inter_right _ (@closure_mono X t _ _ ?_))
      exacts [inter_subset_left, inter_subset_right]
    · intro A
      obtain ⟨z, hz⟩ := hf.nonempty_of_mem (inter_mem (inter_mem hfC hfP) A.property)
      exact ⟨z, hz.1.2, @subset_nhdsKer X t _ _ ⟨hz.1.1, @subset_closure X t _ _ hz.2⟩⟩
  rw [mem_iInter] at hx
  obtain ⟨y, hyC, hy⟩ : (C ∩ ⋂ A : f.sets, @closure X t A.val ∩ @closure X t {x}).Nonempty := by
    refine inter_iInter_nonempty_of_directed t hC _
      (fun A => (@isClosed_closure X t _).inter (@isClosed_closure X t _)) ?_ ?_
    · intro A B
      refine ⟨⟨A.val ∩ B.val, inter_mem A.property B.property⟩, ?_, ?_⟩ <;>
        refine inter_subset_inter_left _ (@closure_mono X t _ _ ?_)
      exacts [inter_subset_left, inter_subset_right]
    · intro A
      obtain ⟨b, ⟨hbC, hbA⟩, hxb⟩ := (@mem_nhdsKer_iff_specializes X t _ _).1 (hx A)
      exact ⟨b, hbC, hbA, (@specializes_iff_mem_closure X t _ _).1 hxb⟩
  rw [mem_iInter] at hy
  have hyx : @Specializes X t x y :=
    (@specializes_iff_mem_closure X t _ _).2 (hy ⟨univ, univ_mem⟩).2
  refine ⟨y, ⟨hyC, mem_of_specializes_of_isSaturatedSet_dual hP.2 hyx hxP⟩, ?_⟩
  exact (@clusterPt_iff_forall_mem_closure X t _ _).2 fun A hA => (hy ⟨A, hA⟩).1

/-- Burdick's lemma for finitely many sets. -/
theorem isCompact_inter_sInter {t : TopologicalSpace X} {C : Set X} (hC : @IsCompact X t C)
    {F : Set (Set X)} (hF : F.Finite) (hFK : F ⊆ compactSaturated (dualTopology t)) :
    @IsCompact X t (C ∩ ⋂₀ F) := by
  induction F, hF using Set.Finite.induction_on with
  | empty => simpa using hC
  | @insert a s _ _ ih =>
    rw [sInter_insert, inter_left_comm, inter_comm]
    exact isCompact_inter_of_mem_compactSaturated_dual (ih ((subset_insert a s).trans hFK))
      (hFK (mem_insert a s))

/-- A subfamily of the compact saturated sets of the dual topology with the finite intersection
property relative to a compact set `C` has a point of `C` in its intersection. -/
theorem inter_sInter_nonempty {t : TopologicalSpace X} {C : Set X} (hC : @IsCompact X t C)
    {Ps : Set (Set X)} (hPs : Ps ⊆ compactSaturated (dualTopology t))
    (hfip : ∀ F ⊆ Ps, F.Finite → (C ∩ ⋂₀ F).Nonempty) : (C ∩ ⋂₀ Ps).Nonempty := by
  set S : Set (Set (Set X)) := {Qs | Qs ⊆ compactSaturated (dualTopology t) ∧
    ∀ F ⊆ Qs, F.Finite → (C ∩ ⋂₀ F).Nonempty} with hSdef
  have hS : Order.IsOfFiniteCharacter S := by
    intro Qs
    refine ⟨fun h F hF _ => ⟨hF.trans h.1, fun G hG hGf => h.2 G (hG.trans hF) hGf⟩,
      fun h => ⟨fun Q hQ => ?_, fun F hF hFf => (h F hF hFf).2 F subset_rfl hFf⟩⟩
    exact (h {Q} (singleton_subset_iff.2 hQ) (finite_singleton Q)).1 rfl
  obtain ⟨Qs, hPsQs, hQsmax⟩ := hS.exists_maximal (x := Ps) ⟨hPs, hfip⟩
  have hQs : Qs ∈ S := hQsmax.prop
  -- Every member of `Qs` contains a point whose closure belongs to `Qs`.
  have step : ∀ M : Qs, ∃ ξ ∈ M.val, @closure X t {ξ} ∈ Qs := by
    rintro ⟨M, hM⟩
    obtain ⟨ξ, hξM, hξ⟩ : (M ∩ ⋂ F : {F : Set (Set X) // F ⊆ Qs ∧ F.Finite},
        @nhdsKer X t (C ∩ ⋂₀ F.val)).Nonempty := by
      have : Nonempty {F : Set (Set X) // F ⊆ Qs ∧ F.Finite} :=
        ⟨⟨∅, empty_subset _, finite_empty⟩⟩
      refine inter_iInter_nonempty_of_directed (dualTopology t) (hQs.1 hM).1 _
        (fun F => ?_) ?_ ?_
      · exact isClosed_dual_of_mem ⟨(isCompact_inter_sInter hC F.property.2
          (F.property.1.trans hQs.1)).nhdsKer, @isSaturatedSet_nhdsKer X t _⟩
      · intro F G
        refine ⟨⟨F.val ∪ G.val, union_subset F.property.1 G.property.1,
          F.property.2.union G.property.2⟩, ?_, ?_⟩ <;>
          refine @nhdsKer_mono X t _ _ (inter_subset_inter_right _ (sInter_subset_sInter ?_))
        exacts [subset_union_left, subset_union_right]
      · intro F
        obtain ⟨z, hzC, hz⟩ :=
          hQs.2 (insert M F.val) (insert_subset hM F.property.1) (F.property.2.insert M)
        rw [sInter_insert] at hz
        exact ⟨z, hz.1, @subset_nhdsKer X t _ _ ⟨hzC, hz.2⟩⟩
    rw [mem_iInter] at hξ
    refine ⟨ξ, hξM, ?_⟩
    have hins : insert (@closure X t {ξ}) Qs ∈ S := by
      refine ⟨insert_subset (closure_singleton_mem_compactSaturated_dual t ξ) hQs.1,
        fun G hG hGf => ?_⟩
      have hF : G \ {@closure X t {ξ}} ⊆ Qs := sdiff_singleton_subset_iff.2 hG
      obtain ⟨b, ⟨hbC, hbF⟩, hξb⟩ := (@mem_nhdsKer_iff_specializes X t _ _).1
        (hξ ⟨G \ {@closure X t {ξ}}, hF, hGf.sdiff⟩)
      refine ⟨b, hbC, fun g hg => ?_⟩
      by_cases hgc : g = @closure X t {ξ}
      · exact hgc ▸ (@specializes_iff_mem_closure X t _ _).1 hξb
      · exact hbF g ⟨hg, hgc⟩
    exact hQsmax.2 hins (subset_insert _ _) (mem_insert _ _)
  choose ξ hξM hξQ using step
  obtain ⟨y, hyC, hy⟩ := hC.inter_iInter_nonempty (fun M : Qs => @closure X t {ξ M})
    (fun _ => @isClosed_closure X t _) fun u => by
      have h := hQs.2 ((fun M : Qs => @closure X t {ξ M}) '' (u : Set Qs))
        (image_subset_iff.2 fun M _ => hξQ M) ((u.finite_toSet).image _)
      rwa [sInter_image] at h
  rw [mem_iInter] at hy
  refine ⟨y, hyC, fun P hP => ?_⟩
  have hPQ : P ∈ Qs := hPsQs hP
  exact mem_of_specializes_of_isSaturatedSet_dual (hQs.1 hPQ).2
    ((@specializes_iff_mem_closure X t _ _).2 (hy ⟨P, hPQ⟩)) (hξM ⟨P, hPQ⟩)

/-- **Kovár's theorem.** Every compact saturated set of `t` is compact and saturated in the
second dual topology. -/
theorem compactSaturated_subset_dual_dual (t : TopologicalSpace X) :
    compactSaturated t ⊆ compactSaturated (dualTopology (dualTopology t)) := by
  intro C hC
  refine ⟨?_, isSaturatedSet_dual_dual_iff.2 hC.2⟩
  refine @isCompact_generateFrom X (dualTopology (dualTopology t)) _ rfl C fun Us hUs hCUs => ?_
  by_contra hne
  push Not at hne
  have hPs : compl ⁻¹' Us ⊆ compactSaturated (dualTopology t) := by
    intro P hP
    obtain ⟨K, hK, hKs, hPK⟩ := hUs hP
    rw [compl_inj_iff.1 hPK]
    exact ⟨hK, hKs⟩
  obtain ⟨y, hyC, hy⟩ := inter_sInter_nonempty hC.1 hPs fun F hF hFf => by
    obtain ⟨c, hcC, hc⟩ := not_subset.1 (hne (compl '' F) (image_subset_iff.2 hF) (hFf.image _))
    rw [← compl_sInter] at hc
    exact ⟨c, hcC, not_not.1 hc⟩
  obtain ⟨U, hU, hyU⟩ := hCUs hyC
  exact hy Uᶜ (by simpa using hU) hyU

/-- The third and first dual topologies have the same compact saturated sets. -/
theorem compactSaturated_dual_three (t : TopologicalSpace X) :
    compactSaturated (dualTopology (dualTopology (dualTopology t))) =
      compactSaturated (dualTopology t) := by
  refine Subset.antisymm (fun K hK => ?_) (compactSaturated_subset_dual_dual (dualTopology t))
  have hle : dualTopology (dualTopology (dualTopology t)) ≤ dualTopology t := by
    refine generateFrom_anti ?_
    rintro U ⟨K, hK, hKs, rfl⟩
    have h := compactSaturated_subset_dual_dual t ⟨hK, hKs⟩
    exact ⟨K, h.1, h.2, rfl⟩
  refine ⟨?_, isSaturatedSet_dual_dual_iff.1 hK.2⟩
  simpa using @IsCompact.image X X (dualTopology (dualTopology (dualTopology t)))
    (dualTopology t) K id hK.1 (continuous_id_of_le hle)

/-- Four dualizations agree with two. -/
theorem dualTopology_iterate_four (t : TopologicalSpace X) :
    dualTopology^[2 + 2] t = dualTopology^[2] t :=
  dualTopology_congr (compactSaturated_dual_three t)

/-- **TBE-OP-2661.** Iterating the dual topology on any (`T₀`) space reaches a mutually dual
pair after two steps. -/
theorem proved : LawsonMisloveIteratedDualTopologyStabilizes :=
  fun _ t _ => ⟨2, dualTopology_iterate_four t⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2661
