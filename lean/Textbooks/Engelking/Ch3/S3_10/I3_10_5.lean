import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_10
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.10.5. If a countably compact space `X` is mapped continuously onto a Hausdorff space `Y`,
then `Y` is countably compact. -/
theorem isCountablyCompactSpace_of_continuous_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : T2Space Y)
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    IsCountablyCompactSpace Y := by
  refine ⟨hY, ?_⟩
  intro 𝒰 hcount hopen hcov
  -- Pull the cover back along `f`: the preimages of the members of `𝒰` form a countable open cover of `X`.
  let φ : Set Y → Set X := fun U => f ⁻¹' U
  have hinj : Function.Injective φ := Function.Surjective.preimage_injective hsurj
  have hcountX : (φ '' 𝒰).Countable := hcount.image φ
  have hopenX : ∀ W ∈ φ '' 𝒰, IsOpen W := by
    rintro _ ⟨U, hU, rfl⟩
    exact (hopen U hU).preimage hf
  have hcovX : ⋃₀ (φ '' 𝒰) = univ := by
    apply eq_univ_of_forall
    intro x
    have hfx : f x ∈ ⋃₀ 𝒰 := by rw [hcov]; trivial
    obtain ⟨U, hU, hfxU⟩ := hfx
    exact mem_sUnion.mpr ⟨φ U, ⟨U, hU, rfl⟩, hfxU⟩
  -- Countable compactness of `X` gives a finite subfamily covering `X`.
  obtain ⟨𝒱, h𝒱sub, h𝒱fin, h𝒱cov⟩ := hX.2 (φ '' 𝒰) hcountX hopenX hcovX
  -- Pull that finite subfamily back to a finite subfamily of `𝒰`; the injectivity of `φ` makes this finite.
  refine ⟨{U | U ∈ 𝒰 ∧ φ U ∈ 𝒱}, ?_, ?_, ?_⟩
  · exact fun U hU => hU.1
  · exact (h𝒱fin.preimage hinj.injOn).subset (fun U hU => hU.2)
  · -- Surjectivity transfers the cover of `X` down to a cover of `Y`.
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    have hx : x ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; trivial
    obtain ⟨W, hW, hxW⟩ := hx
    obtain ⟨U, hU, rfl⟩ := h𝒱sub hW
    exact mem_sUnion.mpr ⟨U, ⟨hU, hW⟩, hxW⟩

end Engelking
