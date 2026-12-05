import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_22
import Engelking.Ch3.S3_6.I3_6_D_ultrafilter_properties
import Engelking.Ch3.S3_6.I3_6_D_ultrafilter_extension
import Engelking.Ch3.S3_6.I3_6_D_star_complement
open Set Topology
namespace Engelking

universe u

/-! Private helpers. Points of `wX` are `Sum.inl x` (with `x : X`) or `Sum.inr F` (with `F` a free
ultrafilter). The compactness argument below repeats the one of 3.6.22 (its version there is private). -/

/-- Membership of a point of `X` in `U*`. -/
private theorem mem_starOpen_inl_iff' {X : Type u} [TopologicalSpace X] {U : Set X} {x : X} :
    (Sum.inl x : WallmanSpace X) ∈ starOpen U ↔ x ∈ U := Iff.rfl

/-- Membership of a free ultrafilter in `U*`. -/
private theorem mem_starOpen_inr_iff' {X : Type u} [TopologicalSpace X] {U : Set X}
    {F : freeUltrafilterFamily X} :
    (Sum.inr F : WallmanSpace X) ∈ starOpen U ↔ ∃ A ∈ F.1, A ⊆ U := Iff.rfl

/-- Membership of a free ultrafilter in `A*`. -/
private theorem mem_starClosed_inr_iff' {X : Type u} [TopologicalSpace X] {A : Set X}
    {F : freeUltrafilterFamily X} :
    (Sum.inr F : WallmanSpace X) ∈ starClosed A ↔ A ∈ F.1 := Iff.rfl

/-- Membership of a point of `X` in `A*`. -/
private theorem mem_starClosed_inl_iff' {X : Type u} [TopologicalSpace X] {A : Set X} {x : X} :
    (Sum.inl x : WallmanSpace X) ∈ starClosed A ↔ x ∈ A := Iff.rfl

/-- The members of an ultrafilter in `𝒟(X)` are closed. -/
private theorem isClosed_of_mem_ultra' {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) {A : Set X} (hA : A ∈ F) : IsClosed A :=
  hF.1.subset hA

/-- The whole space belongs to an ultrafilter in `𝒟(X)`. -/
private theorem univ_mem_ultra' {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) : (univ : Set X) ∈ F := by
  obtain ⟨A, hA⟩ := hF.1.nonempty
  exact mem_of_subset_of_mem_ultrafilterFamily hF hA isClosed_univ (subset_univ A)

/-- A free ultrafilter misses some point of each point of `X`. -/
private theorem exists_notMem_of_free' {X : Type u} [TopologicalSpace X]
    (G : freeUltrafilterFamily X) (x : X) : ∃ C ∈ G.1, x ∉ C := by
  have hx : x ∉ ⋂₀ G.1 := by
    rw [G.2.2]
    exact notMem_empty x
  simpa [Set.mem_sInter] using hx

/-- `A ↦ A*` sends a closed set to a closed set of `wX`. -/
private theorem isClosed_starClosed' {X : Type u} [TopologicalSpace X] [T1Space X] {A : Set X}
    (hA : IsClosed A) : IsClosed (starClosed A) := by
  rw [starClosed_eq_univ_diff_starOpen_compl A hA, ← compl_eq_univ_sdiff]
  exact (isOpen_starOpen hA.isOpen_compl).isClosed_compl

/-- Disjoint closed sets have disjoint stars. -/
private theorem disjoint_starClosed' {X : Type u} [TopologicalSpace X] {A B : Set X}
    (h : Disjoint A B) : Disjoint (starClosed A) (starClosed B) := by
  rw [Set.disjoint_left]
  rintro (x | F) hA hB
  · exact Set.disjoint_left.1 h hA hB
  · have hint : A ∩ B ∈ F.1 := inter_mem_of_mem_ultrafilterFamily F.2.1 hA hB
    rw [disjoint_iff_inter_eq_empty.1 h] at hint
    exact empty_notMem_of_mem_ultrafilterFamily F.2.1 hint

/-- The basis `{U* : U open}` of `wX`: every open set around a point contains a basic one. -/
private theorem exists_starOpen_between' {X : Type u} [TopologicalSpace X]
    {O : Set (WallmanSpace X)} (hO : IsOpen O) {p : WallmanSpace X} (hp : p ∈ O) :
    ∃ V : Set X, IsOpen V ∧ p ∈ starOpen V ∧ starOpen V ⊆ O := by
  obtain ⟨t, ht, hpt, htO⟩ := (wallmanBase_baseAxioms X).isTopologicalBasis.isOpen_iff.1 hO p hp
  obtain ⟨V, hV, rfl⟩ := ht
  exact ⟨V, hV, hpt, htO⟩

/-- The copy of `X` in `wX` has open preimages of open sets of `wX`. -/
private theorem isOpen_preimage_inl' {X : Type u} [TopologicalSpace X] {O : Set (WallmanSpace X)}
    (hO : IsOpen O) : IsOpen {x : X | (Sum.inl x : WallmanSpace X) ∈ O} := by
  refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
  obtain ⟨V, hV, hxV, hsub⟩ := exists_starOpen_between' hO hx
  exact ⟨V, fun y hy => hsub (mem_starOpen_inl_iff'.2 hy), hV, mem_starOpen_inl_iff'.1 hxV⟩

/-- The whole space `X` has `univ* = univ`. -/
private theorem starClosed_univ' {X : Type u} [TopologicalSpace X] :
    starClosed (univ : Set X) = univ := by
  refine eq_univ_of_forall fun p => ?_
  rcases p with x | F
  · exact mem_starClosed_inl_iff'.2 (mem_univ x)
  · exact mem_starClosed_inr_iff'.2 (univ_mem_ultra' F.2.1)

/-- Finite intersections of members of an ultrafilter in `𝒟(X)` are members. -/
private theorem finset_inter_mem' {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) {ι : Type u} (f : ι → Set X) (T : Finset ι)
    (hT : ∀ i ∈ T, f i ∈ F) : (⋂ i ∈ T, f i) ∈ F := by
  classical
  induction T using Finset.induction_on with
  | empty =>
    have h : (⋂ i ∈ (∅ : Finset ι), f i) = univ := by simp
    rw [h]
    exact univ_mem_ultra' hF
  | insert a T ha ih =>
    rw [Finset.set_biInter_insert]
    exact inter_mem_of_mem_ultrafilterFamily hF (hT a (Finset.mem_insert_self a T))
      (ih fun i hi => hT i (Finset.mem_insert_of_mem hi))

/-- A finite family of closed sets whose stars share a point of `wX` has nonempty intersection. -/
private theorem nonempty_inter_of_mem_starClosed' {X : Type u} [TopologicalSpace X] {ι : Type u}
    (f : ι → Set X) (T : Finset ι) (q : WallmanSpace X) (hq : ∀ i ∈ T, q ∈ starClosed (f i)) :
    (⋂ i ∈ T, f i).Nonempty := by
  classical
  rcases q with x | G
  · exact ⟨x, Set.mem_iInter₂.2 fun i hi => mem_starClosed_inl_iff'.1 (hq i hi)⟩
  · have hmem : (⋂ i ∈ T, f i) ∈ G.1 :=
      finset_inter_mem' G.2.1 f T fun i hi => mem_starClosed_inr_iff'.1 (hq i hi)
    refine Set.nonempty_iff_ne_empty.2 fun h => ?_
    apply empty_notMem_of_mem_ultrafilterFamily G.2.1
    rw [← h]
    exact hmem

/-- The family of closed sets `C` such that some `F s` lies in `C*`. -/
private def witnessFamily' {X : Type u} [TopologicalSpace X] {S : Type u}
    (F : S → Set (WallmanSpace X)) : Set (Set X) :=
  {C | IsClosed C ∧ ∃ s, F s ⊆ starClosed C}

private theorem mem_witnessFamily_iff' {X : Type u} [TopologicalSpace X] {S : Type u}
    {F : S → Set (WallmanSpace X)} {C : Set X} :
    C ∈ witnessFamily' F ↔ IsClosed C ∧ ∃ s, F s ⊆ starClosed C := Iff.rfl

/-- The witness family of a family with the FIP has the FIP. -/
private theorem witnessFamily_fip' {X : Type u} [TopologicalSpace X] [T1Space X] {S : Type u}
    (F : S → Set (WallmanSpace X)) (hfip : FiniteIntersectionProperty F) :
    FiniteIntersectionPropertySet (witnessFamily' F) := by
  classical
  obtain ⟨⟨s0⟩, hfip'⟩ := hfip
  refine ⟨⟨⟨univ, mem_witnessFamily_iff'.2 ⟨isClosed_univ, s0, ?_⟩⟩⟩, ?_⟩
  · rw [starClosed_univ']
    exact subset_univ _
  · intro T hT
    have hw : ∀ A : witnessFamily' F, ∃ s, F s ⊆ starClosed (A : Set X) :=
      fun A => (mem_witnessFamily_iff'.1 A.2).2
    choose idx hidx using hw
    obtain ⟨q, hq⟩ := hfip' (T.image idx) (Finset.Nonempty.image hT idx)
    have hq' : ∀ A ∈ T, q ∈ starClosed (A : Set X) := by
      intro A hA
      exact hidx A (Set.mem_iInter₂.1 hq (idx A) (Finset.mem_image_of_mem idx hA))
    exact nonempty_inter_of_mem_starClosed' (fun A : witnessFamily' F => (A : Set X)) T q
      (fun A hA => hq' A hA)

/-- The space `wX` is compact for a `T₁`-space `X` (the compactness step of 3.6.22). -/
private theorem compactSpace_wallman' {X : Type u} [TopologicalSpace X] [T1Space X] :
    CompactSpace (WallmanSpace X) := by
  classical
  refine compactSpace_iff_closed_fip.2 fun {S} F hF hfip => ?_
  obtain ⟨Fu, hFu, hsub⟩ :=
    exists_ultrafilter_closedFamily_of_closed_fip (witnessFamily' F)
      (fun C hC => (mem_witnessFamily_iff'.1 hC).1) (witnessFamily_fip' F hfip)
  have hp : ∃ p : WallmanSpace X, ∀ C ∈ Fu, p ∈ starClosed C := by
    by_cases hne : (⋂₀ Fu).Nonempty
    · obtain ⟨x, hx⟩ := hne
      exact ⟨Sum.inl x, fun C hC => Set.mem_sInter.1 hx C hC⟩
    · have hempty : ⋂₀ Fu = ∅ := Set.not_nonempty_iff_eq_empty.1 hne
      have hfree : Fu ∈ freeUltrafilterFamily X := by
        simp only [freeUltrafilterFamily, Set.mem_ofPred_eq]
        exact ⟨hFu, hempty⟩
      exact ⟨Sum.inr ⟨Fu, hfree⟩, fun C hC => mem_starClosed_inr_iff'.2 hC⟩
  obtain ⟨p, hp⟩ := hp
  refine ⟨p, Set.mem_iInter.2 fun s => ?_⟩
  by_contra hps
  obtain ⟨V, hV, hpV, hsubV⟩ := exists_starOpen_between' (hF s).isOpen_compl hps
  have hcl : IsClosed Vᶜ := hV.isClosed_compl
  have hsubC : F s ⊆ starClosed Vᶜ := by
    intro q hq
    rw [starClosed_eq_univ_diff_starOpen_compl Vᶜ hcl, compl_compl, Set.mem_sdiff]
    exact ⟨mem_univ q, fun hqV => hsubV hqV hq⟩
  have hmem : Vᶜ ∈ witnessFamily' F := mem_witnessFamily_iff'.2 ⟨hcl, s, hsubC⟩
  have h1 := hp Vᶜ (hsub hmem)
  rw [starClosed_eq_univ_diff_starOpen_compl Vᶜ hcl, compl_compl, Set.mem_sdiff] at h1
  exact h1.2 hpV

/-- If `ζ` lies in an open set `V` of the Čech–Stone compactification, then `ζ` is in the closure of the
image of `{x : c x ∈ V}` under the unit map `c`. -/
private theorem mem_closure_unit_of_open {X : Type u} [TopologicalSpace X] {ζ : StoneCech X}
    {V : Set (StoneCech X)} (hV : IsOpen V) (hζ : ζ ∈ V) :
    ζ ∈ closure ((stoneCechUnit : X → StoneCech X) '' {x | stoneCechUnit x ∈ V}) := by
  rw [mem_closure_iff]
  intro U hU hζU
  obtain ⟨y, ⟨hyU, hyV⟩, hyr⟩ :=
    (dense_iff_inter_open.1 denseRange_stoneCechUnit) (U ∩ V) (hU.inter hV) ⟨ζ, hζU, hζ⟩
  obtain ⟨x, rfl⟩ := hyr
  exact ⟨stoneCechUnit x, hyU, x, hyV, rfl⟩

/-- Engelking 3.6.23. Part 1: for a normal space `X`, the Wallman extension `wX` is a compact space
(compact Hausdorff, in Engelking's sense). This is the first clause of the corollary, that `wX` is a compactification. -/
theorem isCompactSpace_wallmanSpace {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    IsCompactSpace (WallmanSpace X) := by
  have hT1 : T1Space X := hX.1
  have hc : CompactSpace (WallmanSpace X) := compactSpace_wallman'
  exact ⟨(t2Space_wallmanSpace_iff_isNormalSpace hT1).2 hX, hc⟩

/-- Engelking 3.6.23. Part 2: for a normal space `X`, the map `x ↦ x` of `X` into `wX` (the left summand of
`WallmanSpace X`) is a topological embedding, so `X` is identified with a subspace of `wX`. -/
theorem isEmbedding_inl_wallmanSpace' {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    IsEmbedding (fun x : X => (show WallmanSpace X from Sum.inl x)) := by
  have _unused := hX
  refine ⟨⟨le_antisymm ?_ ?_⟩, fun a b h => Sum.inl_injective h⟩
  · intro W hW
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
    exact isOpen_preimage_inl' hO
  · intro W hW
    exact isOpen_induced_iff.2 ⟨starOpen W, isOpen_starOpen hW, Set.ext fun x => mem_starOpen_inl_iff'⟩

/-- Engelking 3.6.23. Part 3: for a normal space `X`, the image of `X` in `wX` is dense. Together with
parts 1 and 2 this says `wX` is a compactification of `X`. -/
theorem denseRange_inl_wallmanSpace' {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    DenseRange (fun x : X => (show WallmanSpace X from Sum.inl x)) := by
  have _unused := hX
  refine dense_iff_inter_open.2 fun O hO ⟨p, hp⟩ => ?_
  obtain ⟨V, hV, hpV, hsub⟩ := exists_starOpen_between' hO hp
  rcases p with x | F
  · exact ⟨Sum.inl x, hsub hpV, x, rfl⟩
  · obtain ⟨A, hA, hAV⟩ := mem_starOpen_inr_iff'.1 hpV
    have hAne : A.Nonempty := by
      refine Set.nonempty_iff_ne_empty.2 fun h => ?_
      rw [h] at hA
      exact empty_notMem_of_mem_ultrafilterFamily F.2.1 hA
    obtain ⟨x, hxA⟩ := hAne
    exact ⟨Sum.inl x, hsub (mem_starOpen_inl_iff'.2 (hAV hxA)), x, rfl⟩

/-- The point `x` of `X`, viewed as a point of `wX` (the left summand). -/
private def inlW (X : Type u) [TopologicalSpace X] (x : X) : WallmanSpace X := Sum.inl x

/-- Engelking 3.6.23. Part 4: for a normal space `X`, the Wallman compactification `wX` is equivalent to the
Čech–Stone compactification `βX`. Here `βX` is written as Mathlib's `StoneCech X` with `stoneCechUnit`
(the book's `βX` for a Tychonoff space, see `betaCompactification`). Equivalence means a homeomorphism `wX → βX`
that restricts to the identity on `X`, that is, it commutes with the embeddings of `X`. -/
theorem wallmanSpace_equiv_stoneCech {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    ∃ h : WallmanSpace X ≃ₜ StoneCech X, ∀ x : X, h (Sum.inl x : WallmanSpace X) = stoneCechUnit x := by
  have hT1 : T1Space X := hX.1
  have hcompact : CompactSpace (WallmanSpace X) := compactSpace_wallman'
  have hT2 : T2Space (WallmanSpace X) := (t2Space_wallmanSpace_iff_isNormalSpace hT1).2 hX
  have hinl : Continuous (inlW X) :=
    continuous_def.2 fun O hO => isOpen_preimage_inl' hO
  have hg_unit : ∀ x : X, stoneCechExtend hinl (stoneCechUnit x) = inlW X x :=
    fun x => stoneCechExtend_stoneCechUnit hinl x
  -- Injectivity: distinct points of `βX` are separated by Urysohn functions, and their images
  -- under the extension land in disjoint stars of disjoint closed sets of `X`.
  have hinj : Function.Injective (stoneCechExtend hinl) := by
    intro ξ η hgξη
    by_contra hne
    obtain ⟨f, hf0, hf1, -⟩ :=
      exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := ξ))
        (isClosed_singleton (x := η)) (Set.disjoint_singleton.2 hne)
    have hfc : Continuous f := f.continuous
    have hξ : f ξ = 0 := by simpa using hf0 (Set.mem_singleton ξ)
    have hη : f η = 1 := by simpa using hf1 (Set.mem_singleton η)
    have hcont : Continuous (stoneCechExtend hinl) := continuous_stoneCechExtend hinl
    -- the closed sets `A₀ = {x : f(c x) ≤ 1/3}` and `A₁ = {x : 2/3 ≤ f(c x)}` of `X`
    have hA0 : IsClosed {x : X | f (stoneCechUnit x) ≤ 1 / 3} :=
      isClosed_le (hfc.comp continuous_stoneCechUnit) continuous_const
    have hA1 : IsClosed {x : X | 2 / 3 ≤ f (stoneCechUnit x)} :=
      isClosed_le continuous_const (hfc.comp continuous_stoneCechUnit)
    have hξA : stoneCechExtend hinl ξ ∈ starClosed {x : X | f (stoneCechUnit x) ≤ 1 / 3} := by
      have hT : IsClosed ((stoneCechExtend hinl) ⁻¹' starClosed {x : X | f (stoneCechUnit x) ≤ 1 / 3}) :=
        (isClosed_starClosed' hA0).preimage hcont
      have hsub : (stoneCechUnit : X → StoneCech X) '' {x | stoneCechUnit x ∈ {ζ | f ζ < 1 / 3}} ⊆
          (stoneCechExtend hinl) ⁻¹' starClosed {x : X | f (stoneCechUnit x) ≤ 1 / 3} := by
        rintro _ ⟨x, hx, rfl⟩
        have hx' : f (stoneCechUnit x) < 1 / 3 := hx
        rw [Set.mem_preimage, hg_unit x]
        exact mem_starClosed_inl_iff'.2 (le_of_lt hx')
      have hξV : ξ ∈ {ζ : StoneCech X | f ζ < 1 / 3} := by
        show f ξ < 1 / 3
        rw [hξ]
        norm_num
      exact closure_minimal hsub hT (mem_closure_unit_of_open (isOpen_lt hfc continuous_const) hξV)
    have hηA : stoneCechExtend hinl η ∈ starClosed {x : X | 2 / 3 ≤ f (stoneCechUnit x)} := by
      have hT : IsClosed ((stoneCechExtend hinl) ⁻¹' starClosed {x : X | 2 / 3 ≤ f (stoneCechUnit x)}) :=
        (isClosed_starClosed' hA1).preimage hcont
      have hsub : (stoneCechUnit : X → StoneCech X) '' {x | stoneCechUnit x ∈ {ζ | 2 / 3 < f ζ}} ⊆
          (stoneCechExtend hinl) ⁻¹' starClosed {x : X | 2 / 3 ≤ f (stoneCechUnit x)} := by
        rintro _ ⟨x, hx, rfl⟩
        have hx' : 2 / 3 < f (stoneCechUnit x) := hx
        rw [Set.mem_preimage, hg_unit x]
        exact mem_starClosed_inl_iff'.2 (le_of_lt hx')
      have hηV : η ∈ {ζ : StoneCech X | 2 / 3 < f ζ} := by
        show 2 / 3 < f η
        rw [hη]
        norm_num
      exact closure_minimal hsub hT (mem_closure_unit_of_open (isOpen_lt continuous_const hfc) hηV)
    have hdisj : Disjoint {x : X | f (stoneCechUnit x) ≤ 1 / 3} {x : X | 2 / 3 ≤ f (stoneCechUnit x)} := by
      refine Set.disjoint_left.2 fun x h0 h1 => ?_
      have h0' : f (stoneCechUnit x) ≤ 1 / 3 := h0
      have h1' : 2 / 3 ≤ f (stoneCechUnit x) := h1
      linarith
    rw [hgξη] at hξA
    exact Set.disjoint_left.1 (disjoint_starClosed' hdisj) hξA hηA
  -- Surjectivity: the image is compact, hence closed, and contains the dense copy of `X`.
  have hsurj : Function.Surjective (stoneCechExtend hinl) := by
    have hcl : IsClosed (Set.range (stoneCechExtend hinl)) :=
      (isCompact_range (continuous_stoneCechExtend hinl)).isClosed
    have hsub : Set.range (inlW X) ⊆ Set.range (stoneCechExtend hinl) := by
      rintro _ ⟨x, rfl⟩
      exact ⟨stoneCechUnit x, hg_unit x⟩
    have hcl' : closure (Set.range (inlW X)) ⊆ Set.range (stoneCechExtend hinl) :=
      closure_minimal hsub hcl
    have hdense : DenseRange (inlW X) := denseRange_inl_wallmanSpace' hX
    rw [hdense.closure_range] at hcl'
    exact fun p => hcl' (mem_univ p)
  let e : StoneCech X ≃ WallmanSpace X := Equiv.ofBijective _ ⟨hinj, hsurj⟩
  have he : Continuous e := continuous_stoneCechExtend hinl
  refine ⟨(Continuous.homeoOfEquivCompactToT2 (f := e) he).symm, fun x => ?_⟩
  show e.symm (inlW X x) = stoneCechUnit x
  rw [Equiv.symm_apply_eq]
  exact (hg_unit x).symm

end Engelking
