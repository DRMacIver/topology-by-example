import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- A metrizable space is paracompact (Stone's theorem, via Mathlib's pseudo-EMetric version). -/
private theorem paracompactSpace_of_metrizable' (Z : Type u) [TopologicalSpace Z]
    [TopologicalSpace.MetrizableSpace Z] : ParacompactSpace Z := by
  let _ : MetricSpace Z := TopologicalSpace.metrizableSpaceMetric Z
  exact Metric.instParacompactSpace

/-- Engelking 5.1.D.XM-hereditarily-paracompact. A metrizable space is hereditarily paracompact (the
parenthetical example in the item). -/
theorem isHereditarilyParacompact_of_metrizableSpace {X : Type u} [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] : IsHereditarilyParacompact X := by
  rw [isHereditarilyParacompact_iff]
  intro M
  rw [isParacompact_iff]
  exact ⟨inferInstance, paracompactSpace_of_metrizable' M⟩

/-- An open set of `X` is open in `X_M` (as a set of the type `X_M`). -/
private theorem isOpen_mod' {X : Type u} [TopologicalSpace X] {M V : Set X} (h : IsOpen V) :
    @IsOpen (ModifiedSpace X M) (modifiedSpaceTopology M) V := by
  show IsOpen[modifiedTopology M] V
  exact isOpen_modified_of_isOpen h

/-- Every subset of `X ∖ M` is open in `X_M`. -/
private theorem isOpen_mod_of_subset_compl {X : Type u} [TopologicalSpace X] {M K : Set X}
    (hK : K ⊆ Mᶜ) : @IsOpen (ModifiedSpace X M) (modifiedSpaceTopology M) K :=
  (⟨∅, isOpen_empty, K, hK, (empty_union K).symm⟩ : IsOpen[modifiedTopology M] K)

/-- `X_M` is Hausdorff when `X` is. -/
private theorem t2Space_modified' {X : Type u} [TopologicalSpace X] [T2Space X] (M : Set X) :
    T2Space (ModifiedSpace X M) := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := t2_separation (X := X) hxy
  exact ⟨u, v, isOpen_mod' hu, isOpen_mod' hv, hxu, hyv, huv⟩

/-- Core argument: if every subset of `X` is paracompact, then every subspace `A` of `X_M` is
paracompact (as a space in its own right). This is the book's argument for `X_M` with `A` in place of
`X`: refine the open cover on the open set `W` in `X` and add singletons for the points outside `W`. -/
private theorem paracompactSpace_subtype_modified {X : Type u} [TopologicalSpace X] (M : Set X)
    (hX : ∀ B : Set X, ParacompactSpace ↥B) (A : Set (ModifiedSpace X M)) :
    ParacompactSpace ↥A := by
  constructor
  intro ι s hs hcov
  have hrep : ∀ i, ∃ U K : Set X, IsOpen U ∧ K ⊆ Mᶜ ∧
      ∀ a : ↥A, a ∈ s i ↔ (a.1 : X) ∈ U ∪ K := by
    intro i
    obtain ⟨t, ht, hts⟩ := isOpen_induced_iff.1 (hs i)
    obtain ⟨U, hU, K, hK, rfl⟩ := ht
    exact ⟨U, K, hU, hK, fun a => by rw [← hts]; exact Iff.rfl⟩
  choose U K hU hK hsUK using hrep
  obtain ⟨W, hWdef⟩ : ∃ W : Set X, W = ⋃ i, U i := ⟨_, rfl⟩
  have hmemW : ∀ x, x ∈ W ↔ ∃ i, x ∈ U i := by
    intro x
    rw [hWdef, mem_iUnion]
  have hUW : ∀ i, U i ⊆ W := fun i x hx => (hmemW x).2 ⟨i, hx⟩
  have hW : IsOpen W := by
    rw [hWdef]
    exact isOpen_iUnion hU
  -- A point of `A` outside `W` lies in some `K i`, hence outside `M`.
  have hnotM : ∀ a : ↥A, (a.1 : X) ∉ W → (a.1 : X) ∉ M := by
    intro a haW haM
    obtain ⟨i, hi⟩ := mem_iUnion.1 (show a ∈ ⋃ i, s i by rw [hcov]; exact mem_univ _)
    rcases (hsUK i a).1 hi with h | h
    · exact haW (hUW i h)
    · exact hK i h haM
  -- Refine the cover of the open set `W` inside the paracompact space `W`.
  have hVo : ∀ i, IsOpen (Subtype.val ⁻¹' U i : Set ↥W) :=
    fun i => (hU i).preimage continuous_subtype_val
  have hVc : (⋃ i, (Subtype.val ⁻¹' U i : Set ↥W)) = univ := by
    refine eq_univ_of_forall fun p => ?_
    obtain ⟨i, hi⟩ := (hmemW p.1).1 p.2
    exact mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨κ, z, hzo, hzc, hzl, hzr⟩ := (hX W).locallyFinite_refinement ι _ hVo hVc
  choose O hO hOz using fun j => isOpen_induced_iff.1 (hzo j)
  choose I hI using hzr
  refine ⟨κ ⊕ {a : ↥A // (a.1 : X) ∉ W},
    Sum.elim (fun j => Subtype.val ⁻¹' (O j ∩ W))
      (fun a0 : {a : ↥A // (a.1 : X) ∉ W} => Subtype.val ⁻¹' {(a0.1.1 : X)}), ?_, ?_, ?_, ?_⟩
  · -- openness
    rintro (j | a0)
    · exact (isOpen_mod' (X := X) (M := M) ((hO j).inter hW)).preimage continuous_subtype_val
    · exact (isOpen_mod_of_subset_compl (X := X) (singleton_subset_iff.2 (hnotM a0.1 a0.2))).preimage
        continuous_subtype_val
  · -- covering
    refine eq_univ_of_forall fun y => ?_
    by_cases hy : (y.1 : X) ∈ W
    · obtain ⟨j, hj⟩ := mem_iUnion.1 (show (⟨y.1, hy⟩ : ↥W) ∈ ⋃ j, z j by rw [hzc]; exact mem_univ _)
      rw [← hOz j] at hj
      exact mem_iUnion.2 ⟨Sum.inl j, ⟨hj, hy⟩⟩
    · exact mem_iUnion.2 ⟨Sum.inr ⟨y, hy⟩, rfl⟩
  · -- local finiteness
    intro y
    by_cases hy : (y.1 : X) ∈ W
    · obtain ⟨t, ht, hfin⟩ := hzl ⟨y.1, hy⟩
      obtain ⟨u, hu, hut⟩ := (mem_nhds_subtype W ⟨y.1, hy⟩ t).1 ht
      obtain ⟨O', hO'u, hO'o, hO'y⟩ := mem_nhds_iff.1 hu
      have hVopen : IsOpen (Subtype.val ⁻¹' (O' ∩ W) : Set ↥A) :=
        (isOpen_mod' (X := X) (M := M) (hO'o.inter hW)).preimage continuous_subtype_val
      refine ⟨Subtype.val ⁻¹' (O' ∩ W), hVopen.mem_nhds ⟨hO'y, hy⟩, ?_⟩
      refine (hfin.image Sum.inl).subset ?_
      rintro (j | a0) ⟨a, ha1, ha2⟩
      · simp only [Set.mem_preimage, Sum.elim_inl] at ha1 ha2
        refine ⟨j, ⟨⟨a.1, ha1.2⟩, ?_, hut (hO'u ha2.1)⟩, rfl⟩
        rw [← hOz j]
        exact ha1.1
      · simp only [Set.mem_preimage, Set.mem_singleton_iff, Sum.elim_inr] at ha1 ha2
        have hW' : (a0.1.1 : X) ∈ W := by
          rw [← ha1]
          exact ha2.2
        exact absurd hW' a0.2
    · have hVopen : IsOpen (Subtype.val ⁻¹' {(y.1 : X)} : Set ↥A) :=
        (isOpen_mod_of_subset_compl (X := X) (singleton_subset_iff.2 (hnotM y hy))).preimage
          continuous_subtype_val
      refine ⟨Subtype.val ⁻¹' {(y.1 : X)}, hVopen.mem_nhds (mem_singleton _), ?_⟩
      refine (Set.finite_singleton (Sum.inr ⟨y, hy⟩)).subset ?_
      rintro (j | a0) ⟨a, ha1, ha2⟩
      · simp only [Set.mem_preimage, Set.mem_singleton_iff, Sum.elim_inl] at ha1 ha2
        have hyW : (y.1 : X) ∈ W := by
          rw [← ha2]
          exact ha1.2
        exact absurd hyW hy
      · simp only [Set.mem_preimage, Set.mem_singleton_iff, Sum.elim_inr] at ha1 ha2
        have h1 : (a0.1.1 : X) = y.1 := ha1.symm.trans ha2
        have h3 : a0 = ⟨y, hy⟩ := Subtype.ext (Subtype.ext h1)
        rw [h3]
        exact mem_singleton _
  · -- refinement
    rintro (j | a0)
    · refine ⟨I j, fun a ha => ?_⟩
      simp only [Set.mem_preimage, Sum.elim_inl] at ha
      have hpz : (⟨a.1, ha.2⟩ : ↥W) ∈ z j := by
        rw [← hOz j]
        exact ha.1
      exact (hsUK (I j) a).2 (mem_union_left _ (hI j hpz))
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (show a0.1 ∈ ⋃ i, s i by rw [hcov]; exact mem_univ _)
      have hKi : (a0.1.1 : X) ∈ K i := by
        rcases (hsUK i a0.1).1 hi with h | h
        · exact absurd (hUW i h) a0.2
        · exact h
      refine ⟨i, fun a ha => ?_⟩
      simp only [Set.mem_preimage, Set.mem_singleton_iff, Sum.elim_inr] at ha
      exact (hsUK i a).2 (mem_union_right _ (by rw [ha]; exact hKi))

/-- Engelking 5.1.D.XM-hereditarily-paracompact. If `X` is hereditarily paracompact, then for every
`M ⊆ X` the modified space `X_M` is hereditarily paracompact. -/
theorem isHereditarilyParacompact_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X)
    (hX : IsHereditarilyParacompact X) : IsHereditarilyParacompact (ModifiedSpace X M) := by
  have hX' : ∀ B : Set X, ParacompactSpace ↥B := fun B =>
    (isParacompact_iff.1 (isHereditarilyParacompact_iff.1 hX B)).2
  have : T2Space X := by
    have : T2Space ↥(univ : Set X) :=
      (isParacompact_iff.1 (isHereditarilyParacompact_iff.1 hX univ)).1
    exact Homeomorph.t2Space (Homeomorph.Set.univ X)
  rw [isHereditarilyParacompact_iff]
  intro A
  rw [isParacompact_iff]
  have := t2Space_modified' M
  exact ⟨inferInstance, paracompactSpace_subtype_modified M hX' A⟩

end Engelking
