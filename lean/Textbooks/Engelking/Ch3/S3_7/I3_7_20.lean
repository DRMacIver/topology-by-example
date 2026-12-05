import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_20
import Engelking.Ch2.S2_1.I2_1_D_hereditarily_normal_closed_mappings
import Engelking.Ch3.S3_1.I3_1_6
open Set Topology
namespace Engelking

universe u

/-- The complement of the image of the complement of an open set `U` is open, since the mapping is
closed. This is the open set that will contain the fibre over every point whose fibre lies in `U`. -/
private lemma isOpen_compl_image_compl {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedMapping f) {U : Set X} (hU : IsOpen U) : IsOpen (f '' Uᶜ)ᶜ :=
  (hf.2 _ hU.isClosed_compl).isOpen_compl

/-- If the fibre over `y` lies inside `U`, then `y` lies in the complement of `f '' Uᶜ`. -/
private lemma mem_compl_image_of_fibre_subset {X Y : Type*} {f : X → Y} {U : Set X} {y : Y}
    (h : f ⁻¹' {y} ⊆ U) : y ∈ (f '' Uᶜ)ᶜ := by
  intro hy
  obtain ⟨x, hxU, hxy⟩ := hy
  have e : f x = y := hxy
  exact hxU (h (show x ∈ f ⁻¹' {y} from e))

/-- For disjoint open sets `U` and `V` and a surjective map, the two complements of the images of
the complements are disjoint: a point in both would have a preimage lying in `U ∩ V`. -/
private lemma disjoint_compl_image_compl {X Y : Type*} {f : X → Y} (hs : Function.Surjective f)
    {U V : Set X} (hUV : U ∩ V = ∅) : (f '' Uᶜ)ᶜ ∩ (f '' Vᶜ)ᶜ = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro y ⟨hy1, hy2⟩
  obtain ⟨x, rfl⟩ := hs y
  have h1 : x ∈ U := by
    by_contra h
    exact hy1 ⟨x, h, rfl⟩
  have h2 : x ∈ V := by
    by_contra h
    exact hy2 ⟨x, h, rfl⟩
  exact (Set.eq_empty_iff_forall_notMem.1 hUV) x ⟨h1, h2⟩

/-- If `c` lies in `C`, then the fibre over `c` lies in the full preimage of `C`. -/
private lemma fibre_subset_preimage {X Y : Type*} {f : X → Y} {C : Set Y} {c : Y} (hc : c ∈ C) :
    f ⁻¹' {c} ⊆ f ⁻¹' C := by
  intro x hx
  have e : f x = c := hx
  show f x ∈ C
  rw [e]
  exact hc

/-- Engelking 3.7.20. The property of being a `T₂`-space (Hausdorff) is invariant under perfect
mappings. -/
theorem t2Space_isInvariantOf_perfectMapping :
    IsInvariantOf (T2Space : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM _ hs _
  have hP : IsPerfectMapping f := hM
  obtain ⟨hT2, hf, hfib⟩ := hP
  have : T2Space X := hT2
  constructor
  intro y₁ y₂ hne
  have hAB : f ⁻¹' {y₁} ∩ f ⁻¹' {y₂} = ∅ := by
    rw [Set.eq_empty_iff_forall_notMem]
    rintro x ⟨h1, h2⟩
    have e1 : f x = y₁ := h1
    have e2 : f x = y₂ := h2
    exact hne (e1.symm.trans e2)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    isCompact_isCompact_separated_of_t2Space (hfib y₁) (hfib y₂) hAB
  exact ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, isOpen_compl_image_compl hf hU, isOpen_compl_image_compl hf hV,
    mem_compl_image_of_fibre_subset hAU, mem_compl_image_of_fibre_subset hBV,
    Set.disjoint_iff_inter_eq_empty.2 (disjoint_compl_image_compl hs hUV)⟩

/-- Engelking 3.7.20. The property of being a `T₃`-space (regular, with `T₁`) is invariant under
perfect mappings. -/
theorem t3Space_isInvariantOf_perfectMapping :
    IsInvariantOf (IsRegularSpace : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM hc hs hX
  have hP : IsPerfectMapping f := hM
  obtain ⟨-, hf, hfib⟩ := hP
  have hX' : IsRegularSpace X := hX
  refine ⟨t1Space_of_isClosedMapping_surjective X Y f hf hs hX'.1, ?_⟩
  intro y C hC hyC
  have hAB : f ⁻¹' {y} ∩ f ⁻¹' C = ∅ := by
    rw [Set.eq_empty_iff_forall_notMem]
    rintro x ⟨h1, h2⟩
    have e : f x = y := h1
    have hxC : f x ∈ C := h2
    rw [e] at hxC
    exact hyC hxC
  obtain ⟨U, V, hU, hV, hyU, hCV, hUV⟩ :=
    isCompact_isClosed_separated_of_isRegularSpace hX' (hfib y) (hC.preimage hc) hAB
  refine ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, isOpen_compl_image_compl hf hU, isOpen_compl_image_compl hf hV,
    mem_compl_image_of_fibre_subset hyU, ?_, disjoint_compl_image_compl hs hUV⟩
  intro c hcC
  exact mem_compl_image_of_fibre_subset ((fibre_subset_preimage hcC).trans hCV)

/-- Engelking 3.7.20. The property of being a `T₄`-space (normal, with `T₁`) is invariant under
perfect mappings. -/
theorem t4Space_isInvariantOf_perfectMapping :
    IsInvariantOf (IsNormalSpace : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM _ hs hX
  have hP : IsPerfectMapping f := hM
  exact isNormalSpace_of_isClosedMapping_surjective X Y f hP.2.1 hs hX

/-- Engelking 3.7.20. The property of being a `T₅`-space (hereditarily normal) is invariant under
perfect mappings. -/
theorem t5Space_isInvariantOf_perfectMapping :
    IsInvariantOf (IsT5Space : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM _ hs hX
  have hP : IsPerfectMapping f := hM
  exact isHereditarilyNormal_of_isClosedMapping_surjective X Y f hP.2.1 hs hX

/-- Engelking 3.7.20. The property of being a `T₆`-space (perfectly normal) is invariant under
perfect mappings. -/
theorem t6Space_isInvariantOf_perfectMapping :
    IsInvariantOf (IsT6Space : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM _ hs hX
  have hP : IsPerfectMapping f := hM
  exact isPerfectlyNormal_of_isClosedMapping_surjective X Y f hP.2.1 hs hX

end Engelking
