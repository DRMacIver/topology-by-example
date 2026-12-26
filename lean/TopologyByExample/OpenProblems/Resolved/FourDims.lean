/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.Collapse
public import TopologyByExample.OpenProblems.Resolved.LargeIndAll
public import TopologyByExample.OpenProblems.Resolved.Brouwer
public import TopologyByExample.OpenProblems.Resolved.StackLower
public import TopologyByExample.OpenProblems.Resolved.StackSmall
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Frames
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.GridDegree
import TopologyByExample.OpenProblems.Resolved.CurveStack
import TopologyByExample.OpenProblems.Resolved.StackSmallBase
import TopologyByExample.OpenProblems.Resolved.ThresholdBlock
import Mathlib.Tactic

/-!
# A compact space with four different dimensions

There is a compact Hausdorff space `X` with `dim X < Dg X < ind X < Ind X`, where `Dg` is Brouwer's
Dimensionsgrad. It is the sum of two spaces. The first one is the interval with glued blocks, which
has covering dimension one and Dimensionsgrad two. The second one is a quotient of a space of the
file `LargeIndAll`, in which one of two closed sets, such that each partition between them has
large dimension, is collapsed to a point. This space has Dimensionsgrad one, small inductive
dimension three and larger, but finite large inductive dimension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.FourDims

open ClosedUnions Brouwer TopologyByExample.OpenProblems.Resolved.Collapse Solutions.TbeOp1242

theorem small_base (A : Stack) (hA : A.Near) : SmallInductiveDimLe 1 A.K := by
  intro p O hO hp
  obtain ⟨U, Φ, l, hU, hpU, hUO, h⟩ := hA.nhds p O hO hp
  have h1 : IsClosed (A.π '' Uᶜ) := (hU.compl.1.isCompact.image A.continuous_π).isClosed
  have h2 : IsClosed (A.π '' U) := (hU.1.isCompact.image A.continuous_π).isClosed
  have h3 : (A.π '' Uᶜ)ᶜ ⊆ A.π '' U := by
    intro x hx
    obtain ⟨z, rfl⟩ := A.surjective_π x
    exact ⟨z, not_not.1 fun hz ↦ hx ⟨z, hz, rfl⟩, rfl⟩
  refine ⟨(A.π '' Uᶜ)ᶜ, h1.isOpen_compl, ?_, h3.trans hUO.image_subset, ?_⟩
  · rintro ⟨z, hz, hzp⟩
    exact hz (hpU hzp)
  · have h4 : Cut 1 (frontier (A.π '' Uᶜ)ᶜ) := by
      refine (Splits.cut_one_biUnion_finset Φ (fun g _ ↦ A.isClosed_om g)
        fun g _ ↦ hA.cut_om g).mono fun x hx ↦ ?_
      rw [h1.isOpen_compl.frontier_eq, sdiff_compl] at hx
      obtain ⟨z, hz, rfl⟩ := closure_minimal h3 h2 hx.1
      obtain ⟨z', hz', h5⟩ := hx.2
      obtain ⟨e, he, h6, -⟩ := h z hz z' hz' h5.symm
      exact mem_iUnion₂.2 ⟨e, he, h6⟩
    exact smallInductiveDimLe_of_largeInductiveDimLe ((cut_succ_iff isClosed_frontier).1 h4)

theorem dg_two_next (A : Stack) (hA : A.Near) (hS : Dg 2 (univ : Set A.S)) :
    Dg 2 (univ : Set A.Next) := by
  have hfst {D Y : Type} [TopologicalSpace D] [TotallyDisconnectedSpace D] [TopologicalSpace Y]
      {t : Set Y} (ht : IsPreconnected t) {f : Y → D} (hf : Continuous f) :
      (f '' t).Subsingleton :=
    isTotallyDisconnected_of_totallyDisconnectedSpace univ _ (subset_univ _)
      (ht.image f hf.continuousOn)
  have hI {T : Type} (b : Rank T) : CompactSpace (Iic b) :=
    isCompact_iff_compactSpace.1 (Rank.isCompact_Iic b)
  refine dg_two_tails A.continuous_gX (fun _ t ht ↦ ?_) (dg_two_tails A.continuous_gQ
    (fun i t ht ↦ ?_) (dg_of_cut (Splits.cut_two_of_small (small_base A hA))) fun b i ↦ ?_)
      fun b _ ↦ ?_
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact congrArg A.cover (hfst ht continuous_fst ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact congrArg (A.nu i) (hfst ht (f := fun q : A.Fib i ↦ q.val.1) (by fun_prop)
      ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)
  · let f : Iic b × A.Fib i → (Iic b × A.N i) × A.S := fun p ↦ ((p.1, p.2.val.1), p.2.val.2)
    have hf : IsClosedEmbedding f := Continuous.isClosedEmbedding (by fun_prop) fun p q h ↦ by
      have h1 := Prod.ext_iff.1 h
      have h2 := Prod.ext_iff.1 h1.1
      exact Prod.ext h2.1 (Subtype.ext (Prod.ext h2.2 h1.2))
    exact dg_preimage hf ((dg_two_prod hS).mono (subset_univ _))
  · exact dg_preimage (Homeomorph.prodAssoc _ _ _).symm.isClosedEmbedding
      ((dg_two_prod hS).mono (subset_univ _))

theorem not_cut_partition (A : Stack) {IA IB : Set A.Z} (hF : A.Force IA IB) {k : ℕ}
    (hS : ¬Cut k (univ : Set A.S)) {P Q : Set A.Next} (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : P ∪ Q = univ) (hA : ∀ z ∈ IA, A.bot (A.π z) ∉ Q) (hB : ∀ z ∈ IB, A.bot (A.π z) ∉ P) :
    ¬Cut k (P ∩ Q) := by
  intro h
  refine Stack.false_of_no_copy (R := fun b ↦ cond b P Q) (fun b ↦ by cases b <;> assumption)
    hPQ (fun f hf hfi ↦ ?_) hF hA hB
  by_contra! h4
  refine hS (Splits.cut_preimage (hf.isClosedEmbedding hfi) (h.mono ?_))
  rintro _ ⟨y, -, rfl⟩
  exact ⟨h4 y false, h4 y true⟩

/-- The towers with zero-dimensional cuts. -/
theorem exists_thin : ∀ k, ∃ (X : Type) (_ : TopologicalSpace X), LargeIndAll.Tower (k + 1) X ∧
    Dg 2 (univ : Set X)
  | 0 => ⟨_, _, LargeIndAll.tower_interval, dg_of_cut Grid.cut_interval⟩
  | k + 1 => by
    obtain ⟨S, _, h, hD⟩ := exists_thin k
    have := h.compact
    have := h.t2
    have := h.nonempty
    obtain ⟨ι, _, C, h1, h2, h3⟩ := h.cover
    obtain ⟨A, e, IA, IB, hN, hF, hA, hB, hAB, hK⟩ := Curve.exists_stack S h1 h2 h3
    have : Nonempty A.S := ⟨e.symm (Classical.arbitrary S)⟩
    refine ⟨A.Next, inferInstance, ⟨inferInstance, inferInstance, ⟨A.bot hK.some⟩, A.exists_cover,
      A.small_next hN ?_, A.not_cut_next hF hA hB hAB fun h4 ↦ h.large ?_⟩, dg_two_next A hN ?_⟩
    · exact ThresholdBlock.small_of_isInducing e.isInducing h.small
    · have h5 := Splits.cut_image e.isClosedEmbedding h4
      rwa [image_univ, e.surjective.range_eq] at h5
    · exact dg_preimage e.isClosedEmbedding (hD.mono (subset_univ _))

/-- The second summand. -/
theorem exists_summand : ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧
    (∃ (ι : Type) (_ : Finite ι) (C : ι → Set Y), (∀ c, IsClosed (C c)) ∧ ⋃ c, C c = univ ∧
      ∀ c, Cut 2 (C c)) ∧ Dg 2 (univ : Set Y) ∧ SmallInductiveDimLe 3 Y ∧
        ¬SmallInductiveDimLe 2 Y ∧ ¬Cut 4 (univ : Set Y) := by
  obtain ⟨S, _, h, hD⟩ := exists_thin 2
  have := h.compact
  have := h.t2
  have := h.nonempty
  obtain ⟨ι, _, C, h1, h2, h3⟩ := h.cover
  obtain ⟨A, e, IA, IB, hN, hF, hA, hB, hAB, hK⟩ := Curve.exists_stack S h1 h2 h3
  have : Nonempty A.S := ⟨e.symm (Classical.arbitrary S)⟩
  have hSl : ¬Cut 3 (univ : Set A.S) := fun h4 ↦ h.large (by
    have h5 := Splits.cut_image e.isClosedEmbedding h4
    rwa [image_univ, e.surjective.range_eq] at h5)
  have hSD : Dg 2 (univ : Set A.S) := dg_preimage e.isClosedEmbedding (hD.mono (subset_univ _))
  have hSs := ThresholdBlock.small_of_isInducing e.isInducing h.small
  let A₀ : Set A.Next := A.bot '' (A.π '' IA)
  let B₀ : Set A.Next := A.bot '' (A.π '' IB)
  have hcl {J : Set A.Z} (hJ : IsClosed J) : IsClosed (A.bot '' (A.π '' J)) :=
    ((hJ.isCompact.image A.continuous_π).image A.continuous_bot).isClosed
  have hA₀ : IsClosed A₀ := hcl hA
  have hB₀ : IsClosed B₀ := hcl hB
  have hdis : Disjoint A₀ B₀ :=
    (disjoint_image_iff (Tails.base_injective.comp Tails.base_injective)).2 hAB
  have := Collapse.t2Space hA₀
  obtain ⟨z₀, hz₀⟩ : IA.Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    obtain ⟨p, q, hq, hp⟩ := hF.force ∅ isClopen_empty (by rw [hne]) (empty_disjoint _)
    obtain ⟨c, -⟩ := mem_iUnion.1 (A.iUnion_C.ge (mem_univ (Classical.arbitrary A.S)))
    rcases hp with ⟨hp, -⟩ | ⟨-, hp⟩
    · obtain ⟨z, hz, hzq⟩ := A.exists_sec p q hq none
      exact hp z hz hzq
    · obtain ⟨z, hz, hzq⟩ := A.exists_sec p q hq (some c)
      exact hp c z hz hzq
  let a := A.bot (A.π z₀)
  have ha : a ∈ A₀ := ⟨_, ⟨z₀, hz₀, rfl⟩, rfl⟩
  have haB : mk A₀ a ∉ mk A₀ '' B₀ := by
    rintro ⟨x, hx, hxa⟩
    have hxA : x ∉ A₀ := fun h ↦ hdis.le_bot ⟨h, hx⟩
    exact hxA (eq_of_mk hxA hxa ▸ ha)
  have hBc : IsClosed (mk A₀ '' B₀) := isClosedMap_mk hA₀ _ hB₀
  have key {P Q : Set (Quo A₀)} (hP : IsClosed P) (hQ : IsClosed Q) (hPQ : P ∪ Q = univ)
      (haQ : mk A₀ a ∉ Q) (hBP : Disjoint P (mk A₀ '' B₀)) : ¬Cut 3 (P ∩ Q) := by
    intro h4
    have haQ' : ∀ x ∈ A₀, mk A₀ x ∉ Q := fun x hx h ↦ haQ (mk_eq.2 (.inr ⟨hx, ha⟩) ▸ h)
    refine not_cut_partition A hF hSl (hP.preimage continuous_mk) (hQ.preimage continuous_mk)
      ?_ (fun z hz ↦ haQ' _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩) (fun z hz h ↦
        hBP.le_bot ⟨h, _, ⟨_, ⟨z, hz, rfl⟩, rfl⟩, rfl⟩)
      (Collapse.cut_preimage hA₀ (hP.inter hQ) (fun x hx h ↦ haQ' x hx h.2) h4)
    rw [← preimage_union, hPQ, preimage_univ]
  obtain ⟨J, _, F, hF1, hF2, hF3⟩ := A.exists_cover
  refine ⟨Quo A₀, inferInstance, inferInstance, inferInstance, ⟨J, inferInstance,
    fun j ↦ mk A₀ '' F j, fun j ↦ isClosedMap_mk hA₀ _ (hF1 j), ?_,
      fun j ↦ Collapse.cut_image hA₀ (hF3 j)⟩, dg_two_quo hA₀ (dg_two_next A hN hSD),
        small_quo hA₀ (A.small_next hN hSs), fun h4 ↦ ?_, fun h4 ↦ ?_⟩
  · rw [← image_iUnion, hF2, image_univ, surjective_mk.range_eq]
  · obtain ⟨V, hV, haV, hVB⟩ := normal_exists_closure_subset (isClosed_singleton (x := mk A₀ a))
      hBc.isOpen_compl (singleton_subset_iff.2 haB)
    obtain ⟨V', hV', haV', hVV, h5⟩ := h4 (mk A₀ a) V hV (haV rfl)
    have : CompactSpace (frontier V') := isCompact_iff_compactSpace.1 isClosed_frontier.isCompact
    have h6 := Splits.cut_image isClosed_frontier.isClosedEmbedding_subtypeVal
      (Splits.cut_two_of_small h5)
    rw [image_univ, Subtype.range_coe, hV'.frontier_eq] at h6
    refine key isClosed_closure hV'.isClosed_compl (eq_univ_of_forall fun x ↦ ?_)
      (fun h ↦ h haV') (disjoint_left.2 fun x hx hxB ↦ hVB (closure_mono hVV hx) hxB)
      (GeneralPosition.cut_le (by omega) h6)
    exact (em (x ∈ V')).imp (fun h ↦ subset_closure h) id
  · obtain ⟨P, Q, hP, hQ, hPQ, h5, h6, h7⟩ := h4 {mk A₀ a} (mk A₀ '' B₀) isClosed_singleton hBc
      (disjoint_singleton_left.2 haB)
    rw [univ_inter] at h7
    exact key hP hQ (univ_subset_iff.1 hPQ) (disjoint_singleton_right.1 h6) h5 h7

theorem dg_succ {X : Type} [TopologicalSpace X] : ∀ {k : ℕ} {S : Set X}, Dg k S → Dg (k + 1) S
  | 0, S, h => fun A B _ _ _ ↦ ⟨∅, isClosed_empty, empty_disjoint _, empty_disjoint _,
      fun K hK _ hKc ↦ by
        obtain ⟨x, hx⟩ := hKc.nonempty
        exact ((show S = ∅ from h).le (hK hx)).elim, by simp [Dg]⟩
  | k + 1, S, h => fun A B hA hB hAB ↦ by
      obtain ⟨C, hC, h1, h2, h3, h4⟩ := h A B hA hB hAB
      exact ⟨C, hC, h1, h2, h3, dg_succ h4⟩

theorem small_sum {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Z} {g : Y → Z} (hf : IsClosedEmbedding f) (hf' : IsOpenEmbedding f)
    (hg : IsClosedEmbedding g) (hg' : IsOpenEmbedding g) (h : range f ∪ range g = univ) {n : ℕ}
    (hX : SmallInductiveDimLe (n + 1) X) (hY : SmallInductiveDimLe (n + 1) Y) :
    SmallInductiveDimLe (n + 1) Z := by
  have key {W : Type} [TopologicalSpace W] {f : W → Z} (hf : IsClosedEmbedding f)
      (hf' : IsOpenEmbedding f) (hW : SmallInductiveDimLe (n + 1) W) (x : W) (O : Set Z)
      (hO : IsOpen O) (hx : f x ∈ O) :
      ∃ V, IsOpen V ∧ f x ∈ V ∧ V ⊆ O ∧ SmallInductiveDimLe n (frontier V) := by
    obtain ⟨V, hV, hxV, hVO, h1⟩ := hW x _ (hO.preimage hf.continuous) hx
    refine ⟨f '' V, hf'.isOpenMap _ hV, ⟨x, hxV, rfl⟩, image_subset_iff.2 hVO, ?_⟩
    have h2 : frontier (f '' V) = f '' frontier V := by
      rw [(hf'.isOpenMap _ hV).frontier_eq, hV.frontier_eq, hf.closure_image_eq,
        image_sdiff hf.injective]
    rw [h2]
    have h3 : IsInducing (hf.isEmbedding.homeomorphImage (frontier V)).symm :=
      Homeomorph.isInducing _
    exact ThresholdBlock.small_of_isInducing h3 h1
  intro z O hO hz
  rcases h.ge (mem_univ z) with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact key hf hf' hX x O hO hz
  · exact key hg hg' hY y O hO hz

/-- Finite unions of closed sets of large inductive dimension at most one. -/
theorem dims_of_cover {X ι : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Finite ι]
    {C : ι → Set X} (h1 : ∀ c, IsClosed (C c)) (h2 : ⋃ c, C c = univ) (h3 : ∀ c, Cut 2 (C c)) :
    OpenProblems.CoveringDimLe 1 X ∧ ∃ m, LargeInductiveDimLe m X := by
  have h0 : OpenProblems.CoveringDimLe 1 X := by
    have h4 : TopologyByExample.CoveringDimLe (univ : Set X) 1 :=
      Frames.coveringDimLe_of_subset_iUnion isClosed_univ C h1 h2.ge fun c ↦ by
        have : CompactSpace (C c) := isCompact_iff_compactSpace.1 (h1 c).isCompact
        exact DimBasic.coveringDimLe_iff.1
          (DimensionGap.coveringDimLe_of_largeInductiveDimLe ((cut_succ_iff (h1 c)).1 (h3 c)))
    exact DimBasic.coveringDimLe_iff.2 (DimBasic.coveringDimLe_iff.1
      (DimBasic.coveringDimLe_of_isClosedEmbedding (Homeomorph.Set.univ X).symm.isClosedEmbedding
        (DimBasic.coveringDimLe_iff.2 h4)))
  refine ⟨h0, ?_⟩
  obtain ⟨N, ⟨e⟩⟩ := Finite.exists_equiv_fin ι
  have hN : N < 2 ^ N := Nat.lt_two_pow_self
  let Y : Fin (2 ^ N) → Set X := fun i ↦ if h : i.val < N then C (e.symm ⟨i, h⟩) else ∅
  have hY (i) : IsClosed (Y i) ∧ Cut 2 (Y i) := by
    by_cases hi : i.val < N
    · simpa only [Y, dite_eq_left hi] using ⟨h1 _, h3 _⟩
    · simp only [Y, dite_eq_right hi]
      exact ⟨isClosed_empty,
        GeneralPosition.cut_le (Nat.zero_le 2) (show Cut 0 (∅ : Set X) from rfl)⟩
  have h5 : ⋃ i, Y i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨c, hc⟩ := mem_iUnion.1 (h2.ge (mem_univ x))
    refine mem_iUnion.2 ⟨⟨e c, (e c).isLt.trans hN⟩, ?_⟩
    simpa [Y] using hc
  exact ⟨_, largeInductiveDimLe_of_closed_union N Y h5 (fun i ↦ (hY i).1) fun i ↦
    (cut_succ_iff (hY i).1).1 (hY i).2⟩

/-- Resolution of 4217: a compact Hausdorff space with `dim X < Dg X < ind X < Ind X`. -/
theorem op4217 : Opit2Ch57To70.ChatyrkoCompactAllFourDimensionsDistinct := by
  obtain ⟨t, ht⟩ := Grid.exists_dense
  obtain ⟨Y, _, _, _, ⟨ι, _, C, h1, h2, h3⟩, h4, h5, h6, h7⟩ := exists_summand
  let W := Grid.Deg t
  let D : Bool ⊕ ι → Set (W ⊕ Y) :=
    Sum.elim (fun s ↦ Sum.inl '' Grid.wing t s) fun c ↦ Sum.inr '' C c
  have hl : IsClosedEmbedding (Sum.inl : W → W ⊕ Y) := .inl
  have hr : IsClosedEmbedding (Sum.inr : Y → W ⊕ Y) := .inr
  have hD : ∀ c, IsClosed (D c) := by
    rintro (s | c)
    · exact hl.isClosedMap _ (Grid.isClosed_wing s)
    · exact hr.isClosedMap _ (h1 c)
  have hDu : ⋃ c, D c = univ := by
    refine eq_univ_of_forall ?_
    rintro (x | y)
    · rcases (Grid.wing_union (t := t)).ge (mem_univ x) with h | h
      · exact mem_iUnion.2 ⟨.inl true, x, h, rfl⟩
      · exact mem_iUnion.2 ⟨.inl false, x, h, rfl⟩
    · obtain ⟨c, hc⟩ := mem_iUnion.1 (h2.ge (mem_univ y))
      exact mem_iUnion.2 ⟨.inr c, y, hc, rfl⟩
  have hD2 : ∀ c, Cut 2 (D c) := by
    rintro (s | c)
    · exact Splits.cut_image hl (Grid.cut_wing s)
    · exact Splits.cut_image hr (h3 c)
  obtain ⟨hcov, m, hm⟩ := dims_of_cover hD hDu hD2
  have hW : LargeInductiveDimLe 2 W :=
    largeInductiveDimLe_of_closed_union 1 (fun i : Fin (2 ^ 1) ↦ Grid.wing t (decide (i = 0)))
      (univ_subset_iff.1 ((Grid.wing_union (t := t)).ge.trans (union_subset
        (subset_iUnion_of_subset 0 subset_rfl) (subset_iUnion_of_subset 1 subset_rfl))))
      (fun i ↦ Grid.isClosed_wing _)
      fun i ↦ (cut_succ_iff (Grid.isClosed_wing _)).1 (Grid.cut_wing _)
  have hWc : Cut 3 (univ : Set W) := (cut_succ_iff isClosed_univ).2
    ((largeInductiveDimLe_congr (Homeomorph.Set.univ W)).2 hW)
  have hu : range (Sum.inl : W → W ⊕ Y) ∪ range Sum.inr = univ := range_inl_union_range_inr
  refine ⟨W ⊕ Y, inferInstance, 1, 2, 3, max m 4, inferInstance, inferInstance, by omega, by omega,
    by omega, hcov, fun h ↦ ?_, brouwerDgLe_iff.2 ?_, fun h ↦ h6 ?_, ?_, fun h ↦ h7 ?_,
      largeInductiveDimLe_mono hm (le_max_left _ _)⟩
  · exact Grid.not_dg_two ht (dg_preimage hl ((brouwerDgLe_iff.1 h).mono (subset_univ _)))
  · rw [← hu, ← image_univ, ← image_univ]
    refine (dg_image hl (dg_of_cut hWc)).disjoint_union (dg_image hr (dg_succ h4))
      (hl.isClosedMap _ isClosed_univ) (hr.isClosedMap _ isClosed_univ) ?_
    rw [image_univ, image_univ]
    exact isCompl_range_inl_range_inr.disjoint
  · exact ThresholdBlock.small_of_isInducing hr.isInducing h
  · exact small_sum hl .inl hr .inr hu (smallInductiveDimLe_mono
      (smallInductiveDimLe_of_largeInductiveDimLe hW) (by omega)) h5
  · exact Splits.cut_preimage hr (((cut_succ_iff isClosed_univ).2
      ((largeInductiveDimLe_congr (Homeomorph.Set.univ _)).2 h)).mono (subset_univ _))

end TopologyByExample.OpenProblems.Resolved.FourDims
