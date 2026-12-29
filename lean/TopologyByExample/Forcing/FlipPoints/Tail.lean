/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FlipPoints.Bounds
public import TopologyByExample.Forcing.CoinChains.Join
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.LimitMaster

/-!
# Uniform extension after the free coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {b o θ K p q r E Q A δ : ZFSet.{u}} {hb : b ∈ insert κ κ}
  {G H J₁ J₂ : Set ZFSet.{u}}

local notation "𝒫" => csIterPoset M S hb

/-- The common trace is a ground set since it is given by the two
lower bounds. It supplies the filter for the rest of the iteration. -/
theorem exists_filter (hk : K ∈ M.carrier) (ht : Together 𝒫 K G H)
    (hq : q ∈ (𝒫).P) (hr : r ∈ (𝒫).P)
    (hl : ∀ t ∈ K, t ∈ G → (𝒫).Le q t) (hl' : ∀ t ∈ K, t ∈ H → (𝒫).Le r t)
    (hp : p ∈ K) (hpG : p ∈ G) (hpH : p ∈ H) :
    ∃ g ∈ M.carrier, Filt S K b g ∧ p ∈ g ∧ LB S q g ∧ LB S r g := by
  let g := ZFSet.sep (fun t ↦ (𝒫).Le q t ∧ (𝒫).Le r t) K
  have hgm : g ∈ M.carrier := by
    have hlm := (𝒫).le_mem
    have hqm := trans (𝒫).P_mem hq
    have hrm := trans (𝒫).P_mem hr
    exact sep_mem_of_definable (by unfold ForcingPoset.Le; zfdef) hk
  have hg {t} (ht : t ∈ g) := ZFSet.mem_sep.mp ht
  have hd {t} (ht : t ∈ g) := (mem_stage hb).mp (hg ht).2.1.mem_right
  refine ⟨g, hgm, ⟨fun t h ↦ ⟨(hg h).1, hd h⟩, ?_, ?_⟩,
    ZFSet.mem_sep.mpr ⟨hp, hl _ hp hpG, hl' _ hp hpH⟩,
    fun _ h ↦ (le_stage hb ((mem_stage hb).mp hq).2 (hd h).2).mp (hg h).2.1,
    fun _ h ↦ (le_stage hb ((mem_stage hb).mp hr).2 (hd h).2).mp (hg h).2.2⟩
  · intro t h t' hk' hd' hle
    have he := (le_stage hb (hd h).2 hd').mpr hle
    exact ZFSet.mem_sep.mpr ⟨hk', (hg h).2.1.trans he, (hg h).2.2.trans he⟩
  intro D hD hs hd
  obtain ⟨t, htD, hk', hG, hH⟩ := ht.meets D hD (fun _ h ↦ (mem_stage hb).mpr (hs _ h))
    fun x hx ↦ by
      obtain ⟨hp, hd'⟩ := (mem_stage hb).mp hx
      obtain ⟨t, h, hx⟩ := hd x hp hd'
      exact ⟨t, h, (le_stage hb (hs _ h).2 hd').mpr hx⟩
  exact ⟨t, htD, ZFSet.mem_sep.mpr ⟨hk', hl t hk' hG, hl' t hk' hH⟩⟩

/-- The named outcomes can also be evaluated in the last model. -/
theorem Opposite.lift {B : ForcingPoset M.carrier} (hn : Names B E Q A)
    (h : Opposite E Q A δ {x | x ∈ B.P ∧ x ∈ J₁} {x | x ∈ B.P ∧ x ∈ J₂}) :
    Opposite E Q A δ J₁ J₂ := by
  have he {τ} (hn : IsName B.P τ) (J : Set ZFSet.{u}) :
      val J τ = val {x | x ∈ B.P ∧ x ∈ J} τ :=
    val_eq_of_inter_eq (Set.ext fun _ ↦ and_comm) hn
  refine ⟨?_, ?_, ?_, ?_, fun m hm a ha i hi ↦ ?_⟩
  · rw [he hn.en]
    exact h.left
  · rw [he hn.en]
    exact h.right
  · rw [he hn.an]
    exact h.yes
  · rw [he hn.an]
    exact h.no
  · rw [he hn.qn J₁, he hn.qn J₂]
    exact h.tests m hm a ha i hi

/-- Lift the common trace to the full order without losing either of
the two outcomes at the height of `K`. -/
theorem extend (h : ChainIter S o)
    (he : ∀ θ K c (hc : c ∈ κ), ExtendsAt S o θ K hc)
    (hK : Params S o θ K) (hκ : κ ∈ K) (hbK : b ∈ K)
    (hn : Names 𝒫 E Q A) (hp : p ∈ (full S).P) (hpk : p ∈ K)
    (ht : Together 𝒫 K G H) (hG : restrict p b ∈ G) (hH : restrict p b ∈ H)
    (hop : Opposite E Q A (Model.height M.carrier K) G H) :
    ∃ J₁ J₂, Together (full S) K J₁ J₂ ∧ p ∈ J₁ ∧ p ∈ J₂ ∧
      Opposite E Q A (Model.height M.carrier K) J₁ J₂ := by
  have hf := h.fusion_of_steps fun c hc θ K ↦ he θ K c hc
  have hm := hasMasters_of_step hf hb fun θ₀ θ K X n hC haK h0 ↦
    hf.step b hb θ₀ θ K X n hC haK ∅ h0 (empty_stage S) (ZFSet.empty_subset _)
  obtain ⟨q, hq, r, hr, hl, hl', hd⟩ :=
    bounds hm hn hK.model ht.left ht.right hK.model.height_mem hop
  obtain ⟨g, hg, hfg, hpg, hqg, hrg⟩ :=
    exists_filter hK.model.elem.1 ht hq hr hl hl' (hK.model.restrict_mem hpk hbK) hG hH
  obtain ⟨hq', hqd⟩ := (mem_stage hb).mp hq
  obtain ⟨hr', hrd⟩ := (mem_stage hb).mp hr
  obtain ⟨x, y, hxp, hxq, hyp, hyr, ha⟩ :=
    CoinChains.join h he hK hκ hb hbK hp hpk hg hfg hpg hq' hqd hqg hr' hrd hrg
  obtain ⟨J₁, hj, hxj⟩ := exists_generic M (full S) hxp.mem_left
  obtain ⟨J₂, hk, hyk⟩ := exists_generic M (full S) hyp.mem_left
  have hs {J} (hj : IsGeneric (full S) J) := csIter_generic_restrict S hb (ZFSet.mem_insert κ κ)
    (stage_subset S hb) hj
  refine ⟨J₁, J₂, ⟨hj, hk, ?_⟩, hj.upward hxj hp hxp, hk.upward hyk hp hyp,
    Opposite.lift hn (hd _ _ (hs hj) (hs hk) ⟨hq, hj.upward hxj hq' hxq⟩
      ⟨hr, hk.upward hyk hr' hyr⟩)⟩
  intro D hD hs' hv
  obtain ⟨u, hu, huK, hxu, hyu⟩ := ha D hD hs' hv
  exact ⟨u, hu, huK, hj.upward hxj (hs' hu) hxu, hk.upward hyk (hs' hu) hyu⟩

end TopologyByExample.Forcing.FlipPoints
