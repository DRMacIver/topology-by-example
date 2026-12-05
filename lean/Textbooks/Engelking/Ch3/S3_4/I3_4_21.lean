import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_5.I2_5_7
import Engelking.Ch3.S3_2.I3_2_13
import Engelking.Ch3.S3_3.I3_3_21
import Engelking.Ch3.S3_4.I3_4_11
import Engelking.Ch3.S3_4.I3_4_17
import Engelking.Ch3.S3_4.I3_4_20
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.4.21. Let `X` be a k-space and `Y` a regular space. A closed subset `F` of `Y^X = C(X, Y)`
(with the compact-open topology) is compact if and only if two conditions hold: the restriction of `F`
to each compact `Z ⊆ X` is an evenly continuous family, and for each `x ∈ X` the set of values `{f x : f ∈ F}`
has compact closure in `Y`. -/
theorem isCompact_iff_evenlyContinuous_restrictions_and_compact_closure_of_kSpace
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (hY : IsRegularSpace Y) (F : Set C(X, Y)) (hF : IsClosed F) :
    IsCompact F ↔
      ((∀ Z : Set X, IsCompact Z →
          IsEvenlyContinuous (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z)) ∧
        ∀ x : X, IsCompact (closure ((fun f : C(X, Y) => f x) '' F))) := by
  constructor
  · -- Forward direction: by 3.4.20 the whole family is evenly continuous; restrictions inherit this.
    intro hc
    obtain ⟨hEC, hK⟩ :=
      (isCompact_iff_evenlyContinuous_and_compact_closure_image X Y hX hY F hF).1 hc
    refine ⟨fun Z _ => ?_, hK⟩
    intro x y V hV
    obtain ⟨U, W, hU, hW, h⟩ := hEC x.1 y V hV
    refine ⟨Subtype.val ⁻¹' U, W, ⟨hU.1.preimage continuous_subtype_val, hU.2⟩, hW, ?_⟩
    rintro _ ⟨f, hf, rfl⟩ hfW u hu
    exact h f hf hfW u hu
  · -- Backward direction.
    rintro ⟨hA, hK⟩
    have : T2Space X := hX.1
    -- Restrictions of the values of `closure` to compact sets.
    have hres : ∀ (Z : Set X) (h : X → Y), h ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) →
        (fun z : Z => h z) ∈ closure (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) := by
      intro Z h hh
      have hc : Continuous (fun k : X → Y => fun z : Z => k z) :=
        continuous_pi fun z => continuous_apply (z : X)
      exact image_closure_subset_closure_image hc ⟨h, hh, rfl⟩
    have hFcZ : ∀ Z : Set X, ∀ g ∈ restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z,
        Continuous g := by
      rintro Z g ⟨h, ⟨f, hf, rfl⟩, rfl⟩
      exact f.continuous.comp continuous_subtype_val
    -- The closure `Cl` of the family in `Y^X` (product topology) is compact.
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
    -- Every element of the closure is continuous: a k-space argument using 3.4.17.
    have hcont : ∀ g ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F), Continuous g := by
      intro g hg
      refine (continuous_iff_forall_compact_restrict_continuous hX g).2 ?_
      intro Z hZ
      have hZc : IsCompact Z := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hZ).2
      exact (closure_subset_continuous_of_regular ↥Z Y hY _ (hFcZ Z) (hA Z hZc)) (hres Z g hg)
    -- Local lemma: on a compact `Z`, the evenly continuous family controls the values on `Z`
    -- uniformly for elements of the closure.
    have hL : ∀ (Z : Set X), IsCompact Z → ∀ (V : Set Y), IsOpen V →
        ∀ g : X → Y, g ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) → MapsTo g Z V →
        ∃ N : Set (X → Y), IsOpen N ∧ g ∈ N ∧
          ∀ h : X → Y, h ∈ closure ((fun f : C(X, Y) => (f : X → Y)) '' F) → h ∈ N →
            MapsTo h Z V := by
      intro Z hZ V hV g hg hgV
      have hG := isEvenlyContinuous_closure_of_regular ↥Z Y hY
        (restrictFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) Z) (hFcZ Z) (hA Z hZ)
      have hZc : CompactSpace ↥Z := isCompact_iff_compactSpace.1 hZ
      choose U W hU hW hcond using fun x : ↥Z => hG x (g x.1) V ⟨hV, hgV x.2⟩
      obtain ⟨t, ht⟩ := (isCompact_univ (X := ↥Z)).elim_finite_subcover U (fun x => (hU x).1)
        (fun u _ => mem_iUnion.2 ⟨u, (hU u).2⟩)
      refine ⟨⋂ x ∈ t, (fun k : X → Y => k x.1) ⁻¹' W x, ?_, ?_, ?_⟩
      · exact isOpen_biInter_finset fun x _ => (hW x).1.preimage (continuous_apply _)
      · exact mem_iInter₂.2 fun x _ => (hW x).2
      · intro h hh hN u hu
        have hu' : (⟨u, hu⟩ : ↥Z) ∈ ⋃ x ∈ t, U x := ht (mem_univ _)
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
