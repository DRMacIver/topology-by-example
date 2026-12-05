import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_2.I3_2_1
import Engelking.Ch3.S3_5.I3_5_4

open Set Topology

namespace Engelking

universe u

/-- A homeomorphism between compactifications that respects the embeddings carries the closure of each
image set to the closure of the image set in the other compactification, so disjointness is preserved. -/
private theorem disjoint_closure_image_iff_of_equiv {X : Type u} [TopologicalSpace X]
    (K₁ K₂ : Compactification X) (f : K₁.Y ≃ₜ K₂.Y) (hf : ∀ x, f (K₁.c x) = K₂.c x) (A B : Set X) :
    Disjoint (closure (K₁.c '' A)) (closure (K₁.c '' B)) ↔
      Disjoint (closure (K₂.c '' A)) (closure (K₂.c '' B)) := by
  have key : ∀ S : Set X, closure (K₂.c '' S) = f '' closure (K₁.c '' S) := by
    intro S
    have h1 : K₂.c '' S = f '' (K₁.c '' S) := by
      rw [Set.image_image]
      exact Set.image_congr fun x _ => (hf x).symm
    rw [h1, f.image_closure]
  rw [key A, key B]
  exact (Set.disjoint_image_iff f.injective).symm

/-- If every pair of closed sets of `X` whose images have disjoint closures in `K₁` also has disjoint
closures in `K₂`, then `K₁ ≤ K₂` in the order of compactifications. The continuous map is obtained by
extending `c₁ ∘ c₂⁻¹` from the dense set `c₂(X)` to `c₂X`, using Theorem 3.2.1. -/
private theorem compactificationLE_of_disjoint_closure {X : Type u} [TopologicalSpace X]
    (K₁ K₂ : Compactification X)
    (h : ∀ A B : Set X, IsClosed A → IsClosed B →
      closure (K₁.c '' A) ∩ closure (K₁.c '' B) = ∅ →
        closure (K₂.c '' A) ∩ closure (K₂.c '' B) = ∅) :
    CompactificationLE K₁ K₂ := by
  obtain ⟨g, hgdef⟩ : ∃ g : Set.range K₂.c → K₁.Y,
      ∀ a, g a = K₁.c (K₂.isEmbedding.toHomeomorph.symm a) := ⟨_, fun _ => rfl⟩
  have hg : Continuous g := by
    have : g = fun a => K₁.c (K₂.isEmbedding.toHomeomorph.symm a) := funext hgdef
    rw [this]
    exact K₁.isEmbedding.continuous.comp K₂.isEmbedding.toHomeomorph.symm.continuous
  have hgx : ∀ x : X, g ⟨K₂.c x, Set.mem_range_self x⟩ = K₁.c x := by
    intro x
    rw [hgdef, Topology.IsEmbedding.toHomeomorph_symm_apply]
  have pre : ∀ B : Set K₁.Y, Subtype.val '' (g ⁻¹' B) = K₂.c '' (K₁.c ⁻¹' B) := by
    intro B
    ext y
    constructor
    · rintro ⟨⟨a, ha⟩, hgB, rfl⟩
      obtain ⟨x, rfl⟩ := ha
      refine ⟨x, ?_, rfl⟩
      show K₁.c x ∈ B
      rw [← hgx x]
      exact hgB
    · rintro ⟨x, hxB, rfl⟩
      refine ⟨⟨K₂.c x, Set.mem_range_self x⟩, ?_, rfl⟩
      show g ⟨K₂.c x, Set.mem_range_self x⟩ ∈ B
      rw [hgx x]
      exact hxB
  have hcond : ∀ B₁ B₂ : Set K₁.Y, IsClosed B₁ → IsClosed B₂ → Disjoint B₁ B₂ →
      Disjoint (closure (Subtype.val '' (g ⁻¹' B₁))) (closure (Subtype.val '' (g ⁻¹' B₂))) := by
    intro B₁ B₂ hB₁ hB₂ hdisj
    rw [pre B₁, pre B₂]
    have hsub : ∀ B : Set K₁.Y, IsClosed B → closure (K₁.c '' (K₁.c ⁻¹' B)) ⊆ B :=
      fun B hB => closure_minimal (Set.image_preimage_subset _ _) hB
    have hd : Disjoint (closure (K₁.c '' (K₁.c ⁻¹' B₁))) (closure (K₁.c '' (K₁.c ⁻¹' B₂))) :=
      Disjoint.mono (hsub B₁ hB₁) (hsub B₂ hB₂) hdisj
    exact (disjoint_iff_inter_eq_empty).mpr
      (h _ _ (hB₁.preimage K₁.isEmbedding.continuous) (hB₂.preimage K₁.isEmbedding.continuous)
        (Set.disjoint_iff_inter_eq_empty.mp hd))
  obtain ⟨C, hC, hCg⟩ := (Engelking.isContinuouslyExtendable_iff_disjoint_closures_preimage
    (Set.range K₂.c) K₂.dense g hg (Compactification.isCompactSpace_Y K₁)).2 hcond
  unfold CompactificationLE
  refine ⟨C, hC, fun x => ?_⟩
  exact (congrFun hCg ⟨K₂.c x, Set.mem_range_self x⟩).trans (hgx x)

/-- Engelking 3.5.5. Two compactifications of a space are equivalent exactly when, for every pair of closed
subsets of the space, the closures of their images in the first compactification are disjoint precisely when
the closures of their images in the second compactification are disjoint. -/
theorem compactificationEquiv_iff_disjoint_closure_images {X : Type u} [TopologicalSpace X]
    (K₁ K₂ : Compactification X) :
    CompactificationEquiv K₁ K₂ ↔
      ∀ A B : Set X, IsClosed A → IsClosed B →
        (closure (K₁.c '' A) ∩ closure (K₁.c '' B) = ∅ ↔
          closure (K₂.c '' A) ∩ closure (K₂.c '' B) = ∅) := by
  constructor
  · intro hE A B _ _
    unfold CompactificationEquiv at hE
    obtain ⟨f, hf⟩ := hE
    rw [← Set.disjoint_iff_inter_eq_empty, ← Set.disjoint_iff_inter_eq_empty]
    exact disjoint_closure_image_iff_of_equiv K₁ K₂ f hf A B
  · intro h
    have h12 : CompactificationLE K₁ K₂ :=
      compactificationLE_of_disjoint_closure K₁ K₂ (fun A B hA hB => (h A B hA hB).mp)
    have h21 : CompactificationLE K₂ K₁ :=
      compactificationLE_of_disjoint_closure K₂ K₁ (fun A B hA hB => (h A B hA hB).mpr)
    exact (compactificationEquiv_iff_le_and_ge K₁ K₂).mpr ⟨h12, h21⟩

end Engelking
