/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.TowerQSet.Poset
public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Iteration
public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Step
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# The first-order property of a growth stage

Specialize the relation bookkeeping of HechlerQSet.Book to Dow's growth forcing.
The fourth argument of the environment is the set of finite sequences.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid

private def Raw (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ F ∈ T, (∀ φ ∈ T, φ ∈ F ↔
    (∀ z ∈ φ, ∃ t ∈ ρ 3, ∃ k ∈ w, z = ZFSet.pair t k) ∧ Sparse (ρ 3) w (ρ 2) (ρ 1) φ) ∧
    ∃ e ∈ T, CopyRaw F (ρ 0) (ρ 2) e (ρ 3) w

/-- The property of the stage is expressible before the iteration is built. -/
theorem property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (R B O : ZFSet.{u}), B ∈ N → O ∈ N →
      (Φ N (env4 R B O natSeqs) ↔ Uses N R O B) := by
  refine ⟨Raw, ?_, ?_⟩
  · have h := ((PureDelta0.mem.{u} 0 1).iff ((PureDelta0.ball 0 (PureDelta0.bex 7
      (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))).and
        (delta_sparse 6 2 5 4 0))).toPureFormula.all
    exact PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
      (PureFormula.ex (h.and (delta0_copyRaw 1 3 5 0 6 2).toPureFormula.ex)))
  intro N _ R B O hB hO
  have hF {φ : ZFSet.{u}} (hφ : φ ∈ N) : φ ∈ blocks N O B ↔
      (∀ z ∈ φ, ∃ t ∈ natSeqs.{u}, ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair t k) ∧
      Sparse natSeqs ZFSet.omega O B φ := by
    refine ZFSet.mem_sep.trans (and_congr_left fun _ ↦ ?_)
    rw [mem_powersetIn (prod_mem natSeqs_mem omega_mem), and_iff_right hφ]
    exact forall₂_congr fun z _ ↦ ZFSet.mem_prod
  have hm := blocks_mem hO hB
  constructor
  · rintro ⟨_, -, rfl, F, hf, h, e, he, hc⟩
    obtain rfl : F = blocks N O B := ZFSet.ext fun φ ↦
      ⟨fun hp ↦ (hF (trans hf hp)).mpr ((h _ (trans hf hp)).mp hp),
        fun hp ↦ (h _ (trans hm hp)).mpr ((hF (trans hm hp)).mp hp)⟩
    exact ⟨hB, e, he, copyRaw_iff.mp hc⟩
  · rintro ⟨-, e, he, hc⟩
    exact ⟨_, omega_mem, rfl, _, hm, fun _ h ↦ hF h, e, he, copyRaw_iff.mpr hc⟩

variable {M : CTM.{u}} {b : Book M} {β : ZFSet.{u}}

/-- Every proper stage still satisfies CH, so the growth poset fits on ω₁. -/
theorem exists_uses (hch : CHIn M.carrier) (hβ : β ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (b.poset (b.index_lt hβ)) K)
    {B : ZFSet.{u}} (hB : B ∈ (M.extend _ hK).carrier) :
    ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      Uses (M.extend _ hK).carrier R (aleph1In M.carrier) B := by
  rw [← ccc_aleph1In_eq M _ (fsIter_hasCCC M b.mem b.func β (b.index_lt hβ)) hK]
  obtain ⟨R, hr, hs, he⟩ := Tower.exists_isCopy (b.chIn_stage hch hβ hK)
    (blocks_mem aleph1In_mem hB) ZFSet.sep_subset empty_blocks
  exact ⟨R, hr, hs, hB, he⟩

/-- The stage posets are σ-centred, hence ccc. -/
theorem good (hβ : β ∈ aleph2In M.carrier)
    (h : ∀ K, ∀ hK : IsGeneric (b.poset (b.index_lt hβ)) K,
      ∃ B, Uses (M.extend _ hK).carrier (b.rel hβ K) (aleph1In M.carrier) B) :
    b.Good β := by
  have hi := b.index_lt hβ
  have hF := Book.name_mem (B := b) hβ
  have hpre : FSIsPreorder M.carrier β (fsIterLe M.carrier b.f β) (apply b.f β) := by
    refine (fsIter_isPreorder_iff M b.mem b.func hi hF).mpr fun K hK ↦ ?_
    obtain ⟨_, _, e, _, hc⟩ := h K hK
    refine ⟨fun ξ hξ ↦ hc.refl hξ, fun ξ hξ ↦ hc.le_zero hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc.trans hξ hη (mem_fsEvalRel.mp h2).2.1 h1 h2
  refine ⟨hpre, (fsIter_isCCC_iff M b.mem b.func hi hF hpre
    (fsIter_hasCCC M b.mem b.func β hi)).mpr fun K hK ↦ ?_⟩
  obtain ⟨_, hB, e, he, hc⟩ := h K hK
  have ho := subset_genericExtension _ hK.one_mem (aleph1In_mem (M := M.carrier))
  exact isSigmaCentredIn_implies_hasCCC _ (hc.isSigmaCentredIn_of_union
    (blocks_mem ho hB) empty_blocks (fun _ h _ h' ↦ union_blocks h h') rfl rfl he)

end TopologyByExample.Forcing.Dow
