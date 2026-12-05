import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_4
import Engelking.Ch3.S3_5.I3_5_4
import Engelking.Ch3.S3_5.I3_5_7
import Engelking.Ch3.S3_5.I3_5_11
import Engelking.Ch3.S3_5.I3_5_D_subspace_cube
open Set Topology
namespace Engelking

universe u

/-- The complement of two points in a Hausdorff space is open. -/
private theorem isOpen_compl_pair {Z : Type u} [TopologicalSpace Z] [T2Space Z] (a b : Z) :
    IsOpen ({a, b} : Set Z)ᶜ :=
  ((Set.finite_singleton b).insert a).isClosed.isOpen_compl

/-- A dense subset `T` of `S` makes `S` noncompact unless `S` is the whole space: a compact open
subset of a Hausdorff space is closed, hence equal to its closure, which contains the dense `T`. -/
private theorem noncompactSpace_of_dense_subset {Z : Type u} [TopologicalSpace Z] [T2Space Z]
    {S T : Set Z} (hTS : T ⊆ S) (hT : Dense T) (hSne : S ≠ univ) : NoncompactSpace S := by
  refine ⟨fun hc => hSne ?_⟩
  have hcS : IsCompact S := by
    have h := hc.image continuous_subtype_val
    simpa using h
  have hcl : IsClosed S := hcS.isClosed
  have hd : Dense S := hT.mono hTS
  have h := hd.closure_eq
  rwa [hcl.closure_eq] at h

/-- If `S` is open, contains the image of a dense family `g`, then the corestriction of `g` to `S`
has dense range. -/
private theorem denseRange_restrict_of_dense {Z X : Type u} [TopologicalSpace Z] {S : Set Z}
    (hS : IsOpen S) (g : X → Z) (hg : Dense (Set.range g)) (hgS : ∀ x, g x ∈ S) :
    DenseRange (fun x : X => (⟨g x, hgS x⟩ : S)) := by
  intro p
  rw [closure_subtype]
  have h1 : (p : Z) ∈ closure (S ∩ Set.range g) := hg.open_subset_closure_inter hS p.2
  have h2 : S ∩ Set.range g ⊆ Subtype.val '' Set.range (fun x : X => (⟨g x, hgS x⟩ : S)) := by
    rintro y ⟨_, x, rfl⟩
    exact ⟨⟨g x, hgS x⟩, ⟨x, rfl⟩, rfl⟩
  exact closure_mono h2 h1

/-- Given a compactification `K` and an open set `S` of `K.Y` containing `c(X)`, with `c(X)` dense in
`S`, the one-point compactification of `S` is a compactification of `X`. -/
private def pairCompactification {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (S : Set K.Y) [LocallyCompactSpace S] [NoncompactSpace S] (hS : ∀ x, K.c x ∈ S)
    (hemb : IsEmbedding (fun x : X => (⟨K.c x, hS x⟩ : S)))
    (hdense : DenseRange (fun x : X => (⟨K.c x, hS x⟩ : S))) : Compactification X where
  Y := OnePoint S
  c := fun x => ((⟨K.c x, hS x⟩ : S) : OnePoint S)
  isEmbedding := OnePoint.isOpenEmbedding_coe.isEmbedding.comp hemb
  dense := OnePoint.denseRange_coe.comp hdense OnePoint.continuous_coe

/-- The core of 3.5.12: a minimal compactification cannot have two remainder points. If `x₁ ≠ x₂` lie
in the remainder, then `S = K.Y \ {x₁, x₂}` is open and contains `c(X)`. The one-point compactification
`A` of `S` is a compactification of `X`, so minimality gives a continuous `f : A → K.Y` with `f ∘ A.c = K.c`.
Such `f` is the identity on `S`, and by compactness it is onto `K.Y`; the points `x₁` and `x₂` can only be
hit by the point at infinity, which forces `x₁ = x₂`. -/
private theorem exists_two_points_contra {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (hK : InTychonoffCube K) (hbot : IsBot (classOf K hK)) (x1 x2 : K.Y)
    (h1 : x1 ∈ K.remainder) (h2 : x2 ∈ K.remainder) (hne : x1 ≠ x2) : False := by
  have h1' : x1 ∉ Set.range K.c := h1
  have h2' : x2 ∉ Set.range K.c := h2
  obtain ⟨S, hSdef⟩ : ∃ S : Set K.Y, S = ({x1, x2} : Set K.Y)ᶜ := ⟨_, rfl⟩
  have hSopen : IsOpen S := hSdef ▸ isOpen_compl_pair x1 x2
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
  have : NoncompactSpace S := noncompactSpace_of_dense_subset (Set.range_subset_iff.2 hS) K.dense hSne
  have hemb : IsEmbedding (fun x : X => (⟨K.c x, hS x⟩ : S)) :=
    (IsEmbedding.subtypeVal.of_comp_iff (f := fun x : X => (⟨K.c x, hS x⟩ : S))).1 K.isEmbedding
  have hdense := denseRange_restrict_of_dense hSopen K.c K.dense hS
  let A : Compactification X := pairCompactification K S hS hemb hdense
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

/-- Engelking 3.5.12. Let `X` be a non-compact Tychonoff space and suppose that the family `C(X)` of
compactifications has a smallest element, represented by a compactification `K` lying in the Tychonoff cube.
Then `X` is locally compact. -/
theorem isLocallyCompactSpace_of_isBot_compactificationClass
    {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) [NoncompactSpace X]
    (K : Compactification X) (hK : InTychonoffCube K) (hbot : IsBot (classOf K hK)) :
    IsLocallyCompactSpace X := by
  -- the remainder of `K` has at most one point
  have hsub : K.remainder.Subsingleton := by
    intro x1 hx1 x2 hx2
    by_contra hne
    exact exists_two_points_contra K hK hbot x1 x2 hx1 hx2 hne
  -- hence `c(X)` is open in `K.Y`, and `X` is an open subspace of a compact space
  have hT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX
    infer_instance
  have hcl : IsClosed K.remainder := hsub.finite.isClosed
  have hopen : IsOpen (Set.range K.c) := by
    simpa [Compactification.remainder] using hcl.isOpen_compl
  exact isLocallyCompactSpace_iff_locallyCompactSpace.2
    (Topology.IsOpenEmbedding.locallyCompactSpace ⟨K.isEmbedding, hopen⟩)

/-- Engelking 3.5.12. In the situation above, the smallest compactification `K` is equivalent to the
Alexandroff compactification of `X`. The local compactness it needs is the conclusion of the previous
theorem, so the statement is quantified over that instance; the Hausdorff instance is derived from
the Tychonoff hypothesis. -/
theorem compactificationEquiv_alexandroff_of_isBot_compactificationClass
    {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) [NoncompactSpace X]
    (K : Compactification X) (hK : InTychonoffCube K) (hbot : IsBot (classOf K hK)) :
    ∀ [LocallyCompactSpace X],
      have : T2Space X := by
        have := isTychonoff_iff_t35Space.1 hX
        infer_instance
      CompactificationEquiv K (alexandroff X) := by
  intro _
  have hT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX
    infer_instance
  obtain ⟨hA, hAbot⟩ := alexandroff_isBot_classOf X
  have h1 : CompactificationLE K (alexandroff X) := (classOf_le_classOf_iff hK hA).1 (hbot _)
  have h2 : CompactificationLE (alexandroff X) K := (classOf_le_classOf_iff hA hK).1 (hAbot _)
  exact (compactificationEquiv_iff_le_and_ge K (alexandroff X)).2 ⟨h1, h2⟩

end Engelking
