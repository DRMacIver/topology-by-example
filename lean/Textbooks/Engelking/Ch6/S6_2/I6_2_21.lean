import Engelking.Glossary.Ch6
import Engelking.Ch3.S3_1.I3_1_6
import Engelking.Ch6.S6_1.I6_1_23
open Set Topology
namespace Engelking

universe u v

/-- In a compact Hausdorff space, a point `z` and an open set `U` containing the component of `z`
are separated by a clopen set: some clopen `K` contains `z` and lies inside `U`. The component is
the intersection of the clopen sets containing `z`, and compactness reduces this to a finite
intersection, which is again clopen. -/
private lemma exists_clopen_between_component {Z : Type u} [TopologicalSpace Z] [T2Space Z]
    [CompactSpace Z] (z : Z) (U : Set Z) (hU : IsOpen U) (hC : connectedComponent z ⊆ U) :
    ∃ K : Set Z, IsClopen K ∧ z ∈ K ∧ K ⊆ U := by
  have hI : (⋂ s : {s : Set Z // IsClopen s ∧ z ∈ s}, s.1) ⊆ U := by
    rw [← connectedComponent_eq_iInter_isClopen]
    exact hC
  have hcl : IsCompact Uᶜ := hU.isClosed_compl.isCompact
  obtain ⟨T, hT⟩ := hcl.elim_finite_subfamily_closed
    (fun s : {s : Set Z // IsClopen s ∧ z ∈ s} => s.1) (fun s => s.2.1.isClosed)
    (Set.disjoint_left.2 fun y hy1 hy2 => hy1 (hI hy2))
  refine ⟨⋂ s ∈ T, s.1, isClopen_biInter_finset (fun s _ => s.2.1), mem_iInter₂.2 fun s _ => s.2.2, ?_⟩
  intro k hk
  by_contra hkU
  exact Set.disjoint_left.1 hT hkU hk

/-- Core step of 6.2.21. Let `A` be closed in `X` and `x ∉ A` be such that no point of `A` lies in
the fibre-component of `x`. Then some open neighbourhood `V` of `x` has no point whose
fibre-component meets `A`. The book's argument: the component `C` of `x` in its fibre `F` is
cut out of `F` by a clopen piece `K` inside `X \ A`; the two compact pieces of `F` are separated
by open sets, and since `f` is closed the separation extends to a neighbourhood of the fibre.
Components of fibres are connected, so they cannot cross between the two separated sets. -/
private lemma exists_nbhd_avoid {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) (A : Set X) (hA : IsClosed A) (x : X)
    (hx : ∀ a ∈ A, ¬ fiberComponentRel f a x) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ z ∈ V, ∀ a ∈ A, ¬ fiberComponentRel f a z := by
  have : T2Space X := hf.1
  have hfc : Continuous f := hf.2.1.1
  have hFc : IsCompact (f ⁻¹' {f x}) := hf.2.2 (f x)
  have hxF : x ∈ f ⁻¹' {f x} := Set.mem_singleton (f x)
  -- The component of `x` in its fibre avoids `A`.
  have hCU : connectedComponentIn (f ⁻¹' {f x}) x ⊆ Aᶜ := by
    intro w hw hwA
    exact hx w hwA (fiberComponentRel_symm f hw)
  have : CompactSpace (f ⁻¹' {f x}) := isCompact_iff_compactSpace.1 hFc
  have hsub : connectedComponent (⟨x, hxF⟩ : (f ⁻¹' {f x})) ⊆ Subtype.val ⁻¹' Aᶜ := by
    intro w hw
    have hpc : IsPreconnected (Subtype.val '' connectedComponent (⟨x, hxF⟩ : (f ⁻¹' {f x}))) :=
      isPreconnected_connectedComponent.image _ continuous_subtype_val.continuousOn
    have hsubs : Subtype.val '' connectedComponent (⟨x, hxF⟩ : (f ⁻¹' {f x}))
        ⊆ connectedComponentIn (f ⁻¹' {f x}) x := by
      refine hpc.subset_connectedComponentIn (mem_image_of_mem _ mem_connectedComponent) ?_
      rintro _ ⟨w', -, rfl⟩
      exact w'.2
    exact hCU (hsubs (mem_image_of_mem _ hw))
  obtain ⟨K, hK, hxK, hKU⟩ := exists_clopen_between_component (⟨x, hxF⟩ : (f ⁻¹' {f x}))
    (Subtype.val ⁻¹' Aᶜ) (hA.isOpen_compl.preimage continuous_subtype_val) hsub
  -- The two compact pieces of the fibre.
  have hPc : IsCompact (Subtype.val '' K) := (hK.isClosed.isCompact).image continuous_subtype_val
  have hQc : IsCompact (Subtype.val '' Kᶜ) :=
    (hK.compl.isClosed.isCompact).image continuous_subtype_val
  have hPQ : Subtype.val '' K ∩ Subtype.val '' Kᶜ = ∅ := by
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro w ⟨⟨k1, hk1, rfl⟩, ⟨k2, hk2, hk⟩⟩
    have hk21 : k2 = k1 := Subtype.ext hk
    exact hk2 (by rw [hk21]; exact hk1)
  obtain ⟨U1, U2, hU1, hU2, hPU1, hQU2, hU12⟩ :=
    isCompact_isCompact_separated_of_t2Space hPc hQc hPQ
  have hPA : Subtype.val '' K ⊆ Aᶜ := by
    rintro _ ⟨k, hk, rfl⟩
    exact hKU hk
  have hxA : x ∈ Aᶜ := hCU (mem_connectedComponentIn hxF)
  -- Enlarge the fibre-piece so that its first set lies in `X \ A`.
  have hG : IsOpen ((U1 ∩ Aᶜ) ∪ U2) := (hU1.inter hA.isOpen_compl).union hU2
  have hcov : f ⁻¹' {f x} ⊆ (U1 ∩ Aᶜ) ∪ U2 := by
    intro w hw
    by_cases hwK : (⟨w, hw⟩ : (f ⁻¹' {f x})) ∈ K
    · exact Or.inl ⟨hPU1 ⟨_, hwK, rfl⟩, hPA ⟨_, hwK, rfl⟩⟩
    · exact Or.inr (hQU2 ⟨_, hwK, rfl⟩)
  -- Closedness of `f` gives an open neighbourhood `W` of `f x` whose preimage is covered.
  have hfT : IsClosed (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ) := hf.2.1.2 _ hG.isClosed_compl
  have hyW : f x ∈ (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ)ᶜ := by
    rintro ⟨t, ht, hft⟩
    exact ht (hcov (show t ∈ f ⁻¹' {f x} from hft))
  have hWo : IsOpen (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ)ᶜ := isOpen_compl_iff.2 hfT
  have hWG : ∀ z, f z ∈ (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ)ᶜ → z ∈ (U1 ∩ Aᶜ) ∪ U2 := by
    intro z hz
    by_contra hzG
    exact hz ⟨z, hzG, rfl⟩
  refine ⟨(U1 ∩ Aᶜ) ∩ f ⁻¹' (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ)ᶜ,
    (hU1.inter hA.isOpen_compl).inter (hWo.preimage hfc), ⟨⟨hPU1 ⟨⟨x, hxF⟩, hxK, rfl⟩, hxA⟩, hyW⟩,
    ?_⟩
  -- Saturation: a component meeting `V` cannot reach `A`.
  rintro z ⟨⟨hzU1, hzA⟩, hzW⟩ a ha hrel
  have hrel' : a ∈ connectedComponentIn (f ⁻¹' {f z}) z := fiberComponentRel_symm f hrel
  have hsubG : connectedComponentIn (f ⁻¹' {f z}) z ⊆ (U1 ∩ Aᶜ) ∪ U2 := by
    intro w hw
    apply hWG w
    have hfw : f w = f z := connectedComponentIn_subset _ _ hw
    show f w ∈ (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ)ᶜ
    rw [hfw]
    exact hzW
  have hdisj : Disjoint (U1 ∩ Aᶜ) U2 :=
    (Set.disjoint_iff_inter_eq_empty.2 hU12).mono_left Set.inter_subset_left
  have hconn := isPreconnected_connectedComponentIn.subset_left_of_subset_union
    (hU1.inter hA.isOpen_compl) hU2 hdisj hsubG
    ⟨z, mem_connectedComponentIn (show z ∈ f ⁻¹' {f z} from Set.mem_singleton (f z)), hzU1, hzA⟩
  exact (hconn hrel').2 ha

/-- Engelking 6.2.21. For a perfect mapping `f`, the equivalence relation that identifies two points
exactly when they lie in the same connected component of a fibre of `f` is a closed equivalence
relation (in the sense of 2.4.D). -/
theorem isClosedEquivalence_fiberComponentSetoid {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsPerfectMapping f) :
    IsClosedEquivalence (fiberComponentSetoid f) := by
  rw [isClosedEquivalence_iff_union]
  intro A hA
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  simp only [Set.mem_compl_iff, Set.mem_ofPred_eq] at hx
  obtain ⟨V, hVo, hxV, hV⟩ := exists_nbhd_avoid hf A hA x (fun a ha h => hx ⟨a, ha, h⟩)
  refine ⟨V, fun z hz hzS => ?_, hVo, hxV⟩
  obtain ⟨a, ha, hza⟩ := hzS
  exact hV z hz a ha hza

end Engelking
