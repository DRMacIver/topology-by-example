/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnCover.FiniteTests
public import TopologyByExample.Forcing.EfimovSpace.Iteration
public import TopologyByExample.Forcing.EfimovTree.FreshBlocks
public import TopologyByExample.Forcing.GenericLSpace.Iterate

/-!
# Covering finite tests along each branch

The bad tests at a countable cut are the finite sets of rows not met simultaneously
in one of the designated columns. If no finite supplement works, the bad tests reach
arbitrarily high levels at each sufficiently late node. A fresh Cohen block then puts
one such bad test entirely inside a designated column, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs EfimovTree

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {N : Set ZFSet.{u}} [TransitiveModel N]
  {I d c s C θ : ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)

namespace EfimovSpace

/-- Splitting eventually at every countable cut suffices to cover all finite tests. -/
theorem coversFinite_of_splits (hM : IsNodeModel hG I d c)
    (hs : s ∈ St hG B.index_top)
    (hC : Along M (aleph1In M.carrier) I d c (gs (G := G) B.index_top) s C)
    (hN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier)
    (hW : sepMatrix (aleph1In M.carrier) C s ∈ N)
    (h : SplitsEventually hG N I d c s) (hθ : θ ∈ aleph1In M.carrier) :
    CoversFinite N (sepMatrix (aleph1In M.carrier) C s) θ := by
  let O := aleph1In M.carrier
  let W := sepMatrix O C s
  have hO : O ∈ M.carrier := aleph1In_mem
  have hθM := trans hO hθ
  have hF := hN (finSubsetsIn_mem hθM)
  unfold CoversFinite
  rw [h1, finSubsetsIn_eq_of_subset hN hO, finSubsetsIn_eq_of_subset hN hθM]
  intro Y hY hYO hYu
  let J := ZFSet.sep (fun L ↦ ∀ b ∈ Y, ¬ ∀ q ∈ L, ZFSet.pair q b ∈ W)
    (finSubsetsIn M.carrier θ)
  have hWN : W ∈ N := hW
  have hJ : J ∈ N := sep_mem_of_definable (by tvdef) hF
  obtain ⟨δ, hδ, hθδ, hsplit⟩ := h θ hθ J hJ ZFSet.sep_subset
  obtain ⟨b, hb, hδb⟩ := hYu δ hδ
  have hbO := hYO hb
  have hθb := (isOrdinal_aleph1In.mem hbO).isTransitive _ hδb hθδ
  have hLb {L q : ZFSet.{u}} (hL : L ∈ J) (hq : q ∈ L) :=
    (isOrdinal_aleph1In.mem hbO).isTransitive _ hθb
      (subset_of_mem_finSubsetsIn hθM (ZFSet.mem_sep.mp hL).1 hq)
  have hT := ground_subset hG B.index_top
  obtain ⟨C', -, hC'⟩ := exists_along (M := M) hT (aleph1_st hG B.index_top)
    (hT hM.num_mem) (gs_mem hG B.index_top) (hT hM.blocks.mem) (hT hM.code_mem)
    (inter_mem hs (hT (trans hO hbO)))
  have ht {x q : ZFSet.{u}} (hx : x ∈ b) (hh : Sep C' (s ∩ b) q x) : Sep C s q x := by
    rcases hh with h | ⟨hq, h⟩
    · exact .inl h
    exact .inr ⟨hq, fun he ↦ h (((Along.congr hM.num hC hC' hbO
      (ZFSet.mem_insert_of_mem _ hx) hq).symm.trans he).trans
        (ZFSet.mem_inter.trans (and_iff_left hx)).symm)⟩
  by_contra hbad
  have hall (K) (hK : K ∈ finSubsetsIn M.carrier O) :
      ∃ L ∈ J, ∀ q ∈ L, ¬ MeetsColumn W q K := by
    by_contra hno
    refine hbad ⟨K, hK, fun L hL ha ↦ ?_⟩
    by_contra hno'
    exact hno ⟨L, ZFSet.mem_sep.mpr ⟨hL, fun b hb h ↦ hno' ⟨b, hb, h⟩⟩, ha⟩
  have hhigh (k) (hk : k ∈ ZFSet.omega.{u}) :
      ∃ L ∈ J, ∀ q ∈ L, ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ LevelAt I C' (s ∩ b) b q n := by
    obtain ⟨K, hK, hm⟩ := exists_mem_finSubsetsIn hO (hM.num.finite_le hbO hk)
      fun _ h ↦ mem_aleph1_trans h.1 hbO
    obtain ⟨L, hL, ha⟩ := hall K hK
    refine ⟨L, hL, fun q hq ↦ ?_⟩
    have hqb := hLb hL hq
    obtain ⟨n, hn, hlev⟩ := hM.num.exists_levelAt (C := C') (s := s ∩ b) hbO hqb
    refine ⟨n, hn, ?_, hlev⟩
    obtain ⟨x, hx, hn', hsep, -⟩ := hlev
    refine ((isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hn)).resolve_right
      fun h ↦ ha q hq ⟨x, (hm x).mpr ⟨hx, n, ZFSet.mem_insert_iff.mpr (h.imp_left Eq.symm), hn'⟩,
        mem_sepMatrix.mpr ⟨mem_aleph1_trans hqb hbO, mem_aleph1_trans hx hbO, ht hx hsep⟩⟩
  obtain ⟨L, hL, hhit⟩ := hsplit b hbO hδb C' hC' hhigh (b ∉ s) ∅ ZFSet.omega_zero
  refine (ZFSet.mem_sep.mp hL).2 b hb fun q hq ↦ ?_
  have hqb := hLb hL hq
  refine mem_sepMatrix.mpr ⟨mem_aleph1_trans hqb hbO, hbO, .inr ⟨hqb, ?_⟩⟩
  rw [Along.congr hM.num hC hC' hbO (ZFSet.mem_insert _ _) hqb, (hhit q hq).2]
  tauto

end EfimovSpace

/-- The preservation theorem for traced books as a transfer between two stages. -/
theorem Book.Traced.keepsSpined {α : ZFSet.{u}} (hα : B.Index α) (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (ht : B.Traced I) :
    KeepsSpined (St hG hα) (St hG B.index_top) I := by
  unfold KeepsSpined
  rw [aleph1_st]
  intro r hr E hE hEI hs hc
  have h := catches_extend_traced hI hIc ht hEI hα (res_gen hG hα) hr hE hs hc
    _ (B.index_subset hα) B.index_top G hG rfl
  unfold St
  rwa [st_top]

namespace EfimovSpace

/-- Choose a stage containing the matrix where each countable family of finite
tests is split by all sufficiently late nodes. -/
theorem exists_splitting_stage (hM : IsNodeModel hG I d c) (hc : IsCohenCode M c)
    (hs : s ∈ St hG B.index_top) (hsO : s ⊆ aleph1In M.carrier)
    (hC : Along M (aleph1In M.carrier) I d c (gs (G := G) B.index_top) s C) :
    ∃ α, ∃ hα : B.Index α, sepMatrix (aleph1In M.carrier) C s ∈ St hG hα ∧
      SplitsEventually hG (St hG hα) I d c s := by
  obtain ⟨a, ha, hlev⟩ := exists_hasLevel_top hG hs hsO
  have hi := B.index_lt ha
  obtain ⟨hl, hsa, h₀, hmin⟩ := (isLevel_iff hG B.index_top hi (B.index_subset hi) hsO
    empty_subset_aleph1).mp hlev
  have hmat {β : ZFSet.{u}} (hβ : B.Index β) (hsβ : s ∈ St hG hβ)
      (hd : dataSet M d c (gs (G := G) B.index_top) s ∅ ∈ St hG hβ) :=
    sepMatrix_mem (aleph1_st hG hβ) hM.num hC (ground_subset hG hβ hM.num_mem) hsβ hd
      fun b hb n hn ↦ (isDataSet_dataSet b hb n hn).trans (by rw [pair_mem_realSet hb hn])
  rcases initial_levels hG ha hl (fun b hb _ ↦ (hM.step b hb).noBranchAt hG hb)
    hsO empty_subset_aleph1 hsa h₀ (fun ⟨b, hb, hbl, hsb⟩ ↦ hmin b hb hbl hsb) with
      ⟨hearly, hcof⟩ | ⟨γ, hγ, hhigh⟩
  · have hN := ground_subset hG hi
    refine ⟨a, hi, hmat hi hsa ?_, splitsEventually_cofinal hG hM ha hl hs ?_ ?_⟩
    · rw [← dataSet_eq hG hi hsO empty_subset_aleph1 hearly]
      exact dataSet_mem hN (gs_mem hG hi) (hN hM.blocks.mem) (hN hc.mem) hsa h₀
    · simpa only [EfimovTree.empty_inter] using hearly
    · simpa only [EfimovTree.empty_inter] using hcof
  · have hj := B.index_succ ha
    refine ⟨_, hj, hmat hj (st_mono hG hj hi (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hsa)
      (dataSet_mem_succ hG hM.blocks hc ha hl hsO empty_subset_aleph1 hsa h₀),
        splitsEventually_constant hG hM ha hl hγ ?_⟩
    simpa only [EfimovTree.empty_inter] using hhigh

/-- A sorted iteration with Cohen stages at limits gives a system with refinements
if it preserves spined catching for every countable family of finite tests. -/
theorem refinedSplittingIn_of_traced (hCH : CHIn M.carrier) (S : Setup M)
    (hg : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hstep : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, Sorted.SortedAt hG hβ)
    (hC : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, IsLim β → CohenAt B S.c hβ)
    (ht : ∀ θ ∈ aleph1In M.carrier, B.Traced (finSubsetsIn M.carrier θ)) :
    RefinedSplittingIn (M.extend _ hG).carrier := by
  obtain ⟨I, hM, -⟩ := exists_isNodeModel_of_sorted hG hCH S.indexing S.e_mem S.blocks
    S.code hg hstep hC
  refine refinedSplittingIn_of_separates hG hM (separates_of_columnCover hG ?_)
  intro s hs hsO C _ hside
  obtain ⟨a, ha, hW, hf⟩ := exists_splitting_stage hG hM S.code hs hsO hside
  have hN := ground_subset hG ha
  have hNT := st_mono hG B.index_top ha (B.index_subset ha)
  have h1 := aleph1_st hG ha
  have hT := aleph1_st hG B.index_top
  refine (boundedMisses_sepMatrix hG hM hs hside (hNT hW)).columnCover fun θ hθ ↦ ?_
  rw [hT] at hθ
  have hθM := trans aleph1In_mem hθ
  have hθc := isCountableIn_of_mem_aleph1In hθ
  have hc := coversFinite_of_splits hG hM hs hside hN h1 hW hf hθ
  refine hc.of_keepsSpined hW (hN hθM) (isCountableIn_of_mem_aleph1In (h1.symm ▸ hθ)) hNT
    (hT.trans h1.symm) ?_
  rw [finSubsetsIn_eq_of_subset hN hθM]
  exact (ht θ hθ).keepsSpined hG ha (finSubsetsIn_mem hθM) (isCountableIn_finSubsetsIn hθM hθc)

end EfimovSpace

end TopologyByExample.Forcing
