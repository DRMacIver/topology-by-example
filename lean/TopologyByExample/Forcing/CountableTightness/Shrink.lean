/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.CountableTightness.Tame
public import TopologyByExample.Forcing.CountableTightness.Dense
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.TreePoset.Params

/-!
# Boxes of a submodel inside arbitrary boxes

Let `K` be a countable elementary submodel, `z` a limit ordinal in `K`, and `b` a box in `K`. Let
`o` be a box, not necessarily in `K`, such that `o` and `b` have a common point in the closed sets
with number `z`. Then there are a box in `K` and an ordinal `y < z` such that the closure of the
new box meets the closed sets with number `y` inside `o` and `b`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {K b d e i o p s t v w x y z β γ θ : ZFSet.{u}}

theorem isInfinite_omega : IsInfiniteSubOmega ZFSet.omega.{u} :=
  ⟨fun _ h ↦ h, fun _ hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩⟩

/-- A constant function. -/
theorem isFunc_const {B C c : ZFSet.{u}} (hc : c ∈ C) :
    ZFSet.IsFunc B C (ZFSet.prod B {c}) ∧ ∀ x ∈ B, apply (ZFSet.prod B {c}) x = c := by
  have h : ZFSet.IsFunc B C (ZFSet.prod B {c}) := by
    refine ⟨fun e he ↦ ?_, fun x hx ↦ ⟨c, ZFSet.pair_mem_prod.mpr ⟨hx,
      ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦ ZFSet.mem_singleton.mp
        (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp he
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ hc⟩
  exact ⟨h, fun x hx ↦ ZFSet.mem_singleton.mp
    (ZFSet.pair_mem_prod.mp (pair_apply_mem_of_isFunc h hx)).2⟩

namespace Tame

variable (S : Tame V X U A)

include S

/-- A box contains the closure of a box around each of its points. -/
theorem exists_nest (hv : v ∈ finSubsetsIn V X) (ht : t ∈ tuples V X v) (hw : w ⊆ v)
    (he : e ∈ tuples V X w) (h : Within V X U t ∅ e) :
    ∃ o ∈ tuples V X v, Within V X U t ∅ o ∧ Inside V X U A o ∅ e := by
  have hX := S.index_mem
  rw [within_iff hX hv hw ht he] at h
  obtain ⟨o, ho, hP⟩ := exists_tuple hX hv (P := fun i β ↦ At U i β (apply t i) ∧
    (i ∈ w → InsideAt V U A i β ∅ (apply e i))) fun i hi ↦ by
      by_cases hiw : i ∈ w
      · obtain ⟨β, hβ, h1, h2⟩ :=
          S.regular i (subset_of_mem_finSubsetsIn hX hv hi) _ (tuple_apply_mem ht hi) _
          (tuple_apply_mem he hiw) (h i hiw)
        exact ⟨β, hβ, h1, fun _ ↦ h2⟩
      · obtain ⟨β, hβ, h1⟩ :=
          S.cover i (subset_of_mem_finSubsetsIn hX hv hi) _ (tuple_apply_mem ht hi)
        exact ⟨β, hβ, h1, fun h ↦ (hiw h).elim⟩
  refine ⟨o, ho, (within_iff hX hv (fun _ h ↦ h) ht ho).mpr fun i hi ↦ (hP i hi).1,
    fun i _ β _ γ _ hβ hγ ↦ ?_⟩
  obtain ⟨hi, rfl⟩ := (pair_mem_tuple ho).mp hβ
  obtain ⟨hiw, rfl⟩ := (pair_mem_tuple he).mp hγ
  exact (hP i hi).2 hiw

/-- For a single box and a limit number a smaller number suffices. -/
theorem exists_height (hv : v ∈ finSubsetsIn V X) (hz : z ∈ aleph1In V) (hl : Lim z)
    (hb : b ∈ tuples V X v) (ho : o ∈ tuples V X v) (he : e ∈ boxes V X)
    (hoe : Inside V X U A o ∅ e) (h : Inside V X U A b z o) :
    ∃ y ∈ z, Inside V X U A b y e := by
  have hX := S.index_mem
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hT := tuples_mem hX (mem_of_mem_finSubsetsIn hX hv)
  obtain ⟨c1, c2⟩ := isFunc_const (B := ZFSet.omega) hz
  obtain ⟨c3, c4⟩ := isFunc_const (B := ZFSet.omega) hb
  obtain ⟨r, -, -, hr, h'⟩ := S.uniform v hv _ hω isInfinite_omega _
    (prod_mem hω (singleton_mem (trans h1 hz))) c1 (fun k hk ↦ by rwa [c2 k hk]) _
      (prod_mem hω (singleton_mem (trans hT hb))) c3
  obtain ⟨n, hn, h'⟩ := h' o ho e he hoe
  obtain ⟨k, hk, hnk⟩ := isInfinite_omega.2 n hn
  have h2 := h' k hk hnk
  have h3 := hr k hk
  rw [c4 k hk, c2 k hk] at h2
  rw [c2 k hk] at h3
  exact ⟨_, h3, h2 h⟩

/-- **Boxes of a submodel.** -/
theorem exists_box_model (hK : Model V θ K) (hXK : X ∈ K) (hUK : U ∈ K) (hAK : A ∈ K)
    (hv : v ∈ finSubsetsIn V X) (hvK : v ⊆ K) (hz : z ∈ aleph1In V) (hzK : z ∈ K) (hl : Lim z)
    (ho : o ∈ tuples V X v) (hb : b ∈ tuples V X v)
    (h : ∀ i ∈ v, ∃ x ∈ aleph1In V, At A i z x ∧ At U i (apply o i) x ∧ At U i (apply b i) x) :
    ∃ d ∈ tuples V X v, d ∈ K ∧ Meets V X U A z d ∧ ∃ y ∈ z, Inside V X U A d y o ∧
      Inside V X U A d y b := by
  have hX := S.index_mem
  have hne : ∃ x, x ∈ K := ⟨X, hXK⟩
  have h1 := hK.aleph1 hXK
  have hω := hK.omega_mem hXK
  have hB : boxes V X ∈ K := model_finSubsets_mem hK (Model.prod_mem hK hXK h1)
  have hvK' : v ∈ K := hK.finite_mem hXK ((mem_finSubsetsIn_iff hX).mp hv).2 fun _ h ↦ hvK h
  obtain ⟨c, hc, hcP⟩ := exists_tuple hX hv (P := fun i γ ↦ (∃ x ∈ aleph1In V, At A i z x ∧
    At U i γ x) ∧ ∀ x ∈ aleph1In V, At U i γ x → At U i (apply o i) x ∧ At U i (apply b i) x)
      fun i hi ↦ by
    obtain ⟨x, hx, h2, h3, h4⟩ := h i hi
    obtain ⟨γ, hγ, h5, h6⟩ :=
      S.inter i (subset_of_mem_finSubsetsIn hX hv hi) x hx _ (tuple_apply_mem ho hi) _
      (tuple_apply_mem hb hi) h3 h4
    exact ⟨γ, hγ, ⟨x, hx, h2, h5⟩, h6⟩
  obtain ⟨t, ht, htP⟩ := exists_tuple hX hv (P := fun i x ↦ At A i z x ∧ At U i (apply c i) x)
    fun i hi ↦ (hcP i hi).1
  obtain ⟨m, hm, htm, hmc⟩ := S.exists_nest hv ht (fun _ h ↦ h) hc
    ((within_iff hX hv (fun _ h ↦ h) ht hc).mpr fun i hi ↦ (htP i hi).2)
  rw [within_iff hX hv (fun _ h ↦ h) ht hm] at htm
  have hmz : Meets V X U A z m := (meets_iff hX hv hm).mpr fun i hi ↦
    ⟨_, tuple_apply_mem ht hi, (htP i hi).1, htm i hi⟩
  -- a pi-base in the submodel
  let R (E : ZFSet.{u}) : Prop := (∀ n ∈ ZFSet.omega, ∀ b ∈ boxes V X, ∀ d ∈ boxes V X,
      ZFSet.pair n b ∈ E → ZFSet.pair n d ∈ E → b = d) ∧
    ∀ o ∈ boxes V X, ((∀ i ∈ X, ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ o → i ∈ v) ∧
      ∀ i ∈ v, ∃ γ ∈ aleph1In V, ZFSet.pair i γ ∈ o ∧
        ∀ β ∈ aleph1In V, ZFSet.pair i β ∈ o → β = γ) →
      (∀ i ∈ X, ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ o → ∃ x ∈ aleph1In V,
        ZFSet.pair i (ZFSet.pair z x) ∈ A ∧ ZFSet.pair i (ZFSet.pair γ x) ∈ U) →
      ∃ n ∈ ZFSet.omega, ∃ b ∈ boxes V X, ((∀ i ∈ X, ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b →
          i ∈ v) ∧ ∀ i ∈ v, ∃ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b ∧
            ∀ β ∈ aleph1In V, ZFSet.pair i β ∈ b → β = γ) ∧
        ZFSet.pair n b ∈ E ∧ (∀ i ∈ X, ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b → ∃ x ∈ aleph1In V,
          ZFSet.pair i (ZFSet.pair z x) ∈ A ∧ ZFSet.pair i (ZFSet.pair γ x) ∈ U) ∧
        ∀ i ∈ X, ∀ β ∈ aleph1In V, ∀ γ ∈ aleph1In V, ZFSet.pair i β ∈ b → ZFSet.pair i γ ∈ o →
          ∀ x ∈ aleph1In V, ZFSet.pair i (ZFSet.pair z x) ∈ A →
            ¬ ZFSet.pair i (ZFSet.pair γ x) ∈ U → ∃ η ∈ aleph1In V,
              ZFSet.pair i (ZFSet.pair η x) ∈ U ∧ ∀ y ∈ aleph1In V,
                ZFSet.pair i (ZFSet.pair η y) ∈ U → ¬ ZFSet.pair i (ZFSet.pair β y) ∈ U
  have htup {b} (hb : b ∈ boxes V X) : b ∈ tuples V X v ↔
      (∀ i ∈ X, ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b → i ∈ v) ∧
        ∀ i ∈ v, ∃ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b ∧
          ∀ β ∈ aleph1In V, ZFSet.pair i β ∈ b → β = γ := by
    rw [mem_tuples, and_iff_right hb, Spaces.isFunc_iff ((mem_boxes hX).mp hb).1]
  obtain ⟨E, hE, hEB, hEu, hEv⟩ := S.pibase v hv z hz
  obtain ⟨E', hE'K, hE'R⟩ := exists_mem_model hK (Model.prod_mem hK hω hB)
    (R := R) (by unfold R; bdef hne) hE hEB ⟨hEu, fun o ho h2 h3 ↦ by
        obtain ⟨n, hn, b, hb, h4, h5, h6⟩ := hEv o ((htup ho).mpr h2) h3
        have hbB := (mem_tuples.mp hb).1
        exact ⟨n, hn, b, hbB, (htup hbB).mp hb, h4, h5, h6⟩⟩
  obtain ⟨hE'u, hE'v⟩ := hE'R
  have hmB := (mem_tuples.mp hm).1
  obtain ⟨n, hn, d, hdB, hd, hnd, hdz, hdm⟩ := hE'v m hmB ((htup hmB).mp hm) hmz
  have hnK := hK.countable_subset hω isCountableIn_omega hn
  obtain ⟨d', hd'K, hd'⟩ := hK.pick (sep_mem_model hK hB (R := fun d ↦ ZFSet.pair n d ∈ E')
    (by bdef hne)) ⟨d, ZFSet.mem_sep.mpr ⟨hdB, hnd⟩⟩
  obtain ⟨hd'B, hnd'⟩ := ZFSet.mem_sep.mp hd'
  obtain rfl := hE'u n hn d hdB d' hd'B hnd hnd'
  have hd := (htup hdB).mpr hd
  obtain ⟨y, hy, hdy⟩ := S.exists_height hv hz hl hd hm (mem_tuples.mp hc).1 hmc hdm
  rw [inside_iff hX hv hd hc] at hdy
  exact ⟨d, hd, hd'K, hdz, y, hy, (inside_iff hX hv hd ho).mpr fun i hi ↦
    (hdy i hi).mono fun x hx h ↦ ((hcP i hi).2 x hx h).1, (inside_iff hX hv hd hb).mpr fun i hi ↦
      (hdy i hi).mono fun x hx h ↦ ((hcP i hi).2 x hx h).2⟩

end Tame

end TopologyByExample.Forcing.SpacePromise
