import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.7 (helper). A subspace `M` of a Tychonoff space `X` is Tychonoff, so `βM` is defined. This is
the standard fact that Tychonoff spaces are closed under taking subspaces, used only to form `βM` in the statements below. -/
theorem isTychonoff_subspace {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (M : Set X) :
    IsTychonoff M := by
  obtain ⟨h1, h2⟩ := isTychonoff_iff.1 hX
  have := h1
  have := h2
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Private (helper): a compactification `K` of `M` in which every continuous `f : M → I` extends is equivalent to
the Čech–Stone compactification, realised as a homeomorphism `βM ≃ₜ K.Y` over `M`. The map `βM → K.Y` extending
`K.c` is a continuous bijection, hence a homeomorphism. Injectivity uses that continuous functions into `I`
separate points of `βM`, and that such functions are determined by their values on `M`. -/
private lemma compactification_eq_beta_of_extendable {M : Type u} [TopologicalSpace M] (K : Compactification M)
    (hK : ∀ f : M → unitInterval, Continuous f → ∃ F : K.Y → unitInterval, Continuous F ∧ ∀ x : M, F (K.c x) = f x) :
    ∃ H : StoneCech M ≃ₜ K.Y, ∀ x : M, H (stoneCechUnit x) = K.c x := by
  have hKc : Continuous K.c := K.isEmbedding.continuous
  set e : StoneCech M → K.Y := stoneCechExtend hKc with he
  have hEc : Continuous e := continuous_stoneCechExtend hKc
  have hext : ∀ x : M, e (stoneCechUnit x) = K.c x := fun x => stoneCechExtend_stoneCechUnit hKc x
  have hinj : Function.Injective e := by
    intro p q hpq
    by_contra hne
    obtain ⟨f, hf0, hf1, hI⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := p))
      (isClosed_singleton (x := q)) (disjoint_singleton.2 hne)
    set g : StoneCech M → unitInterval := fun y => ⟨f y, hI y⟩ with hgdef
    have hg : Continuous g := Continuous.subtype_mk f.continuous hI
    have hgp : g p = 0 := by
      apply Subtype.ext
      simpa [hgdef] using hf0 (mem_singleton p)
    have hgq : g q = 1 := by
      apply Subtype.ext
      simpa [hgdef] using hf1 (mem_singleton q)
    obtain ⟨F, hF, hFx⟩ := hK (fun x => g (stoneCechUnit x)) (hg.comp continuous_stoneCechUnit)
    have hcomp : (fun y => F (e y)) ∘ stoneCechUnit = g ∘ stoneCechUnit := by
      funext x
      simp only [Function.comp_apply]
      rw [hext x, hFx x]
    have hEq := stoneCech_hom_ext (hF.comp hEc) hg hcomp
    have h1 : F (e p) = g p := congrFun hEq p
    have h2 : F (e q) = g q := congrFun hEq q
    have h3 : g p = g q := by
      rw [← h1, ← h2, hpq]
    rw [hgp, hgq] at h3
    have h4 := congrArg Subtype.val h3
    simp at h4
  have hsurj : Function.Surjective e := by
    have hrange : IsClosed (Set.range e) := (isCompact_range hEc).isClosed
    have hsub : Set.range K.c ⊆ Set.range e := by
      rintro _ ⟨x, rfl⟩
      exact ⟨stoneCechUnit x, hext x⟩
    have hall : (Set.univ : Set K.Y) ⊆ Set.range e := by
      rw [← K.dense.closure_range]
      exact closure_minimal hsub hrange
    intro y
    exact hall (Set.mem_univ y)
  refine ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective e ⟨hinj, hsurj⟩) hEc, fun x => hext x⟩

/-- Private (helper): if `M` is a Tychonoff space and `K` is a compactification of `M` in which every continuous
`f : M → I` extends, then `K` is equivalent to `βM`. -/
private lemma compactificationEquiv_beta_of_extendable {M : Type u} [TopologicalSpace M] (hMT : IsTychonoff M)
    (K : Compactification M)
    (hK : ∀ f : M → unitInterval, Continuous f → ∃ F : K.Y → unitInterval, Continuous F ∧ ∀ x : M, F (K.c x) = f x) :
    CompactificationEquiv K (betaCompactification M hMT) := by
  obtain ⟨H, hH⟩ := compactification_eq_beta_of_extendable K hK
  refine ⟨H.symm, fun x => ?_⟩
  show H.symm (K.c x) = stoneCechUnit x
  exact (H.symm_apply_eq).2 (hH x).symm

/-- Private (helper): the closure of `c(M)` in `βX`, as a compactification of `M`. -/
private noncomputable def closureSubspaceCompactification {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (M : Set X) : Compactification M :=
  haveI : CompactSpace ↥(closure (stoneCechUnit '' (M : Set X))) :=
    isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  { Y := ↥(closure (stoneCechUnit '' (M : Set X)))
    c := fun x => ⟨stoneCechUnit (x : X), subset_closure ⟨x, x.2, rfl⟩⟩
    isEmbedding := by
      have hE : IsEmbedding (stoneCechUnit : X → StoneCech X) := (betaCompactification X hX).isEmbedding
      refine (IsEmbedding.of_comp_iff (IsEmbedding.subtypeVal)).1 ?_
      exact hE.comp IsEmbedding.subtypeVal
    dense := by
      intro y
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
      show y.1 ∈ closure (Subtype.val '' Set.range (fun x : M => (⟨stoneCechUnit (x : X),
        subset_closure ⟨x, x.2, rfl⟩⟩ : ↥(closure (stoneCechUnit '' (M : Set X))))))
      have himg : (Subtype.val '' Set.range (fun x : M => (⟨stoneCechUnit (x : X),
          subset_closure ⟨x, x.2, rfl⟩⟩ : ↥(closure (stoneCechUnit '' (M : Set X)))))) =
          stoneCechUnit '' (M : Set X) := by
        ext z
        constructor
        · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
          exact ⟨x, x.2, rfl⟩
        · rintro ⟨x, hx, rfl⟩
          exact ⟨⟨stoneCechUnit x, subset_closure ⟨x, hx, rfl⟩⟩, ⟨⟨x, hx⟩, rfl⟩, rfl⟩
      rw [himg]
      exact y.2 }

/-- Private (helper): the closure compactification of `M` in `βX` satisfies the extension property. -/
private lemma closureSubspace_extendable {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (M : Set X)
    (hM : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f) :
    ∀ f : M → unitInterval, Continuous f →
      ∃ F : (closureSubspaceCompactification hX M).Y → unitInterval, Continuous F ∧
        ∀ x : M, F ((closureSubspaceCompactification hX M).c x) = f x := by
  intro f hf
  obtain ⟨F0, hF0, hFM⟩ := hM f hf
  refine ⟨fun z => stoneCechExtend hF0 z.1, (continuous_stoneCechExtend hF0).comp continuous_subtype_val,
    fun x => ?_⟩
  have h1 : stoneCechExtend hF0 (stoneCechUnit (x : X)) = F0 x := stoneCechExtend_stoneCechUnit hF0 x
  have h2 : F0 x = f x := congrFun hFM x
  exact h1.trans h2

/-- Engelking 3.6.7 (first part). Let `M` be a subspace of a Tychonoff space `X` such that every continuous map
`M → I` is continuously extendable over `X`. Then the closure of `M` in the Čech–Stone compactification `βX`
(with `X` identified with its image there) is a compactification of `M`, and this compactification is equivalent
to `βM`. Here the existence of the compactification is expressed by a compactification `K` of `M` whose space is
homeomorphic to that closure, compatibly with the embedding of `M`. The Tychonoff property of the subspace `M`, needed
to form `βM`, is the helper `isTychonoff_subspace`. -/
theorem closure_betaCompactification_subspace_isCompactification_equiv
    {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (M : Set X)
    (hM : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f) :
    ∃ K : Compactification M,
      (∃ h : K.Y ≃ₜ closure ((betaCompactification X hX).c '' M),
        ∀ x : M, ((h (K.c x) : closure ((betaCompactification X hX).c '' M)) : (betaCompactification X hX).Y)
          = (betaCompactification X hX).c (x : X)) ∧
      CompactificationEquiv K
        (betaCompactification M (isTychonoff_subspace hX M)) := by
  refine ⟨closureSubspaceCompactification hX M, ⟨Homeomorph.refl _, fun x => rfl⟩, ?_⟩
  exact compactificationEquiv_beta_of_extendable (isTychonoff_subspace hX M) _
    (closureSubspace_extendable hX M hM)

/-- Engelking 3.6.7 (second part). Let `M` be a dense subspace of a Tychonoff space `X` such that every continuous
map `M → I` is continuously extendable over `X`. Then `βX = βM`: there is a homeomorphism of `βX` onto `βM` that is
the identity on `M`, that is, it carries the image of each `x ∈ M` in `βX` to its image in `βM`. -/
theorem betaCompactification_eq_betaCompactification_subspace_of_dense
    {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (M : Set X) (hMd : Dense M)
    (hM : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f) :
    ∃ h : (betaCompactification X hX).Y ≃ₜ
        (betaCompactification M (isTychonoff_subspace hX M)).Y,
      ∀ x : M, h ((betaCompactification X hX).c (x : X)) =
        (betaCompactification M (isTychonoff_subspace hX M)).c x := by
  obtain ⟨H, hH⟩ := compactification_eq_beta_of_extendable (closureSubspaceCompactification hX M)
    (closureSubspace_extendable hX M hM)
  have hS : closure (stoneCechUnit '' (M : Set X)) = (Set.univ : Set (StoneCech X)) := by
    apply Set.eq_univ_of_univ_subset
    have h1 : closure (Set.range (stoneCechUnit : X → StoneCech X)) ⊆
        closure (stoneCechUnit '' (M : Set X)) := by
      apply closure_minimal _ isClosed_closure
      rintro _ ⟨x, rfl⟩
      apply image_closure_subset_closure_image continuous_stoneCechUnit
      refine ⟨x, ?_, rfl⟩
      rw [hMd.closure_eq]
      exact Set.mem_univ x
    rw [← denseRange_stoneCechUnit.closure_range]
    exact h1
  let ψ : ↥(closure (stoneCechUnit '' (M : Set X))) ≃ₜ StoneCech X :=
    (Homeomorph.setCongr hS).trans (Homeomorph.Set.univ (StoneCech X))
  have hψ : ∀ z : ↥(closure (stoneCechUnit '' (M : Set X))), ψ z = z.1 := fun z => rfl
  refine ⟨ψ.symm.trans H.symm, fun x => ?_⟩
  show H.symm (ψ.symm (stoneCechUnit (x : X))) = stoneCechUnit x
  have hK : ψ.symm (stoneCechUnit (x : X)) =
      (⟨stoneCechUnit (x : X), subset_closure ⟨x, x.2, rfl⟩⟩ :
        ↥(closure (stoneCechUnit '' (M : Set X)))) := by
    rw [Homeomorph.symm_apply_eq, hψ]
  rw [hK]
  exact (H.symm_apply_eq).2 (hH x).symm

end Engelking
