/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakNormalReduction
public import TopologyByExample.Spaces.SparseTwin010
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Theorems.StoneCechButterflyCH
import TopologyByExample.Theorems.SpecializationPairs
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.LeafBundle026`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.BabelCubeProperties
section _Consolidated_001

/-!
# More properties of the Babel cubes

Further values of `TopologyByExample.BabelCube` and `TopologyByExample.ConnectedBabelCube`, the
products of one copy of each nonempty (connected) finite T₀ space.

## The values

* both are coherent (`coherentSpace`) and Baire, hence of the second category in themselves
  (`baireSpace`, `not_isMeagre_univ`): general facts about products of finite spaces
  (`TopologyByExample.coherentSpace_pi_of_finite`, `TopologyByExample.baireSpace_pi_of_finite`);
* both are sober, quasi-sober and spectral (`soberSpace`, `quasiSober`, `spectralSpace`):
  products of finite T₀ spaces;
* neither is semiregular nor extremally disconnected (`not_semiregularSpace`,
  `not_extremallyDisconnected`): the pseudocircle is a factor;
* neither has a countable dispersion set (`not_hasCountableDispersionSet`): the Sierpiński space
  is a factor and the products are uncountable;
* a point is a T_D point (its singleton is locally closed) exactly when all but finitely many of
  its coordinates are closed points of their factors (`isLocallyClosed_singleton_iff`); infinitely
  many factors are not T₁, so neither cube is T_D (`not_tdSpace`), homogeneous
  (`not_homogeneousSpace`), countable dense homogeneous (`not_countableDenseHomogeneousSpace`) or a
  door space (`not_doorSpace`);
* neither is scattered (`not_scatteredSpace`): no point is isolated;
* neither is rigid nor has the fixed-point property (`not_rigidSpace`,
  `not_fixedPointProperty`): the pseudocircle has a fixed-point-free self-homeomorphism;
* neither is biconnected (`not_biconnectedSpace`): the connected cube has two disjoint
  specialisation pairs;
* the connected cube is arc connected and locally arc connected (`injectivelyPathConnectedSpace`,
  `locallyInjectivelyPathConnectedSpace`), and two of its points are joined by an embedded arc
  exactly when neither lies in the closure of the other (`exists_isEmbedding_path_iff`).

## Results

* `BabelCube.not_semiregularSpace_pi`, `BabelCube.not_extremallyDisconnected_pi`,
  `BabelCube.not_hasCountableDispersionSet_pi`: obstructions coming from one factor;
* `BabelCube.isLocallyClosed_singleton_pi_iff`: the T_D points of a product of finite T₀ spaces;
* `BabelCube.exists_path_pi_gadgets`, `BabelCube.exists_injective_path_pi`,
  `BabelCube.exists_isEmbedding_path_pi`: paths in a product with infinitely many factors that
  have a generic point and at least three closed points (such as `Lam k`) and infinitely many that
  have a point in the closure of every point and at least three open points (such as `Fan k`).
  The first factors control the path near its ends, the second separate the interior points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample

namespace BabelCube

/-! ### Extremal disconnectedness -/

section Extremal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The pseudocircle is not extremally disconnected: the closure of `{b₀}` is `{a₀, a₁, b₀}`,
which is not open. -/
theorem not_extremallyDisconnected_pseudocircle : ¬ExtremallyDisconnected Pseudocircle := by
  intro h
  have ho := h.open_closure {Pseudocircle.b₀}
    (Pseudocircle.isOpen_iff.2 fun x y hxy hx ↦ by revert x y; decide)
  rw [Topology.IsUpperSet.closure_eq_lowerClosure, Pseudocircle.isOpen_iff] at ho
  have hb : Pseudocircle.b₁ ∈ (lowerClosure ({Pseudocircle.b₀} : Set Pseudocircle) : Set _) :=
    ho (show Pseudocircle.a₀ ≤ Pseudocircle.b₁ by decide)
      (mem_lowerClosure.2 ⟨Pseudocircle.b₀, rfl, by decide⟩)
  obtain ⟨z, hz, hle⟩ := mem_lowerClosure.1 hb
  rw [mem_singleton_iff] at hz
  subst hz
  exact absurd hle (by decide)

/-- A product of nonempty spaces with a factor that is not extremally disconnected is not
extremally disconnected: the product splits as that factor times a nonempty space. -/
theorem not_extremallyDisconnected_pi {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, Nonempty (Z i)] (j : ι) (h : ¬ExtremallyDisconnected (Z j)) :
    ¬ExtremallyDisconnected (∀ i, Z i) := fun hX ↦ by
  classical
  have := (Homeomorph.extremallyDisconnected_iff (Homeomorph.piSplitAt j Z)).1 hX
  exact h (extremallyDisconnected_of_prod_left (Y := ∀ i : {i // i ≠ j}, Z i))

end Extremal

/-! ### Semiregularity -/

section Semiregular

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] [∀ i, Nonempty (Z i)]

/-- If some factor has a point `a` all of whose neighbourhoods are dense, and a neighbourhood of
`a` other than the whole factor, then the product is not semiregular. -/
theorem not_semiregularSpace_pi (j : ι) {a : Z j} (hd : ∀ s ∈ 𝓝 a, Dense s) {U : Set (Z j)}
    (hU : U ∈ 𝓝 a) (hne : U ≠ univ) : ¬SemiregularSpace (∀ i, Z i) := by
  classical
  intro h
  let x : ∀ i, Z i := update (fun _ ↦ Classical.arbitrary _) j a
  have hxj : x j = a := update_self _ _ _
  have hS : eval j ⁻¹' U ∈ 𝓝 x := (continuous_apply j).continuousAt.preimage_mem_nhds (hxj ▸ hU)
  obtain ⟨W, hW, hxW, hWS⟩ := h.isTopologicalBasis.mem_nhds_iff.1 hS
  have hW' : interior (closure W) = W := hW
  have hWo : IsOpen W := hW' ▸ isOpen_interior
  have hWn := hWo.mem_nhds hxW
  rw [nhds_pi, Filter.mem_pi] at hWn
  obtain ⟨s₀, hs₀, t, ht, hIW⟩ := hWn
  obtain ⟨b, hb⟩ : ∃ b, b ∉ U := by
    by_contra! hall
    exact hne (eq_univ_of_forall hall)
  let y := update x j b
  have hV : IsOpen ((s₀ \ {j}).pi fun i ↦ interior (t i)) :=
    isOpen_set_pi (hs₀.sdiff) fun _ _ ↦ isOpen_interior
  have hyV : y ∈ (s₀ \ {j}).pi fun i ↦ interior (t i) := fun i hi ↦ by
    have hij : i ≠ j := hi.2
    change update x j b i ∈ interior (t i)
    rw [update_of_ne hij]
    exact mem_interior_iff_mem_nhds.2 (ht i)
  have hVW : ((s₀ \ {j}).pi fun i ↦ interior (t i)) ⊆ closure W := by
    refine Subset.trans ?_ (closure_mono hIW)
    rw [closure_pi_set]
    intro z hz i hi
    by_cases hij : i = j
    · subst hij
      change z i ∈ closure (t i)
      rw [(hd _ (hxj ▸ ht i)).closure_eq]
      exact mem_univ _
    · exact subset_closure (interior_subset (hz i ⟨hi, hij⟩))
  have hyW : y ∈ W := hW' ▸ interior_maximal hVW hV hyV
  have := hWS hyW
  simp only [mem_preimage, eval, y, update_self] at this
  exact hb this

end Semiregular

/-! ### Countable dispersion sets -/

section Dispersion

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- An uncountable product with a finite factor that has two distinct points `a ⤳ b` has no
countable dispersion set: changing that coordinate only, the projection forgetting it has
uncountable range, and outside a countable set a Sierpiński pair of points remains. -/
theorem not_hasCountableDispersionSet_pi (j : ι) [Finite (Z j)] {a b : Z j} (hab : a ≠ b)
    (hspec : a ⤳ b) (hunc : ¬Countable (∀ i, Z i)) :
    ¬HasCountableDispersionSet (∀ i, Z i) := by
  classical
  rintro ⟨D, hD, htd⟩
  let f : (∀ i, Z i) → (∀ i, Z i) := fun w ↦ update w j a
  have hrange : ¬(range f).Countable := by
    intro hc
    have : Countable (range f) := hc.to_subtype
    refine hunc (Function.Injective.countable (f := fun w ↦ ((⟨f w, w, rfl⟩ : range f), w j)) ?_)
    intro w w' hww
    simp only [Prod.mk.injEq] at hww
    funext i
    by_cases hij : i = j
    · subst hij
      exact hww.2
    · have := congrFun (congrArg Subtype.val hww.1) i
      simpa [f, update_of_ne hij] using this
  obtain ⟨r, ⟨w, rfl⟩, hr⟩ : (range f \ f '' D).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    exact hrange ((hD.image f).mono h)
  have hff : f (f w) = f w := update_idem _ _ _
  let r' := update (f w) j b
  have hfr' : f r' = f w := by simp only [f, r', update_idem]
  have h1 : f w ∉ D := fun h ↦ hr ⟨f w, h, hff⟩
  have h2 : r' ∉ D := fun h ↦ hr ⟨r', h, hfr'⟩
  have hspec' : f w ⤳ r' := by
    refine specializes_pi.2 fun i ↦ ?_
    by_cases hij : i = j
    · subst hij
      simpa [f, r'] using hspec
    · simp only [r', update_of_ne hij]
      rfl
  have hpre : IsPreconnected ({f w, r'} : Set (∀ i, Z i)) :=
    isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert _ _))
      (insert_subset_iff.2 ⟨subset_closure rfl, singleton_subset_iff.2
        (specializes_iff_mem_closure.1 hspec')⟩)
  have hsub : ({f w, r'} : Set (∀ i, Z i)) ⊆ Dᶜ :=
    insert_subset_iff.2 ⟨h1, singleton_subset_iff.2 h2⟩
  have heq : f w = r' := htd _ hsub hpre (mem_insert _ _) (mem_insert_of_mem _ rfl)
  have := congrFun heq j
  simp only [f, r', update_self] at this
  exact hab this

end Dispersion

/-- A product of nonempty finite spaces is of the second category in itself. -/
theorem not_isMeagre_univ_pi {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, Finite (Z i)] [∀ i, Nonempty (Z i)] : ¬IsMeagre (univ : Set (∀ i, Z i)) := by
  have := baireSpace_pi_of_finite (Z := Z)
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty

/-! ### Sobriety and spectrality -/

section Spectral

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] [∀ i, Finite (Z i)]
  [∀ i, T0Space (Z i)]

/-- A product of finite T₀ spaces is sober. -/
theorem soberSpace_pi_of_finite : SoberSpace (∀ i, Z i) :=
  have : ∀ i, SoberSpace (Z i) := fun _ ↦ soberSpace_of_finite_of_t0Space
  soberSpace_pi

/-- A product of finite T₀ spaces is spectral: it is compact and sober, its compact open sets form
a basis, and it is coherent. -/
theorem spectralSpace_pi_of_finite : SpectralSpace (∀ i, Z i) :=
  have := soberSpace_pi_of_finite (Z := Z)
  have := coherentSpace_pi_of_finite (Z := Z)
  have : PrespectralSpace (∀ i, Z i) := prespectralSpace_pi_of_compact
  { inter_isCompact := fun U V hU hUc hV hVc ↦
      CoherentSpace.isCompact_inter U V hUc (IsOpen.isSaturated hU) hVc (IsOpen.isSaturated hV) }

end Spectral

/-! ### Closed points and T_D points of products -/

section TD

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- If infinitely many coordinates of `x` specialise to a different point, then `{x}` is not
locally closed. -/
theorem not_isLocallyClosed_singleton_pi {x : ∀ i, Z i}
    (hx : {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Infinite) : ¬IsLocallyClosed ({x} : Set (∀ i, Z i)) := by
  classical
  rintro ⟨U, F, hU, hF, hxUF⟩
  have hx' : x ∈ U ∩ F := hxUF ▸ mem_singleton x
  have hUn := hU.mem_nhds hx'.1
  rw [nhds_pi, Filter.mem_pi] at hUn
  obtain ⟨s₀, hs₀, t, ht, hsub⟩ := hUn
  obtain ⟨j, ⟨d, hd, hne⟩, hjI⟩ := (hx.sdiff hs₀).nonempty
  have hspec : x ⤳ update x j d := specializes_pi.2 fun i ↦ by
    by_cases hij : i = j
    · subst hij
      simpa only [update_self] using hd
    · rw [update_of_ne hij]
  have hy : update x j d ∈ U ∩ F := ⟨hsub fun i hi ↦ by
    rw [update_of_ne (ne_of_mem_of_not_mem hi hjI)]
    exact mem_of_mem_nhds (ht i), hspec.mem_closed hF hx'.2⟩
  rw [← hxUF, mem_singleton_iff] at hy
  have := congrFun hy j
  rw [update_self] at this
  exact hne this

/-- In a product of finite T₀ spaces, if all but finitely many coordinates of `x` are closed
points, then `{x}` is locally closed. -/
theorem isLocallyClosed_singleton_pi [∀ i, Finite (Z i)] [∀ i, T0Space (Z i)] {x : ∀ i, Z i}
    (hx : {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Finite) : IsLocallyClosed ({x} : Set (∀ i, Z i)) := by
  refine ⟨⋂ i ∈ hx.toFinset, eval i ⁻¹' nhdsKer {x i}, closure {x},
    isOpen_biInter_finset fun i _ ↦ isOpen_nhdsKer.preimage (continuous_apply i),
    isClosed_closure, ?_⟩
  ext y
  constructor
  · rintro rfl
    exact ⟨mem_iInter₂.2 fun i _ ↦ subset_nhdsKer (mem_singleton _), subset_closure rfl⟩
  · rintro ⟨hU, hC⟩
    have hxy := specializes_pi.1 (specializes_iff_mem_closure.2 hC)
    refine funext fun i ↦ ?_
    by_cases hi : i ∈ hx.toFinset
    · have hyx : y i ⤳ x i := mem_nhdsKer_singleton.1 (mem_iInter₂.1 hU i hi)
      exact (hxy i).antisymm hyx |>.eq.symm
    · by_contra hne
      exact hi (hx.mem_toFinset.2 ⟨y i, hxy i, hne⟩)

/-- **The T_D points of a product of finite T₀ spaces**: `{x}` is locally closed exactly when all
but finitely many coordinates of `x` are closed points of their factors. -/
theorem isLocallyClosed_singleton_pi_iff [∀ i, Finite (Z i)] [∀ i, T0Space (Z i)]
    (x : ∀ i, Z i) :
    IsLocallyClosed ({x} : Set (∀ i, Z i)) ↔ {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Finite :=
  ⟨fun h ↦ by_contra fun h' ↦ not_isLocallyClosed_singleton_pi h' h,
    isLocallyClosed_singleton_pi⟩

/-- A product of nonempty spaces of which infinitely many are not T₁ has a point infinitely many
of whose coordinates specialise to a different point. -/
theorem exists_infinite_specializes_ne [∀ i, Nonempty (Z i)]
    (h : {i | ¬T1Space (Z i)}.Infinite) :
    ∃ x : ∀ i, Z i, {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Infinite := by
  classical
  have hex : ∀ i ∈ {i | ¬T1Space (Z i)}, ∃ a d : Z i, a ⤳ d ∧ d ≠ a := fun i hi ↦ by
    by_contra! hall
    exact hi (t1Space_iff_specializes_imp_eq.2 fun a d had ↦ (hall a d had).symm)
  let x : ∀ i, Z i := fun i ↦
    if hi : ∃ a d : Z i, a ⤳ d ∧ d ≠ a then hi.choose else Classical.arbitrary _
  refine ⟨x, h.mono fun i hi ↦ ?_⟩
  have hi' := hex i hi
  have hxi : x i = hi'.choose := by simp only [x, dite_eq_left hi']
  rw [mem_ofPred_eq, hxi]
  exact hi'.choose_spec

/-- A product of nonempty finite T₀ spaces has a point all of whose coordinates are closed
points. -/
theorem exists_forall_closed [∀ i, Finite (Z i)] [∀ i, T0Space (Z i)] [∀ i, Nonempty (Z i)] :
    ∃ m : ∀ i, Z i, ∀ i d, m i ⤳ d → d = m i := by
  have h : ∀ i, ∃ a : Z i, IsClosed ({a} : Set (Z i)) := fun i ↦ by
    obtain ⟨a, -, ha⟩ := isClosed_univ.exists_closed_singleton (X := Z i) univ_nonempty
    exact ⟨a, ha⟩
  choose m hm using h
  exact ⟨m, fun i d hd ↦ hd.mem_closed (hm i) rfl⟩

/-- A product of nonempty spaces, infinitely many not T₁, is not T_D. -/
theorem not_tdSpace_pi [∀ i, Nonempty (Z i)] (h : {i | ¬T1Space (Z i)}.Infinite) :
    ¬TDSpace (∀ i, Z i) := fun hT ↦ by
  obtain ⟨x, hx⟩ := exists_infinite_specializes_ne h
  exact not_isLocallyClosed_singleton_pi hx (hT.isLocallyClosed_singleton x)

/-- A product of nonempty finite T₀ spaces, infinitely many not T₁, is not homogeneous: a
homeomorphism maps T_D points to T_D points. -/
theorem not_homogeneousSpace_pi [∀ i, Finite (Z i)] [∀ i, T0Space (Z i)] [∀ i, Nonempty (Z i)]
    (h : {i | ¬T1Space (Z i)}.Infinite) : ¬HomogeneousSpace (∀ i, Z i) := fun hH ↦ by
  obtain ⟨m, hm⟩ := exists_forall_closed (Z := Z)
  obtain ⟨M, hM⟩ := exists_infinite_specializes_ne h
  obtain ⟨e, he⟩ := hH.out m M
  have hm' : IsLocallyClosed ({m} : Set (∀ i, Z i)) :=
    isLocallyClosed_singleton_pi (Set.finite_empty.subset fun i ⟨d, hd, hne⟩ ↦ hne (hm i d hd))
  have hpre : e.symm ⁻¹' {m} = {M} := by
    ext z
    rw [mem_preimage, mem_singleton_iff, mem_singleton_iff, e.symm_apply_eq, he]
  exact not_isLocallyClosed_singleton_pi hM (hpre ▸ hm'.preimage e.symm.continuous)

/-- A countable product of nonempty finite T₀ spaces, infinitely many not T₁, is not countable
dense homogeneous: the points that differ from a point `m` with closed coordinates in finitely
many coordinates form a countable dense set of T_D points, and the points that differ from a
point `M` with infinitely many non-closed coordinates in finitely many coordinates form a
countable dense set without T_D points. -/
theorem not_countableDenseHomogeneousSpace_pi [Countable ι] [∀ i, Finite (Z i)]
    [∀ i, T0Space (Z i)] [∀ i, Nonempty (Z i)] (h : {i | ¬T1Space (Z i)}.Infinite) :
    ¬CountableDenseHomogeneousSpace (∀ i, Z i) := fun hC ↦ by
  classical
  let D : (∀ i, Z i) → Set (∀ i, Z i) := fun w ↦ {y | {i | y i ≠ w i}.Finite}
  have hcount : ∀ w, (D w).Countable := fun w ↦ by
    have : D w ⊆ ⋃ E : Finset ι, range fun g : (∀ i : E, Z i) ↦
        fun i ↦ if hi : i ∈ E then g ⟨i, hi⟩ else w i := fun y hy ↦ by
      refine mem_iUnion.2 ⟨hy.toFinset, fun i ↦ y i.val, funext fun i ↦ ?_⟩
      by_cases hi : i ∈ hy.toFinset
      · simp only [ne_eq, hi, ↓reduceDIte]
      · simp only [hi, dite_false]
        by_contra hne
        exact hi (hy.mem_toFinset.2 (Ne.symm hne))
    exact (countable_iUnion fun E ↦ (finite_range _).countable).mono this
  have hdense : ∀ w, Dense (D w) := fun w ↦ dense_iff_inter_open.2 fun U hU ⟨z, hz⟩ ↦ by
    have hUn := hU.mem_nhds hz
    rw [nhds_pi, Filter.mem_pi] at hUn
    obtain ⟨s₀, hs₀, t, ht, hsub⟩ := hUn
    refine ⟨fun i ↦ if i ∈ s₀ then z i else w i, hsub fun i hi ↦ ?_, hs₀.subset fun i hi ↦ ?_⟩
    · simp only [hi, ite_true]
      exact mem_of_mem_nhds (ht i)
    · by_contra hiI
      exact hi (by simp only [hiI, ↓reduceIte])
  obtain ⟨m, hm⟩ := exists_forall_closed (Z := Z)
  obtain ⟨M, hM⟩ := exists_infinite_specializes_ne h
  obtain ⟨e, he⟩ := hC.out (D m) (D M) (hcount m) (hdense m) (hcount M) (hdense M)
  have hmD : m ∈ D m := by simp only [ne_eq, mem_ofPred_eq, not_true_eq_false, ofPred_false,
      finite_empty, D]
  have hemD : e m ∈ D M := he ▸ mem_image_of_mem e hmD
  have hm' : IsLocallyClosed ({m} : Set (∀ i, Z i)) :=
    isLocallyClosed_singleton_pi (Set.finite_empty.subset fun i ⟨d, hd, hne⟩ ↦ hne (hm i d hd))
  have hpre : e.symm ⁻¹' {m} = {e m} := by
    ext z
    rw [mem_preimage, mem_singleton_iff, mem_singleton_iff, e.symm_apply_eq]
  refine not_isLocallyClosed_singleton_pi ?_ (hpre ▸ hm'.preimage e.symm.continuous)
  refine (hM.sdiff (show {i | e m i ≠ M i}.Finite from hemD)).mono fun i hi ↦ ?_
  obtain ⟨⟨d, hd, hne⟩, hi⟩ := hi
  have hi' : e m i = M i := not_not.1 hi
  exact ⟨d, hi' ▸ hd, hi' ▸ hne⟩

/-- A product of nonempty spaces, infinitely many not T₁, is not a door space: a point with
infinitely many coordinates specialising to a different point is neither open nor closed. -/
theorem not_doorSpace_pi [∀ i, Nonempty (Z i)] (h : {i | ¬T1Space (Z i)}.Infinite) :
    ¬DoorSpace (∀ i, Z i) := fun hD ↦ by
  classical
  obtain ⟨x, hx⟩ := exists_infinite_specializes_ne h
  rcases hD.out {x} with ho | hc
  · exact not_isLocallyClosed_singleton_pi hx ho.isLocallyClosed
  · exact not_isLocallyClosed_singleton_pi hx hc.isLocallyClosed

/-- A product of nonempty spaces, infinitely many with two points or more, is not scattered: no
point is isolated. -/
theorem not_scatteredSpace_pi [∀ i, Nonempty (Z i)] (h : {i | Nontrivial (Z i)}.Infinite) :
    ¬ScatteredSpace (∀ i, Z i) := fun hS ↦ by
  classical
  have hp : Preperfect (univ : Set (∀ i, Z i)) := preperfect_iff_nhds.2 fun x _ U hU ↦ by
    rw [nhds_pi, Filter.mem_pi] at hU
    obtain ⟨s₀, hs₀, t, ht, hsub⟩ := hU
    obtain ⟨j, hj, hjI⟩ := (h.sdiff hs₀).nonempty
    have : Nontrivial (Z j) := hj
    obtain ⟨a, ha⟩ := exists_ne (x j)
    refine ⟨update x j a, ⟨hsub fun i hi ↦ ?_, mem_univ _⟩, fun he ↦ ha ?_⟩
    · rw [update_of_ne (ne_of_mem_of_not_mem hi hjI)]
      exact mem_of_mem_nhds (ht i)
    · simpa only [update_self] using congrFun he j
  exact (univ_nonempty (α := ∀ i, Z i)).ne_empty (hS.eq_empty_of_preperfect _ hp)

/-- A product with a factor carrying two distinct points `A ⤳ B` and another factor with two
distinct points is not biconnected: it contains two disjoint specialisation pairs. -/
theorem not_biconnectedSpace_pi [∀ i, Nonempty (Z i)] {j k : ι} (hjk : j ≠ k)
    {A B : Z j} (hAB : A ⤳ B) (hne : A ≠ B) {C D : Z k} (hCD : C ≠ D) :
    ¬BiconnectedSpace (∀ i, Z i) := by
  classical
  let z : ∀ i, Z i := fun _ ↦ Classical.arbitrary _
  let pt : Z j → Z k → ∀ i, Z i := fun u v ↦ update (update z j u) k v
  have hj : ∀ u v, pt u v j = u := fun u v ↦ by simp only [update_of_ne hjk, update_self, pt]
  have hk : ∀ u v, pt u v k = v := fun u v ↦ by simp only [update_self, pt]
  have hspec : ∀ v, pt A v ⤳ pt B v := fun v ↦ specializes_pi.2 fun i ↦ by
    by_cases hik : i = k
    · subst hik
      rw [hk, hk]
    by_cases hij : i = j
    · subst hij
      rw [hj, hj]
      exact hAB
    · simp only [pt, update_of_ne hik, update_of_ne hij]
      rfl
  have h1 : ∀ v v', pt A v ≠ pt B v' := fun v v' h ↦ hne (by simpa only [hj] using congrFun h j)
  have h2 : ∀ u u', pt u C ≠ pt u' D := fun u u' h ↦ hCD (by simpa only [hk] using congrFun h k)
  refine not_biconnected_of_specialization_pairs (hspec C) (hspec D) ?_
  simp only [List.nodup_cons, List.mem_cons, h1, h2, List.not_mem_nil, or_self, not_false_eq_true,
      List.nodup_nil, and_self]

/-- A product of nonempty spaces with a factor that has a fixed-point-free self-homeomorphism has
a fixed-point-free self-homeomorphism. -/
theorem exists_homeomorph_pi_ne (j : ι) (τ : Z j ≃ₜ Z j) (hτ : ∀ a, τ a ≠ a) :
    ∃ h : (∀ i, Z i) ≃ₜ ∀ i, Z i, ∀ x, h x ≠ x := by
  classical
  let e := Homeomorph.piSplitAt j Z
  refine ⟨e.trans ((τ.prodCongr (Homeomorph.refl _)).trans e.symm), fun x hx ↦ hτ (x j) ?_⟩
  have := congrArg (fun w ↦ (e w).1) hx
  simpa [e] using this

/-- A product of nonempty spaces with a factor that has a fixed-point-free self-homeomorphism does
not have the fixed-point property. -/
theorem not_fixedPointProperty_pi (j : ι) (τ : Z j ≃ₜ Z j) (hτ : ∀ a, τ a ≠ a) :
    ¬FixedPointProperty (∀ i, Z i) := fun hF ↦ by
  obtain ⟨h, hh⟩ := exists_homeomorph_pi_ne j τ hτ
  obtain ⟨x, hx⟩ := hF.out h h.continuous
  exact hh x hx

/-- A nonempty product of spaces with a factor that has a fixed-point-free self-homeomorphism is
not rigid. -/
theorem not_rigidSpace_pi [Nonempty (∀ i, Z i)] (j : ι) (τ : Z j ≃ₜ Z j)
    (hτ : ∀ a, τ a ≠ a) : ¬RigidSpace (∀ i, Z i) := fun hR ↦ by
  obtain ⟨h, hh⟩ := exists_homeomorph_pi_ne j τ hτ
  obtain ⟨x⟩ := ‹Nonempty (∀ i, Z i)›
  exact hh x (congrArg (fun g : (∀ i, Z i) ≃ₜ ∀ i, Z i ↦ g x) (hR.out h))

end TD

/-! ### The pseudocircle has a fixed-point-free self-homeomorphism -/

/-- The involution of the pseudocircle exchanging `a₀` with `a₁` and `b₀` with `b₁`. -/
def pseudocircleSwap : Pseudocircle → Pseudocircle
  | .a₀ => .a₁
  | .a₁ => .a₀
  | .b₀ => .b₁
  | .b₁ => .b₀

/-- The involution of the pseudocircle exchanging `a₀` with `a₁` and `b₀` with `b₁`, an order
automorphism and so a homeomorphism. -/
def pseudocircleSwapHomeomorph : Pseudocircle ≃ₜ Pseudocircle where
  toFun := pseudocircleSwap
  invFun := pseudocircleSwap
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.1 fun a b h ↦ by
    revert a b
    decide
  continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.1 fun a b h ↦ by
    revert a b
    decide

/-- The swap of the pseudocircle has no fixed point. -/
theorem pseudocircleSwapHomeomorph_ne (a : Pseudocircle) : pseudocircleSwapHomeomorph a ≠ a := by
  cases a <;> decide

/-- A space homeomorphic to the pseudocircle has a fixed-point-free self-homeomorphism. -/
theorem exists_homeomorph_ne_of_pseudocircle {Y : Type*} [TopologicalSpace Y]
    (e : Pseudocircle ≃ₜ Y) : ∃ τ : Y ≃ₜ Y, ∀ a, τ a ≠ a :=
  ⟨e.symm.trans (pseudocircleSwapHomeomorph.trans e), fun a h ↦
    pseudocircleSwapHomeomorph_ne (e.symm a) (e.injective (by simpa using h))⟩

/-! ### Fans and their duals -/

/-- The fan `Fan k`: a bottom point `none` below the `k` tips `some j`; the open sets are the
upper sets, so the tips are open points and the only open set containing `none` is the whole
space. -/
def Fan (k : ℕ) : Type := Option (Fin k)

instance (k : ℕ) : PartialOrder (Fan k) where
  le a b := a = none ∨ a = b
  le_refl _ := Or.inr rfl
  le_trans a b c hab hbc := by
    rcases hab with rfl | rfl
    · exact Or.inl rfl
    · exact hbc
  le_antisymm a b hab hba := by
    rcases hab with rfl | h
    · rcases hba with h | h <;> exact h.symm
    · exact h

instance (k : ℕ) : TopologicalSpace (Fan k) := Topology.upperSet (Fan k)
instance (k : ℕ) : Topology.IsUpperSet (Fan k) := ⟨rfl⟩
instance (k : ℕ) : Fintype (Fan k) := inferInstanceAs (Fintype (Option (Fin k)))
instance (k : ℕ) : Finite (Fan k) := Finite.of_fintype _
instance (k : ℕ) : T0Space (Fan k) := Topology.IsUpperSet.t0Space

/-- The dual fan `Lam k`: the `k` points `some j` below one top point `none`; the open sets are
the upper sets, so `none` lies in every nonempty open set and the points `some j` are closed. -/
def Lam (k : ℕ) : Type := Option (Fin k)

instance (k : ℕ) : PartialOrder (Lam k) where
  le a b := b = none ∨ a = b
  le_refl _ := Or.inr rfl
  le_trans a b c hab hbc := by
    rcases hbc with h | rfl
    · exact Or.inl h
    · exact hab
  le_antisymm a b hab hba := by
    rcases hab with h | h
    · rcases hba with h' | h'
      · exact h'.trans h.symm
      · exact h'.symm
    · exact h

instance (k : ℕ) : TopologicalSpace (Lam k) := Topology.upperSet (Lam k)
instance (k : ℕ) : Topology.IsUpperSet (Lam k) := ⟨rfl⟩
instance (k : ℕ) : Fintype (Lam k) := inferInstanceAs (Fintype (Option (Fin k)))
instance (k : ℕ) : Finite (Lam k) := Finite.of_fintype _
instance (k : ℕ) : T0Space (Lam k) := Topology.IsUpperSet.t0Space

/-- The bottom point of the fan. -/
def Fan.bot (k : ℕ) : Fan k := Option.none

/-- The top point of the dual fan. -/
def Lam.top (k : ℕ) : Lam k := Option.none

/-- The tip `some j` of the fan. -/
def Fan.tip {k : ℕ} (j : Fin k) : Fan k := Option.some j

/-- The point `some j` of the dual fan. -/
def Lam.pt {k : ℕ} (j : Fin k) : Lam k := Option.some j

/-- Every point of a fan specialises to the bottom point. -/
theorem Fan.specializes_bot {k : ℕ} (z : Fan k) : z ⤳ Fan.bot k :=
  Topology.IsUpperSet.specializes_iff_le.2 (show Fan.bot k ≤ z from Or.inl rfl)

/-- The top point of a dual fan specialises to every point. -/
theorem Lam.top_specializes {k : ℕ} (z : Lam k) : Lam.top k ⤳ z :=
  Topology.IsUpperSet.specializes_iff_le.2 (show z ≤ Lam.top k from Or.inl rfl)

instance (k : ℕ) : PathConnectedSpace (Fan k) where
  nonempty := ⟨Fan.bot k⟩
  joined x y := ((Fan.specializes_bot x).joinedIn (mem_univ _) (mem_univ _)).joined.trans
    ((Fan.specializes_bot y).joinedIn (mem_univ _) (mem_univ _)).joined.symm

instance (k : ℕ) : PathConnectedSpace (Lam k) where
  nonempty := ⟨Lam.top k⟩
  joined x y := ((Lam.top_specializes x).joinedIn (mem_univ _) (mem_univ _)).joined.symm.trans
    ((Lam.top_specializes y).joinedIn (mem_univ _) (mem_univ _)).joined

/-- The fan `Fan k` has `k + 1` points. -/
theorem Fan.card (k : ℕ) : Nat.card (Fan k) = k + 1 := by
  rw [Nat.card_eq_fintype_card]
  exact (Fintype.card_option).trans (by rw [Fintype.card_fin])

/-- The dual fan `Lam k` has `k + 1` points. -/
theorem Lam.card (k : ℕ) : Nat.card (Lam k) = k + 1 := by
  rw [Nat.card_eq_fintype_card]
  exact (Fintype.card_option).trans (by rw [Fintype.card_fin])

/-- With `k ≥ 3`, some `some j : Option (Fin k)` avoids any two given values. -/
theorem exists_fin_some_ne {k : ℕ} (hk : 3 ≤ k) (a b : Option (Fin k)) :
    ∃ j : Fin k, some j ≠ a ∧ some j ≠ b := by
  classical
  have hcard : ({a, b} : Finset (Option (Fin k))).card <
      (Finset.univ.map ⟨some, Option.some_injective _⟩ : Finset (Option (Fin k))).card := by
    rw [Finset.card_map, Finset.card_univ, Fintype.card_fin]
    exact Finset.card_le_two.trans_lt (by omega)
  obtain ⟨c, hc, hcab⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
  obtain ⟨j, -, rfl⟩ := Finset.mem_map.1 hc
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hcab
  exact ⟨j, hcab⟩

/-- In a fan, the tips are open points. -/
theorem Fan.isOpen_singleton_tip {k : ℕ} (j : Fin k) :
    IsOpen ({Fan.tip j} : Set (Fan k)) := by
  rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
  intro a b hab ha
  rw [mem_singleton_iff] at ha ⊢
  subst ha
  rcases hab with h | h
  · exact absurd h (Option.some_ne_none j)
  · exact h.symm

/-- In a dual fan, the points `some j` are closed points. -/
theorem Lam.eq_of_pt_specializes {k : ℕ} (j : Fin k) {z : Lam k}
    (h : Lam.pt j ⤳ z) : z = Lam.pt j := by
  rcases Topology.IsUpperSet.specializes_iff_le.1 h with h | h
  · exact absurd h (Option.some_ne_none j)
  · exact h

/-! ### Step paths -/

section StepPaths

variable {X : Type*} [TopologicalSpace X]

/-- A map all of whose values near any point `t` specialise to its value at `t` is continuous. -/
theorem continuous_of_eventually_specializes {Y : Type*} [TopologicalSpace Y] {f : Y → X}
    (h : ∀ t, ∀ᶠ s in 𝓝 t, f s ⤳ f t) : Continuous f :=
  continuous_iff_continuousAt.2 fun t ↦ (nhds_basis_opens (f t)).tendsto_right_iff.2
    fun _ hV ↦ (h t).mono fun _ hs ↦ hs.mem_open hV.2 hV.1

/-- The step function with value `x` at `0`, `c` on `(0, a)`, `d` on `[a, b]`, `c` on `(b, 1)` and
`y` at `1`. -/
def upDownFun (x c d y : X) (a b t : ℝ) : X :=
  if t ≤ 0 then x else if t < a then c else if t ≤ b then d else if t < 1 then c else y

/-- The step function with value `x` on `[0, r)`, `e` at `r`, `q` on `(r, s)`, `e` at `s` and `y`
on `(s, 1]`. -/
def downUpFun (x e q y : X) (r s t : ℝ) : X :=
  if t < r then x else if t ≤ r then e else if t < s then q else if t ≤ s then e else y

/-- `upDownFun` is continuous on the unit interval when `c` specialises to `x`, `d` and `y`. -/
theorem continuous_upDownFun {x c d y : X} (hx : c ⤳ x) (hd : c ⤳ d) (hy : c ⤳ y) {a b : ℝ}
    (ha : 0 < a) (hab : a ≤ b) (hb : b < 1) :
    Continuous fun t : I ↦ upDownFun x c d y a b t := by
  refine continuous_of_eventually_specializes fun t ↦ ?_
  have lt : ∀ {r : ℝ}, (t : ℝ) < r → ∀ᶠ s : I in 𝓝 t, (s : ℝ) < r := fun h ↦
    (continuous_subtypeVal.tendsto t).eventually (eventually_lt_nhds h)
  have gt : ∀ {r : ℝ}, r < (t : ℝ) → ∀ᶠ s : I in 𝓝 t, r < (s : ℝ) := fun h ↦
    (continuous_subtypeVal.tendsto t).eventually (eventually_gt_nhds h)
  have hs0 : ∀ s : I, 0 ≤ (s : ℝ) := fun s ↦ s.property.1
  have hs1 : ∀ s : I, (s : ℝ) ≤ 1 := fun s ↦ s.property.2
  rcases le_or_gt (t : ℝ) 0 with h0 | h0
  · filter_upwards [lt (show (t : ℝ) < a by linarith)] with s hs
    have := hs0 s
    simp only [upDownFun]
    split_ifs <;> first | exact specializes_rfl | exact hx
  rcases lt_or_ge (t : ℝ) a with ha' | ha'
  · filter_upwards [gt h0, lt ha'] with s hs hs'
    simp only [upDownFun]
    split_ifs <;> first | exact specializes_rfl | (exfalso; linarith)
  rcases le_or_gt (t : ℝ) b with hb' | hb'
  · filter_upwards [gt h0, lt (show (t : ℝ) < 1 by linarith)] with s hs hs'
    simp only [upDownFun]
    split_ifs <;> first | exact specializes_rfl | exact hd | (exfalso; linarith)
  rcases lt_or_ge (t : ℝ) 1 with h1 | h1
  · filter_upwards [gt hb', lt h1] with s hs hs'
    simp only [upDownFun]
    split_ifs <;> first | exact specializes_rfl | (exfalso; linarith)
  · filter_upwards [gt hb'] with s hs
    have := hs1 s
    simp only [upDownFun]
    split_ifs <;> first | exact specializes_rfl | exact hy | (exfalso; linarith)

/-- `downUpFun` is continuous on the unit interval when `x`, `q` and `y` specialise to `e`. -/
theorem continuous_downUpFun {x e q y : X} (hx : x ⤳ e) (hq : q ⤳ e) (hy : y ⤳ e) {r s : ℝ}
    (hrs : r < s) : Continuous fun t : I ↦ downUpFun x e q y r s t := by
  refine continuous_of_eventually_specializes fun t ↦ ?_
  have lt : ∀ {r : ℝ}, (t : ℝ) < r → ∀ᶠ u : I in 𝓝 t, (u : ℝ) < r := fun h ↦
    (continuous_subtypeVal.tendsto t).eventually (eventually_lt_nhds h)
  have gt : ∀ {r : ℝ}, r < (t : ℝ) → ∀ᶠ u : I in 𝓝 t, r < (u : ℝ) := fun h ↦
    (continuous_subtypeVal.tendsto t).eventually (eventually_gt_nhds h)
  rcases lt_trichotomy (t : ℝ) r with hr | hr | hr
  · filter_upwards [lt hr] with u hu
    simp only [downUpFun]
    split_ifs
    exact specializes_rfl
  · filter_upwards [lt (show (t : ℝ) < s by linarith)] with u hu
    simp only [downUpFun]
    split_ifs <;> first | exact specializes_rfl | exact hx | exact hq | (exfalso; linarith)
  rcases lt_trichotomy (t : ℝ) s with hs | hs | hs
  · filter_upwards [gt hr, lt hs] with u hu hu'
    simp only [downUpFun]
    split_ifs <;> first | exact specializes_rfl | (exfalso; linarith)
  · filter_upwards [gt hr] with u hu
    simp only [downUpFun]
    split_ifs <;> first | exact specializes_rfl | exact hq | exact hy | (exfalso; linarith)
  · filter_upwards [gt hs] with u hu
    simp only [downUpFun]
    split_ifs <;> first | exact specializes_rfl | (exfalso; linarith)

end StepPaths

/-! ### Injective and embedded paths in products -/

section Arc

variable {ι : Type} {Z : ι → Type} [∀ i, TopologicalSpace (Z i)]

/-- **Paths in a product with enough gadget factors.** Let `P` and `R` be disjoint infinite sets
of indices, both disjoint from `S`. Suppose every factor indexed by `P` has a point specialising to
every point and, outside any two points, a closed point; and every factor indexed by `R` has a
point to which every point specialises and, outside any two points, an open point. Then any two
points `x` and `y` are joined by a path `γ` such that

* for every `ε > 0` some coordinate of `γ t` specialises neither to the coordinate of `x` nor to
  that of `y` when `ε ≤ t ≤ 1 - ε`;
* every interior time `t` has arbitrarily small neighbourhoods `O` cut out by a coordinate: an open
  point `q` of a factor with `γ t` equal to `q` there, and `γ s` not equal to `q` there for `s`
  outside `O`;
* in the coordinates of `S`, `γ` stays at `x` until time `1 / 3` and at `y` from time `2 / 3`. -/
theorem exists_path_pi_gadgets [Countable ι] [∀ i, PathConnectedSpace (Z i)] (P R S : Set ι)
    (hPR : Disjoint P R) (hPS : Disjoint P S) (hRS : Disjoint R S) (hP : P.Infinite)
    (hR : R.Infinite) (hPtop : ∀ i ∈ P, ∃ c : Z i, ∀ z, c ⤳ z)
    (hPcl : ∀ i ∈ P, ∀ a b : Z i, ∃ d, d ≠ a ∧ d ≠ b ∧ ∀ z, d ⤳ z → z = d)
    (hRbot : ∀ i ∈ R, ∃ e : Z i, ∀ z, z ⤳ e)
    (hRop : ∀ i ∈ R, ∀ a b : Z i, ∃ q, q ≠ a ∧ q ≠ b ∧ IsOpen ({q} : Set (Z i)))
    (x y : ∀ i, Z i) :
    ∃ γ : Path x y,
      (∀ ε : ℝ, 0 < ε → ∃ i, ∀ t : I, ε ≤ (t : ℝ) → (t : ℝ) ≤ 1 - ε →
        ¬γ t i ⤳ x i ∧ ¬γ t i ⤳ y i) ∧
      (∀ t : I, 0 < (t : ℝ) → (t : ℝ) < 1 → ∀ O ∈ 𝓝 t, ∃ i, ∃ q : Z i,
        IsOpen ({q} : Set (Z i)) ∧ γ t i = q ∧ ∀ s, γ s i = q → s ∈ O) ∧
      (∀ i ∈ S, ∀ t : I, (t : ℝ) ≤ 1 / 3 → γ t i = x i) ∧
      (∀ i ∈ S, ∀ t : I, 2 / 3 ≤ (t : ℝ) → γ t i = y i) := by
  classical
  choose c hc using hPtop
  choose d hdx hdy hdcl using fun i (hi : i ∈ P) ↦ hPcl i hi (x i) (y i)
  choose e he using hRbot
  choose q hqx hqy hqo using fun i (hi : i ∈ R) ↦ hRop i hi (x i) (y i)
  have hqe : ∀ i (hi : i ∈ R), q i hi ≠ e i hi := fun i hi h ↦ by
    have := (he i hi (x i)).mem_open (hqo i hi) (h ▸ mem_singleton _)
    exact hqx i hi (mem_singleton_iff.1 this).symm
  obtain ⟨ν, hν⟩ := Countable.exists_injective_nat ι
  let Ival := {p : ℚ × ℚ // 0 < p.1 ∧ p.1 < p.2 ∧ p.2 < 1}
  have : Nonempty Ival := ⟨⟨(1 / 3, 2 / 3), by norm_num⟩⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat Ival
  have : Infinite R := hR.to_subtype
  let eR : R ≃ ℕ := (nonempty_denumerable R).some.eqv
  let J : ∀ i, i ∈ R → Ival := fun i hi ↦ f (eR ⟨i, hi⟩)
  have hJ : ∀ v : Ival, ∃ i, ∃ hi : i ∈ R, J i hi = v := fun v ↦ by
    obtain ⟨n, hn⟩ := hf v
    exact ⟨(eR.symm n).val, (eR.symm n).property, by simp [J, hn]⟩
  let δ : ι → ℝ := fun i ↦ 1 / ((ν i : ℝ) + 3)
  have hδ0 : ∀ i, 0 < δ i := fun i ↦ by positivity
  have hδ3 : ∀ i, δ i ≤ 1 / 3 := fun i ↦ by
    simp only [δ]
    gcongr
    linarith [(Nat.cast_nonneg (ν i) : (0 : ℝ) ≤ ν i)]
  let p : ∀ i, Path (x i) (y i) := fun i ↦ (PathConnectedSpace.joined (x i) (y i)).somePath
  let g : ∀ i, I → Z i := fun i t ↦
    if hi : i ∈ P then upDownFun (x i) (c i hi) (d i hi) (y i) (δ i) (1 - δ i) t
    else if hi' : i ∈ R then
      downUpFun (x i) (e i hi') (q i hi') (y i) ((J i hi').val.1 : ℝ) ((J i hi').val.2 : ℝ) t
    else if i ∈ S then (p i).extend (3 * t - 1) else p i t
  have hg : ∀ i, Continuous (g i) := fun i ↦ by
    by_cases hi : i ∈ P
    · simp only [g, dite_eq_left hi]
      exact continuous_upDownFun (hc i hi _) (hc i hi _) (hc i hi _) (hδ0 i)
        (by linarith [hδ3 i]) (by linarith [hδ0 i])
    by_cases hi' : i ∈ R
    · simp only [g, dite_eq_right hi, dite_eq_left hi']
      exact continuous_downUpFun (he i hi' _) (he i hi' _) (he i hi' _)
        (by exact_mod_cast (J i hi').property.2.1)
    by_cases hS : i ∈ S
    · simp only [g, dite_eq_right hi, dite_eq_right hi', ite_eq_left hS]
      exact (p i).continuous_extend.comp (by fun_prop)
    · simp only [g, dite_eq_right hi, dite_eq_right hi', ite_eq_right hS]
      exact (p i).continuous
  have hJ0 : ∀ i (hi : i ∈ R), (0 : ℝ) < (J i hi).val.1 := fun i hi ↦ by
    exact_mod_cast (J i hi).property.1
  have hJ1 : ∀ i (hi : i ∈ R), ((J i hi).val.2 : ℝ) < 1 := fun i hi ↦ by
    exact_mod_cast (J i hi).property.2.2
  have hJ12 : ∀ i (hi : i ∈ R), ((J i hi).val.1 : ℝ) < (J i hi).val.2 := fun i hi ↦ by
    exact_mod_cast (J i hi).property.2.1
  have h0 : ∀ i, g i 0 = x i := fun i ↦ by
    by_cases hi : i ∈ P
    · simp only [upDownFun, coe_lt_one, hi, ↓reduceDIte, Icc.coe_zero, Std.le_refl, ↓reduceIte, g]
    by_cases hi' : i ∈ R
    · simp only [downUpFun, hi, ↓reduceDIte, hi', Icc.coe_zero, hJ0 i hi', ↓reduceIte, g]
    by_cases hS : i ∈ S
    · simp only [g, hi, hi', hS, dite_eq_right, not_false_eq_true, ite_true]
      exact (p i).extend_of_le_zero (by simp)
    · simp only [hi, ↓reduceDIte, hi', hS, ↓reduceIte, Path.source, g]
  have h1 : ∀ i, g i 1 = y i := fun i ↦ by
    by_cases hi : i ∈ P
    · have := hδ0 i
      have := hδ3 i
      simp only [g, dite_eq_left hi, upDownFun, Set.Icc.coe_one]
      split_ifs <;> first | rfl | (exfalso; linarith)
    by_cases hi' : i ∈ R
    · have := hJ1 i hi'
      have := hJ12 i hi'
      simp only [g, dite_eq_right hi, dite_eq_left hi', downUpFun, Set.Icc.coe_one]
      split_ifs <;> first | rfl | (exfalso; linarith)
    by_cases hS : i ∈ S
    · simp only [g, hi, hi', hS, dite_eq_right, not_false_eq_true, ite_true]
      exact (p i).extend_of_one_le (by simp only [Icc.coe_one, mul_one]; norm_num)
    · simp only [hi, ↓reduceDIte, hi', hS, ↓reduceIte, Path.target, g]
  refine ⟨⟨⟨fun t i ↦ g i t, continuous_pi hg⟩, funext h0, funext h1⟩, ?_, ?_, ?_, ?_⟩
  · -- the ends
    intro ε hε
    obtain ⟨i, ⟨hiP, hiN⟩⟩ := (hP.sdiff ((Set.finite_Iio ⌈1 / ε⌉₊).preimage hν.injOn)).nonempty
    simp only [mem_preimage, mem_Iio, not_lt] at hiN
    have hδε : δ i < ε := by
      have h1ε : 1 / ε ≤ ν i := (Nat.le_ceil _).trans (by exact_mod_cast hiN)
      simp only [δ]
      rw [div_lt_iff₀ (by positivity)]
      rw [div_le_iff₀ hε] at h1ε
      nlinarith
    refine ⟨i, fun t ht1 ht2 ↦ ?_⟩
    have hgt : g i t = d i hiP := by
      simp only [g, dite_eq_left hiP, upDownFun]
      split_ifs <;> first | rfl | (exfalso; linarith)
    change ¬g i t ⤳ x i ∧ ¬g i t ⤳ y i
    rw [hgt]
    exact ⟨fun h ↦ hdx i hiP (hdcl i hiP _ h).symm, fun h ↦ hdy i hiP (hdcl i hiP _ h).symm⟩
  · -- the interior
    intro t ht0 ht1 O hO
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hO
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (max_lt ht0 (sub_lt_self (t : ℝ) hε))
    obtain ⟨s, hs1, hs2⟩ := exists_rat_btwn (lt_min ht1 (lt_add_of_pos_right (t : ℝ) hε))
    have hr0 : (0 : ℝ) < r := (le_max_left _ _).trans_lt hr1
    have hrε : (t : ℝ) - ε < r := (le_max_right _ _).trans_lt hr1
    have hs1' : (s : ℝ) < 1 := hs2.trans_le (min_le_left _ _)
    have hsε : (s : ℝ) < t + ε := hs2.trans_le (min_le_right _ _)
    obtain ⟨i, hiR, hJi⟩ := hJ ⟨(r, s), by exact_mod_cast hr0, by exact_mod_cast hr2.trans hs1,
      by exact_mod_cast hs1'⟩
    have hiP : i ∉ P := fun h ↦ hPR.ne_of_mem h hiR rfl
    have hval : ∀ u : I, g i u =
        downUpFun (x i) (e i hiR) (q i hiR) (y i) (r : ℝ) (s : ℝ) u := fun u ↦ by
      simp only [g, dite_eq_right hiP, dite_eq_left hiR, hJi]
    refine ⟨i, q i hiR, hqo i hiR, ?_, fun u hu ↦ hball ?_⟩
    · change g i t = q i hiR
      rw [hval]
      simp only [downUpFun]
      rw [ite_eq_right (by linarith), ite_eq_right (by linarith), ite_eq_left hs1]
    · change g i u = q i hiR at hu
      rw [hval] at hu
      simp only [downUpFun] at hu
      split_ifs at hu with g1 g2 g3
      · exact absurd hu.symm (hqx i hiR)
      · exact absurd hu.symm (hqe i hiR)
      · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_lt_iff]
        constructor <;> linarith
      · exact absurd hu.symm (hqe i hiR)
      · exact absurd hu.symm (hqy i hiR)
  · intro i hi t ht
    have hiP : i ∉ P := fun h ↦ hPS.ne_of_mem h hi rfl
    have hiR : i ∉ R := fun h ↦ hRS.ne_of_mem h hi rfl
    change g i t = x i
    simp only [g, dite_eq_right hiP, dite_eq_right hiR, ite_eq_left hi]
    exact (p i).extend_of_le_zero (by linarith)
  · intro i hi t ht
    have hiP : i ∉ P := fun h ↦ hPS.ne_of_mem h hi rfl
    have hiR : i ∉ R := fun h ↦ hRS.ne_of_mem h hi rfl
    change g i t = y i
    simp only [g, dite_eq_right hiP, dite_eq_right hiR, ite_eq_left hi]
    exact (p i).extend_of_one_le (by linarith)

/-- Under the hypotheses of `exists_path_pi_gadgets`, any two distinct points of the product are
joined by an injective path. -/
theorem exists_injective_path_pi [Countable ι] [∀ i, PathConnectedSpace (Z i)] (P R : Set ι)
    (hPR : Disjoint P R) (hP : P.Infinite) (hR : R.Infinite)
    (hPtop : ∀ i ∈ P, ∃ c : Z i, ∀ z, c ⤳ z)
    (hPcl : ∀ i ∈ P, ∀ a b : Z i, ∃ d, d ≠ a ∧ d ≠ b ∧ ∀ z, d ⤳ z → z = d)
    (hRbot : ∀ i ∈ R, ∃ e : Z i, ∀ z, z ⤳ e)
    (hRop : ∀ i ∈ R, ∀ a b : Z i, ∃ q, q ≠ a ∧ q ≠ b ∧ IsOpen ({q} : Set (Z i)))
    {x y : ∀ i, Z i} (hxy : x ≠ y) : ∃ γ : Path x y, Injective γ := by
  obtain ⟨γ, hend, hint, -, -⟩ := exists_path_pi_gadgets P R ∅ hPR (disjoint_empty P)
    (disjoint_empty R) hP hR hPtop hPcl hRbot hRop x y
  have key : ∀ s t : I, s < t → γ s ≠ γ t := by
    intro s t hst heq
    have hst' : (s : ℝ) < t := hst
    by_cases hs0 : (s : ℝ) ≤ 0
    · have hs : s = 0 := Subtype.ext (le_antisymm hs0 s.property.1)
      subst hs
      rw [γ.source] at heq
      by_cases ht1 : 1 ≤ (t : ℝ)
      · have ht : t = 1 := Subtype.ext (le_antisymm t.property.2 ht1)
        subst ht
        exact hxy (heq.trans γ.target)
      · push Not at ht1
        obtain ⟨i, hi⟩ := hend (min t (1 - t)) (lt_min hst' (by linarith))
        exact (hi t (min_le_left _ _) (by linarith [min_le_right (t : ℝ) (1 - t)])).1
          (heq ▸ specializes_rfl)
    · push Not at hs0
      have hs1 : (s : ℝ) < 1 := hst'.trans_le t.property.2
      obtain ⟨i, q, -, hq, hall⟩ := hint s hs0 hs1 {u | u ≠ t}
        (isOpen_ne.mem_nhds (ne_of_lt hst))
      exact hall t (heq ▸ hq) rfl
  refine ⟨γ, fun s t h ↦ ?_⟩
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact key s t hlt h
  · exact key t s hlt h.symm

/-- Under the hypotheses of `exists_path_pi_gadgets`, for Alexandrov-discrete factors, two points
neither of which specialises to the other are joined by an embedded path. -/
theorem exists_isEmbedding_path_pi [Countable ι] [∀ i, PathConnectedSpace (Z i)]
    [∀ i, AlexandrovDiscrete (Z i)] (P R : Set ι)
    (hPR : Disjoint P R) (hP : P.Infinite) (hR : R.Infinite)
    (hPtop : ∀ i ∈ P, ∃ c : Z i, ∀ z, c ⤳ z)
    (hPcl : ∀ i ∈ P, ∀ a b : Z i, ∃ d, d ≠ a ∧ d ≠ b ∧ ∀ z, d ⤳ z → z = d)
    (hRbot : ∀ i ∈ R, ∃ e : Z i, ∀ z, z ⤳ e)
    (hRop : ∀ i ∈ R, ∀ a b : Z i, ∃ q, q ≠ a ∧ q ≠ b ∧ IsOpen ({q} : Set (Z i)))
    {x y : ∀ i, Z i} (hxy : ¬x ⤳ y) (hyx : ¬y ⤳ x) : ∃ γ : Path x y, IsEmbedding γ := by
  obtain ⟨j, hj⟩ : ∃ j, ¬x j ⤳ y j := by
    by_contra! h
    exact hxy (specializes_pi.2 h)
  obtain ⟨k, hk⟩ : ∃ k, ¬y k ⤳ x k := by
    by_contra! h
    exact hyx (specializes_pi.2 h)
  let S : Set ι := {j, k}
  have hSf : S.Finite := toFinite S
  obtain ⟨γ, hend, hint, hS0, hS1⟩ := exists_path_pi_gadgets (P \ S) (R \ S) S
    (hPR.mono sdiff_subset sdiff_subset) disjoint_sdiff_left disjoint_sdiff_left
    (hP.sdiff hSf) (hR.sdiff hSf) (fun i hi ↦ hPtop i hi.1) (fun i hi ↦ hPcl i hi.1)
    (fun i hi ↦ hRbot i hi.1) (fun i hi ↦ hRop i hi.1) x y
  refine ⟨γ, IsInducing.isEmbedding (isInducing_iff_nhds.2 fun t ↦ ?_)⟩
  refine le_antisymm (γ.continuous.tendsto t).le_comap fun O hO ↦ Filter.mem_comap.2 ?_
  by_cases ht0 : (t : ℝ) ≤ 0
  · have ht : t = 0 := Subtype.ext (le_antisymm ht0 t.property.1)
    subst ht
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hO
    obtain ⟨i, hi⟩ := hend (min ε (1 / 3)) (lt_min hε (by norm_num))
    refine ⟨eval i ⁻¹' nhdsKer {x i} ∩ eval k ⁻¹' nhdsKer {x k},
      ((isOpen_nhdsKer.preimage (continuous_apply i)).inter
        (isOpen_nhdsKer.preimage (continuous_apply k))).mem_nhds ?_, fun s hs ↦ hball ?_⟩
    · rw [γ.source]
      exact ⟨subset_nhdsKer (mem_singleton _), subset_nhdsKer (mem_singleton _)⟩
    · obtain ⟨hs1, hs2⟩ := hs
      have hs1' : γ s i ⤳ x i := mem_nhdsKer_singleton.1 hs1
      have hs2' : γ s k ⤳ x k := mem_nhdsKer_singleton.1 hs2
      have hlt : (s : ℝ) < 2 / 3 := by
        by_contra! h
        rw [hS1 k (by simp only [mem_insert_iff, mem_singleton_iff, or_true, S]) s h] at hs2'
        exact hk hs2'
      have hsε : (s : ℝ) < min ε (1 / 3) := by
        by_contra! h
        exact (hi s h (by linarith [min_le_right ε (1 / 3)])).1 hs1'
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
        abs_of_nonneg s.property.1]
      exact hsε.trans_le (min_le_left _ _)
  by_cases ht1 : 1 ≤ (t : ℝ)
  · have ht : t = 1 := Subtype.ext (le_antisymm t.property.2 ht1)
    subst ht
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hO
    obtain ⟨i, hi⟩ := hend (min ε (1 / 3)) (lt_min hε (by norm_num))
    refine ⟨eval i ⁻¹' nhdsKer {y i} ∩ eval j ⁻¹' nhdsKer {y j},
      ((isOpen_nhdsKer.preimage (continuous_apply i)).inter
        (isOpen_nhdsKer.preimage (continuous_apply j))).mem_nhds ?_, fun s hs ↦ hball ?_⟩
    · rw [γ.target]
      exact ⟨subset_nhdsKer (mem_singleton _), subset_nhdsKer (mem_singleton _)⟩
    · obtain ⟨hs1, hs2⟩ := hs
      have hs1' : γ s i ⤳ y i := mem_nhdsKer_singleton.1 hs1
      have hs2' : γ s j ⤳ y j := mem_nhdsKer_singleton.1 hs2
      have hgt : 1 / 3 < (s : ℝ) := by
        by_contra! h
        rw [hS0 j (by simp only [mem_insert_iff, mem_singleton_iff, true_or, S]) s h] at hs2'
        exact hj hs2'
      have hsε : 1 - min ε (1 / 3) < (s : ℝ) := by
        by_contra! h
        exact (hi s (by linarith [min_le_right ε (1 / 3)]) h).2 hs1'
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_one, abs_sub_lt_iff]
      constructor <;> linarith [min_le_left ε (1 / 3), s.property.2]
  push Not at ht0 ht1
  obtain ⟨i, q, hq, hγt, hall⟩ := hint t ht0 ht1 O hO
  exact ⟨eval i ⁻¹' {q}, (hq.preimage (continuous_apply i)).mem_nhds hγt, fun s hs ↦ hall s hs⟩

end Arc

/-! ### The pseudocircle -/

/-- Every neighbourhood of `a₀` in the pseudocircle is dense. -/
theorem pseudocircle_dense_of_mem_nhds {s : Set Pseudocircle} (hs : s ∈ 𝓝 Pseudocircle.a₀) :
    Dense s := by
  rw [Topology.IsUpperSet.nhds_eq_principal_Ici, mem_principal] at hs
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun y ↦ ?_)
  rw [Topology.IsUpperSet.closure_eq_lowerClosure]
  cases y
  · exact mem_lowerClosure.2 ⟨.b₀, hs (show Pseudocircle.a₀ ≤ .b₀ by decide), by decide⟩
  · exact mem_lowerClosure.2 ⟨.b₀, hs (show Pseudocircle.a₀ ≤ .b₀ by decide), by decide⟩
  · exact mem_lowerClosure.2 ⟨.b₀, hs (show Pseudocircle.a₀ ≤ .b₀ by decide), le_rfl⟩
  · exact mem_lowerClosure.2 ⟨.b₁, hs (show Pseudocircle.a₀ ≤ .b₁ by decide), le_rfl⟩

/-- A product of nonempty spaces with a factor homeomorphic to the pseudocircle is not
semiregular. -/
theorem not_semiregularSpace_pi_of_homeomorph {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, Nonempty (Z i)] (j : ι) (e : Pseudocircle ≃ₜ Z j) :
    ¬SemiregularSpace (∀ i, Z i) := by
  refine not_semiregularSpace_pi j (a := e .a₀) (fun s hs ↦ ?_)
    (U := e.symm ⁻¹' Ici .a₀) (e.symm.continuous.continuousAt.preimage_mem_nhds ?_) fun h ↦ ?_
  · have hd := pseudocircle_dense_of_mem_nhds (e.continuous.continuousAt.preimage_mem_nhds hs)
    simpa [image_preimage_eq s e.surjective] using
      e.surjective.denseRange.dense_image e.continuous hd
  · rw [e.symm_apply_apply]
    exact (Pseudocircle.isOpen_iff.2 (IsUpperSet.Ici _)).mem_nhds self_mem_Ici
  · have : e .a₁ ∈ e.symm ⁻¹' Ici Pseudocircle.a₀ := h ▸ mem_univ (e .a₁)
    rw [mem_preimage, e.symm_apply_apply] at this
    exact absurd this (by decide)

/-! ### Factors that are not T₁ -/

/-- The chains with at least two points are not T₁. -/
theorem not_t1Space_chain_succ (n : ℕ) : ¬T1Space (Chain (n + 1)) := fun h ↦ by
  have hne : (show Chain (n + 1) from Fin.last (n + 1)) ≠ ⊥ := by
    change Fin.last (n + 1) ≠ 0
    exact Fin.last_pos.ne'
  exact hne (specializes_bot_chain _).eq

/-- A space homeomorphic to a space that is not T₁ is not T₁. -/
theorem not_t1Space_of_homeomorph {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    (e : A ≃ₜ B) (h : ¬T1Space A) : ¬T1Space B := fun _ ↦ h e.isEmbedding.t1Space

end BabelCube

/-! ### The Babel cube -/

namespace BabelCube

/-- Infinitely many factors of the Babel cube are not T₁: the chains. -/
theorem infinite_not_t1Space : {i : Index | ¬T1Space (Factor i)}.Infinite :=
  infinite_of_card (Y := fun n ↦ Chain (n + 1)) (fun m n hmn ↦ by
    have h : Nat.card (Chain (m + 1)) = Nat.card (Chain (n + 1)) := hmn
    rw [card_chain, card_chain] at h
    omega) fun n _ ⟨e⟩ ↦ not_t1Space_of_homeomorph e (not_t1Space_chain_succ n)

/-- The Babel cube is not extremally disconnected: the pseudocircle is a factor. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  refine not_extremallyDisconnected_pi (Z := Factor) j fun h ↦ ?_
  exact not_extremallyDisconnected_pseudocircle
    ((Homeomorph.extremallyDisconnected_iff e).2 h)

/-- The Babel cube is not semiregular: the pseudocircle is a factor. -/
theorem not_semiregularSpace : ¬SemiregularSpace BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  exact not_semiregularSpace_pi_of_homeomorph (Z := Factor) j e

/-- The Babel cube is uncountable. -/
theorem not_countable : ¬Countable BabelCube := fun h ↦ by
  have := Cardinal.mk_le_aleph0_iff.2 h
  rw [mk_eq_continuum] at this
  exact absurd this (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The Babel cube has no countable dispersion set: a factor is the Sierpiński space. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Chain 1)
  exact not_hasCountableDispersionSet_pi (Z := Factor) j
    (a := e (show Chain 1 from (1 : Fin 2))) (b := e ⊥)
    (fun h ↦ absurd (e.injective h) (by change (1 : Fin 2) ≠ 0; decide))
    ((specializes_bot_chain _).map e.continuous) not_countable

/-- The Babel cube is a Baire space. -/
theorem baireSpace : BaireSpace BabelCube := baireSpace_pi_of_finite (Z := Factor)

/-- The Babel cube is of the second category in itself. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set BabelCube) := not_isMeagre_univ_pi (Z := Factor)

/-- The Babel cube is coherent. -/
theorem coherentSpace : CoherentSpace BabelCube := coherentSpace_pi_of_finite (Z := Factor)

/-- The Babel cube is sober: a product of finite T₀ spaces. -/
theorem soberSpace : SoberSpace BabelCube := soberSpace_pi_of_finite (Z := Factor)

/-- The Babel cube is quasi-sober. -/
theorem quasiSober : QuasiSober BabelCube := soberSpace.toQuasiSober

/-- The Babel cube is spectral: a product of finite T₀ spaces. -/
theorem spectralSpace : SpectralSpace BabelCube := spectralSpace_pi_of_finite (Z := Factor)

/-- **The T_D points of the Babel cube**: `{x}` is locally closed exactly when all but finitely
many coordinates of `x` are closed points of their factors. -/
theorem isLocallyClosed_singleton_iff (x : BabelCube) :
    IsLocallyClosed ({x} : Set BabelCube) ↔ {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Finite :=
  isLocallyClosed_singleton_pi_iff (Z := Factor) x

/-- The Babel cube is not T_D. -/
theorem not_tdSpace : ¬TDSpace BabelCube := not_tdSpace_pi (Z := Factor) infinite_not_t1Space

/-- The Babel cube is not homogeneous: no self-homeomorphism maps a T_D point to a point that is
not T_D. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace BabelCube :=
  not_homogeneousSpace_pi (Z := Factor) infinite_not_t1Space

/-- The Babel cube is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace BabelCube :=
  not_countableDenseHomogeneousSpace_pi (Z := Factor) infinite_not_t1Space

/-- The Babel cube is not a door space. -/
theorem not_doorSpace : ¬DoorSpace BabelCube := not_doorSpace_pi (Z := Factor) infinite_not_t1Space

/-- The Babel cube is not scattered: no point is isolated. -/
theorem not_scatteredSpace : ¬ScatteredSpace BabelCube :=
  not_scatteredSpace_pi (Z := Factor) (infinite_not_t1Space.mono fun _ hi ↦ by
    by_contra h
    exact hi (by
      have : Subsingleton (Factor _) := not_nontrivial_iff_subsingleton.1 h
      infer_instance))

/-- The Babel cube is not biconnected: it is not connected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace BabelCube := fun h ↦
  not_preconnectedSpace h.toPreconnectedSpace

/-- The Babel cube does not have the fixed-point property: the swap of the pseudocircle factor
has no fixed point. -/
theorem not_fixedPointProperty : ¬FixedPointProperty BabelCube := by
  classical
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  obtain ⟨τ, hτ⟩ := exists_homeomorph_ne_of_pseudocircle e
  exact not_fixedPointProperty_pi (Z := Factor) j τ hτ

/-- The Babel cube is not rigid. -/
theorem not_rigidSpace : ¬RigidSpace BabelCube := by
  classical
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  obtain ⟨τ, hτ⟩ := exists_homeomorph_ne_of_pseudocircle e
  exact not_rigidSpace_pi (Z := Factor) j τ hτ

end BabelCube

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- Connected T₀ spaces of pairwise different cardinalities, one for each `n`, are homeomorphic to
infinitely many factors of the connected Babel cube. -/
theorem infinite_of_card {Y : ℕ → Type} [∀ n, TopologicalSpace (Y n)] [∀ n, T0Space (Y n)]
    [∀ n, Finite (Y n)] [∀ n, ConnectedSpace (Y n)] (hY : Injective fun n ↦ Nat.card (Y n)) :
    {i : ConnectedIndex | ∃ n, Nonempty (Y n ≃ₜ Factor i.val)}.Infinite := by
  have hinf := BabelCube.infinite_of_card hY
    (p := fun i ↦ ∃ _ : ConnectedSpace (Factor i), ∃ n, Nonempty (Y n ≃ₜ Factor i))
    fun n i ⟨e⟩ ↦ ⟨connectedSpace_of_homeomorph e, n, ⟨e⟩⟩
  intro hfin
  refine hinf ((hfin.image Subtype.val).subset ?_)
  rintro i ⟨hc, h⟩
  exact ⟨⟨i, hc⟩, h, rfl⟩

/-- Infinitely many factors of the connected Babel cube are not T₁: the chains. -/
theorem infinite_not_t1Space : {i : ConnectedIndex | ¬T1Space (Factor i.val)}.Infinite :=
  (infinite_of_card (Y := fun n ↦ Chain (n + 1)) fun m n hmn ↦ by
    have h : Nat.card (Chain (m + 1)) = Nat.card (Chain (n + 1)) := hmn
    rw [card_chain, card_chain] at h
    omega).mono fun _ hi ↦ by
      obtain ⟨n, ⟨e⟩⟩ := hi
      exact not_t1Space_of_homeomorph e (not_t1Space_chain_succ n)

/-- The connected Babel cube is not extremally disconnected: the pseudocircle is a factor. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected ConnectedBabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  refine not_extremallyDisconnected_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩ fun h ↦ ?_
  exact not_extremallyDisconnected_pseudocircle
    ((Homeomorph.extremallyDisconnected_iff e).2 h)

/-- The connected Babel cube is not semiregular: the pseudocircle is a factor. -/
theorem not_semiregularSpace : ¬SemiregularSpace ConnectedBabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  exact not_semiregularSpace_pi_of_homeomorph (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩ e

/-- The connected Babel cube is uncountable. -/
theorem not_countable : ¬Countable ConnectedBabelCube := fun h ↦ by
  have := Cardinal.mk_le_aleph0_iff.2 h
  rw [mk_eq_continuum] at this
  exact absurd this (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The connected Babel cube has no countable dispersion set: a factor is the Sierpiński
space. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet ConnectedBabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Chain 1)
  exact not_hasCountableDispersionSet_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩
    (a := e (show Chain 1 from (1 : Fin 2))) (b := e ⊥)
    (fun h ↦ absurd (e.injective h) (by change (1 : Fin 2) ≠ 0; decide))
    ((specializes_bot_chain _).map e.continuous) not_countable

/-- The connected Babel cube is a Baire space. -/
theorem baireSpace : BaireSpace ConnectedBabelCube :=
  baireSpace_pi_of_finite (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- The connected Babel cube is of the second category in itself. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set ConnectedBabelCube) :=
  not_isMeagre_univ_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- The connected Babel cube is coherent. -/
theorem coherentSpace : CoherentSpace ConnectedBabelCube :=
  coherentSpace_pi_of_finite (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- The connected Babel cube is sober: a product of finite T₀ spaces. -/
theorem soberSpace : SoberSpace ConnectedBabelCube :=
  soberSpace_pi_of_finite (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- The connected Babel cube is quasi-sober. -/
theorem quasiSober : QuasiSober ConnectedBabelCube := soberSpace.toQuasiSober

/-- The connected Babel cube is spectral: a product of finite T₀ spaces. -/
theorem spectralSpace : SpectralSpace ConnectedBabelCube :=
  spectralSpace_pi_of_finite (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- **The T_D points of the connected Babel cube**: `{x}` is locally closed exactly when all but
finitely many coordinates of `x` are closed points of their factors. -/
theorem isLocallyClosed_singleton_iff (x : ConnectedBabelCube) :
    IsLocallyClosed ({x} : Set ConnectedBabelCube) ↔ {i | ∃ d, x i ⤳ d ∧ d ≠ x i}.Finite :=
  isLocallyClosed_singleton_pi_iff (Z := fun i : ConnectedIndex ↦ Factor i.val) x

/-- The connected Babel cube is not T_D. -/
theorem not_tdSpace : ¬TDSpace ConnectedBabelCube :=
  not_tdSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) infinite_not_t1Space

/-- The connected Babel cube is not homogeneous: no self-homeomorphism maps a T_D point to a
point that is not T_D. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace ConnectedBabelCube :=
  not_homogeneousSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) infinite_not_t1Space

/-- The connected Babel cube is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace ConnectedBabelCube :=
  not_countableDenseHomogeneousSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    infinite_not_t1Space

/-- The connected Babel cube is not a door space. -/
theorem not_doorSpace : ¬DoorSpace ConnectedBabelCube :=
  not_doorSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) infinite_not_t1Space

/-- The connected Babel cube is not scattered: no point is isolated. -/
theorem not_scatteredSpace : ¬ScatteredSpace ConnectedBabelCube :=
  not_scatteredSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    (infinite_not_t1Space.mono fun _ hi ↦ by
      by_contra h
      exact hi (by
        have : Subsingleton (Factor _) := not_nontrivial_iff_subsingleton.1 h
        infer_instance))

/-- The connected Babel cube is not biconnected: changing a Sierpiński coordinate and, separately,
a coordinate in a chain of three points gives two disjoint specialisation pairs. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace ConnectedBabelCube := by
  classical
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Chain 1)
  obtain ⟨k, ⟨e'⟩⟩ := exists_homeomorph (Chain 2)
  have hjk : j ≠ k := by
    rintro rfl
    have := (Nat.card_congr e.toEquiv).trans (Nat.card_congr e'.toEquiv).symm
    rw [card_chain, card_chain] at this
    omega
  exact not_biconnectedSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) hjk
    ((specializes_bot_chain (show Chain 1 from (1 : Fin 2))).map e.continuous)
    (fun h ↦ absurd (e.injective h) (by change (1 : Fin 2) ≠ 0; decide))
    (C := e' ⊥) (D := e' (show Chain 2 from (1 : Fin 3)))
    (fun h ↦ absurd (e'.injective h) (by change (0 : Fin 3) ≠ 1; decide))

/-- The connected Babel cube does not have the fixed-point property: the swap of the
pseudocircle factor has no fixed point. -/
theorem not_fixedPointProperty : ¬FixedPointProperty ConnectedBabelCube := by
  classical
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  obtain ⟨τ, hτ⟩ := exists_homeomorph_ne_of_pseudocircle e
  exact not_fixedPointProperty_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩ τ hτ

/-- The connected Babel cube is not rigid. -/
theorem not_rigidSpace : ¬RigidSpace ConnectedBabelCube := by
  classical
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  obtain ⟨τ, hτ⟩ := exists_homeomorph_ne_of_pseudocircle e
  exact not_rigidSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩ τ hτ

/-! ### Arcs in the connected Babel cube -/

/-- The factors homeomorphic to a dual fan `Lam (2 n + 4)`. -/
def lamIndices : Set ConnectedIndex :=
  {i | ∃ n, Nonempty (Lam (2 * n + 4) ≃ₜ Factor i.val)}

/-- The factors homeomorphic to a fan `Fan (2 n + 3)`. -/
def fanIndices : Set ConnectedIndex :=
  {i | ∃ n, Nonempty (Fan (2 * n + 3) ≃ₜ Factor i.val)}

/-- No factor is both a dual fan `Lam (2 m + 4)` and a fan `Fan (2 n + 3)`: their cardinalities
have different parities. -/
theorem disjoint_lamIndices_fanIndices : Disjoint lamIndices fanIndices := by
  refine Set.disjoint_left.2 fun i ⟨m, ⟨e⟩⟩ ⟨n, ⟨e'⟩⟩ ↦ ?_
  have := (Nat.card_congr e.toEquiv).trans (Nat.card_congr e'.toEquiv).symm
  rw [Lam.card, Fan.card] at this
  omega

/-- Infinitely many factors are dual fans. -/
theorem infinite_lamIndices : lamIndices.Infinite :=
  infinite_of_card (Y := fun n ↦ Lam (2 * n + 4)) fun m n h ↦ by
    have h' : Nat.card (Lam (2 * m + 4)) = Nat.card (Lam (2 * n + 4)) := h
    rw [Lam.card, Lam.card] at h'
    omega

/-- Infinitely many factors are fans. -/
theorem infinite_fanIndices : fanIndices.Infinite :=
  infinite_of_card (Y := fun n ↦ Fan (2 * n + 3)) fun m n h ↦ by
    have h' : Nat.card (Fan (2 * m + 3)) = Nat.card (Fan (2 * n + 3)) := h
    rw [Fan.card, Fan.card] at h'
    omega

/-- A dual-fan factor has a point specialising to every point. -/
theorem lamIndices_top : ∀ i ∈ lamIndices, ∃ c : Factor i.val, ∀ z, c ⤳ z := by
  rintro i ⟨n, ⟨e⟩⟩
  refine ⟨e (Lam.top _), fun z ↦ ?_⟩
  simpa only [Homeomorph.apply_symm_apply] using (Lam.top_specializes (e.symm z)).map e.continuous

/-- A dual-fan factor has, outside any two given points, a closed point. -/
theorem lamIndices_closed : ∀ i ∈ lamIndices, ∀ a b : Factor i.val,
    ∃ d, d ≠ a ∧ d ≠ b ∧ ∀ z, d ⤳ z → z = d := by
  rintro i ⟨n, ⟨e⟩⟩ a b
  obtain ⟨j, hja, hjb⟩ := exists_fin_some_ne (k := 2 * n + 4) (by omega) (e.symm a) (e.symm b)
  refine ⟨e (Lam.pt j), fun h ↦ hja (by rw [← h, e.symm_apply_apply]; rfl),
    fun h ↦ hjb (by rw [← h, e.symm_apply_apply]; rfl), fun z hz ↦ ?_⟩
  have hz' : Lam.pt j ⤳ e.symm z := by
    rw [← e.isInducing.specializes_iff, e.apply_symm_apply]
    exact hz
  rw [← Lam.eq_of_pt_specializes j hz', e.apply_symm_apply]

/-- A fan factor has a point to which every point specialises. -/
theorem fanIndices_bot : ∀ i ∈ fanIndices, ∃ e : Factor i.val, ∀ z, z ⤳ e := by
  rintro i ⟨n, ⟨e⟩⟩
  refine ⟨e (Fan.bot _), fun z ↦ ?_⟩
  simpa only [Homeomorph.apply_symm_apply] using (Fan.specializes_bot (e.symm z)).map e.continuous

/-- A fan factor has, outside any two given points, an open point. -/
theorem fanIndices_open : ∀ i ∈ fanIndices, ∀ a b : Factor i.val,
    ∃ q, q ≠ a ∧ q ≠ b ∧ IsOpen ({q} : Set (Factor i.val)) := by
  rintro i ⟨n, ⟨e⟩⟩ a b
  obtain ⟨j, hja, hjb⟩ := exists_fin_some_ne (k := 2 * n + 3) (by omega) (e.symm a) (e.symm b)
  refine ⟨e (Fan.tip j), fun h ↦ hja (by rw [← h, e.symm_apply_apply]; rfl),
    fun h ↦ hjb (by rw [← h, e.symm_apply_apply]; rfl), ?_⟩
  rw [← image_singleton]
  exact e.isOpenMap _ (Fan.isOpen_singleton_tip j)

/-- Any two distinct points of the connected Babel cube are joined by an injective path. -/
theorem exists_injective_path {x y : ConnectedBabelCube} (hxy : x ≠ y) :
    ∃ γ : Path x y, Injective γ :=
  exists_injective_path_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) lamIndices fanIndices
    disjoint_lamIndices_fanIndices infinite_lamIndices infinite_fanIndices lamIndices_top
    lamIndices_closed fanIndices_bot fanIndices_open hxy

/-- The connected Babel cube is injectively path connected: distinct points are joined by injective
paths. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace ConnectedBabelCube :=
  ⟨fun _ _ ↦ exists_injective_path⟩

/-- The connected Babel cube is locally injectively path connected: it has a basis of open sets
homeomorphic to it. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    ConnectedBabelCube := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨V, hVU, hV, hxV, ⟨e⟩⟩ := exists_open_homeomorph x (hU.mem_nhds hx)
  exact ⟨V, hV, hxV, hVU, injectivelyPathConnectedSpace_of_homeomorph e.symm
      injectivelyPathConnectedSpace⟩

/-- **Embedded arcs in the connected Babel cube.** Two points are joined by an embedded arc
exactly when neither lies in the closure of the other. -/
theorem exists_isEmbedding_path_iff (x y : ConnectedBabelCube) :
    (∃ γ : Path x y, IsEmbedding γ) ↔ ¬x ⤳ y ∧ ¬y ⤳ x := by
  constructor
  · rintro ⟨γ, hγ⟩
    have h01 : ∀ {s t : I}, γ s ⤳ γ t → s = t := fun h ↦ (hγ.isInducing.specializes_iff.1 h).eq
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · exact zero_ne_one (h01 (γ.source.symm ▸ γ.target.symm ▸ h))
    · exact zero_ne_one (h01 (γ.source.symm ▸ γ.target.symm ▸ h)).symm
  · rintro ⟨hxy, hyx⟩
    exact exists_isEmbedding_path_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) lamIndices
      fanIndices disjoint_lamIndices_fanIndices infinite_lamIndices infinite_fanIndices
      lamIndices_top lamIndices_closed fanIndices_bot fanIndices_open hxy hyx

end ConnectedBabelCube

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.HewittOpenSets
section _Consolidated_002

/-!
# Disjoint open sets in Hewitt's condensed corkscrew

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.HewittCondensedCorkscrew
open DoubleJones
open TychonoffCorkscrew (gluing)
open DeletedTychonoffPlank (mkCoe)

/-- A chosen isolated point of the original corkscrew in each integer quadrant. -/
noncomputable def site (n : ℤ) := gluing.chart n (mkCoe ⊥ (0 : ℕ))

private theorem site_eq (n : ℤ) : site n = .point n (mkCoe ⊥ (0 : ℕ)) := by
  simp [site, DoubleJones.Data.chart, DoubleJones.Data.slot, TychonoffCorkscrew.gluing,
    DeletedTychonoffPlank.mkCoe]

theorem isOpen_singleton_site (n : ℤ) : IsOpen {site n} := by
  have ho : IsOpen ({mkCoe ⊥ (0 : ℕ)} : Set DeletedTychonoffPlank) := by
    simpa only [image_singleton] using DeletedTychonoffPlank.isOpenEmbedding_mkCoe_zero.isOpenMap _
      (SuccOrder.isOpen_singleton_bot (α := OmegaOne))
  rw [show {site n} = gluing.chart n '' {mkCoe ⊥ (0 : ℕ)} from by simp only [site, image_singleton]]
  exact gluing.isOpen_chart_image ho (disjoint_left.mpr fun _ h ↦ h ▸ OnePoint.coe_ne_infty 0)
    (disjoint_left.mpr fun _ h ↦ h ▸ OnePoint.coe_ne_infty ⊥) n

private noncomputable def seed (x : Space) (i : OmegaOne) : Set TychonoffCorkscrew.Space := by
  classical exact if i = x.index then {ordinary x} else ∅

private theorem seed_iff {x y : Space} : ordinary y ∈ seed x y.index ↔ y = x := by
  classical
  simp only [seed]
  split_ifs with h
  · constructor
    · intro he
      exact Space.ext h (DoubleJones.Space.point.inj he).1 (DoubleJones.Space.point.inj he).2
    · rintro rfl; rfl
  · simp only [mem_empty_iff_false, show y ≠ x from fun e ↦ h (e ▸ rfl)]

private theorem tip_not_seed (x : Space) (i : OmegaOne) (b : Bool) : tip b ∉ seed x i := by
  classical
  unfold seed
  split <;> cases b <;> simp [ordinary, tip]

private theorem isOpen_seed (x : Space) (h : IsOpen {ordinary x}) (i : OmegaOne) :
    IsOpen (seed x i) := by classical unfold seed; split <;> simp [h]

private theorem isClosed_seed (x : Space) (i : OmegaOne) : IsClosed (seed x i) := by
  classical unfold seed; split <;> simp

private structure Tails where
  region : Bool → Set TychonoffCorkscrew.Space
  open_region : ∀ b, IsOpen (region b)
  tips : ∀ b c, tip c ∈ region b ↔ c = b
  unique : ∀ {b c t}, t ∈ region b → t ∈ region c → b = c
  avoids : ∀ b, site 0 ∉ region b

private noncomputable def tails : Tails := Classical.choice (by
  classical
  obtain ⟨L, R, hl, hr, hL, hR, hd⟩ := t2_separation (show tip false ≠ tip true by intro h; cases h)
  let A (b : Bool) := (if b then R else L) \ {site 0}
  have hm (b : Bool) : tip b ∈ A b := by
    cases b
    · exact ⟨hL, by simp only [site_eq, tip, mem_singleton_iff, reduceCtorEq, not_false_eq_true]⟩
    · exact ⟨hR, by simp only [site_eq, tip, mem_singleton_iff, reduceCtorEq, not_false_eq_true]⟩
  have hu {b c : Bool} {t : TychonoffCorkscrew.Space} (hb : t ∈ A b) (hc : t ∈ A c) : b = c := by
    cases b <;> cases c <;> first | rfl | exact (disjoint_left.mp hd hb.1 hc.1).elim |
      exact (disjoint_left.mp hd hc.1 hb.1).elim
  exact ⟨⟨A, fun b ↦ by
    cases b <;> simp [A, hl.sdiff isClosed_singleton, hr.sdiff isClosed_singleton],
    fun b c ↦ ⟨fun h ↦ hu (hm c) h, fun h ↦ h ▸ hm b⟩, hu, fun _ h ↦ h.2 rfl⟩⟩)

private noncomputable def region (x : Space) := grow (seed x) (fun _ ↦ tails.region)

private theorem mem_region (x : Space) : x ∈ region x := Reached.seed x (seed_iff.mpr rfl)

private theorem open_region {x : Space} (h : IsOpen {ordinary x}) : IsOpen (region x) :=
  isOpen_grow (tip_not_seed x) (fun _ ↦ tails.tips) (isOpen_seed x h) (fun _ ↦ tails.open_region)

private theorem distinct_roots {x y : Space} (hx : ordinary x = site 0)
    (hy : ordinary y = site 0) {z : Space} (hz : z ∈ region x) (hz' : z ∈ region y) : x = y := by
  change Reached (seed x) _ z at hz
  induction hz with
  | seed z h =>
    have he := seed_iff.mp h
    subst z
    cases (show Reached (seed y) _ x from hz') with
    | seed _ h => exact seed_iff.mp h
    | child _ b _ ht => exact (tails.avoids b (hx ▸ ht)).elim
  | child z b _ ht ih =>
    cases (show Reached (seed y) _ z from hz') with
    | seed _ h =>
      have he := seed_iff.mp h
      exact (tails.avoids b ((he ▸ hy) ▸ ht)).elim
    | child _ c hc ht' =>
      obtain rfl := tails.unique ht ht'
      exact ih hc

/-- Uncountably many disjoint open regions grow from isolated ordinary seeds,
one centrally located in each original corkscrew. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  let root (i : OmegaOne) := copy i (site 0)
  have ho i : ordinary (root i) = site 0 := rfl
  let A i := region (root i)
  have hD {i j : OmegaOne} (h : i ≠ j) : Disjoint (A i) (A j) :=
    disjoint_left.mpr fun _ hi hj ↦ h (congrArg Space.index (distinct_roots (ho i) (ho j) hi hj))
  have hinj : Function.Injective A := fun i j h ↦ by
    by_contra ne
    exact disjoint_left.mp (hD ne) (mem_region (root i)) (h ▸ mem_region (root i))
  intro h
  have hc := h (range A) (forall_mem_range.mpr fun i ↦
    ⟨open_region (ho i ▸ isOpen_singleton_site 0), root i, mem_region _⟩) (by
      rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ he
      exact hD (fun h ↦ he (h ▸ rfl)))
  exact not_countable_univ (countable_of_injective_of_countable_image hinj.injOn
    (by simpa only [image_univ] using hc))

private theorem root_not_mem_other {x y : Space} (hx : ordinary x = site 0) (hne : x ≠ y) :
    x ∉ region y := by
  intro h
  cases (show Reached (seed y) _ x from h) with
  | seed _ h => exact hne (seed_iff.mp h)
  | child _ b _ ht => exact tails.avoids b (hx ▸ ht)

/-- Inside a region grown from a central seed, the complement of another
single-seed region is relatively open. The two tail pieces of each copy are
disjoint, leaving only the second seed to remove from an unselected piece. -/
private theorem open_region_sdiff (x y : Space) (hx : ordinary x = site 0) :
    IsOpen (region x \ region y) := by
  apply isOpen_iff.mpr
  intro i
  rw [preimage_sdiff, region, region, preimage_grow (tip_not_seed x) (fun _ ↦ tails.tips),
    preimage_grow (tip_not_seed y) (fun _ ↦ tails.tips)]
  apply isOpen_iff_mem_nhds.mpr
  rintro t ⟨ht, hnot⟩
  rcases ht with hs | ht
  · have hopen := isOpen_seed x (hx ▸ isOpen_singleton_site 0) i
    apply mem_of_superset (hopen.mem_nhds hs)
    intro u hu
    have he : seed x i ⊆ {ordinary x} := by classical unfold seed; split <;> simp
    have hut : u = t := (he hu).trans (he hs).symm
    exact hut ▸ ⟨Or.inl hs, hnot⟩
  · obtain ⟨b, hb, ht⟩ := mem_iUnion₂.mp ht
    have hn : anchor i b ∉ region y := fun h ↦ hnot (Or.inr (mem_iUnion₂.mpr ⟨b,h,ht⟩))
    apply mem_of_superset (((tails.open_region b).sdiff (isClosed_seed y i)).mem_nhds
      ⟨ht, fun h ↦ hnot (Or.inl h)⟩)
    intro u hu
    refine ⟨Or.inr (mem_iUnion₂.mpr ⟨b,hb,hu.1⟩), ?_⟩
    rintro (h | h)
    · exact hu.2 h
    · obtain ⟨c,hc,hu'⟩ := mem_iUnion₂.mp h
      exact hn ((tails.unique hu.1 hu') ▸ hc)

/-- The central seed has an open neighbourhood containing no connected open
neighbourhood of the seed. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space := by
  intro h
  let x := copy ⊥ (site 0)
  have hx : ordinary x = site 0 := rfl
  obtain ⟨V, hVU, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    x _ ((open_region (hx ▸ isOpen_singleton_site 0)).mem_nhds (mem_region x))
  let i := pairs.symm (x,x)
  have hp : copy i .pos ∈ V := by simpa [i,copy] using hxV
  obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp (hVo.preimage (continuous_copy i))).2.2 hp
  let n := max N 1
  let y := copy i (site n)
  have hy : y ∈ V := hN n (le_max_left ..) _
  have hne : x ≠ y := by
    intro he
    have hz := congrArg Space.level he
    change (copy ⊥ (site 0)).level = (copy i (site n)).level at hz
    rw [site_eq,site_eq] at hz
    change (0 : ℤ) = n at hz
    have := le_max_right N 1
    omega
  have hoy : IsOpen (region y) := open_region (isOpen_singleton_site n)
  have hsd := open_region_sdiff x y hx
  have hxy := root_not_mem_other hx hne
  have hcov : V ⊆ (region x \ region y) ∪ region y := by
    intro z hz
    by_cases h : z ∈ region y
    exacts [Or.inr h, Or.inl ⟨hVU hz,h⟩]
  have hsmall := hVc.isPreconnected.subset_left_of_subset_union hsd hoy disjoint_sdiff_left
    hcov ⟨x, hxV, mem_region x, hxy⟩
  exact (hsmall hy).2 (mem_region y)

end TopologyByExample.HewittCondensedCorkscrew

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.KuleszaComplete
section _Consolidated_003

/-!
# Completeness of Kulesza's uniformity

For each Cauchy filter choose basic neighbourhoods belonging to the filter, one
at every depth. Their centres eventually agree in each coordinate, since any
limit value in that coordinate can be read off from the following coordinate.
The resulting sequence of ordinals satisfies the coding conditions and is the
limit of the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Order Uniformity

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

private theorem small_subset {m : ℕ} (A : Set KuleszaSpace) (ha : A.Nonempty)
    (h : A ×ˢ A ⊆ entourage (m + 1)) : ∃ z, A ⊆ nbhd m z := by
  by_cases hex : ∃ x ∈ A, ∃ z : KuleszaSpace, x ∈ nbhd (m + 1) z ∧
      ∃ k < m, IsSuccLimit (z.val k)
  · obtain ⟨x, hx, z, hz, k, hk, hl⟩ := hex
    refine ⟨z, fun y hy ↦ ?_⟩
    obtain ⟨w, hw, hyw⟩ := h (show (x, y) ∈ A ×ˢ A from ⟨hx, hy⟩)
    by_cases ht : ∀ i < m, ¬ IsSuccLimit (w.val i)
    · exact nbhd_succ_subset_of_forall_not_isSuccLimit hz hw ht hyw
    push Not at ht
    obtain ⟨i, hi, hl'⟩ := ht
    rw [← nbhd_succ_eq_of_isSuccLimit hz hw hk hi hl hl'] at hyw
    exact nbhd_antitone z m.le_succ hyw
  obtain ⟨x, hx⟩ := ha
  refine ⟨x, fun y hy ↦ ?_⟩
  obtain ⟨w, hw, hyw⟩ := h (show (x, y) ∈ A ×ˢ A from ⟨hx, hy⟩)
  apply mem_nbhd_of_eq (mem_nbhd_self m x)
  intro i hi
  have hn : ¬ IsSuccLimit (w.val i) := fun hl ↦ hex ⟨x, hx, w, hw, i, hi, hl⟩
  exact (eq_of_mem_nbhd hyw (by omega) hn).trans (eq_of_mem_nbhd hw (by omega) hn).symm

private theorem stable (z : ℕ → KuleszaSpace)
    (meet : ∀ m n, (nbhd m (z m) ∩ nbhd n (z n)).Nonempty) (i : ℕ) :
    ∃ a, ∀ᶠ n in atTop, (z n).val i = a := by
  have same {m n j : ℕ} (hm : j < m) (hn : j < n)
      (h₁ : ¬ IsSuccLimit ((z m).val j)) (h₂ : ¬ IsSuccLimit ((z n).val j)) :
      (z m).val j = (z n).val j := by
    obtain ⟨x, hx, hy⟩ := meet m n
    exact (eq_of_mem_nbhd hx hm h₁).symm.trans (eq_of_mem_nbhd hy hn h₂)
  have lim {m n : ℕ} (hm : i + 1 < m) (hn : i + 1 < n)
      (h₁ : IsSuccLimit ((z m).val i)) (h₂ : IsSuccLimit ((z n).val i)) :
      (z m).val i = (z n).val i := by
    have he := same hm hn (not_isSuccLimit_code _ h₁) (not_isSuccLimit_code _ h₂)
    rw [((z m).property.2 i h₁).2.1, ((z n).property.2 i h₂).2.1] at he
    exact succ_injective.iterate i he
  by_cases hex : ∃ m, i + 1 < m ∧ ¬ IsSuccLimit ((z m).val i)
  · obtain ⟨m, hm, h₁⟩ := hex
    refine ⟨(z m).val i, ?_⟩
    by_cases hl : ∃ j, i + 1 < j ∧ IsSuccLimit ((z j).val i)
    · obtain ⟨j, hj, h₂⟩ := hl
      obtain ⟨x, hx, hy⟩ := meet m j
      have hle := ((hy i (by omega)).1 h₂).2
      rw [eq_of_mem_nbhd hx (by omega) h₁] at hle
      obtain ⟨k, hk⟩ := exists_lt_ladder (hle.lt_of_ne fun e ↦ h₁ (e.symm ▸ h₂))
      filter_upwards [eventually_gt_atTop (i + 1), eventually_ge_atTop k] with n hn hkn
      by_cases ht : IsSuccLimit ((z n).val i)
      · obtain ⟨y, hm', hn'⟩ := meet m n
        have ha := ((hn' i (by omega)).1 ht).1
        rw [eq_of_mem_nbhd hm' (by omega) h₁, lim hn hj ht h₂] at ha
        exact (ha.not_ge (hk.le.trans ((ladder_strictMono _).monotone hkn))).elim
      exact same (by omega) (by omega) ht h₁
    push Not at hl
    filter_upwards [eventually_gt_atTop (i + 1)] with n hn
    exact same (by omega) (by omega) (hl n hn) h₁
  push Not at hex
  refine ⟨(z (i + 2)).val i, ?_⟩
  filter_upwards [eventually_gt_atTop (i + 1)] with n hn
  exact lim hn (by omega) (hex n hn) (hex _ (by omega))

private theorem coded (z : ℕ → KuleszaSpace) (a : ℕ → OmegaOne)
    (ha : ∀ i, ∀ᶠ n in atTop, (z n).val i = a i) : a ∈ kSet := by
  constructor
  · obtain ⟨n, hn⟩ := (ha 0).exists
    rw [← hn]
    exact (z n).property.1
  intro k hk
  refine ⟨fun j hj ↦ ?_, ?_, fun i ↦ ?_⟩
  · obtain ⟨n, hn, hn'⟩ := ((ha k).and (ha j)).exists
    exact ((z n).property.2 k (hn.symm ▸ hk)).1 j (hn'.symm ▸ hj)
  · obtain ⟨n, hn, hn'⟩ := ((ha k).and (ha (k + 1))).exists
    rw [← hn, ← hn']
    exact ((z n).property.2 k (hn.symm ▸ hk)).2.1
  · obtain ⟨n, hn, hn'⟩ := ((ha k).and (ha (k + 2 + i))).exists
    rw [← hn']
    exact ((z n).property.2 k (hn.symm ▸ hk)).2.2 i

/-- The compatible countably based uniformity on Kulesza's space is complete. -/
theorem completelyMetrizable : TopologicalSpace.IsCompletelyMetrizableSpace KuleszaSpace := by
  let := uniformSpace
  have : IsCountablyGenerated (𝓤 KuleszaSpace) := hasBasis_entourage.isCountablyGenerated
  have : CompleteSpace KuleszaSpace := by
    constructor
    intro F hf
    obtain ⟨hne, h⟩ := cauchy_iff.mp hf
    have hc (m : ℕ) : ∃ z, nbhd m z ∈ F := by
      obtain ⟨A, ha, hs⟩ := h (entourage (m + 1)) (hasBasis_entourage.mem_of_mem trivial)
      obtain ⟨z, hz⟩ := small_subset A (nonempty_of_mem ha) hs
      exact ⟨z, mem_of_superset ha hz⟩
    choose z hz using hc
    choose a ha using stable z (fun i j ↦ nonempty_of_mem (inter_mem (hz i) (hz j)))
    let x : KuleszaSpace := ⟨a, coded z a ha⟩
    refine ⟨x, (nhds_hasBasis_nbhd x).ge_iff.mpr fun m _ ↦ ?_⟩
    obtain ⟨n, hn, he⟩ := ((eventually_ge_atTop m).and
      ((eventually_all_finset (Finset.range m)).mpr fun i _ ↦ ha i)).exists
    rw [← nbhd_congr (z := z n) (z' := x) fun i hi ↦ he i (Finset.mem_range.mpr hi)]
    exact mem_of_superset (hz n) (nbhd_antitone (z n) hn)
  infer_instance

end TopologyByExample.OpenProblems.Solutions.Kulesza

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.NovakNormalCH
section _Consolidated_004

/-!
# Novak's space is not normal under CH

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.NovakSpace
open NovakAccumulation

/-- Nonprincipal ultrafilters extend the cofinite filter. -/
theorem le_cofinite_of_not_principal {p : Ultrafilter ℕ} (hp : p ∉ principals) :
    (p : Filter ℕ) ≤ cofinite :=
  p.le_cofinite_or_eq_pure.resolve_right (fun ⟨n, hn⟩ ↦ hp ⟨n, hn.symm⟩)

/-- The selected closed part maps continuously into the free-ultrafilter remainder. -/
def selectedToRemainder : C(selectedPart, StoneCechRemainder.Carrier) where
  toFun x := ⟨x.val.val, le_cofinite_of_not_principal
    (disjoint_left.mp selected_disjoint_principals x.property)⟩
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _

/-- The image of the selected part in beta N is the selected set itself. -/
theorem range_selectedToRemainder_val :
    range (Subtype.val ∘ selectedToRemainder) = selected := by
  ext p
  constructor
  · rintro ⟨x, rfl⟩
    exact x.property
  · intro hp
    exact ⟨⟨⟨p, Or.inr hp⟩, hp⟩, rfl⟩

/-- The selected part is dense in the free-ultrafilter remainder. -/
theorem denseRange_selectedToRemainder : DenseRange selectedToRemainder := by
  change Dense (range (selectedToRemainder : selectedPart →
    {p : Ultrafilter ℕ | (p : Filter ℕ) ≤ cofinite}))
  apply (Subtype.dense_iff (s := {p : Ultrafilter ℕ | (p : Filter ℕ) ≤ cofinite})
    (t := range selectedToRemainder)).mpr
  intro p hp
  have hpc : p ∈ closure selected := by
    rw [closure_selected]
    rintro ⟨n, rfl⟩
    have hn := hp (finite_singleton n).compl_mem_cofinite
    simp only [Ultrafilter.coe_pure, mem_pure, mem_compl_iff, mem_singleton_iff,
        not_true_eq_false] at hn
  apply closure_mono (s := selected) ?_ hpc
  intro q hq
  exact ⟨selectedToRemainder ⟨⟨q, Or.inr hq⟩, hq⟩,
    ⟨⟨⟨q, Or.inr hq⟩, hq⟩, rfl⟩, rfl⟩

/-- Under CH the actual Novak carrier is not normal. -/
theorem not_normalSpace_of_ch (hCH : continuum.{0} = aleph 1) : ¬ NormalSpace Carrier := by
  obtain ⟨p, hp, hps⟩ := exists_remainder_not_selected
  let q : StoneCechRemainder.Carrier := ⟨p, le_cofinite_of_not_principal hp⟩
  obtain ⟨U, V, hU, hV, hd, hc, hqU, hqV⟩ :=
    StoneCechRemainder.exists_butterfly_of_ch hCH q
  have hmiss : ∀ x, selectedToRemainder x ≠ q := by
    intro x hx
    have he : x.val.val = p := congrArg Subtype.val hx
    exact hps (he ▸ x.property)
  obtain ⟨f, hf⟩ := exists_nonextension_of_butterfly selectedToRemainder
    selectedToRemainder.continuous denseRange_selectedToRemainder q hmiss
    U V hU hV hd hc hqU hqV
  apply not_normalSpace_of_nonextension
  refine ⟨f, ?_⟩
  intro g
  let gr : C(StoneCechRemainder.Carrier, unitInterval) :=
    ⟨fun x ↦ g x.val, g.continuous.comp continuous_subtypeVal⟩
  exact hf gr

end TopologyByExample.NovakSpace

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.TightNovakSeparation
section _Consolidated_005

/-!
# Regularity of the countable tightness modification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableModification

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X]

omit [SeparableSpace X] in
/-- Countable dense traces determine all closures of open sets. -/
theorem closure_trace {U : Set (CountableModification X)} (hu : IsOpen U)
    {D : Set X} (hd : D.Countable) (he : Dense D) :
    of ⁻¹' closure U = closure (D ∩ of ⁻¹' U) := by
  have hden : Dense (of '' D) := by
    rintro y
    obtain ⟨x, rfl⟩ := of.surjective y
    exact (mem_closure_countable hd).mpr (he x)
  have h : U ⊆ closure (of '' (D ∩ of ⁻¹' U)) := by
    rw [image_inter_preimage]
    exact fun y hy ↦ hu.closure_inter ⟨hden y, hy⟩
  ext x
  change of x ∈ closure U ↔ _
  rw [← mem_closure_countable (hd.mono (inter_subset_left (t := of ⁻¹' U)))]
  exact ⟨fun hx ↦ closure_minimal h isClosed_closure hx,
    fun hx ↦ closure_mono (image_subset_iff.mpr inter_subset_right) hx⟩

/-- A regular countable modification of a separable space has the original topology. -/
theorem continuous_of_regular [RegularSpace (CountableModification X)] :
    Continuous (of : X → CountableModification X) := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  rw [continuous_def]
  intro U hu
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨F, hf, hfc, hfU⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds (show of x ∈ U from hx))
  obtain ⟨V, hvf, hv, hxv⟩ := mem_nhds_iff.mp hf
  let W := (closure (D \ of ⁻¹' V))ᶜ
  have hxo : x ∈ W := fun h ↦
    (isClosed_iff.mp hv.isClosed_compl _ (hd.mono sdiff_subset)
      (sdiff_subset_compl _ (of ⁻¹' V)) h) hxv
  have hwo : IsOpen W := isClosed_closure.isOpen_compl
  refine Filter.mem_of_superset (hwo.mem_nhds hxo) ?_
  have hsub : D ∩ W ⊆ D ∩ of ⁻¹' V := by
    rintro y ⟨hy, hw⟩
    exact ⟨hy, by_contra fun hn ↦ hw (subset_closure ⟨hy, hn⟩)⟩
  have hW : W ⊆ closure (D ∩ of ⁻¹' V) :=
    fun y hy ↦ closure_mono hsub (hwo.closure_inter ⟨he y, hy⟩)
  rw [← closure_trace hv hd he] at hW
  exact hW.trans (preimage_mono ((closure_minimal hvf hfc).trans hfU))

/-- Regularity forces the original space to have countable tightness. -/
theorem tight_of_regular [RegularSpace (CountableModification X)] : CountablyTightSpace X := by
  constructor
  intro A x hx
  have h : of x ∈ closure (of '' A) :=
    closure_minimal (show A ⊆ of ⁻¹' closure (of '' A) from
      image_subset_iff.mp (show of '' A ⊆ closure (of '' A) from subset_closure))
      (isClosed_closure.preimage continuous_of_regular) hx
  rw [mem_closure_iff, preimage_image_eq _ of.injective] at h
  exact h

/-- A countable dense set is still dense after the modification. -/
theorem separableSpace : SeparableSpace (CountableModification X) := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  refine ⟨of '' D, hd.image _, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := of.surjective y
  exact (mem_closure_countable hd).mpr (he x)

/-- In a separable extremally disconnected space the modification preserves open closures. -/
theorem extremallyDisconnected [ExtremallyDisconnected X] :
    ExtremallyDisconnected (CountableModification X) := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  constructor
  intro U hu
  let W := (closure (D \ of ⁻¹' U))ᶜ
  have ho : IsOpen W := isClosed_closure.isOpen_compl
  have huW : of ⁻¹' U ⊆ W := fun x hx h ↦
    (isClosed_iff.mp hu.isClosed_compl _ (hd.mono sdiff_subset)
      (sdiff_subset_compl _ (of ⁻¹' U)) h) hx
  have hsub : D ∩ W ⊆ D ∩ of ⁻¹' U := by
    rintro y ⟨hy, hw⟩
    exact ⟨hy, by_contra fun hn ↦ hw (subset_closure ⟨hy, hn⟩)⟩
  have heq : of ⁻¹' closure U = closure W := by
    rw [closure_trace hu hd he]
    exact le_antisymm (closure_mono (inter_subset_right.trans huW))
      (closure_minimal (fun y hy ↦ closure_mono hsub (ho.closure_inter ⟨he y, hy⟩))
        isClosed_closure)
  have h := (ExtremallyDisconnected.open_closure W ho).preimage continuous_symm
  rw [← heq, preimage_preimage] at h
  exact h

end TopologyByExample.CountableModification

namespace TopologyByExample.TightNovak

open CountableModification

/-- The countable refinement separates distinct points by clopens. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Space := by
  exact totallySeparatedSpace_of_injective (continuous_subtypeVal.comp continuous_symm)
    (Subtype.val_injective.comp of.symm.injective)

/-- Novák's original topology is separable and has uncountable tightness. -/
theorem not_regularSpace : ¬RegularSpace Space := by
  intro h
  have := NovakSpace.separableSpace
  exact NovakSpace.not_countablyTightSpace tight_of_regular

/-- The principal ultrafilters remain dense. -/
theorem separableSpace : SeparableSpace Space :=
  have := NovakSpace.separableSpace
  CountableModification.separableSpace

/-- The modified space is still extremally disconnected. -/
theorem extremallyDisconnected : ExtremallyDisconnected Space :=
  have := NovakSpace.separableSpace
  have := NovakSpace.extremallyDisconnected
  CountableModification.extremallyDisconnected

/-- Principal ultrafilters remain isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space := by
  refine ⟨of (NovakSpace.nat 0), ?_⟩
  exact
    (NovakSpace.isOpen_singleton_nat 0).preimage continuous_symm

open Cardinal

/-- The modification does not change the cardinality. -/
theorem cardinality : #Space = 2 ^ 𝔠 :=
  (mk_congr (of (X := NovakSpace.Carrier)).symm).trans NovakSpace.cardinal_carrier

/-- The cardinality exceeds the continuum. -/
theorem not_cardinalityAtMostContinuum : ¬ #Space ≤ 𝔠 :=
  not_le.mpr (cardinality.symm ▸ cantor 𝔠)

end TopologyByExample.TightNovak

end
end _Consolidated_005
