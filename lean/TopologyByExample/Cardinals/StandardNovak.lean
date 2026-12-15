/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneValues
public import TopologyByExample.Spaces.NovakSquare
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Tightness and spread of Novák's space

The three-coordinate argument for uncountable tightness transfers the full
tightness of the ambient Stone–Čech compactification. Two of the coordinates
alone suffice for spread.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open NovakSpace NovakAccumulation

private abbrev K := Ultrafilter ℕ

/-- Every infinite closed subset of βℕ contains another point of Novák's
space even after any specified point is removed. -/
theorem novak_meets {F : Set (Ultrafilter ℕ)} (hf : IsClosed F) (hi : F.Infinite)
    (x : Ultrafilter ℕ) : ∃ y ∈ underlying, y ∈ F ∧ y ≠ x := by
  obtain ⟨B, hB, hc, hb⟩ := hi.exists_subset_countable_infinite
  let C := B ∪ ({x} ∩ F)
  have hs : C ⊆ F := union_subset hB inter_subset_right
  have hC : C.Countable := hc.union ((countable_singleton _).mono inter_subset_left)
  obtain ⟨y, hy, hcl, hn⟩ := meets_accumulation ⟨C, hC, hb.mono subset_union_left⟩
  have hF := closure_minimal hs hf hcl
  exact ⟨y, Or.inr hy, hF, fun he ↦ hn (Or.inr ⟨he, hF⟩)⟩

private theorem infinite_of_full {F : Set K} {f : K → K}
    (h : ∀ y, ∃ x ∈ F, f x = y) : F.Infinite := by
  intro hf
  exact principals_infinite ((hf.image f).subset (fun y _ ↦ h y))

theorem novak_squareMap : ∃ g : Ultrafilter ℕ → Ultrafilter ℕ × Ultrafilter ℕ, Continuous g ∧
    ∀ y, ∃ x ∈ underlying, g x = y := by
  have : SeparableSpace K := StoneCechNaturals.separableSpace
  obtain ⟨f, hf, hs⟩ := exists_surjection_ultrafilter (Y := (K × K) × K)
    (X := ℕ) (by rw [mk_nat, density_eq_aleph0_iff.mpr inferInstance])
  refine ⟨fun x ↦ (f x).1, hf.fst, fun y ↦ ?_⟩
  have hi : ((fun x ↦ (f x).1) ⁻¹' {y}).Infinite := by
    apply infinite_of_full (f := fun x ↦ (f x).2)
    intro z
    obtain ⟨x, hx⟩ := hs (y, z)
    exact ⟨x, congrArg Prod.fst hx, congrArg Prod.snd hx⟩
  obtain ⟨x, hx, he, -⟩ := novak_meets (isClosed_singleton.preimage hf.fst) hi y.1
  exact ⟨x, hx, he⟩

theorem novak_spread : 𝔠 ≤ spread Carrier := by
  obtain ⟨g, hg, hp⟩ := novak_squareMap
  refine beta_nat_spread.trans (spread_le_of_continuous_surjective
    (hg.fst.comp (continuous_subtypeVal (p := fun x ↦ x ∈ underlying))) ?_)
  intro y
  obtain ⟨x, hx, he⟩ := hp (y, y)
  exact ⟨⟨x, hx⟩, congrArg Prod.fst he⟩

theorem novak_tightness : 𝔠 ≤ tightness Carrier := by
  obtain ⟨g, hg, hp⟩ := novak_squareMap
  refine beta_nat_tightness.trans ?_
  rw [tightness_le_iff (aleph0_le_tightness _)]
  intro A p hA
  let B := {x : Carrier | (g x.val).1 ∈ A}
  let L := closure (Subtype.val '' B)
  have hL : IsClosed L := isClosed_closure
  have hcov : A ×ˢ (univ : Set K) ⊆ g '' L := by
    rintro ⟨a, z⟩ ⟨ha, -⟩
    obtain ⟨x, hx, hxg⟩ := hp (a, z)
    refine ⟨x, subset_closure ⟨⟨x, hx⟩, ?_, rfl⟩, hxg⟩
    change (g x).1 ∈ A
    rwa [hxg]
  let F := L ∩ (fun x ↦ (g x).1) ⁻¹' {p}
  have hF : F.Infinite := by
    apply infinite_of_full (f := fun x ↦ (g x).2)
    intro z
    have hz : (p, z) ∈ closure (A ×ˢ (univ : Set K)) := by
      rw [closure_prod_eq, closure_univ]
      exact ⟨hA, trivial⟩
    obtain ⟨x, hx, hxg⟩ := closure_minimal hcov (hL.isCompact.image hg).isClosed hz
    exact ⟨x, ⟨hx, congrArg Prod.fst hxg⟩, congrArg Prod.snd hxg⟩
  obtain ⟨x, hx, ⟨hxL, hxp⟩, -⟩ :=
    novak_meets (hL.inter (isClosed_singleton.preimage hg.fst)) hF p
  have hcl : (⟨x, hx⟩ : Carrier) ∈ closure B := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    exact hxL
  obtain ⟨C, hc, hcnt, hmem⟩ := (tightness_le_iff
    (X := Carrier) (aleph0_le_tightness _)).mp le_rfl _ _ hcl
  let k : Carrier → K := fun y ↦ (g y.val).1
  refine ⟨k '' C, image_subset_iff.mpr hc, mk_image_le.trans hcnt, ?_⟩
  have he : k ⟨x, hx⟩ = p := hxp
  rw [← he]
  exact image_closure_subset_closure_image (hg.fst.comp continuous_subtypeVal)
    (mem_image_of_mem k hmem)

/-- The principal points in Novák's space. -/
def novakNat (n : ℕ) : Carrier := ⟨pure n, Or.inl (mem_range_self n)⟩

theorem novakNat_open (n : ℕ) : IsOpen ({novakNat n} : Set Carrier) := by
  have he : ({novakNat n} : Set Carrier) = Subtype.val ⁻¹' {pure n} := by
    ext x
    exact Subtype.val_injective.eq_iff.symm
  rw [he]
  exact (isOpen_singleton_pure ℕ n).preimage continuous_subtypeVal

theorem novakNat_dense : DenseRange novakNat := by
  intro x
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  exact closure_mono (show principals ⊆ Subtype.val '' range novakNat by
    rintro _ ⟨n, rfl⟩
    exact ⟨_, mem_range_self n, rfl⟩) (denseRange_pure x.val)

theorem novak_piWeight : piWeight Carrier ≤ ℵ₀ := by
  rw [piWeight_le_iff le_rfl]
  refine ⟨range fun n : ℕ ↦ ({novakNat n} : Set Carrier), ⟨?_, ?_⟩,
    mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨novakNat_open n, singleton_nonempty _⟩
  intro U ho hn
  obtain ⟨_, hm, n, rfl⟩ := dense_iff_inter_open.mp novakNat_dense _ ho hn
  exact ⟨_, mem_range_self n, singleton_subset_iff.mpr hm⟩

assert_standard_axioms novak_spread
assert_standard_axioms novak_tightness
assert_standard_axioms novak_piWeight

end TopologyByExample.Cardinals.Standard
