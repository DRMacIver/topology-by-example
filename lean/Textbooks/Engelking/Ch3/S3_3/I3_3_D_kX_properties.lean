import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_10
import Engelking.Ch3.S3_3.I3_3_21
open Set Topology
namespace Engelking

universe u v

/-- A map from a compact subspace `A` of `X` into `kX` is continuous: a set closed in `kX` meets the
compact subspace `A` in a set closed in `A`. -/
private theorem continuous_mk_restrict {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsCompactSpace ↥A) : Continuous (fun a : ↥A => KX.mk a.1) := by
  refine continuous_iff_isClosed.2 fun C hC => ?_
  exact KX.isClosed_iff.1 hC A hA

/-- Points of the image of `A` under `KX.mk` have their underlying point in `A`. -/
private theorem toX_mem_of_mem_mk_image {X : Type u} [TopologicalSpace X] {A : Set X} {y : KX X}
    (hy : y ∈ (KX.mk '' A : Set (KX X))) : KX.toX y ∈ A := by
  obtain ⟨x, hx, hxy⟩ := hy
  rw [← hxy]
  exact hx

/-- For a compact subspace `A`, the identity between `A` (with the topology of `X`) and its image in
`kX` (with the topology of `kX`) is a homeomorphism. The two topologies on `A` agree. -/
private def homeoMkImage {X : Type u} [TopologicalSpace X] {A : Set X} (hA : IsCompactSpace ↥A) :
    ↥A ≃ₜ ↥(KX.mk '' A : Set (KX X)) :=
  Homeomorph.mk
    { toFun := fun a => ⟨KX.mk a.1, a.1, a.2, rfl⟩
      invFun := fun y => ⟨KX.toX y.1, toX_mem_of_mem_mk_image y.2⟩
      left_inv := fun _ => Subtype.ext rfl
      right_inv := fun _ => Subtype.ext rfl }
    (Continuous.subtype_mk (continuous_mk_restrict hA) fun a => Set.mem_image_of_mem KX.mk a.2)
    (Continuous.subtype_mk (KX.continuous_toX.comp continuous_subtype_val)
      fun y => toX_mem_of_mem_mk_image y.2)

/-- Engelking 3.3.D.kX-properties. The compact subspaces of `kX` are the compact subspaces of `X`:
if `A ⊆ X` is a compact subspace of `X`, then its image in `kX` is a compact subspace of `kX`. -/
theorem KX.isCompactSpace_mk_image {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsCompactSpace ↥A) : IsCompactSpace ↥(KX.mk '' A : Set (KX X)) :=
  have : T2Space ↥A := (isCompactSpace_iff.1 hA).1
  have : CompactSpace ↥A := (isCompactSpace_iff.1 hA).2
  isCompactSpace_iff.2 ⟨(homeoMkImage hA).symm.isEmbedding.t2Space,
    Function.Surjective.compactSpace (homeoMkImage hA).continuous (homeoMkImage hA).surjective⟩

/-- Engelking 3.3.D.kX-properties. Conversely, every compact subspace of `kX` is a compact subspace
of `X` (uses Hausdorffness of `X`, the standing assumption of the section). -/
theorem KX.isCompactSpace_toX_image {X : Type u} [TopologicalSpace X] [T2Space X]
    {Z : Set (KX X)} (hZ : IsCompactSpace ↥Z) : IsCompactSpace ↥(KX.toX '' Z : Set X) := by
  have hc : IsCompact Z := isCompact_iff_compactSpace.2 hZ.2
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 (hc.image KX.continuous_toX)⟩

/-- Engelking 3.3.D.kX-properties. For a compact subspace `A` of `X`, the topology that `A` inherits
from `X` coincides with the topology it inherits from `kX`: the identity map from `A` (with the
topology of `X`) to the corresponding subset of `kX` is a homeomorphism. -/
theorem KX.isHomeomorph_mk_image_subtype {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsCompactSpace ↥A) :
    IsHomeomorph (fun a : ↥A => (⟨KX.mk a.1, a.1, a.2, rfl⟩ : ↥(KX.mk '' A : Set (KX X)))) :=
  (homeoMkImage hA).isHomeomorph

/-- Engelking 3.3.D.kX-properties. The topology of `kX` is finer than the topology of `X`: every open
set of `X` is open in `kX`. -/
theorem KX.isOpen_preimage_toX {X : Type u} [TopologicalSpace X] {U : Set X} (hU : IsOpen U) :
    IsOpen (KX.toX ⁻¹' U : Set (KX X)) :=
  hU.preimage KX.continuous_toX

/-- Engelking 3.3.D.kX-properties. For Hausdorff `X`, the space `kX` is Hausdorff. -/
theorem KX.t2Space {X : Type u} [TopologicalSpace X] [T2Space X] : T2Space (KX X) :=
  T2Space.of_injective_continuous (X := KX X) (Y := X) (fun _ _ h => h) KX.continuous_toX

/-- Engelking 3.3.D.kX-properties. The identity mapping `κ_X : kX → X` is continuous. -/
theorem KX.continuous_toX_restated {X : Type u} [TopologicalSpace X] :
    Continuous (KX.toX : KX X → X) :=
  KX.continuous_toX

/-- A compact subspace in the sense of `𝒵(X)` (nonempty, compact) is a compact space. -/
private theorem compact_of_mem_nonemptyCompactFamily {X : Type u} [TopologicalSpace X] {Z : Set X}
    (h : Z ∈ nonemptyCompactFamily X) : IsCompactSpace ↥Z :=
  h.2

/-- The quotient mapping `X̃ → kX`: the fold mapping followed by the identity `X → kX`. -/
private def foldKX (X : Type u) [TopologicalSpace X] : Xtilde X → KX X :=
  fun p => KX.mk (Xtilde.fold X p)

/-- Engelking 3.3.D.kX-properties. For Hausdorff `X`, the space `kX` is a k-space. -/
theorem KX.isKSpace {X : Type u} [TopologicalSpace X] [T2Space X] : IsKSpace (KX X) := by
  refine ⟨KX.t2Space, Xtilde X, inferInstance, foldKX X, ?_, ?_⟩
  · -- The summands of `X̃` are compact open pieces, which gives local compactness.
    intro p
    have hc : IsCompactSpace ↥p.1.1 := compact_of_mem_nonemptyCompactFamily p.1.2
    have hK : IsCompact (Sigma.mk p.1 '' univ : Set (Xtilde X)) := by
      have := (isCompactSpace_iff.1 hc).2
      exact isCompact_univ.image continuous_sigmaMk
    refine ⟨Sigma.mk p.1 '' univ, ⟨?_, ⟨p.2, mem_univ _, rfl⟩⟩, ?_⟩
    · exact (isOpenMap_sigmaMk univ isOpen_univ)
    · rw [hK.isClosed.closure_eq]
      exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hK⟩
  · have hcont : Continuous (foldKX X) :=
      continuous_sigma fun Z => continuous_mk_restrict (compact_of_mem_nonemptyCompactFamily Z.2)
    refine isQuotientMapping_iff.2 ⟨hcont, ⟨isCoinducing_iff.2 ?_, ?_⟩⟩
    · intro V
      constructor
      · intro hV
        rw [← isClosed_compl_iff]
        -- `V` is open in `kX` once its complement meets every compact subspace in a closed set.
        refine KX.isClosed_iff.2 fun Z hZ => ?_
        have hopen : IsOpen (Subtype.val ⁻¹' V : Set ↥Z) := by
          by_cases hne : Z.Nonempty
          · exact hV.preimage (continuous_sigmaMk (i := (⟨Z, ⟨hne, hZ⟩⟩ : ↥(nonemptyCompactFamily X))))
          · have hsub : (Subtype.val ⁻¹' V : Set ↥Z) = ∅ := by
              ext x
              exact (hne ⟨x.1, x.2⟩).elim
            rw [hsub]
            exact isOpen_empty
        exact hopen.isClosed_compl
      · intro hV
        exact hV.preimage hcont
    · intro y
      have hmem : ({KX.toX y} : Set X) ∈ nonemptyCompactFamily X :=
        ⟨Set.singleton_nonempty _,
          isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_singleton⟩⟩
      exact ⟨⟨⟨{KX.toX y}, hmem⟩, ⟨KX.toX y, rfl⟩⟩, rfl⟩

/-- Engelking 3.3.D.kX-properties. For Hausdorff `X` and `Y` and a continuous mapping `f : X → Y`, the
mapping `kf : kX → kY`, sending `x ∈ kX` to `f(x) ∈ kY`, is continuous. -/
theorem KX.continuous_kf {X : Type u} [TopologicalSpace X] [T2Space X]
    {Y : Type v} [TopologicalSpace Y] [T2Space Y] {f : X → Y} (hf : Continuous f) :
    Continuous (fun x : KX X => KX.mk (f (KX.toX x)) : KX X → KX Y) := by
  refine continuous_iff_isClosed.2 fun C hC => KX.isClosed_iff.2 fun Z hZ => ?_
  have hfZ : IsCompactSpace ↥(f '' Z) :=
    isCompactSpace_iff.2 ⟨inferInstance,
      isCompact_iff_compactSpace.1 ((isCompact_iff_compactSpace.2 hZ.2).image hf)⟩
  have hcl : IsClosed (Subtype.val ⁻¹' C : Set ↥(f '' Z)) := KX.isClosed_iff.1 hC (f '' Z) hfZ
  have hh : Continuous (fun z : ↥Z => (⟨f z.1, Set.mem_image_of_mem f z.2⟩ : ↥(f '' Z))) :=
    Continuous.subtype_mk (hf.comp continuous_subtype_val) fun z => Set.mem_image_of_mem f z.2
  exact hcl.preimage hh

/-- Engelking 3.3.D.kX-properties. For Hausdorff `X` and `Y` and a continuous mapping `f : X → Y`, the
mapping `kf` satisfies `f ∘ κ_X = κ_Y ∘ kf`, where `κ_X`, `κ_Y` are the identity mappings `kX → X`,
`kY → Y`. -/
theorem KX.comp_toX_eq_toX_comp_kf {X : Type u} [TopologicalSpace X] [T2Space X]
    {Y : Type v} [TopologicalSpace Y] [T2Space Y] {f : X → Y} (hf : Continuous f) (x : KX X) :
    f (KX.toX x) = KX.toX (KX.mk (f (KX.toX x)) : KX Y) := by
  have _hf := hf
  rfl

end Engelking
