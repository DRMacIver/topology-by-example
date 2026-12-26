/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Bad
public import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# Dense extensions in the elementary submodel

The upper bound for bad rows can be chosen in the first submodel.
For internal forbidden sets above this bound, transfer a successful
extension to the second model by the isomorphism.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PartitionTight PPointLimit

variable {θ K L h p q z E B : ZFSet.{u}}

/-- Pick a witness to a bounded formula from a set in an elementary submodel. -/
theorem pick_bounded (H : Model V θ K) (hb : B ∈ K) {R : ZFSet.{u} → Prop}
    (hd : BDef K (fun ρ ↦ R (ρ 0))) (he : ∃ x ∈ B, R x) :
    ∃ x ∈ K, x ∈ B ∧ R x := by
  obtain ⟨x, hx, hr⟩ := he
  obtain ⟨y, hy, hm⟩ := H.pick (sep_mem_model H hb hd) ⟨x, ZFSet.mem_sep.mpr ⟨hx, hr⟩⟩
  exact ⟨y, hy, ZFSet.mem_sep.mp hm⟩

/-- A left-hand extension respecting a forbidden set respects its image on the other side. -/
theorem avoid_image (H : IsoPair V θ K L h) (hp : p ∈ K) (hq : q ∈ K)
    (hc : IsCountableIn V q) (hz : z ∈ K) (ha : Avoid p q z) :
    Avoid (apply h p) (apply h q) (apply h z) := by
  intro x hx hxz
  obtain ⟨y, hy, rfl⟩ := (H.mem_image hq hc).mp hx
  have hk := H.model₁.countable_subset hq hc hy
  exact (H.mem_iff hk hp).mp (ha _ hy ((H.mem_iff hk hz).mpr hxz))

namespace Scheme

variable (D : Scheme V) {u α β : ZFSet.{u}}

/-- A bound on bad tests below the height of the model. -/
theorem good_below (H : Model V θ K) (hs : D.sets ∈ K) (hr : D.rules ∈ K)
    (hu : u ∈ D.U) (huk : u ∈ K) (hp : p ∈ side D.system K) (he : E ∈ K)
    (hden : D.system.poset.IsDense E) :
    ∃ α ∈ Model.height V K, ∀ β ∈ aleph1In V, α ∈ β → ∀ z ∈ D.sets,
      ZFSet.pair u (ZFSet.pair β z) ∈ D.rules → Good p E z := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  have ho := H.aleph1 hk
  have hn : ∃ x, x ∈ K := ⟨p, hk⟩
  obtain ⟨α, hα, hαo, h⟩ := pick_bounded H ho (R := fun α ↦
    ∀ β ∈ aleph1In V, α ∈ β → ∀ z ∈ D.sets, ZFSet.pair u (ZFSet.pair β z) ∈ D.rules →
      ∃ q ∈ E, (∀ x ∈ p, x ∈ q) ∧ (∀ x ∈ q, x ∈ z → x ∈ p))
    (by bdef hn) (D.tail_good hu hc (H.trans he) hden)
  exact ⟨α, ZFSet.mem_inter.mpr ⟨hα, hαo⟩, h⟩

/-- A good test in the first model gives a dense extension there, with both tests respected. -/
theorem extend_good (H : IsoPair V θ K L h) (hp : p ∈ side D.system K)
    (he : E ∈ K) (hsub : E ⊆ D.system.poset.P) (hz : z ∈ K) (hg : Good p E z) :
    ∃ q ∈ side D.system K, p ⊆ q ∧ Avoid p q z ∧
      Avoid (apply h p) (apply h q) (apply h z) ∧ q ∈ E := by
  have hk := (ZFSet.mem_inter.mp hp).1
  have hn : ∃ x, x ∈ K := ⟨p, hk⟩
  obtain ⟨q, hq, hqe, hs, ha⟩ := pick_bounded H.model₁ he
    (R := fun q ↦ (∀ x ∈ p, x ∈ q) ∧ (∀ x ∈ q, x ∈ z → x ∈ p)) (by bdef hn) hg
  have hc := (D.system.mem_conds.mp (hsub hqe)).2.2.1
  exact ⟨q, ZFSet.mem_inter.mpr ⟨hq, hsub hqe⟩, hs, ha, avoid_image H hk hq hc hz ha, hqe⟩

end Scheme

end TopologyByExample.Forcing.ENS
