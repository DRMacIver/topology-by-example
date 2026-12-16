/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.ClosedRetracts
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# The topology of complements of small sets at a singular cardinal

A countable cover by closed discrete sets, together with closedness
of countable subsets, prevents transfinite sequences from converging
outside their ranges. On the aleph-omega example this prevents
pseudoradiality even though every full-sized subspace is homeomorphic
to the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample

/-- In a countable union of closed discrete sets where countable sets are
closed, every subset is radially closed. -/
theorem chainClosed_of_countable_closed_cover {X : Type*} [TopologicalSpace X]
    [CountableSetsClosed X] (D : ℕ → Set X) (hd : ∀ n, ∀ S ⊆ D n, IsClosed S)
    (hc : ⋃ n, D n = univ) (A : Set X) : RadialMore.ChainClosed A := by
  intro S _ _ _ hs x h
  by_contra hx
  have avoid (n : ℕ) : ∃ b : S, ∀ i ≥ b, (i : X) ∉ A ∩ D n :=
    eventually_atTop.1 (h ((hd n _ inter_subset_right).isOpen_compl.mem_nhds
      (fun he ↦ hx he.1)))
  choose b hb using avoid
  let F : Set X := range (fun n ↦ (b n : X))
  have hF : IsClosed F := CountableSetsClosed.out _ (countable_range _)
  have hn : x ∉ F := by
    rintro ⟨n, rfl⟩
    exact hx (hs (b n).property)
  obtain ⟨i, hi⟩ := eventually_atTop.1 (h (hF.isOpen_compl.mem_nhds hn))
  obtain ⟨n, hn'⟩ := mem_iUnion.mp (show (i : X) ∈ ⋃ n, D n from hc.symm ▸ mem_univ _)
  rcases le_total (b n) i with he | he
  · exact hb n i he ⟨hs i.property, hn'⟩
  exact hi (b n) he (mem_range_self n)

namespace SingularToronto

/-- The first limit cardinal after aleph zero. -/
abbrev κ := aleph.{0} Ordinal.omega0

/-- The nth layer has the nth infinite cardinality. -/
abbrev Layer (n : ℕ) := (aleph.{0} n).ord.ToType

/-- Underlying set, partitioned into successively larger layers. -/
def Space := Σ n, Layer n

/-- Include one layer. -/
def inc (n : ℕ) : Layer n → Space := Sigma.mk n

private theorem large : ℵ₀ < κ := aleph0_lt_aleph.mpr Ordinal.omega0_pos

private theorem layer_lt (n : ℕ) : #(Layer n) < κ := by
  rw [Layer, mk_ord_toType]
  exact aleph.strictMono (Ordinal.lt_omega0.mpr ⟨n, rfl⟩)

private theorem cover : ⋃ n, range (inc n) = univ := by
  apply eq_univ_of_forall
  rintro ⟨n, x⟩
  exact mem_iUnion.mpr ⟨n, x, rfl⟩

/-- The union of the layers has cardinality aleph omega. -/
theorem size : #Space = κ := by
  apply le_antisymm
  · have he : #(⋃ n, range (inc n)) ≤ κ := by
      refine (mk_iUnion_le _).trans ?_
      rw [mk_nat]
      exact (mul_le_mul' large.le (ciSup_le' fun n ↦
        (mk_range_le.trans_lt (layer_lt n)).le)).trans_eq (mul_eq_self large.le)
    rwa [cover, mk_univ] at he
  rw [κ, aleph_limit Ordinal.isSuccLimit_omega0]
  apply ciSup_le'
  intro a
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 a.property
  have hi : Function.Injective (inc n) := sigma_mk_injective
  simpa only [Layer, mk_ord_toType, hn] using mk_le_of_injective hi

instance : Uncountable Space := by
  rw [← aleph0_lt_mk_iff, size]
  exact large

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → #(Uᶜ : Set Space) < κ
  isOpen_univ := fun _ ↦ by rw [compl_univ]; exact finite_empty.lt_aleph0.trans large
  isOpen_inter U V hu hv h := by
    rw [compl_inter]
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt large.le
      (hu (h.mono inter_subset_left)) (hv (h.mono inter_subset_right)))
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩
    exact (mk_le_mk_of_subset (compl_subset_compl.mpr
      (subset_sUnion_of_mem hu))).trans_lt (hs U hu ⟨x, hx⟩)

private theorem closed {S : Set Space} (h : #S < κ) : IsClosed S := by
  apply isOpen_compl_iff.mp
  intro _
  rwa [compl_compl]

private theorem small {S : Set Space} (h : IsClosed S) (hne : S ≠ univ) : #S < κ := by
  have ht : #(Sᶜᶜ : Set Space) < κ := h.isOpen_compl (by
    by_contra h'
    exact hne (eq_univ_of_forall fun z ↦ by_contra fun hz ↦ h' ⟨z, hz⟩))
  rwa [compl_compl] at ht

/-- The closed-set criterion passes through any bijection onto a subspace. -/
theorem toronto : TorontoSpace Space := by
  constructor
  rintro s ⟨e⟩
  refine ⟨⟨e, continuous_iff_isClosed.mpr ?_, continuous_iff_isClosed.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isClosed_induced_iff.mp hv
    by_cases he : U = univ
    · simp [he]
    exact closed ((mk_preimage_of_injective _ _ e.injective).trans_lt
      ((mk_preimage_of_injective _ _ Subtype.val_injective).trans_lt (small hu he)))
  intro U hu
  by_cases he : U = univ
  · simp [he]
  have hv : #(e.symm ⁻¹' U) < κ :=
    (mk_preimage_of_injective _ _ e.symm.injective).trans_lt (small hu he)
  exact isClosed_induced_iff.mpr ⟨_, closed (mk_image_le.trans_lt hv),
    preimage_image_eq _ Subtype.val_injective⟩

/-- All countable sets are smaller than the whole space. -/
theorem countable_closed : CountableSetsClosed Space :=
  ⟨fun _ h ↦ closed ((le_aleph0_iff_set_countable.mpr h).trans_lt large)⟩

/-- A singleton complement is radially closed but has full cardinality. -/
theorem not_pseudo : ¬ RadialMore.Pseudo Space := by
  intro h
  have := countable_closed
  let x := Classical.arbitrary Space
  have hs : ∀ n, ∀ S ⊆ range (inc n), IsClosed S := fun n _ h' ↦
    closed ((mk_le_mk_of_subset h').trans_lt (mk_range_le.trans_lt (layer_lt n)))
  have hc := h.out {x}ᶜ (chainClosed_of_countable_closed_cover _ hs cover _)
  have ht := small hc (by
    intro he
    have hn : x ∈ ({x}ᶜ : Set Space) := he.symm ▸ mem_univ x
    exact hn rfl)
  have hf : #↥(({x}ᶜ : Set Space) ∪ {x}) < κ :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt large.le ht
      ((finite_singleton x).lt_aleph0.trans large))
  rw [compl_union_self, mk_univ, size] at hf
  exact lt_irrefl _ hf

end SingularToronto

end TopologyByExample
