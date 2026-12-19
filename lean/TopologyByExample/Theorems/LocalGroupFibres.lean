/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupSamples
public import TopologyByExample.Theorems.LocalGroupPowerSets

/-!
# Separating preconnected sets by finitely many translates

Use the power sets as closed neighbourhoods of the identity. Sampled translates
distinguish points in their boundaries from the identity, so a preconnected set
in a fibre cannot escape the neighbourhood. The number of samples is fixed as
the neighbourhoods shrink.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology
open scoped Pointwise

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A uniform choice of identity neighbourhood for an open cover of a compact set. -/
public theorem exists_cover_neighbourhood {X : Set G} (hc : IsCompact X)
    {ι : Type*} (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hcov : (⋃ i, U i) = univ) :
    ∃ W ∈ 𝓝 (1 : G), ∀ x : X, ∃ i, ∀ y : X, x.val⁻¹ * y.val ∈ W → y ∈ U i := by
  have : CompactSpace X := isCompact_iff_compactSpace.mp hc
  choose V hv he using fun i ↦ isOpen_induced_iff.mp (ho i)
  have hlocal (x : X) : ∃ (A : Set G) (B : Set X) (i : ι), IsOpen A ∧ 1 ∈ A ∧
      IsOpen B ∧ x ∈ B ∧ ∀ y ∈ B, ∀ q ∈ A, y.val * q ∈ V i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hcov]; trivial)
    have hp : (1, x) ∈ {p : G × X | p.2.val * p.1 ∈ V i} := by
      change x.val * 1 ∈ V i
      rw [mul_one]
      exact show x ∈ (Subtype.val : X → G) ⁻¹' V i by rw [he]; exact hi
    obtain ⟨A, B, ha, hb, h1, hx, h⟩ := isOpen_prod_iff.mp
      ((hv i).preimage (continuous_snd.subtypeVal.mul continuous_fst)) _ _ hp
    exact ⟨A, B, i, ha, h1, hb, hx, fun y hy q hq ↦
      h (show (q, y) ∈ A ×ˢ B from ⟨hq, hy⟩)⟩
  choose A B i ha h1 hb hx h using hlocal
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover B hb
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  refine ⟨⋂ x ∈ s, A x, (isOpen_biInter_finset fun x _ ↦ ha x).mem_nhds
    (mem_iInter₂.mpr fun x _ ↦ h1 x), fun x ↦ ?_⟩
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  refine ⟨i a, fun y hy ↦ ?_⟩
  rw [← he, mem_preimage]
  simpa only [mul_inv_cancel_left] using h a x hxa _ (mem_iInter₂.mp hy a ha)

variable [T2Space G] [LocallyCompactSpace G]

/-- A fixed finite set of translates suffices to make all preconnected subsets of
sample fibres as small as desired throughout a compact set. -/
public theorem NoSmallPowers.exists_small_fibres {X : Set G} (h : NoSmallPowers G)
    (hX : IsCompact X) :
    ∃ s : Finset G, ∀ W ∈ 𝓝 (1 : G), ∃ φ : C(G, ℝ), ∀ x ∈ X,
      ∀ S : Set G, IsPreconnected S → 1 ∈ S →
        (∀ q ∈ S, ∀ t ∈ s, φ (t * x) = φ (t * (x * q))) → S ⊆ W := by
  have := h.firstCountableTopology
  obtain ⟨B, R, K, hc, hb, ho, hBR, hK, h1, hRK, ht⟩ := h.exists_box
  obtain ⟨V, hV, hv, hVK, hsym, J, hj, hprod⟩ :=
    powerSet_products hc hb ho hBR hK h1 hRK ht
  obtain ⟨d, _, hd⟩ := powerSet_shrinks hK ht (interior_mem_nhds.mpr hv)
  obtain ⟨s, hs⟩ := exists_sampled_trapping hX hc hb ho hBR hK h1 hRK (d * J)
  refine ⟨s, fun W hw ↦ ?_⟩
  obtain ⟨n, hn, hsmall⟩ := powerSet_shrinks hK ht hw
  let Q := powerSet V (J * n)
  let P := powerSet (interior V) (J * n)
  have hQ : IsClosed Q := isClosed_powerSet hV.isClosed _
  have hP : IsOpen P := isOpen_powerSet isOpen_interior _
  have hPQ : P ⊆ Q := fun _ hq j hj ↦ interior_subset (hq j hj)
  have h1P : 1 ∈ P := fun j _ ↦ by rw [one_pow]; exact mem_interior_iff_mem_nhds.mpr hv
  have hsymQ : ∀ q ∈ Q, q⁻¹ ∈ Q := fun q hq j hj ↦ by
    rw [inv_pow]
    exact hsym _ (hq j hj)
  obtain ⟨φ, hφ⟩ := hs Q (hPQ h1P) hsymQ n hn (hprod n)
  refine ⟨φ, fun x hx S hconn hS he ↦ ?_⟩
  have hsub : S ⊆ P := by
    apply hconn.subset_of_closure_inter_subset hP ⟨1, hS, h1P⟩
    intro q hq
    have hp := hφ x hx q (closure_minimal hPQ hQ hq.1) (he q hq.2)
    intro j hj
    apply hd
    intro i hi
    rw [← pow_mul]
    apply hp
    rw [Nat.mul_comm j, mul_assoc]
    exact Nat.mul_le_mul hi hj
  exact fun q hq ↦ hsmall fun j hj' ↦
    hVK (hPQ (hsub hq) j (hj'.trans (Nat.le_mul_of_pos_left _ hj)))

end TopologyByExample.LocalGroup
