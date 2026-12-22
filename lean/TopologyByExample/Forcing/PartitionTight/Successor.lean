/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Extension
public import TopologyByExample.Forcing.PartitionTight.Tail
import all TopologyByExample.Forcing.LaverHitting.Successor
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.PartitionTight.ForceMix
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.PPoint.LimitOrder

/-!
# Successor stages for lines

If the iterand at a stage has the one-step preservation property for lines, then the extension
property of master conditions for lines passes to the next stage.

The argument adapts the proof for the hitting sets of the Laver model written by Codex (OpenAI's
AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable PartitionForcing
open LaverHitting (predecessor prescribed)
open LaverHitting.Successor (stage steps)

variable {M : CTM.{u}} {κ γ k p q r t e σ x T Y C Ω B X θ N : ZFSet.{u}} {S : CSIterSpec M κ}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {K : Set ZFSet.{u}} {ℓ : Line.{u}} {w w₀ : Node}

/-- A line for a submodel is a line for its generic extension at a stage of the iteration. -/
theorem IsLine.extend {β : ZFSet.{u}} {hβ : β ∈ insert κ κ} (h : IsLine M.carrier C Ω B N ℓ)
    (E : Ctx S hβ C Ω θ N) (hK : IsGeneric (P S hβ) K) (hq : IsNGenericIn M.carrier (P S hβ) N q)
    (hqK : q ∈ K) : IsLine (M.extend _ hK).carrier C Ω B (genericSubmodel (P S hβ) N K) ℓ := by
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := proper_preserves_aleph1 M _
    (csIter_isProper_of_shelahIH S hβ (csIter_shelah_extension S E.proper hβ)) hK
  have h2 : genericSubmodel (P S hβ) N K ∩ aleph1In (M.extend _ hK).carrier =
      N ∩ aleph1In M.carrier := by
    ext x
    rw [ZFSet.mem_inter, ZFSet.mem_inter, h1]
    exact ⟨fun ⟨hx, h⟩ ↦ ⟨E.ground hK hq hqK hx (E.arith.model.aleph1 E.trees) h, h⟩,
      fun ⟨hx, h⟩ ↦ ⟨E.sub hK hx, h⟩⟩
  exact ⟨h.idx, h.steep, subset_genericExtension _ hK.one_mem h.arith, h.mono, h.bound,
    fun k ↦ h2 ▸ h.marks k⟩

/-- The one-step preservation property gives good conditions of the last iterand. -/
private theorem exists_good_last (E : Ctx S hs C Ω θ N) (hB : B ∈ N) (hX : X ∈ N)
    (hℓ : IsLine M.carrier C Ω B N ℓ) (hγN : γ ∈ N)
    (hK : IsGeneric (stage S hγ) K)
    (hrow : PreservesLines (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) C Ω B X)
    (he : IsNGenericIn M.carrier (stage S hγ) N e) (heK : e ∈ K)
    (hF : Fast C Ω ℓ (reals (genericSubmodel (stage S hγ) N K))) (hY : IsTail S hγ hs T p Y)
    (hYN : Y ∈ N) (hTN : T ∈ N) (hpP : p ∈ (P S hs).P)
    (hpos : PosTable C Ω (P S hs).P (P S hs).le T p w₀)
    (ht : val K t ∈ ((csIterStageQ M S hγ).eval hK).P →
      val K t ∈ genericSubmodel (stage S hγ) N K ∧ γ ∈ dom p ∧ t = apply p γ) :
    ∃ y, GoodAt ((csIterStageQ M S hγ).eval hK) C Ω (genericSubmodel (stage S hγ) N K) ℓ
      (val K t) (val K Y) w₀ y := by
  let Q := csIterStageQ M S hγ
  have hm := E.arith.model
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have Eγ := E.stage hi hγs hγN
  obtain ⟨hb, hc, hpow⟩ := csIter_reflect_twoStep S hm.mem hm.regular hm.omega hs E.power hm.elem
    E.carrier E.order (ZFSet.mem_insert γ γ) hγN
  obtain ⟨A, haM, han, hinj, -, haN, hmem, hav⟩ :=
    twoStep_canonical_QP_name M (stage S hγ) Q hm.mem hm.regular hm.omega hm.elem hb
  obtain ⟨L, -, -, hln, hl, hlv⟩ :=
    twoStep_canonical_Qle_name M (stage S hγ) Q hm.mem hm.regular hm.omega hm.elem hc Eγ.one
      (stage S hγ).one_mem_P (stage S hγ).le_one hmem hav
  have A' := Eγ.extend hK he heK
  have hsub {x : ZFSet.{u}} (hx : x ∈ N) := Eγ.sub hK hx
  have hP : (Q.eval hK).P ∈ genericSubmodel (stage S hγ) N K :=
    (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨A, haN, han, hav K hK⟩
  have hL : (Q.eval hK).le ∈ genericSubmodel (stage S hγ) N K :=
    (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨L, hl, hln, hlv K hK⟩
  have hpowQ := twoStep_powerset_Q_mem_heredCardLtIn M (stage S hγ) Q hm.mem hm.regular hm.omega
    hpow haM han hinj hmem hK A'.model.regular (A'.model.elem.2.2.1 hP) (hav K hK)
  refine hrow.exists_good (E.proper γ hγ K hK) A' hpowQ hP hL (hsub E.trees) (hsub E.index)
    (hsub hB) (hsub hX) (hℓ.extend Eγ hK he heK) hF (fun h ↦ (ht h).1)
    ((mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨Y, hYN, hY.name, rfl⟩)
    (fun s _ ↦ hY.posTable hK E.stepSet_mem (E.trans hTN) hpP hpos s) fun r w hr h ↦ ?_
  obtain ⟨-, hd, rfl⟩ := ht h
  exact hY.le_last hK hr hd

/-- The formula for genericity over a submodel. -/
private theorem GoodF.generic {V : CTM.{u}} {Q : ForcingPoset V.carrier} {N y : ZFSet.{u}}
    (h : GoodAt Q C Ω N ℓ t T w₀ y) : IsNGenericIn V.carrier Q N y := by
  refine ⟨h.1.1, fun D hD hsub hden v hv ↦ ?_⟩
  obtain ⟨a, ha, haN, hw⟩ := h.1.2 D hD ⟨hsub, hden⟩ v hv.mem_left hv
  exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, haN⟩, hw⟩

/-- Forcing that a tree meets the line above some node is definable. -/
private theorem definable_forceMeet {V : CTM.{u}} (Q : ForcingPoset V.carrier) {D : ZFSet.{u}}
    (hO : lineRel C ℓ ∈ V.carrier) (hD : D ∈ V.carrier) :
    Definable1 V.carrier (fun u ↦ ∃ w ∈ ZFSet.omega.{u},
      ForceMeet Q.P Q.le (lineRel C ℓ) longRel ZFSet.omega D w u) := by
  have h1 := Q.P_mem
  have h2 := Q.le_mem
  have h3 : longRel ∈ V.carrier := longRel_mem
  unfold ForceMeet
  zfdef

/-- The new condition is a master condition. -/
private theorem master_insert (E : Ctx S hs C Ω θ N) (hγN : γ ∈ N) (hb : (steps S hγ).P ∈ N)
    (hk : k ∈ insert κ κ) (hkg : k ⊆ γ) (hpP : p ∈ (P S hs).P)
    (he : Master (stage S hγ) N k q (restrict p γ) e) (hσ : ZFSet.pair e σ ∈ (steps S hγ).P)
    (hgen : IsNGenericIn M.carrier (steps S hγ) N (ZFSet.pair e σ))
    (hle : ∀ K (hK : IsGeneric (stage S hγ) K), e ∈ K → γ ∈ dom p →
      val K (apply p γ) ∈ ((csIterStageQ M S hγ).eval hK).P →
        ((csIterStageQ M S hγ).eval hK).Le (val K σ) (val K (apply p γ))) :
    Master (P S hs) N k q p (insert (ZFSet.pair γ σ) e) := by
  have hm := E.arith.model
  have hi := ZFSet.mem_insert_of_mem κ hγ
  obtain ⟨-, hr, ha⟩ := csIter_succ_insert S hγ hs hσ
  refine ⟨by rw [← restrict_restrict_of_subset hkg, hr, he.1],
    csIter_succ_isNGeneric_of_twoStep S hm.mem hm.regular hm.omega hγ hs hm.elem hγN hb
      hσ hgen, fun v hv hve hvp ↦ ?_⟩
  have hvq := csIter_le_restrict S hi hs hve
  rw [hr] at hvq
  have hvk := proj_le hi hvp (lift_le hi hkg ((P S hk).le_refl _ (res_mem hk hpP))).mem_left
  have hvc := he.2.2 _ hvq.mem_left hvq (by rwa [restrict_restrict_of_subset hkg])
  refine le_of_tail hv hpP hvc ?_
  intro δ hd hn hδ _ K hK hvK
  have heq : δ = γ := (ZFSet.mem_insert_iff.mp hd).resolve_right hn
  subst δ
  obtain ⟨hdv, hlev⟩ := eval_le hve hd (mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩) hK hvK
  rw [ha] at hlev
  have hqK := hK.upward hvK hvq.mem_right hvq
  have hpK := hK.upward hvK hvc.mem_right hvc
  refine ⟨hdv, hlev.trans (hle K hK hqK hδ ?_)⟩
  let Q := csIterStageQ M S hγ
  obtain ⟨h1, h2⟩ := ((mem_csIterP S hs).mp hpP).2.2.2.2 γ hd hδ
  rw [Q.eval_P hK]
  exact (truth_mem hK (trans Q.B_mem h1) Q.Q_P_mem (Q.B_names _ h1) Q.Q_P_name).mpr
    ⟨_, hpK, h2⟩

/-- **The successor step.** -/
theorem extendsAt_succ (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    (hrow : ∀ K (hK : IsGeneric (stage S hγ) K),
      PreservesLines (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) C Ω B X)
    (ih : ExtendsAt S C Ω B X (ZFSet.mem_insert_of_mem _ hγ)) : ExtendsAt S C Ω B X hs := by
  intro θ N ℓ k q p T w₀ hk E hB hX hℓ hkb hkN hq hF hp hpP hT hpos
  have hm := E.arith.model
  have hi := ZFSet.mem_insert_of_mem κ hγ
  by_cases hks : k = insert γ γ
  · subst k
    refine ⟨q, ⟨res_self hq.1, hq, fun v _ _ hv ↦ ?_⟩, fun G hG hqG ↦ ⟨hF G hG hqG, fun _ h ↦ h⟩⟩
    rwa [res_self hpP] at hv
  have hkg : k ⊆ γ := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp (hkb hx) with rfl | hxg
    · refine (hks ?_).elim
      ext z
      refine ⟨fun hz ↦ hkb hz, fun hz ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hx
      · exact (csIter_isOrdinal S hk).isTransitive _ hx hz'
    · exact hxg
  have hsN := csIter_reflect_ord S hm.mem hm.regular hm.omega hm.elem hs E.carrier
  have hγN := predecessor hm hsN
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have Eγ := E.stage hi hγs hγN
  have hO : lineRel C ℓ ∈ M.carrier := lineRel_mem hℓ.arith
  obtain ⟨hb, -, hpow⟩ := csIter_reflect_twoStep S hm.mem hm.regular hm.omega hs E.power hm.elem
    E.carrier E.order (ZFSet.mem_insert γ γ) hγN
  obtain ⟨e, he, hFe, hmeet⟩ := exists_label_master (hk := hk) ih E hB hX hℓ hkg hγs hkN hγN hq hF
    hp hpP hT hpos
  obtain ⟨Y, hYN, hY⟩ := exists_tail E hγN hb hT hp
  let Q := csIterStageQ M S hγ
  -- The name for the last value of `p`, if there is one.
  obtain ⟨t, ht, htn, htp, htQ⟩ : ∃ t ∈ M.carrier, IsName (stage S hγ).P t ∧
      (γ ∈ dom p → t = apply p γ) ∧ ∀ K (hK : IsGeneric (stage S hγ) K), val K t ∈ (Q.eval hK).P →
        val K t ∈ genericSubmodel (stage S hγ) N K ∧ γ ∈ dom p ∧ t = apply p γ := by
    by_cases hd : γ ∈ dom p
    · obtain ⟨t, ht, htn, hte⟩ := prescribed S hγ hs hm hγN hp hpP
      exact ⟨t, E.trans ht, htn, hte, fun K hK _ ↦
        ⟨(mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨t, ht, htn, rfl⟩, hd, hte hd⟩⟩
    · refine ⟨Q.qP, Q.Q_P_mem, Q.Q_P_name, fun h ↦ (hd h).elim, fun K hK h ↦ ?_⟩
      rw [Q.eval_P hK] at h
      exact (ZFSet.mem_irrefl _ h).elim
  obtain ⟨σ, hσB, hσf, hgood⟩ := exists_good_name Q hm.elem.1 E.stepSet_mem (E.trans E.index) hO
    ht htn (E.trans hYN) hY.name he.2.1.1 fun K hK heK ↦
      exists_good_last E hB hX hℓ hγN hK (hrow K hK) he.2.1 heK
        (E.fast hi hγs hγN hO he.2.1 hFe hK heK) hY hYN hT hpP hpos (htQ K hK)
  have hσ : ZFSet.pair e σ ∈ (steps S hγ).P := mem_twoStepP.mpr ⟨he.2.1.1, hσB, hσf⟩
  have hgen := twoStep_isNGeneric_of_forced M (stage S hγ) Q hm.mem hm.regular hm.omega hpow
    hm.elem Eγ.carrier Eγ.order hσ he.2.1 fun K hK heK ↦ (hgood K hK heK).generic
  have hmaster := master_insert E hγN hb hk hkg hpP he hσ hgen fun K hK heK hd h ↦ by
    have h1 := (hgood K hK heK).2.1
    rw [htp hd] at h1
    exact h1 h
  obtain ⟨hr, hre, hra⟩ := csIter_succ_insert S hγ hs hσ
  have hrd : γ ∈ dom (insert (ZFSet.pair γ σ) e) := mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩
  set r := insert (ZFSet.pair γ σ) e with hrdef
  have hFr : FastP S hs (lineRel C ℓ) (tabs S hs C Ω N) (insert γ γ) r := by
    refine (fastP_iff (hk := hs) (fun _ h ↦ h) hr).mpr fun U hU v hv ↦ ?_
    obtain ⟨hUN, hU⟩ := ZFSet.mem_sep.mp hU
    obtain ⟨G, hG, hvG⟩ := exists_generic M (P S hs) hv.mem_left
    let s : CSIterSucc.Stage.{u} := ⟨M, κ, S, γ, hγ, hs, G, hG⟩
    have hrG : r ∈ s.J := hG.upward hvG hr hv
    have heK : e ∈ s.K := hre ▸ s.restrict_mem hrG
    have hσH : val s.K σ ∈ s.H := hra ▸ s.coord_mem hrG hrd
    obtain ⟨Z, hZN, hZ⟩ := exists_tail (hγ := hγ) E hγN hb hUN E.one
    have hg := hgood s.K s.hK heK
    have hZK : val s.K Z ∈ genericSubmodel (stage S hγ) N s.K :=
      (mem_genericSubmodel_iff _ s.hK.one_mem).mpr ⟨Z, hZN, hZ.name, rfl⟩
    have hO' : lineRel C ℓ ∈ (M.extend _ s.hK).carrier :=
      subset_genericExtension _ s.hK.one_mem hO
    have hZV : val s.K Z ∈ (M.extend _ s.hK).carrier := ⟨Z, E.trans hZN, hZ.name, rfl⟩
    obtain ⟨u, hu, ⟨w, hw, h1⟩, -⟩ := s.hH.meets_definable_denseBelow hσH
      (definable_forceMeet (Q.eval s.hK) hO' hZV) fun v hv hle ↦ by
        obtain ⟨u, h1, h2, h3⟩ := hg.2.2.1 _ hZK
          (fullF_iff.mpr (hZ.fullTable s.hK E.stepSet_mem (E.trans hUN) rfl hU)) v hv hle
        exact ⟨u, h1, h2, h3⟩
    obtain ⟨w, rfl⟩ := exists_node.mp ⟨w, hw, rfl⟩
    have h2 := h1.meets hO' hZV s.hH hu
    rw [genTree_tail s hZ hU.table] at h2
    obtain ⟨u, -, huv, h3⟩ := exists_meetP (hk := hs) (fun _ h ↦ h) hO (E.trans hUN)
      (P S hs).one_mem_P hG h2 hvG
    exact ⟨u, huv, w, h3⟩
  refine ⟨r, hmaster, fun G hG hrG ↦ ⟨E.fast hs (fun _ h ↦ h) hsN hO hmaster.2.1 hFr hG hrG,
    fun hpG hmt ↦ ?_⟩⟩
  let s : CSIterSucc.Stage.{u} := ⟨M, κ, S, γ, hγ, hs, G, hG⟩
  have hrG' : r ∈ s.J := hrG
  have heK : e ∈ s.K := hre ▸ s.restrict_mem hrG'
  have hσH : val s.K σ ∈ s.H := hra ▸ s.coord_mem hrG' hrd
  have hks := hkg.trans hγs
  have hTM := E.trans hT
  -- The tree meets the line at the stage `γ`.
  have hKk := csIter_generic_restrict S hk hs hks hG
  have hpk : restrict p k ∈ {x | x ∈ (P S hk).P ∧ x ∈ G} := by
    have h := csIter_le_restrict_self S hk hs hks hpP
    exact ⟨res_mem hk hpP, hG.upward hpG h.mem_right h⟩
  rw [← quot_restrict hk] at hmt
  obtain ⟨a, ha, hap, h1⟩ := exists_meetP hks hO hTM hpP hKk hmt hpk
  have haγ := lift_le hi hkg ((P S hk).le_refl a ha.1)
  obtain ⟨v, hv, hve, hva⟩ := s.hK.directed heK (⟨haγ.mem_left, ha.2⟩ : a ∈ s.K)
  have hvk := proj_le hk hva ha.1
  have h2 := hmeet v hve (hvk.trans hap) (h1.mono (lift_le hs hks hvk))
  have h3 := h2.meets hγs hO hTM hpP s.hK hv
  have hO' : lineRel C ℓ ∈ (M.extend _ s.hK).carrier := subset_genericExtension _ s.hK.one_mem hO
  have hYV : val s.K Y ∈ (M.extend _ s.hK).carrier := ⟨Y, E.trans hYN, hY.name, rfl⟩
  have h4 := (hgood s.K s.hK heK).2.2.2 (forall_node.mpr fun x ↦ by
    obtain ⟨w, hw, h5, h6, h7⟩ := h3 x.length
    obtain ⟨y, hy, h8⟩ := hY.of_treeAt s.hK hpos hw
    exact ⟨y, hy, _, nd_mem_omega w, h8, mem_nodeRel.mpr ⟨h5, h7⟩, mem_nodeRel.mpr h6⟩)
  have h5 := h4.meets hO' hYV s.hH hσH
  rwa [genTree_tail s hY hpos] at h5

end TopologyByExample.Forcing.PartitionTight
