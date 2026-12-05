import Engelking.Glossary.Ch8
import Engelking.Ch3.S3_3.I3_3_21
import Engelking.Ch3.S3_4.I3_4_20
import Engelking.Ch3.S3_4.I3_4_21
import Engelking.Ch8.S8_2.I8_2_8
import Engelking.Ch8.S8_2.I8_2_9
open Set Topology
namespace Engelking

universe u v

/-- Helper (the closure part of Engelking 3.4.17, with the two spaces allowed in different universes):
the closure of an evenly continuous family of maps into a regular space is evenly continuous. -/
private theorem evenlyContinuous_closure_aux {X : Type*} {Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : IsRegularSpace Y) (F : Set (X → Y))
    (hF : IsEvenlyContinuous F) : IsEvenlyContinuous (closure F) := by
  have : RegularSpace Y := (isRegularSpace_iff.1 hY).2
  intro x0 y0 V hV
  -- a closed neighbourhood `t` of `y0` inside `V`
  obtain ⟨t, ht, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hV.1.mem_nhds hV.2)
  have ht' : IsNbhd y0 (interior t) := ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 ht⟩
  obtain ⟨U, W, hU, hW, hcond⟩ := hF x0 y0 (interior t) ht'
  have hS : IsClosed ({g : X → Y | g x0 ∉ W} ∪ ⋂ u ∈ U, (fun g : X → Y => g u) ⁻¹' t) := by
    refine IsClosed.union ?_ ?_
    · have hc : IsClosed ((fun g : X → Y => g x0) ⁻¹' Wᶜ) :=
        hW.1.isClosed_compl.preimage (continuous_apply x0)
      exact hc
    · exact isClosed_biInter fun u _ => htc.preimage (continuous_apply u)
  have hFS : F ⊆ {g : X → Y | g x0 ∉ W} ∪ ⋂ u ∈ U, (fun g : X → Y => g u) ⁻¹' t := by
    intro f hf
    by_cases h : f x0 ∈ W
    · right
      simp only [mem_iInter, mem_preimage]
      intro u hu
      exact interior_subset (hcond f hf h u hu)
    · left
      exact h
  refine ⟨U, W, hU, hW, fun f hf hfx u hu => ?_⟩
  rcases closure_minimal hFS hS hf with h | h
  · exact absurd hfx h
  · have hu' : f u ∈ t := mem_iInter₂.1 h u hu
    exact htV hu'

/-- Helper: the closure of an evenly continuous family into a regular space consists of continuous maps. -/
private theorem closure_subset_continuous_aux {X : Type*} {Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : IsRegularSpace Y) (F : Set (X → Y))
    (hF : IsEvenlyContinuous F) : closure F ⊆ {f : X → Y | Continuous f} := by
  intro f hf
  exact (evenlyContinuous_closure_aux hY F hF).continuous hf

/-- Engelking 8.2.11. Compactness criterion for closed subsets of the function space `C(X, Y)` with the
compact-open topology, when `X` is a k-space and `Y` is a Tychonoff space with a uniformity `𝒰`.
A closed `F` is compact iff, for every compact `Z ⊆ X`, the restricted family `F|Z` is equicontinuous
(with respect to `𝒰`), and for every `x ∈ X` the set of values `{f x : f ∈ F}` has compact closure.
Equicontinuity of the restrictions is measured with the given uniformity `𝒰` on `Y`. -/
theorem isCompact_iff_restrict_isEquicontinuous_and_pointwise_isCompact_closure {X : Type u}
    [TopologicalSpace X] (hX : IsKSpace X) {Y : Type v} [TopologicalSpace Y] (hY : IsTychonoff Y)
    (U : Set (Set (Y × Y))) (hU : IsUniformityOnSpace Y U)
    (F : Set C(X, Y)) (hF : @IsClosed C(X, Y) ContinuousMap.compactOpen F) :
    @IsCompact C(X, Y) ContinuousMap.compactOpen F ↔
      ((∀ Z : Set X, IsCompact Z →
          IsEquicontinuousWrt U (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z)) ∧
        ∀ x : X, IsCompact (closure ((fun f : C(X, Y) => f x) '' F))) := by
  have hYreg : IsRegularSpace Y := by
    obtain ⟨h1, h2⟩ := isTychonoff_iff.1 hY
    exact isRegularSpace_iff.2 ⟨h1, inferInstance⟩
  constructor
  · intro hc
    obtain ⟨hEC, hK⟩ :=
      (isCompact_iff_evenlyContinuous_and_compact_closure_image X Y hX hYreg F hF).1 hc
    refine ⟨fun Z _ => ?_, hK⟩
    -- the restricted family is evenly continuous (as in 3.4.21)
    have hEZ : IsEvenlyContinuous (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) := by
      intro x y V hV
      obtain ⟨U', W, hU', hW, h⟩ := hEC x.1 y V hV
      refine ⟨Subtype.val ⁻¹' U', W, ⟨hU'.1.preimage continuous_subtype_val, hU'.2⟩, hW, ?_⟩
      rintro _ ⟨f, hf, rfl⟩ hfW u hu
      exact h f hf hfW u hu
    have hcompZ : ∀ z : Z, IsCompact (closure ((fun g : Z → Y => g z) ''
        restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z)) := by
      intro z
      have himg : (fun g : Z → Y => g z) ''
          restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z =
          (fun f : C(X, Y) => f z.1) '' F := by
        simp only [restrictFamily, Set.image_image]
      rw [himg]
      exact hK z.1
    exact isEquicontinuousWrt_of_isEvenlyContinuousFamily_of_isCompact_closure hY U hU.1 hU.2
      (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z)
      (fun g hg => hEZ.continuous hg) hEZ hcompZ
  · rintro ⟨hA, hK⟩
    -- each restriction is evenly continuous, by 8.2.8 applied to the restricted maps
    have hA' : ∀ Z : Set X, IsCompact Z →
        IsEvenlyContinuous (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) := by
      intro Z hZ
      let Fz : Set C(Z, Y) := (fun f : C(X, Y) =>
        (⟨fun z : Z => f z, f.continuous.comp continuous_subtype_val⟩ : C(Z, Y))) '' F
      have hE : (fun f : C(Z, Y) => (f : Z → Y)) '' Fz =
          restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z := by
        simp only [Fz, restrictFamily, Set.image_image]
        rfl
      have hI : IsEquicontinuousWrt U ((fun f : C(Z, Y) => (f : Z → Y)) '' Fz) := by
        rw [hE]
        exact hA Z hZ
      have hev := isEvenlyContinuousFamily_of_isEquicontinuousWrt hY U hU Fz hI
      rw [hE] at hev
      exact hev
    have hX2 : T2Space X := hX.1
    -- Restrictions of the values of `closure` to compact sets.
    have hres : ∀ (Z : Set X) (h : X → Y), h ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) →
        (fun z : Z => h z) ∈ closure (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) := by
      intro Z h hh
      have hc : Continuous (fun k : X → Y => fun z : Z => k z) :=
        continuous_pi fun z => continuous_apply (z : X)
      exact image_closure_subset_closure_image hc ⟨h, hh, rfl⟩
    -- The closure of the family in `Y^X` (product topology) is compact.
    have hcl : IsCompact (closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) := by
      have hpi : IsCompact (Set.pi univ fun x : X => closure ((fun f : C(X, Y) => f x) '' F)) :=
        isCompact_univ_pi fun x => hK x
      refine hpi.of_isClosed_subset isClosed_closure ?_
      intro g hg x _
      have h1 := image_closure_subset_closure_image (continuous_apply x)
        (mem_image_of_mem (fun k : X → Y => k x) hg)
      have h2 : (fun k : X → Y => k x) '' ((fun f : C(X, Y) => (f : X → Y)) '' F) =
          (fun f : C(X, Y) => f x) '' F := by
        rw [Set.image_image]
      rw [h2] at h1
      exact h1
    -- Every element of the closure is continuous.
    have hcont : ∀ g ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F), Continuous g := by
      intro g hg
      refine (continuous_iff_forall_compact_restrict_continuous hX g).2 ?_
      intro Z hZ
      have hZc : IsCompact Z := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hZ).2
      exact (closure_subset_continuous_aux hYreg _ (hA' Z hZc)) (hres Z g hg)
    -- Local lemma: on a compact `Z`, the evenly continuous family controls the values on `Z`
    -- uniformly for elements of the closure.
    have hL : ∀ (Z : Set X), IsCompact Z → ∀ (V : Set Y), IsOpen V →
        ∀ g : X → Y, g ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) → MapsTo g Z V →
        ∃ N : Set (X → Y), IsOpen N ∧ g ∈ N ∧
          ∀ h : X → Y, h ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) → h ∈ N →
            MapsTo h Z V := by
      intro Z hZ V hV g hg hgV
      have hG := evenlyContinuous_closure_aux hYreg
        (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) (hA' Z hZ)
      have hZc : CompactSpace ↥Z := isCompact_iff_compactSpace.1 hZ
      choose U' W hU' hW hcond using fun x : ↥Z => hG x (g x.1) V ⟨hV, hgV x.2⟩
      obtain ⟨t, ht⟩ := (isCompact_univ (X := ↥Z)).elim_finite_subcover U' (fun x => (hU' x).1)
        (fun u _ => mem_iUnion.2 ⟨u, (hU' u).2⟩)
      refine ⟨⋂ x ∈ t, (fun k : X → Y => k x.1) ⁻¹' W x, ?_, ?_, ?_⟩
      · exact isOpen_biInter_finset fun x _ => (hW x).1.preimage (continuous_apply _)
      · exact mem_iInter₂.2 fun x _ => (hW x).2
      · intro h hh hN u hu
        have hu' : (⟨u, hu⟩ : ↥Z) ∈ ⋃ x ∈ t, U' x := ht (mem_univ _)
        obtain ⟨x, hxt, hxU⟩ := mem_iUnion₂.1 hu'
        have hN' : h x.1 ∈ W x := mem_iInter₂.1 hN x hxt
        exact hcond x _ (hres Z h hh) hN' ⟨u, hu⟩ hxU
    -- Local pieces of the compact-open topology.
    have hloc : ∀ O : Set C(X, Y), IsOpen O → ∀ f ∈ O,
        (f : X → Y) ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) →
        ∃ N : Set (X → Y), IsOpen N ∧ (f : X → Y) ∈ N ∧
          ∀ h : C(X, Y), (h : X → Y) ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) →
            (h : X → Y) ∈ N → h ∈ O := by
      intro O hO
      induction hO with
      | basic s hs =>
        obtain ⟨K, hK', V, hV, rfl⟩ := hs
        intro f hf hfc
        obtain ⟨N, hN, hfN, hNc⟩ := hL K hK' V hV f hfc hf
        exact ⟨N, hN, hfN, fun h hh hhN => hNc h hh hhN⟩
      | univ =>
        intro f _ _
        exact ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ => mem_univ _⟩
      | inter s t _ _ ih1 ih2 =>
        intro f hf hfc
        obtain ⟨N1, hN1, hf1, k1⟩ := ih1 f hf.1 hfc
        obtain ⟨N2, hN2, hf2, k2⟩ := ih2 f hf.2 hfc
        exact ⟨N1 ∩ N2, hN1.inter hN2, ⟨hf1, hf2⟩,
          fun h hh hhN => ⟨k1 h hh hhN.1, k2 h hh hhN.2⟩⟩
      | sUnion S _ ih =>
        intro f hf hfc
        obtain ⟨s, hs, hfs⟩ := hf
        obtain ⟨N, hN, hfN, k⟩ := ih s hs f hfs hfc
        exact ⟨N, hN, hfN, fun h hh hhN => ⟨s, hs, k h hh hhN⟩⟩
    -- `F` is closed in the compact-open topology, and the closure is the family itself.
    have hFeq : {f : C(X, Y) | (f : X → Y) ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F)} = F := by
      ext f
      constructor
      · intro hf
        by_contra hfF
        obtain ⟨N, hN, hfN, k⟩ := hloc Fᶜ hF.isOpen_compl f hfF hf
        obtain ⟨y, hyN, hyS⟩ := (mem_closure_iff.1 hf) N hN hfN
        obtain ⟨g, hgF, rfl⟩ := hyS
        exact k g (subset_closure ⟨g, hgF, rfl⟩) hyN hgF
      · intro hfF
        exact subset_closure ⟨f, hfF, rfl⟩
    -- The map from the compact closure to `C(X, Y)`, and its continuity.
    have : CompactSpace ↥(closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) :=
      isCompact_iff_compactSpace.1 hcl
    have hhc : Continuous (fun a : ↥(closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) =>
        (⟨a.1, hcont a.1 a.2⟩ : C(X, Y))) := by
      apply continuous_generateFrom_iff.2
      intro s hs
      obtain ⟨K, hK', V, hV, rfl⟩ := Set.mem_image2.1 hs
      refine isOpen_iff_forall_mem_open.2 fun a ha => ?_
      obtain ⟨N, hN, haN, hNc⟩ := hL K hK' V hV a.1 a.2 ha
      exact ⟨Subtype.val ⁻¹' N, fun b hb => hNc b.1 b.2 hb, hN.preimage continuous_subtype_val, haN⟩
    have hrange : Set.range (fun a : ↥(closure ((fun f : C(X, Y) => (f : X → Y)) '' F)) =>
        (⟨a.1, hcont a.1 a.2⟩ : C(X, Y))) = F := by
      ext f
      constructor
      · rintro ⟨a, rfl⟩
        exact (Set.ext_iff.1 hFeq _).1 a.2
      · intro hf
        exact ⟨⟨(f : X → Y), (Set.ext_iff.1 hFeq f).2 hf⟩, ContinuousMap.ext fun _ => rfl⟩
    have hfin := isCompact_range hhc
    rwa [hrange] at hfin

end Engelking
