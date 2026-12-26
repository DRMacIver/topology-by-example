/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialGluing.RandomTrees
public import TopologyByExample.Forcing.RandomSouslin.MeasureRep
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomSouslin.Compare
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.TrivialGluing.RandomTrees

/-!
# The measure on the poset of binary trees of positive measure

The pruned binary trees of positive measure in a transitive model are represented by the sets of
their branches, with the measure of independent coin tosses. This follows from the representation of
the poset `randomPoset` for the index set `ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel MeasureTheory

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S T : ZFSet.{u}}

/-- The condition of `randomPoset` given by a tree. -/
private noncomputable def code (T : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair (idFunc ZFSet.omega) T

private theorem code_mem (hT : T ∈ randomTreesP N) : code T ∈ rndPosetP N ZFSet.omega :=
  (ZFSet.mem_sep.mp hT).2

private theorem code_le (hS : S ∈ randomTreesP N) (hT : T ∈ randomTreesP N) :
    (randomTrees N).Le S T ↔
      (randomPoset N ZFSet.omega omega_mem fun _ h ↦ h).Le (code S) (code T) := by
  have hm {T : ZFSet.{u}} (hT : T ∈ randomTreesP N) : ZFSet.pair T (code T) ∈ ZFSet.pairSep
      (fun T c ↦ c = ZFSet.pair (idFunc ZFSet.omega) T) (randomTreesP N)
        (rndPosetP N ZFSet.omega) :=
    ZFSet.mem_pairSep.mpr ⟨T, hT, _, code_mem hT, rfl, rfl⟩
  exact (denseEmbedding N).le_iff _ _ _ _ (hm hS) (hm hT)

private theorem set_code (T : ZFSet.{u}) :
    randomSet (code T) = branches (place (idFunc ZFSet.omega)) T := randomSet_pair _ _

private theorem compat_code (hS : S ∈ randomTreesP N) (hT : T ∈ randomTreesP N) :
    (randomTrees N).Compat S T ↔
      (randomPoset N ZFSet.omega omega_mem fun _ h ↦ h).Compat (code S) (code T) := by
  constructor
  · rintro ⟨r, hr, h1, h2⟩
    have hr' : r ∈ randomTreesP N := hr
    exact ⟨code r, code_mem hr', (code_le hr' hS).mp h1, (code_le hr' hT).mp h2⟩
  · rintro ⟨r, hr, h1, h2⟩
    obtain ⟨R, d, hR, hd⟩ := (denseEmbedding N).dense r hr
    have hRP := ((denseEmbedding N).sub _ _ hR).1
    obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp hR
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    subst h
    exact ⟨R, hRP, (code_le hRP hS).mpr (hd.trans h1), (code_le hRP hT).mpr (hd.trans h2)⟩

/-- The measure of the set of the branches of a condition. -/
private theorem measure_code (hT : rndIsTree T) :
    coinMeasure.real (randomSet (code T)) = rndMeas T := by
  rw [set_code, coinMeasure_branches (place_injective idFunc_injection) hT]

variable (N) in
/-- **The representation of the pruned binary trees of positive measure** by their branches. -/
noncomputable def treesMeasureRep : MeasureRep.{u, u + 1} N (randomTrees N) where
  X := ZFSet.{u} → Bool
  μ := coinMeasure
  c T := randomSet (code T)
  meas T hT := (randomMeasureRep (M := N) omega_mem fun _ h ↦ h).meas _ (code_mem hT)
  pos T hT := (randomMeasureRep (M := N) omega_mem fun _ h ↦ h).pos _ (code_mem hT)
  mono S T h := (randomMeasureRep (M := N) omega_mem fun _ h ↦ h).mono _ _
    ((code_le h.mem_left h.mem_right).mp h)
  inter S hS T hT h := by
    obtain ⟨hSN, hSp, -⟩ := mem_randomTreesP.mp hS
    obtain ⟨hTN, hTp, -⟩ := mem_randomTreesP.mp hT
    have htree : rndIsTree (S ∩ T) := ⟨fun s hs ↦ hSp.1.1 (ZFSet.mem_inter.mp hs).1,
      fun s hs m hm hd ↦ ZFSet.mem_inter.mpr ⟨hSp.1.2 s (ZFSet.mem_inter.mp hs).1 m hm hd,
        hTp.1.2 s (ZFSet.mem_inter.mp hs).2 m hm hd⟩⟩
    have he : randomSet (code (rndPrune (S ∩ T))) = randomSet (code S) ∩ randomSet (code T) := by
      rw [set_code, set_code, set_code, branches_prune, branches_inter]
    have hpos : 0 < rndMeas (S ∩ T) := by
      rw [← measure_code htree, set_code, branches_inter, ← set_code, ← set_code]
      exact h
    have hsub : rndPrune (S ∩ T) ⊆ S ∩ T := ZFSet.sep_subset
    have hP : rndPrune (S ∩ T) ∈ randomTreesP N := mem_randomTreesP.mpr
      ⟨rndPrune_mem (inter_mem hSN hTN), rndPrune_isPrunedTree_of_pos htree hpos,
        (rndMeas_rndPrune htree).symm ▸ hpos⟩
    exact ⟨_, (randomTrees_le N).mpr ⟨hP, hS, fun s hs ↦ (ZFSet.mem_inter.mp (hsub hs)).1⟩,
      (randomTrees_le N).mpr ⟨hP, hT, fun s hs ↦ (ZFSet.mem_inter.mp (hsub hs)).2⟩, he⟩
  union S hS' T hT' := by
    obtain ⟨hSN, hS, hpos⟩ := mem_randomTreesP.mp hS'
    obtain ⟨hTN, hT, -⟩ := mem_randomTreesP.mp hT'
    have hpr : rndIsPrunedTree (S ∪ T) := by
      refine ⟨⟨fun s hs ↦ (ZFSet.mem_union.mp hs).elim (fun h ↦ hS.1.1 h) fun h ↦ hT.1.1 h,
        fun s hs m hm hd ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hs).imp
          (fun h ↦ hS.1.2 s h m hm hd) fun h ↦ hT.1.2 s h m hm hd)⟩,
        ZFSet.mem_union.mpr (.inl hS.2.1), fun s hs ↦ ?_⟩
      rcases ZFSet.mem_union.mp hs with h | h
      · obtain ⟨b, hb, h⟩ := hS.2.2 s h
        exact ⟨b, hb, ZFSet.mem_union.mpr (.inl h)⟩
      · obtain ⟨b, hb, h⟩ := hT.2.2 s h
        exact ⟨b, hb, ZFSet.mem_union.mpr (.inr h)⟩
    refine ⟨S ∪ T, mem_randomTreesP.mpr ⟨union_mem hSN hTN, hpr,
      hpos.trans_le (rndMeas_mono fun s hs ↦ ZFSet.mem_union.mpr (.inl hs))⟩, ?_⟩
    rw [set_code, set_code, set_code]
    refine Set.Subset.antisymm (fun x hx ↦ ?_) (Set.union_subset
      (branches_mono _ fun s hs ↦ ZFSet.mem_union.mpr (.inl hs))
      (branches_mono _ fun s hs ↦ ZFSet.mem_union.mpr (.inr hs)))
    have := branches_subset_biUnion (place (idFunc ZFSet.omega)) (T := S ∪ T) Finset.univ
      (fun b : Bool ↦ cond b S T) (fun b _ ↦ by cases b; exacts [hT.1, hS.1])
      (fun s hs ↦ (ZFSet.mem_union.mp hs).elim (fun h ↦ ⟨true, Finset.mem_univ _, h⟩)
        fun h ↦ ⟨false, Finset.mem_univ _, h⟩) hx
    simpa [or_comm] using this
  exhaust A hA hAP hanti hmax ε hε := by
    classical
    have hid : idFunc ZFSet.omega.{u} ∈ N := idFunc_mem omega_mem
    have hAc {q : ZFSet.{u}} (hq : q ∈ ZFSet.prod {idFunc ZFSet.omega} A) :
        ∃ T ∈ A, q = code T := by
      obtain ⟨e, he, T, hT, rfl⟩ := ZFSet.mem_prod.mp hq
      exact ⟨T, hT, by rw [ZFSet.mem_singleton.mp he, code]⟩
    have hcA {T : ZFSet.{u}} (hT : T ∈ A) : code T ∈ ZFSet.prod {idFunc ZFSet.omega} A :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hT⟩
    obtain ⟨S, hS, h⟩ := (randomMeasureRep (M := N) omega_mem fun _ h ↦ h).exhaust
      (ZFSet.prod {idFunc ZFSet.omega} A) (prod_mem (singleton_mem hid) hA) (fun q hq ↦ by
        obtain ⟨T, hT, rfl⟩ := hAc hq
        exact code_mem (hAP hT)) ⟨fun q hq ↦ by
          obtain ⟨T, hT, rfl⟩ := hAc hq
          exact code_mem (hAP hT), fun q hq q' hq' hne ↦ by
            obtain ⟨T, hT, rfl⟩ := hAc hq
            obtain ⟨T', hT', rfl⟩ := hAc hq'
            exact fun h ↦ hanti.2 T hT T' hT' (fun he ↦ hne (he ▸ rfl))
              ((compat_code (hAP hT) (hAP hT')).mpr h)⟩ (fun p hp ↦ by
          obtain ⟨R, d, hR, hd⟩ := (denseEmbedding N).dense p hp
          have hRP := ((denseEmbedding N).sub _ _ hR).1
          obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp hR
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          subst h
          obtain ⟨T, hT, h1⟩ := hmax R hRP
          obtain ⟨r, hr, h2, h3⟩ := (compat_code hRP (hAP hT)).mp h1
          exact ⟨_, hcA hT, r, hr, h2.trans hd, h3⟩) ε hε
    have hex (q : ZFSet.{u}) : ∃ T, q ∈ S → T ∈ A ∧ q = code T := by
      by_cases hq : q ∈ S
      · obtain ⟨T, hT, h⟩ := hAc (hS q hq)
        exact ⟨T, fun _ ↦ ⟨hT, h⟩⟩
      · exact ⟨∅, fun h ↦ (hq h).elim⟩
    choose f hf using hex
    refine ⟨S.image f, fun T hT ↦ ?_, ?_⟩
    · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hT
      exact (hf q hq).1
    · rw [Finset.set_biUnion_finset_image]
      refine lt_of_eq_of_lt ?_ h
      refine congrArg (fun s ↦ coinMeasure.real sᶜ) (Set.iUnion₂_congr fun q hq ↦ ?_)
      exact congrArg randomSet (hf q hq).2.symm
  compare B := by
    have hid : idFunc ZFSet.omega.{u} ∈ N := idFunc_mem omega_mem
    have hP := randomTreesP_mem N
    have h1 := (randomMeasureRep (M := N) omega_mem fun _ h ↦ h).compare B
    have h2 : Definable2 N (fun x y ↦ x = ZFSet.pair (idFunc ZFSet.omega) y) := by zfdef
    have h3 : DefinablePred N (fun ρ ↦ ∃ x ∈ N, ∃ y ∈ N, x = ZFSet.pair (idFunc ZFSet.omega) (ρ 0) ∧
        y = ZFSet.pair (idFunc ZFSet.omega) (ρ 1) ∧ x ∈ rndPosetP N ZFSet.omega ∧
          y ∈ rndPosetP N ZFSet.omega ∧ ∃ a b : ℕ, ρ 2 = zfNat a ∧ ρ 3 = zfNat b ∧
            (a : ℝ) * coinMeasure.real (randomSet x) ≤ B * b * coinMeasure.real (randomSet y)) :=
      DefinablePred.ex (DefinablePred.ex ((h2.reindex fun | 0 => 1 | _ => 2).and
        ((h2.reindex fun | 0 => 0 | _ => 3).and
          (h1.reindex fun | 0 => 1 | 1 => 0 | 2 => 4 | 3 => 5 | n => n))))
    refine ((DefinablePred.mem_const hP 0).and ((DefinablePred.mem_const hP 1).and h3)).of_iff
      fun ρ hρ ↦ and_congr_right fun hS ↦ and_congr_right fun hT ↦ ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨x, -, y, -, rfl, rfl, -, -, h⟩
      exact h
    · exact ⟨_, pair_mem hid (hρ 0), _, pair_mem hid (hρ 1), rfl, rfl, code_mem hS, code_mem hT, h⟩

/-- The measure of the set which represents a condition. -/
private theorem treesMeasureRep_measure (hT : T ∈ randomTreesP N) :
    (treesMeasureRep N).μ.real ((treesMeasureRep N).c T) = rndMeas T :=
  measure_code (mem_randomTreesP.mp hT).2.1.1

end TopologyByExample.TrivialGluing
