import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u v

/-- Engelking 3.5.6. Let `A` be a dense subspace of a Hausdorff space `X`, and let `f` be a
continuous map of `X` into an arbitrary space `Y`. If the restriction of `f` to `A`, viewed as a
map of `A` onto the image `f '' A` in `Y`, is a homeomorphism, then the image of `X \ A` is disjoint
from the image of `A`. -/
theorem image_compl_inter_image_eq_empty_of_dense_of_isHomeomorphism_restrict
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {A : Set X} (hA : Dense A) {f : X → Y} (hf : Continuous f)
    (hfA : IsHomeomorphism (Set.MapsTo.restrict f A (f '' A) (mapsTo_image f A))) :
    f '' Aᶜ ∩ f '' A = ∅ := by
  have hH : IsHomeomorph (Set.MapsTo.restrict f A (f '' A) (mapsTo_image f A)) :=
    isHomeomorphism_iff.mp hfA
  rcases Set.eq_empty_or_nonempty (f '' Aᶜ ∩ f '' A) with h | ⟨z, hz⟩
  · exact h
  exfalso
  obtain ⟨⟨x, hxA, rfl⟩, ⟨y, hyA, hxy⟩⟩ := hz
  have hne : x ≠ y := by
    rintro rfl
    exact hxA hyA
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
  -- A point of `A` in `U` is never in `V`.
  have hdisj : ∀ a ∈ A, a ∈ U → a ∉ V := fun a _ haU haV => Set.disjoint_left.mp hUV haU haV
  -- The open set `A ∩ V` of `A` is carried by the homeomorphism to an open set of `f '' A`.
  have hOopen : IsOpen (Subtype.val ⁻¹' V : Set A) := hV.preimage continuous_subtype_val
  obtain ⟨o, ho, hoO⟩ := isOpen_induced_iff.mp (hH.isOpenMap _ hOopen)
  -- Points of `A ∩ V` have their images in `o`.
  have hin : ∀ a (ha : a ∈ A), a ∈ V → f a ∈ o := by
    intro a ha haV
    have h2 : (Set.MapsTo.restrict f A (f '' A) (mapsTo_image f A)) ⟨a, ha⟩ ∈
        Subtype.val ⁻¹' o := by
      rw [hoO]
      exact Set.mem_image_of_mem _ (show (⟨a, ha⟩ : A) ∈ Subtype.val ⁻¹' V from haV)
    exact h2
  -- Conversely, a point of `A` whose image is in `o` lies in `V`, by injectivity.
  have hout : ∀ b (hb : b ∈ A), f b ∈ o → b ∈ V := by
    intro b hb hbo
    have h2 : (Set.MapsTo.restrict f A (f '' A) (mapsTo_image f A)) ⟨b, hb⟩ ∈
        Subtype.val ⁻¹' o := hbo
    rw [hoO] at h2
    obtain ⟨c, hc, hgc⟩ := h2
    have hcb : c = ⟨b, hb⟩ := hH.bijective.1 hgc
    rw [hcb] at hc
    exact hc
  have hfo : f x ∈ o := by
    rw [← hxy]
    exact hin y hyA hyV
  obtain ⟨a, ⟨haU, hao⟩, haA⟩ :=
    hA.inter_open_nonempty (U ∩ f ⁻¹' o) (hU.inter (hf.isOpen_preimage o ho)) ⟨x, hxU, hfo⟩
  exact hdisj a haA haU (hout a haA hao)

end Engelking
