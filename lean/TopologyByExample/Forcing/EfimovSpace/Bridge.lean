/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Internal
public import TopologyByExample.Forcing.EfimovSpace.Space
public import TopologyByExample.Forcing.EfimovTree.Bridge

/-!
# Systems of nodes with refinements in the universe

If the internal form of the existence of a system of nodes with refinements holds in the universe
of all sets, then there is such a system, and so the tree splitting principle holds:

* `RefinedSplittingIn.treeSplitting`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Set Filter Runs
open _root_.TopologyByExample.Forcing.SplittingCompacta
open _root_.TopologyByExample.Forcing.EfimovTree
open _root_.TopologyByExample.SplittingCompacta
open _root_.TopologyByExample.SplittingCompacta.System
open _root_.TopologyByExample.EfimovTree (TreeSplitting IsStat isStat_univ Thin upTo_eq)
open _root_.TopologyByExample.EfimovSpace (TestData tests earlier_prefix eventually_clubs
  SplitsFamily)
open OrdinalCombinatorics (OmegaOne)

local notation "ov" => SplittingCompacta.val

variable {I R C L : ZFSet.{0}} {S : System} {x : OmegaOne → Branch} {y : Branch}
  {a b c d q u v : OmegaOne}

/-! ### Codes -/

private theorem rowCut_rows {s : ZFSet.{0}} : RowCut (rows x) (ov u) (ov a) s ↔
    s = node (x u) a := by
  constructor
  · rintro ⟨hs, h⟩
    exact eq_node hs fun ξ hξ ↦ (h _ (val_mem_val.mpr hξ)).trans mem_rows
  · rintro rfl
    refine ⟨node_subset _ a, fun ξ hξ ↦ ?_⟩
    obtain ⟨ξ, hlt, rfl⟩ := SplittingCompacta.mem_val.mp hξ
    rw [mem_node, mem_rows]
    exact and_iff_right hlt

/-- The code of a function. -/
private noncomputable def graph (f : OmegaOne → OmegaOne) : ZFSet.{0} := enc pr {p | p.2 = f p.1}

private theorem mem_graph {f : OmegaOne → OmegaOne} : ZFSet.pair (ov u) (ov a) ∈ graph f ↔
    a = f u :=
  pair_mem_enc

private theorem mem_code {A : Set OmegaOne} : ov u ∈ enc ov A ↔ u ∈ A := code_mem_enc val_injective

private theorem code_subset {A : Set OmegaOne} : enc ov A ⊆ aleph1In U := fun _ h ↦
  let ⟨a, _, h⟩ := mem_enc.mp h
  h ▸ val_mem a

private theorem exists_code {A : ZFSet.{0}} (hA : A ⊆ aleph1In U) :
    enc ov {u | ov u ∈ A} = A := enc_read fun z hz ↦ (mem_aleph1 z).mp (hA hz)

private theorem enc_univ : enc ov univ = aleph1In U :=
  ZFSet.ext fun z ↦ by simp [mem_enc, mem_aleph1]

private theorem enc_iio (d : OmegaOne) : enc ov (Iio d) = ov d :=
  ZFSet.ext fun _ ↦ mem_enc.trans SplittingCompacta.mem_val.symm

private theorem enc_cut {Δ : Set OmegaOne} (h : Δ = univ ∨ ∃ d, Δ = Iio d) :
    enc ov Δ = aleph1In U ∨ enc ov Δ ∈ aleph1In U := by
  rcases h with rfl | ⟨d, rfl⟩
  exacts [.inl enc_univ, .inr (by rw [enc_iio]; exact val_mem d)]

private theorem enc_empty {α : Type} (g : α → ZFSet.{0}) : enc g ∅ = ∅ :=
  ZFSet.ext fun z ↦ by simp [mem_enc]

private theorem enc_one (q : OmegaOne) : enc ov {q} = {ov q} :=
  ZFSet.ext fun z ↦ by simp [mem_enc, eq_comm]

private theorem enc_below {B : Set OmegaOne} : enc ov B ⊆ ov u ↔ B ⊆ Iio u := by
  refine ⟨fun h _ hq ↦ val_mem_val.mp (h (mem_code.mpr hq)), fun h q hq ↦ ?_⟩
  obtain ⟨q, hqB, rfl⟩ := mem_enc.mp hq
  exact val_mem_val.mpr (h hqB)

private theorem enc_finite {B : Set OmegaOne} : IsFiniteIn U (enc ov B) ↔ B.Finite := by
  have he : {z | z ∈ enc ov B} = ov '' B := Set.ext fun _ ↦ mem_enc
  exact (show IsFiniteIn U (enc ov B) ↔ {z | z ∈ enc ov B}.Finite from
    ⟨IsFiniteIn.finite, isFiniteIn_of_finite (mem_univ _)⟩).trans
      (by rw [he, finite_image_iff val_injective.injOn])

private theorem givesPlaces_graph (f : OmegaOne → OmegaOne) : GivesPlaces (aleph1In U)
    (graph f) := by
  intro u hu
  obtain ⟨u, rfl⟩ := (mem_aleph1 u).mp hu
  refine ⟨_, val_mem (f u), mem_graph.mpr rfl, fun b hb h ↦ ?_⟩
  obtain ⟨b, rfl⟩ := (mem_aleph1 b).mp hb
  rw [mem_graph.mp h]

private theorem statAt_iff {A : Set OmegaOne} : StatAt U (aleph1In U) (enc ov A) ↔ IsStat A := by
  constructor
  · intro h f
    have hC : ∃ α ∈ enc ov A, α ∈ enc ov {δ | (Iio δ).Nonempty ∧ ∀ ξ < δ, f ξ < δ} := by
      refine h.2 _ (mem_univ _) ⟨code_subset, fun α hα ↦ ?_, fun α hα hne hcl ↦ ?_⟩
      · obtain ⟨α, rfl⟩ := (mem_aleph1 α).mp hα
        obtain ⟨δ, -, ⟨ξ, hξ⟩, hδ⟩ := isStat_univ fun ξ ↦ max α (f ξ)
        exact ⟨ov δ, mem_code.mpr ⟨⟨ξ, hξ⟩, fun ξ hξ ↦ (le_max_right _ _).trans_lt (hδ ξ hξ)⟩,
          val_mem_val.mpr ((le_max_left _ _).trans_lt (hδ ξ hξ))⟩
      · obtain ⟨α, rfl⟩ := (mem_aleph1 α).mp hα
        have hcl (ξ : OmegaOne) (hξ : ξ < α) : f ξ < α := by
          obtain ⟨γ, hγ, h₁, h₂⟩ := hcl _ (val_mem_val.mpr hξ)
          obtain ⟨γ, hγ', rfl⟩ := mem_enc.mp hγ
          exact (hγ'.2 ξ (val_mem_val.mp h₁)).trans (val_mem_val.mp h₂)
        refine mem_code.mpr ⟨?_, hcl⟩
        by_contra! h
        refine hne ((ZFSet.eq_empty _).mpr fun z hz ↦ ?_)
        obtain ⟨ξ, hξ, -⟩ := SplittingCompacta.mem_val.mp hz
        exact h.subset hξ
    obtain ⟨α, hα, hαC⟩ := hC
    obtain ⟨δ, hδ, rfl⟩ := mem_enc.mp hα
    exact ⟨δ, hδ, mem_code.mp hαC⟩
  · refine fun h ↦ ⟨code_subset, fun C _ ⟨hC, hun, hcl⟩ ↦ ?_⟩
    have hex (ξ : OmegaOne) : ∃ γ, ov γ ∈ C ∧ ξ < γ := by
      obtain ⟨γ, hγ, hlt⟩ := hun _ (val_mem ξ)
      obtain ⟨γ, rfl⟩ := (mem_aleph1 γ).mp (hC hγ)
      exact ⟨γ, hγ, val_mem_val.mp hlt⟩
    choose f hf hlt using hex
    obtain ⟨δ, hδ, ⟨ξ, hξ⟩, hδf⟩ := h f
    refine ⟨ov δ, mem_code.mpr hδ, hcl _ (val_mem δ) (fun h ↦ ?_) fun β hβ ↦ ?_⟩
    · exact ZFSet.notMem_empty (ov ξ) (h ▸ val_mem_val.mpr hξ)
    · obtain ⟨β, hβδ, rfl⟩ := SplittingCompacta.mem_val.mp hβ
      exact ⟨_, hf β, val_mem_val.mpr (hlt β), val_mem_val.mpr (hδf β hβδ)⟩

/-! ### Testing finite subsets -/

variable {Δ τ A : Set OmegaOne} {𝒦 : Set (Set OmegaOne)}

private theorem testDataAt (h : TestData Δ τ 𝒦) :
    TestDataAt U ZFSet.omega (aleph1In U) (enc ov Δ) (enc ov τ) (enc (enc ov) 𝒦) := by
  refine ⟨?_, fun z hz ↦ ?_, ?_⟩
  · rcases h.cut with rfl | h
    · refine .inr ?_
      rw [enc_empty]
      change zfNat 0 ∈ aleph1In U
      rw [← val_num]
      exact val_mem (num 0)
    · exact enc_cut h
  · obtain ⟨z, hzτ, rfl⟩ := mem_enc.mp hz
    exact mem_code.mpr (h.subset hzτ)
  rcases h.cases with ⟨⟨q, hq⟩, rfl⟩ | ⟨rfl, rfl, hf, hu⟩
  · exact .inl ⟨fun e ↦ ZFSet.notMem_empty (ov q) (e ▸ mem_code.mpr hq), enc_empty _⟩
  refine .inr ⟨enc_empty _, enc_univ, fun B hB ↦ ?_, fun ξ hξ ↦ ?_⟩
  · obtain ⟨B, hBK, rfl⟩ := mem_enc.mp hB
    exact ⟨code_subset, (isFiniteIn_iff_exists_hasInjectionIn_omega (mem_univ _)).mp
      (enc_finite.mpr (hf _ hBK))⟩
  · obtain ⟨ξ, rfl⟩ := (mem_aleph1 ξ).mp hξ
    obtain ⟨B, hB, h⟩ := hu ξ
    refine ⟨_, mem_enc.mpr ⟨B, hB, rfl⟩, fun q hq ↦ ?_⟩
    obtain ⟨q, hqB, rfl⟩ := mem_enc.mp hq
    exact fun h' ↦ (h q hqB).not_gt (val_mem_val.mp h')

private theorem read_data {K : ZFSet.{0}} (hc : τ = ∅ ∨ τ = univ ∨ ∃ d, τ = Iio d)
    (hs : τ ⊆ Δ) (h : TestDataAt U ZFSet.omega (aleph1In U) (enc ov Δ) (enc ov τ) K) :
    ∃ 𝒦, TestData Δ τ 𝒦 ∧ enc (enc ov) 𝒦 = K := by
  have he : enc ov τ = ∅ ↔ τ = ∅ := by
    rw [← enc_empty ov, (enc_injective val_injective).eq_iff]
  rcases h.cases with ⟨ht, rfl⟩ | ⟨ht, hd, -, hu⟩
  · exact ⟨∅, ⟨hc, hs, .inl ⟨ne_empty_iff_nonempty.mp (he.not.mp ht), rfl⟩⟩, enc_empty _⟩
  refine ⟨{B | enc ov B ∈ K}, ⟨hc, hs, .inr ⟨he.mp ht, enc_injective val_injective
    (hd.trans enc_univ.symm), fun B hB ↦ enc_finite.mp (h.finite (mem_univ _) hB).2,
      fun ξ ↦ ?_⟩⟩, enc_read fun B hB ↦ ⟨_, exists_code (h.finite (mem_univ _) hB).1⟩⟩
  obtain ⟨B, hB, hb⟩ := hu _ (val_mem ξ)
  refine ⟨{q | ov q ∈ B}, ?_, fun q hq ↦ le_of_not_gt fun hqξ ↦ hb _ hq (val_mem_val.mpr hqξ)⟩
  change enc ov {q | ov q ∈ B} ∈ K
  rwa [exists_code (h.finite (mem_univ _) hB).1]

private theorem testAt_iff {B : ZFSet.{0}} :
    TestAt (enc ov τ) (enc ov A) (rows x) (enc (enc ov) 𝒦) (ov u) B ↔
      ∃ L ∈ tests τ A x 𝒦 u, enc ov L = B := by
  constructor
  · rintro (⟨v, hv, hvu, q, hq, ht, hn, he, rfl⟩ | ⟨hB, hb⟩)
    · obtain ⟨v, hvA, rfl⟩ := mem_enc.mp hv
      obtain ⟨q, hqv, rfl⟩ := SplittingCompacta.mem_val.mp hq
      exact ⟨_, .inl ⟨v, hvA, val_mem_val.mp hvu, q, hqv, mem_code.mp ht,
        ⟨agree_iff.mp he, sameAt_iff.not.mp hn⟩, rfl⟩, enc_one q⟩
    · obtain ⟨B, hBK, rfl⟩ := mem_enc.mp hB
      exact ⟨B, .inr ⟨hBK, enc_below.mp hb⟩, rfl⟩
  · rintro ⟨L, (⟨v, hv, hvu, q, hq, ht, ⟨he, hn⟩, rfl⟩ | ⟨hL, hl⟩), rfl⟩
    · exact .inl ⟨_, mem_code.mpr hv, val_mem_val.mpr hvu, _, val_mem_val.mpr hq, mem_code.mpr ht,
        sameAt_iff.not.mpr hn, agree_iff.mpr he, enc_one q⟩
    · exact .inr ⟨mem_enc.mpr ⟨L, hL, rfl⟩, enc_below.mpr hl⟩

private theorem prefixes_of_thin (hx : ∀ q ∈ τ, Thin x q) :
    Prefixes U (aleph1In U) (enc ov τ) (enc ov A) (rows x) := by
  intro B _ _ hs
  let T := {u | ov u ∈ B}
  have hT : IsStat T := statAt_iff.mp (by rw [show enc ov T = B from exists_code hs.1]; exact hs)
  have h := hT.diff (eventually_clubs.mp (earlier_prefix hx T))
  refine ⟨_, mem_univ _, fun z hz ↦ ?_, statAt_iff.mpr h, fun u hu q hqu hq ↦ ?_⟩
  · obtain ⟨z, hzT, rfl⟩ := mem_enc.mp hz
    exact hzT.1
  · obtain ⟨u, huT, rfl⟩ := mem_enc.mp hu
    obtain ⟨q, hqu₁, rfl⟩ := SplittingCompacta.mem_val.mp hqu
    obtain ⟨v, hv, hqv, hvu, he⟩ := not_not.mp huT.2 q hqu₁ (mem_code.mp hq) huT.1
    obtain ⟨ha, he⟩ := upTo_eq.mp he
    exact ⟨ov v, hv, val_mem_val.mpr hqv, val_mem_val.mpr hvu, sameAt_iff.mpr he,
      agree_iff.mpr ha⟩

/-! ### Levels -/

private theorem leaves_iff (hS : Codes I R C S) (h : IsSystem U ZFSet.omega (aleph1In U) I R C)
    (hb : b < a) : Leaves U C (node y a) (ov d) (ov b) ↔
      b = d ∨ d < b ∧ S.real b y (S.level y b d) ≠ y b := by
  refine or_congr val_injective.eq_iff ?_
  rw [val_mem_val]
  refine and_congr_right fun hdb ↦ ?_
  have hc (t : ZFSet.{0}) : Cut (node y a) (ov b) t ↔ t = node y b := by
    constructor
    · rintro ⟨ht, h⟩
      refine eq_node ht fun ξ hξ ↦ (h _ (val_mem_val.mpr hξ)).trans (mem_node.trans ?_)
      exact and_iff_right (hξ.trans hb)
    · rintro rfl
      refine ⟨node_subset y b, fun ξ hξ ↦ ?_⟩
      obtain ⟨ξ, hlt, rfl⟩ := SplittingCompacta.mem_val.mp hξ
      rw [mem_node, mem_node]
      exact and_congr_left fun _ ↦ ⟨fun h ↦ h.trans hb, fun _ ↦ hlt⟩
  have hx : ov b ∈ node y a ↔ y b = true := mem_node.trans (and_iff_right hb)
  have he : (Tr C (ov b) (node y b) (ov d) ↔ ov b ∈ node y a) ↔
      S.real b y (S.level y b d) = y b := by
    rw [hS.side h y hdb, hx]
    exact Bool.eq_iff_iff.symm
  refine ⟨fun ⟨t, _, ht, hn⟩ ↦ ?_, fun hn ↦ ⟨_, mem_univ _, (hc _).mpr rfl, he.not.mpr hn⟩⟩
  obtain rfl := (hc t).mp ht
  exact he.not.mp hn

private theorem level_of_isLevel (hS : Codes I R C S)
    (h : IsSystem U ZFSet.omega (aleph1In U) I R C) {n : ℕ}
    (hn : IsLevel U I C (ov a) (node y a) (ov d) (zfNat n)) : S.level y a d = n := by
  obtain ⟨b', hb', hbn, hl, hmin⟩ := hn
  obtain ⟨b, hb, rfl⟩ := SplittingCompacta.mem_val.mp hb'
  rw [level_def]
  refine IsLeast.csInf_eq ⟨⟨b, hb, (hS.index a b hb n).mp hbn, (leaves_iff hS h hb).mp hl⟩, ?_⟩
  rintro m ⟨c, hc, hcm, hcl⟩
  by_contra hmn
  exact hmin _ (zfNat_mem_iff.mpr (not_le.mp hmn)) _ (val_mem_val.mpr hc)
    ((hS.index a c hc m).mpr hcm) ((leaves_iff hS h hc).mpr hcl)

private theorem isLevel_iff (hS : Codes I R C S) (h : IsSystem U ZFSet.omega (aleph1In U) I R C)
    (hd : d < a) {n : ℕ} :
    IsLevel U I C (ov a) (node y a) (ov d) (zfNat n) ↔ S.level y a d = n := by
  refine ⟨level_of_isLevel hS h, ?_⟩
  rintro rfl
  obtain ⟨m, hm, hl, -⟩ := h.side _ (val_mem a) _ (mem_univ _) (node_subset y a) _
    (val_mem_val.mpr hd)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  rwa [level_of_isLevel hS h hl]

private theorem forall_mem_zfNat {n m : ℕ} : (∀ k ∈ zfNat.{0} n, k ∈ zfNat.{0} m) ↔ n ≤ m := by
  refine ⟨fun h ↦ not_lt.mp fun hlt ↦ ?_, fun h k hk ↦ ?_⟩
  · exact (zfNat_mem_iff.mp (h _ (zfNat_mem_iff.mpr hlt))).false
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk)
    exact zfNat_mem_iff.mpr ((zfNat_mem_iff.mp hk).trans_le h)

/-- The code of a truth value. -/
private noncomputable def bit (i : Bool) : ZFSet.{0} := if i then {∅} else ∅

private theorem exists_mem_bit {i : Bool} : (∃ z ∈ bit i, z = ∅) ↔ i = true := by
  cases i
  · exact iff_of_false (fun ⟨z, hz, _⟩ ↦ ZFSet.notMem_empty z hz) Bool.false_ne_true
  · exact iff_of_true ⟨∅, ZFSet.mem_singleton.mpr rfl, rfl⟩ rfl

private theorem avoidsAt_iff (hS : Codes I R C S) (h : IsSystem U ZFSet.omega (aleph1In U) I R C)
    (hq : q < a) {n : ℕ} {i : Bool} :
    AvoidsAt U ZFSet.omega I C (rows x) (ov u) (ov a) (zfNat n) (bit i) (ov q) ↔
      (n ≤ S.level (x u) a q → S.real a (x u) (S.level (x u) a q) ≠ i) := by
  have hi : (Tr C (ov a) (node (x u) a) (ov q) ↔ ∃ z ∈ bit i, z = ∅) ↔
      S.real a (x u) (S.level (x u) a q) = i := by
    rw [hS.side h _ hq, exists_mem_bit]
    exact Bool.eq_iff_iff.symm
  constructor
  · intro H hn
    exact hi.not.mp (H _ (mem_univ _) (rowCut_rows.mpr rfl) _ (zfNat_mem_omega _)
      ((isLevel_iff hS h hq).mpr rfl) (forall_mem_zfNat.mpr hn))
  · intro H s _ hs m hm hl hn
    obtain rfl := rowCut_rows.mp hs
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain rfl := (isLevel_iff hS h hq).mp hl
    exact hi.not.mpr (H (forall_mem_zfNat.mp hn))

private theorem splitsFamily_of_splitsAt (hS : Codes I R C S)
    (h : IsSystem U ZFSet.omega (aleph1In U) I R C) {H : ZFSet.{0}}
    (hH : ∀ B, ZFSet.pair (ov u) B ∈ H → B ⊆ ov b)
    (hs : SplitsAt U ZFSet.omega I C (rows x) H (ov u) (ov b)) :
    SplitsFamily S {B | ZFSet.pair (ov u) (enc ov B) ∈ H} (x u) b := by
  intro hinf i k
  have key := hs _ (mem_univ _) (rowCut_rows.mpr rfl) fun m hm ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨B, hB, hlt⟩ := hinf m
    refine ⟨enc ov B, mem_univ _, hB, fun q hq ↦ ?_⟩
    obtain ⟨q, hqB, rfl⟩ := mem_enc.mp hq
    exact ⟨_, zfNat_mem_omega _, zfNat_mem_iff.mpr (hlt q hqB),
      (isLevel_iff hS h (enc_below.mp (hH _ hB) hqB)).mpr rfl⟩
  obtain ⟨B, -, hB, hb⟩ := key (bit i) (mem_univ _) _ (zfNat_mem_omega k)
  have he : enc ov {q | ov q ∈ B} = B := enc_read fun z hz ↦ by
    obtain ⟨q, -, rfl⟩ := SplittingCompacta.mem_val.mp (hH _ hB hz)
    exact ⟨q, rfl⟩
  refine ⟨{q | ov q ∈ B}, show ZFSet.pair (ov u) (enc ov _) ∈ H by rw [he]; exact hB,
    fun q hq ↦ ?_⟩
  have hq' := val_mem_val.mp (hH _ hB hq)
  obtain ⟨⟨m, hm, hkm, hl⟩, hi⟩ := hb (ov q) hq
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain rfl := (isLevel_iff hS h hq').mp hl
  rw [hS.side h _ hq', exists_mem_bit] at hi
  exact ⟨zfNat_mem_iff.mp hkm, Bool.eq_iff_iff.mpr hi⟩

/-! ### Stages -/

/-- The stage of a node. -/
private noncomputable def stageOf (L s : ZFSet.{0}) : Ordinal.{0} :=
  open Classical in if h : ∃ ρ, ZFSet.pair s ρ ∈ L then h.choose.rank else 0

private theorem stageOf_eq (h : ∀ s ρ σ, ZFSet.pair s ρ ∈ L → ZFSet.pair s σ ∈ L → ρ = σ)
    {s ρ : ZFSet.{0}} (hρ : ZFSet.pair s ρ ∈ L) : stageOf L s = ρ.rank := by
  have hex : ∃ ρ, ZFSet.pair s ρ ∈ L := ⟨ρ, hρ⟩
  rw [stageOf, dite_eq_left hex, h s _ _ hex.choose_spec hρ]

private theorem stage_lt (h : ∀ s ρ σ, ZFSet.pair s ρ ∈ L → ZFSet.pair s σ ∈ L → ρ = σ)
    (he : EarlierAt U L (rows x) (ov u) (ov b) (ov v) (ov c)) :
    stageOf L (node (x u) b) < stageOf L (node (x v) c) := by
  obtain ⟨s, -, t, -, hs, ht, ρ, -, σ, -, h₁, h₂, h₃⟩ := he
  obtain rfl := rowCut_rows.mp hs
  obtain rfl := rowCut_rows.mp ht
  rw [stageOf_eq h h₁, stageOf_eq h h₂]
  exact ZFSet.rank_lt_of_mem h₃

/-! ### The principle -/

private theorem isRefined (hS : Codes I R C S) (h : IsSystem U ZFSet.omega (aleph1In U) I R C)
    (hsep : ∀ (x : Branch) (y : ℕ → Branch), (∀ n, y n ≠ x) → ∃ a, ∃ᶠ n in atTop, y n ∉ nb S x a)
    (hr : IsRefined U ZFSet.omega (aleph1In U) I C L) :
    TopologyByExample.EfimovSpace.IsRefined S fun b y ↦ stageOf L (node y b) := by
  refine ⟨fun Δ τ γ n i A a x 𝒦 hΔ hK hx hA hlen hbd havoid ↦ ?_, hsep⟩
  have hmA {z : ZFSet.{0}} (hz : z ∈ enc ov A) : ∃ u ∈ A, ov u = z := mem_enc.mp hz
  have hF : IsFam U (aleph1In U) (enc ov Δ) (ov (Order.succ γ)) (enc ov A) (graph a) (enc ov τ)
      (rows x) := by
    refine ⟨statAt_iff.mpr hA, givesPlaces_graph a, prefixes_of_thin hx,
      fun u hu c hc h q hq hqΔ ↦ ?_, ?_⟩
    · obtain ⟨u, huA, rfl⟩ := hmA hu
      obtain ⟨c, rfl⟩ := (mem_aleph1 c).mp hc
      obtain rfl := mem_graph.mp h
      obtain ⟨q, hqu, rfl⟩ := SplittingCompacta.mem_val.mp hq
      exact val_mem_val.mpr (hlen u huA q hqu (mem_code.mp hqΔ))
    · refine hbd.imp (fun h ↦ ?_) fun h u hu c hc hac z hz ↦ ?_
      · exact h.symm ▸ enc_univ
      · obtain ⟨u, huA, rfl⟩ := hmA hu
        obtain ⟨c, rfl⟩ := (mem_aleph1 c).mp hc
        obtain rfl := mem_graph.mp hac
        obtain ⟨q, hq, rfl⟩ := SplittingCompacta.mem_val.mp hz
        exact val_mem_val.mpr ((hq.trans_le (h u huA)).trans (Order.lt_succ_of_not_isMax
          (not_isMax_iff.mpr (exists_gt' γ))))
  obtain ⟨A₁, -, K, -, H, -, hR⟩ := hr.refine (enc ov Δ) (mem_univ _) (enc_cut hΔ) _
    (val_mem (Order.succ γ)) _ (zfNat_mem_omega n) (bit i) (mem_univ _) (enc ov A) (mem_univ _)
    (rows x) (mem_univ _) (graph a) (mem_univ _) (enc ov τ) (mem_univ _) (enc (enc ov) 𝒦)
    (mem_univ _) hF (testDataAt hK) fun u hu B _ ht c hc hac ↦ by
      obtain ⟨u, huA, rfl⟩ := hmA hu
      obtain ⟨c, rfl⟩ := (mem_aleph1 c).mp hc
      obtain rfl := mem_graph.mp hac
      obtain ⟨B, hB, rfl⟩ := testAt_iff.mp ht
      obtain ⟨q, hq, hq'⟩ := havoid u huA B hB
      have hlt := (hK.places B hB q hq).elim (hlen _ huA q)
      exact ⟨_, mem_code.mpr hq, (avoidsAt_iff hS h hlt).mpr hq'⟩
  obtain ⟨𝒦', hk, rfl⟩ := read_data hK.cut hK.subset hR.data
  have hAc := exists_code hR.stationary.1
  have hsub : {u | ov u ∈ A₁} ⊆ A := fun u hu ↦ mem_code.mp (hR.subset hu)
  have hbel (u) (hu : ov u ∈ A₁) (B) (hB : ZFSet.pair (ov u) (enc ov B) ∈ H) (q) (hq : q ∈ B) :
      q < u ∧ q ∈ Δ :=
    (hR.below _ hu _ (mem_univ _) hB _ (mem_code.mpr hq)).imp val_mem_val.mp mem_code.mp
  refine ⟨{u | ov u ∈ A₁}, hsub, statAt_iff.mp (hAc.symm ▸ hR.stationary), 𝒦', hk,
    fun u ↦ {B | ZFSet.pair (ov u) (enc ov B) ∈ H}, fun u hu B hB ↦ ?_, hbel,
      fun u hu B hB ↦ ?_, fun u hu b hb hlb ↦ ?_⟩
  · exact hR.tests _ hu _ (mem_univ _) (hAc ▸ testAt_iff.mpr ⟨B, hB, rfl⟩)
  · obtain ⟨q, hq, hq'⟩ := hR.avoids _ hu _ (val_mem (a u)) (mem_graph.mpr rfl) (enc ov B)
      (mem_univ _) hB
    obtain ⟨q, hqB, rfl⟩ := mem_enc.mp hq
    obtain ⟨h₁, h₂⟩ := hbel u hu B hB q hqB
    exact ⟨q, hqB, (avoidsAt_iff hS h (hlen u (hsub hu) q h₁ h₂)).mp hq'⟩
  · have hl (q) (hq : q ∈ ov u) (hqΔ : q ∈ enc ov Δ) : q ∈ ov b := by
      obtain ⟨q, hqu, rfl⟩ := SplittingCompacta.mem_val.mp hq
      exact val_mem_val.mpr (hlb q hqu (mem_code.mp hqΔ))
    refine (hR.good _ hu _ (val_mem (a u)) (mem_graph.mpr rfl) _ (val_mem b)
      (hb.eq_or_lt.imp (congrArg _) val_mem_val.mpr) hl).imp ?_
        (splitsFamily_of_splitsAt hS h fun B hB q hq ↦
          (hR.below _ hu _ (mem_univ _) hB _ hq).elim (hl q))
    rintro ⟨v, hv, hvA, c, hc, hac, he⟩
    obtain ⟨v, hvu, rfl⟩ := SplittingCompacta.mem_val.mp hv
    obtain ⟨c, rfl⟩ := (mem_aleph1 c).mp hc
    obtain rfl := mem_graph.mp hac
    exact ⟨v, hvu, mem_code.mp hvA, stage_lt (fun s ρ σ ↦ hr.stage_unique s (mem_univ _) ρ
      (mem_univ _) σ (mem_univ _)) he⟩

/-- **If the internal form of the existence of a system of nodes with refinements holds in the
universe, then the tree splitting principle holds.** -/
theorem RefinedSplittingIn.treeSplitting (h : RefinedSplittingIn (Set.univ : Set ZFSet.{0})) :
    TreeSplitting := by
  obtain ⟨I, -, R, -, C, -, L, -, h, hr⟩ := h
  obtain ⟨S, hS⟩ := exists_codes h
  refine (isRefined hS h (fun x y hy ↦ ?_) hr).treeSplitting
  classical
  let y' (i : OmegaOne) : Branch := if h : ∃ n, num n = i then y h.choose else x
  have hy' (n : ℕ) : y' (num n) = y n := by
    have hex : ∃ m, num m = num n := ⟨n, rfl⟩
    exact (dite_eq_left hex).trans (congrArg y (num_injective hex.choose_spec))
  obtain ⟨a, ha, hsep⟩ := hr.separate (rows fun _ ↦ x) (mem_univ _) (rows y') (mem_univ _)
    _ (val_mem (num 0)) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨ξ, hξ⟩ := Function.ne_iff.mp (hy n)
      refine ⟨_, val_mem ξ, ?_⟩
      rw [← val_num, sameAt_iff, hy']
      exact hξ.symm
  obtain ⟨a, rfl⟩ := (mem_aleph1 a).mp ha
  refine ⟨a, frequently_atTop.mpr fun m ↦ ?_⟩
  obtain ⟨n, hn, hmn, hk⟩ := hsep _ (zfNat_mem_omega m)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine ⟨n, (zfNat_mem_iff.mp hmn).le, fun hyn ↦ hk ?_⟩
  rw [← val_num, hS.keepsAt h, hy']
  exact hyn

end TopologyByExample.Forcing.EfimovSpace
