/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupBuffer

/-!
# Small power sets and their products

In a compact neighbourhood containing no nontrivial cyclic semigroup, the sets
defined by requiring more and more powers to stay in the neighbourhood shrink to
the identity. After shrinking the neighbourhood they support a linear bound on
product lengths.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter
open scoped Pointwise

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {V : Set G}

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem powerSet_eq (V : Set G) (n : ℕ) :
    powerSet V n = ⋂ j ∈ Iic n, (fun x : G ↦ x ^ j) ⁻¹' V := by
  ext x
  simp only [powerSet, mem_ofPred_eq, mem_iInter, mem_Iic, mem_preimage]

/-- The power sets of closed sets are closed. -/
public theorem isClosed_powerSet (hv : IsClosed V) (n : ℕ) : IsClosed (powerSet V n) := by
  rw [powerSet_eq]
  exact isClosed_biInter fun j _ ↦ hv.preimage (continuous_id.pow j)

/-- The power sets of open sets are open. -/
public theorem isOpen_powerSet (hv : IsOpen V) (n : ℕ) : IsOpen (powerSet V n) := by
  rw [powerSet_eq]
  exact (finite_Iic n).isOpen_biInter fun j _ ↦ hv.preimage (continuous_id.pow j)

variable [T2Space G]

/-- Keeping sufficiently many powers in a fixed compact neighbourhood of the identity
forces the element into an arbitrarily small set, if no other element keeps all its
powers there. -/
public theorem powerSet_shrinks {K : Set G} (hc : IsCompact K)
    (ht : ∀ x : G, (∀ j : ℕ, x ^ j ∈ K) → x = 1) (hv : V ∈ 𝓝 (1 : G)) :
    ∃ d : ℕ, 0 < d ∧ powerSet K d ⊆ V := by
  classical
  let U (j : ℕ) := {x : G | x ^ j ∉ K}
  have ho (j : ℕ) : IsOpen (U j) := hc.isClosed.isOpen_compl.preimage (continuous_id.pow j)
  have hcov : K \ interior V ⊆ ⋃ j, U j := by
    intro x hx
    by_contra h
    have he : x = 1 := ht x fun j ↦ by
      by_contra h'
      exact h (mem_iUnion.mpr ⟨j, h'⟩)
    exact hx.2 (he.symm ▸ mem_interior_iff_mem_nhds.mpr hv)
  obtain ⟨s, hs⟩ := (hc.diff isOpen_interior).elim_finite_subcover U ho hcov
  refine ⟨s.sup id + 1, Nat.succ_pos _, fun x hx ↦ ?_⟩
  by_contra h
  have hxK : x ∈ K := by simpa only [pow_one] using hx 1 (by omega)
  obtain ⟨j, hj, hbad⟩ := mem_iUnion₂.mp
    (hs (show x ∈ K \ interior V from ⟨hxK, fun hh ↦ h (interior_subset hh)⟩))
  exact hbad (hx j (Nat.le_succ_of_le (Finset.le_sup (f := id) hj)))

variable [LocallyCompactSpace G]

/-- In a locally compact Hausdorff group without small subgroups, the power sets
of an open identity neighbourhood form a countable basis at the identity. -/
public theorem NoSmallPowers.firstCountableTopology (h : NoSmallPowers G) :
    FirstCountableTopology G := by
  obtain ⟨W, hw, ht⟩ := h
  obtain ⟨K, hc, hk, hKW⟩ := exists_compact_subset isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hw)
  have hb : (𝓝 (1 : G)).HasBasis (fun _ ↦ True) (powerSet (interior K)) := by
    constructor
    intro V
    constructor
    · intro hv
      obtain ⟨n, _, hn⟩ := powerSet_shrinks hc
        (fun x hx ↦ ht x fun j ↦ interior_subset (hKW (hx j))) hv
      exact ⟨n, trivial, fun _ hq ↦ hn fun j hj ↦ interior_subset (hq j hj)⟩
    rintro ⟨n, _, hn⟩
    have h1 : 1 ∈ powerSet (interior K) n := fun j _ ↦ by rw [one_pow]; exact hk
    exact mem_of_superset ((isOpen_powerSet isOpen_interior n).mem_nhds h1) hn
  have := hb.isCountablyGenerated
  exact ⟨fun x ↦ by rw [← map_mul_left_nhds_one x]; infer_instance⟩

omit [T2Space G] in
/-- Choose space for the cutoff and its averaging kernel while keeping the support
inside a compact set trapping only powers of the identity. -/
public theorem NoSmallPowers.exists_box (h : NoSmallPowers G) :
    ∃ B R K : Set G, IsCompact B ∧ B ∈ 𝓝 (1 : G) ∧ IsOpen R ∧ B ⊆ R ∧
      IsCompact K ∧ 1 ∈ K ∧ R * (B * B)⁻¹ ⊆ K ∧
      ∀ x : G, (∀ j : ℕ, x ^ j ∈ K) → x = 1 := by
  obtain ⟨W, hw, ht⟩ := h
  obtain ⟨S, hc, hs, hsub⟩ := exists_buffer (N := (⊥ : Subgroup G))
    (show IsCompact ({1} : Set G) from isCompact_singleton) (U := interior W) isOpen_interior
    (singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr hw))
  have h1 : (1 : G) ∈ interior S := hs (⊥ : Subgroup G).one_mem
  obtain ⟨B, hB, hb, hBS⟩ := exists_compact_subset isOpen_interior h1
  have hBS' := hBS.trans interior_subset
  have hS : (1 : G) ∈ S := interior_subset h1
  refine ⟨B, interior S, S * (S * S)⁻¹, hB, mem_interior_iff_mem_nhds.mp hb,
    isOpen_interior, hBS, hc.mul (hc.mul hc).inv, ?_, ?_,
    fun x hx ↦ ht x fun j ↦ interior_subset (hsub (hx j))⟩
  · simpa only [one_mul, inv_one] using
      mul_mem_mul hS (inv_mem_inv.mpr (mul_mem_mul hS hS))
  exact mul_subset_mul interior_subset fun _ h ↦ mul_subset_mul hBS' hBS' (Set.mem_inv.mp h)

/-- A linear number of powers in a fixed neighbourhood controls products of
the given length. The constants are independent of that length. -/
public theorem powerSet_products {B R K : Set G} (hc : IsCompact B) (hb : B ∈ 𝓝 (1 : G))
    (ho : IsOpen R) (hBR : B ⊆ R) (hK : IsCompact K) (h1 : 1 ∈ K)
    (hRK : R * (B * B)⁻¹ ⊆ K) (ht : ∀ x : G, (∀ j : ℕ, x ^ j ∈ K) → x = 1) :
    ∃ V : Set G, IsCompact V ∧ V ∈ 𝓝 (1 : G) ∧ V ⊆ K ∧ (∀ q ∈ V, q⁻¹ ∈ V) ∧
      ∃ J : ℕ, 0 < J ∧ ∀ n : ℕ, powerSet V (J * n) ^ n ⊆ B := by
  obtain ⟨d, _, hd⟩ := powerSet_shrinks hK ht hb
  obtain ⟨W, hw, J, hj, htrap⟩ := finite_trapping_inside hc hb ho hBR hK h1 hRK (d * 2)
  obtain ⟨T, hT, htn, hTW⟩ := exists_compact_subset isOpen_interior
    (mem_interior_iff_mem_nhds.mpr (inter_mem hw hb))
  let V := T ∩ T⁻¹
  have htn' : T ∈ 𝓝 (1 : G) := mem_interior_iff_mem_nhds.mp htn
  have hv : V ∈ 𝓝 (1 : G) := inter_mem htn' (inv_mem_nhds_one G htn')
  have hsub : V ⊆ W ∩ B := inter_subset_left.trans (hTW.trans interior_subset)
  have hsym : ∀ q ∈ V, q⁻¹ ∈ V := fun _ h ↦ ⟨h.2, inv_mem_inv.mpr h.1⟩
  have h1B : (1 : G) ∈ B := mem_of_mem_nhds hb
  have hBK : B ⊆ K := by
    intro x hx
    apply hRK
    simpa only [one_mul, inv_one, mul_one] using
      mul_mem_mul (hBR hx) (inv_mem_inv.mpr (mul_mem_mul h1B h1B))
  refine ⟨V, hT.inter hT.inv, hv, hsub.trans (inter_subset_right.trans hBK),
    hsym, J, hj, fun n ↦ ?_⟩
  let Q := powerSet V (J * n)
  have hQ : 1 ∈ Q := fun j _ ↦ by rw [one_pow]; exact mem_of_mem_nhds hv
  have hs : ∀ q ∈ Q, q⁻¹ ∈ Q := fun q hq j hj ↦ by
    rw [inv_pow]
    exact hsym _ (hq j hj)
  have hlong (r : ℕ) (hr : r + 1 ≤ n) : Q ^ (r + 1) ⊆ B := by
    induction r with
    | zero =>
      rw [zero_add, pow_one]
      have hpos : 0 < J * n := Nat.mul_pos hj hr
      exact fun x hx ↦ by simpa only [pow_one] using (hsub (hx 1 hpos)).2
    | succ r ih =>
      have ht' := htrap Q hQ hs (r + 1) (ih (by omega)) fun _ hq j h ↦
        (hsub (hq j (h.le.trans (Nat.mul_le_mul_left _ (by omega))))).1
      intro x hx
      apply hd
      intro j hj
      have hle : (r + 1 + 1) * j ≤ d * 2 * (r + 1) := by
        rw [Nat.mul_comm _ j, mul_assoc]
        exact Nat.mul_le_mul hj (by omega)
      apply ht'
      apply pow_subset_pow_right hQ hle
      rw [pow_mul]
      exact pow_mem_pow hx
  change Q ^ n ⊆ B
  rcases n with _ | n
  · rw [pow_zero]
    exact singleton_subset_iff.mpr h1B
  exact hlong n le_rfl

end TopologyByExample.LocalGroup
