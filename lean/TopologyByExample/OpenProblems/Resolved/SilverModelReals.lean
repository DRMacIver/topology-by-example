/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelFusion
import TopologyByExample.Forcing.Examples.LaverModel
import TopologyByExample.Forcing.Internal.Selector

/-!
# The generic Silver reals

Two distinct coordinates disagree at some place by density. Consequently a
product of length ℵ₃ over CH gives a continuum strictly larger than ℵ₂.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

variable {M G : Set ZFSet.{u}} [TransitiveModel M] {κ i j p n b : ZFSet.{u}}

/-- The real at a coordinate is represented by its set of ones. -/
def real (hk : κ ∈ M) (G : Set ZFSet.{u}) (i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ pair i (pair n (zfNat 1)) ∈ ZFSet.sUnion (genericSet (product hk) G))
    ZFSet.omega

/-- Assigned bits agree with the generic real. -/
theorem bit {hk : κ ∈ M} (hg : IsGeneric (product hk) G) (hp : p ∈ G)
    (hn : n ∈ ZFSet.omega) (hb : pair i (pair n b) ∈ p) :
    n ∈ real hk G i ↔ b = zfNat 1 := by
  rw [real, ZFSet.mem_sep, and_iff_right hn]
  constructor
  · intro h
    obtain ⟨q, hq, hq'⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨r, hr, h₁, h₂⟩ := hg.directed hp ((mem_genericSet hg.subset).mp hq)
    exact ((mem_conditions hk).mp (hg.subset hr)).unique
      (((product_le hk).mp h₁).2.2 hb) (((product_le hk).mp h₂).2.2 hq')
  rintro rfl
  exact ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hg.subset).mpr hp, hb⟩

/-- Each generic real belongs to the extension. -/
theorem real_mem {V : CTM.{u}} {hk : κ ∈ V.carrier} (hg : IsGeneric (product hk) G)
    (hi : i ∈ κ) : real hk G i ∈ (V.extend _ hg).carrier := by
  have hi' : i ∈ (V.extend _ hg).carrier := subset_genericExtension _ hg.one_mem (trans hk hi)
  have h1 := trans (omega_mem (M := (V.extend _ hg).carrier)) (zfNat_mem_omega 1)
  have hr : genericSet (product hk) G ∈ (V.extend _ hg).carrier :=
    genericSet_mem_genericExtension _ hg.toIsFilter
  have hs := sUnion_mem hr
  exact sep_mem_of_definable (by zfdef) omega_mem

private theorem disagree {hk : κ ∈ M} (hi : i ∈ κ) (hj : j ∈ κ) (hne : i ≠ j)
    (hp : p ∈ (product hk).P) :
    ∃ r ∈ (product hk).P, (product hk).Le r p ∧ ∃ n ∈ ZFSet.omega,
      ∃ a ∈ zfNat 2, ∃ b ∈ zfNat 2, pair i (pair n a) ∈ r ∧ pair j (pair n b) ∈ r ∧ a ≠ b := by
  have hc := (mem_conditions hk).mp hp
  obtain ⟨k, hkw, -, hf⟩ := hc.free i _ ZFSet.omega_zero
  have aux : ∃ q, (product hk).Le q p ∧ Free q i k ∧ ∃ b ∈ zfNat 2, pair j (pair k b) ∈ q := by
    by_cases hjf : Free p j k
    · have hb := zfNat_mem_iff.mpr (show 0 < 2 by decide)
      exact ⟨_, (product_le hk).mpr ⟨hc.fill hj hkw hb hjf hk, hc, fun _ h ↦
        ZFSet.mem_insert_of_mem _ h⟩, hf.insert (fun e ↦ hne (congrArg Prod.fst e)),
        _, hb, ZFSet.mem_insert _ _⟩
    unfold Free at hjf
    push Not at hjf
    exact ⟨p, .refl hp, hf, hjf⟩
  obtain ⟨q, hq, hqf, b, hb, hbq⟩ := aux
  obtain ⟨a, ha, hab⟩ : ∃ a ∈ zfNat.{u} 2, a ≠ b := by
    rcases mem_zfNat_two.mp hb with rfl | rfl
    · exact ⟨_, zfNat_mem_iff.mpr (show 1 < 2 by decide), fun e ↦
        (by decide : 1 ≠ 0) (Forcing.zfNat_injective e)⟩
    exact ⟨_, zfNat_mem_iff.mpr (show 0 < 2 by decide), fun e ↦
      (by decide : 0 ≠ 1) (Forcing.zfNat_injective e)⟩
  have h := ((mem_conditions hk).mp hq.mem_left).fill hi hkw ha hqf hk
  exact ⟨_, (mem_conditions hk).mpr h, (product_le hk).mpr ⟨h, hc,
    fun _ hx ↦ ZFSet.mem_insert_of_mem _ (((product_le hk).mp hq).2.2 hx)⟩,
    _, hkw, a, ha, b, hb, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ hbq, hab⟩

/-- The map sending a coordinate to its generic real is injective. -/
theorem injective {hk : κ ∈ M} (hg : IsGeneric (product hk) G)
    (hi : i ∈ κ) (hj : j ∈ κ) (e : real hk G i = real hk G j) : i = j := by
  by_contra hne
  have ht := trans (omega_mem (M := M)) (zfNat_mem_omega 2)
  have hi' := trans hk hi
  have hj' := trans hk hj
  obtain ⟨r, hr, ⟨k, hkw, a, ha, b, hb, hir, hjr, hab⟩, -⟩ :=
    hg.meets_definable_denseBelow hg.one_mem (Q := fun r ↦ ∃ n ∈ ZFSet.omega,
      ∃ a ∈ zfNat 2, ∃ b ∈ zfNat 2, pair i (pair n a) ∈ r ∧ pair j (pair n b) ∈ r ∧ a ≠ b)
      (by zfdef) fun _ hp _ ↦ disagree hi hj hne hp
  have he := bit hg hr hkw hir
  rw [e, bit hg hr hkw hjr] at he
  rcases mem_zfNat_two.mp ha with rfl | rfl
  · rcases mem_zfNat_two.mp hb with rfl | rfl
    · exact hab rfl
    exact hab (he.mp rfl)
  exact hab (he.mpr rfl).symm

/-- The injection of the index set into the reals belongs to the extension. -/
theorem injection {V : CTM.{u}} {hk : κ ∈ V.carrier} (hg : IsGeneric (product hk) G) :
    HasInjectionIn (V.extend _ hg).carrier κ (powersetIn (V.extend _ hg).carrier ZFSet.omega) := by
  have hk' : κ ∈ (V.extend _ hg).carrier := subset_genericExtension _ hg.one_mem hk
  have h1 := trans (omega_mem (M := (V.extend _ hg).carrier)) (zfNat_mem_omega 1)
  have hr : genericSet (product hk) G ∈ (V.extend _ hg).carrier :=
    genericSet_mem_genericExtension _ hg.toIsFilter
  have hs := sUnion_mem hr
  obtain ⟨f, hf, hfunc, he⟩ := exists_selector_of_definable hk' (powersetIn_mem omega_mem)
    (P := fun i x ↦ ∀ n ∈ ZFSet.omega, n ∈ x ↔
      pair i (pair n (zfNat 1)) ∈ ZFSet.sUnion (genericSet (product hk) G)) (by zfdef)
    (fun i hi ↦ ⟨_, (mem_powersetIn omega_mem).mpr ⟨real_mem hg hi,
      fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩, fun _ hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)⟩)
  have eq (i) (hi : i ∈ κ) : apply f i = real hk G i := by
    ext n
    rw [real, ZFSet.mem_sep]
    exact ⟨fun h ↦ by
      have hn := ((mem_powersetIn omega_mem).mp (apply_mem_codomain hfunc hi)).2 h
      exact ⟨hn, (he i hi n hn).mp h⟩, fun ⟨hn, h⟩ ↦ (he i hi n hn).mpr h⟩
  exact ⟨_, hf, isInjection_of_apply_inj hfunc fun i hi j hj e ↦
    injective hg hi hj ((eq i hi).symm.trans (e.trans (eq j hj)))⟩

/-- A product of length ℵ₃ over CH has continuum at least ℵ₃. -/
theorem product_continuum (V : CTM.{u}) (hc : CHIn V.carrier)
    (hg : IsGeneric (product (aleph3In_mem (M := V.carrier))) G) :
    ContinuumGtAleph2In (V.extend _ hg).carrier := by
  have hi := injection hg
  have he : aleph3In (V.extend _ hg).carrier = aleph3In V.carrier :=
    proper_and_aleph2CC_preserves_alephNat V _ (finite_decisions _).isProper
      (product_cc _ hc) hg 3
  conv at hi => arg 2; rw [← he]
  exact fun h ↦ not_hasInjectionIn_cardSuccIn aleph2In_mem
    (hasInjectionIn_trans aleph3In_mem (powersetIn_mem omega_mem) aleph2In_mem hi h)

end TopologyByExample.OpenProblems.Resolved.Silver
