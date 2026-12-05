import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_D_ultrafilter_properties
import Engelking.Ch3.S3_6.I3_6_D_ultrafilter_extension
import Engelking.Ch3.S3_6.I3_6_D_star_complement
open Set Topology
namespace Engelking

universe u

/-! Private helpers. Points of `wX` are `Sum.inl x` (with `x : X`) or `Sum.inr F` (with `F` a free
ultrafilter); `starOpen` and `starClosed` are the sets `U*` and `A*` of the book. -/

/-- Membership of a point of `X` in `U*`. -/
private theorem mem_starOpen_inl_iff {X : Type u} [TopologicalSpace X] {U : Set X} {x : X} :
    (Sum.inl x : WallmanSpace X) ∈ starOpen U ↔ x ∈ U := Iff.rfl

/-- Membership of a free ultrafilter in `U*`. -/
private theorem mem_starOpen_inr_iff {X : Type u} [TopologicalSpace X] {U : Set X}
    {F : freeUltrafilterFamily X} :
    (Sum.inr F : WallmanSpace X) ∈ starOpen U ↔ ∃ A ∈ F.1, A ⊆ U := Iff.rfl

/-- Membership of a free ultrafilter in `A*`. -/
private theorem mem_starClosed_inr_iff {X : Type u} [TopologicalSpace X] {A : Set X}
    {F : freeUltrafilterFamily X} :
    (Sum.inr F : WallmanSpace X) ∈ starClosed A ↔ A ∈ F.1 := Iff.rfl

/-- Membership of a point of `X` in `A*`. -/
private theorem mem_starClosed_inl_iff {X : Type u} [TopologicalSpace X] {A : Set X} {x : X} :
    (Sum.inl x : WallmanSpace X) ∈ starClosed A ↔ x ∈ A := Iff.rfl

/-- The members of an ultrafilter in `𝒟(X)` are closed. -/
private theorem isClosed_of_mem_ultra {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) {A : Set X} (hA : A ∈ F) : IsClosed A :=
  hF.1.subset hA

/-- The whole space belongs to an ultrafilter in `𝒟(X)`. -/
private theorem univ_mem_ultra {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) : (univ : Set X) ∈ F := by
  obtain ⟨A, hA⟩ := hF.1.nonempty
  exact mem_of_subset_of_mem_ultrafilterFamily hF hA isClosed_univ (subset_univ A)

/-- A free ultrafilter misses some point of each point of `X`. -/
private theorem exists_notMem_of_free {X : Type u} [TopologicalSpace X]
    (G : freeUltrafilterFamily X) (x : X) : ∃ C ∈ G.1, x ∉ C := by
  have hx : x ∉ ⋂₀ G.1 := by
    rw [G.2.2]
    exact notMem_empty x
  simpa [Set.mem_sInter] using hx

/-- `A ↦ A*` sends a closed set to a closed set of `wX`. -/
private theorem isClosed_starClosed {X : Type u} [TopologicalSpace X] [T1Space X] {A : Set X}
    (hA : IsClosed A) : IsClosed (starClosed A) := by
  rw [starClosed_eq_univ_diff_starOpen_compl A hA, ← compl_eq_univ_sdiff]
  exact (isOpen_starOpen hA.isOpen_compl).isClosed_compl

/-- Monotonicity: `A ⊆ U` gives `A* ⊆ U*`. -/
private theorem starClosed_subset_starOpen {X : Type u} [TopologicalSpace X] {A U : Set X}
    (h : A ⊆ U) : starClosed A ⊆ starOpen U := by
  rintro (x | F) hp
  · exact h hp
  · exact ⟨A, hp, h⟩

/-- `∅* = ∅`. -/
private theorem starOpen_empty {X : Type u} [TopologicalSpace X] : starOpen (∅ : Set X) = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun p hp => ?_
  rcases p with x | F
  · exact hp
  · obtain ⟨A, hA, hAe⟩ := mem_starOpen_inr_iff.1 hp
    have hA0 : A = ∅ := subset_empty_iff.1 hAe
    exact empty_notMem_of_mem_ultrafilterFamily F.2.1 (hA0 ▸ hA)

/-- Disjoint closed sets have disjoint stars. -/
private theorem disjoint_starClosed {X : Type u} [TopologicalSpace X] {A B : Set X}
    (h : Disjoint A B) : Disjoint (starClosed A) (starClosed B) := by
  rw [Set.disjoint_left]
  rintro (x | F) hA hB
  · exact Set.disjoint_left.1 h hA hB
  · have hint : A ∩ B ∈ F.1 := inter_mem_of_mem_ultrafilterFamily F.2.1 hA hB
    rw [disjoint_iff_inter_eq_empty.1 h] at hint
    exact empty_notMem_of_mem_ultrafilterFamily F.2.1 hint

/-- The basis `{U* : U open}` of `wX`: every open set around a point contains a basic one. -/
private theorem exists_starOpen_between {X : Type u} [TopologicalSpace X]
    {O : Set (WallmanSpace X)} (hO : IsOpen O) {p : WallmanSpace X} (hp : p ∈ O) :
    ∃ V : Set X, IsOpen V ∧ p ∈ starOpen V ∧ starOpen V ⊆ O := by
  obtain ⟨t, ht, hpt, htO⟩ := (wallmanBase_baseAxioms X).isTopologicalBasis.isOpen_iff.1 hO p hp
  obtain ⟨V, hV, rfl⟩ := ht
  exact ⟨V, hV, hpt, htO⟩

/-- The copy of `X` in `wX` has open preimages of open sets of `wX`. -/
private theorem isOpen_preimage_inl {X : Type u} [TopologicalSpace X] {O : Set (WallmanSpace X)}
    (hO : IsOpen O) : IsOpen {x : X | (Sum.inl x : WallmanSpace X) ∈ O} := by
  refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
  obtain ⟨V, hV, hxV, hsub⟩ := exists_starOpen_between hO hx
  exact ⟨V, fun y hy => hsub (mem_starOpen_inl_iff.2 hy), hV, mem_starOpen_inl_iff.1 hxV⟩

/-- The whole space `X` has `univ* = univ`. -/
private theorem starClosed_univ {X : Type u} [TopologicalSpace X] :
    starClosed (univ : Set X) = univ := by
  refine eq_univ_of_forall fun p => ?_
  rcases p with x | F
  · exact mem_starClosed_inl_iff.2 (mem_univ x)
  · exact mem_starClosed_inr_iff.2 (univ_mem_ultra F.2.1)

/-- Finite intersections of members of an ultrafilter in `𝒟(X)` are members. -/
private theorem finset_inter_mem {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : F ∈ ultrafilterFamily X) {ι : Type u} (f : ι → Set X) (T : Finset ι)
    (hT : ∀ i ∈ T, f i ∈ F) : (⋂ i ∈ T, f i) ∈ F := by
  classical
  induction T using Finset.induction_on with
  | empty =>
    have h : (⋂ i ∈ (∅ : Finset ι), f i) = univ := by simp
    rw [h]
    exact univ_mem_ultra hF
  | insert a T ha ih =>
    rw [Finset.set_biInter_insert]
    exact inter_mem_of_mem_ultrafilterFamily hF (hT a (Finset.mem_insert_self a T))
      (ih fun i hi => hT i (Finset.mem_insert_of_mem hi))

/-- A finite family of closed sets whose stars share a point of `wX` has nonempty intersection. -/
private theorem nonempty_inter_of_mem_starClosed {X : Type u} [TopologicalSpace X] {ι : Type u}
    (f : ι → Set X) (T : Finset ι) (q : WallmanSpace X) (hq : ∀ i ∈ T, q ∈ starClosed (f i)) :
    (⋂ i ∈ T, f i).Nonempty := by
  classical
  rcases q with x | G
  · exact ⟨x, Set.mem_iInter₂.2 fun i hi => mem_starClosed_inl_iff.1 (hq i hi)⟩
  · have hmem : (⋂ i ∈ T, f i) ∈ G.1 :=
      finset_inter_mem G.2.1 f T fun i hi => mem_starClosed_inr_iff.1 (hq i hi)
    refine Set.nonempty_iff_ne_empty.2 fun h => ?_
    apply empty_notMem_of_mem_ultrafilterFamily G.2.1
    rw [← h]
    exact hmem

/-- Distinct points of `wX` are separated by stars of disjoint closed sets of `X`. -/
private theorem exists_separating_closed {X : Type u} [TopologicalSpace X] [T1Space X]
    {p q : WallmanSpace X} (hpq : p ≠ q) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      p ∈ starClosed A ∧ q ∈ starClosed B := by
  rcases p with x | F <;> rcases q with y | G
  · have hxy : x ≠ y := fun h => hpq (congrArg Sum.inl h)
    exact ⟨{x}, {y}, isClosed_singleton, isClosed_singleton, Set.disjoint_singleton.2 hxy,
      mem_starClosed_inl_iff.2 (mem_singleton x), mem_starClosed_inl_iff.2 (mem_singleton y)⟩
  · obtain ⟨C, hC, hxC⟩ := exists_notMem_of_free G x
    exact ⟨{x}, C, isClosed_singleton, isClosed_of_mem_ultra G.2.1 hC,
      Set.disjoint_singleton_left.2 hxC, mem_starClosed_inl_iff.2 (mem_singleton x),
      mem_starClosed_inr_iff.2 hC⟩
  · obtain ⟨C, hC, hyC⟩ := exists_notMem_of_free F y
    exact ⟨C, {y}, isClosed_of_mem_ultra F.2.1 hC, isClosed_singleton,
      Set.disjoint_singleton_right.2 hyC, mem_starClosed_inr_iff.2 hC,
      mem_starClosed_inl_iff.2 (mem_singleton y)⟩
  · have hFG : F.1 ≠ G.1 := fun h => hpq (congrArg Sum.inr (Subtype.ext h))
    obtain ⟨A, hA, A', hA', hAA'⟩ := exists_disjoint_of_ne_ultrafilterFamily F.2.1 G.2.1 hFG
    exact ⟨A, A', isClosed_of_mem_ultra F.2.1 hA, isClosed_of_mem_ultra G.2.1 hA',
      disjoint_iff_inter_eq_empty.2 hAA', mem_starClosed_inr_iff.2 hA,
      mem_starClosed_inr_iff.2 hA'⟩

/-- The family of closed sets `C` such that some `F s` lies in `C*`. -/
private def witnessFamily {X : Type u} [TopologicalSpace X] {S : Type u}
    (F : S → Set (WallmanSpace X)) : Set (Set X) :=
  {C | IsClosed C ∧ ∃ s, F s ⊆ starClosed C}

private theorem mem_witnessFamily_iff {X : Type u} [TopologicalSpace X] {S : Type u}
    {F : S → Set (WallmanSpace X)} {C : Set X} :
    C ∈ witnessFamily F ↔ IsClosed C ∧ ∃ s, F s ⊆ starClosed C := Iff.rfl

/-- The witness family of a family with the FIP has the FIP. -/
private theorem witnessFamily_fip {X : Type u} [TopologicalSpace X] [T1Space X] {S : Type u}
    (F : S → Set (WallmanSpace X)) (hfip : FiniteIntersectionProperty F) :
    FiniteIntersectionPropertySet (witnessFamily F) := by
  classical
  obtain ⟨⟨s0⟩, hfip'⟩ := hfip
  refine ⟨⟨⟨univ, mem_witnessFamily_iff.2 ⟨isClosed_univ, s0, ?_⟩⟩⟩, ?_⟩
  · rw [starClosed_univ]
    exact subset_univ _
  · intro T hT
    have hw : ∀ A : witnessFamily F, ∃ s, F s ⊆ starClosed (A : Set X) :=
      fun A => (mem_witnessFamily_iff.1 A.2).2
    choose idx hidx using hw
    obtain ⟨q, hq⟩ := hfip' (T.image idx) (Finset.Nonempty.image hT idx)
    have hq' : ∀ A ∈ T, q ∈ starClosed (A : Set X) := by
      intro A hA
      exact hidx A (Set.mem_iInter₂.1 hq (idx A) (Finset.mem_image_of_mem idx hA))
    exact nonempty_inter_of_mem_starClosed (fun A : witnessFamily F => (A : Set X)) T q
      (fun A hA => hq' A hA)

/-- Engelking 3.6.22 (compactness step). For a `T₁`-space `X`, the Wallman extension `wX` is compact. -/
private theorem compactSpace_wallman {X : Type u} [TopologicalSpace X] [T1Space X] :
    CompactSpace (WallmanSpace X) := by
  classical
  refine compactSpace_iff_closed_fip.2 fun {S} F hF hfip => ?_
  obtain ⟨Fu, hFu, hsub⟩ :=
    exists_ultrafilter_closedFamily_of_closed_fip (witnessFamily F)
      (fun C hC => (mem_witnessFamily_iff.1 hC).1) (witnessFamily_fip F hfip)
  have hp : ∃ p : WallmanSpace X, ∀ C ∈ Fu, p ∈ starClosed C := by
    by_cases hne : (⋂₀ Fu).Nonempty
    · obtain ⟨x, hx⟩ := hne
      exact ⟨Sum.inl x, fun C hC => Set.mem_sInter.1 hx C hC⟩
    · have hempty : ⋂₀ Fu = ∅ := Set.not_nonempty_iff_eq_empty.1 hne
      have hfree : Fu ∈ freeUltrafilterFamily X := by
        simp only [freeUltrafilterFamily, Set.mem_ofPred_eq]
        exact ⟨hFu, hempty⟩
      exact ⟨Sum.inr ⟨Fu, hfree⟩, fun C hC => mem_starClosed_inr_iff.2 hC⟩
  obtain ⟨p, hp⟩ := hp
  refine ⟨p, Set.mem_iInter.2 fun s => ?_⟩
  by_contra hps
  obtain ⟨V, hV, hpV, hsubV⟩ := exists_starOpen_between (hF s).isOpen_compl hps
  have hcl : IsClosed Vᶜ := hV.isClosed_compl
  have hsubC : F s ⊆ starClosed Vᶜ := by
    intro q hq
    rw [starClosed_eq_univ_diff_starOpen_compl Vᶜ hcl, compl_compl, Set.mem_sdiff]
    exact ⟨mem_univ q, fun hqV => hsubV hqV hq⟩
  have hmem : Vᶜ ∈ witnessFamily F := mem_witnessFamily_iff.2 ⟨hcl, s, hsubC⟩
  have h1 := hp Vᶜ (hsub hmem)
  rw [starClosed_eq_univ_diff_starOpen_compl Vᶜ hcl, compl_compl, Set.mem_sdiff] at h1
  exact h1.2 hpV

/-- Engelking 3.6.22. For a `T₁`-space `X`, the Wallman extension `wX` is Hausdorff exactly when `X` is normal
(in Engelking's sense, which includes `T₁`). -/
theorem t2Space_wallmanSpace_iff_isNormalSpace {X : Type u} [TopologicalSpace X] (hX : T1Space X) :
    T2Space (WallmanSpace X) ↔ IsNormalSpace X := by
  have := hX
  constructor
  · intro hT2
    refine ⟨hX, fun A B hA hB hAB => ?_⟩
    have : CompactSpace (WallmanSpace X) := compactSpace_wallman
    have hdisj : Disjoint (starClosed A) (starClosed B) :=
      disjoint_starClosed (disjoint_iff_inter_eq_empty.2 hAB)
    obtain ⟨u, v, hu, hv, hAu, hBv, huv⟩ :=
      NormalSpace.normal (starClosed A) (starClosed B) (isClosed_starClosed hA)
        (isClosed_starClosed hB) hdisj
    refine ⟨{x : X | (Sum.inl x : WallmanSpace X) ∈ u}, {x : X | (Sum.inl x : WallmanSpace X) ∈ v},
      isOpen_preimage_inl hu, isOpen_preimage_inl hv,
      fun a ha => hAu (mem_starClosed_inl_iff.2 ha),
      fun b hb => hBv (mem_starClosed_inl_iff.2 hb), ?_⟩
    refine disjoint_iff_inter_eq_empty.1 (Set.disjoint_left.2 fun x hxU hxV => ?_)
    exact Set.disjoint_left.1 huv hxU hxV
  · intro hN
    refine (t2Space_iff (WallmanSpace X)).2 fun p q hpq => ?_
    obtain ⟨A, B, hA, hB, hAB, hpA, hqB⟩ := exists_separating_closed hpq
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
      hN.2 A B hA hB (disjoint_iff_inter_eq_empty.1 hAB)
    refine ⟨starOpen U, starOpen V, isOpen_starOpen hU, isOpen_starOpen hV,
      starClosed_subset_starOpen hAU hpA, starClosed_subset_starOpen hBV hqB, ?_⟩
    rw [disjoint_iff_inter_eq_empty, ← starOpen_inter, hUV, starOpen_empty]

end Engelking
