import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_D_Ex_closure
open Set Topology
namespace Engelking

universe u

/-- Helper: disjoint closed sets of a normal space have disjoint closures in `βX`. The Urysohn
function is extended to `βX` through the universal property. -/
private theorem disjoint_closure_stoneCechUnit_of_disjoint {X : Type u} [TopologicalSpace X]
    [T4Space X] {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  let g : X → unitInterval := fun x => ⟨f x, hfI x⟩
  have hg : Continuous g := Continuous.subtype_mk f.continuous _
  let φ := stoneCechExtend hg
  have hφ : Continuous φ := continuous_stoneCechExtend hg
  have hφe : ∀ x, φ (stoneCechUnit x) = g x := fun x => stoneCechExtend_stoneCechUnit hg x
  have hA0 : ∀ x ∈ A, g x = 0 := fun x hx => Subtype.ext (show f x = 0 from hf0 hx)
  have hB1 : ∀ x ∈ B, g x = 1 := fun x hx => Subtype.ext (show f x = 1 from hf1 hx)
  have hA' : closure (stoneCechUnit '' A) ⊆ φ ⁻¹' {0} := by
    apply closure_minimal _ (isClosed_singleton.preimage hφ)
    rintro _ ⟨x, hx, rfl⟩
    show φ (stoneCechUnit x) = 0
    rw [hφe]
    exact hA0 x hx
  have hB' : closure (stoneCechUnit '' B) ⊆ φ ⁻¹' {1} := by
    apply closure_minimal _ (isClosed_singleton.preimage hφ)
    rintro _ ⟨x, hx, rfl⟩
    show φ (stoneCechUnit x) = 1
    rw [hφe]
    exact hB1 x hx
  refine Set.disjoint_left.2 fun p hpA hpB => ?_
  have h0 : φ p = 0 := hA' hpA
  have h1 : φ p = 1 := hB' hpB
  rw [h0] at h1
  exact zero_ne_one h1

/-- Helper: if `p` lies in the closure of `F` and `O` is an open neighbourhood of `p` in `βX`,
then `p` lies in the closure of the points of `F` whose images lie in `O`. -/
private theorem mem_closure_image_inter_preimage_of_isOpen {X : Type u} [TopologicalSpace X]
    {F : Set X} {p : StoneCech X} {O : Set (StoneCech X)} (hO : IsOpen O) (hp : p ∈ O)
    (hpF : p ∈ closure (stoneCechUnit '' F)) :
    p ∈ closure (stoneCechUnit '' (F ∩ stoneCechUnit ⁻¹' O)) := by
  rw [mem_closure_iff] at hpF ⊢
  intro N hN hpN
  obtain ⟨y, ⟨hyN, hyO⟩, x, hxF, hxy⟩ := hpF (N ∩ O) (hN.inter hO) ⟨hpN, hp⟩
  refine ⟨y, hyN, x, ⟨hxF, ?_⟩, hxy⟩
  rw [mem_preimage, hxy]
  exact hyO

/-- Helper: for closed `F`, `G` of a normal space, the closures of the images in `βX` meet only
in the closure of the image of `F ∩ G`. -/
private theorem closure_inter_closure_stoneCechUnit_subset {X : Type u} [TopologicalSpace X]
    [T4Space X] {F G : Set X} (hF : IsClosed F) (hG : IsClosed G) :
    closure (stoneCechUnit '' F) ∩ closure (stoneCechUnit '' G) ⊆
      closure (stoneCechUnit '' (F ∩ G)) := by
  rintro p ⟨hpF, hpG⟩
  by_contra hp
  obtain ⟨ψ, hψ0, hψ1, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_closure (s := stoneCechUnit '' (F ∩ G))) isClosed_singleton
    (Set.disjoint_singleton_right.2 hp)
  have hψp : ψ p = 1 := hψ1 (Set.mem_singleton p)
  have hcont : Continuous (fun x => ψ (stoneCechUnit x)) :=
    ψ.continuous.comp continuous_stoneCechUnit
  have hF' : IsClosed (F ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)}) :=
    hF.inter (isClosed_le continuous_const hcont)
  have hG' : IsClosed (G ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)}) :=
    hG.inter (isClosed_le continuous_const hcont)
  have hdisj : Disjoint (F ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)})
      (G ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)}) := by
    rw [Set.disjoint_left]
    rintro x ⟨hxF, hx⟩ ⟨hxG, _⟩
    have hK : stoneCechUnit x ∈ closure (stoneCechUnit '' (F ∩ G)) :=
      subset_closure ⟨x, ⟨hxF, hxG⟩, rfl⟩
    have h0 : ψ (stoneCechUnit x) = 0 := hψ0 hK
    have h2 : (1 / 2 : ℝ) ≤ ψ (stoneCechUnit x) := hx
    rw [h0] at h2
    norm_num at h2
  have hsep := disjoint_closure_stoneCechUnit_of_disjoint hF' hG' hdisj
  have hO : IsOpen {q : StoneCech X | (1 / 2 : ℝ) < ψ q} := isOpen_lt continuous_const ψ.continuous
  have hpO : p ∈ {q : StoneCech X | (1 / 2 : ℝ) < ψ q} := by
    show (1 / 2 : ℝ) < ψ p
    rw [hψp]
    norm_num
  have hpF' := mem_closure_image_inter_preimage_of_isOpen hO hpO hpF
  have hpG' := mem_closure_image_inter_preimage_of_isOpen hO hpO hpG
  have hpF'' : p ∈ closure (stoneCechUnit '' (F ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)})) :=
    closure_mono (image_mono (inter_subset_inter_right _ fun x hx =>
      le_of_lt (show (1 / 2 : ℝ) < ψ (stoneCechUnit x) from hx))) hpF'
  have hpG'' : p ∈ closure (stoneCechUnit '' (G ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)})) :=
    closure_mono (image_mono (inter_subset_inter_right _ fun x hx =>
      le_of_lt (show (1 / 2 : ℝ) < ψ (stoneCechUnit x) from hx))) hpG'
  exact Set.disjoint_left.1 hsep hpF'' hpG''

/-- Engelking 7.1.14. For an open set `U` of a normal space `X`, the frontier in `βX` of `Ex U` is the
closure in `βX` of the image of the frontier `Fr U` of `U` in `X`. -/
theorem frontier_Ex_eq_closure_stoneCechUnit_frontier {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) {U : Set X} (hU : IsOpen U) :
    frontier (Ex U) = closure (stoneCechUnit '' frontier U) := by
  have : T4Space X := isNormalSpace_iff_t4Space.1 hX
  have hTych : IsTychonoff X := isTychonoff_iff_t35Space.2 inferInstance
  have hcl : closure (Ex U) = closure (stoneCechUnit '' U) :=
    closure_Ex_eq_closure_image_of_isOpen hTych hU
  have hfr : frontier U = closure U ∩ Uᶜ := by
    rw [frontier, hU.interior_eq, Set.sdiff_eq]
  rw [frontier, hcl, (isOpen_Ex U).interior_eq]
  apply Set.Subset.antisymm
  · rintro p ⟨hpU, hpE⟩
    have hpE' : p ∈ closure (stoneCechUnit '' Uᶜ) := by
      by_contra h
      exact hpE h
    have hpU' : p ∈ closure (stoneCechUnit '' (closure U)) :=
      closure_mono (image_mono subset_closure) hpU
    rw [hfr]
    exact closure_inter_closure_stoneCechUnit_subset isClosed_closure hU.isClosed_compl
      ⟨hpU', hpE'⟩
  · apply closure_minimal
    · rintro _ ⟨x, hx, rfl⟩
      rw [hfr] at hx
      obtain ⟨hxcl, hxU⟩ := hx
      refine ⟨?_, ?_⟩
      · exact (image_closure_subset_closure_image continuous_stoneCechUnit) ⟨x, hxcl, rfl⟩
      · exact fun hEx => hEx (subset_closure ⟨x, hxU, rfl⟩)
    · exact isClosed_closure.sdiff (isOpen_Ex U)

end Engelking
