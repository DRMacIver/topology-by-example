import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_15
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.1.D.finite-m-base-subset. Where the weight is a finite cardinal `m`, a base of
minimal size (cardinality equal to the weight) is contained in every base of the space. This is
the finite case of the argument for 1.1.15. -/
theorem base_subset_of_card_eq_weight_of_weight_le_natCast {X : Type u} [TopologicalSpace X]
    {m : ℕ} (hw : weight X ≤ (m : Cardinal.{u})) {B₁ B : Set (Set X)}
    (hB₁ : IsBase B₁) (hB : IsBase B) (hcard : Cardinal.mk B₁ = weight X) :
    B₁ ⊆ B := by
  -- The minimal base is finite, since its size is the weight, which is at most `m`.
  have hwfin : Cardinal.mk B₁ < Cardinal.aleph0 := by
    rw [hcard]
    exact lt_of_le_of_lt hw Cardinal.natCast_lt_aleph0
  have hB₁fin : B₁.Finite := Cardinal.lt_aleph0_iff_set_finite.1 hwfin
  intro U hU
  -- Step A: some point of `U` is covered by no other member of `B₁` lying inside `U`.
  have hA : ∃ x ∈ U, ∀ W ∈ B₁, x ∈ W → W ⊆ U → W = U := by
    by_contra hcon
    push Not at hcon
    -- Otherwise `B₁ \ {U}` is still a base, which is too small to be minimal.
    have hbase : IsBase (B₁ \ {U} : Set (Set X)) := by
      rw [isBase_iff_forall_isNbhd]
      refine ⟨fun W hW => (isBase_iff_forall_isNbhd.1 hB₁).1 W hW.1, ?_⟩
      rintro x V ⟨hV, hxV⟩
      obtain ⟨W, hW, hxW, hWV⟩ := (isBase_iff_forall_isNbhd.1 hB₁).2 x V ⟨hV, hxV⟩
      by_cases hWU : W = U
      · rw [hWU] at hxW hWV
        obtain ⟨W', hW'B, hxW', hW'U, hne⟩ := hcon x hxW
        exact ⟨W', ⟨hW'B, hne⟩, hxW', hW'U.trans hWV⟩
      · exact ⟨W, ⟨hW, hWU⟩, hxW, hWV⟩
    have hlt : Cardinal.mk ↥(B₁ \ {U} : Set (Set X)) < Cardinal.mk ↥B₁ := by
      have hd : (B₁ \ {U} : Set (Set X)).Finite := hB₁fin.subset sdiff_subset
      have : Finite ↥B₁ := hB₁fin.to_subtype
      have : Finite ↥(B₁ \ {U} : Set (Set X)) := hd.to_subtype
      rw [← Nat.cast_card, ← Nat.cast_card, Nat.card_coe_set_eq, Nat.card_coe_set_eq]
      exact_mod_cast Set.ncard_sdiff_singleton_lt_of_mem hU hB₁fin
    have hle := weight_le_mk hbase
    rw [hcard] at hlt
    exact absurd hle (not_le.2 hlt)
  obtain ⟨x, hxU, hx⟩ := hA
  have hUopen : IsOpen U := (isBase_iff_forall_isNbhd.1 hB₁).1 U hU
  obtain ⟨V, hVB, hxV, hVU⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x U ⟨hUopen, hxU⟩
  have hVopen : IsOpen V := (isBase_iff_forall_isNbhd.1 hB).1 V hVB
  obtain ⟨W, hWB₁, hxW, hWV⟩ := (isBase_iff_forall_isNbhd.1 hB₁).2 x V ⟨hVopen, hxV⟩
  have hWU : W = U := hx W hWB₁ hxW (hWV.trans hVU)
  rw [hWU] at hWV
  have hVeq : V = U := Subset.antisymm hVU hWV
  rw [← hVeq]
  exact hVB

end Engelking
