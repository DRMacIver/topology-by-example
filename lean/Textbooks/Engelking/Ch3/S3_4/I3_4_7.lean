import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_4.I3_4_6
open Set Topology
namespace Engelking

universe u

/-- A finite open cover of a compact set in a Hausdorff space can be shrunk to compact pieces. -/
private lemma shrink_of_isCompact {E ι : Type u} [TopologicalSpace E] [T2Space E] {K : Set E}
    (hK : IsCompact K) (t : Finset ι) (u : ι → Set E) (hu : ∀ i, IsOpen (u i))
    (hcov : K ⊆ ⋃ i ∈ t, u i) :
    ∃ C : ι → Set E, (∀ i, IsCompact (C i)) ∧ (∀ i, C i ⊆ u i) ∧ K ⊆ ⋃ i ∈ t, C i := by
  classical
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let w : t → Set K := fun i => Subtype.val ⁻¹' u i
  have hw : ∀ i, IsOpen (w i) := fun i => continuous_subtype_val.isOpen_preimage _ (hu i)
  have hcov' : (univ : Set K) ⊆ ⋃ i, w i := by
    rintro x -
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 (hcov x.2)
    exact mem_iUnion.2 ⟨⟨i, hi⟩, hx⟩
  obtain ⟨v, hvcov, hvclosed, hvsub⟩ :=
    exists_subset_iUnion_closed_subset isClosed_univ hw (fun _ _ => Set.toFinite _) hcov'
  refine ⟨fun i => if h : i ∈ t then Subtype.val '' v ⟨i, h⟩ else ∅, ?_, ?_, ?_⟩
  · intro i
    by_cases h : i ∈ t
    · simp only [h, ↓reduceDIte]
      exact ((hvclosed _).isCompact).image continuous_subtype_val
    · simp only [h, ↓reduceDIte]
      exact isCompact_empty
  · intro i
    by_cases h : i ∈ t
    · simp only [h, ↓reduceDIte]
      rintro _ ⟨y, hy, rfl⟩
      exact hvsub ⟨i, h⟩ hy
    · simp only [h, ↓reduceDIte]
      exact empty_subset _
  · intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hvcov (mem_univ (⟨x, hx⟩ : K)))
    refine mem_iUnion₂.2 ⟨i.1, i.2, ?_⟩
    simp only [i.2, ↓reduceDIte]
    exact ⟨⟨x, hx⟩, hi, rfl⟩

/-- Near a point of `{f | MapsTo f K U}`, the curried preimages of finitely many compact-open
basic sets give an open set inside `M(K, U)`. -/
private lemma exists_nbhd_curry_preimage {X Y Z : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [TopologicalSpace Z] [T2Space X] [T2Space Z] {K : Set (Z × X)}
    (hK : IsCompact K) {U : Set Y} (hU : IsOpen U) (f : C(Z × X, Y)) (hf : MapsTo f K U) :
    ∃ O : Set C(Z, C(X, Y)), IsOpen O ∧ f ∈ ContinuousMap.curry ⁻¹' O ∧
      ContinuousMap.curry ⁻¹' O ⊆ {g : C(Z × X, Y) | MapsTo g K U} := by
  classical
  have hOf : IsOpen (f ⁻¹' U) := f.continuous.isOpen_preimage U hU
  have hr : ∀ q : K, ∃ a : Set Z, ∃ b : Set X, IsOpen a ∧ IsOpen b ∧ (q : Z × X).1 ∈ a ∧
      (q : Z × X).2 ∈ b ∧ a ×ˢ b ⊆ f ⁻¹' U := by
    rintro ⟨q, hq⟩
    exact isOpen_prod_iff.1 hOf q.1 q.2 (hf hq)
  choose a b ha hb hqa hqb hsub using hr
  have hcov : K ⊆ ⋃ q : K, a q ×ˢ b q := fun p hp =>
    mem_iUnion.2 ⟨⟨p, hp⟩, hqa ⟨p, hp⟩, hqb ⟨p, hp⟩⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun q : K => a q ×ˢ b q)
    (fun q => (ha q).prod (hb q)) hcov
  obtain ⟨C, hCc, hCsub, hCcov⟩ := shrink_of_isCompact hK t (fun q : K => a q ×ˢ b q)
    (fun q => (ha q).prod (hb q)) ht
  have hOpenM : ∀ (A' : Set Z) (B' : Set X), IsCompact A' → IsCompact B' →
      IsOpen {g : C(Z, C(X, Y)) | ∀ z ∈ A', ∀ x ∈ B', g z x ∈ U} := by
    intro A' B' hA' hB'
    have hset : {g : C(Z, C(X, Y)) | ∀ z ∈ A', ∀ x ∈ B', g z x ∈ U} =
        {g : C(Z, C(X, Y)) | MapsTo g A' {h : C(X, Y) | MapsTo h B' U}} := rfl
    rw [hset]
    exact ContinuousMap.isOpen_setOfPred_mapsTo hA' (ContinuousMap.isOpen_setOfPred_mapsTo hB' hU)
  refine ⟨⋂ q ∈ t, {g : C(Z, C(X, Y)) | ∀ z ∈ Prod.fst '' C q, ∀ x ∈ Prod.snd '' C q,
    g z x ∈ U}, ?_, ?_, ?_⟩
  · exact isOpen_biInter_finset fun q _ =>
      hOpenM _ _ ((hCc q).image continuous_fst) ((hCc q).image continuous_snd)
  · rw [Set.mem_preimage]
    refine mem_iInter₂.2 fun q hq => ?_
    rintro z ⟨p, hp, rfl⟩ x ⟨p', hp', rfl⟩
    exact hsub q (mk_mem_prod (hCsub q hp).1 (hCsub q hp').2)
  · intro g hg
    show MapsTo g K U
    intro p hp
    obtain ⟨q, hq, hpq⟩ := mem_iUnion₂.1 (hCcov hp)
    have hg' := mem_iInter₂.1 (show ContinuousMap.curry g ∈ _ from hg) q hq
    have := hg' p.1 ⟨p, hpq, rfl⟩ p.2 ⟨p, hpq, rfl⟩
    simpa using this

/-- Every open set of a space topologised by a family `G` is, around each of its points, an
intersection of finitely many members of `G`. -/
private lemma exists_finite_sInter {W : Type u} {t : TopologicalSpace W} {G : Set (Set W)}
    (h : t = TopologicalSpace.generateFrom G) {V : Set W} (hV : IsOpen[t] V) {y : W}
    (hy : y ∈ V) :
    ∃ F : Finset (Set W), (↑F : Set (Set W)) ⊆ G ∧ y ∈ ⋂₀ (↑F : Set (Set W)) ∧
      ⋂₀ (↑F : Set (Set W)) ⊆ V := by
  obtain ⟨u, ⟨s, ⟨hsfin, hssub⟩, rfl⟩, hyu, huV⟩ :=
    (TopologicalSpace.isTopologicalBasis_of_subbasis h).exists_subset_of_mem_open hy hV
  refine ⟨hsfin.toFinset, ?_, ?_, ?_⟩
  · simpa using hssub
  · simpa using hyu
  · simpa using huV

private lemma gens_spec {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {Q : Set C(X, Y)}
    (hQ : Q ∈ image2 (fun (K : Set X) (U : Set Y) => {f : C(X, Y) | MapsTo f K U})
      {K | IsCompact K} {U | IsOpen U}) :
    ∃ (B : Set X) (U : Set Y), IsCompact B ∧ IsOpen U ∧ Q = {f : C(X, Y) | MapsTo f B U} := by
  obtain ⟨B, hB, U', hU', rfl⟩ := hQ
  exact ⟨B, U', hB, hU', rfl⟩

/-- Continuity of the exponential map, from the subbase description of the compact-open topology
on `C(X, Y)`. -/
private lemma continuous_curry_aux {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [T2Space Z] {G : Set (Set C(X, Y))}
    (hG : (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) = TopologicalSpace.generateFrom G)
    (hGs : ∀ Q ∈ G, ∃ (B : Set X) (U : Set Y), IsCompact B ∧ IsOpen U ∧
      Q = {f : C(X, Y) | MapsTo f B U}) :
    Continuous (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  classical
  have hQopen : ∀ Q ∈ G, IsOpen Q := by
    intro Q hQ
    rw [hG]
    exact TopologicalSpace.isOpen_generateFrom_of_mem hQ
  have hopenQ : ∀ (a : Set Z) (Q : Set C(X, Y)), IsCompact a → Q ∈ G →
      IsOpen {f : C(Z × X, Y) | MapsTo (ContinuousMap.curry f) a Q} := by
    intro a Q ha hQ
    obtain ⟨B, U, hB, hU, rfl⟩ := hGs Q hQ
    have hset : {f : C(Z × X, Y) | MapsTo (ContinuousMap.curry f) a {h : C(X, Y) | MapsTo h B U}} =
        {f : C(Z × X, Y) | MapsTo f (a ×ˢ B) U} := by
      ext f
      exact ⟨fun h p hp => h hp.1 hp.2, fun h z hz x hx => h (mk_mem_prod hz hx)⟩
    rw [hset]
    exact ContinuousMap.isOpen_setOfPred_mapsTo (ha.prod hB) hU
  refine ContinuousMap.continuous_compactOpen.2 fun A hA V hV => ?_
  rw [isOpen_iff_forall_mem_open]
  intro f0 hf0
  have hf0' : MapsTo (ContinuousMap.curry f0) A V := hf0
  have hloc : ∀ a : A, ∃ F : Finset (Set C(X, Y)), (↑F : Set (Set C(X, Y))) ⊆ G ∧
      ContinuousMap.curry f0 a ∈ ⋂₀ (↑F : Set (Set C(X, Y))) ∧
      ⋂₀ (↑F : Set (Set C(X, Y))) ⊆ V := fun a =>
    exists_finite_sInter hG hV (hf0' a.2)
  choose F hF1 hF2 hF3 using hloc
  have hsopen : ∀ a : A, IsOpen (ContinuousMap.curry f0 ⁻¹' ⋂₀ (↑(F a) : Set (Set C(X, Y)))) := by
    intro a
    refine (ContinuousMap.curry f0).continuous.isOpen_preimage _ ?_
    exact (F a).finite_toSet.isOpen_sInter fun Q hQ => hQopen Q (hF1 a hQ)
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover
    (fun a : A => ContinuousMap.curry f0 ⁻¹' ⋂₀ (↑(F a) : Set (Set C(X, Y)))) hsopen
    (fun z hz => mem_iUnion.2 ⟨⟨z, hz⟩, hF2 ⟨z, hz⟩⟩)
  obtain ⟨C, hCc, hCsub, hCcov⟩ := shrink_of_isCompact hA t
    (fun a : A => ContinuousMap.curry f0 ⁻¹' ⋂₀ (↑(F a) : Set (Set C(X, Y)))) hsopen ht
  refine ⟨⋂ a ∈ t, ⋂ Q ∈ F a, {f : C(Z × X, Y) | MapsTo (ContinuousMap.curry f) (C a) Q},
    ?_, ?_, ?_⟩
  · intro f hf
    show MapsTo (ContinuousMap.curry f) A V
    intro z hz
    obtain ⟨a, ha, hza⟩ := mem_iUnion₂.1 (hCcov hz)
    have hm : ∀ Q ∈ F a, ContinuousMap.curry f z ∈ Q := fun Q hQ => by
      have hm' : MapsTo (ContinuousMap.curry f) (C a) Q :=
        mem_iInter₂.1 (mem_iInter₂.1 hf a ha) Q hQ
      exact hm' hza
    exact hF3 a (Set.mem_sInter.2 fun Q hQ => hm Q hQ)
  · apply isOpen_biInter_finset
    intro a _
    apply isOpen_biInter_finset
    intro Q hQ
    exact hopenQ (C a) Q (hCc a) (hF1 a hQ)
  · refine mem_iInter₂.2 fun a ha => mem_iInter₂.2 fun Q hQ => ?_
    show MapsTo (ContinuousMap.curry f0) (C a) Q
    intro z hz
    have h1 : ContinuousMap.curry f0 z ∈ ⋂₀ (↑(F a) : Set (Set C(X, Y))) := hCsub a hz
    exact Set.mem_sInter.1 h1 Q hQ

/-- Engelking 3.4.7. For Hausdorff spaces `X` and `Z` and an arbitrary space `Y`, the exponential
mapping `Λ` (Mathlib's `ContinuousMap.curry`), sending a continuous map on `Z × X` to the family of its
slices, is a homeomorphic embedding of `Y^(Z × X)` into `(Y^X)^Z`, with the compact-open topologies. -/
theorem isEmbedding_curry_compactOpen {X Z Y : Type u} [TopologicalSpace X] [TopologicalSpace Z]
    [TopologicalSpace Y] [T2Space X] [T2Space Z] :
    Topology.IsEmbedding (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  have hcont : Continuous (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) :=
    continuous_curry_aux ContinuousMap.compactOpen_eq (fun Q hQ => gens_spec hQ)
  have hle : (ContinuousMap.compactOpen : TopologicalSpace C(Z × X, Y)) ≤
      TopologicalSpace.induced (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y)))
        (ContinuousMap.compactOpen : TopologicalSpace C(Z, C(X, Y))) :=
    continuous_iff_le_induced.1 hcont
  have hge : TopologicalSpace.induced (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y)))
        (ContinuousMap.compactOpen : TopologicalSpace C(Z, C(X, Y))) ≤
      (ContinuousMap.compactOpen : TopologicalSpace C(Z × X, Y)) := by
    refine le_generateFrom ?_
    rintro _ ⟨K, hK, U, hU, rfl⟩
    refine (@isOpen_iff_forall_mem_open _
      (TopologicalSpace.induced (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y)))
        (ContinuousMap.compactOpen : TopologicalSpace C(Z, C(X, Y)))) _).2 ?_
    intro f hf
    obtain ⟨O, hO, hfO, hOsub⟩ := exists_nbhd_curry_preimage hK hU f hf
    exact ⟨ContinuousMap.curry ⁻¹' O, hOsub, isOpen_induced hO, hfO⟩
  have heq := le_antisymm hle hge
  have hind : Topology.IsInducing (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
    constructor
    exact heq
  have hinj : Function.Injective (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
    intro f g h
    refine ContinuousMap.ext fun p => ?_
    have h2 := DFunLike.congr_fun (DFunLike.congr_fun h p.1) p.2
    simpa using h2
  exact ⟨hind, hinj⟩

end Engelking
