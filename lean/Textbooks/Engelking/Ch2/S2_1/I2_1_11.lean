import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.1.11. Gluing continuous maps: if an open cover `{U_s}` of a space `X` carries a
family of compatible continuous maps `f_s : U_s → Y`, then every combination `g` of the family
(a map `X → Y` agreeing with `f_s` on each `U_s`) is continuous. -/
theorem continuous_of_isCombination_of_isOpenCover {S : Type u} {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {U : S → Set X} (hU : IsOpenCover U) (f : ∀ s, U s → Y)
    (hf : ∀ s, Continuous (f s)) (hcomp : AreCompatible U f)
    {g : X → Y} (hg : IsCombination U f g) :
    Continuous g := by
  -- Compatibility is already encoded in `hg`, so it is not needed for this argument.
  have _ := hcomp
  -- It suffices to show that preimages of open sets are open. The preimage of an open `V` is the
  -- union over `s` of the images of `f_s⁻¹(V)`, each of which is open in `U_s`, hence in `X`.
  refine continuous_def.2 fun V hV => ?_
  have key : g ⁻¹' V = ⋃ s, Subtype.val '' (f s ⁻¹' V) := by
    ext x
    simp only [mem_preimage, mem_iUnion, mem_image]
    constructor
    · intro hx
      have hxU : x ∈ ⋃ s, U s := by rw [hU.1]; trivial
      obtain ⟨s, hxs⟩ := mem_iUnion.1 hxU
      refine ⟨s, ⟨x, hxs⟩, ?_, rfl⟩
      show f s ⟨x, hxs⟩ ∈ V
      rw [← hg s ⟨x, hxs⟩]
      exact hx
    · rintro ⟨s, y, hy, rfl⟩
      rw [hg s y]
      exact hy
  rw [key]
  exact isOpen_iUnion fun s =>
    (IsOpen.isOpenMap_subtype_val (hU.2 s)) _ ((hf s).isOpen_preimage V hV)

end Engelking
