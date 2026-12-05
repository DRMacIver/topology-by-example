import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_2.I3_2_1
import Engelking.Ch3.S3_6.I3_6_D_ultrafilter_properties
import Engelking.Ch3.S3_6.I3_6_D_ultrafilter_extension
import Engelking.Ch3.S3_6.I3_6_D_star_complement
import Engelking.Ch3.S3_6.I3_6_D_closed_star_identities
open Set Topology
namespace Engelking

universe u

/-! ### Private helpers for 3.6.21

Points of `wX` are `inl x` (points of `X`) or `inr F` (free ultrafilters). The sets `U*` and `A*`
are the glossary's `starOpen` and `starClosed`. The abbreviations `w21inl`, `w21inr` only fix the
type of the injections as `WallmanSpace X`, so that instance search and `simp` see the right type. -/

private abbrev w21inl {X : Type u} [TopologicalSpace X] (x : X) : WallmanSpace X := Sum.inl x

private abbrev w21inr {X : Type u} [TopologicalSpace X] (F : freeUltrafilterFamily X) :
    WallmanSpace X := Sum.inr F

private theorem w21_cases {X : Type u} [TopologicalSpace X] (p : WallmanSpace X) :
    (∃ x : X, p = w21inl x) ∨ ∃ F : freeUltrafilterFamily X, p = w21inr F := by
  rcases p with x | F
  · exact Or.inl ⟨x, rfl⟩
  · exact Or.inr ⟨F, rfl⟩

private theorem w21_inl_mem_starOpen {X : Type u} [TopologicalSpace X] {U : Set X} {x : X} :
    w21inl x ∈ starOpen U ↔ x ∈ U := Iff.rfl

private theorem w21_inl_mem_starClosed {X : Type u} [TopologicalSpace X] {A : Set X} {x : X} :
    w21inl x ∈ starClosed A ↔ x ∈ A := Iff.rfl

private theorem w21_inr_mem_starOpen {X : Type u} [TopologicalSpace X] {U : Set X}
    (F : freeUltrafilterFamily X) :
    w21inr F ∈ starOpen U ↔ ∃ A ∈ F.1, A ⊆ U := Iff.rfl

private theorem w21_inr_mem_starClosed {X : Type u} [TopologicalSpace X] {A : Set X}
    (F : freeUltrafilterFamily X) :
    w21inr F ∈ starClosed A ↔ A ∈ F.1 := Iff.rfl

/-- The closed family `𝒜` attached to a family `F` of subsets of `wX`. -/
private def w21ClosedCover {X : Type u} [TopologicalSpace X] {S : Type u}
    (F : S → Set (WallmanSpace X)) : Set (Set X) :=
  {A | IsClosed A ∧ ∃ s, F s ⊆ starClosed A}

private theorem w21_mem_closedCover {X : Type u} [TopologicalSpace X] {S : Type u}
    {F : S → Set (WallmanSpace X)} {A : Set X} :
    A ∈ w21ClosedCover F ↔ IsClosed A ∧ ∃ s, F s ⊆ starClosed A :=
  Iff.rfl

/-- The family `𝓑` of `wX` as a Mathlib topological basis. -/
private theorem w21_basis {X : Type u} [TopologicalSpace X] :
    @TopologicalSpace.IsTopologicalBasis (WallmanSpace X) (wallmanTopologicalSpace X)
      (wallmanBase X) :=
  (wallmanBase_baseAxioms X).isTopologicalBasis

/-- Every open set containing `p` contains some `U*` (with `U` open) that still contains `p`. -/
private theorem w21_exists_starOpen {X : Type u} [TopologicalSpace X] {O : Set (WallmanSpace X)}
    (hO : IsOpen O) {p : WallmanSpace X} (hp : p ∈ O) :
    ∃ U : Set X, IsOpen U ∧ p ∈ starOpen U ∧ starOpen U ⊆ O := by
  obtain ⟨v, ⟨U, hU, rfl⟩, hpv, hvO⟩ := (w21_basis (X := X)).exists_subset_of_mem_open hp hO
  exact ⟨U, hU, hpv, hvO⟩

/-- The preimage of an open subset of `wX` under the inclusion of `X` is open in `X`. -/
private theorem w21_isOpen_preimage_inl {X : Type u} [TopologicalSpace X]
    {V : Set (WallmanSpace X)} (hV : IsOpen V) :
    IsOpen ((w21inl : X → WallmanSpace X) ⁻¹' V) := by
  obtain ⟨S, hS, rfl⟩ := (w21_basis (X := X)).open_eq_sUnion hV
  rw [Set.preimage_sUnion]
  refine isOpen_biUnion fun W hW => ?_
  obtain ⟨U, hU, rfl⟩ := hS hW
  have h : ((w21inl : X → WallmanSpace X) ⁻¹' starOpen U) = U := Set.ext fun x => Iff.rfl
  rw [h]
  exact hU

/-- `A*` is closed in `wX` when `A` is closed in a `T₁`-space. -/
private theorem w21_isClosed_starClosed {X : Type u} [TopologicalSpace X] [T1Space X] {A : Set X}
    (hA : IsClosed A) : IsClosed (starClosed A) := by
  rw [starClosed_eq_univ_diff_starOpen_compl A hA, ← Set.compl_eq_univ_sdiff]
  exact (isOpen_starOpen hA.isOpen_compl).isClosed_compl

/-- `(X ∖ U)* = wX ∖ U*` for open `U` (identity (7)). -/
private theorem w21_starClosed_compl {X : Type u} [TopologicalSpace X] [T1Space X] {U : Set X}
    (hU : IsOpen U) : starClosed Uᶜ = (starOpen U)ᶜ := by
  rw [starOpen_eq_univ_diff_starClosed_compl U hU, ← Set.compl_eq_univ_sdiff, compl_compl]

/-- A point lying in `A*` for every closed `A` with `C ⊆ A*` lies in the closed set `C`. -/
private theorem w21_mem_of_forall_starClosed {X : Type u} [TopologicalSpace X] [T1Space X]
    {C : Set (WallmanSpace X)} (hC : IsClosed C) {q : WallmanSpace X}
    (h : ∀ A : Set X, IsClosed A → C ⊆ starClosed A → q ∈ starClosed A) : q ∈ C := by
  by_contra hq
  obtain ⟨U, hU, hqU, hUsub⟩ := w21_exists_starOpen hC.isOpen_compl (p := q) hq
  have hsub : C ⊆ starClosed Uᶜ := by
    rw [w21_starClosed_compl hU]
    exact fun y hy hyU => hUsub hyU hy
  have hcl := h Uᶜ hU.isClosed_compl hsub
  rw [w21_starClosed_compl hU] at hcl
  exact hcl hqU

/-- The star of the empty set is empty. -/
private theorem w21_starClosed_empty {X : Type u} [TopologicalSpace X] :
    starClosed (∅ : Set X) = ∅ := by
  ext p
  rcases w21_cases p with ⟨x, rfl⟩ | ⟨F, rfl⟩
  · simp [w21_inl_mem_starClosed]
  · constructor
    · intro h
      exact absurd ((w21_inr_mem_starClosed F).1 h) (empty_notMem_of_mem_ultrafilterFamily F.2.1)
    · intro h
      simp at h

/-- Every ultrafilter in `𝒟(X)` contains the whole space. -/
private theorem w21_univ_mem {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) : (univ : Set X) ∈ F := by
  obtain ⟨hFf, -⟩ := (hF : IsUltrafilterIn (closedFamily X) F)
  obtain ⟨A, hA⟩ := hFf.nonempty
  exact hFf.superset_mem A hA univ isClosed_univ (subset_univ A)

/-- If the star of `q` contains each `A i` (`i ∈ T`), then the finite intersection is nonempty. -/
private theorem w21_nonempty_biInter {X : Type u} [TopologicalSpace X] {ι : Type*}
    (T : Finset ι) (A : ι → Set X) {q : WallmanSpace X} (hq : ∀ i ∈ T, q ∈ starClosed (A i)) :
    (⋂ i ∈ T, A i).Nonempty := by
  classical
  rcases w21_cases q with ⟨x, rfl⟩ | ⟨G, rfl⟩
  · exact ⟨x, Set.mem_iInter₂.2 fun i hi => w21_inl_mem_starClosed.1 (hq i hi)⟩
  · have hG : G.1 ∈ ultrafilterFamily X := G.2.1
    have hmem : ∀ S : Finset ι, (∀ i ∈ S, A i ∈ G.1) → (⋂ i ∈ S, A i) ∈ G.1 := by
      intro S
      induction S using Finset.induction_on with
      | empty => intro _; simpa using w21_univ_mem hG
      | insert j S hj ih =>
        intro h
        rw [Finset.set_biInter_insert]
        exact inter_mem_of_mem_ultrafilterFamily hG (h j (Finset.mem_insert_self j S))
          (ih fun i hi => h i (Finset.mem_insert_of_mem hi))
    have hne : (⋂ i ∈ T, A i) ∈ G.1 := hmem T fun i hi => (w21_inr_mem_starClosed G).1 (hq i hi)
    refine Set.nonempty_iff_ne_empty.2 fun h => ?_
    rw [h] at hne
    exact empty_notMem_of_mem_ultrafilterFamily hG hne

/-- A singleton `{x}` is not a member of a free ultrafilter. -/
private theorem w21_singleton_not_mem_free {X : Type u} [TopologicalSpace X] {x : X}
    (G : freeUltrafilterFamily X) : ({x} : Set X) ∉ G.1 := by
  intro h
  have hsing : ∀ A ∈ G.1, x ∈ A := by
    intro A hA
    have hmem : A ∩ {x} ∈ G.1 := inter_mem_of_mem_ultrafilterFamily G.2.1 hA h
    have hne : (A ∩ {x}).Nonempty :=
      Set.nonempty_iff_ne_empty.2 fun h' => empty_notMem_of_mem_ultrafilterFamily G.2.1 (h' ▸ hmem)
    obtain ⟨y, hy1, hy2⟩ := hne
    have hyx : y = x := hy2
    exact hyx ▸ hy1
  have hx : x ∈ ⋂₀ G.1 := Set.mem_sInter.2 hsing
  have hG2 : ⋂₀ G.1 = ∅ := G.2.2
  rw [hG2] at hx
  simp at hx

/-! ### The statements of 3.6.21 -/

/-- Engelking 3.6.21. For a `T₁`-space `X`, the points of `X` inside the Wallman extension `wX` carry the
original topology of `X`: the map `x ↦ x` is a topological embedding into `wX`. -/
theorem isEmbedding_inl_wallmanSpace (X : Type u) [TopologicalSpace X] [T1Space X] :
    IsEmbedding (Y := WallmanSpace X) (Sum.inl) := by
  show IsEmbedding (w21inl : X → WallmanSpace X)
  refine ⟨⟨?_⟩, Sum.inl_injective⟩
  ext U
  rw [isOpen_induced_iff]
  constructor
  · intro hU
    exact ⟨starOpen U, isOpen_starOpen hU, Set.ext fun x => Iff.rfl⟩
  · rintro ⟨V, hV, rfl⟩
    exact w21_isOpen_preimage_inl hV

/-- Engelking 3.6.21. For a `T₁`-space `X`, the copy of `X` is dense in the Wallman extension `wX`. -/
theorem denseRange_inl_wallmanSpace (X : Type u) [TopologicalSpace X] [T1Space X] :
    DenseRange (X := WallmanSpace X) (Sum.inl) := by
  show Dense (Set.range (w21inl : X → WallmanSpace X))
  rw [dense_iff_inter_open]
  intro O hO hne
  obtain ⟨p, hp⟩ := hne
  obtain ⟨U, -, hpU, hUO⟩ := w21_exists_starOpen hO hp
  rcases w21_cases p with ⟨x, rfl⟩ | ⟨F, rfl⟩
  · exact ⟨w21inl x, hUO hpU, ⟨x, rfl⟩⟩
  · obtain ⟨A, hA, hAU⟩ := (w21_inr_mem_starOpen F).1 hpU
    obtain ⟨y, hy⟩ : A.Nonempty :=
      Set.nonempty_iff_ne_empty.2 fun h => empty_notMem_of_mem_ultrafilterFamily F.2.1 (h ▸ hA)
    exact ⟨w21inl y, hUO (w21_inl_mem_starOpen.2 (hAU hy)), ⟨y, rfl⟩⟩

/-- Engelking 3.6.21. For a `T₁`-space `X`, the Wallman extension `wX` is a `T₁`-space. -/
theorem t1Space_wallmanSpace (X : Type u) [TopologicalSpace X] [T1Space X] :
    T1Space (WallmanSpace X) := by
  refine ⟨fun p => ?_⟩
  rcases w21_cases p with ⟨x, rfl⟩ | ⟨G, rfl⟩
  · have heq : ({w21inl x} : Set (WallmanSpace X)) = starClosed {x} := by
      ext q
      rcases w21_cases q with ⟨y, rfl⟩ | ⟨G', rfl⟩
      · rw [w21_inl_mem_starClosed, Set.mem_singleton_iff, Set.mem_singleton_iff]
        exact Sum.inl_injective.eq_iff
      · constructor
        · intro h
          simp at h
        · intro h
          exact absurd ((w21_inr_mem_starClosed G').1 h) (w21_singleton_not_mem_free G')
    rw [heq]
    exact w21_isClosed_starClosed isClosed_singleton
  · have hGu : IsUltrafilterIn (closedFamily X) G.1 := G.2.1
    have heq : ({w21inr G} : Set (WallmanSpace X)) = ⋂ A ∈ G.1, starClosed A := by
      ext q
      rcases w21_cases q with ⟨y, rfl⟩ | ⟨G', rfl⟩
      · constructor
        · intro h
          simp at h
        · intro h
          exfalso
          have hy : ∀ A ∈ G.1, y ∈ A :=
            fun A hA => w21_inl_mem_starClosed.1 (Set.mem_iInter₂.1 h A hA)
          have hyI : y ∈ ⋂₀ G.1 := Set.mem_sInter.2 hy
          have hG2 : ⋂₀ G.1 = ∅ := G.2.2
          rw [hG2] at hyI
          simp at hyI
      · constructor
        · intro h
          have hG' : G' = G := Sum.inr_injective (Set.mem_singleton_iff.1 h)
          rw [hG']
          exact Set.mem_iInter₂.2 fun A hA => (w21_inr_mem_starClosed G).2 hA
        · intro h
          have hsub : G.1 ⊆ G'.1 := fun A hA =>
            (w21_inr_mem_starClosed G').1 (Set.mem_iInter₂.1 h A hA)
          have hG'f : IsFilterIn (closedFamily X) G'.1 :=
            (G'.2.1 : IsUltrafilterIn (closedFamily X) G'.1).1
          have heqF : G'.1 = G.1 := hGu.2 G'.1 hG'f hsub
          exact Set.mem_singleton_iff.2 (congrArg Sum.inr (Subtype.ext heqF))
    rw [heq]
    exact isClosed_biInter fun A hA => w21_isClosed_starClosed (hGu.1.subset hA : IsClosed A)

/-- Engelking 3.6.21. For a `T₁`-space `X`, the Wallman extension `wX` is quasi-compact. -/
theorem compactSpace_wallmanSpace (X : Type u) [TopologicalSpace X] [T1Space X] :
    CompactSpace (WallmanSpace X) := by
  classical
  refine Engelking.compactSpace_iff_closed_fip.2 ?_
  intro S F hF hfip
  obtain ⟨⟨s0⟩, hfip'⟩ := hfip
  have hunivmem : (univ : Set X) ∈ w21ClosedCover F := by
    refine w21_mem_closedCover.2 ⟨isClosed_univ, s0, fun p _ => ?_⟩
    rcases w21_cases p with ⟨x, rfl⟩ | ⟨G, rfl⟩
    · exact w21_inl_mem_starClosed.2 (mem_univ x)
    · exact (w21_inr_mem_starClosed G).2 (w21_univ_mem G.2.1)
  have hfipA : FiniteIntersectionPropertySet (w21ClosedCover F) := by
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
    refine ⟨⟨⟨univ, hunivmem⟩⟩, fun T hT => ?_⟩
    choose w hw using fun A : w21ClosedCover F => (w21_mem_closedCover.1 A.2).2
    obtain ⟨q, hq⟩ := hfip' (T.image w) (hT.image w)
    refine w21_nonempty_biInter T (fun A : w21ClosedCover F => (A : Set X)) (q := q) fun A hA => ?_
    exact hw A (Set.mem_iInter₂.1 hq (w A) (Finset.mem_image_of_mem w hA))
  obtain ⟨G, hGu, hG𝒜⟩ := exists_ultrafilter_closedFamily_of_closed_fip (w21ClosedCover F)
    (fun A hA => (w21_mem_closedCover.1 hA).1) hfipA
  obtain ⟨q, hq⟩ : ∃ q : WallmanSpace X, ∀ A ∈ w21ClosedCover F, q ∈ starClosed A := by
    by_cases hne : (⋂₀ G).Nonempty
    · obtain ⟨x, hx⟩ := hne
      exact ⟨w21inl x, fun A hA => w21_inl_mem_starClosed.2 (Set.mem_sInter.1 hx A (hG𝒜 hA))⟩
    · have hempty : ⋂₀ G = ∅ := Set.not_nonempty_iff_eq_empty.1 hne
      have hfree : G ∈ freeUltrafilterFamily X := by
        show G ∈ ultrafilterFamily X ∧ ⋂₀ G = ∅
        exact ⟨hGu, hempty⟩
      exact ⟨w21inr ⟨G, hfree⟩, fun A hA => (w21_inr_mem_starClosed ⟨G, hfree⟩).2 (hG𝒜 hA)⟩
  refine ⟨q, Set.mem_iInter.2 fun s => w21_mem_of_forall_starClosed (hF s) fun A hA hFA => ?_⟩
  exact hq A (w21_mem_closedCover.2 ⟨hA, s, hFA⟩)

/-- Engelking 3.6.21. For a `T₁`-space `X`, every continuous map `f` of `X` into a compact space `Z` extends
to a continuous map `F` on the Wallman extension `wX`, with `F` agreeing with `f` on the copy of `X`. -/
theorem exists_continuous_extension_wallmanSpace (X : Type u) [TopologicalSpace X] [T1Space X]
    (Z : Type u) [TopologicalSpace Z] (hZ : IsCompactSpace Z) (f : X → Z) (hf : Continuous f) :
    ∃ F : WallmanSpace X → Z, Continuous F ∧ ∀ x : X, F (Sum.inl x) = f x := by
  let e := (isEmbedding_inl_wallmanSpace X).toHomeomorph
  have hψ : ∀ a : Set.range (w21inl : X → WallmanSpace X), w21inl (e.symm a) = a.1 := fun a =>
    congrArg Subtype.val (e.apply_symm_apply a)
  let g : Set.range (w21inl : X → WallmanSpace X) → Z := fun a => f (e.symm a)
  have hg : Continuous g := hf.comp e.symm.continuous
  have hdense : Dense (Set.range (w21inl : X → WallmanSpace X)) :=
    denseRange_inl_wallmanSpace X
  have hyp : ∀ B₁ B₂ : Set Z, IsClosed B₁ → IsClosed B₂ → Disjoint B₁ B₂ →
      Disjoint (closure (Subtype.val '' (g ⁻¹' B₁))) (closure (Subtype.val '' (g ⁻¹' B₂))) := by
    have hC : ∀ B : Set Z, IsClosed B →
        closure (Subtype.val '' (g ⁻¹' B)) ⊆ starClosed (f ⁻¹' B) := by
      intro B hB
      apply closure_minimal _ (w21_isClosed_starClosed (hB.preimage hf))
      rintro _ ⟨a, ha, rfl⟩
      rw [← hψ a]
      exact w21_inl_mem_starClosed.2 ha
    intro B₁ B₂ h₁ h₂ hd
    have hdisj : Disjoint (starClosed (f ⁻¹' B₁)) (starClosed (f ⁻¹' B₂)) := by
      rw [Set.disjoint_iff_inter_eq_empty, ← starClosed_inter_eq_inter_starClosed
        (h₁.preimage hf) (h₂.preimage hf), ← Set.preimage_inter,
        Set.disjoint_iff_inter_eq_empty.1 hd, Set.preimage_empty, w21_starClosed_empty]
    exact Disjoint.mono (hC B₁ h₁) (hC B₂ h₂) hdisj
  obtain ⟨F, hF, hFg⟩ :=
    (Engelking.isContinuouslyExtendable_iff_disjoint_closures_preimage
      (Set.range (w21inl : X → WallmanSpace X)) hdense g hg hZ).2 hyp
  refine ⟨F, hF, fun x => ?_⟩
  show F (w21inl x) = f x
  have h1 : F (w21inl x) = g ⟨w21inl x, ⟨x, rfl⟩⟩ := congrFun hFg ⟨w21inl x, ⟨x, rfl⟩⟩
  have h2 : e.symm ⟨w21inl x, ⟨x, rfl⟩⟩ = x := Sum.inl_injective (hψ ⟨w21inl x, ⟨x, rfl⟩⟩)
  rw [h1]
  show f (e.symm ⟨w21inl x, ⟨x, rfl⟩⟩) = f x
  rw [h2]

end Engelking
