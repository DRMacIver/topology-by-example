/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BabelCube
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.ArcConnectedness
public import Mathlib.Analysis.Real.Cardinality

/-!
# More properties of the Babel cubes

Further values of `TopologyByExample.BabelCube` and `TopologyByExample.ConnectedBabelCube`.

## The values

* both are coherent (`coherentSpace`) and Baire, hence of the second category in themselves
  (`baireSpace`, `not_isMeagre_univ`): general facts about products of finite spaces;
* neither is semiregular nor extremally disconnected (`not_semiregularSpace`,
  `not_extremallyDisconnected`): the pseudocircle is a factor;
* neither has a countable dispersion set (`not_hasCountableDispersionSet`): the indiscrete
  two-point space is a factor and the products are uncountable;
* the connected cube is arc connected and locally arc connected (`arcConnectedSpace`,
  `locallyArcConnectedSpace`): infinitely many factors are indiscrete, and an injective map of
  the interval into their product is continuous.

## Results

* `BabelCube.coherentSpace_pi`, `BabelCube.baireSpace_pi`: every product of finite spaces is
  coherent and Baire;
* `BabelCube.not_semiregularSpace_pi`, `BabelCube.not_extremallyDisconnected_pi`,
  `BabelCube.not_hasCountableDispersionSet_pi`: obstructions coming from one factor;
* `BabelCube.arcConnectedSpace_pi`, `BabelCube.locallyArcConnectedSpace_pi`: products of path
  connected spaces with enough indiscrete factors are (locally) arc connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

namespace BabelCube

/-! ### Extremal disconnectedness -/

section Extremal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Extremal disconnectedness passes to images under continuous open surjections. -/
theorem extremallyDisconnected_of_isOpenMap {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f)
    (hs : Surjective f) [ExtremallyDisconnected X] : ExtremallyDisconnected Y where
  open_closure U hU := by
    have h := ExtremallyDisconnected.open_closure _ (hU.preimage hf)
    rw [← ho.preimage_closure_eq_closure_preimage hf] at h
    simpa [hs.image_preimage] using ho _ h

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
extremally disconnected. -/
theorem not_extremallyDisconnected_pi {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, Nonempty (Z i)] (j : ι) (h : ¬ExtremallyDisconnected (Z j)) :
    ¬ExtremallyDisconnected (∀ i, Z i) := fun _ ↦ h <|
  extremallyDisconnected_of_isOpenMap (continuous_apply j) (isOpenMap_eval j)
    (surjective_eval j)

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
  obtain ⟨I, hI, t, ht, hIW⟩ := hWn
  obtain ⟨b, hb⟩ : ∃ b, b ∉ U := by
    by_contra! hall
    exact hne (eq_univ_of_forall hall)
  let y := update x j b
  have hV : IsOpen ((I \ {j}).pi fun i ↦ interior (t i)) :=
    isOpen_set_pi (hI.sdiff) fun _ _ ↦ isOpen_interior
  have hyV : y ∈ (I \ {j}).pi fun i ↦ interior (t i) := fun i hi ↦ by
    have hij : i ≠ j := hi.2
    change update x j b i ∈ interior (t i)
    rw [update_of_ne hij]
    exact mem_interior_iff_mem_nhds.2 (ht i)
  have hVW : ((I \ {j}).pi fun i ↦ interior (t i)) ⊆ closure W := by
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

/-- An uncountable product with a finite factor that has two distinct inseparable points has no
countable dispersion set: changing that coordinate only, the projection forgetting it has
uncountable range, and outside a countable set two inseparable points remain. -/
theorem not_hasCountableDispersionSet_pi (j : ι) [Finite (Z j)] {a b : Z j} (hab : a ≠ b)
    (hins : Inseparable a b) (hunc : ¬Countable (∀ i, Z i)) :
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
  have hins' : Inseparable (f w) r' := by
    refine inseparable_pi.2 fun i ↦ ?_
    by_cases hij : i = j
    · subst hij
      simpa [f, r'] using hins
    · simp only [r', update_of_ne hij]
      rfl
  have hpre : IsPreconnected ({f w, r'} : Set (∀ i, Z i)) :=
    isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert _ _))
      (insert_subset_iff.2 ⟨subset_closure rfl, singleton_subset_iff.2
        (specializes_iff_mem_closure.1 hins'.specializes)⟩)
  have hsub : ({f w, r'} : Set (∀ i, Z i)) ⊆ Dᶜ :=
    insert_subset_iff.2 ⟨h1, singleton_subset_iff.2 h2⟩
  have heq : f w = r' := htd _ hsub hpre (mem_insert _ _) (mem_insert_of_mem _ rfl)
  have := congrFun heq j
  simp only [f, r', update_self] at this
  exact hab this

end Dispersion

/-! ### The Baire property -/

section Baire

/-- A decreasing sequence of nonempty subsets of a finite type has nonempty intersection. -/
theorem nonempty_iInter_of_antitone_of_finite {α : Type*} [Finite α] {s : ℕ → Set α}
    (hs : Antitone s) (hne : ∀ n, (s n).Nonempty) : (⋂ n, s n).Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty, iInter_eq_empty_iff] at h
  choose N hN using h
  have := Fintype.ofFinite α
  obtain ⟨x, hx⟩ := hne (Finset.univ.sup N)
  exact hN x (hs (Finset.le_sup (Finset.mem_univ x)) hx)

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- Every nonempty open set of a product contains a nonempty open box. -/
theorem exists_univ_pi_subset {U : Set (∀ i, Z i)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ B : ∀ i, Set (Z i), IsOpen (univ.pi B) ∧ (univ.pi B).Nonempty ∧ univ.pi B ⊆ U := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.1 hU x hx
  refine ⟨fun i ↦ if i ∈ (I : Set ι) then u i else univ, ?_, ⟨x, fun i _ ↦ ?_⟩, ?_⟩
  · rw [univ_pi_ite]
    exact isOpen_set_pi I.finite_toSet fun i hi ↦ (hu i hi).1
  · by_cases hi : i ∈ (I : Set ι)
    · simpa [hi] using (hu i hi).2
    · simp [hi]
  · rwa [univ_pi_ite]

/-- A product of finite spaces is a Baire space: a decreasing sequence of nonempty open boxes
meeting the dense open sets in turn has, in each coordinate, a decreasing sequence of nonempty
finite sets, and a point chosen in each of their intersections lies in all the boxes. -/
theorem baireSpace_pi [∀ i, Finite (Z i)] : BaireSpace (∀ i, Z i) := by
  refine ⟨fun D hDo hDd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro O hO hOne
  let S := {A : ∀ i, Set (Z i) // IsOpen (univ.pi A) ∧ (univ.pi A).Nonempty}
  choose B hBo hBne hBsub using
    fun (U : Set (∀ i, Z i)) (hU : IsOpen U) (hne : U.Nonempty) ↦ exists_univ_pi_subset hU hne
  let next : ℕ → S → S := fun n A ↦
    ⟨B _ (A.property.1.inter (hDo n)) ((hDd n).inter_open_nonempty _ A.property.1 A.property.2),
      hBo _ _ _, hBne _ _ _⟩
  let seq : ℕ → S := fun n ↦ Nat.rec ⟨B O hO hOne, hBo _ _ _, hBne _ _ _⟩ next n
  have hsucc : ∀ n, univ.pi (seq (n + 1)).val ⊆ univ.pi (seq n).val ∩ D n := fun n ↦
    hBsub _ _ _
  have hzero : univ.pi (seq 0).val ⊆ O := hBsub _ _ _
  have hcoord : ∀ n i, (seq (n + 1)).val i ⊆ (seq n).val i := fun n ↦
    ((univ_pi_subset_univ_pi_iff.1 ((hsucc n).trans inter_subset_left)).resolve_right
      fun ⟨i, hi⟩ ↦ by
        have := (seq (n + 1)).property.2
        rw [univ_pi_eq_empty hi] at this
        exact not_nonempty_empty this)
  have hy : ∀ i, (⋂ n, (seq n).val i).Nonempty := fun i ↦
    nonempty_iInter_of_antitone_of_finite (antitone_nat_of_succ_le fun n ↦ hcoord n i)
      fun n ↦ univ_pi_nonempty_iff.1 (seq n).property.2 i
  choose y hy using hy
  have hmem : ∀ n, y ∈ univ.pi (seq n).val := fun n i _ ↦ mem_iInter.1 (hy i) n
  exact ⟨y, hzero (hmem 0), mem_iInter.2 fun n ↦ ((hsucc n) (hmem (n + 1))).2⟩

/-- A product of finite spaces is of the second category in itself, if nonempty. -/
theorem not_isMeagre_univ_pi [∀ i, Finite (Z i)] [∀ i, Nonempty (Z i)] :
    ¬IsMeagre (univ : Set (∀ i, Z i)) := by
  have := baireSpace_pi (Z := Z)
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty

end Baire

/-! ### Coherence -/

section Coherent

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- In a product, let `z` be the coordinatewise limit of an ultrafilter `F` (each coordinate
image of `F` is principal at `z i`). Then `z` lies in every compact saturated set `K` in `F`: an
open set containing `K` contains finitely many basic neighbourhoods covering `K`, one of which
lies in `F`, and so contains `z`. -/
theorem mem_of_isCompact_of_isSaturated {K : Set (∀ i, Z i)} (hK : IsCompact K)
    (hS : IsSaturated K) (F : Ultrafilter (∀ i, Z i)) (hF : K ∈ F) {z : ∀ i, Z i}
    (hz : ∀ i, F.map (eval i) = pure (z i)) : z ∈ K := by
  rw [← hS]
  rintro U ⟨hU, hKU⟩
  have hcyl : ∀ x ∈ K, ∃ I : Set ι, I.Finite ∧ ∃ t : ∀ i, Set (Z i),
      (∀ i, t i ∈ 𝓝 (x i)) ∧ I.pi t ⊆ U := fun x hx ↦ by
    have := hU.mem_nhds (hKU hx)
    rw [nhds_pi, Filter.mem_pi] at this
    exact this
  choose! I hI t ht hIU using hcyl
  obtain ⟨s, hsK, hKs⟩ := hK.elim_nhds_subcover (fun x ↦ (I x).pi (t x))
    fun x hx ↦ set_pi_mem_nhds (hI x hx) fun i _ ↦ ht x hx i
  have hmem : (⋃ x ∈ (s : Set (∀ i, Z i)), (I x).pi (t x)) ∈ F :=
    Filter.mem_of_superset hF (by simpa using hKs)
  obtain ⟨x, hxs, hxF⟩ := (Ultrafilter.finite_biUnion_mem_iff s.finite_toSet).1 hmem
  refine hIU x (hsK x hxs) fun i hi ↦ ?_
  have : t x i ∈ F.map (eval i) :=
    Ultrafilter.mem_map.2 (Filter.mem_of_superset hxF fun w hw ↦ hw i hi)
  rw [hz i] at this
  exact this

/-- A product of finite spaces is coherent: an ultrafilter containing the intersection of two
compact saturated sets converges to its coordinatewise limit, which lies in both. -/
theorem coherentSpace_pi [∀ i, Finite (Z i)] : CoherentSpace (∀ i, Z i) := by
  refine ⟨fun K₁ K₂ h₁ s₁ h₂ s₂ ↦ isCompact_iff_ultrafilter_le_nhds.2 fun F hF ↦ ?_⟩
  have hF' : K₁ ∩ K₂ ∈ F := le_principal_iff.1 hF
  choose z hz using fun i ↦ (F.map (eval i)).eq_pure_of_finite
  refine ⟨z, ⟨mem_of_isCompact_of_isSaturated h₁ s₁ F (Filter.mem_of_superset hF'
    inter_subset_left) hz, mem_of_isCompact_of_isSaturated h₂ s₂ F (Filter.mem_of_superset hF'
    inter_subset_right) hz⟩, ?_⟩
  rw [nhds_pi, Filter.le_pi]
  intro i
  have : (F.map (eval i) : Filter (Z i)) = pure (z i) := congrArg _ (hz i)
  rw [Tendsto, ← Ultrafilter.coe_map, this]
  exact pure_le_nhds _

end Coherent

/-! ### Arc connectedness -/

section Arc

/-- The box `univ.pi s` of a product is homeomorphic to the product of the sets `s i`. -/
def homeomorphUnivPi {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    (s : ∀ i, Set (Z i)) : univ.pi s ≃ₜ ∀ i, s i where
  toEquiv := Equiv.Set.univPi s
  continuous_toFun := continuous_pi fun i ↦
    ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_pi fun i ↦
    continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _

variable {ι : Type} {Z : ι → Type} [∀ i, TopologicalSpace (Z i)]

/-- A product of path connected spaces is arc connected if the factors indexed by some set `R`
are indiscrete and their product has at least the cardinality of the continuum: follow a path
in the other coordinates, and an injective map of the interval in the coordinates of `R`, which
is continuous because those factors are indiscrete. -/
theorem arcConnectedSpace_pi [∀ i, PathConnectedSpace (Z i)] (R : Set ι)
    (hR : ∀ i ∈ R, IndiscreteTopology (Z i))
    (hc : Cardinal.continuum ≤ Cardinal.mk (∀ i : R, Z i)) :
    ArcConnectedSpace (∀ i, Z i) := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  let p : Path x y := (PathConnectedSpace.joined x y).somePath
  let a : ∀ i : R, Z i := fun i ↦ x i
  let b : ∀ i : R, Z i := fun i ↦ y i
  have hinf : Infinite (∀ i : R, Z i) :=
    Cardinal.infinite_iff.2 (Cardinal.aleph0_le_continuum.trans hc)
  have hcard : Cardinal.mk unitInterval ≤ Cardinal.mk (({a, b} : Set (∀ i : R, Z i))ᶜ : Set _) := by
    rw [Cardinal.mk_compl_of_infinite _ ((toFinite _).lt_aleph0.trans_le
      (Cardinal.aleph0_le_continuum.trans hc)), Cardinal.mk_Icc_real zero_lt_one]
    exact hc
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hcard
  let g : unitInterval → ∀ i : R, Z i := fun t ↦
    if t = 0 then a else if t = 1 then b else (e t).val
  let γ : unitInterval → ∀ i, Z i := fun t i ↦ if h : i ∈ R then g t ⟨i, h⟩ else p t i
  have hγ : Continuous γ := continuous_pi fun i ↦ by
    by_cases h : i ∈ R
    · have := hR i h
      exact continuous_of_indiscreteTopology
    · simp only [γ, h, ↓reduceDIte]
      exact (continuous_apply i).comp p.continuous
  have h10 : (1 : unitInterval) ≠ 0 := fun h ↦ by
    have := congrArg Subtype.val h
    norm_num at this
  have h0 : γ 0 = x := funext fun i ↦ by by_cases h : i ∈ R <;> simp [γ, g, h, a]
  have h1 : γ 1 = y := funext fun i ↦ by by_cases h : i ∈ R <;> simp [γ, g, h, b, h10]
  refine ⟨⟨⟨γ, hγ⟩, h0, h1⟩, fun s t hst ↦ ?_⟩
  change γ s = γ t at hst
  have hg : g s = g t := funext fun i ↦ by
    have := congrFun hst i.val
    simpa [γ, i.property] using this
  have hout : ∀ u, u ≠ 0 → u ≠ 1 → g u ∉ ({a, b} : Set _) := fun u hu0 hu1 hmem ↦ by
    have hgu : g u = (e u).val := by simp [g, hu0, hu1]
    rw [hgu] at hmem
    exact (e u).property hmem
  have hin : ∀ u, u = 0 ∨ u = 1 → g u ∈ ({a, b} : Set _) := by
    rintro u (rfl | rfl)
    · simp [g]
    · simp [g, h10]
  by_cases hs : s = 0 ∨ s = 1 <;> by_cases ht : t = 0 ∨ t = 1
  · rcases hs with rfl | rfl <;> rcases ht with rfl | rfl
    · rfl
    · exact absurd (h0.symm.trans (hst.trans h1)) hxy
    · exact absurd (h0.symm.trans (hst.symm.trans h1)) hxy
    · rfl
  · push Not at ht
    exact absurd (hg ▸ hin s hs) (hout t ht.1 ht.2)
  · push Not at hs
    exact absurd (hg ▸ hin t ht) (hout s hs.1 hs.2)
  · push Not at hs ht
    simp only [g, hs.1, hs.2, ht.1, ht.2, ↓reduceIte] at hg
    exact e.injective (Subtype.ext hg)

/-- A product of locally path connected, path connected spaces is locally arc connected if the
factors indexed by some set `R` are indiscrete and, for every finite set of indices `I`, the
product of the factors indexed by `R \ I` has at least the cardinality of the continuum. -/
theorem locallyArcConnectedSpace_pi [∀ i, PathConnectedSpace (Z i)]
    [∀ i, LocallyPathConnectedSpace (Z i)] (R : Set ι) (hR : ∀ i ∈ R, IndiscreteTopology (Z i))
    (hc : ∀ I : Finset ι,
      Cardinal.continuum ≤ Cardinal.mk (∀ i : (R \ (I : Set ι) : Set ι), Z i)) :
    LocallyArcConnectedSpace (∀ i, Z i) := by
  classical
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.1 hU x hx
  have hV : ∀ i, ∃ V : Set (Z i), IsOpen V ∧ x i ∈ V ∧ IsPathConnected V ∧
      (i ∈ I → V ⊆ u i) ∧ (i ∉ I → V = univ) := fun i ↦ by
    by_cases hi : i ∈ I
    · obtain ⟨V, ⟨hVo, hxV, hVp⟩, hVu⟩ :=
        (isOpen_isPathConnected_basis (x i)).mem_iff.1 ((hu i hi).1.mem_nhds (hu i hi).2)
      exact ⟨V, hVo, hxV, hVp, fun _ ↦ hVu, fun h ↦ absurd hi h⟩
    · exact ⟨univ, isOpen_univ, mem_univ _, isPathConnected_univ, fun h ↦ absurd h hi,
        fun _ ↦ rfl⟩
  choose V hVo hxV hVp hVu hVuniv using hV
  have hW : univ.pi V = (I : Set ι).pi V := by
    ext w
    simp only [Set.mem_pi, mem_univ, true_imp_iff, Finset.mem_coe]
    refine ⟨fun h i _ ↦ h i, fun h i ↦ ?_⟩
    by_cases hi : i ∈ I
    · exact h i hi
    · rw [hVuniv i hi]
      exact mem_univ _
  refine ⟨univ.pi V, hW ▸ isOpen_set_pi I.finite_toSet fun i _ ↦ hVo i,
    fun i _ ↦ hxV i, fun w hw ↦ hIU fun i hi ↦ hVu i hi (hw i (mem_univ i)), ?_⟩
  have : ∀ i, PathConnectedSpace (V i) := fun i ↦
    isPathConnected_iff_pathConnectedSpace.1 (hVp i)
  refine arcConnectedSpace_of_homeomorph (homeomorphUnivPi V).symm
    (arcConnectedSpace_pi (Z := fun i ↦ V i) (R \ (I : Set ι))
      (fun i hi ↦ have := hR i hi.1; IsInducing.subtypeVal.indiscreteTopology) ?_)
  refine (hc I).trans (Cardinal.mk_congr (Equiv.piCongrRight fun i ↦ ?_)).le
  exact ((Equiv.subtypeEquivRight fun z ↦ by rw [hVuniv i.val i.property.2]).trans
    (Equiv.Set.univ _)).symm

omit [∀ i, TopologicalSpace (Z i)] in
/-- A countable product of nonempty finite spaces has at least the cardinality of the continuum
over any set of indices containing infinitely many factors with at least two points. -/
theorem continuum_le_mk_pi [Countable ι] [∀ i, Finite (Z i)] [∀ i, Nonempty (Z i)] (S : Set ι)
    (hS : {i | i ∈ S ∧ 2 ≤ Nat.card (Z i)}.Infinite) :
    Cardinal.continuum ≤ Cardinal.mk (∀ i : S, Z i) := by
  refine (mk_pi_eq_continuum (ι := S) (Z := fun i ↦ Z i) fun hfin ↦ hS ?_).ge
  refine (hfin.image Subtype.val).subset ?_
  rintro i ⟨hi, h2⟩
  exact ⟨⟨i, hi⟩, h2, rfl⟩

end Arc

/-! ### Indiscrete factors -/

/-- Two distinct points of the two-point indiscrete space are inseparable. -/
theorem inseparable_indiscrete (x y : Indiscrete 1) : Inseparable x y :=
  inseparable_iff_forall_isOpen.2 fun s hs ↦ by
    rcases (TopologicalSpace.isOpen_top_iff s).1 hs with rfl | rfl <;> simp

/-- A space homeomorphic to an indiscrete space is indiscrete. -/
theorem indiscreteTopology_of_homeomorph {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [IndiscreteTopology A] (e : A ≃ₜ B) : IndiscreteTopology B :=
  e.symm.isInducing.indiscreteTopology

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

end BabelCube

/-! ### The Babel cube -/

namespace BabelCube

/-- The Babel cube is not extremally disconnected: the pseudocircle is a factor. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  refine not_extremallyDisconnected_pi (Z := Factor) j fun h ↦ ?_
  exact not_extremallyDisconnected_pseudocircle
    (extremallyDisconnected_of_isOpenMap e.symm.continuous e.symm.isOpenMap e.symm.surjective)

/-- The Babel cube is not semiregular: the pseudocircle is a factor. -/
theorem not_semiregularSpace : ¬SemiregularSpace BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  exact not_semiregularSpace_pi_of_homeomorph (Z := Factor) j e

/-- The Babel cube is uncountable. -/
theorem not_countable : ¬Countable BabelCube := fun h ↦ by
  have := Cardinal.mk_le_aleph0_iff.2 h
  rw [mk_eq_continuum] at this
  exact absurd this (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The Babel cube has no countable dispersion set: a factor is the indiscrete two-point
space. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet BabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Indiscrete 1)
  exact not_hasCountableDispersionSet_pi (Z := Factor) j
    (a := e (show Indiscrete 1 from (0 : Fin 2))) (b := e (show Indiscrete 1 from (1 : Fin 2)))
    (fun h ↦ absurd (e.injective h) (by change (0 : Fin 2) ≠ 1; decide))
    ((inseparable_indiscrete _ _).map e.continuous)
    not_countable

/-- The Babel cube is a Baire space. -/
theorem baireSpace : BaireSpace BabelCube := baireSpace_pi (Z := Factor)

/-- The Babel cube is of the second category in itself. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set BabelCube) := not_isMeagre_univ_pi (Z := Factor)

/-- The Babel cube is coherent. -/
theorem coherentSpace : CoherentSpace BabelCube := coherentSpace_pi (Z := Factor)

end BabelCube

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- The connected Babel cube is not extremally disconnected: the pseudocircle is a factor. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected ConnectedBabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph Pseudocircle
  refine not_extremallyDisconnected_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩ fun h ↦ ?_
  exact not_extremallyDisconnected_pseudocircle
    (extremallyDisconnected_of_isOpenMap e.symm.continuous e.symm.isOpenMap e.symm.surjective)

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

/-- The connected Babel cube has no countable dispersion set: a factor is the indiscrete
two-point space. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet ConnectedBabelCube := by
  obtain ⟨j, ⟨e⟩⟩ := exists_homeomorph (Indiscrete 1)
  exact not_hasCountableDispersionSet_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    ⟨j, connectedSpace_of_homeomorph e⟩
    (a := e (show Indiscrete 1 from (0 : Fin 2))) (b := e (show Indiscrete 1 from (1 : Fin 2)))
    (fun h ↦ absurd (e.injective h) (by change (0 : Fin 2) ≠ 1; decide))
    ((inseparable_indiscrete _ _).map e.continuous)
    not_countable

/-- The connected Babel cube is a Baire space. -/
theorem baireSpace : BaireSpace ConnectedBabelCube :=
  baireSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- The connected Babel cube is of the second category in itself. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set ConnectedBabelCube) :=
  not_isMeagre_univ_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- The connected Babel cube is coherent. -/
theorem coherentSpace : CoherentSpace ConnectedBabelCube :=
  coherentSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)

/-- Infinitely many factors of the connected Babel cube are indiscrete with at least two
points. -/
theorem infinite_indiscrete : {i : ConnectedIndex |
    IndiscreteTopology (Factor i.val) ∧ 2 ≤ Nat.card (Factor i.val)}.Infinite := by
  have hinf := infinite_of_card (Y := fun n ↦ Indiscrete (n + 1)) (fun m n hmn ↦ by
    have h : Nat.card (Indiscrete (m + 1)) = Nat.card (Indiscrete (n + 1)) := hmn
    rw [card_indiscrete, card_indiscrete] at h
    omega)
    (p := fun i ↦ ∃ _ : ConnectedSpace (Factor i), IndiscreteTopology (Factor i) ∧
      2 ≤ Nat.card (Factor i))
    fun n i ⟨e⟩ ↦ ⟨connectedSpace_of_homeomorph e, indiscreteTopology_of_homeomorph e, by
      rw [card_factor e, card_indiscrete]; omega⟩
  intro hfin
  refine hinf ((hfin.image Subtype.val).subset ?_)
  rintro i ⟨hc, hi, h2⟩
  exact ⟨⟨i, hc⟩, ⟨hi, h2⟩, rfl⟩

/-- The connected Babel cube is arc connected: the indiscrete factors carry an injective map of
the interval. -/
theorem arcConnectedSpace : ArcConnectedSpace ConnectedBabelCube :=
  arcConnectedSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    {i | IndiscreteTopology (Factor i.val)} (fun _ hi ↦ hi)
    (continuum_le_mk_pi (Z := fun i : ConnectedIndex ↦ Factor i.val) _ infinite_indiscrete)

/-- The connected Babel cube is locally arc connected: a basic neighbourhood leaves free all but
finitely many of the indiscrete factors. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace ConnectedBabelCube :=
  locallyArcConnectedSpace_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
    {i | IndiscreteTopology (Factor i.val)} (fun _ hi ↦ hi) fun I ↦
      continuum_le_mk_pi (Z := fun i : ConnectedIndex ↦ Factor i.val)
        ({i | IndiscreteTopology (Factor i.val)} \ (I : Set ConnectedIndex))
        (by
          refine (infinite_indiscrete.sdiff I.finite_toSet).mono ?_
          rintro i ⟨⟨h1, h2⟩, h3⟩
          exact ⟨⟨h1, h3⟩, h2⟩)

end ConnectedBabelCube

end TopologyByExample
