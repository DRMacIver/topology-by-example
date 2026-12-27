/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphBipartite
public import Mathlib.Basic.Finite.Prod

/-!
# A bipartite graph for the character of a point

Each neighbourhood is tested against every convergent sequence,
with a separate right vertex for each target level. The failures of
membership form finite matrices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Character

open Set Filter Topology TopologicalSpace Cardinal

variable {X : Type} [TopologicalSpace X] (x : X)

/-- All neighbourhoods of the given point. -/
abbrev Left := {U : Set X // U ∈ 𝓝 x}

/-- A sequence converging to the point, repeated once for each target level. -/
abbrev Right := {s : ℕ → X // Tendsto s atTop (𝓝 x)} × ℕ

/-- Edges record terms of the sequence outside the given neighbourhood. -/
def matrix : Matrix (Left x) (Right x) where
  rel U r m n := m = r.2 ∧ r.1.val n ∉ U.val
  finite U r := by
    obtain ⟨N, hN⟩ := eventually_atTop.1 (r.1.property.eventually U.property)
    refine ((finite_singleton r.2).prod (finite_lt_nat N)).subset ?_
    exact fun p h ↦ ⟨h.1, lt_of_not_ge fun hn ↦ h.2 (hN p.2 hn)⟩

/-- The subspace used for a restricted test. -/
def sample (T : Set (Right x)) : Set X :=
  insert x (range fun p : T × ℕ ↦ p.1.val.1.val p.2)

theorem mem_sample (T : Set (Right x)) : x ∈ sample x T := mem_insert _ _

theorem term_mem {T : Set (Right x)} {r : Right x} (hr : r ∈ T) (n : ℕ) :
    r.1.val n ∈ sample x T :=
  .inr ⟨(⟨r, hr⟩, n), rfl⟩

theorem mk_sample_le {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    {T : Set (Right x)} (ht : #T ≤ κ) : #(sample x T) ≤ κ := by
  have hm : #(T × ℕ) ≤ κ := by
    simp only [mk_prod, lift_id, mk_nat]
    exact (mul_le_mul' ht hk).trans_eq (mul_eq_self hk)
  exact mk_insert_le.trans (add_le_of_le hk (mk_range_le.trans hm) (one_le_aleph0.trans hk))

/-- A local basis in the small sample suffices for all its sequence tests. -/
theorem solvable (S : Set (Left x)) (T : Set (Right x))
    [FirstCountableTopology (sample x T)] : (matrix x).Solvable S T := by
  classical
  let p : sample x T := ⟨x, mem_sample x T⟩
  obtain ⟨B, hb, hB⟩ := (nhds_basis_opens p).exists_antitone_subbasis
  have left (U : Left x) : ∃ m, B m ⊆ Subtype.val ⁻¹' U.val := by
    have hu : Subtype.val ⁻¹' U.val ∈ 𝓝 p :=
      continuous_subtypeVal.continuousAt.preimage_mem_nhds U.property
    obtain ⟨m, _, hm⟩ := hB.toHasBasis.mem_iff.mp hu
    exact ⟨m, hm⟩
  have right (r : Right x) (hr : r ∈ T) :
      ∃ N, ∀ n ≥ N, (⟨r.1.val n, term_mem x hr n⟩ : sample x T) ∈ B r.2 := by
    have h : Tendsto (fun n ↦ (⟨r.1.val n, term_mem x hr n⟩ : sample x T)) atTop (𝓝 p) :=
      tendsto_subtype_rng.mpr r.1.property
    exact eventually_atTop.1 (h.eventually ((hb _).2.mem_nhds (hb _).1))
  choose f hf using left
  choose! g hg using right
  refine ⟨f, g, fun U _ r hr i j he ↦ ?_⟩
  obtain ⟨rfl, h⟩ := (show i = r.2 ∧ r.1.val j ∉ U.val from he)
  by_contra! hn
  exact h (hf U (hB.antitone hn.1 (hg r hr j hn.2)))

end TopologyByExample.MooreGraphs.Character
