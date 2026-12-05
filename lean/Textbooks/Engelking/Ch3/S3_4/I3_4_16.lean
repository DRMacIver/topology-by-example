import Engelking.Glossary.Ch3
open Set Topology TopologicalSpace
namespace Engelking

universe u

/-! Helpers. The proof follows the book: a base of `X` made of sets with compact closures, a base of
`Y`, and the family `M(cl V, W)` as a subbase of the compact-open topology. -/

/-- The members of `B0` with compact closure. -/
private def goodSets {X : Type u} [TopologicalSpace X] (B0 : Set (Set X)) : Set (Set X) :=
  {b | b ∈ B0 ∧ IsCompact (closure b)}

private lemma mem_goodSets_iff {X : Type u} [TopologicalSpace X] {B0 : Set (Set X)} {b : Set X} :
    b ∈ goodSets B0 ↔ b ∈ B0 ∧ IsCompact (closure b) :=
  Iff.rfl

/-- The cardinal of the finite subsets of a set of cardinality at most `m` is at most `m`. -/
private lemma card_finset_le {α : Type u} {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (h : Cardinal.mk α ≤ m) : Cardinal.mk (Finset α) ≤ m := by
  rcases finite_or_infinite α with hf | hi
  · have := Fintype.ofFinite α
    exact (Cardinal.lt_aleph0_of_finite (Finset α)).le.trans hm
  · exact (Cardinal.mk_finset_of_infinite α).le.trans h

/-- Locally compact (Engelking's sense): every point has a compact-closure open shrinking inside
any open set containing it. -/
private lemma exists_open_compactClosure_sub {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) {O : Set X} (hO : IsOpen O) {x : X} (hx : x ∈ O) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ IsCompact (closure V) ∧ closure V ⊆ O := by
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hX x
  obtain ⟨hT2, hcs⟩ := isCompactSpace_iff.1 hc
  have := hT2
  have := hcs
  have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 hcs
  let x' : closure U := ⟨x, subset_closure hxU⟩
  have hO' : IsOpen (Subtype.val ⁻¹' O : Set (closure U)) := hO.preimage continuous_subtype_val
  have hsub : ({x'} : Set (closure U)) ⊆ Subtype.val ⁻¹' O := by
    rw [Set.singleton_subset_iff]
    exact hx
  obtain ⟨V', hV'o, hx'V', hcl, -⟩ :=
    exists_open_between_and_isCompact_closure (isCompact_singleton) hO' hsub
  obtain ⟨G, hG, hGV⟩ := isOpen_induced_iff.1 hV'o
  have hx'V : x' ∈ V' := hx'V' (Set.mem_singleton x')
  have hxG : x ∈ G := by
    rw [← hGV] at hx'V
    exact hx'V
  have hsub2 : G ∩ U ⊆ Subtype.val '' V' := by
    rintro z ⟨hzG, hzU⟩
    refine ⟨⟨z, subset_closure hzU⟩, ?_, rfl⟩
    rw [← hGV]
    exact hzG
  refine ⟨G ∩ U, hG.inter hUo, ⟨hxG, hxU⟩, ?_, ?_⟩
  · exact hKc.of_isClosed_subset isClosed_closure (closure_mono Set.inter_subset_right)
  · intro y hy
    have hyK : y ∈ closure U := closure_mono Set.inter_subset_right hy
    have hyc : (⟨y, hyK⟩ : closure U) ∈ closure V' := by
      rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
      exact closure_mono hsub2 hy
    exact hcl hyc

/-- A base `B0` of a locally compact space: every point of an open set lies in a member of `B0`
with compact closure contained in that open set. -/
private lemma exists_good_nbhd {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) {B0 : Set (Set X)} (hB0 : TopologicalSpace.IsTopologicalBasis B0)
    {O : Set X} (hO : IsOpen O) {x : X} (hx : x ∈ O) :
    ∃ b ∈ goodSets B0, x ∈ b ∧ closure b ⊆ O := by
  obtain ⟨c, hcB, hxc, hcO⟩ := hB0.exists_subset_of_mem_open hx hO
  obtain ⟨V, hVo, hxV, hVc, hVsub⟩ := exists_open_compactClosure_sub hX (hB0.isOpen hcB) hxc
  obtain ⟨b, hbB, hxb, hbV⟩ := hB0.exists_subset_of_mem_open hxV hVo
  refine ⟨b, mem_goodSets_iff.2 ⟨hbB, hVc.of_isClosed_subset isClosed_closure (closure_mono hbV)⟩,
    hxb, ?_⟩
  exact (closure_mono hbV).trans (hVsub.trans hcO)

/-- Finite subcover of a compact set by good members whose closures lie in an open set. -/
private lemma exists_good_cover {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) {B0 : Set (Set X)} (hB0 : TopologicalSpace.IsTopologicalBasis B0)
    {O : Set X} (hO : IsOpen O) {C : Set X} (hC : IsCompact C) (hCO : C ⊆ O) :
    ∃ F : Finset ↥(goodSets B0), C ⊆ ⋃ i ∈ F, (i : Set X) ∧
      ∀ i ∈ F, closure (i : Set X) ⊆ O := by
  classical
  let S : Set ↥(goodSets B0) := {i | closure (i : Set X) ⊆ O}
  have hcov : C ⊆ ⋃ i ∈ S, (i : Set X) := by
    intro x hx
    obtain ⟨b, hb, hxb, hbO⟩ := exists_good_nbhd hX hB0 hO (hCO hx)
    exact mem_iUnion₂.2 ⟨⟨b, hb⟩, hbO, hxb⟩
  obtain ⟨d, hdS, hdfin, hCd⟩ := hC.elim_finite_subcover_image (b := S)
    (c := fun i : ↥(goodSets B0) => (i : Set X))
    (fun i _ => hB0.isOpen (mem_goodSets_iff.1 i.2).1) hcov
  refine ⟨hdfin.toFinset, ?_, ?_⟩
  · simpa using hCd
  · intro i hi
    have hid : i ∈ d := by simpa using hi
    exact hdS hid

/-- Finite subcover of a compact subset of an open set, by members of a base `D0`. -/
private lemma exists_finset_cover_open {Y : Type u} [TopologicalSpace Y] {D0 : Set (Set Y)}
    (hD0 : TopologicalSpace.IsTopologicalBasis D0) {U : Set Y} (hU : IsOpen U) {A : Set Y} (hA : IsCompact A)
    (hAU : A ⊆ U) :
    ∃ H : Finset ↥D0, A ⊆ ⋃ j ∈ H, (j : Set Y) ∧ ∀ j ∈ H, (j : Set Y) ⊆ U := by
  classical
  let S : Set ↥D0 := {j | (j : Set Y) ⊆ U}
  have hcov : A ⊆ ⋃ j ∈ S, (j : Set Y) := by
    intro y hy
    obtain ⟨v, hv, hyv, hvU⟩ := hD0.exists_subset_of_mem_open (hAU hy) hU
    exact mem_iUnion₂.2 ⟨⟨v, hv⟩, hvU, hyv⟩
  obtain ⟨d, hdS, hdfin, hAd⟩ := hA.elim_finite_subcover_image (b := S)
    (c := fun j : ↥D0 => (j : Set Y)) (fun j _ => hD0.isOpen j.2) hcov
  refine ⟨hdfin.toFinset, ?_, ?_⟩
  · simpa using hAd
  · intro j hj
    have hjd : j ∈ d := by simpa using hj
    exact hdS hjd

/-- The subbasic family: `M(K, W)` with `K` a finite union of good closures and `W` a finite union
of members of `D0`, indexed by pairs of finite sets. -/
private def subFam {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (B0 : Set (Set X)) (D0 : Set (Set Y))
    (p : Finset ↥(goodSets B0) × Finset ↥D0) : Set C(X, Y) :=
  Mset (⋃ i ∈ p.1, closure (i : Set X)) (⋃ j ∈ p.2, (j : Set Y))

private lemma isOpen_subFam {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {B0 : Set (Set X)} {D0 : Set (Set Y)} (hD0 : TopologicalSpace.IsTopologicalBasis D0)
    (p : Finset ↥(goodSets B0) × Finset ↥D0) : IsOpen (subFam B0 D0 p) := by
  apply isOpen_Mset_of_compact
  · exact Finset.isCompact_biUnion p.1 (fun i _ => (mem_goodSets_iff.1 i.2).2)
  · exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hD0.isOpen j.2

/-- The main step: if `f` maps a compact `C` into an open `U`, some subfamily member contains `f`
and lies inside `M(C, U)`. -/
private lemma exists_subFam_sub {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsLocallyCompactSpace X) {B0 : Set (Set X)} (hB0 : TopologicalSpace.IsTopologicalBasis B0)
    {D0 : Set (Set Y)} (hD0 : TopologicalSpace.IsTopologicalBasis D0)
    {C : Set X} (hC : IsCompact C) {U : Set Y} (hU : IsOpen U) (f : C(X, Y))
    (hf : f ∈ Mset C U) :
    ∃ p, f ∈ subFam B0 D0 p ∧ subFam B0 D0 p ⊆ Mset C U := by
  have hCO : C ⊆ f ⁻¹' U := fun x hx => hf (Set.mem_image_of_mem f hx)
  obtain ⟨F, hCF, hFgood⟩ := exists_good_cover hX hB0 (hU.preimage f.continuous) hC hCO
  have hKc : IsCompact (⋃ i ∈ F, closure (i : Set X)) :=
    Finset.isCompact_biUnion F (fun i _ => (mem_goodSets_iff.1 i.2).2)
  have hCK : C ⊆ ⋃ i ∈ F, closure (i : Set X) :=
    hCF.trans (iUnion₂_mono fun i _ => subset_closure)
  have hKO : (⋃ i ∈ F, closure (i : Set X)) ⊆ f ⁻¹' U :=
    iUnion₂_subset fun i hi => hFgood i hi
  obtain ⟨H, hfH, hHU⟩ := exists_finset_cover_open hD0 hU (hKc.image f.continuous)
    (Set.image_subset_iff.2 hKO)
  have hWU : (⋃ j ∈ H, (j : Set Y)) ⊆ U := iUnion₂_subset fun j hj => hHU j hj
  refine ⟨(F, H), ?_, ?_⟩
  · exact hfH
  · intro g hg
    show g '' C ⊆ U
    rintro _ ⟨x, hx, rfl⟩
    exact hWU (hg (Set.mem_image_of_mem g (hCK hx)))

/-- Engelking 3.4.16. Let `m ≥ ℵ₀` be a cardinal, and let `X` be a locally compact space and `Y`
a space, both of weight at most `m`. Then the function space `Y^X = C(X, Y)` with the
compact-open topology has weight at most `m`. -/
theorem weight_compactOpen_le_of_isLocallyCompactSpace
    (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (hX : IsLocallyCompactSpace X) (hwX : weight X ≤ m) (hwY : weight Y ≤ m) :
    weight C(X, Y) ≤ m := by
  obtain ⟨B0, hB0, hB0m⟩ := weight_le_iff.1 hwX
  obtain ⟨D0, hD0, hD0m⟩ := weight_le_iff.1 hwY
  have hB0' : TopologicalSpace.IsTopologicalBasis B0 := isBase_iff_isTopologicalBasis.1 hB0
  have hD0' : TopologicalSpace.IsTopologicalBasis D0 := isBase_iff_isTopologicalBasis.1 hD0
  have hgood : Cardinal.mk ↥(goodSets B0) ≤ m :=
    (Cardinal.mk_le_mk_of_subset (fun b hb => (mem_goodSets_iff.1 hb).1)).trans hB0m
  have hidx : Cardinal.mk (Finset ↥(goodSets B0) × Finset ↥D0) ≤ m := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    exact (mul_le_mul' (card_finset_le hm hgood) (card_finset_le hm hD0m)).trans
      (Cardinal.mul_eq_self hm).le
  have hT : Cardinal.mk (Set.range (fun s : Finset (Finset ↥(goodSets B0) × Finset ↥D0) =>
      ⋂ p ∈ s, subFam B0 D0 p)) ≤ m :=
    Cardinal.mk_range_le.trans (card_finset_le hm hidx)
  refine weight_le_iff.2 ⟨Set.range (fun s : Finset (Finset ↥(goodSets B0) × Finset ↥D0) =>
      ⋂ p ∈ s, subFam B0 D0 p), ?_, hT⟩
  apply isBase_iff_isTopologicalBasis.2
  have key : ∀ G : Set C(X, Y),
      TopologicalSpace.GenerateOpen
        {S : Set C(X, Y) | ∃ (C : Set X) (U : Set Y), IsCompact C ∧ IsOpen U ∧ S = Mset C U} G →
      ∀ f ∈ G, ∃ s : Finset (Finset ↥(goodSets B0) × Finset ↥D0),
        (∀ p ∈ s, f ∈ subFam B0 D0 p) ∧ ∀ g : C(X, Y), (∀ p ∈ s, g ∈ subFam B0 D0 p) → g ∈ G := by
    intro G hG
    induction hG with
    | basic s hs =>
      obtain ⟨C, U, hC, hU, rfl⟩ := hs
      intro f hf
      obtain ⟨p, hp1, hp2⟩ := exists_subFam_sub hX hB0' hD0' hC hU f hf
      exact ⟨{p}, by simpa using hp1, fun g hg => hp2 (hg p (by simp))⟩
    | univ => intro f _; exact ⟨∅, by simp, fun g _ => Set.mem_univ g⟩
    | inter s t _ _ ihs iht =>
      intro f hf
      obtain ⟨s1, h1, h1'⟩ := ihs f hf.1
      obtain ⟨s2, h2, h2'⟩ := iht f hf.2
      refine ⟨s1 ∪ s2, ?_, ?_⟩
      · intro p hp
        rcases Finset.mem_union.1 hp with hp | hp
        · exact h1 p hp
        · exact h2 p hp
      · intro g hg
        exact ⟨h1' g fun p hp => hg p (Finset.mem_union_left _ hp),
          h2' g fun p hp => hg p (Finset.mem_union_right _ hp)⟩
    | sUnion S _ ih =>
      intro f hf
      obtain ⟨G', hG'S, hfG'⟩ := hf
      obtain ⟨s, h1, h2⟩ := ih G' hG'S f hfG'
      exact ⟨s, h1, fun g hg => ⟨G', hG'S, h2 g hg⟩⟩
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨s, rfl⟩
    exact isOpen_biInter_finset fun p _ => isOpen_subFam hD0' p
  · intro f G hfG hG
    rw [compactOpen_eq_generateFrom_Mset] at hG
    obtain ⟨s, hs1, hs2⟩ := key G hG f hfG
    exact ⟨_, ⟨s, rfl⟩, mem_iInter₂.2 hs1, fun g hg => hs2 g (mem_iInter₂.1 hg)⟩

end Engelking
