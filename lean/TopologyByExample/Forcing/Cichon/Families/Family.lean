/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Model.Naturals

/-!
# Internal families of Baire reals

A whole indexed family is given by one set in the model, the graph of
a function on the product of the index set with the natural numbers.
Reading it externally at any one index gives a unique Baire real.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

/-- The graph entry coding the kth possible value at coordinate n of member i. -/
def entry (i : ZFSet.{u}) (n k : ℕ) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair i (zfNat n)) (zfNat k)

/-- The section of T at i codes x. -/
def Reads (T i : ZFSet.{u}) (x : ℕ → ℕ) : Prop :=
  ∀ n k, entry i n k ∈ T ↔ x n = k

/-- A single internal graph for the whole family on K. -/
def Family (N : Set ZFSet.{u}) (K T : ZFSet.{u}) : Prop :=
  T ∈ N ∧ ZFSet.IsFunc (ZFSet.prod K ZFSet.omega) ZFSet.omega T

/-- A real occurring in a singleton family of the model. -/
def Inside (N : Set ZFSet.{u}) (x : ℕ → ℕ) : Prop :=
  ∃ T, Family N {∅} T ∧ Reads T ∅ x

variable {N : Set ZFSet.{u}} {K T i : ZFSet.{u}} {x y : ℕ → ℕ}

theorem Reads.unique (h : Reads T i x) (k : Reads T i y) : x = y :=
  funext fun n => (h n (y n)).mp ((k n (y n)).mpr rfl)

theorem Family.reads (h : Family N K T) (hi : i ∈ K) : ∃ x, Reads T i x := by
  have hd (n : ℕ) : ZFSet.pair i (zfNat n) ∈ ZFSet.prod K ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega n⟩
  choose x hx using fun n => mem_omega_iff.mp (apply_mem_codomain h.2 (hd n))
  refine ⟨x, fun n k => ?_⟩
  have hm := pair_apply_mem (isFunction_of_isFunc h.2) ((dom_eq_of_isFunc h.2).symm ▸ hd n)
  rw [hx] at hm
  refine ⟨fun he => zfNat_injective ((h.2.2 _ (hd n)).unique hm he), ?_⟩
  rintro rfl
  exact hm

theorem entry_mem {n k : ℕ} (hi : i ∈ K) :
    entry i n k ∈ ZFSet.prod (ZFSet.prod K ZFSet.omega) ZFSet.omega :=
  ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega n⟩, zfNat_mem_omega k⟩

theorem family_of_reads (hT : T ∈ N)
    (hsub : T ⊆ ZFSet.prod (ZFSet.prod K ZFSet.omega) ZFSet.omega)
    (h : ∀ i ∈ K, ∃ x, Reads T i x) : Family N K T := by
  refine ⟨hT, hsub, fun z hz => ?_⟩
  obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨x, hx⟩ := h i hi
  refine ⟨zfNat (x n), (hx n _).mpr rfl, fun y hy => ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hsub hy)).2
  exact congrArg zfNat ((hx n k).mp hy).symm

/-- Discard off-domain entries before verifying that an internal set is a family. -/
theorem trim_family [TransitiveModel N] (hK : K ∈ N) (hT : T ∈ N)
    (h : ∀ i ∈ K, ∃ x, Reads T i x) :
    ∃ U, Family N K U ∧ ∀ i ∈ K, ∀ x, Reads T i x → Reads U i x := by
  let U := T ∩ ZFSet.prod (ZFSet.prod K ZFSet.omega) ZFSet.omega
  have hU : U ∈ N := TransitiveModel.inter_mem hT (TransitiveModel.prod_mem
    (TransitiveModel.prod_mem hK TransitiveModel.omega_mem) TransitiveModel.omega_mem)
  have hr (i) (hi : i ∈ K) (x) (hx : Reads T i x) : Reads U i x := by
    intro n k
    unfold U
    rw [ZFSet.mem_inter, and_iff_left (entry_mem hi), hx]
  refine ⟨U, family_of_reads hU (fun _ ha => (ZFSet.mem_inter.mp ha).2) ?_, hr⟩
  intro i hi
  obtain ⟨x, hx⟩ := h i hi
  exact ⟨x, hr i hi x hx⟩

end TopologyByExample.Forcing.Reflection
