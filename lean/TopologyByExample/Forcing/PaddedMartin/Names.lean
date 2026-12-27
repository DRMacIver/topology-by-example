/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.LongMixedTower.WideStages
public import TopologyByExample.Forcing.PaddedMartin.Power
import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
import TopologyByExample.Forcing.Definability.Choice

/-!
# Names of small relations in a wide iteration

Only the values at pairs of countable ordinals are needed to name relations on ω₁.
This is a variant of the argument in `LongMixedTower.WideNames`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PaddedMartin

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {I : FSFrame N}

/-- Relation names with empty values outside the square of ω₁. -/
@[expose] noncomputable def proposals (I : FSFrame N) : ZFSet.{u} :=
  ZFSet.sep (fun F ↦ ∀ z ∈ ZFSet.prod I.W I.W,
    z ∉ ZFSet.prod (aleph1In N) (aleph1In N) → ZFSet.pair z ∅ ∈ F) I.names

theorem proposals_mem : proposals I ∈ N := by
  have h₁ := aleph1In_mem (M := N)
  have h₁₁ := prod_mem h₁ h₁
  have hWW := prod_mem I.W_mem I.W_mem
  have h0 := empty_mem N
  exact sep_mem_of_definable (by zfdef) I.names_mem

theorem empty_proposal : ZFSet.prod (ZFSet.prod I.W I.W) {∅} ∈ proposals I :=
  ZFSet.mem_sep.mpr ⟨I.empty_nice, fun _ hz _ ↦
    ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩⟩

private theorem square_subset (h : aleph1In N ⊆ I.W) :
    ZFSet.prod (aleph1In N) (aleph1In N) ⊆ ZFSet.prod I.W I.W := by
  intro z hz
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨h ha, h hb⟩

/-- There are at most ℵ₃ proposals. -/
theorem proposals_le (h : aleph1In N ⊆ I.W) (hw : HasInjectionIn N I.W (aleph3In N))
    (hi : HasInjectionIn N I.L (aleph3In N))
    (hp : HasInjectionIn N (powersetIn N (aleph2In N)) (aleph3In N)) :
    HasInjectionIn N (proposals I) (aleph3In N) := by
  have h₁ := aleph1In_mem (M := N)
  have h₂ := aleph2In_mem (M := N)
  have h₃ := aleph3In_mem (M := N)
  have hD := I.conds_mem I.L_mem
  have hC := cntSubsetsIn_mem hD
  have h₁₁ := prod_mem h₁ h₁
  have hWW := prod_mem I.W_mem I.W_mem
  have h₁₂ := hasInjectionIn_of_subset h₁
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
  have hsmall : HasInjectionIn N (smallSubsetsIn N (I.conds I.L)) (aleph3In N) :=
    hasInjectionIn_smallSubsetsIn h₃ isCardinalIn_aleph3In (omega_subset_alephNatIn 3)
      (sequences hp h₁ h₁₂) hD (conds_le hw hi (ZFSet.mem_insert _ _))
  have hc : HasInjectionIn N (cntSubsetsIn N (I.conds I.L)) (aleph3In N) := by
    refine hasInjectionIn_trans hC (smallSubsetsIn_mem hD) h₃
      (hasInjectionIn_of_subset hC ?_) hsmall
    intro A hA
    obtain ⟨hA, hs, ha⟩ := (mem_cntSubsetsIn hD).mp hA
    exact (mem_smallSubsetsIn hD).mpr ⟨hA, hs, hasInjectionIn_trans hA omega_mem h₁ ha
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)⟩
  have hY := funsIn_mem h₁₁ hC
  have hYi := hasInjectionIn_trans hY (funsIn_mem h₁₁ h₃) h₃
    (hasInjectionIn_funsIn_of_codomain h₁₁ hC h₃ hc)
    (sequences hp h₁₁ (hasInjectionIn_trans h₁₁ h₁ h₂
      (hasInjectionIn_card_prod_self h₁ isCardinalIn_aleph1In omega_subset_aleph1In) h₁₂))
  have hN {F : ZFSet.{u}} (hF : F ∈ proposals I) :=
    (mem_funsIn hWW hC).mp (ZFSet.mem_sep.mp hF).1
  refine hasInjectionIn_trans proposals_mem hY h₃
    (hasInjectionIn_of_selector proposals_mem hY
      (P := fun F K ↦ ∀ z ∈ K, z ∈ F) (by zfdef) ?_ ?_) hYi
  · intro F hF
    obtain ⟨hFM, hFf⟩ := hN hF
    refine ⟨F ∩ ZFSet.prod (ZFSet.prod (aleph1In N) (aleph1In N))
      (cntSubsetsIn N (I.conds I.L)), (mem_funsIn h₁₁ hC).mpr
        ⟨inter_mem hFM (prod_mem h₁₁ hC), fun z hz ↦ (ZFSet.mem_inter.mp hz).2, fun x hx ↦ ?_⟩,
      fun z hz ↦ (ZFSet.mem_inter.mp hz).1⟩
    obtain ⟨A, hA, hu⟩ := hFf.2 x (square_subset h hx)
    exact ⟨A, ZFSet.mem_inter.mpr ⟨hA, ZFSet.pair_mem_prod.mpr
      ⟨hx, (ZFSet.pair_mem_prod.mp (hFf.1 hA)).2⟩⟩, fun B hB ↦ hu B (ZFSet.mem_inter.mp hB).1⟩
  intro F hF F' hF' K hK hs hs'
  obtain ⟨-, hKf⟩ := (mem_funsIn h₁₁ hC).mp hK
  have sub {F F' : ZFSet.{u}} (hF : F ∈ proposals I) (hF' : F' ∈ proposals I)
      (hs : K ⊆ F) (hs' : K ⊆ F') : F ⊆ F' := by
    intro z hz
    obtain ⟨x, hx, A, -, rfl⟩ := ZFSet.mem_prod.mp ((hN hF).2.1 hz)
    have hf := isFunction_of_isFunc (hN hF).2
    by_cases hx1 : x ∈ ZFSet.prod (aleph1In N) (aleph1In N)
    · obtain ⟨B, hb, -⟩ := hKf.2 _ hx1
      rw [hf.2 _ _ _ hz (hs hb)]
      exact hs' hb
    · rw [hf.2 _ _ _ hz ((ZFSet.mem_sep.mp hF).2 x hx hx1)]
      exact (ZFSet.mem_sep.mp hF').2 x hx hx1
  exact ZFSet.ext fun _ ↦ ⟨fun h ↦ sub hF hF' hs hs' h, fun h ↦ sub hF' hF hs' hs h⟩

variable {M : CTM.{u}} {J : FSFrame M.carrier} {book raw : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc J.L J.names book} {G : Set ZFSet.{u}}

/-- Every relation on ω₁ in the extension is proposed arbitrarily late. -/
theorem propose (h : aleph1In M.carrier ⊆ J.W)
    (hlim : IsLimitOrdinal J.L)
    (hbound : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K (aleph1In M.carrier) →
      K ⊆ J.L → ∃ γ ∈ J.L, K ⊆ γ)
    (hc : HasCCC M.carrier (J.poset book hb hbf J.L (ZFSet.mem_insert _ _)))
    (hccc : ∀ β, ∀ hβ : β ∈ J.L, HasCCC M.carrier (J.before hb hbf hβ))
    (hhit : ∀ F ∈ proposals J, ∀ β ∈ J.L, ∃ α ∈ J.L, β ∈ α ∧ apply raw α = F)
    (hG : IsGeneric (J.poset book hb hbf J.L (ZFSet.mem_insert _ _)) G)
    (S : ZFSet.{u}) (hS : S ∈ (M.extend _ hG).carrier)
    (hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (γ : ZFSet.{u}) (hγ : γ ∈ J.L) :
    ∃ α, ∃ hα : α ∈ J.L, γ ∈ α ∧ J.eval (apply raw α) (genericSet (J.before hb hbf hα)
      (J.res G α)) = S := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h11 := prod_mem h1 h1
  have hWW := prod_mem J.W_mem J.W_mem
  have hD := J.conds_mem J.L_mem
  have hC := cntSubsetsIn_mem hD
  have h0 := empty_mem M.carrier
  obtain ⟨β, hβ, _, hSβ⟩ := J.no_new_limit (hb := hb) (hbf := hbf) (ZFSet.mem_insert _ _) hc
    hlim.2.1 hlim.2.2 h1 omega_subset_aleph1In hbound hG h11
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In) hS hSs
  have hK := J.isGeneric_stage hb hbf hβ hG
  obtain ⟨F, hF, hFc, hFe⟩ := J.exists_name_of_subset hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (hccc β hβ) hK hSβ (hSs.trans (square_subset h))
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hWW hC).mp hF
  let X := ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
  obtain ⟨R, hR, hRf, hRs⟩ := exists_selector_of_definable (P := fun x A ↦
    (x ∈ X → ZFSet.pair x A ∈ F) ∧ (x ∉ X → A = ∅)) hWW hC (by zfdef) fun x hx ↦ by
      by_cases hx' : x ∈ X
      · obtain ⟨A, hA, -⟩ := hFf.2 _ hx
        exact ⟨A, (ZFSet.pair_mem_prod.mp (hFf.1 hA)).2, fun _ ↦ hA, fun nh ↦ (nh hx').elim⟩
      · exact ⟨∅, (mem_cntSubsetsIn hD).mpr ⟨h0, ZFSet.empty_subset _, isCountableIn_empty⟩,
          fun h ↦ (hx' h).elim, fun _ ↦ rfl⟩
  have hRp : R ∈ proposals J := by
    refine ZFSet.mem_sep.mpr ⟨(mem_funsIn hWW hC).mpr ⟨hR, hRf⟩, fun z hz hn ↦ ?_⟩
    exact (hRs z hz).2 hn ▸ pair_apply_mem (isFunction_of_isFunc hRf) (dom_eq_of_isFunc hRf ▸ hz)
  obtain ⟨δ, hδ, hmax⟩ : ∃ δ ∈ J.L, ∀ α, δ ∈ α → α ∈ J.L → β ∈ α ∧ γ ∈ α := by
    rcases (J.L_ord.mem hβ).mem_trichotomous (J.L_ord.mem hγ) with h' | rfl | h'
    · exact ⟨γ, hγ, fun _ hα ha ↦ ⟨(J.L_ord.mem ha).isTransitive.mem_trans h' hα, hα⟩⟩
    · exact ⟨β, hβ, fun _ hα _ ↦ ⟨hα, hα⟩⟩
    exact ⟨β, hβ, fun _ hα ha ↦ ⟨hα, (J.L_ord.mem ha).isTransitive.mem_trans h' hα⟩⟩
  obtain ⟨α, hα, hδα, he⟩ := hhit R hRp _ hδ
  obtain ⟨hβα, hγα⟩ := hmax α hδα hα
  refine ⟨α, hα, hγα, ?_⟩
  have hKα := J.isGeneric_stage hb hbf hα hG
  rw [he]
  ext z
  by_cases hz1 : z ∈ X
  · rw [← hFe]
    refine mem_nameValue.trans (Iff.trans ?_ mem_nameValue.symm)
    refine and_congr_right fun hz ↦ ?_
    have he := apply_eq_of_mem (isFunction_of_isFunc hFf) ((hRs z hz).1 hz1)
    rw [← he]
    refine exists_congr fun p ↦ and_congr_right fun hp ↦ ?_
    rw [mem_genericSet hKα.subset, mem_genericSet hK.subset]
    exact ⟨fun h ↦ ⟨h.1, hFc z hz hp⟩, fun h ↦ ⟨h.1,
      J.conds_mono (trans J.L_mem hβ) (trans J.L_mem hα)
        ((J.L_ord.mem hα).isTransitive _ hβα) h.2⟩⟩
  refine ⟨fun hz ↦ ?_, fun hz ↦ (hz1 (hSs hz)).elim⟩
  obtain ⟨hzW, p, hp, -⟩ := mem_nameValue.mp hz
  rw [(hRs z hzW).2 hz1] at hp
  exact (ZFSet.notMem_empty _ hp).elim

end TopologyByExample.Forcing.PaddedMartin
