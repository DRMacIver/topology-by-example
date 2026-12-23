/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarNodes.Task
public import TopologyByExample.Forcing.PnRows.KindBook
import TopologyByExample.Forcing.PnRows.Kill
import TopologyByExample.Forcing.PnRows.CentredStep
import TopologyByExample.Forcing.CanjarQSet.Coding
import all TopologyByExample.Forcing.PnRows.KindBook
import all TopologyByExample.Forcing.QSetIteration.Model
import all TopologyByExample.Forcing.TowerQSet.Book

/-!
# Building the Canjar iteration with covered nodes

The forcing which destroys a Souslin tree admits thinning. All the remaining
stages are σ-centred. The finite support construction thus preserves the
property of centred subfamilies used to obtain finite covers by nodes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel PnRows CanjarIteration Runs
open TopologyByExample.Forcing.CompactLSpaces

/-- The smaller model supplies the labels. The larger one supplies both
the increasing family and the ground nodes. -/
structure Input (M₀ M : CTM.{u}) (d : EscapeData.{u}) (A : ZFSet.{u}) : Prop where
  /-- Inclusion of the starting model. -/
  sub : M₀.carrier ⊆ M.carrier
  /-- The parameters are available before the iteration. -/
  data : d.In M.carrier
  /-- The family is indexed by the current `ω₁`. -/
  index : d.W = aleph1In M.carrier
  /-- Labels come from the starting model. -/
  labels : d.Z = powersetIn M₀.carrier ZFSet.omega
  /-- Finite subsets of `ω` from the starting model. -/
  finite : d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega
  /-- The increasing family belongs to the larger model. -/
  mem : A ∈ M.carrier
  /-- Increasing modulo finite sets. -/
  inc : Increasing (aleph1In M.carrier) A
  /-- Each section is downward closed in the value. -/
  down : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
    ZFSet.pair ξ (ZFSet.pair n w) ∈ A
  /-- Each section is monotone in the argument. -/
  mono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
    ZFSet.pair ξ (ZFSet.pair k v) ∈ A

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {A S : ZFSet.{u}}

/-- The required bookkeeping with the condition at each stage and
cofinally many occurrences of each proposal. -/
structure TaskBook (B : Book M) (d : EscapeData.{u}) (A : ZFSet.{u}) : Prop where
  /-- Each chosen name represents a ccc order. -/
  good : ∀ α ∈ aleph2In M.carrier, B.Good α
  /-- Each stage deals with a proposal. -/
  stage : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      Task M d A (M.extend _ hK).carrier (B.rel hα K) (B.listed (B.index_lt hα) F K)
  /-- Each proposal occurs cofinally often. -/
  late : ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
    ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      Task M d A (M.extend _ hK).carrier (B.rel hα K) (B.listed (B.index_lt hα) F K)

private theorem not_nice {N : Set ZFSet.{u}} (hW : d.W = aleph1In M.carrier)
    (h : IsSouslinOrder N (aleph1In M.carrier) S) :
    ¬ Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) ∅ False N S := by
  rintro ⟨_, _, _, _, hp, -⟩
  obtain ⟨_, _, _, _, he, hlt⟩ := h.lt _ (hp.refl ∅ (hW ▸ omega_subset_aleph1In ZFSet.omega_zero))
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ZFSet.mem_irrefl _ hlt

private theorem Input.centred {N : Set ZFSet.{u}} [TransitiveModel N] (h : Input M₀ M d A)
    (hMN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier)
    (hch : CHIn N) (hS : S ∈ N)
    (hs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hn : ¬ IsSouslinOrder N (aleph1In M.carrier) S) :
    ∃ R ∈ N, IsCentredOrder N (aleph1In M.carrier) R ∧ Task M d A N R S := by
  have hO := aleph1In_mem (M := M.carrier)
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hW := h.index
  by_cases hn' : Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) ∅ False N S
  · have hc : IsCentredOrder N (aleph1In M.carrier) S := by
      obtain ⟨c, hc, e, -, hp, ⟨hl, hcol⟩ | ⟨hfalse, -⟩⟩ := hn'
      swap
      · exact hfalse.elim
      have hcf := hl.colour
      rw [hW] at hp hcf hcol
      rw [← h1]
      apply isCentredOrder_of_isSigmaCentred hS
      all_goals try rw [h1]
      · exact hs
      · exact hp.refl
      · exact hp.top
      · intro i j k a b
        obtain ⟨hi, hj⟩ := ZFSet.pair_mem_prod.mp (hs a)
        exact hp.trans i hi j hj k (ZFSet.pair_mem_prod.mp (hs b)).2 a b
      · intro P hP he
        refine isSigmaCentredIn_of_colours (M := M.carrier) P (hP ▸ hO) hc ?_ ?_
        · rwa [hP]
        · rwa [hP, he]
    exact ⟨S, hS, hc, hs, hc.isCccOrder, fun h ↦ (hn h).elim, fun _ ↦ rfl,
      fun _ h ↦ (h hn').elim⟩
  by_cases hu : LabelledUnbounded N (aleph1In M.carrier) A d.Z d.F
  · obtain ⟨R, hR, hRs, hl⟩ := exists_labelledStage (h.sub.trans hMN) hch
      (hMN h.mem) (h1.symm ▸ h.inc) h.down h.mono
      (by rw [h1, ← h.labels, ← h.finite]; exact hu)
    have hstage := hl.stage
    have hc : IsCentredOrder N (aleph1In N) R := by
      refine isCentredOrder_of_isSigmaCentred hR hRs hstage.refl
        (fun x hx ↦ hstage.top x hx ∅ (h1 ▸ h0) rfl) ?_
          (fun _ hP he ↦ hstage.isSigmaCentredIn hP he)
      intro i j k a b
      obtain ⟨hi, hj⟩ := ZFSet.pair_mem_prod.mp (hRs a)
      exact hstage.trans i hi j hj k (ZFSet.pair_mem_prod.mp (hRs b)).2 a b
    rw [h1] at hRs hc hl
    rw [← h.labels, ← h.finite] at hl
    exact ⟨R, hR, hc, hRs, hc.isCccOrder, fun h ↦ (hn h).elim, fun h ↦ (hn' h).elim,
      fun _ _ _ ↦ hl⟩
  · have hc := isCentredOrder_prod (hMN hO) h0
    exact ⟨_, prod_mem (hMN hO) (hMN hO), hc, hc.subset, hc.isCccOrder,
      fun h ↦ (hn h).elim, fun h ↦ (hn' h).elim, fun _ _ h ↦ (hu h).elim⟩

/-- The mixed finite-support iteration exists. -/
theorem Input.exists_book (h : Input M₀ M d A) (hS : IsGroundNodes M.carrier S)
    (hGCH : GCHIn M.carrier) (hN : IsThinning M (NodeClass M S)) :
    ∃ B : Book M, TaskBook B d A ∧
      ∀ α, ∀ hα : B.Index α, HasCentred M (NodeClass M S) (B.poset hα) := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨Ψ, hΨ, he⟩ := exists_task_formula h.data h.index h.mem
  obtain ⟨Ch, hCh, hChP⟩ := exists_definable_nodes hS
  have hcp := taskParams_mem h.data h.mem
  obtain ⟨B, h1, h2, h3⟩ := exists_centred_companions_of_succ hS hGCH hΨ hcp
    fun B α hα hb F₀ hF₀ ↦ by
      have hP : HasCentred M (NodeClass M S) (B.poset (B.index_lt hα)) :=
        hb α (ZFSet.mem_insert _ _)
      obtain ⟨B', h1, -, h2, h3⟩ := exists_next_of_dense hCh hChP B hα hΨ hcp hF₀ fun p hp ↦ by
        obtain ⟨p', hp', hdec | hdec⟩ := exists_decides_souslin B hα hF₀ hp
        · obtain ⟨q, hq, B', h1, h2, h3, h4⟩ := exists_next_destroys hN B hα hP hF₀ ∅
            (ForcingPoset.Le.mem_left (poset := B.poset (B.index_lt hα)) hp')
          have hPe : B'.poset (B'.index_lt hα) = B.poset (B.index_lt hα) :=
            Book.poset_congr (B.index_lt hα) h1
          refine ⟨q, (B.poset (B.index_lt hα)).le_trans hq hp', B', h1, h2, fun K hK hqK ↦ ?_, h4⟩
          have hs : IsSouslinOrder (M.extend _ hK).carrier (aleph1In M.carrier)
              (B'.listed (B'.index_lt hα) F₀ K) := by
            have hK' : IsGeneric (B.poset (B.index_lt hα)) K := hPe ▸ hK
            have h' := hdec K hK' (hK'.upward hqK
              (ForcingPoset.Le.mem_right (poset := B.poset (B.index_lt hα)) hq) hq)
            unfold Book.listed at h' ⊢
            simp only [hPe]
            exact h'
          refine (he (M.extend _ hK).carrier (subset_genericExtension _ hK.one_mem) _ _).mpr
            ⟨?_, (B'.good_iff hα).mp h2 K hK, fun _ ↦ h3 K hK hqK,
              fun h' ↦ (not_nice h.index hs h').elim, fun h ↦ (h hs).elim⟩
          unfold Book.rel fsEvalRel
          exact ZFSet.sep_subset
        · refine ⟨p', hp', exists_next_centred B hα hP hΨ hF₀ hcp fun K hK hpK ↦ ?_⟩
          obtain ⟨e1, hCH'⟩ := Tower.stage_ch M B.mem B.func hCH hα hK
          have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
          have hl : B.listed (B.index_lt hα) F₀ K ∈ (M.extend _ hK).carrier :=
            fsEvalRel_mem_ext hs hF₀ (genericSet_mem_genericExtension _ hK.toIsFilter)
          obtain ⟨R, hR, hc, hk⟩ := h.centred hs e1 hCH' hl
            (by unfold Book.listed fsEvalRel; exact ZFSet.sep_subset) (hdec K hK hpK)
          exact ⟨R, hR, hc, (he _ hs _ _).mpr hk⟩
      exact ⟨B', h1, h2, h3⟩
  have h2' (α) (hα : α ∈ aleph2In M.carrier) : ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        Task M d A (M.extend _ hK).carrier (B.rel hα K) (B.listed (B.index_lt hα) F K) := by
    obtain ⟨F, hF, h⟩ := h2 α hα
    exact ⟨F, hF, fun K hK ↦ (he (M.extend _ hK).carrier
      (subset_genericExtension _ hK.one_mem) _ _).mp (h K hK)⟩
  refine ⟨B, ⟨fun α hα ↦ ?_, h2', fun F hF γ hγ ↦ ?_⟩, h1⟩
  · obtain ⟨F, -, h⟩ := h2' α hα
    exact (B.good_iff hα).mpr fun K hK ↦ (h K hK).ccc
  · obtain ⟨α, hα, hγα, h⟩ := h3 F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (he (M.extend _ hK).carrier
      (subset_genericExtension _ hK.one_mem) _ _).mp (h K hK)⟩

end TopologyByExample.Forcing.CanjarQSet
