/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Book
public import TopologyByExample.Forcing.CanjarNodes.Task
public import TopologyByExample.Forcing.CanjarQSet.Book
public import TopologyByExample.Forcing.PnRows.KindBook
import TopologyByExample.Forcing.CanjarQSet.Coding
import TopologyByExample.Forcing.MartinAxiom.CentredColours
import TopologyByExample.Forcing.PnRows.CentredStep
import TopologyByExample.Forcing.PnRows.Kill
import TopologyByExample.Forcing.QSetIteration.Model

/-!
# Building the Q-set iteration with covered nodes

The forcing which destroys a Souslin tree admits thinning. All the remaining
stages are σ-centred. The finite support construction thus preserves the
property of centred subfamilies used to obtain finite covers by nodes.
The choice of a centred order at free stages is a parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel PnRows CanjarIteration Runs
open TopologyByExample.Forcing.CompactLSpaces

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {A S : ZFSet.{u}}
  {P : Set ZFSet.{u} → ZFSet.{u} → Prop}

/-- A first-order requirement that a centred order on `ω₁` can meet at any free stage. -/
structure CentredChoice (M : CTM.{u}) (P : Set ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The requirement has a uniform formula with a parameter in the ground model. -/
  formula : ∃ p ∈ M.carrier, ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (T : Set ZFSet.{u}) [TransitiveModel T], M.carrier ⊆ T →
      ∀ R, Φ T (FSBook.env R (aleph1In M.carrier) p) ↔ P T R
  /-- A suitable order exists in all extensions with CH and the same `ω₁`. -/
  order : ∀ {N : Set ZFSet.{u}} [TransitiveModel N], M.carrier ⊆ N →
    aleph1In N = aleph1In M.carrier → CHIn N →
      ∃ R ∈ N, IsCentredOrder N (aleph1In M.carrier) R ∧ P N R

/-- The required bookkeeping with the condition at each stage and
cofinally many occurrences of each proposal. -/
structure TaskBook (B : Book M) (d : EscapeData.{u}) (A : Set ZFSet.{u} → ZFSet.{u} → Prop) :
    Prop where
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
    ¬ Nice d (finSubsetsIn M.carrier (aleph1In M.carrier)) ∅ False N S := by
  rintro ⟨_, _, _, _, hp, -⟩
  obtain ⟨_, _, _, _, he, hlt⟩ := h.lt _ (hp.refl ∅ (hW ▸ omega_subset_aleph1In ZFSet.omega_zero))
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ZFSet.mem_irrefl _ hlt

private theorem CentredChoice.centred {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : CentredChoice M P) (hW : d.W = aleph1In M.carrier)
    (hMN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier)
    (hch : CHIn N) (hS : S ∈ N)
    (hs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hn : ¬ IsSouslinOrder N (aleph1In M.carrier) S) :
    ∃ R ∈ N, IsCentredOrder N (aleph1In M.carrier) R ∧ Task M d P N R S := by
  have hO := aleph1In_mem (M := M.carrier)
  by_cases hn' : Nice d (finSubsetsIn M.carrier (aleph1In M.carrier)) ∅ False N S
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
  obtain ⟨R, hR, hc, hP⟩ := h.order hMN h1 hch
  exact ⟨R, hR, hc, hc.subset, hc.isCccOrder, fun h ↦ (hn h).elim,
    fun h ↦ (hn' h).elim, fun _ _ ↦ hP⟩

/-- Add an unsplit real if the family is still unbounded with labels. -/
@[expose] def addsCanjar (M : CTM.{u}) (d : EscapeData.{u}) (A : ZFSet.{u})
    (N : Set ZFSet.{u}) (R : ZFSet.{u}) : Prop :=
  LabelledUnbounded N (aleph1In M.carrier) A d.Z d.F →
    LabelledStage N (aleph1In M.carrier)
      (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) A d.Z d.F R

/-- Any Canjar stage is a centred presentation with top `∅`. -/
theorem _root_.TopologyByExample.Forcing.CanjarIteration.Stage.isCentredOrder
    {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q A R : ZFSet.{u}} (h : Stage V (aleph1In V) ZFSet.omega Q A R)
    (hr : R ∈ V) (hs : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V)) :
    IsCentredOrder V (aleph1In V) R := by
  refine isCentredOrder_of_isSigmaCentred hr hs h.refl
    (fun x hx ↦ h.top x hx ∅ (omega_subset_aleph1In ZFSet.omega_zero) rfl) ?_
    (fun _ hp he ↦ h.isSigmaCentredIn hp he)
  intro i j k a b
  obtain ⟨hi, hj⟩ := ZFSet.pair_mem_prod.mp (hs a)
  exact h.trans i hi j hj k (ZFSet.pair_mem_prod.mp (hs b)).2 a b

/-- The labelled Canjar order can be used at free stages. -/
theorem Input.centredChoice (h : Input M₀ M d A) : CentredChoice M (addsCanjar M d A) := by
  have hO := aleph1In_mem (M := M.carrier)
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  constructor
  · obtain ⟨Φ, hΦ, he⟩ := exists_property.{u}
    have hω := omega_mem (M := M.carrier)
    have hB := prod_mem hO (prod_mem hω hω)
    exact ⟨params _ A d.Z d.F, pair_mem hω (pair_mem (singleton_mem (empty_mem _))
      (pair_mem hB (pair_mem h.mem (pair_mem h.data.Z h.data.F)))), Φ, hΦ, fun T _ hs R ↦
        he T R _ _ _ _ _ (hs hB) (hs h.mem) (hs h.data.Z) (hs h.data.F)⟩
  intro N _ hMN h1 hch
  by_cases hu : LabelledUnbounded N (aleph1In M.carrier) A d.Z d.F
  · obtain ⟨R, hR, hRs, hl⟩ := exists_labelledStage (h.sub.trans hMN) hch
      (hMN h.mem) (h1.symm ▸ h.inc) h.down h.mono
      (by rw [h1, ← h.labels, ← h.finite]; exact hu)
    have hc := hl.stage.isCentredOrder hR hRs
    rw [h1] at hc hl
    rw [← h.labels, ← h.finite] at hl
    exact ⟨R, hR, hc, fun _ ↦ hl⟩
  · have hc := isCentredOrder_prod (hMN hO) h0
    exact ⟨_, prod_mem (hMN hO) (hMN hO), hc, fun h ↦ (hu h).elim⟩

/-- The mixed finite-support iteration exists. -/
theorem CentredChoice.exists_book (h : CentredChoice M P) (hd : d.In M.carrier)
    (hw : d.W = aleph1In M.carrier) (hS : IsGroundNodes M.carrier S)
    (hGCH : GCHIn M.carrier) (hN : IsThinning M (NodeClass M S)) :
    ∃ B : Book M, TaskBook B d P ∧
      ∀ α, ∀ hα : B.Index α, HasCentred M (NodeClass M S) (B.poset hα) := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨p, hp, Φ, hΦ, hP⟩ := h.formula
  obtain ⟨Ψ, hΨ, he⟩ := exists_task_formula hw hΦ hP
  obtain ⟨Ch, hCh, hChP⟩ := exists_definable_nodes hS
  have hcp := taskParams_mem hd hp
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
              fun h' ↦ (not_nice hw hs h').elim, fun h ↦ (h hs).elim⟩
          unfold Book.rel fsEvalRel
          exact ZFSet.sep_subset
        · refine ⟨p', hp', exists_next_centred B hα hP hΨ hF₀ hcp fun K hK hpK ↦ ?_⟩
          obtain ⟨e1, hCH'⟩ := FSBook.stage_ch M B.mem B.func hCH hα hK
          have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
          have hl : B.listed (B.index_lt hα) F₀ K ∈ (M.extend _ hK).carrier :=
            fsEvalRel_mem_ext hs hF₀ (genericSet_mem_genericExtension _ hK.toIsFilter)
          obtain ⟨R, hR, hc, hk⟩ := h.centred hw hs e1 hCH' hl
            (by unfold Book.listed fsEvalRel; exact ZFSet.sep_subset) (hdec K hK hpK)
          exact ⟨R, hR, hc, (he _ hs _ _).mpr hk⟩
      exact ⟨B', h1, h2, h3⟩
  have h2' (α) (hα : α ∈ aleph2In M.carrier) : ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        Task M d P (M.extend _ hK).carrier (B.rel hα K) (B.listed (B.index_lt hα) F K) := by
    obtain ⟨F, hF, h⟩ := h2 α hα
    exact ⟨F, hF, fun K hK ↦ (he (M.extend _ hK).carrier
      (subset_genericExtension _ hK.one_mem) _ _).mp (h K hK)⟩
  refine ⟨B, ⟨fun α hα ↦ ?_, h2', fun F hF γ hγ ↦ ?_⟩, h1⟩
  · obtain ⟨F, -, h⟩ := h2' α hα
    exact (B.good_iff hα).mpr fun K hK ↦ (h K hK).ccc
  · obtain ⟨α, hα, hγα, h⟩ := h3 F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (he (M.extend _ hK).carrier
      (subset_genericExtension _ hK.one_mem) _ _).mp (h K hK)⟩

/-- The iteration with Canjar stages preserves the centred subfamilies for the nodes. -/
theorem Input.exists_book (h : Input M₀ M d A) (hS : IsGroundNodes M.carrier S)
    (hGCH : GCHIn M.carrier) (hN : IsThinning M (NodeClass M S)) :
    ∃ B : Book M, TaskBook B d (addsCanjar M d A) ∧
      ∀ α, ∀ hα : B.Index α, HasCentred M (NodeClass M S) (B.poset hα) :=
  h.centredChoice.exists_book h.data h.index hS hGCH hN

end TopologyByExample.Forcing.CanjarQSet
