/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeModel
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.StandardCompact

/-!
# Size, density and weight between two support products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.SparseCube

open Cardinals

namespace Model

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    (M : Model X D Y)

include M in
/-- A sequence of coordinate-value pairs determines the point. -/
theorem card_le [SecondCountableTopology Y] [T0Space Y] (hd : #D = 𝔠) :
    #X ≤ 𝔠 := by
  classical
  obtain ⟨d⟩ : Nonempty D := mk_ne_zero_iff.mp (hd.symm ▸ continuum_pos.ne')
  choose g hg using fun x ↦ ((M.small x).insert d).exists_eq_range (insert_nonempty _ _)
  let code (x : X) (n : ℕ) := (g x n, M.f x (g x n))
  have read {x y : X} (h : code x = code y) {i : D} (hi : M.f x i ≠ 0) :
      M.f x i = M.f y i := by
    obtain ⟨n, rfl⟩ := show i ∈ range (g x) from (hg x) ▸ mem_insert_of_mem _ hi
    have e : g x n = g y n := congrArg Prod.fst (congrFun h n)
    exact (congrArg Prod.snd (congrFun h n)).trans (congrArg (M.f y) e.symm)
  have injective : Injective code := by
    intro x y h
    apply M.embedding.injective
    funext i
    by_cases hx : M.f x i = 0
    · by_cases hy : M.f y i = 0
      · exact hx.trans hy.symm
      exact (read h.symm hy).symm
    exact read h hx
  refine (mk_le_of_injective injective).trans ?_
  rw [← power_def, mk_prod, hd, mk_nat, lift_id, lift_id]
  have ht : #Y ≤ 𝔠 := cardinal_mk_le_continuum_of_secondCountable_t0
  exact (power_le_power_right ((mul_le_mul' le_rfl ht).trans_eq
    (mul_eq_self aleph0_le_continuum))).trans_eq continuum_power_aleph0

/-- Meeting every nonempty open set entails using every coordinate. -/
theorem covers [Nontrivial Y] [T1Space Y] {A : Set X} (ha : Dense A) :
    (univ : Set D) ⊆ ⋃ x : A, support (M.f x.val) := by
  intro d _
  obtain ⟨v, hv⟩ := exists_ne (0 : Y)
  obtain ⟨x, hx⟩ := M.realize (fun _ ↦ v) {d}
  have ho : IsOpen {z | M.f z d ≠ 0} :=
    isClosed_singleton.isOpen_compl.preimage (M.eval d)
  have hvx : M.f x d ≠ 0 := (hx (Finset.mem_singleton_self d)).trans_ne hv
  obtain ⟨z, hz, hza⟩ := ha.inter_open_nonempty _ ho ⟨x, hvx⟩
  exact mem_iUnion.mpr ⟨⟨z, hza⟩, hz⟩

include M in
/-- Each member of a dense set accounts for countably many coordinates. -/
theorem le_density [Nontrivial Y] [T1Space Y] : #D ≤ density X := by
  obtain ⟨A, ha, hm⟩ := exists_dense_mk_le_density X
  have h := (mk_le_mk_of_subset (M.covers ha)).trans (mk_iUnion_le _)
  rw [mk_univ] at h
  refine h.trans ((mul_le_mul' hm ?_).trans_eq (mul_eq_self (aleph0_le_density X)))
  exact ciSup_le' fun x ↦ (le_aleph0_iff_set_countable.mpr (M.small x)).trans
    (aleph0_le_density X)

include M in
/-- The full product bounds the weight. -/
theorem weight_le [SecondCountableTopology Y] (hd : #D = 𝔠) : weight X ≤ 𝔠 :=
  (Standard.weight_le_of_embedding M.embedding).trans (Standard.weight_power_le hd.le
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum))

include M in
/-- For continuum many coordinates the lower and upper bounds agree. -/
theorem sizes [Nontrivial Y] [SecondCountableTopology Y] [T1Space Y] (hd : #D = 𝔠) :
    #X = 𝔠 ∧ density X = 𝔠 ∧ weight X = 𝔠 := by
  have h := hd.symm.trans_le M.le_density
  have hl : 𝔠 ≤ #X :=
    (le_max_iff.mp (h.trans (density_le_card X))).resolve_left aleph0_lt_continuum.not_ge
  exact ⟨le_antisymm (M.card_le hd) hl,
    le_antisymm ((density_le_weight X).trans (M.weight_le hd)) h,
    le_antisymm (M.weight_le hd) (h.trans (density_le_weight X))⟩

end Model

end TopologyByExample.SparseCube
