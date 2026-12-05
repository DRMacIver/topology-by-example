import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_20
import Engelking.Ch3.S3_10.I3_10_5
import Engelking.Ch3.S3_10.I3_10_9
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.10. The property of being countably compact is a perfect property: it is both an
invariant and an inverse invariant of perfect mappings, so the class of countably compact spaces is
a perfect class. -/
theorem isPerfectProperty_isCountablyCompactSpace :
    IsPerfectProperty (IsCountablyCompactSpace : SpaceProperty.{u}) := by
  unfold IsPerfectProperty
  refine ⟨?_, ?_⟩
  · -- Invariance: a perfect image of a countably compact space is countably compact (3.10.5),
    -- and the image is Hausdorff by 3.7.20.
    intro X Y _ _ f hM hc hs hX
    have hY2 : T2Space Y := t2Space_isInvariantOf_perfectMapping X Y f hM hc hs hX.1
    exact isCountablyCompactSpace_of_continuous_surjective hX hY2 f hc hs
  · -- Inverse invariance: the domain is Hausdorff since `f` is perfect. For a countable open cover
    -- `U` of `X`, the fibres are compact, so each fibre lies in a finite union of the `U i`.
    -- The sets `V T`, indexed by finite sets `T` of indices, form a countable open cover of `Y`
    -- (the argument of 3.10.9 applied to all of `Y`), and a finite subcover of it yields a
    -- finite subcover of `U`.
    intro X Y _ _ f hM hc hs hY
    have hP : IsPerfectMapping f := hM
    obtain ⟨hT2, hcl, hfib⟩ := hP
    have hYc : IsCountablyCompact (univ : Set Y) :=
      (isCountablyCompactSpace_iff.1 hY).2.isCountablyCompact_univ
    refine isCountablyCompactSpace_iff.2 ⟨hT2, ⟨?_⟩⟩
    refine isCountablyCompact_iff_countable_open_cover.2 fun U hUo hcov => ?_
    -- `UT T` is the union of the sets `U i` over a finite set `T` of indices.
    let UT : Finset ℕ → Set X := fun T => ⋃ i ∈ T, U i
    have hUTo : ∀ T, IsOpen (UT T) := fun T => isOpen_biUnion fun i _ => hUo i
    -- Each fibre is compact, so it lies in some `UT T`.
    have hfiber : ∀ y : Y, ∃ T : Finset ℕ, f ⁻¹' {y} ⊆ UT T := by
      intro y
      have hsub : f ⁻¹' {y} ⊆ ⋃ i, U i := fun x _ => hcov (mem_univ x)
      exact (hfib y).elim_finite_subcover U hUo hsub
    choose Tf hTf using hfiber
    -- The sets `Y \ f(X \ UT T)` are open, and they cover `Y`.
    let V : Finset ℕ → Set Y := fun T => (f '' (UT T)ᶜ)ᶜ
    have hVo : ∀ T, IsOpen (V T) := fun T =>
      isOpen_compl_iff.mpr (hcl.2 _ (hUTo T).isClosed_compl)
    have hVcov : (univ : Set Y) ⊆ ⋃ T, V T := by
      intro y _
      refine mem_iUnion.mpr ⟨Tf y, ?_⟩
      rintro ⟨x, hx, hfx⟩
      have e : f x = y := hfx
      exact hx (hTf y (show x ∈ f ⁻¹' {y} from e))
    -- Countable compactness of `Y` gives finitely many `T`; their union `S` covers `X`.
    obtain ⟨𝒯, h𝒯⟩ := hYc.elim_finite_subcover hVo hVcov
    refine ⟨𝒯.sup id, ?_⟩
    have hTS : ∀ T ∈ 𝒯, T ⊆ 𝒯.sup id := fun T hT => Finset.le_sup (f := id) hT
    intro x _
    obtain ⟨T, hT𝒯, hfxV⟩ := mem_iUnion₂.mp (h𝒯 (mem_univ (f x)))
    have hxT : x ∈ UT T := by
      by_contra hxT
      exact hfxV ⟨x, hxT, rfl⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxT
    exact mem_iUnion₂.mpr ⟨i, hTS T hT𝒯 hi, hxi⟩

end Engelking
