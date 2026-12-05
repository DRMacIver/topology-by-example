import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_3.I5_3_1
open Set Topology Filter
namespace Engelking

universe u

/-- Helper: in an irreducible cover, every index `i` has a point lying in `W i` and in no other member. -/
private theorem exists_point_only_in {ι : Type*} {X : Type u} [TopologicalSpace X] {W : ι → Set X}
    (hirr : IsIrreducibleCover W) (i : ι) : ∃ p : X, p ∈ W i ∧ ∀ j, j ≠ i → p ∉ W j := by
  obtain ⟨hcov, hS⟩ := hirr
  have hne : ({i}ᶜ : Set ι) ≠ univ := fun h => by
    have hi : i ∈ ({i}ᶜ : Set ι) := by rw [h]; exact mem_univ i
    exact hi (mem_singleton i)
  have hnot := hS _ hne
  rw [Ne, eq_univ_iff_forall, not_forall] at hnot
  obtain ⟨p, hp⟩ := hnot
  have hnot' : ∀ j, j ≠ i → p ∉ W j := fun j hj hpj =>
    hp (mem_iUnion₂.2 ⟨j, mem_compl_singleton_iff.2 hj, hpj⟩)
  obtain ⟨k, hk⟩ := mem_iUnion.1 (show p ∈ ⋃ j, W j by rw [hcov]; exact mem_univ p)
  by_cases hki : k = i
  · subst hki
    exact ⟨p, hk, hnot'⟩
  · exact absurd hk (hnot' k hki)

/-- Helper: if `p i ∈ W i` and `p i ∉ W j` for `j ≠ i`, with the `W i` an open cover, then no point of
`{p i}` is an accumulation point of the range of `p`. -/
private theorem not_accPt_range_of_points {ι : Type*} {X : Type u} [TopologicalSpace X] [T1Space X]
    {W : ι → Set X} (hcov : IsCover W) (hW : ∀ i, IsOpen (W i)) (p : ι → X)
    (hp : ∀ i, p i ∈ W i ∧ ∀ j, j ≠ i → p i ∉ W j) (a : X) :
    ¬ AccPt a (𝓟 (range p)) := by
  obtain ⟨i, hai⟩ := mem_iUnion.1 (show a ∈ ⋃ j, W j by rw [hcov]; exact mem_univ a)
  -- a point `p j` lying in `W i` forces `j = i`
  have key : ∀ j, p j ∈ W i → j = i := fun j hj => by
    by_contra h
    exact (hp j).2 i (Ne.symm h) hj
  rw [accPt_iff_nhds]
  intro h
  by_cases hpa : a = p i
  · obtain ⟨y, ⟨hyU, hyC⟩, hya⟩ := h (W i) ((hW i).mem_nhds hai)
    obtain ⟨j, rfl⟩ := hyC
    have hji := key j hyU
    subst hji
    exact hya hpa.symm
  · have hopen : IsOpen (W i ∩ {p i}ᶜ) := (hW i).inter isOpen_compl_singleton
    have hmem : W i ∩ {p i}ᶜ ∈ 𝓝 a := hopen.mem_nhds ⟨hai, hpa⟩
    obtain ⟨y, ⟨hyU, hyC⟩, -⟩ := h _ hmem
    obtain ⟨j, rfl⟩ := hyC
    have hji := key j hyU.1
    subst hji
    exact hyU.2 rfl

/-- Engelking 5.3.2. A space that is both countably compact and weakly paracompact is compact
(in Engelking's sense, which includes the Hausdorff property). -/
theorem isCompactSpace_of_isCountablyCompactSpace_of_isWeaklyParacompact
    {X : Type u} [TopologicalSpace X]
    (hcc : IsCountablyCompactSpace X) (hwp : IsWeaklyParacompact X) :
    IsCompactSpace X := by
  classical
  obtain ⟨hT2, hwp'⟩ := hwp
  refine ⟨hT2, ?_⟩
  have : T1Space X := inferInstance
  have hcc' : CountablyCompactSpace X := (isCountablyCompactSpace_iff.1 hcc).2
  rw [compactSpace_iff_finite_subcover]
  intro S U hU hcov
  obtain ⟨T, B, hB, hR, hpf⟩ := hwp' S U ⟨hcov, hU⟩
  obtain ⟨S₁, hirr⟩ := exists_isIrreducibleCover_subfamily_of_pointFinite B hB.1 hpf
  -- the points `x_t` witnessing irreducibility
  choose p hp using fun i : S₁ => exists_point_only_in hirr i
  -- the index set `S₁` is finite
  have hfin : (S₁ : Set T).Finite := by
    by_contra hinf
    have hinfty : Infinite S₁ := Set.infinite_coe_iff.2 hinf
    have hinj : Function.Injective p := by
      intro i j hij
      by_contra hne
      have h1 := (hp i).1
      have h2 := (hp j).2 i hne
      rw [hij] at h1
      exact h2 h1
    have hCinf : (range p).Infinite := Set.infinite_range_of_injective hinj
    obtain ⟨a, -, hacc⟩ := (isCountablyCompact_univ_iff.2 hcc').exists_accPt_of_infinite
      (subset_univ _) hCinf
    exact not_accPt_range_of_points hirr.1 (fun i => hB.2 (i : T)) p hp a hacc
  have hR' : ∀ t : T, ∃ s, B t ⊆ U s := hR
  choose f hf using hR'
  have hcov' : ⋃ i : S₁, B i = univ := hirr.1
  refine ⟨hfin.toFinset.image f, ?_⟩
  refine eq_univ_of_forall fun x => ?_
  have hx : x ∈ ⋃ i : S₁, B i := by rw [hcov']; exact mem_univ x
  obtain ⟨i, hi⟩ := mem_iUnion.1 hx
  exact mem_iUnion₂.2 ⟨f i, Finset.mem_image_of_mem f (hfin.mem_toFinset.2 i.2), hf i hi⟩

end Engelking
