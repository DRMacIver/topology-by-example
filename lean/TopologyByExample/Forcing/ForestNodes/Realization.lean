/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Name
import TopologyByExample.Forcing.ForestNodes.Table
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Realizing the selected blocks in generic extensions

In the model witnessing centredness for the rows, take a tree order finitely approximated by
generic evaluations of the forest. The rows are aligned in this order since a failure can be seen
on three nodes. Apply the elimination argument and the thinning hypothesis. Returning to the
ground model, for each finite subfamily one generic realizes the required incomparabilities.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {ν I J d q U r R : ZFSet.{u}} {m : ℕ}

local notation "W" => aleph1In M.carrier

private def Realizes (M : CTM.{u}) (P : ForcingPoset M.carrier) (ν r J R : ZFSet.{u}) : Prop :=
  ∀ F : Finset ZFSet.{u}, (∀ α ∈ F, α ∈ J) →
    ∀ E : Finset ZFSet.{u}, (∀ x ∈ E, x ∈ aleph1In M.carrier) →
    ∃ G, IsGeneric P G ∧ (∀ α ∈ F, apply r α ∈ G) ∧ ∀ x ∈ E, ∀ y ∈ E,
      ZFSet.pair x y ∈ R ↔ ZFSet.pair x y ∈ val G ν

private theorem ForestName.realizes (h : ForestName M P ν)
    {N : CTM.{u}} (hs : M.carrier ⊆ N.carrier) (h1 : aleph1In N.carrier = W)
    (hr : r ∈ M.carrier) (hrf : ZFSet.IsFunc W P.P r) (hJ : J ∈ N.carrier) (hJs : J ⊆ W)
    (hc : ∀ F : Finset ZFSet.{u}, (∀ α ∈ F, α ∈ J) → ∃ p ∈ P.P, ∀ α ∈ F, P.Le p (apply r α)) :
    ∃ R ∈ N.carrier, IsTreeOrder N.carrier R ∧ Realizes M P ν r J R := by
  obtain ⟨A, B, ht, ha, hb⟩ := h.decisions
  obtain ⟨R, hR, hRt, he⟩ := ht.exists_order hs h1 hr hrf hJ hJs hc
  refine ⟨R, hR, hRt, fun F hF E hE ↦ ?_⟩
  obtain ⟨p, hp, hpF, hpE⟩ := he F hF E hE
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
  refine ⟨G, hG, fun α hα ↦ hG.upward hpG (hpF _ hα).mem_right (hpF _ hα),
    fun x hx y hy ↦ ⟨fun hxy ↦ ?_, fun hxy ↦ ?_⟩⟩
  · exact ha p x y ((hpE _ hx _ hy (hRt.lt x y hxy).1).1 hxy) G hG hpG
  by_contra hn
  exact hb p x y ((hpE _ hx _ hy (TraceForest.edge_lt (h.tree G hG) hxy)).2 hn) G hG hpG hxy

private theorem Realizes.aligned (he : Realizes M P ν r J R) (hJs : J ⊆ W)
    {α t b : ZFSet.{u}} (hα : α ∈ J) (ha : ∀ G, IsGeneric P G → apply r α ∈ G →
      Aligned (val G ν) d t α b W) :
    Aligned R d t α b W := by
  classical
  intro i hi j hj hij x hx y hy a ha' hxi hyj
  have key (z) (hz : z ∈ W) := he {α} (fun _ h ↦ (Finset.mem_singleton.mp h).symm ▸ hα)
    {x, y, z} (by
      simp only [Finset.mem_insert, Finset.mem_singleton]
      rintro _ (rfl | rfl | rfl)
      exacts [hx, hy, hz])
  constructor
  · obtain ⟨G, hG, hr, h⟩ := key x hx
    exact fun hxy ↦ (ha G hG (hr _ (by simp)) i hi j hj hij x hx y hy a ha' hxi hyj).1
      ((h x (by simp) y (by simp)).mp hxy)
  intro z hz hzx
  obtain ⟨G, hG, hr, h⟩ := key z (isOrdinal_aleph1In.mem_trans hz (hJs hα))
  exact (h z (by simp) y (by simp)).mpr
    ((ha G hG (hr _ (by simp)) i hi j hj hij x hx y hy a ha' hxi hyj).2 z hz
      ((h z (by simp) x (by simp)).mp hzx))

/-- In a model of the thinning class, there is an unbounded family such that every finite
subfamily of blocks is pairwise incomparable in a generic extension meeting the associated
conditions. -/
theorem ForestName.centred_blocks {Nice : CTM.{u} → Prop} (h : ForestName M P ν)
    (ht : IsThinning M Nice) (hc : HasCCC M.carrier P) (hP : HasCentred M Nice P)
    (hi : IsBlocks M.carrier I d m) (hq : q ∈ M.carrier) (hqf : ZFSet.IsFunc W P.P q) :
    ∃ N, Nice N ∧ ∃ L ∈ N.carrier, L ⊆ I ∧ IsCofinalAleph1In N.carrier L ∧
      ∀ F : Finset ZFSet.{u}, (∀ k ∈ F, k ∈ L) → ∃ G, IsGeneric P G ∧
        (∀ k ∈ F, apply q k ∈ G) ∧ ∀ k ∈ F, ∀ l ∈ F, k ≠ l → ∀ x y i j,
          Tr d k x i → Tr d l y j → ZFSet.pair x y ∉ val G ν := by
  classical
  obtain ⟨r, hr, hrf, U, hU, htable⟩ := h.table hc hi hq hqf (m + 1)
  obtain ⟨N, hN, J, hJ, hJs, hJu, hJc⟩ := hP r hr hrf W aleph1In_mem
    (fun _ hx ↦ hx) isCofinalAleph1In_aleph1In
  have hs := ht.subset N hN
  have h1 := ht.aleph1 N hN
  obtain ⟨R, hR, hRt, he⟩ := h.realizes hs h1 hr hrf hJ hJs hJc
  obtain ⟨K, hKJ, hk⟩ := (hi.extend hs h1).separate hRt (hs hU) hJ (h1.symm ▸ hJs) hJu
    (fun α hα ↦ (htable α (hJs hα)).1)
    fun α hα ↦ h1.symm ▸ he.aligned hJs hα (htable α (hJs hα)).2.2
  obtain ⟨N', hN', L, hL, hLI, hLu, hchoose, hap⟩ := hk.thin ht hN hR
  refine ⟨N', hN', L, hL, hLI, hLu, fun F hF ↦ ?_⟩
  choose! row hrow pos hpos hindex using hchoose
  have hE := F.finite_toSet.biUnion fun k hk ↦ hi.finite_nodes (hLI (hF k hk))
  have hm {k x n} (hk : k ∈ F) (hx : Tr d k x n) : x ∈ hE.toFinset :=
    hE.mem_toFinset.mpr (Set.mem_biUnion hk ⟨n, hx⟩)
  obtain ⟨G, hG, hrG, htest⟩ := he (F.image row) (fun α hα ↦ by
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hα
    exact hKJ (hrow k (hF k hk))) hE.toFinset fun x hx ↦ by
      obtain ⟨_, _, n, hn⟩ := Set.mem_iUnion₂.mp (hE.mem_toFinset.mp hx)
      exact hi.node hn
  refine ⟨G, hG, fun k hk ↦ ?_, fun k hk l hl hne x y i j hx hy hxy ↦
    hap _ (hF k hk) _ (hF l hl) hne _ _ _ _ hx hy ((htest _ (hm hk hx) _ (hm hl hy)).mpr hxy)⟩
  have hkl := hF k hk
  have hle := (htable _ (hJs (hKJ (hrow _ hkl)))).2.1 _
    (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hpos k hkl)))
  rw [hindex k hkl]
  exact hG.upward (hrG _ (Finset.mem_image_of_mem row hk)) hle.mem_right hle

end TopologyByExample.Forcing.PnRows
