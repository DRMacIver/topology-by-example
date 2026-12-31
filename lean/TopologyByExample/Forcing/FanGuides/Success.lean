/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Predict
public import TopologyByExample.Forcing.FanGuides.Pools
public import TopologyByExample.Forcing.FanGuides.Collapse
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Reading off a successful prediction

A guide for an elementary submodel meets the dense tests indexed below its height.
The sets on its path contain the values of each singleton table in the submodel from
some point on. These two facts give the required predictions at that height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise PPointLimit PartitionTight

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {A D B γ Λ K θ H R R' g Φ T b v : ZFSet.{u}} {s z : ℕ → ZFSet.{u}}

private theorem lookup (hm : Model W θ K) {f x Y : ZFSet.{u}}
    (hf : f ∈ K) (h : ZFSet.IsFunc B Y f) (hx : x ∈ K) (hb : x ∈ B) : apply f x ∈ K :=
  value_mem hm hf hx (pair_apply_mem_of_isFunc h hb)
    fun _ hy ↦ (apply_eq_of_mem (isFunction_of_isFunc h) hy).symm

private theorem grows (hm : Model W θ K) (hγ : γ ∈ K) (hf : finSeqs A ∈ K)
    (hg : Growth V A B γ Λ) (h : Guide W K A (widthSet V A B γ Λ) s z)
    (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega) : ∃ m, ∀ n ≥ m, j ∈ apply γ (s n) := by
  let E := ZFSet.sep (fun t ↦ ∃ c ∈ ZFSet.omega, ZFSet.pair t c ∈ γ ∧ j ∈ c) (finSeqs A)
  have hne : ∃ x, x ∈ K := ⟨γ, hγ⟩
  have how := hm.omega_mem hγ
  have hj' := hm.countable_subset how isCountableIn_omega hj
  have he : E ∈ K := sep_mem_model hm hf (by bdef hne)
  obtain ⟨m, hm'⟩ := h.generic E he ZFSet.sep_subset fun t ht ↦ by
    obtain ⟨u, hu, htu, c, hc, h'⟩ := hg.unbounded t ht j hj
    exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, c, (ZFSet.pair_mem_prod.mp (hg.func.1 hc)).2, hc, h'⟩, htu⟩
  obtain ⟨-, c, -, hc, h'⟩ := ZFSet.mem_sep.mp hm'
  exact ⟨m, fun n hn ↦ hg.mono (h.mono hn) hc (pair_apply_mem_of_isFunc hg.func (h.seq n)) h'⟩

/-- The words of a guide form a path below the height of the model. -/
theorem through_of_guide (hm : Model W θ K) (hA : A = aleph1In W)
    (h : Guide W K A B (fun n ↦ apply b (zfNat n)) z) : Through A (Model.height W K) b := by
  refine ⟨fun i hi ↦ ?_, fun i hi j hj hle ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨l, -, hl⟩ := mem_finSeqs.mp (h.seq n)
    have el := (dom_eq_of_isFunc hl).symm.trans (h.length n)
    subst l
    refine ⟨hl, fun k hk ↦ ?_⟩
    have hkK := hm.countable_subset (hm.omega_mem (h.inN n)) isCountableIn_omega
      (isOrdinal_omega.isTransitive _ hi hk)
    exact ZFSet.mem_inter.mpr ⟨lookup hm (h.inN n) hl hkK hk, hA ▸ apply_mem_codomain hl hk⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
  exact h.mono (zfNat_subset_iff.mp hle)

/-- The height at which a predicted guide is still a guide satisfies all the tasks. -/
theorem success_of_guide (hm : Model W θ K) (hVW : V ⊆ W) (hA : A = aleph1In W)
    (hg : Growth V A (finSubsetsIn V ZFSet.omega) γ (pools V A))
    (hγ : γ ∈ K) (hf : finSeqs A ∈ K) (hmax : ∀ t ∈ finSeqs A, Maximal H R t (apply γ t))
    (hb : b ∈ V) (hv : v ∈ V) (he : apply T (Model.height W K) = ZFSet.pair b v)
    (h : Guide W K A (widthSet V A (finSubsetsIn V ZFSet.omega) γ (pools V A))
      (fun n ↦ apply b (zfNat n)) (fun n ↦ apply v (zfNat n)))
    (hs : ∀ n ∈ ZFSet.omega, ZFSet.pair (insert (apply γ (apply b n)) (apply γ (apply b n)))
      (ZFSet.pair (apply b n) (apply v n)) ∈
        widthSet V A (finSubsetsIn V ZFSet.omega) γ (pools V A))
    (hgn : g ∈ K) (hgf : ZFSet.IsFunc A A g) (hdn : D ∈ K) (hd : Tests A D)
    (hΦ : Φ ∈ K) (hr : Reading W A Φ) :
    Success W A H R γ T g D Φ (Model.height W K) := by
  have h0 : (∅ : ZFSet.{u}) ∈ Model.height W K :=
    ZFSet.mem_inter.mpr ⟨hm.countable_subset (hm.omega_mem hγ) isCountableIn_omega
      ZFSet.omega_zero, omega_subset_aleph1In ZFSet.omega_zero⟩
  refine ⟨⟨_, h0, rfl⟩, ?_, ?_, b, hVW hb, v, hVW hv, he, through_of_guide hm hA h,
    ⟨?_, ?_⟩, ?_, ?_⟩
  · intro a ha
    obtain ⟨haK, haΩ⟩ := ZFSet.mem_inter.mp ha
    exact ⟨_, ZFSet.mem_inter.mpr ⟨elemSubmodel_insert_mem hm.mem hm.regular hm.omega hm.elem.2.2
      haK haK, succ_mem_aleph1 haΩ⟩, ZFSet.mem_insert _ _⟩
  · intro a ha
    obtain ⟨haK, haΩ⟩ := ZFSet.mem_inter.mp ha
    have haA : a ∈ A := hA ▸ haΩ
    exact ZFSet.mem_inter.mpr ⟨lookup hm hgn hgf haK haA, hA ▸ apply_mem_codomain hgf haA⟩
  · intro j hj
    obtain ⟨m, h'⟩ := grows hm hγ hf hg h j hj
    refine ⟨_, zfNat_mem_omega m, fun i hi hle ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    exact h' n (zfNat_subset_iff.mp hle)
  · intro i hi
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    have hc := apply_mem_codomain hg.func (h.seq n)
    have hdelay := (hmax _ (h.seq n)).1
    rw [h.length n] at hdelay
    exact ⟨hdelay, (few_of_width hg (h.seq n) (hs _ hi)).up hVW (trans omega_mem hc)⟩
  · intro a ha
    obtain ⟨haK, haΩ⟩ := ZFSet.mem_inter.mp ha
    obtain ⟨n, hn⟩ := h.generic _ (hm.section_mem hf hdn haK) ZFSet.sep_subset fun t ht ↦ by
      obtain ⟨t', ht', hh, hm'⟩ := hd.2 a (hA ▸ haΩ) t ht
      exact ⟨t', ZFSet.mem_sep.mpr ⟨ht', hm'⟩, hh⟩
    exact ⟨_, zfNat_mem_omega n, (ZFSet.mem_sep.mp hn).2⟩
  obtain ⟨m, hh⟩ := h.covers Φ hΦ _ ZFSet.omega_zero (isFunction_of_isFunc hr.1).2
    fun t ht ↦ ⟨_, pair_apply_mem_of_isFunc hr.1 ht, reading_width hg hr ht⟩
  refine ⟨_, zfNat_mem_omega m, fun i hi hle ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  exact hh n (zfNat_subset_iff.mp hle) _ (pair_apply_mem_of_isFunc hr.1 (h.seq n))

/-- A system for a pointwise larger cost also handles a smaller one. -/
theorem Predicts.weaken (h : Predicts V A H R' γ T)
    (hγ : ZFSet.IsFunc (finSeqs A) ZFSet.omega γ)
    (hle : ∀ i ∈ ZFSet.omega, apply R i ⊆ apply R' i) : Predicts V A H R γ T := by
  intro g hg hgf D hd hd' Φ hΦ hr
  obtain ⟨δ, hδ, ha, hl, hc, b, hb, v, hv, he, hp, ⟨hu, hn⟩, hm, hh⟩ := h g hg hgf D hd hd' Φ hΦ hr
  refine ⟨δ, hδ, ha, hl, hc, b, hb, v, hv, he, hp, ⟨hu, fun i hi ↦ ?_⟩, hm, hh⟩
  have hs := mem_finSeqs.mpr ⟨i, hi, (hp.1 i hi).1⟩
  exact ⟨(hn i hi).1.weaken (apply_mem_codomain hγ hs) hle, (hn i hi).2⟩

end TopologyByExample.Forcing.FanIteration
