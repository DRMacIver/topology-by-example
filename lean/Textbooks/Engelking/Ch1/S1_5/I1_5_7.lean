import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_3.I1_3_6
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.7. For every regular space `X`, the weight `w(X)` is at most `2` raised to the
density `d(X)` (the book writes `exp d(X)` for this power). -/
theorem weight_le_two_pow_density_of_isRegularSpace (X : Type u) [TopologicalSpace X]
    (hX : IsRegularSpace X) :
    weight X ≤ (2 : Cardinal.{u}) ^ density X := by
  -- Regularity in Mathlib's form.
  have hR : RegularSpace X := (isRegularSpace_iff.1 hX).2
  -- Fix a dense set `A` with `|A| = d(X)`.
  obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
  -- The candidate base: the interiors of closures of subsets of `A`.
  have hbase : IsBase ((fun B : Set X => interior (closure B)) '' Set.powerset A) := by
    rw [isBase_iff_forall_isNbhd]
    refine ⟨?_, ?_⟩
    · rintro _ ⟨B, -, rfl⟩
      exact isOpen_interior
    · intro x V hV
      obtain ⟨hVo, hxV⟩ := hV
      -- Regularity gives an open `t ∋ x` with `closure t ⊆ V`.
      obtain ⟨W, hWn, hWc, hWV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem_nhds hxV)
      obtain ⟨t, htW, hto, hxt⟩ := mem_nhds_iff.1 hWn
      have hcl : closure t ⊆ V := (closure_minimal htW hWc).trans hWV
      -- Density: `t ⊆ closure (t ∩ A)`, so `t ⊆ interior (closure (t ∩ A))`.
      have hsub1 : t ⊆ interior (closure (t ∩ A)) :=
        interior_maximal (hAd.open_subset_closure_inter hto) hto
      have hsub2 : interior (closure (t ∩ A)) ⊆ V :=
        (interior_subset.trans (closure_mono inter_subset_left)).trans hcl
      exact ⟨interior (closure (t ∩ A)), ⟨t ∩ A, mem_powerset inter_subset_right, rfl⟩,
        hsub1 hxt, hsub2⟩
  rw [weight_le_iff]
  refine ⟨_, hbase, ?_⟩
  -- Counting: the family has at most `2 ^ |A|` members.
  calc Cardinal.mk ((fun B : Set X => interior (closure B)) '' Set.powerset A)
      ≤ Cardinal.mk (Set.powerset A) := Cardinal.mk_image_le
    _ = (2 : Cardinal.{u}) ^ Cardinal.mk A := Cardinal.mk_powerset A
    _ = (2 : Cardinal.{u}) ^ density X := by rw [hAc]

end Engelking
