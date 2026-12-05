import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_1.I2_1_11
import Engelking.Ch2.S2_1.I2_1_13
import Engelking.Ch2.S2_1.I2_1_15
open Set Topology
namespace Engelking

/-- Preimages under a combination of a finite family: `g⁻¹ V` is the union of the pieces
`f_i⁻¹ V` transported into `X`. -/
private theorem preimage_isCombination_eq_iUnion {k : ℕ} {X Y : Type*} {A : Fin k → Set X}
    (hA : IsCover A) {f : ∀ i, A i → Y} {g : X → Y} (hg : IsCombination A f g) (V : Set Y) :
    g ⁻¹' V = ⋃ i, Subtype.val '' (f i ⁻¹' V) := by
  ext x
  simp only [mem_preimage, mem_iUnion, mem_image]
  constructor
  · intro hx
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hA x
    refine ⟨i, ⟨x, hi⟩, ?_, rfl⟩
    show f i ⟨x, hi⟩ ∈ V
    rw [← hg i ⟨x, hi⟩]
    exact hx
  · rintro ⟨i, y, hy, rfl⟩
    rw [hg i y]
    exact hy

/-- Engelking 3.7.8. Let `X` be a Hausdorff space covered by finitely many closed sets `A i`, and
let `f i : A i → Y` be compatible perfect mappings. If `g : X → Y` is the combination of the `f i`,
then `g` is a perfect mapping. -/
theorem isPerfectMapping_combination_of_isClosedCover {k : ℕ} {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {A : Fin k → Set X} (hA : IsClosedCover A)
    (f : ∀ i, A i → Y) (hf : ∀ i, IsPerfectMapping (f i)) (hc : AreCompatible A f)
    (g : X → Y) (hg : IsCombination A f g) :
    IsPerfectMapping g := by
  have hlf : LocallyFiniteFamily A := locallyFiniteFamily_iff.2 (locallyFinite_of_finite A)
  have hlfr : LocallyFiniteFamily (fun i => Set.range (f i)) :=
    locallyFiniteFamily_iff.2 (locallyFinite_of_finite _)
  have hgc : Continuous g :=
    continuous_of_isCombination_of_locallyFinite_closedCover hA hlf f (fun i => (hf i).continuous)
      hc hg
  have hcl : IsClosedMapping g :=
    isClosedMapping_of_isCombination_of_forall_isClosedMapping_locallyFinite_range hA.1 f hc
      (fun i => (hf i).2.1) hlfr hg hgc
  have hfib : ∀ y : Y, IsCompact (g ⁻¹' {y}) := by
    intro y
    rw [preimage_isCombination_eq_iUnion hA.1 hg {y}]
    exact isCompact_iUnion fun i => ((hf i).2.2 y).image continuous_subtype_val
  exact ⟨inferInstance, hcl, hfib⟩

/-- Engelking 3.7.8. Let `X` be a Hausdorff space covered by finitely many open sets `A i`, and
let `f i : A i → Y` be compatible perfect mappings. If `g : X → Y` is the combination of the `f i`,
then `g` is a perfect mapping. -/
theorem isPerfectMapping_combination_of_isOpenCover {k : ℕ} {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {A : Fin k → Set X} (hA : IsOpenCover A)
    (f : ∀ i, A i → Y) (hf : ∀ i, IsPerfectMapping (f i)) (hc : AreCompatible A f)
    (g : X → Y) (hg : IsCombination A f g) :
    IsPerfectMapping g := by
  have hlfr : LocallyFiniteFamily (fun i => Set.range (f i)) :=
    locallyFiniteFamily_iff.2 (locallyFinite_of_finite _)
  have hgc : Continuous g := by
    refine continuous_def.2 fun V hV => ?_
    rw [preimage_isCombination_eq_iUnion hA.1 hg V]
    exact isOpen_iUnion fun i =>
      (IsOpen.isOpenMap_subtype_val (hA.2 i)) _ ((hf i).continuous.isOpen_preimage V hV)
  have hcl : IsClosedMapping g :=
    isClosedMapping_of_isCombination_of_forall_isClosedMapping_locallyFinite_range hA.1 f hc
      (fun i => (hf i).2.1) hlfr hg hgc
  have hfib : ∀ y : Y, IsCompact (g ⁻¹' {y}) := by
    intro y
    rw [preimage_isCombination_eq_iUnion hA.1 hg {y}]
    exact isCompact_iUnion fun i => ((hf i).2.2 y).image continuous_subtype_val
  exact ⟨inferInstance, hcl, hfib⟩

end Engelking
