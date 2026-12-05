import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.8. Let `f` be a closed mapping of a regular space `X` into a space `Y`, and suppose
every fibre `f⁻¹(y)` has the Lindelöf property. Then the preimage under `f` of every subspace `Z` of `Y`
with the Lindelöf property again has the Lindelöf property. -/
theorem isLindelofSpace_preimage_of_isClosedMapping {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsClosedMapping f) (hX : IsRegularSpace X)
    (hfibres : ∀ y : Y, IsLindelofSpace ↥(f ⁻¹' {y}))
    (Z : Set Y) (hZ : IsLindelofSpace ↥Z) :
    IsLindelofSpace ↥(f ⁻¹' Z) := by
  -- Pass to Mathlib's `LindelofSpace` plus the regularity (`T3Space`) clause.
  rw [isLindelofSpace_iff_mathlib]
  have hX3 : T3Space X := isRegularSpace_iff_t3Space.mp hX
  -- Each fibre, and `Z`, is Lindelöf as a set of its ambient space.
  have hfib : ∀ y : Y, IsLindelof (f ⁻¹' {y}) := fun y =>
    isLindelof_iff_lindelofSpace.mpr (isLindelofSpace_iff_mathlib.mp (hfibres y)).2
  have hZL : IsLindelof Z :=
    isLindelof_iff_lindelofSpace.mpr (isLindelofSpace_iff_mathlib.mp hZ).2
  have hmain : IsLindelof (f ⁻¹' Z) := by
    rw [isLindelof_iff_countable_subcover]
    intro ι U hU hcov
    -- For each point `z` of `Z`, countably many `U i` cover the fibre over `z`. Their union `W`
    -- is open, and since `f` is closed, `Y \ f(X \ W)` is an open neighbourhood of `z` whose
    -- preimage lies in `W`.
    have key : ∀ z : Z, ∃ V : Set Y, IsOpen V ∧ (z : Y) ∈ V ∧
        ∃ r : Set ι, r.Countable ∧ f ⁻¹' V ⊆ ⋃ i ∈ r, U i := by
      intro z
      have hfsub : f ⁻¹' {(z : Y)} ⊆ ⋃ i, U i := fun x hx => by
        have hfxZ : f x ∈ Z := by
          rw [show f x = (z : Y) from hx]
          exact z.2
        exact hcov hfxZ
      obtain ⟨r, hrc, hr⟩ := (hfib z).elim_countable_subcover U hU hfsub
      have hWo : IsOpen (⋃ i ∈ r, U i) := isOpen_biUnion fun i _ => hU i
      have hAc : IsClosed (f '' (⋃ i ∈ r, U i)ᶜ) := hf.2 _ hWo.isClosed_compl
      refine ⟨(f '' (⋃ i ∈ r, U i)ᶜ)ᶜ, isOpen_compl_iff.mpr hAc, ?_, r, hrc, ?_⟩
      · intro hmem
        obtain ⟨x, hxW, hfx⟩ := hmem
        exact hxW (hr (show x ∈ f ⁻¹' {(z : Y)} from hfx))
      · intro x hx
        by_contra hxW
        exact hx ⟨x, hxW, rfl⟩
    choose V hVo hzV r hrc hsub using key
    -- The sets `V z` cover `Z`; by Lindelöfness of `Z` countably many suffice.
    have hcovZ : Z ⊆ ⋃ z : Z, V z := fun y hy =>
      mem_iUnion.mpr ⟨⟨y, hy⟩, hzV ⟨y, hy⟩⟩
    obtain ⟨s, hsc, hs⟩ := hZL.elim_countable_subcover (fun z : Z => V z) (fun z => hVo z) hcovZ
    refine ⟨⋃ z ∈ s, r z, hsc.biUnion fun z _ => hrc z, ?_⟩
    intro x hx
    have hfxZ : f x ∈ Z := hx
    obtain ⟨z, hzs, hfxz⟩ := mem_iUnion₂.mp (hs hfxZ)
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hsub z (show x ∈ f ⁻¹' V z from hfxz))
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨z, hzs, hi⟩, hxi⟩
  exact ⟨inferInstance, isLindelof_iff_lindelofSpace.mp hmain⟩

end Engelking
