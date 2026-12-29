/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Advance
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Fusion with decisions of membership

The fusion for the compact point order allows a specified decision in a basic
set in place of the usual dense set, by the choice of the elementary submodel.
Each step also keeps one promise by shrinking the good set of allowed points.

This file was written by Claude (Anthropic's AI model) and Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I : ZFSet.{u}}
  {D q p s b a δ ξ η α β U W x : ZFSet.{u}}

open PPointLimit TreePoset PointSetting

namespace Fusion

variable {K θ O z A : ZFSet.{u}}

/-- A condition in the model below the starting condition, with an ambient good set. -/
def states (S : PointSetting V R k I) (q K δ : ZFSet.{u}) :=
  ZFSet.pairSep (fun s O ↦ s ∈ K ∧ S.poset.Le s q ∧ Good V R k I δ O)
    (conds V R k I) (realsIn V)

theorem mem_states {S : PointSetting V R k I} :
    ZFSet.pair s O ∈ states S q K δ ↔ s ∈ conds V R k I ∧ O ∈ realsIn V ∧
      s ∈ K ∧ S.poset.Le s q ∧ Good V R k I δ O := pair_mem_pairSep

theorem states_mem (S : PointSetting V R k I) (hq : q ∈ V) (hK : K ∈ V) (hδ : δ ∈ V) :
    states S q K δ ∈ V := by
  have hd : Definable2 V fun p O ↦ p ∈ K ∧ S.poset.Le p q ∧ Good V R k I δ O :=
    .and (.mem' (.var 0) (.const hK)) (.and ((definable_le S.poset).app (.var 0) (.const hq))
      ((S.definable_good hδ).app (.var 1)))
  exact pairSep_mem hd S.conds_mem realsIn_mem

/-- The task is a pair of a promise code and a basic set. -/
def Step (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u})
    (R k I D K z x y : ZFSet.{u}) : Prop :=
  (CondLe k I (fst y) (fst x) ∧ snd y ⊆ snd x ∧ Adds k (fst y) (fst x) (snd x)) ∧
  (∃ v ∈ T.X, v ∈ K ∧ v ∈ snd z ∧ ZFSet.pair (fst y) v ∈ D) ∧
  ∀ u ∈ conds V R k I, ∀ f ∈ pro u, fst z = ZFSet.pair u f → CondLe k I (fst x) u →
    Kept V k I f (fst y) u (snd y)

theorem definable_step (S : PointSetting V R k I) (hX : T.X ∈ V) (hD : D ∈ V) (hK : K ∈ V) :
    Definable3 V (Step V T R k I D K) := by
  have h1 := S.conds_mem
  have h2 := S.filt_mem
  have hle := S.definable_condLe
  have hf {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ fst (ρ n) :=
    .app1 definable_fst (fun _ ↦ fst_mem) (.var n)
  have hs {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ snd (ρ n) :=
    .app1 definable_snd (fun _ ↦ snd_mem) (.var n)
  refine .and ?_ (.and ?_ (.ball' (.const h1) (.ball' (defTerm_pro (.var 0)) (.imp ?_ (.imp ?_
    (S.definable_kept' (.var 0) hf (.var 1) hs))))))
  · unfold Adds In
    zfdef [hle, definable_fst, definable_snd, definable_sup] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem | exact fun _ ↦ sup_mem
  · zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  · zfdef [definable_fst]
    exact fun _ ↦ fst_mem
  · exact hle.app hf (.var 1)

theorem exists_step (S : Prepared V R k I) (hD : IsFamily S.setting.poset T.X D)
    (hK : Model V θ K) (h0 : ∅ ∈ Model.height V K) (hh : CanMeet S.setting T D q K U)
    (hx : x ∈ states S.setting q K (Model.height V K)) :
    ∃ y ∈ states S.setting q K (Model.height V K),
      Step V T R k I D K (ZFSet.pair z U) x y := by
  obtain ⟨p, hp, O, hO, rfl, hpK, hpq, hOg⟩ := ZFSet.mem_pairSep.mp hx
  obtain ⟨r, hr, hrK, hrp, hrO, v, hv, hvK, hvU, hrv⟩ := hh p hp hpK hpq O hO hOg
  have hl := (S.setting.le_iff.mp hrp).2.2
  by_cases hf : ∃ u ∈ conds V R k I, ∃ f ∈ pro u, z = ZFSet.pair u f ∧ CondLe k I p u
  swap
  · push Not at hf
    refine ⟨_, mem_states.mpr ⟨hr, hO, hrK, hrp.trans hpq, hOg⟩, ?_⟩
    simp only [Step, fst_pair, snd_pair]
    exact ⟨⟨hl, fun _ h ↦ h, hrO⟩, ⟨v, hv, hvK, hvU, hrv⟩,
      fun u hu f hf' he hpu ↦ (hf u hu f hf' he hpu).elim⟩
  obtain ⟨u, hu, f, hf, rfl, hpu⟩ := hf
  have hg := (S.setting.condLe_trans hu hl hpu).2.2.2 f hf
  obtain ⟨-, hpa, hsK, hbK, hfK⟩ := pars_mem_model hK hr hrK
  obtain ⟨-, hs, hc⟩ := (mem_ctbl S.setting.proms_mem).mp (mem_conds hr).2.2.1
  have hgK := hK.countable_subset hfK hc hg
  obtain ⟨β, hβ, h⟩ := S.setting.exists_bound_model S.close hK hr hrK (hs hg) hgK
  obtain ⟨W, hW, hWO, hWg, α, hα, ho⟩ := S.setting.exists_shrink S.noFree hK.height_mem h0
    (mem_proms.mp (hs hg)).1 hβ h hO hOg
  -- Raise the condition so that the shrunken good set keeps the promise.
  have hh : ht r ∈ Model.height V K := ZFSet.mem_inter.mpr ⟨hbK, (mem_conds hr).2.1⟩
  set γ := ht r ∪ α
  obtain ⟨hγK, hγ⟩ := ZFSet.mem_inter.mp
    (union_mem_of_isOrdinal (isOrdinal_aleph1In.mem hK.height_mem) hh hα)
  have h1 : ht r ⊆ γ := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have h2 : α ⊆ γ := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨ht', hl'⟩ := S.setting.raise hr hγ h1
  have htK : cond V R k I (sup r) γ (pro r) ∈ K := hK.pair (hK.pair hsK (hK.pair hγK hfK)) hpa
  have htr := S.setting.le_iff.mpr ⟨ht', hr, hl'⟩
  refine ⟨_, mem_states.mpr ⟨ht', hW, htK, htr.trans (hrp.trans hpq), hWg⟩, ?_⟩
  simp only [Step, fst_pair, snd_pair, Adds, sup_mk]
  refine ⟨⟨S.setting.condLe_trans hp hl' hl, hWO, hrO⟩, ⟨v, hv, hvK, hvU, hD.down hrv htr⟩,
    fun u' _ f' _ he _ ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  simp only [Kept, sup_mk, ht_mk]
  exact ho.mono fun _ _ _ hx hy ↦ ⟨(pair_mem_restr.mp hx).1, (pair_mem_restr.mp hx).2,
    hy.mono (fun _ _ h ↦ h) fun _ _ h ↦ S.setting.at_le h2 (ZFSet.mem_inter.mp hα).2 h⟩

end Fusion

end TopologyByExample.Forcing.Tracked
