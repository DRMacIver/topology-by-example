/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Coordinate
public import TopologyByExample.Forcing.MarkedTree.Limit
import TopologyByExample.Forcing.TestSystems.Quotient
import TopologyByExample.Forcing.LaverHitting.Successor

/-!
# Paired masters at a successor

Transport a table to the last coordinate using the name for the active values.
The master for that coordinate reflects an entry, which can be read back in the
joint generic filter.

The successor argument adapts the paired master theorem written by Claude
(Anthropic's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit PPointLimit.Setup RandomGuess ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {θ N N' h i j δ A q q' k l β w B p v s γ : ZFSet.{u}}
  {hk : k ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hl : l ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}

open PartitionTight

variable {hγ : γ ∈ aleph2In M.carrier}
  {hs : insert γ γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)} {T r : ZFSet.{u}}

private theorem keeps_succ (C : Context S θ N N' h i j δ A)
    (hγ : γ ∈ aleph2In M.carrier) (hγN : γ ∈ N) (hsN : insert γ γ ∈ N)
    (h2 : twoStepP M (P S (ZFSet.mem_insert_of_mem _ hγ)) (csIterStageQ M S hγ) ∈ N)
    (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r)
    (hg : IsNGenericIn M.carrier (P S (ZFSet.mem_insert_of_mem _ hγ)) N (restrict r γ))
    (hQ : ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hγ)) K),
      ((csIterStageQ M S hγ).eval hK).P ∈ genericSubmodel (P S (ZFSet.mem_insert_of_mem _ hγ)) N K)
    (hkeep : ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hγ)) K), restrict r γ ∈ K →
      Keeps ((csIterStageQ M S hγ).eval hK)
        (genericSubmodel (P S (ZFSet.mem_insert_of_mem _ hγ)) N K) δ A (val K (apply r γ))) :
    Keeps (P S hs) N δ A r := by
  have hγ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
  let P₀ := P S hγ'
  have hm := C.model
  have h0 : P₀.one ∈ N := elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hγN⟩
  obtain ⟨hpN, hlN, hpow⟩ := C.stage₁ hγ' hγN
  obtain ⟨hsp, hsl, -⟩ := C.stage₁ hs hsN
  obtain ⟨Y, hY, hlast⟩ := exists_last (S := S) (hγ := hγ) (hs := hs) hm hγN h2 hsp h0
  intro D hD p hp hpD v hv hvr hvp
  obtain ⟨K, hK, hvK⟩ := exists_generic M P₀ (res_mem hγ' hv)
  have hrK := hK.upward hvK (res_mem hγ' hr) (csIter_le_restrict S hγ' hs hvr)
  obtain ⟨hdv, hvo⟩ := eval_le hvr (ZFSet.mem_insert _ _) hd hK hvK
  let Q := (csIterStageQ M S hγ).eval hK
  let N₁ := genericSubmodel P₀ N K
  have hsub : M.carrier ⊆ (M.extend P₀ hK).carrier := subset_genericExtension P₀ hK.one_mem
  have hN : Model (M.extend P₀ hK).carrier θ N₁ :=
    ⟨hsub hm.mem, isRegularCardinalIn_of_mem_heredCardLtIn M P₀ hm.mem hm.regular hm.omega
      (hm.elem.2.2.1 hpN) hK,
      (master_preserves hm hpow ⟨hpN, hlN⟩ C.card hg hK hrK).symm ▸ hm.large,
      elemSubmodel_generic_extension M P₀ hm.mem hm.regular hm.omega hpow hm.elem hpN hlN
        hg hK hrK⟩
  have up {x} (hx : x ∈ N) : x ∈ N₁ := sub_extend hm h0 hK.one_mem hK hx
  have hval : val K Y ∈ N₁ :=
    (mem_genericSubmodel_iff P₀ hK.one_mem).mpr ⟨Y, hY, hlast.name, rfl⟩
  have hn : ∃ a, a ∈ N₁ := ⟨_, hval⟩
  have hP : (P S hs).P ∈ N₁ := up hsp
  have hL : (P S hs).le ∈ N₁ := up hsl
  have hD' := up hD
  have hκ := up C.card
  have hQ' := hQ K hK
  let E := ZFSet.sep (fun z ↦ ∃ y ∈ Q.P, ∃ x ∈ aleph1In M.carrier, z = ZFSet.pair y x ∧
    ∃ u ∈ (P S hs).P, ZFSet.pair y u ∈ val K Y ∧
      ∃ d ∈ (P S hs).P, ZFSet.pair u d ∈ (P S hs).le ∧ ZFSet.pair d x ∈ D)
    (ZFSet.prod Q.P (aleph1In M.carrier))
  have he : E ∈ N₁ := sep_mem_model hN (Model.prod_mem hN hQ' hκ) (by bdef hn)
  obtain ⟨H, hH, hvH⟩ := exists_generic (M.extend P₀ hK) Q hvo.mem_left
  have hg' := join_isGeneric hK hH hlast (hm.trans hY)
  have hpair : ZFSet.pair (val K (apply v γ)) δ ∈ E :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hvo.mem_left, C.height⟩, _, hvo.mem_left, _,
      C.height, rfl, v, hv, (hlast.mem_iff hK).mpr ⟨hv, hdv, hvK, rfl⟩, p, hp, hvp, hpD⟩
  obtain ⟨a, ha, y, hy, hye⟩ := (hkeep K hK hrK).meets hN (hsub C.mem)
    hH (hH.upward hvH hvo.mem_right hvo) he hvH hpair
  obtain ⟨-, y', -, x, -, heq, u, hu, hyu, d, hd, hud, hda⟩ := ZFSet.mem_sep.mp hye
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨-, -, huK, he'⟩ := (hlast.mem_iff hK).mp hyu
  have hvG : v ∈ join S hs K H := ⟨hv, hvK, fun _ ↦ hvH⟩
  have huG : u ∈ join S hs K H := ⟨hu, huK, fun _ ↦ he'.symm ▸ hy⟩
  obtain ⟨z, hz, hzv, hzu⟩ := hg'.directed hvG huG
  exact ⟨a, ha, d, hd, hda, z, hg'.subset hz, hzv, hzu.trans hud⟩

private theorem restrict_eq_or_sub {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α)
    (h : α ⊆ insert γ γ) : α = insert γ γ ∨ α ⊆ γ := by
  by_cases hg : γ ∈ α
  · left
    ext z
    refine ⟨fun hz ↦ h hz, fun hz ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact hg
    · exact hα.isTransitive _ hg hz
  exact .inr fun z hz ↦ (ZFSet.mem_insert_iff.mp (h hz)).resolve_left (fun e ↦ hg (e ▸ hz))

/-- The extension step for a stable iterand. -/
theorem extends_succ (C : Context S θ N N' h i j δ (ancestors T δ))
    (hheight : N ∩ aleph1In M.carrier = δ) (hT : T ∈ N)
    (hγ : γ ∈ aleph2In M.carrier) (hγi : γ ∈ i) (hγN : γ ∈ N) (hsN : insert γ γ ∈ N)
    (hQ : ∀ G (hG : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hγ)) G),
      aleph1In (M.extend _ hG).carrier = aleph1In M.carrier →
      Stable T ((csIterStageQ M S hγ).eval hG))
    (ih : Extends S N h i δ (ancestors T δ) (ZFSet.mem_insert_of_mem _ hγ)) :
    Extends S N h i δ (ancestors T δ) hs := by
  intro k q p hk hks hkN hq hG hpN hp
  rcases restrict_eq_or_sub (csIter_isOrdinal S hk) hks with rfl | hkg
  · refine ⟨q, ⟨res_self hq.1, hq, fun v _ _ hv ↦ ?_⟩, hG⟩
    rwa [res_self hp] at hv
  have hm := C.model
  have hγ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
  let P₀ := P S hγ'
  let Q := csIterStageQ M S hγ
  obtain ⟨hpN₀, hlN₀, -⟩ := C.stage₁ hγ' hγN
  obtain ⟨hsp, hsl, hpow⟩ := C.stage₁ hs hsN
  obtain ⟨h2p, h2l, hpow2⟩ := csIter_reflect_twoStep S hm.mem hm.regular hm.omega
    hs hpow hm.elem hsp hsl (ZFSet.mem_insert γ γ) hγN
  have hp₁ := res_mem hγ' hp
  have hpN₁ := hm.restrict_mem hpN hγN
  obtain ⟨e, he, hge⟩ := ih hk hkg hkN hq hG hpN₁ hp₁
  have heg := he.2.1
  have hem : Moves P₀ N h e := by
    have h := hge.2 γ hγ hγi hγN fun _ hx ↦ hx
    rwa [res_self heg.1] at h
  have hforce : ∀ G, IsGeneric P₀ G → e ∈ G →
      let G₀ := {p | p ∈ P₀.P ∧ p ∈ G}
      val G₀ (check (restrict p γ) p) ∈ (P S hs).P ∧
        restrict (val G₀ (check (restrict p γ) p)) γ ∈ G := by
    intro G hG _
    dsimp only
    let G₀ := {p | p ∈ P₀.P ∧ p ∈ G}
    by_cases hg : restrict p γ ∈ G₀
    · rw [val_check hg]
      exact ⟨hp, hg.2⟩
    rw [val_check_absent hg]
    have h0 : restrict ∅ γ = ∅ := by
      ext z
      simp only [mem_restrict, ZFSet.notMem_empty, false_and]
    rw [h0]
    exact ⟨(P S hs).one_mem_P, hG.one_mem⟩
  obtain ⟨τ₀, hτ₀, heτ₀, hτ₀N, hτ₀e⟩ := csIter_succ_coord_name S hm.mem hm.regular
    hm.omega hγ hs hpow hm.elem hsp hsl hγN hγ' (fun _ h ↦ h) hγN heg.1 heg
    (hm.check_mem hpN₁ hpN) (isName_check hp₁ p) hforce
  obtain ⟨hhP, hhL⟩ := C.fix_stage hγi hγN
  obtain ⟨h2p', h2l', -⟩ := csIter_reflect_twoStep S hm.mem hm.regular hm.omega
    (ZFSet.mem_insert _ _) C.pow C.iso.right C.poset₂ C.order₂ hγ (C.mem₂ hγi hγN)
  obtain ⟨τ, hτ, heτ, hτle, hτg, hQN, hτk, hτm⟩ := MarkedTree.exists_coord Q C.iso rfl
    hpow2 hpN₀ hlN₀ hhP hhL h2p h2l (C.fix _ h2p h2p') (C.fix _ h2l h2l')
    heg hem C.card C.height hheight hT hge.1 hτ₀ hτ₀N heτ₀ hQ
  have hpair : ZFSet.pair e τ ∈ twoStepP M P₀ Q := mem_twoStepP.mpr ⟨heg.1, hτ, heτ⟩
  obtain ⟨hr, hres, happ⟩ := csIter_succ_insert S hγ hs hpair
  let r := insert (ZFSet.pair γ τ) e
  have hdr : γ ∈ dom r := mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩
  have hrgen := csIter_succ_isNGeneric_of_twoStep S hm.mem hm.regular hm.omega hγ hs
    hm.elem hγN h2p hpair hτg
  have hrkeep : Keeps (P S hs) N δ (ancestors T δ) r := by
    refine keeps_succ C hγ hγN hsN h2p hr hdr (by rwa [hres]) hQN fun K hK hrK ↦ ?_
    rw [hres] at hrK
    rw [happ]
    exact hτk K hK hrK
  have hclean : MovesUpTo S N h i γ r := by
    intro b hb hbi hbN hbg
    rw [← restrict_restrict_of_subset hbg, hres]
    exact hge.2 b hb hbi hbN hbg
  refine ⟨r, ⟨by rw [← restrict_restrict_of_subset hkg, hres, he.1], hrgen, ?_⟩, hrkeep, ?_⟩
  · intro v hv hvr hvp
    have hve := csIter_le_restrict S hγ' hs hvr
    rw [hres] at hve
    have hvp' : P₀.Le (restrict v γ) (restrict p γ) := by
      apply he.2.2 _ hve.mem_left hve
      rw [restrict_restrict_of_subset hkg]
      exact proj_le hγ' hvp (csIterP_mono S (csIter_mem_M S hk) (csIter_mem_M S hγ')
        hkg (res_mem hk hp))
    refine le_of_tail hv hp hvp' ?_
    intro b hb hbn hbp
    have hbγ := (ZFSet.mem_insert_iff.mp hb).resolve_right hbn
    subst b
    intro _ K hK hvK
    obtain ⟨hdv, hle⟩ := eval_le hvr hb hdr hK hvK
    have heK := hK.upward hvK heg.1 hve
    have hpK : restrict p γ ∈ {x | x ∈ P₀.P ∧ x ∈ K} :=
      ⟨hp₁, hK.upward hvK hp₁ hvp'⟩
    have hτeq := hτ₀e K hK heK
    dsimp only at hτeq
    rw [val_check hpK] at hτeq
    refine ⟨hdv, hle.trans ?_⟩
    rw [happ, ← hτeq hbp]
    change ZFSet.pair _ _ ∈ (Q.eval hK).le
    rw [Q.eval_le hK, ← val_opairName hK.one_mem]
    exact (truth_mem hK (opairName_mem P₀.one_mem (trans Q.B_mem hτ) (trans Q.B_mem hτ₀))
      Q.Q_le_mem (isName_opairName P₀.one_mem_P (Q.B_names _ hτ) (Q.B_names _ hτ₀))
      Q.Q_le_name).mpr ⟨e, heK, hτle⟩
  intro b hb hbi hbN hbs
  rcases restrict_eq_or_sub (S.κ_ord.mem hb) hbs with rfl | hbg
  · rw [res_self hr]
    apply C.moves_of_coord hbi hbN hr
    intro ε hε hεγ hεN
    rcases ZFSet.mem_insert_iff.mp hεγ with rfl | hεγ
    · refine .inr ⟨hdr, fun K hK hrK σ hσ hn hσP v hv hvσ ↦ ?_⟩
      rw [hres] at hrK
      rw [happ] at hv
      exact hτm K hK hrK σ hσ hn hσP v hv hvσ
    · refine .inl fun b hb hbi hbN hbe ↦ hclean b hb hbi hbN fun x hx ↦ ?_
      rcases ZFSet.mem_insert_iff.mp (hbe hx) with rfl | hx
      · exact hεγ
      · exact (S.κ_ord.mem hγ).isTransitive _ hεγ hx
  exact hclean b hb hbi hbN hbg

end TopologyByExample.Forcing.MarkedTree
