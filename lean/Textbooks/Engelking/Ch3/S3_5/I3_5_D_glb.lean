import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_5.I3_5_8
import Engelking.Ch3.S3_5.I3_5_9
import Engelking.Ch3.S3_5.I3_5_D_subspace_cube
open Set Topology
namespace Engelking

universe u

/-- The complement of two points in a Hausdorff space is open. -/
private theorem isOpen_compl_pair_glb {Z : Type u} [TopologicalSpace Z] [T2Space Z] (a b : Z) :
    IsOpen ({a, b} : Set Z)ᶜ :=
  ((Set.finite_singleton b).insert a).isClosed.isOpen_compl

/-- A dense subset `T` of `S` makes `S` noncompact unless `S` is the whole space. -/
private theorem noncompactSpace_of_dense_subset_glb {Z : Type u} [TopologicalSpace Z] [T2Space Z]
    {S T : Set Z} (hTS : T ⊆ S) (hT : Dense T) (hSne : S ≠ univ) : NoncompactSpace S := by
  refine ⟨fun hc => hSne ?_⟩
  have hcS : IsCompact S := by
    have h := hc.image continuous_subtype_val
    simpa using h
  have hcl : IsClosed S := hcS.isClosed
  have hd : Dense S := hT.mono hTS
  have h := hd.closure_eq
  rwa [hcl.closure_eq] at h

/-- If `S` is open and contains the image of a dense family `g`, the corestriction of `g` to `S` has dense range. -/
private theorem denseRange_restrict_of_dense_glb {Z X : Type u} [TopologicalSpace Z] {S : Set Z}
    (hS : IsOpen S) (g : X → Z) (hg : Dense (Set.range g)) (hgS : ∀ x, g x ∈ S) :
    DenseRange (fun x : X => (⟨g x, hgS x⟩ : S)) := by
  intro p
  rw [closure_subtype]
  have h1 : (p : Z) ∈ closure (S ∩ Set.range g) := hg.open_subset_closure_inter hS p.2
  have h2 : S ∩ Set.range g ⊆ Subtype.val '' Set.range (fun x : X => (⟨g x, hgS x⟩ : S)) := by
    rintro y ⟨_, x, rfl⟩
    exact ⟨⟨g x, hgS x⟩, ⟨x, rfl⟩, rfl⟩
  exact closure_mono h2 h1

/-- Given a compactification `K` and an open set `S` of `K.Y` containing `c(X)` densely, the one-point
compactification of `S` is a compactification of `X`. -/
private def pairCompactification_glb {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (S : Set K.Y) [LocallyCompactSpace S] [NoncompactSpace S] (hS : ∀ x, K.c x ∈ S)
    (hemb : IsEmbedding (fun x : X => (⟨K.c x, hS x⟩ : S)))
    (hdense : DenseRange (fun x : X => (⟨K.c x, hS x⟩ : S))) : Compactification X where
  Y := OnePoint S
  c := fun x => ((⟨K.c x, hS x⟩ : S) : OnePoint S)
  isEmbedding := OnePoint.isOpenEmbedding_coe.isEmbedding.comp hemb
  dense := OnePoint.denseRange_coe.comp hdense OnePoint.continuous_coe

/-- A minimal compactification cannot have two remainder points (the core of the bottom-implies-local-compactness
direction). -/
private theorem exists_two_points_contra_glb {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (hK : InTychonoffCube K) (hbot : IsBot (classOf K hK)) (x1 x2 : K.Y)
    (h1 : x1 ∈ K.remainder) (h2 : x2 ∈ K.remainder) (hne : x1 ≠ x2) : False := by
  have h1' : x1 ∉ Set.range K.c := h1
  have h2' : x2 ∉ Set.range K.c := h2
  obtain ⟨S, hSdef⟩ : ∃ S : Set K.Y, S = ({x1, x2} : Set K.Y)ᶜ := ⟨_, rfl⟩
  have hSopen : IsOpen S := hSdef ▸ isOpen_compl_pair_glb x1 x2
  have hS : ∀ x : X, K.c x ∈ S := by
    intro x
    rw [hSdef, Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_singleton_iff]
    rintro (hx | hx)
    · exact h1' ⟨x, hx⟩
    · exact h2' ⟨x, hx⟩
  have hSne : S ≠ univ := by
    intro h
    have hx1 : x1 ∈ S := by rw [h]; exact Set.mem_univ _
    rw [hSdef] at hx1
    exact hx1 (Set.mem_insert _ _)
  have : LocallyCompactSpace S := hSopen.locallyCompactSpace
  have : NoncompactSpace S :=
    noncompactSpace_of_dense_subset_glb (Set.range_subset_iff.2 hS) K.dense hSne
  have hemb : IsEmbedding (fun x : X => (⟨K.c x, hS x⟩ : S)) :=
    (IsEmbedding.subtypeVal.of_comp_iff (f := fun x : X => (⟨K.c x, hS x⟩ : S))).1 K.isEmbedding
  have hdense := denseRange_restrict_of_dense_glb hSopen K.c K.dense hS
  let A : Compactification X := pairCompactification_glb K S hS hemb hdense
  obtain ⟨K', hAK', hK'⟩ := exists_equiv_inTychonoffCube X A
  have hKK' : CompactificationLE K K' := (classOf_le_classOf_iff hK hK').1 (hbot (classOf K' hK'))
  have hKA : CompactificationLE K A := (compactificationLE_congr_right hAK').2 hKK'
  obtain ⟨f, hfc, hfK⟩ := hKA
  -- `f` is the identity on the open set `S`
  have hid : (fun q : S => f (q : OnePoint S)) = fun q : S => q.1 :=
    Continuous.ext_on hdense (hfc.comp OnePoint.continuous_coe) continuous_subtype_val
      (by rintro _ ⟨x, rfl⟩; exact hfK x)
  have hf_id : ∀ q : S, f (q : OnePoint S) = q.1 := fun q => congrFun hid q
  -- `f` is onto, since its image is closed and contains the dense set `c(X)`
  have hcl : IsClosed (f '' univ) := (isCompact_univ.image hfc).isClosed
  have hsurj : ∀ y : K.Y, y ∈ f '' univ := by
    intro y
    have hy : y ∈ closure (Set.range K.c) := by
      rw [K.dense.closure_range]
      exact Set.mem_univ y
    have hsub : Set.range K.c ⊆ f '' univ := by
      rintro _ ⟨x, rfl⟩
      exact ⟨A.c x, Set.mem_univ _, hfK x⟩
    exact closure_minimal hsub hcl hy
  -- a preimage of a point of `{x₁, x₂}` must be the point at infinity
  have hpt : ∀ y ∈ ({x1, x2} : Set K.Y), ∀ a, f a = y → a = OnePoint.infty := by
    intro y hy a ha
    by_contra hne'
    obtain ⟨q, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hne'
    rw [hf_id q] at ha
    have hqS : (q : K.Y) ∈ ({x1, x2} : Set K.Y)ᶜ := by
      rw [← hSdef]
      exact q.2
    exact hqS (by rw [ha]; exact hy)
  obtain ⟨a, -, ha⟩ := hsurj x1
  obtain ⟨b, -, hb⟩ := hsurj x2
  have ha' := hpt x1 (Set.mem_insert _ _) a ha
  have hb' := hpt x2 (Set.mem_insert_of_mem _ (Set.mem_singleton _)) b hb
  rw [ha'] at ha
  rw [hb'] at hb
  exact hne (ha.symm.trans hb)

/-- If a compactification `K` in the cube is the smallest element of `C(X)` and `X` is not compact,
then `X` is locally compact. -/
private theorem isLocallyCompactSpace_of_isBot_rep {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    [NoncompactSpace X] (K : Compactification X) (hK : InTychonoffCube K)
    (hbot : IsBot (classOf K hK)) : IsLocallyCompactSpace X := by
  have hT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX
    infer_instance
  have hsub : K.remainder.Subsingleton := by
    intro x1 hx1 x2 hx2
    by_contra hne
    exact exists_two_points_contra_glb K hK hbot x1 x2 hx1 hx2 hne
  have hcl : IsClosed K.remainder := hsub.finite.isClosed
  have hopen : IsOpen (Set.range K.c) := by
    simpa [Compactification.remainder] using hcl.isOpen_compl
  exact isLocallyCompactSpace_iff_locallyCompactSpace.2
    (Topology.IsOpenEmbedding.locallyCompactSpace ⟨K.isEmbedding, hopen⟩)

/-- Any compactification `A` that is `≤` every compactification gives a smallest class of `C(X)`. -/
private theorem exists_isBot_of_le_all {X : Type u} [TopologicalSpace X] (A : Compactification X)
    (h : ∀ K : Compactification X, CompactificationLE A K) : ∃ b : CompactificationClass X, IsBot b := by
  obtain ⟨K', hAK', hK'⟩ := exists_equiv_inTychonoffCube X A
  refine ⟨classOf K' hK', fun c => ?_⟩
  obtain ⟨⟨K, hK⟩, rfl⟩ := Quotient.exists_rep c
  exact (classOf_le_classOf_iff hK' hK).2 ((compactificationLE_congr_left hAK'.symm).2 (h K))

/-- The identity compactification of a compact Tychonoff space. -/
private def identityCompactification (X : Type u) [TopologicalSpace X] [T2Space X] [CompactSpace X] :
    Compactification X where
  Y := X
  c := id
  isEmbedding := IsEmbedding.id
  dense := denseRange_id

/-- For a compact Hausdorff `X`, the identity compactification lies below every compactification. -/
private theorem identity_le_of_compact {X : Type u} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    (K : Compactification X) : CompactificationLE (identityCompactification X) K := by
  have hrange : Set.range K.c = univ := by
    have hcl : IsClosed (Set.range K.c) := (isCompact_range K.isEmbedding.continuous).isClosed
    have h := K.dense.closure_range
    rwa [hcl.closure_eq] at h
  let e : X ≃ K.Y := Equiv.ofBijective K.c ⟨K.isEmbedding.injective, fun y => by
    have hy : y ∈ Set.range K.c := by rw [hrange]; exact Set.mem_univ y
    exact hy⟩
  let h : X ≃ₜ K.Y := Continuous.homeoOfEquivCompactToT2 (f := e) K.isEmbedding.continuous
  refine ⟨h.symm, h.symm.continuous, fun x => ?_⟩
  have hx : K.c x = h x := rfl
  show h.symm (K.c x) = x
  rw [hx, h.symm_apply_apply]

/-- For a locally compact Hausdorff noncompact `X`, the Alexandroff compactification lies below every compactification.
The map sends `c(X)` back to `X` and the rest of `K` to the point at infinity. -/
private theorem alexandroff_le_of_compactification_glb (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X)
    [T2Space X] [LocallyCompactSpace X] [NoncompactSpace X] (K : Compactification X) :
    CompactificationLE (alexandroff X) K := by
  have hloc : IsLocallyCompactSpace X :=
    isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance
  have hclosed : IsClosed K.remainder := isClosed_remainder_of_isLocallyCompactSpace hX hloc K
  have hopen : IsOpen (Set.range K.c) := isClosed_compl_iff.1 hclosed
  let f : K.Y → OnePoint X :=
    Function.extend K.c (fun x : X => (x : OnePoint X)) (fun _ => OnePoint.infty)
  have hf : ∀ x, f (K.c x) = (x : OnePoint X) := fun x =>
    K.isEmbedding.injective.extend_apply _ _ x
  have hf' : ∀ y, y ∉ Set.range K.c → f y = OnePoint.infty := fun y hy =>
    Function.extend_apply' _ _ y (fun ⟨x, hx⟩ => hy ⟨x, hx⟩)
  have hcont : Continuous f := by
    refine continuous_def.2 fun U hU => ?_
    by_cases hm : OnePoint.infty ∈ U
    · obtain ⟨hcomp, -⟩ := (OnePoint.isOpen_iff_of_mem' hm).1 hU
      have hpre : f ⁻¹' U = (K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)ᶜ))ᶜ := by
        ext y
        by_cases hy : y ∈ Set.range K.c
        · obtain ⟨x, rfl⟩ := hy
          show f (K.c x) ∈ U ↔ K.c x ∉ K.c '' _
          rw [hf x, K.isEmbedding.injective.mem_set_image]
          exact not_not.symm
        · have hnot : y ∉ K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)ᶜ) := fun h => by
            obtain ⟨x, -, rfl⟩ := h
            exact hy ⟨x, rfl⟩
          have hfy : f y ∈ U := by
            rw [hf' y hy]
            exact hm
          exact ⟨fun _ => hnot, fun _ => hfy⟩
      rw [hpre]
      exact (hcomp.image K.isEmbedding.continuous).isClosed.isOpen_compl
    · rw [OnePoint.isOpen_iff_of_notMem hm] at hU
      obtain ⟨W, hW, hWS⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hU
      have hpre : f ⁻¹' U = K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)) := by
        ext y
        by_cases hy : y ∈ Set.range K.c
        · obtain ⟨x, rfl⟩ := hy
          show f (K.c x) ∈ U ↔ K.c x ∈ K.c '' _
          rw [hf x, K.isEmbedding.injective.mem_set_image]
          exact Iff.rfl
        · have hnot : y ∉ K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)) := fun h => by
            obtain ⟨x, -, rfl⟩ := h
            exact hy ⟨x, rfl⟩
          have hfy : f y ∉ U := by
            rw [hf' y hy]
            exact hm
          exact ⟨fun h => absurd h hfy, fun h => absurd h hnot⟩
      rw [hpre, ← hWS, Set.image_preimage_eq_inter_range]
      exact hW.inter hopen
  exact ⟨f, hcont, fun x => hf x⟩

/-- Engelking 3.5.D.glb. In the preorder `C(X)` of compactifications, every subfamily has a greatest lower
bound exactly when there is a smallest element. This is stated for an arbitrary space `X`, since `C(X)` is
defined for any space. -/
theorem glb_exists_iff_exists_isBot {X : Type u} [TopologicalSpace X] :
    (∀ S : Set (CompactificationClass X), ∃ a : CompactificationClass X, IsGLB S a) ↔
      ∃ b : CompactificationClass X, IsBot b := by
  constructor
  · intro h
    obtain ⟨a, ha⟩ := h Set.univ
    exact ⟨a, fun c => ha.1 (Set.mem_univ c)⟩
  · rintro ⟨b, hb⟩ S
    -- the lower bounds of `S` form a nonempty family (it contains `b`), so they have a least upper bound
    obtain ⟨g, hg⟩ := compactificationClass_exists_isLUB_of_nonempty X (lowerBounds S)
      ⟨b, by intro a _; exact hb a⟩
    refine ⟨g, ?_, ?_⟩
    · intro s hs
      exact hg.2 (by intro l hl; exact hl hs)
    · exact hg.1

/-- Engelking 3.5.D.glb. For a Tychonoff space `X`, the preorder `C(X)` has a smallest element exactly when
`X` is locally compact. The Tychonoff hypothesis is the standing assumption of §3.5 (compactifications exist
only for Tychonoff spaces, by 3.5.1), and without it `C(X)` may be empty. -/
theorem exists_isBot_iff_isLocallyCompactSpace {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    (∃ b : CompactificationClass X, IsBot b) ↔ IsLocallyCompactSpace X := by
  have hT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX
    infer_instance
  constructor
  · rintro ⟨b, hb⟩
    obtain ⟨⟨K, hK⟩, rfl⟩ := Quotient.exists_rep b
    by_cases hc : CompactSpace X
    · have := hc
      exact isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance
    · have : NoncompactSpace X := not_compactSpace_iff.1 hc
      exact isLocallyCompactSpace_of_isBot_rep hX K hK hb
  · intro hloc
    by_cases hc : CompactSpace X
    · have := hc
      exact exists_isBot_of_le_all (identityCompactification X) identity_le_of_compact
    · have : NoncompactSpace X := not_compactSpace_iff.1 hc
      have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hloc
      exact exists_isBot_of_le_all (alexandroff X)
        (alexandroff_le_of_compactification_glb X hX)

/-- Engelking 3.5.D.glb. For a Tychonoff space `X`, greatest lower bounds exist in `C(X)` (every subfamily
has one) exactly when `X` is locally compact. This combines the two equivalences of 3.5.D.glb. -/
theorem glb_exists_iff_isLocallyCompactSpace {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    (∀ S : Set (CompactificationClass X), ∃ a : CompactificationClass X, IsGLB S a) ↔
      IsLocallyCompactSpace X := by
  rw [glb_exists_iff_exists_isBot, exists_isBot_iff_isLocallyCompactSpace hX]

end Engelking
