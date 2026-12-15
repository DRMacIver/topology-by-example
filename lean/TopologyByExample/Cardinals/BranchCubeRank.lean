/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCube
public import TopologyByExample.Cardinals.ClassicSixWitnesses

/-!
# The branch cube at the first power of two above the density

For infinite κ use the least λ with κ < 2^λ. Every proper level of the tree
of height λ with κ labels has cardinality at most κ. The top level has
cardinality 2^λ. At κ = 𝔠, adjoining the independent-tail apex gives a ccc
Lindelöf Hausdorff space with density 𝔠 and character strictly above its size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.BranchCube

/-- Height of the first full binary tree with more than κ branches. -/
noncomputable def height (κ : Cardinal.{0}) := sInf {μ : Cardinal.{0} | κ < 2 ^ μ}

theorem lt_power_height (κ : Cardinal.{0}) : κ < 2 ^ height κ :=
  show height κ ∈ {μ : Cardinal.{0} | κ < 2 ^ μ} from csInf_mem ⟨κ, cantor κ⟩

theorem height_le (κ : Cardinal.{0}) : height κ ≤ κ :=
  csInf_le' (show κ ∈ {μ : Cardinal.{0} | κ < 2 ^ μ} from cantor κ)

theorem aleph0_le_height {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) : ℵ₀ ≤ height κ := by
  by_contra! h
  exact (lt_power_height κ).not_ge ((power_lt_aleph0 ofNat_lt_aleph0 h).le.trans hκ)

/-- Proper levels use at most κ nodes, even at singular height. -/
theorem mk_node_le {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (i : (height κ).ord.ToType) :
    #(Node κ.out (i : WithTop (height κ).ord.ToType)) ≤ #κ.out := by
  have hlt : #(Iio i) < height κ := by
    have h := Cardinal.mk_Iio_lt i (by rw [mk_toType, Cardinal.card_ord, Ordinal.type_toType])
    rwa [mk_toType, Cardinal.card_ord] at h
  have hpow : (2 : Cardinal.{0}) ^ #(Iio i) ≤ κ := by
    by_contra! h
    exact hlt.not_ge (csInf_le' (show #(Iio i) ∈ {μ : Cardinal.{0} | κ < 2 ^ μ} from h))
  unfold Node
  simp only [WithTop.coe_lt_coe, mk_prod, lift_id, mk_arrow, mk_bool, mk_out]
  exact (mul_le_mul' le_rfl hpow).trans (Cardinal.mul_eq_self hκ).le

private noncomputable def chain (μ : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => 𝔠
  | 2 => μ
  | n + 3 => 2 ^ chain μ (n + 2)

private theorem chain_mono {μ : Cardinal.{0}} (h : 𝔠 < μ) : StrictMono (chain μ) := by
  apply strictMono_nat_of_lt_succ
  rintro (_ | _ | n)
  · exact aleph0_lt_continuum
  · exact h
  · exact cantor _

/-- The rank does not require identifying the cardinal strictly above the continuum. -/
theorem rank_of_vec {X : Type} [TopologicalSpace X] {μ : Cardinal.{0}} (h : 𝔠 < μ)
    (hv : classicSixVec X = ![ℵ₀, 𝔠, 2 ^ μ, ℵ₀, 2 ^ μ, μ]) :
    denseRank8 (classicEightVec X) = ⟨0, 1, 0, 1, 3, 0, 3, 2⟩ := by
  have h8 : classicEightVec X =
      fun i ↦ chain μ ((![0, 1, 0, 1, 3, 0, 3, 2] : Fin 8 → ℕ) i) := by
    ext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [h8, denseRank8_comp_strictMono (chain_mono h)]
  decide

end TopologyByExample.Cardinals.BranchCube
