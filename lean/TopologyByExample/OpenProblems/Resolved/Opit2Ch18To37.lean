/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Topology.MetricSpace.Closeds
import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Resolved.Helpers.IllanesContinuum
public import TopologyByExample.Spaces.TinyBundle013
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.Consolidated.GeneralLayer011
public import TopologyByExample.Theorems.Consolidated.TbeOp2900
import all TopologyByExample.Theorems.PolishSpacesPseudoArc
import all TopologyByExample.Theorems.PolishSpacesPseudoArcBase

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37`

Consolidated from 18 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0058/Extension.lean
section _Consolidated_001

/-!
# Extension of maps to finite unions of arcs in dendroids

A map to two closed sets can be extended by splitting the domain along a level set
on which it takes values in their intersection. This gives extension to every
subcontinuum of a finite union of arcs in a hereditarily unicoherent space.
A second induction lets us impose finitely many closed constraints on the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X : Type*} [MetricSpace X]

/-- Every map of a closed subset of the ambient space into `A` extends over the space. -/
def ExtendsInto (A : Set X) : Prop :=
  ∀ (F : Set X), IsClosed F → ∀ (f : X → X), ContinuousOn f F → MapsTo f F A →
    ∃ g : X → X, Continuous g ∧ (∀ x, g x ∈ A) ∧ EqOn g f F

private theorem paste {F G : Set X} {f g : X → X} (hF : IsClosed F) (hG : IsClosed G)
    (hf : ContinuousOn f F) (hg : ContinuousOn g G) (he : EqOn f g (F ∩ G)) :
    ∃ k : X → X, ContinuousOn k (F ∪ G) ∧ EqOn k f F ∧ EqOn k g G := by
  classical
  have ha := F.piecewise_eqOn f g
  have hb : EqOn (F.piecewise f g) g G := by
    intro x hx
    by_cases h : x ∈ F
    · exact (ha h).trans (he ⟨h, hx⟩)
    · exact F.piecewise_eqOn_compl f g h
  exact ⟨_, (hf.congr ha).union_of_isClosed (hg.congr hb) hF hG, ha, hb⟩

private theorem extend_pair {F G A : Set X} {f g : X → X} (hA : ExtendsInto A)
    (hF : IsClosed F) (hG : IsClosed G) (hf : ContinuousOn f F) (hg : ContinuousOn g G)
    (he : EqOn f g (F ∩ G)) (hfA : MapsTo f F A) (hgA : MapsTo g G A) :
    ∃ k : X → X, Continuous k ∧ (∀ x, k x ∈ A) ∧ EqOn k f F ∧ EqOn k g G := by
  obtain ⟨p, hp, hpf, hpg⟩ := paste hF hG hf hg he
  have h : MapsTo p (F ∪ G) A := by
    rintro x (hx | hx)
    · rw [hpf hx]
      exact hfA hx
    · rw [hpg hx]
      exact hgA hx
  obtain ⟨k, hk, hka, hkp⟩ := hA _ (hF.union hG) p hp h
  exact ⟨k, hk, hka, fun _ hx ↦ (hkp (.inl hx)).trans (hpf hx),
    fun _ hx ↦ (hkp (.inr hx)).trans (hpg hx)⟩

private theorem split_domain {D E : Set X} (hD : IsClosed D) (hE : IsClosed E) :
    ∃ U V : Set X, IsClosed U ∧ IsClosed V ∧ U ∪ V = univ ∧
      (D ∪ E) ∩ U ⊆ D ∧ (D ∪ E) ∩ V ⊆ E := by
  by_cases hd : D.Nonempty
  swap
  · rw [not_nonempty_iff_eq_empty.mp hd]
    exact ⟨∅, univ, isClosed_empty, isClosed_univ, by simp, by simp, by simp⟩
  by_cases he : E.Nonempty
  swap
  · rw [not_nonempty_iff_eq_empty.mp he]
    exact ⟨univ, ∅, isClosed_univ, isClosed_empty, by simp, by simp, by simp⟩
  refine ⟨{x | infDist x D ≤ infDist x E}, {x | infDist x E ≤ infDist x D},
    isClosed_le (continuous_infDist_pt _) (continuous_infDist_pt _),
    isClosed_le (continuous_infDist_pt _) (continuous_infDist_pt _),
    eq_univ_of_forall fun x ↦ le_total (infDist x D) (infDist x E), ?_, ?_⟩
  · rintro x ⟨(hx | hx), h⟩
    · exact hx
    exact (hD.mem_iff_infDist_zero hd).mpr
      (le_antisymm (h.trans_eq (infDist_zero_of_mem hx)) infDist_nonneg)
  · rintro x ⟨(hx | hx), h⟩
    · exact (hE.mem_iff_infDist_zero he).mpr
        (le_antisymm (h.trans_eq (infDist_zero_of_mem hx)) infDist_nonneg)
    exact hx

/-- Glue two extension properties by first extending over the common boundary. -/
theorem ExtendsInto.union {A B : Set X} (ha : ExtendsInto A) (hb : ExtendsInto B)
    (hA : IsClosed A) (hB : IsClosed B) (hab : ExtendsInto (A ∩ B)) :
    ExtendsInto (A ∪ B) := by
  intro F hF f hf h
  obtain ⟨U, V, hU, hV, hUV, hu, hv⟩ := split_domain
    (hf.preimage_isClosed_of_isClosed hF hA) (hf.preimage_isClosed_of_isClosed hF hB)
  have hsub : F ⊆ F ∩ f ⁻¹' A ∪ F ∩ f ⁻¹' B := by
    intro x hx
    exact (h hx).elim (fun e ↦ .inl ⟨hx, e⟩) (fun e ↦ .inr ⟨hx, e⟩)
  have hfa : MapsTo f (F ∩ U) A := fun _ hx ↦ (hu ⟨hsub hx.1, hx.2⟩).2
  have hfb : MapsTo f (F ∩ V) B := fun _ hx ↦ (hv ⟨hsub hx.1, hx.2⟩).2
  obtain ⟨g, hg, hgab, he⟩ := hab _ (hF.inter (hU.inter hV)) f
    (hf.mono inter_subset_left) fun _ hx ↦
      ⟨hfa ⟨hx.1, hx.2.1⟩, hfb ⟨hx.1, hx.2.2⟩⟩
  obtain ⟨u, huc, hua, huf, hug⟩ := extend_pair ha (hF.inter hU) (hU.inter hV)
    (hf.mono inter_subset_left) hg.continuousOn
    (fun _ hx ↦ (he ⟨hx.1.1, hx.2⟩).symm) hfa (fun x _ ↦ (hgab x).1)
  obtain ⟨v, hvc, hvb, hvf, hvg⟩ := extend_pair hb (hF.inter hV) (hU.inter hV)
    (hf.mono inter_subset_left) hg.continuousOn
    (fun _ hx ↦ (he ⟨hx.1.1, hx.2⟩).symm) hfb (fun x _ ↦ (hgab x).2)
  obtain ⟨k, hk, hku, hkv⟩ := paste hU hV huc.continuousOn hvc.continuousOn
    (fun _ hx ↦ (hug hx).trans (hvg hx).symm)
  rw [hUV, continuousOn_univ] at hk
  refine ⟨k, hk, ?_, ?_⟩
  · intro x
    rcases show x ∈ U ∪ V from hUV.symm ▸ mem_univ x with hx | hx
    · rw [hku hx]
      exact .inl (hua x)
    · rw [hkv hx]
      exact .inr (hvb x)
  · intro x hx
    rcases show x ∈ U ∪ V from hUV.symm ▸ mem_univ x with hu' | hv'
    · exact (hku hu').trans (huf ⟨hx, hu'⟩)
    · exact (hkv hv').trans (hvf ⟨hx, hv'⟩)

/-- A point has the extension property. -/
theorem extendsInto_singleton (a : X) : ExtendsInto {a} := by
  intro _ _ _ _ h
  exact ⟨fun _ ↦ a, continuous_const, fun _ ↦ rfl, fun _ hx ↦ (mem_singleton_iff.mp (h hx)).symm⟩

/-- Every subcontinuum of an arc has the extension property, by the Tietze theorem. -/
theorem extendsInto_subarc {p : I → X} (hp : IsEmbedding p)
    {A : Set X} (ha : IsConnected A) (hA : A ⊆ range p) : ExtendsInto A := by
  let e := hp.toHomeomorph
  let S := p ⁻¹' A
  have hS : IsPreconnected S := hp.isInducing.isPreconnected_image.mp
    (by rw [show S = p ⁻¹' A from rfl, image_preimage_eq_of_subset hA]
        exact ha.isPreconnected)
  let R : Set ℝ := Subtype.val '' S
  have : OrdConnected R := (hS.image _ continuous_subtypeVal.continuousOn).ordConnected
  have hr : R.Nonempty := by
    obtain ⟨a, h⟩ := ha.nonempty
    obtain ⟨t, rfl⟩ := hA h
    exact ⟨t, t, h, rfl⟩
  intro F hF f hf h
  let k : F → range p := fun x ↦ ⟨f x, hA (h x.property)⟩
  have hk : Continuous k := hf.domRestrict.subtype_mk _
  let g : C(F, ℝ) := ⟨fun x ↦ (e.symm (k x) : ℝ),
    continuous_subtypeVal.comp (e.symm.continuous.comp hk)⟩
  have hg : ∀ x, g x ∈ R := by
    intro x
    refine ⟨e.symm (k x), ?_, rfl⟩
    change (e (e.symm (k x))).val ∈ A
    rw [e.apply_symm_apply]
    exact h x.property
  obtain ⟨l, hl, hlg⟩ := g.exists_restrict_eq_forall_mem_of_closed hg hr hF
  have hI : ∀ x, l x ∈ I := by
    intro x
    obtain ⟨t, _, ht⟩ := hl x
    exact ht ▸ t.property
  refine ⟨fun x ↦ p ⟨l x, hI x⟩, hp.continuous.comp (l.continuous.subtype_mk _), ?_, ?_⟩
  · intro x
    obtain ⟨t, ht, he⟩ := hl x
    change p ⟨l x, hI x⟩ ∈ A
    rw [show (⟨l x, hI x⟩ : I) = t from Subtype.ext he.symm]
    exact ht
  · intro x hx
    have he : (⟨l x, hI x⟩ : I) = e.symm (k ⟨x, hx⟩) :=
      Subtype.ext (DFunLike.congr_fun hlg ⟨x, hx⟩)
    change p ⟨l x, hI x⟩ = f x
    rw [he]
    exact congrArg Subtype.val (e.apply_symm_apply (k ⟨x, hx⟩))


/-- Extension into arbitrary subcontinua of `T`. -/
def SubtreeExtension (T : Set X) : Prop :=
  ∀ A ⊆ T, IsCompact A → IsConnected A → ExtendsInto A

/-- Subcontinuum extension is preserved under unions of compact connected subsets
of a hereditarily unicoherent space. -/
theorem SubtreeExtension.union (hX : HereditarilyUnicoherentSpace X) {S T : Set X}
    (hs : SubtreeExtension S) (ht : SubtreeExtension T)
    (hS : IsCompact S) (hT : IsCompact T) (hc : IsConnected S) (hd : IsConnected T) :
    SubtreeExtension (S ∪ T) := by
  intro A hA ha h
  by_cases hu : (A ∩ S).Nonempty
  swap
  · exact ht _ (fun x hx ↦ (hA hx).resolve_left fun e ↦ hu ⟨x, hx, e⟩) ha h
  by_cases hv : (A ∩ T).Nonempty
  swap
  · exact hs _ (fun x hx ↦ (hA hx).resolve_right fun e ↦ hv ⟨x, hx, e⟩) ha h
  have cu := ha.inter_right hS.isClosed
  have cv := ha.inter_right hT.isClosed
  have pu := hX _ _ ha h.isPreconnected hS hc.isPreconnected
  have pv := hX _ _ ha h.isPreconnected hT hd.isPreconnected
  have hw : (A ∩ S ∩ (A ∩ T)).Nonempty := by
    obtain ⟨x, hx, hxs, hxt⟩ :=
      isPreconnected_closed_iff.mp h.isPreconnected S T hS.isClosed hT.isClosed hA hu hv
    exact ⟨x, ⟨hx, hxs⟩, hx, hxt⟩
  have hu' := hs _ inter_subset_right cu ⟨hu, pu⟩
  have hv' := ht _ inter_subset_right cv ⟨hv, pv⟩
  have hw' := hs _ (inter_subset_left.trans inter_subset_right)
    (cu.inter_right cv.isClosed) ⟨hw, hX _ _ cu pu cv pv⟩
  have he := hu'.union hv' cu.isClosed cv.isClosed hw'
  rwa [← inter_union_distrib_left, inter_eq_self_of_subset_left hA] at he

/-- A finite system of closed constraints on the image of a map into a tree
can be imposed simultaneously, provided each point has some admissible value.
The partial map `f` must already meet the constraints on its domain `F`. -/
theorem SubtreeExtension.constrained (hX : HereditarilyUnicoherentSpace X)
    {T : Set X} (hT : SubtreeExtension T) {ι : Type*} (P K : ι → Set X)
    (hp : ∀ i, IsClosed (P i)) (hk : ∀ i, IsCompact (K i)) (hc : ∀ i, IsConnected (K i))
    (s : Finset ι) {Z A F : Set X} (hZ : IsClosed Z) (hA : A ⊆ T) (ha : IsCompact A)
    (hconn : IsPreconnected A) (hF : IsClosed F) (hsub : F ⊆ Z)
    (f : X → X) (hf : ContinuousOn f F) (hfa : MapsTo f F A)
    (hfk : ∀ i ∈ s, MapsTo f (F ∩ P i) (K i))
    (hposs : ∀ x ∈ Z, ∃ y ∈ A, ∀ i ∈ s, x ∈ P i → y ∈ K i) :
    ∃ g : X → X, ContinuousOn g Z ∧ MapsTo g Z A ∧ EqOn g f F ∧
      ∀ i ∈ s, MapsTo g (Z ∩ P i) (K i) := by
  classical
  induction s using Finset.induction_on generalizing Z A F f with
  | empty =>
    rcases Z.eq_empty_or_nonempty with he | ⟨x, hx⟩
    · subst Z
      exact ⟨f, continuousOn_empty _, mapsTo_empty _ _, eqOn_refl _ _, by simp⟩
    obtain ⟨y, hy, _⟩ := hposs x hx
    obtain ⟨g, hg, hga, he⟩ := hT A hA ha ⟨⟨y, hy⟩, hconn⟩ F hF f hf hfa
    exact ⟨g, hg.continuousOn, fun x _ ↦ hga x, he, by simp⟩
  | @insert i s _ ih =>
    have hi : i ∈ insert i s := Finset.mem_insert_self _ _
    have hs : ∀ j ∈ s, j ∈ insert i s := fun _ hj ↦ Finset.mem_insert_of_mem hj
    obtain ⟨g, hg, hga, hgf, hgk⟩ :=
      ih (hZ.inter (hp i)) (inter_subset_left.trans hA) (ha.inter_right (hk i).isClosed)
        (hX A (K i) ha hconn (hk i) (hc i).isPreconnected) (hF.inter (hp i))
        (fun _ hx ↦ ⟨hsub hx.1, hx.2⟩) f (hf.mono inter_subset_left)
        (fun _ hx ↦ ⟨hfa hx.1, hfk i hi hx⟩)
        (fun j hj _ hx ↦ hfk j (hs j hj) ⟨hx.1.1, hx.2⟩) (by
          intro x hx
          obtain ⟨y, hy, hyk⟩ := hposs x hx.1
          exact ⟨y, ⟨hy, hyk i hi hx.2⟩, fun j hj ↦ hyk j (hs j hj)⟩)
    obtain ⟨k, hkc, hkf, hkg⟩ := paste hF (hZ.inter (hp i)) hf hg
      (fun _ hx ↦ (hgf ⟨hx.1, hx.2.2⟩).symm)
    have hka : MapsTo k (F ∪ Z ∩ P i) A := by
      rintro x (hx | hx)
      · rw [hkf hx]
        exact hfa hx
      · rw [hkg hx]
        exact (hga hx).1
    have hkk : ∀ j ∈ s, MapsTo k ((F ∪ Z ∩ P i) ∩ P j) (K j) := by
      rintro j hj x ⟨(hx | hx), hxj⟩
      · rw [hkf hx]
        exact hfk j (hs j hj) ⟨hx, hxj⟩
      · rw [hkg hx]
        exact hgk j hj ⟨hx, hxj⟩
    obtain ⟨l, hl, hla, hlk, hlj⟩ :=
      ih hZ hA ha hconn (hF.union (hZ.inter (hp i))) (union_subset hsub inter_subset_left)
        k hkc hka hkk (by
          intro x hx
          obtain ⟨y, hy, hyk⟩ := hposs x hx
          exact ⟨y, hy, fun j hj ↦ hyk j (hs j hj)⟩)
    refine ⟨l, hl, hla, fun _ hx ↦ (hlk (.inl hx)).trans (hkf hx), ?_⟩
    intro j hj
    rcases Finset.mem_insert.mp hj with rfl | hj
    · intro x hx
      rw [hlk (.inr hx), hkg hx]
      exact (hga hx).2
    · exact hlj j hj

end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_001

-- Source: TbeOp0088/Lifting.lean
section _Consolidated_002

/-!
# Lifting subcontinua through prescribed points

A continuous map from a continuum onto a hereditarily indecomposable continuum is
confluent. We use boundary bumping to give a stronger criterion for finding
subcontinua inside closed sets with prescribed images.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088


variable {A B X : Type*} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace X]
  [CompactSpace A] [T2Space A] [CompactSpace B] [T2Space B] [T2Space X]
  {f : A → X} {g : B → X} {s : Set A} {t : Set B}

/-- Hereditary indecomposability forces nesting of intersecting subcontinua. -/
theorem nested_of_hi (h : IsHereditarilyIndecomposable X) : HasNestedSubcontinua X := by
  intro U V hU hu hV hv hi
  by_contra! hn
  obtain ⟨x, hxu, hxv⟩ := not_subset.mp hn.1
  obtain ⟨y, hyv, hyu⟩ := not_subset.mp hn.2
  let K := U ∪ V
  have hC : IsCompact K := hU.union hV
  have hK : IsConnected K := ⟨⟨x, Or.inl hxu⟩, hu.union' hi hv⟩
  have hnK : K.Nontrivial :=
    ⟨x, Or.inl hxu, y, Or.inr hyv, fun he ↦ hxv (he.symm ▸ hyv)⟩
  have hind := h.2 K hC hK hnK
  let i : K → X := Subtype.val
  have ci : Continuous i := continuous_subtypeVal
  have : CompactSpace K := isCompact_iff_compactSpace.mp hC
  have hU' : i '' (i ⁻¹' U) = U :=
    image_preimage_eq_of_subset (fun a ha ↦ ⟨⟨a, Or.inl ha⟩, rfl⟩)
  have hV' : i '' (i ⁻¹' V) = V :=
    image_preimage_eq_of_subset (fun a ha ↦ ⟨⟨a, Or.inr ha⟩, rfl⟩)
  apply hind.2
  refine ⟨hind.1, i ⁻¹' U, i ⁻¹' V, (hU.isClosed.preimage ci).isCompact,
    ⟨⟨⟨x, Or.inl hxu⟩, hxu⟩, ?_⟩, ?_, (hV.isClosed.preimage ci).isCompact,
    ⟨⟨⟨y, Or.inr hyv⟩, hyv⟩, ?_⟩, ?_, ?_⟩
  · exact IsInducing.subtypeVal.isPreconnected_image.mp (hU'.symm ▸ hu)
  · exact fun e ↦ hyu (show (⟨y, Or.inr hyv⟩ : K) ∈ i ⁻¹' U from e.symm ▸ mem_univ _)
  · exact IsInducing.subtypeVal.isPreconnected_image.mp (hV'.symm ▸ hv)
  · exact fun e ↦ hxv (show (⟨x, Or.inl hxu⟩ : K) ∈ i ⁻¹' V from e.symm ▸ mem_univ _)
  · exact eq_univ_of_forall fun z ↦ z.property

private theorem closedComponent {E : Set A} (hE : IsClosed E) {a : A} (ha : a ∈ E) :
    IsClosed (connectedComponentIn E a) := by
  have : CompactSpace E := isCompact_iff_compactSpace.mp hE.isCompact
  rw [connectedComponentIn_eq_image ha]
  exact (isClosed_connectedComponent.isCompact.image continuous_subtypeVal).isClosed

/-- A closed set which traps every subcontinuum through a point missing some target
value contains a subcontinuum through that point reaching all the target values. -/
theorem exists_covering (hf : Continuous f) (hs : IsClosed s) (hc : IsPreconnected s)
    {K : Set X} (hK : K ⊆ f '' s) {E : Set A} (hE : IsClosed E)
    {a : A} (ha : a ∈ s) (haE : a ∈ E)
    (htrap : ∀ u ⊆ s, IsClosed u → IsPreconnected u → a ∈ u → ¬ K ⊆ f '' u → u ⊆ E) :
    ∃ u ⊆ s, IsClosed u ∧ IsPreconnected u ∧ a ∈ u ∧ u ⊆ E ∧ K ⊆ f '' u := by
  let C := connectedComponentIn (s ∩ E) a
  have hC : IsClosed C := closedComponent (hs.inter hE) ⟨ha, haE⟩
  have haC : a ∈ C := mem_connectedComponentIn ⟨ha, haE⟩
  have hsub : C ⊆ s ∩ E := connectedComponentIn_subset _ _
  refine ⟨C, hsub.trans inter_subset_left, hC, isPreconnected_connectedComponentIn,
    haC, hsub.trans inter_subset_right, ?_⟩
  by_contra hn
  obtain ⟨y, hy, hy'⟩ := not_subset.mp hn
  obtain ⟨z, hz, hfz⟩ := hK hy
  have hd : Disjoint (f '' C) {y} := disjoint_singleton_right.mpr hy'
  obtain ⟨U, V, hU, hV, hCU, hyV, hUV⟩ :=
    SeparatedNhds.of_isCompact_isCompact (hC.isCompact.image hf) isCompact_singleton hd
  let D := s \ f ⁻¹' V
  have haD : a ∈ D :=
    ⟨ha, hUV.notMem_of_mem_left (hCU (mem_image_of_mem _ haC))⟩
  have hzV : z ∈ f ⁻¹' V := hyV hfz
  obtain ⟨b, hb, hb'⟩ := connectedComponentIn_diff_inter_closure_nonempty hc hs.isCompact
    (hV.preimage hf) ⟨z, hz, hzV⟩ haD
  let F := connectedComponentIn D a
  have hF : F ⊆ D := connectedComponentIn_subset _ _
  have hFs : F ⊆ s := hF.trans sdiff_subset
  have hFa : a ∈ F := mem_connectedComponentIn haD
  have hFE : F ⊆ E := by
    apply htrap F hFs (closedComponent (hs.sdiff (hV.preimage hf)) haD)
      isPreconnected_connectedComponentIn hFa
    intro h
    obtain ⟨w, hw, hw'⟩ := h hy
    exact (hF hw).2 (hyV hw')
  have hFC : F ⊆ C :=
    isPreconnected_connectedComponentIn.subset_connectedComponentIn hFa (subset_inter hFs hFE)
  exact (hUV.closure_right hU).notMem_of_mem_left (hCU (mem_image_of_mem _ (hFC hb)))
    (hf.closure_preimage_subset V hb')

/-- Lift a subcontinuum of the image through a specified point of its preimage. -/
theorem lift_through (h : HasNestedSubcontinua X) (hf : Continuous f)
    (hs : IsClosed s) (hc : IsPreconnected s) {K : Set X}
    (hK : K ⊆ f '' s) (hKc : IsCompact K) (hKp : IsPreconnected K)
    {a : A} (ha : a ∈ s) (haK : f a ∈ K) :
    ∃ u ⊆ s, IsClosed u ∧ IsPreconnected u ∧ a ∈ u ∧ f '' u = K := by
  obtain ⟨u, hus, hu, hup, hau, huK, hKu⟩ :=
    exists_covering hf hs hc hK (hKc.isClosed.preimage hf) ha haK (by
      intro v _ hv hvp hav hn
      have hi : (f '' v ∩ K).Nonempty := ⟨f a, mem_image_of_mem f hav, haK⟩
      exact image_subset_iff.mp ((h _ _ (hv.isCompact.image hf)
        (hvp.image f hf.continuousOn) hKc hKp hi).resolve_right hn))
  exact ⟨u, hus, hu, hup, hau, Subset.antisymm (image_subset_iff.mpr huK) hKu⟩

end TopologyByExample.OpenProblems.TierS.Op0088

end
end _Consolidated_002

-- Source: TbeOp0250/Tree.lean
section _Consolidated_003

/-!
# Tree-like continua are hereditarily unicoherent

On a cover with tree nerve we can prescribe arbitrary differences of integer
labels across edges. A separation of the intersection of two subcontinua would
give a labeling constant on the links that meet one of them, and constant after
a shift on links meeting the other. The two parts of the separation demand
incompatible shifts.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

namespace Nerve

variable {X : Type} {m : ℕ} {U : Fin m → Set X}

/-- Connectivity of the nerve as given by the tree-like cover condition. -/
def Paths (U : Fin m → Set X) : Prop :=
  ∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
    p 0 = a ∧ p (Fin.last l) = b ∧
    ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty

/-- Count each unordered edge once. -/
def edges (U : Fin m → Set X) :=
  {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}

theorem Paths.outside (hp : Paths U) (s : Set (Fin m))
    (hs : 0 < s.ncard) (hl : s.ncard < m) :
    ∃ a ∈ s, ∃ b ∉ s, (U a ∩ U b).Nonempty := by
  obtain ⟨i, hi⟩ := (ncard_pos (toFinite _)).mp hs
  obtain ⟨j, -, hj⟩ := exists_mem_notMem_of_ncard_lt_ncard
    (show s.ncard < (univ : Set (Fin m)).ncard by simpa using hl)
  obtain ⟨l, p, h₀, h₁, he⟩ := hp i j
  by_contra! hn
  have hall (r : Fin (l + 1)) : p r ∈ s := by
    induction r using Fin.induction with
    | zero => rwa [h₀]
    | succ r hr =>
      by_contra h
      exact (he r).ne_empty (hn _ hr _ h)
  exact hj (h₁ ▸ hall (Fin.last l))

/-- Constraints met by an edge in the growing subtree. -/
def Good (U : Fin m → Set X) (R : Fin m → Fin m → ℤ → ℤ → Prop)
    (s : Set (Fin m)) (w : Fin m → ℤ) (e : Fin m × Fin m) : Prop :=
  e ∈ edges U ∧ e.1 ∈ s ∧ e.2 ∈ s ∧ R e.1 e.2 (w e.1) (w e.2)

theorem label (R : Fin m → Fin m → ℤ → ℤ → Prop)
    (rev : ∀ i j a b, R i j a b → R j i b a)
    (step : ∀ i j, (U i ∩ U j).Nonempty → ∀ a, ∃ b, R i j a b)
    (hm : 0 < m) (hp : Paths U) (ht : (edges U).ncard = m - 1) :
    ∃ w : Fin m → ℤ, ∀ i j, i ≠ j → (U i ∩ U j).Nonempty → R i j (w i) (w j) := by
  have extend (k : ℕ) (hk : k < m) :
      ∃ (s : Set (Fin m)) (E : Set (Fin m × Fin m)) (w : Fin m → ℤ),
        s.ncard = k + 1 ∧ E.ncard = k ∧ ∀ e ∈ E, Good U R s w e := by
    induction k with
    | zero => exact ⟨{⟨0, hk⟩}, ∅, fun _ => 0, ncard_singleton _, ncard_empty _, by simp⟩
    | succ k ih =>
      obtain ⟨s, E, w, hs, hE, h⟩ := ih (by omega)
      obtain ⟨a, ha, b, hb, x, hxa, hxb⟩ := hp.outside s (by omega) (by omega)
      obtain ⟨t, hR⟩ := step a b ⟨x, hxa, hxb⟩ (w a)
      let v := update w b t
      have prev (i) (hi : i ∈ s) : v i = w i :=
        update_of_ne (show i ≠ b by rintro rfl; exact hb hi) _ _
      have hnew : v b = t := update_self _ _ _
      have good : R a b (v a) (v b) := by rwa [prev a ha, hnew]
      have add : ∃ e ∉ E, Good U R (insert b s) v e := by
        rcases lt_or_gt_of_ne (show a ≠ b by rintro rfl; exact hb ha) with hab | hab
        · exact ⟨(a,b), fun h' => hb (h _ h').2.2.1, ⟨hab, x, hxa, hxb⟩,
            mem_insert_of_mem _ ha, mem_insert _ _, good⟩
        · exact ⟨(b,a), fun h' => hb (h _ h').2.1, ⟨hab, x, hxb, hxa⟩,
            mem_insert _ _, mem_insert_of_mem _ ha, rev _ _ _ _ good⟩
      obtain ⟨e, hn, he⟩ := add
      refine ⟨insert b s, insert e E, v, ?_, ?_, ?_⟩
      · rw [ncard_insert_of_notMem hb, hs]
      · rw [ncard_insert_of_notMem hn, hE]
      · intro p h'
        rcases mem_insert_iff.mp h' with rfl | h'
        · exact he
        obtain ⟨hp', hi, hj, hap⟩ := h p h'
        refine ⟨hp', mem_insert_of_mem _ hi, mem_insert_of_mem _ hj, ?_⟩
        rwa [prev _ hi, prev _ hj]
  obtain ⟨s, E, w, -, hn, h⟩ := extend (m - 1) (by omega)
  have eq : E = edges U :=
    eq_of_subset_of_ncard_le (fun e he => (h e he).1) (ht.trans hn.symm).le
  subst E
  refine ⟨w, fun i j hij hx => ?_⟩
  rcases lt_or_gt_of_ne hij with hlt | hgt
  · exact (h (i,j) ⟨hlt, hx⟩).2.2.2
  · exact rev _ _ _ _ (h (j,i) ⟨hgt, inter_comm (U i) (U j) ▸ hx⟩).2.2.2

variable [TopologicalSpace X]

theorem constant (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    {A : Set X} (ha : IsConnected A) (w : Fin m → ℤ)
    (hw : ∀ i j, i ≠ j → (U i ∩ U j).Nonempty → (A ∩ U i).Nonempty →
      (A ∩ U j).Nonempty → w i = w j) {i j}
    (hi : (A ∩ U i).Nonempty) (hj : (A ∩ U j).Nonempty) : w i = w j := by
  by_contra h
  let V (p : Fin m → Prop) := ⋃ k, ⋃ (_ : p k), U k
  have op (p) : IsOpen (V p) := isOpen_iUnion fun k => isOpen_iUnion fun _ => ho k
  let p := fun k => w i = w k
  let q := fun k => ¬p k
  have cv : A ⊆ V p ∪ V q := by
    intro x _
    obtain ⟨k, hk⟩ := mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hc]; trivial)
    by_cases hk' : p k
    · exact Or.inl (mem_iUnion₂.mpr ⟨k, hk', hk⟩)
    · exact Or.inr (mem_iUnion₂.mpr ⟨k, hk', hk⟩)
  obtain ⟨x, hx, hv, hu⟩ := ha.2 _ _ (op p) (op q) cv
    (hi.mono (inter_subset_inter_right _ (subset_iUnion₂_of_subset i (show p i from rfl)
      (Subset.refl _)))) (hj.mono (inter_subset_inter_right _
        (subset_iUnion₂_of_subset j (show q j from h) (Subset.refl _))))
  obtain ⟨a, hp, hxa⟩ := mem_iUnion₂.mp hv
  obtain ⟨b, hq, hxb⟩ := mem_iUnion₂.mp hu
  exact hq (Eq.trans hp (hw a b (by rintro rfl; exact hq hp)
    ⟨x, hxa, hxb⟩ ⟨x, hx, hxa⟩ ⟨x, hx, hxb⟩))

end Nerve

theorem hereditary {X : Type} [TopologicalSpace X]
    (ht : Opit2Ch18To37.IsTreeLikeContinuum X) : IsHereditarilyUnicoherent X := by
  classical
  have : CompactSpace X := ht.1.1.2.1
  have : T2Space X := ht.1.1.2.2.2
  refine ⟨ht.1.1, fun A B hA hB => isPreconnected_closed_iff.mpr ?_⟩
  intro S T hS hT hc
  rintro ⟨x, hx, hxs⟩ ⟨y, hy, hyt⟩
  by_contra hn
  have cl : IsClosed (A ∩ B) := hA.1.isClosed.inter hB.1.isClosed
  have hd : Disjoint ((A ∩ B) ∩ S) ((A ∩ B) ∩ T) :=
    disjoint_left.mpr fun z hz hz' => hn ⟨z, hz.1, hz.2, hz'.2⟩
  obtain ⟨P, Q, hP, hQ, hp, hq, hd'⟩ := normal_separation (cl.inter hS) (cl.inter hT) hd
  let W : Fin 4 → Set X := ![Aᶜ, Bᶜ, P, Q]
  have op : ∀ i, IsOpen (W i) := by
    intro i
    fin_cases i
    · exact hA.1.isClosed.isOpen_compl
    · exact hB.1.isClosed.isOpen_compl
    · exact hP
    · exact hQ
  have cv : ⋃ i, W i = univ := by
    refine eq_univ_of_forall fun z => mem_iUnion.mpr ?_
    by_cases ha : z ∈ A
    · by_cases hb : z ∈ B
      · rcases hc ⟨ha, hb⟩ with hs | ht'
        · exact ⟨2, hp ⟨⟨ha, hb⟩, hs⟩⟩
        · exact ⟨3, hq ⟨⟨ha, hb⟩, ht'⟩⟩
      · exact ⟨1, hb⟩
    · exact ⟨0, ha⟩
  obtain ⟨m, U, hm, hr, hu, -, paths, tree⟩ := ht.2 _ W op cv
  let a := fun i => (A ∩ U i).Nonempty
  let b := fun i => (B ∩ U i).Nonempty
  have side (i) (ha : a i) (hb : b i) : U i ⊆ P ∨ U i ⊆ Q := by
    obtain ⟨j, hj⟩ := (hr i).2.2
    fin_cases j
    · obtain ⟨z, hz, hz'⟩ := ha
      exact ((show z ∈ Aᶜ from hj hz') hz).elim
    · obtain ⟨z, hz, hz'⟩ := hb
      exact ((show z ∈ Bᶜ from hj hz') hz).elim
    · exact Or.inl hj
    · exact Or.inr hj
  let c (i) : ℤ := if U i ⊆ P then 1 else 0
  have agree (i j) (h : (U i ∩ U j).Nonempty)
      (ha : a i) (ha' : a j) (hb : b i) (hb' : b j) : c i = c j := by
    obtain ⟨z, hi, hj⟩ := h
    have test (k) (hk : z ∈ U k) (ha : a k) (hb : b k) : U k ⊆ P ↔ z ∈ P := by
      refine ⟨fun he => he hk, fun hz => ?_⟩
      exact (side k ha hb).resolve_right (fun hq => disjoint_left.mp hd' hz (hq hk))
    simp only [c, test i hi ha hb, test j hj ha' hb']
  let R := fun i j (u v : ℤ) =>
    (a i → a j → u = v) ∧ (b i → b j → u + c i = v + c j)
  have step (i j) (h : (U i ∩ U j).Nonempty) (u : ℤ) : ∃ v, R i j u v := by
    by_cases h' : a i ∧ a j
    · exact ⟨u, fun _ _ => rfl, fun hi hj => congrArg (u + ·) (agree i j h h'.1 h'.2 hi hj)⟩
    exact ⟨u + c i - c j, fun hi hj => (h' ⟨hi, hj⟩).elim, fun _ _ => by omega⟩
  obtain ⟨w, hw⟩ := Nerve.label R
    (fun _ _ _ _ h => ⟨fun hi hj => (h.1 hj hi).symm, fun hi hj => (h.2 hj hi).symm⟩)
    step hm paths tree
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hu]; trivial)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (show y ∈ ⋃ i, U i by rw [hu]; trivial)
  have wa := Nerve.constant (fun i => (hr i).1) hu hA.2 w
    (fun i j ne h => (hw i j ne h).1) (i := i) (j := j) ⟨x, hx.1, hi⟩ ⟨y, hy.1, hj⟩
  have wb := Nerve.constant (fun i => (hr i).1) hu hB.2 (fun k => w k + c k)
    (fun i j ne h => (hw i j ne h).2) (i := i) (j := j) ⟨x, hx.2, hi⟩ ⟨y, hy.2, hj⟩
  have px : U i ⊆ P := (side i ⟨x, hx.1, hi⟩ ⟨x, hx.2, hi⟩).resolve_right
    (fun h => disjoint_left.mp hd' (hp ⟨hx, hxs⟩) (h hi))
  have ny : ¬ U j ⊆ P := fun h => disjoint_left.mp hd' (h hj) (hq ⟨hy, hyt⟩)
  simp only [wa, px, ↓reduceIte, ny, add_zero, add_eq_left, one_ne_zero, c] at wb

end TopologyByExample.OpenProblems.Solutions.TbeOp0250

end
end _Consolidated_003

-- Source: TbeOp0930/Folds.lean
section _Consolidated_004

/-!
# Folding maps on hereditarily indecomposable continua

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology unitInterval
namespace TopologyByExample.OpenProblems.Bellamy

variable {X : Type*} [TopologicalSpace X]

/-- The hereditary indecomposability predicate gives the nesting condition for
compact connected sets, including singletons. -/
theorem nested_of_hi (h : IsHereditarilyIndecomposable X) : HasNestedSubcontinua X := by
  have := h.1.2.2.2
  intro A B hA hAc hB hBc hmeet
  by_contra! hn
  obtain ⟨a, ha, ha'⟩ := not_subset.mp hn.1
  obtain ⟨b, hb, hb'⟩ := not_subset.mp hn.2
  let K := A ∪ B
  have hK : IsCompact K := hA.union hB
  have hcon : IsConnected K :=
    (show IsConnected A from ⟨⟨a, ha⟩, hAc⟩).union hmeet ⟨⟨b, hb⟩, hBc⟩
  have hnon : K.Nontrivial :=
    ⟨a, Or.inl ha, b, Or.inr hb, fun he ↦ ha' (he ▸ hb)⟩
  obtain ⟨hc, hind⟩ := h.2 K hK hcon hnon
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have hi := hK.isClosed.isClosedEmbedding_subtypeVal
  refine hind ⟨hc, Subtype.val ⁻¹' A, Subtype.val ⁻¹' B,
    (hA.isClosed.preimage continuous_subtypeVal).isCompact,
    IsConnected.preimage_of_isClosedMap ⟨⟨a, ha⟩, hAc⟩ Subtype.val_injective hi.isClosedMap
      (fun x hx ↦ ⟨⟨x, Or.inl hx⟩, rfl⟩), ?_,
    (hB.isClosed.preimage continuous_subtypeVal).isCompact,
    IsConnected.preimage_of_isClosedMap ⟨⟨b, hb⟩, hBc⟩ Subtype.val_injective hi.isClosedMap
      (fun x hx ↦ ⟨⟨x, Or.inr hx⟩, rfl⟩), ?_, ?_⟩
  · exact fun he ↦ hb' (show (⟨b, Or.inr hb⟩ : K) ∈ Subtype.val ⁻¹' A by rw [he]; trivial)
  · exact fun he ↦ ha' (show (⟨a, Or.inl ha⟩ : K) ∈ Subtype.val ⁻¹' B by rw [he]; trivial)
  · exact eq_univ_of_forall fun x ↦ x.property

variable [CompactSpace X] [T2Space X]

/-- The union in `X` of the components of `E` meeting `C`. -/
private def saturation (E C : Set X) : Set X :=
  (Subtype.val : E → X) '' (ConnectedComponents.mk ⁻¹'
    (ConnectedComponents.mk '' ((Subtype.val : E → X) ⁻¹' C)))

private theorem saturation_closed {E C : Set X} (hE : IsClosed E) (hC : IsClosed C) :
    IsClosed (saturation E C) := by
  have : CompactSpace E := isCompact_iff_compactSpace.mp hE.isCompact
  have hc := ConnectedComponents.continuous_coe (α := E)
  exact hE.isClosedEmbedding_subtypeVal.isClosedMap _
    (((hC.preimage continuous_subtypeVal).isCompact.image hc).isClosed.preimage hc)

omit [T2Space X] in
private theorem continuum_of_mem_saturation {E C : Set X} (hE : IsClosed E)
    {x : X} (hx : x ∈ saturation E C) :
    ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ x ∈ K ∧ K ⊆ E ∧ (K ∩ C).Nonempty := by
  have : CompactSpace E := isCompact_iff_compactSpace.mp hE.isCompact
  obtain ⟨z, ⟨y, hy, he⟩, rfl⟩ := hx
  refine ⟨Subtype.val '' connectedComponent z,
    isClosed_connectedComponent.isCompact.image continuous_subtypeVal,
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn,
    mem_image_of_mem _ mem_connectedComponent, ?_, y.val, ?_, hy⟩
  · rintro _ ⟨w, _, rfl⟩
    exact w.property
  · rw [← ConnectedComponents.coe_eq_coe.mp he]
    exact mem_image_of_mem _ mem_connectedComponent

private theorem expand_saturation {E C U : Set X} (hE : IsClosed E) (hC : IsClosed C)
    (hCE : C ⊆ E) (hU : IsOpen U) (hs : saturation E C ⊆ U) :
    ∃ A : Set X, IsClosed A ∧ C ⊆ A ∧ A ⊆ E ∧ A ⊆ U ∧ frontier A ⊆ frontier E := by
  have : CompactSpace E := isCompact_iff_compactSpace.mp hE.isCompact
  let v : E → X := Subtype.val
  have hc := ConnectedComponents.continuous_coe (α := E)
  have hd : ConnectedComponents.mk '' (v ⁻¹' C) ⊆ (ConnectedComponents.mk '' (v ⁻¹' Uᶜ))ᶜ := by
    intro t ht
    rintro ⟨z, hz, rfl⟩
    exact hz (hs ⟨z, ht, rfl⟩)
  obtain ⟨W, hW, hCW, hWU⟩ := exists_clopen_of_closed_subset_open
    ((hC.preimage continuous_subtypeVal).isCompact.image hc).isClosed
    ((hU.isClosed_compl.preimage continuous_subtypeVal).isCompact.image hc).isClosed.isOpen_compl hd
  let D : Set E := ConnectedComponents.mk ⁻¹' W
  have hD : IsClopen D := hW.preimage hc
  have hi := hE.isClosedEmbedding_subtypeVal.isClosedMap
  have hA := hi D hD.isClosed
  refine ⟨v '' D, hA, fun x hx ↦ ⟨⟨x, hCE hx⟩, hCW ⟨⟨x, hCE hx⟩, hx, rfl⟩, rfl⟩, ?_, ?_, ?_⟩
  · rintro _ ⟨z, _, rfl⟩
    exact z.property
  · rintro _ ⟨z, hz, rfl⟩
    by_contra h
    exact hWU hz ⟨z, h, rfl⟩
  · rw [hA.frontier_eq, hE.frontier_eq]
    rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
    refine ⟨z.property, fun he ↦ hn ?_⟩
    have ho := isOpen_interior (s := E) |>.inter (hi Dᶜ hD.compl.isClosed).isOpen_compl
    refine interior_maximal ?_ ho ?_
    · rintro x ⟨hx, hxn⟩
      refine ⟨⟨x, interior_subset hx⟩, ?_, rfl⟩
      exact of_not_not fun h ↦ hxn ⟨⟨x, interior_subset hx⟩, h, rfl⟩
    · exact ⟨he, fun ⟨y, hy, heq⟩ ↦ hy (Subtype.val_injective heq ▸ hz)⟩

private theorem disjoint_expansions (hn : HasNestedSubcontinua X)
    {E F C D : Set X} (hE : IsClosed E) (hF : IsClosed F) (hC : IsClosed C) (hD : IsClosed D)
    (hCE : C ⊆ E) (hDF : D ⊆ F) (hCF : Disjoint C F) (hDE : Disjoint D E) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧ C ⊆ A ∧ D ⊆ B ∧
      A ⊆ E ∧ B ⊆ F ∧ frontier A ⊆ frontier E ∧ frontier B ⊆ frontier F := by
  have hs : Disjoint (saturation E C) (saturation F D) := by
    rw [disjoint_left]
    intro x hx hy
    obtain ⟨K, hk, hkc, hxk, hke, a, ha, hac⟩ := continuum_of_mem_saturation hE hx
    obtain ⟨L, hl, hlc, hxl, hlf, b, hb, hbd⟩ := continuum_of_mem_saturation hF hy
    rcases hn K L hk hkc hl hlc ⟨x, hxk, hxl⟩ with h | h
    · exact hCF.notMem_of_mem_left hac (hlf (h ha))
    · exact hDE.notMem_of_mem_left hbd (hke (h hb))
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := normal_separation
    (saturation_closed hE hC) (saturation_closed hF hD) hs
  obtain ⟨A, hA, hca, hae, hau, hfa⟩ := expand_saturation hE hC hCE hU hu
  obtain ⟨B, hB, hdb, hbf, hbv, hfb⟩ := expand_saturation hF hD hDF hV hv
  exact ⟨A, B, hA, hB, hd.mono hau hbv, hca, hdb, hae, hbf, hfa, hfb⟩

/-- To pass a fold whose upper and lower turning values are `c` and `d`,
mark the two outer regions and move the real coordinate by at most `δ`.
On the two boundaries this adjusted coordinate requests the appropriate endpoint. -/
theorem fold_regions (hn : HasNestedSubcontinua X) {f : X → ℝ} (hf : Continuous f)
    {d c δ : ℝ} (hδ : 0 < δ) (hgap : d + δ < c - δ) :
    ∃ (A B : Set X) (p : X → ℝ), IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      Continuous p ∧ (∀ x, |p x - f x| ≤ δ) ∧
      (∀ x, f x ≤ d → x ∈ A ∧ p x ≤ f x) ∧ (∀ x, c ≤ f x → x ∈ B ∧ f x ≤ p x) ∧
      (∀ x ∈ A, f x ≤ c) ∧ (∀ x ∈ B, d ≤ f x) ∧
      (∀ x ∈ frontier A, c ≤ p x) ∧ (∀ x ∈ frontier B, p x ≤ d) := by
  let E := {x | f x ≤ c - δ}
  let F := {x | d + δ ≤ f x}
  have he : IsClosed E := isClosed_le hf continuous_const
  have hh : IsClosed F := isClosed_le continuous_const hf
  have hc : IsClosed {x | f x ≤ d} := isClosed_le hf continuous_const
  have hd : IsClosed {x | c ≤ f x} := isClosed_le continuous_const hf
  obtain ⟨A, B, hA, hB, hdj, hca, hdb, hae, hbf, hfa, hfb⟩ :=
    disjoint_expansions hn he hh hc hd
      (fun x hx ↦ le_trans hx (by linarith : d ≤ c - δ))
      (fun x hx ↦ le_trans (by linarith : d + δ ≤ c) hx)
      (disjoint_left.mpr fun x hx hy ↦
        not_lt_of_ge hx (lt_of_lt_of_le (lt_add_of_pos_right _ hδ) hy))
      (disjoint_left.mpr fun x hx hy ↦ not_lt_of_ge hx (lt_of_le_of_lt hy (sub_lt_self _ hδ)))
  obtain ⟨u, hu, hv, hw⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_le hf (continuous_const (y := d + δ)))
    (isClosed_le (continuous_const (y := c - δ)) hf)
    (disjoint_left.mpr fun x hx hy ↦ not_le_of_gt hgap (le_trans hy hx))
  let p := fun x ↦ f x + (2 * u x - 1) * δ
  have hlo (x) (hx : f x ≤ d + δ) : p x = f x - δ := by
    have h : u x = 0 := hu hx
    dsimp only [p]
    rw [h]
    ring
  have hhi (x) (hx : c - δ ≤ f x) : p x = f x + δ := by
    have h : u x = 1 := hv hx
    dsimp only [p]
    rw [h]
    ring
  refine ⟨A, B, p, hA, hB, hdj, by unfold p; fun_prop, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x
    dsimp only [p]
    rw [abs_le]
    constructor <;> nlinarith [(hw x).1, (hw x).2]
  · intro x hx
    exact ⟨hca hx, (hlo x (by linarith)).le.trans (sub_le_self _ hδ.le)⟩
  · intro x hx
    exact ⟨hdb hx, (le_add_of_nonneg_right hδ.le).trans (hhi x (by linarith)).ge⟩
  · exact fun x hx ↦ (show f x ≤ c - δ from hae hx).trans (sub_le_self _ hδ.le)
  · exact fun x hx ↦ (le_add_of_nonneg_right hδ.le).trans (hbf hx)
  · intro x hx
    have hx' : c - δ ≤ f x := by
      by_contra! h
      exact (hfa hx).2 (interior_maximal (fun _ hy ↦ le_of_lt hy)
        (isOpen_lt hf continuous_const) h)
    rw [hhi x hx']
    linarith
  · intro x hx
    have hx' : f x ≤ d + δ := by
      by_contra! h
      exact (hfb hx).2 (interior_maximal (fun _ hy ↦ le_of_lt hy)
        (isOpen_lt continuous_const hf) h)
    rw [hlo x hx']
    linarith

end TopologyByExample.OpenProblems.Bellamy

end
end
end _Consolidated_004

-- Source: TbeOp0930/Position.lean
section _Consolidated_005

/-!
# General position in finite cubes

Represent a point of an `m`-cube in homogeneous coordinates with first
coordinate one. Independence of at most `m + 1` such vectors suffices to
recover the coefficients of two convex combinations with combined support
of that size.

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology unitInterval
namespace TopologyByExample.OpenProblems.Bellamy

open TopologyByExample.ArcLike
open Module

variable {ι : Type*} {m : ℕ}

private abbrev Space (m : ℕ) := ℝ × (Fin m → ℝ)

private theorem avoid_spans [Finite ι] (v : ι → Space m) {U : Set (Space m)} (ho : IsOpen U)
    (hne : U.Nonempty) :
    ∃ z ∈ U, ∀ S : Set ι, S.ncard ≤ m → z ∉ Submodule.span ℝ (v '' S) := by
  classical
  let J := {S : Set ι // S.ncard ≤ m}
  let W (s : J) := Submodule.span ℝ (v '' s.val)
  have hd (s : J) : Dense ((W s : Set (Space m))ᶜ) := by
    rw [← interior_eq_empty_iff_dense_compl]
    by_contra! he
    have hw := (W s).eq_top_of_nonempty_interior' he
    have hle : finrank ℝ (W s) ≤ m :=
      (finrank_span_le_ncard _ ((toFinite s.val).image v)).trans
        ((ncard_image_le (toFinite s.val)).trans s.property)
    rw [hw, finrank_top, finrank_prod, finrank_self, finrank_pi, Fintype.card_fin] at hle
    omega
  have h := dense_iInter_of_isOpen
    (fun s : J ↦ (W s).isClosed_of_finiteDimensional.isOpen_compl) hd
  obtain ⟨z, hz, hm⟩ := h.inter_open_nonempty _ ho hne
  exact ⟨z, hz, fun S hS ↦ mem_iInter.mp hm ⟨S, hS⟩⟩

private theorem choose_vertex [Finite ι] (v : ι → Fin m → ℝ) (a b : Fin m → ℝ)
    (hab : ∀ i, a i < b i) :
    ∃ z : Fin m → ℝ, (∀ i, z i ∈ Ioo (a i) (b i)) ∧
      ∀ S : Set ι, S.ncard ≤ m →
        ((1 : ℝ), z) ∉ Submodule.span ℝ ((fun i ↦ ((1 : ℝ), v i)) '' S) := by
  let U : Set (Space m) := {z | 0 < z.1} ∩
    ⋂ i, {z | a i * z.1 < z.2 i} ∩ {z | z.2 i < b i * z.1}
  have ho : IsOpen U := by
    apply (isOpen_lt continuous_const continuous_fst).inter
    apply isOpen_iInter_of_finite
    intro i
    apply IsOpen.inter <;> apply isOpen_lt <;> fun_prop
  have hne : U.Nonempty := by
    choose c hc using fun i ↦ exists_between (hab i)
    refine ⟨(1, c), (show (0 : ℝ) < 1 from zero_lt_one), mem_iInter.mpr ?_⟩
    intro i
    simpa only [mem_inter_iff, mem_ofPred_eq, mul_one] using hc i
  obtain ⟨z, ⟨hz, hu⟩, hav⟩ := avoid_spans (fun i ↦ ((1 : ℝ), v i)) ho hne
  change 0 < z.1 at hz
  let w := fun i ↦ z.2 i / z.1
  refine ⟨w, ?_, ?_⟩
  · intro i
    obtain ⟨h, h'⟩ := mem_iInter.mp hu i
    exact ⟨(lt_div_iff₀ hz).mpr h, (div_lt_iff₀ hz).mpr h'⟩
  · intro S hs he
    have hh : z.1 • ((1 : ℝ), w) = z := by
      ext i
      · simp only [Prod.smul_mk, smul_eq_mul, mul_one]
      · simp only [Prod.smul_mk, smul_eq_mul, mul_one, Pi.smul_apply, mul_div_cancel₀ _ hz.ne', w]
    apply hav S hs
    exact hh ▸ (Submodule.span ℝ _).smul_mem z.1 he

private theorem choose_vertices [Finite ι] (a b : ι → Fin m → ℝ)
    (hab : ∀ t i, a t i < b t i) (T : Set ι) :
    ∃ v : ι → Fin m → ℝ, (∀ t ∈ T, ∀ i, v t i ∈ Ioo (a t i) (b t i)) ∧
      ∀ S ⊆ T, S.ncard ≤ m + 1 → LinearIndepOn ℝ (fun t ↦ ((1 : ℝ), v t)) S := by
  classical
  induction T, toFinite T using Set.Finite.induction_on with
  | empty =>
    refine ⟨0, by simp, fun S h _ ↦ ?_⟩
    rw [subset_empty_iff.mp h]
    exact linearIndepOn_empty _ _
  | @insert t T ht _ ih =>
    obtain ⟨v, hv, hli⟩ := ih
    obtain ⟨z, hz, hav⟩ := choose_vertex v (a t) (b t) (hab t)
    let w := update v t z
    have he : EqOn (fun j ↦ ((1 : ℝ), v j)) (fun j ↦ ((1 : ℝ), w j)) T := by
      intro j hj
      simp [w, update_of_ne (show j ≠ t by rintro rfl; exact ht hj)]
    refine ⟨w, ?_, ?_⟩
    · intro j hj i
      rcases mem_insert_iff.mp hj with rfl | hj'
      · simpa [w] using hz i
      · simpa [w, update_of_ne (show j ≠ t by rintro rfl; exact ht hj')] using hv j hj' i
    · intro S hs hc
      have hst := sdiff_singleton_subset_iff.mpr hs
      by_cases ht' : t ∈ S
      · have hcard : (S \ {t}).ncard ≤ m := by
          rw [ncard_sdiff_singleton_of_mem ht']
          omega
        have hl := (hli _ hst (by omega)).congr (he.mono hst)
        have hi : ((1 : ℝ), w t) ∉
            Submodule.span ℝ ((fun j ↦ ((1 : ℝ), w j)) '' (S \ {t})) := by
          rw [← (he.mono hst).image_eq]
          simpa [w] using hav _ hcard
        simpa only [insert_sdiff_singleton, insert_eq_of_mem ht'] using hl.insert hi
      · have hST : S ⊆ T := fun j hj ↦ (mem_insert_iff.mp (hs hj)).resolve_left
          (by rintro rfl; exact ht' hj)
        exact (hli S hST hc).congr (he.mono hST)

variable {X : Type*} [MetricSpace X] {n : ℕ}

private theorem barycentric_fibers [Fintype ι] (hm : 2 * n + 1 ≤ m)
    {V : ι → Set X} (hord : ∀ x, {t | x ∈ V t}.ncard ≤ n + 1)
    {ρ : PartitionOfUnity ι X univ} (hρ : ρ.IsSubordinate V)
    (v : ι → Fin m → ℝ)
    (hli : ∀ S : Set ι, S.ncard ≤ m + 1 → LinearIndepOn ℝ (fun t ↦ ((1 : ℝ), v t)) S)
    {x y : X} (he : ∀ i, ∑ t, ρ t x * v t i = ∑ t, ρ t y * v t i) :
    ∃ t, x ∈ V t ∧ y ∈ V t := by
  classical
  let S := {t | x ∈ V t} ∪ {t | y ∈ V t}
  have hc : S.ncard ≤ m + 1 :=
    (ncard_union_le _ _).trans ((add_le_add (hord x) (hord y)).trans (by omega))
  let w := fun t ↦ ((1 : ℝ), v t)
  have h : LinearIndepOn ℝ w (S.toFinset : Set ι) := by
    rw [coe_toFinset]
    exact hli S hc
  have hs (z : X) : ∑ t, ρ t z = 1 := by
    simpa only [finsum_eq_sum_of_fintype] using ρ.sum_eq_one (mem_univ z)
  have hmem (z t) (hz : ρ t z ≠ 0) : z ∈ V t := hρ t (subset_tsupport _ hz)
  have hz : ∑ t ∈ S.toFinset, (ρ t x - ρ t y) • w t = 0 := by
    rw [Finset.sum_subset (Finset.subset_univ _) ?_, show
        ∑ t, (ρ t x - ρ t y) • w t = ∑ t, ρ t x • w t - ∑ t, ρ t y • w t by
          simp only [sub_smul, Finset.sum_sub_distrib]]
    · apply sub_eq_zero.mpr
      ext i
      · simp only [Prod.fst_sum, Prod.smul_fst, w, smul_eq_mul, mul_one, hs]
      · simpa only [Prod.snd_sum, Finset.sum_apply, Prod.smul_snd, Pi.smul_apply,
          w, smul_eq_mul] using he i
    · intro t _ ht
      have hx : ρ t x = 0 :=
        by_contra fun hn ↦ ht (mem_toFinset.mpr (Or.inl (hmem _ _ hn)))
      have hy : ρ t y = 0 :=
        by_contra fun hn ↦ ht (mem_toFinset.mpr (Or.inr (hmem _ _ hn)))
      rw [hx, hy, sub_self, zero_smul]
  obtain ⟨t, ht⟩ := ρ.exists_pos (mem_univ x)
  have hx := hmem x t ht.ne'
  have hxy : ρ t x = ρ t y := sub_eq_zero.mp
    (linearIndepOn_finset_iff.mp h _ hz t (mem_toFinset.mpr (Or.inl hx)))
  exact ⟨t, hx, hmem y t (hxy ▸ ht.ne')⟩

variable [CompactSpace X] {ε η : ℝ}

private theorem fine_cover (hd : CoveringDimLe n X) (f : C(X, Fin m → I))
    (hε : 0 < ε) (hη : 0 < η) :
    ∃ (k : ℕ) (V : Fin k → Set X) (u : Fin k → Fin m → I),
      (∀ t, IsOpen (V t)) ∧ (⋃ t, V t) = univ ∧
      (∀ x, {t | x ∈ V t}.ncard ≤ n + 1) ∧
      (∀ t, ∀ x ∈ V t, dist (f x) (u t) < η) ∧
      ∀ t, ∀ x ∈ V t, ∀ y ∈ V t, dist x y < ε := by
  classical
  let U (z : X) := Metric.ball z (ε / 2) ∩ f ⁻¹' Metric.ball (f z) η
  have ho (z) : IsOpen (U z) :=
    Metric.isOpen_ball.inter (Metric.isOpen_ball.preimage f.continuous)
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, Metric.mem_ball_self (half_pos hε), Metric.mem_ball_self hη⟩)
  let e := Fintype.equivFin T
  let z := fun j ↦ (e.symm j).val
  have hcover : (⋃ j, U (z j)) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hT (mem_univ x))
    exact mem_iUnion.mpr ⟨e ⟨y, hy⟩, by simpa only [z, Equiv.symm_apply_apply] using hxy⟩
  obtain ⟨k, V, hv, hc, hm⟩ := hd _ (fun j ↦ U (z j)) (fun j ↦ ho _) hcover
  choose j hj using fun t ↦ (hv t).2
  refine ⟨k, V, fun t ↦ f (z (j t)), fun t ↦ (hv t).1, hc, hm, fun t x hx ↦ (hj t hx).2, ?_⟩
  intro t x hx y hy
  have h₁ := Metric.mem_ball.mp (hj t hx).1
  have h₂ := Metric.mem_ball.mp (hj t hy).1
  exact (dist_triangle_right x y (z (j t))).trans_lt (by linarith)

/-- A compact metric space of covering dimension at most `n` admits arbitrarily
small uniform perturbations of maps into the `m`-cube whose fibers have mesh
below any given positive bound, provided `m ≥ 2 * n + 1`. -/
theorem approximate_small_fibers (hd : CoveringDimLe n X) (hm : 2 * n + 1 ≤ m)
    (f : C(X, Fin m → I)) (hε : 0 < ε) (hη : 0 < η) :
    ∃ g : C(X, Fin m → I), HasSmallFibers g ε ∧ dist g f < η := by
  classical
  let δ := η / 3
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨k, V, u, ho, hc, hord, hclose, hmesh⟩ := fine_cover hd f hε hδ
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ V ho hc.ge
  have hsum (x : X) : ∑ t, ρ t x = 1 := by
    simpa only [finsum_eq_sum_of_fintype] using ρ.sum_eq_one (mem_univ x)
  let a := fun t i ↦ max 0 ((u t i : ℝ) - δ)
  let b := fun t i ↦ min 1 ((u t i : ℝ) + δ)
  have hab (t i) : a t i < b t i := by
    apply max_lt <;> apply lt_min <;> linarith [(u t i).property.1, (u t i).property.2]
  obtain ⟨v, hv, hli⟩ := choose_vertices a b hab univ
  have hvI (t i) : v t i ∈ I := by
    have h := hv t (mem_univ _) i
    exact ⟨(le_max_left _ _).trans h.1.le, h.2.le.trans (min_le_left _ _)⟩
  let G := fun x i ↦ ∑ t, ρ t x * v t i
  have hG (x i) : G x i ∈ I := by
    constructor
    · exact Finset.sum_nonneg fun t _ ↦ mul_nonneg (ρ.nonneg t x) (hvI t i).1
    · rw [← hsum x]
      exact Finset.sum_le_sum fun t _ ↦ mul_le_of_le_one_right (ρ.nonneg t x) (hvI t i).2
  let g : C(X, Fin m → I) :=
    ⟨fun x i ↦ ⟨G x i, hG x i⟩, continuous_pi fun i ↦
      (continuous_finsetSum _ fun t _ ↦ (ρ t).continuous.mul continuous_const).subtype_mk _⟩
  refine ⟨g, ?_, (ContinuousMap.dist_lt_iff hη).mpr ?_⟩
  · intro x y hxy
    have he (i) : G x i = G y i := congrArg Subtype.val (congrFun hxy i)
    obtain ⟨t, hx, hy⟩ := barycentric_fibers hm hord hρ v
      (fun S ↦ hli S (subset_univ _)) he
    exact hmesh t x hx y hy
  intro x
  apply (dist_pi_lt_iff hη).mpr
  intro i
  change |G x i - (f x i : ℝ)| < η
  have hbound (t : Fin k) :
      |ρ t x * (v t i - (f x i : ℝ))| ≤ ρ t x * (2 * δ) := by
    by_cases hz : ρ t x = 0
    · simp only [hz, zero_mul, abs_zero, Std.le_refl]
    have hx : x ∈ V t := hρ t (subset_tsupport _ hz)
    have hf : |(f x i : ℝ) - u t i| < δ := (dist_pi_lt_iff hδ).mp (hclose t x hx) i
    have hl := (le_max_right _ _).trans_lt (hv t (mem_univ _) i).1
    have hu := (hv t (mem_univ _) i).2.trans_le (min_le_right _ _)
    rw [abs_mul, abs_of_nonneg (ρ.nonneg t x)]
    apply mul_le_mul_of_nonneg_left _ (ρ.nonneg t x)
    rw [abs_lt] at hf
    rw [abs_le]
    constructor <;> linarith
  calc
    _ = |∑ t, ρ t x * (v t i - (f x i : ℝ))| := by
      simp only [G, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hsum, one_mul]
    _ ≤ ∑ t, |ρ t x * (v t i - (f x i : ℝ))| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ t, ρ t x * (2 * δ) := Finset.sum_le_sum fun t _ ↦ hbound t
    _ = 2 * δ := by rw [← Finset.sum_mul, hsum, one_mul]
    _ < η := by dsimp [δ]; linarith

end TopologyByExample.OpenProblems.Bellamy

end
end
end _Consolidated_005

-- Source: TbeOp1205/Continuum.lean
section _Consolidated_006

/-!
# A double `sin (1/x)` continuum is chainable

The plane continuum `doubleSine ⊆ ℝ × ℝ` is the union of the graph of
`u t = (1 + cos (2π / t)) / 2` over `(0, 1]`, its point reflection through the origin, and the
segment `{0} × [-1, 1]`. We prove that it is a chainable metric continuum in the sense of
`IsChainableContinuum`: it is compact (closed and bounded), connected (each oscillating branch
accumulates on half of the segment), nondegenerate, and for every `ε > 0` it admits a continuous
surjection onto `[0, 1]` whose fibres have diameter less than `ε`.

The `ε`-map is pasted from three pieces: on `|x| ≤ δ` it records the height, and on `x ≥ δ`
(resp. `x ≤ -δ`) an affine function of `x`. Since `u δ = 1` for `δ = 1 / m`, the pieces agree on
the seams; we write the pasted map as a single formula (`epsMap`).

The example and argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. It has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1205

/-- The oscillating height `u t = (1 + cos (2π / t)) / 2`, with values in `[0, 1]`. -/
noncomputable def u (t : ℝ) : ℝ := (1 + cos (2 * π / t)) / 2

theorem u_nonneg (t : ℝ) : 0 ≤ u t := by
  unfold u; linarith [neg_one_le_cos (2 * π / t)]

theorem u_le_one (t : ℝ) : u t ≤ 1 := by
  unfold u; linarith [cos_le_one (2 * π / t)]

theorem u_one_div_nat (m : ℕ) : u (1 / m) = 1 := by
  unfold u
  rw [div_div_eq_mul_div, div_one, show 2 * π * (m : ℝ) = m * (2 * π) by ring,
    cos_nat_mul_two_pi]
  norm_num

theorem u_one_div_half (m : ℕ) : u (1 / (m + 1 / 2)) = 0 := by
  unfold u
  rw [div_div_eq_mul_div, div_one,
    show 2 * π * ((m : ℝ) + 1 / 2) = π + m * (2 * π) by ring, cos_add_nat_mul_two_pi, cos_pi]
  norm_num

theorem continuousAt_u {t : ℝ} (ht : t ≠ 0) : ContinuousAt u t := by
  unfold u
  fun_prop (disch := exact ht)

/-- The double `sin (1/x)` continuum: the graph of `u` over `(0, 1]`, the graph of
`x ↦ -u (-x)` over `[-1, 0)` and the segment `{0} × [-1, 1]`. -/
def doubleSine : Set (ℝ × ℝ) :=
  {p | p.1 ∈ Icc (-1) 1 ∧ p.2 ∈ Icc (-1) 1 ∧ (0 < p.1 → p.2 = u p.1) ∧
    (p.1 < 0 → p.2 = -u (-p.1))}

theorem isClosed_doubleSine : IsClosed doubleSine := by
  have h1 : IsClosed {p : ℝ × ℝ | 0 < p.1 → p.2 = u p.1} := by
    rw [← isOpen_compl_iff]
    have : {p : ℝ × ℝ | 0 < p.1 → p.2 = u p.1}ᶜ =
        {p : ℝ × ℝ | 0 < p.1} ∩ (fun p : ℝ × ℝ => p.2 - u p.1) ⁻¹' {0}ᶜ := by
      ext p; simp only [mem_compl_iff, mem_ofPred_eq, not_imp, preimage_compl, mem_inter_iff,
          mem_preimage, mem_singleton_iff, sub_eq_zero]
    rw [this]
    refine ContinuousOn.isOpen_inter_preimage ?_ (isOpen_lt continuous_const continuous_fst)
      isOpen_compl_singleton
    intro p hp
    exact (continuous_snd.continuousAt.sub
      ((continuousAt_u (ne_of_gt hp)).comp continuous_fst.continuousAt)).continuousWithinAt
  have h2 : IsClosed {p : ℝ × ℝ | p.1 < 0 → p.2 = -u (-p.1)} := by
    rw [← isOpen_compl_iff]
    have : {p : ℝ × ℝ | p.1 < 0 → p.2 = -u (-p.1)}ᶜ =
        {p : ℝ × ℝ | p.1 < 0} ∩ (fun p : ℝ × ℝ => p.2 + u (-p.1)) ⁻¹' {0}ᶜ := by
      ext p; simp only [mem_compl_iff, mem_ofPred_eq, not_imp, preimage_compl, mem_inter_iff,
          mem_preimage, mem_singleton_iff, add_eq_zero_iff_eq_neg]
    rw [this]
    refine ContinuousOn.isOpen_inter_preimage ?_ (isOpen_lt continuous_fst continuous_const)
      isOpen_compl_singleton
    intro p hp
    have hp' : -p.1 ≠ 0 := by have : p.1 < 0 := hp; linarith
    exact (continuous_snd.continuousAt.add ((continuousAt_u hp').comp
      (f := fun q : ℝ × ℝ => -q.1) (x := p) (by fun_prop))).continuousWithinAt
  exact (isClosed_Icc.preimage continuous_fst).inter
    ((isClosed_Icc.preimage continuous_snd).inter (h1.inter h2))

theorem isCompact_doubleSine : IsCompact doubleSine :=
  (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset isClosed_doubleSine
    fun _ hp => ⟨hp.1, hp.2.1⟩

/-- Every height `h ∈ [0, 1]` is attained by `u` along a sequence of parameters tending
to `0`. -/
theorem exists_seq {h : ℝ} (h0 : 0 ≤ h) (h1 : h ≤ 1) :
    ∃ t : ℕ → ℝ, Tendsto t atTop (𝓝 0) ∧ ∀ n, t n ∈ Ioc 0 1 ∧ u (t n) = h := by
  set θ := arccos (2 * h - 1) / (2 * π) with hθdef
  have hθ : 0 ≤ θ := div_nonneg (arccos_nonneg _) (by positivity)
  refine ⟨fun n => 1 / ((n : ℝ) + 1 + θ), ?_, fun n => ⟨⟨by positivity, ?_⟩, ?_⟩⟩
  · simp only [one_div]
    exact tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_right atTop θ
      (tendsto_atTop_add_const_right atTop (1 : ℝ) tendsto_natCast_atTop_atTop))
  · rw [div_le_one (by positivity)]
    have : (0 : ℝ) ≤ n := n.cast_nonneg
    linarith
  · unfold u
    rw [div_div_eq_mul_div, div_one,
      show 2 * π * ((n : ℝ) + 1 + θ) = arccos (2 * h - 1) + ((n + 1 : ℕ) : ℝ) * (2 * π) by
        rw [hθdef]; push_cast; field_simp; ring,
      cos_add_nat_mul_two_pi, cos_arccos (by linarith) (by linarith)]
    ring

/-- The right branch: the graph of `u` over `(0, 1]`. -/
noncomputable def rightBranch : Set (ℝ × ℝ) := (fun t => (t, u t)) '' Ioc 0 1

/-- The left branch: the reflection of `rightBranch` through the origin. -/
noncomputable def leftBranch : Set (ℝ × ℝ) := (fun t => (-t, -u t)) '' Ioc 0 1

theorem continuousOn_branch : ContinuousOn u (Ioc 0 1) :=
  fun _ ht => (continuousAt_u (ne_of_gt ht.1)).continuousWithinAt

theorem isPreconnected_rightPart :
    IsPreconnected (rightBranch ∪ (fun y => ((0 : ℝ), y)) '' Icc 0 1) := by
  have hR : IsPreconnected rightBranch :=
    isPreconnected_Ioc.image _ (continuousOn_id.prodMk continuousOn_branch)
  refine hR.subset_closure subset_union_left (union_subset subset_closure ?_)
  rintro _ ⟨h, ⟨h0, h1⟩, rfl⟩
  obtain ⟨t, ht, htu⟩ := exists_seq h0 h1
  refine mem_closure_of_tendsto (f := fun n => (t n, u (t n))) (b := atTop) ?_
    (Eventually.of_forall fun n => ⟨t n, (htu n).1, rfl⟩)
  simp only [fun n => (htu n).2]
  exact ht.prodMk_nhds tendsto_const_nhds

theorem isPreconnected_leftPart :
    IsPreconnected (leftBranch ∪ (fun y => ((0 : ℝ), y)) '' Icc (-1) 0) := by
  have hL : IsPreconnected leftBranch :=
    isPreconnected_Ioc.image _ (continuousOn_id.neg.prodMk continuousOn_branch.neg)
  refine hL.subset_closure subset_union_left (union_subset subset_closure ?_)
  rintro _ ⟨h, ⟨h0, h1⟩, rfl⟩
  obtain ⟨t, ht, htu⟩ := exists_seq (h := -h) (by linarith) (by linarith)
  refine mem_closure_of_tendsto (f := fun n => (-t n, -u (t n))) (b := atTop) ?_
    (Eventually.of_forall fun n => ⟨t n, (htu n).1, rfl⟩)
  simp only [fun n => (htu n).2, neg_neg]
  simpa only [neg_zero] using ht.neg.prodMk_nhds tendsto_const_nhds

theorem doubleSine_eq : doubleSine = (rightBranch ∪ (fun y => ((0 : ℝ), y)) '' Icc 0 1) ∪
    (leftBranch ∪ (fun y => ((0 : ℝ), y)) '' Icc (-1) 0) := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨⟨hx0, hx1⟩, ⟨hy0, hy1⟩, hR, hL⟩
    simp only at hx0 hx1 hy0 hy1 hR hL
    rcases lt_trichotomy x 0 with hx | rfl | hx
    · refine Or.inr (Or.inl ⟨-x, ⟨by linarith, by linarith⟩, ?_⟩)
      simp only [neg_neg, hL hx]
    · rcases le_total 0 y with hy | hy
      · exact Or.inl (Or.inr ⟨y, ⟨hy, hy1⟩, rfl⟩)
      · exact Or.inr (Or.inr ⟨y, ⟨hy0, hy⟩, rfl⟩)
    · exact Or.inl (Or.inl ⟨x, ⟨hx, hx1⟩, by simp [hR hx]⟩)
  · rintro (((⟨t, ⟨ht0, ht1⟩, he⟩ | ⟨t, ⟨ht0, ht1⟩, he⟩)) |
      (⟨t, ⟨ht0, ht1⟩, he⟩ | ⟨t, ⟨ht0, ht1⟩, he⟩)) <;>
      simp only [Prod.mk.injEq] at he <;> obtain ⟨rfl, rfl⟩ := he
    · exact ⟨⟨by linarith, ht1⟩, ⟨by linarith [u_nonneg t], u_le_one t⟩, fun _ => rfl,
        fun h => absurd h (by linarith)⟩
    · exact ⟨⟨by norm_num, by norm_num⟩, ⟨by linarith, ht1⟩, fun h => absurd h (by simp),
        fun h => absurd h (by simp)⟩
    · exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith [u_le_one t], by linarith [u_nonneg t]⟩,
        fun h => absurd h (by linarith), fun _ => by simp⟩
    · exact ⟨⟨by norm_num, by norm_num⟩, ⟨ht0, by linarith⟩, fun h => absurd h (by simp),
        fun h => absurd h (by simp)⟩

theorem zero_mem_doubleSine : ((0 : ℝ), (0 : ℝ)) ∈ doubleSine :=
  ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩, fun h => absurd h (by simp),
    fun h => absurd h (by simp)⟩

theorem isConnected_doubleSine : IsConnected doubleSine := by
  refine ⟨⟨_, zero_mem_doubleSine⟩, ?_⟩
  rw [doubleSine_eq]
  exact IsPreconnected.union ((0 : ℝ), (0 : ℝ)) (Or.inr ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩)
    (Or.inr ⟨0, ⟨by norm_num, le_rfl⟩, rfl⟩) isPreconnected_rightPart isPreconnected_leftPart

/-- The pasted `ε`-map with parameter `δ`, before rescaling: on `doubleSine` it is the height on
`|x| ≤ δ`, `1 + (x - δ) / (1 - δ)` on `x ≥ δ` and `-1 + (x + δ) / (1 - δ)` on `x ≤ -δ`. -/
noncomputable def epsMap (δ : ℝ) (p : ℝ × ℝ) : ℝ :=
  p.2 + (1 - u (max p.1 δ)) - (1 - u (-min p.1 (-δ))) + (max p.1 δ - δ) / (1 - δ) +
    (min p.1 (-δ) + δ) / (1 - δ)

theorem continuous_epsMap {δ : ℝ} (hδ : 0 < δ) : Continuous (epsMap δ) := by
  have h1 : Continuous fun p : ℝ × ℝ => u (max p.1 δ) :=
    continuous_iff_continuousAt.2 fun p =>
      (continuousAt_u (ne_of_gt (lt_of_lt_of_le hδ (le_max_right p.1 _)))).comp
        (f := fun q : ℝ × ℝ => max q.1 δ) (x := p) (by fun_prop)
  have h2 : Continuous fun p : ℝ × ℝ => u (-min p.1 (-δ)) :=
    continuous_iff_continuousAt.2 fun p =>
      (continuousAt_u (ne_of_gt (lt_of_lt_of_le hδ
        (by linarith [min_le_right p.1 (-δ)])))).comp
        (f := fun q : ℝ × ℝ => -min q.1 (-δ)) (x := p) (by fun_prop)
  unfold epsMap
  fun_prop

section Pieces

variable {m : ℕ} {p : ℝ × ℝ}

theorem epsMap_mid (h1 : -(1 / (m : ℝ)) ≤ p.1) (h2 : p.1 ≤ 1 / m) :
    epsMap (1 / m) p = p.2 := by
  unfold epsMap
  rw [max_eq_right h2, min_eq_right h1, neg_neg, u_one_div_nat]
  ring

theorem epsMap_right (hp : p ∈ doubleSine) (h : 1 / (m : ℝ) < p.1) :
    epsMap (1 / m) p = 1 + (p.1 - 1 / m) / (1 - 1 / m) := by
  have hδ : (0 : ℝ) ≤ 1 / m := by positivity
  unfold epsMap
  rw [max_eq_left h.le, min_eq_right (by linarith), neg_neg, u_one_div_nat,
    hp.2.2.1 (by linarith)]
  ring

theorem epsMap_left (hp : p ∈ doubleSine) (h : p.1 < -(1 / (m : ℝ))) :
    epsMap (1 / m) p = -1 + (p.1 + 1 / m) / (1 - 1 / m) := by
  have hδ : (0 : ℝ) ≤ 1 / m := by positivity
  unfold epsMap
  rw [max_eq_right (by linarith), min_eq_left h.le, u_one_div_nat,
    hp.2.2.2 (by linarith)]
  ring

end Pieces

/-- For every `ε > 0` the double `sin (1/x)` continuum admits a continuous surjection onto
`[0, 1]` all of whose fibres have diameter less than `ε`. -/
theorem exists_epsMap (ε : ℝ) (hε : 0 < ε) :
    ∃ f : doubleSine → Set.Icc (0 : ℝ) 1, Continuous f ∧ Function.Surjective f ∧
      ∀ y : Set.Icc (0 : ℝ) 1, ∀ x₁ x₂ : doubleSine, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε := by
  obtain ⟨m, hm⟩ := exists_nat_gt (max 2 (2 / ε))
  have hm2 : (2 : ℝ) < m := lt_of_le_of_lt (le_max_left _ _) hm
  have hmε : 2 / ε < m := lt_of_le_of_lt (le_max_right _ _) hm
  set δ : ℝ := 1 / m with hδdef
  have hm0 : (0 : ℝ) < m := by linarith
  have hδ0 : 0 < δ := by positivity
  have hδ1 : δ < 1 / 2 := by
    rw [hδdef, div_lt_div_iff₀ hm0 (by norm_num)]; linarith
  have h2δ : 2 * δ < ε := by
    rw [div_lt_iff₀ hε] at hmε
    rw [hδdef, ← lt_div_iff₀' (by norm_num : (0 : ℝ) < 2), div_lt_iff₀ hm0]
    linarith
  have h1δ : 0 < 1 - δ := by linarith
  -- value ranges of the three pieces
  have hmid : ∀ p ∈ doubleSine, -δ ≤ p.1 → p.1 ≤ δ → epsMap δ p = p.2 :=
    fun _ _ h1 h2 => epsMap_mid h1 h2
  have hright : ∀ p ∈ doubleSine, δ < p.1 →
      epsMap δ p = 1 + (p.1 - δ) / (1 - δ) ∧ 1 < epsMap δ p ∧ epsMap δ p ≤ 2 := by
    intro p hp h
    have he := epsMap_right hp h
    rw [← hδdef] at he
    refine ⟨he, ?_, ?_⟩ <;> rw [he]
    · have : 0 < (p.1 - δ) / (1 - δ) := div_pos (by linarith) h1δ
      linarith
    · have : (p.1 - δ) / (1 - δ) ≤ 1 := (div_le_one h1δ).2 (by linarith [hp.1.2])
      linarith
  have hleft : ∀ p ∈ doubleSine, p.1 < -δ →
      epsMap δ p = -1 + (p.1 + δ) / (1 - δ) ∧ epsMap δ p < -1 ∧ -2 ≤ epsMap δ p := by
    intro p hp h
    have he := epsMap_left hp h
    rw [← hδdef] at he
    refine ⟨he, ?_, ?_⟩ <;> rw [he]
    · have : (p.1 + δ) / (1 - δ) < 0 := div_neg_of_neg_of_pos (by linarith) h1δ
      linarith
    · have : -1 ≤ (p.1 + δ) / (1 - δ) := by
        rw [le_div_iff₀ h1δ]; linarith [hp.1.1]
      linarith
  have hbound : ∀ p ∈ doubleSine, -2 ≤ epsMap δ p ∧ epsMap δ p ≤ 2 := by
    intro p hp
    rcases lt_or_ge δ p.1 with h | h
    · obtain ⟨-, h1, h2⟩ := hright p hp h; exact ⟨by linarith, h2⟩
    rcases lt_or_ge p.1 (-δ) with h' | h'
    · obtain ⟨-, h1, h2⟩ := hleft p hp h'; exact ⟨h2, by linarith⟩
    rw [hmid p hp h' h]
    exact ⟨by linarith [hp.2.1.1], by linarith [hp.2.1.2]⟩
  let f : doubleSine → Set.Icc (0 : ℝ) 1 := fun p =>
    ⟨(epsMap δ p.val + 2) / 4, by linarith [(hbound p.val p.property).1],
      by linarith [(hbound p.val p.property).2]⟩
  refine ⟨f, ?_, ?_, ?_⟩
  · exact Continuous.subtype_mk
      ((((continuous_epsMap hδ0).comp continuous_subtypeVal).add continuous_const).div_const 4) _
  · rintro ⟨c, hc0, hc1⟩
    have key : ∀ p : doubleSine, epsMap δ p.val = 4 * c - 2 → f p = ⟨c, hc0, hc1⟩ := by
      intro p hp; apply Subtype.ext; simp only [f, hp]; ring
    rcases lt_or_ge (4 * c - 2) 1 with h | h
    · rcases lt_or_ge (4 * c - 2) (-1) with h' | h'
      · -- left branch
        set x := -δ + (4 * c - 2 + 1) * (1 - δ) with hx
        have hxneg : x < -δ := by nlinarith
        have hx1 : -1 ≤ x := by nlinarith
        have hmem : (x, -u (-x)) ∈ doubleSine :=
          ⟨⟨hx1, by linarith⟩, ⟨by linarith [u_le_one (-x)], by linarith [u_nonneg (-x)]⟩,
            fun h => absurd h (by linarith), fun _ => rfl⟩
        refine ⟨⟨_, hmem⟩, key _ ?_⟩
        rw [(hleft _ hmem hxneg).1]
        field_simp
        ring
      · have hmem : ((0 : ℝ), 4 * c - 2) ∈ doubleSine :=
          ⟨⟨by norm_num, by norm_num⟩, ⟨h', h.le⟩, fun h => absurd h (by simp),
            fun h => absurd h (by simp)⟩
        exact ⟨⟨_, hmem⟩, key _ (hmid _ hmem (by simp; linarith) (by simp; linarith))⟩
    · set x := δ + (4 * c - 2 - 1) * (1 - δ) with hx
      rcases eq_or_lt_of_le h with h' | h'
      · have hmem : ((0 : ℝ), 4 * c - 2) ∈ doubleSine :=
          ⟨⟨by norm_num, by norm_num⟩, ⟨by linarith, h'.symm.le⟩, fun h => absurd h (by simp),
            fun h => absurd h (by simp)⟩
        exact ⟨⟨_, hmem⟩, key _ (hmid _ hmem (by simp; linarith) (by simp; linarith))⟩
      have hxpos : δ < x := by nlinarith
      have hx1 : x ≤ 1 := by nlinarith
      have hmem : (x, u x) ∈ doubleSine :=
        ⟨⟨by linarith, hx1⟩, ⟨by linarith [u_nonneg x], u_le_one x⟩, fun _ => rfl,
          fun h => absurd h (by linarith)⟩
      refine ⟨⟨_, hmem⟩, key _ ?_⟩
      rw [(hright _ hmem hxpos).1]
      field_simp
      ring
  · intro y a b ha hb
    have hab : epsMap δ a.val = epsMap δ b.val := by
      have := congrArg Subtype.val (ha.trans hb.symm)
      simp only [f] at this
      linarith
    rw [Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    have ha' := a.property
    have hb' := b.property
    rcases lt_or_ge δ a.val.1 with h1 | h1
    · obtain ⟨ea, ga, -⟩ := hright _ ha' h1
      rcases lt_or_ge δ b.val.1 with h2 | h2
      · obtain ⟨eb, -, -⟩ := hright _ hb' h2
        have hx : a.val.1 = b.val.1 := by
          rw [ea, eb] at hab
          have := (div_left_inj₀ h1δ.ne').1 (by linarith : (a.val.1 - δ) / (1 - δ) =
            (b.val.1 - δ) / (1 - δ))
          linarith
        have hy : a.val.2 = b.val.2 := by
          rw [ha'.2.2.1 (by linarith), hb'.2.2.1 (by linarith), hx]
        rw [hx, hy]; simpa only [sub_self, abs_zero, max_self, gt_iff_lt] using hε
      · rcases lt_or_ge b.val.1 (-δ) with h3 | h3
        · linarith [(hleft _ hb' h3).2.1]
        · linarith [hmid _ hb' h3 h2, hb'.2.1.2]
    rcases lt_or_ge a.val.1 (-δ) with h1' | h1'
    · obtain ⟨ea, ga, -⟩ := hleft _ ha' h1'
      rcases lt_or_ge b.val.1 (-δ) with h2 | h2
      · obtain ⟨eb, -, -⟩ := hleft _ hb' h2
        have hx : a.val.1 = b.val.1 := by
          rw [ea, eb] at hab
          have := (div_left_inj₀ h1δ.ne').1 (by linarith : (a.val.1 + δ) / (1 - δ) =
            (b.val.1 + δ) / (1 - δ))
          linarith
        have hy : a.val.2 = b.val.2 := by
          rw [ha'.2.2.2 (by linarith), hb'.2.2.2 (by linarith), hx]
        rw [hx, hy]; simpa only [sub_self, abs_zero, max_self, gt_iff_lt] using hε
      · rcases lt_or_ge δ b.val.1 with h3 | h3
        · linarith [(hright _ hb' h3).2.1]
        · linarith [hmid _ hb' h2 h3, hb'.2.1.1]
    rcases lt_or_ge δ b.val.1 with h3 | h3
    · linarith [(hright _ hb' h3).2.1, hmid _ ha' h1' h1, ha'.2.1.2]
    rcases lt_or_ge b.val.1 (-δ) with h4 | h4
    · linarith [(hleft _ hb' h4).2.1, hmid _ ha' h1' h1, ha'.2.1.1]
    have hy : a.val.2 = b.val.2 := by rw [← hmid _ ha' h1' h1, ← hmid _ hb' h4 h3, hab]
    rw [hy, sub_self, abs_zero, max_lt_iff]
    exact ⟨by rw [abs_lt]; constructor <;> linarith, hε⟩

/-- The double `sin (1/x)` continuum has at least two points. -/
instance : Nontrivial doubleSine := by
  have h1 : ((0 : ℝ), (1 : ℝ)) ∈ doubleSine :=
    ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩, fun h => absurd h (by simp),
      fun h => absurd h (by simp)⟩
  exact ⟨⟨⟨_, zero_mem_doubleSine⟩, ⟨_, h1⟩, by simp⟩⟩

/-- The double `sin (1/x)` continuum is a chainable metric continuum. -/
theorem isChainableContinuum : OpenProblems.IsChainableContinuum doubleSine := by
  have : CompactSpace doubleSine := isCompact_iff_compactSpace.1 isCompact_doubleSine
  have : ConnectedSpace doubleSine := isConnected_iff_connectedSpace.1 isConnected_doubleSine
  exact ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    exists_epsMap⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1205

end
end _Consolidated_006

-- Source: TbeOp2900/Hyperspace.lean
section _Consolidated_007

/-!
# A perturbation criterion for openness of a hyperspace diameter

Finite internal nets reduce the decrease of diameter to configurations. Adjoining two points
near a diametrical pair increases diameter. Locally connected Vietoris neighborhoods fill
the intervals between these perturbations.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set TopologicalSpace Metric Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

variable {Y : Type} [MetricSpace Y]

private noncomputable def d (K : NonemptyCompacts Y) : ℝ := Metric.diam (K : Set Y)

private theorem diameter_pair (K : NonemptyCompacts Y) :
    ∃ x ∈ K, ∃ y ∈ K, dist x y = d K := by
  obtain ⟨⟨x, y⟩, hxy, hm⟩ := (K.isCompact.prod K.isCompact).exists_isMaxOn
    (K.nonempty.prod K.nonempty) continuous_dist.continuousOn
  refine ⟨x, hxy.1, y, hxy.2, le_antisymm
    (dist_le_diam_of_mem K.isCompact.isBounded hxy.1 hxy.2) ?_⟩
  exact diam_le_of_forall_dist_le dist_nonneg fun a ha b hb ↦ hm (a := (a, b)) ⟨ha, hb⟩

private theorem diam_le_add_dist (K L : NonemptyCompacts Y) :
    d K ≤ d L + 2 * dist K L := by
  obtain ⟨x, hx, y, hy, he⟩ := diameter_pair K
  obtain ⟨a, ha, hxa⟩ := L.isCompact.exists_infDist_eq_dist L.nonempty x
  obtain ⟨b, hb, hyb⟩ := L.isCompact.exists_infDist_eq_dist L.nonempty y
  have h₁ : dist x a ≤ dist K L :=
    hxa ▸ infDist_le_hausdorffDist_of_mem hx (edist_ne_top K L)
  have h₂ : dist y b ≤ dist K L :=
    hyb ▸ infDist_le_hausdorffDist_of_mem hy (edist_ne_top K L)
  have h₃ : dist a b ≤ d L := dist_le_diam_of_mem L.isCompact.isBounded ha hb
  linarith [dist_triangle x a y, dist_triangle_right a y b]

private theorem continuous_d : Continuous (d (Y := Y)) := by
  apply LipschitzWith.continuous (K := 2)
  intro K L
  rw [edist_dist, edist_dist, ← ENNReal.ofReal_coe_nnreal, ← ENNReal.ofReal_mul (by positivity)]
  apply ENNReal.ofReal_le_ofReal
  change dist (d K) (d L) ≤ 2 * dist K L
  rw [Real.dist_eq, abs_sub_le_iff]
  constructor
  · linarith [diam_le_add_dist K L]
  · linarith [diam_le_add_dist L K, dist_comm K L]

private theorem finite_net (K : NonemptyCompacts Y) {ε : ℝ} (he : 0 < ε) :
    ∃ (m : ℕ) (p : Fin (m + 1) → Y), (∀ i, p i ∈ K) ∧ ∀ x ∈ K, ∃ i, dist x (p i) < ε := by
  classical
  obtain ⟨T, hT, hfin, hc⟩ := K.isCompact.finite_cover_balls he
  let := hfin.to_subtype
  obtain ⟨m, ⟨e⟩⟩ := Finite.exists_equiv_fin T
  have h (x) (hx : x ∈ K) : ∃ t : T, dist x t.val < ε := by
    obtain ⟨t, ht, H⟩ := mem_iUnion₂.mp (hc hx)
    exact ⟨⟨t, ht⟩, H⟩
  cases m with
  | zero =>
    obtain ⟨x, hx⟩ := K.nonempty
    obtain ⟨t, _⟩ := h x hx
    exact (e t).elim0
  | succ m =>
    refine ⟨m, fun i ↦ (e.symm i).val, fun i ↦ hT (e.symm i).property, fun x hx ↦ ?_⟩
    obtain ⟨t, ht⟩ := h x hx
    exact ⟨e t, by simpa using ht⟩

private def fromTuple {m : ℕ} (p : Fin (m + 1) → Y) : NonemptyCompacts Y :=
  ⟨⟨range p, (finite_range p).isCompact⟩, range_nonempty p⟩

private theorem nearby_smaller
    (lower : ∀ (m : ℕ) (p : Fin (m + 1) → Y) (ε : ℝ), 0 < ε → 0 < diam (range p) →
      ∃ q : Fin (m + 1) → Y, (∀ i, dist (q i) (p i) < ε) ∧ diam (range q) < diam (range p))
    (K : NonemptyCompacts Y) (hK : 0 < d K) {ε : ℝ} (hε : 0 < ε) :
    ∃ L : NonemptyCompacts Y, dist L K < ε ∧ d L < d K := by
  obtain ⟨m, p, hp, hnet⟩ := finite_net K (show 0 < ε / 3 by positivity)
  have hdist : dist (fromTuple p) K ≤ ε / 3 := by
    apply hausdorffDist_le_of_mem_dist (by positivity)
    · rintro _ ⟨i, rfl⟩
      exact ⟨p i, hp i, (dist_self _).trans_le (by positivity)⟩
    · intro x hx
      obtain ⟨i, hi⟩ := hnet x hx
      exact ⟨p i, ⟨i, rfl⟩, hi.le⟩
  have hle : d (fromTuple p) ≤ d K :=
    diam_mono (by rintro _ ⟨i, rfl⟩; exact hp i) K.isCompact.isBounded
  rcases hle.lt_or_eq with hlt | heq
  · exact ⟨fromTuple p, by linarith, hlt⟩
  · obtain ⟨q, hq, hd⟩ := lower m p (ε / 3) (by positivity)
      (show 0 < d (fromTuple p) from heq.symm ▸ hK)
    have hdist' : dist (fromTuple q) (fromTuple p) ≤ ε / 3 := by
      apply hausdorffDist_le_of_mem_dist (by positivity)
      · rintro _ ⟨i, rfl⟩
        exact ⟨p i, ⟨i, rfl⟩, (hq i).le⟩
      · rintro _ ⟨i, rfl⟩
        exact ⟨q i, ⟨i, rfl⟩, (dist_comm _ _).trans_le (hq i).le⟩
    exact ⟨fromTuple q, by linarith [dist_triangle (fromTuple q) (fromTuple p) K], hd.trans_eq heq⟩

private theorem small_dist [ConnectedSpace Y] (x : Y) {ε : ℝ} (hε : 0 < ε)
    (hD : 0 < diam (univ : Set Y)) : ∃ a : Y, 0 < dist a x ∧ dist a x < ε := by
  obtain ⟨z, hz⟩ : ∃ z, 0 < dist z x := by
    by_contra! h
    apply hD.not_ge
    refine diam_le_of_forall_dist_le le_rfl fun a _ b _ ↦ ?_
    linarith [dist_triangle_right a b x, h a, h b]
  let g := fun z : Y ↦ dist z x
  have h₀ : 0 ∈ range g := ⟨x, dist_self x⟩
  have h₁ : dist z x ∈ range g := ⟨z, rfl⟩
  let r := min (dist z x) (ε / 2)
  have hr : 0 < r := lt_min hz (by positivity)
  obtain ⟨a, ha⟩ := (isPreconnected_range (continuous_id.dist continuous_const)).Icc_subset
    h₀ h₁ (show r ∈ Icc 0 (dist z x) from ⟨hr.le, min_le_left _ _⟩)
  change dist a x = r at ha
  exact ⟨a, ha.symm ▸ hr, ha.symm ▸ (min_le_right _ _).trans_lt (show ε / 2 < ε by linarith)⟩

private theorem nearby_larger [ConnectedSpace Y]
    (upper : ∀ (x y : Y) (ε : ℝ), 0 < ε → 0 < dist x y → dist x y < diam (univ : Set Y) →
      ∃ a b : Y, dist a x < ε ∧ dist b y < ε ∧ dist x y < dist a b)
    (K : NonemptyCompacts Y) (hK : d K < diam (univ : Set Y)) {ε : ℝ} (hε : 0 < ε) :
    ∃ L : NonemptyCompacts Y, dist L K < ε ∧ d K < d L := by
  obtain ⟨x, hx, y, hy, he⟩ := diameter_pair K
  have hε' : 0 < ε / 2 := by positivity
  obtain ⟨a, b, hax, hby, hgt⟩ : ∃ a b : Y, dist a x < ε / 2 ∧ dist b y < ε / 2 ∧
      d K < dist a b := by
    rcases eq_or_lt_of_le (dist_nonneg (x := x) (y := y)) with h | h
    · have hx' : x = y := dist_eq_zero.mp h.symm
      subst y
      obtain ⟨a, ha, ha'⟩ := small_dist x hε' ((h.trans he) ▸ hK)
      exact ⟨a, x, ha', (dist_self x).trans_lt hε', (h.trans he) ▸ ha⟩
    · exact he ▸ upper x y (ε / 2) hε' h (he ▸ hK)
  let L : NonemptyCompacts Y := ⟨⟨insert a (insert b (K : Set Y)),
    (K.isCompact.insert b).insert a⟩,
    insert_nonempty _ _⟩
  have hnear : dist L K ≤ ε / 2 := by
    apply hausdorffDist_le_of_mem_dist hε'.le
    · rintro z (rfl | rfl | hz)
      · exact ⟨x, hx, hax.le⟩
      · exact ⟨y, hy, hby.le⟩
      · exact ⟨z, hz, (dist_self z).trans_le hε'.le⟩
    · intro z hz
      exact ⟨z, Or.inr (Or.inr hz), (dist_self z).trans_le hε'.le⟩
  exact ⟨L, by linarith, hgt.trans_le (dist_le_diam_of_mem L.isCompact.isBounded (Or.inl rfl)
    (Or.inr (Or.inl rfl)))⟩

private def toVietoris (K : NonemptyCompacts Y) : VietorisHyperspace Y :=
  ⟨K, K.isCompact.isClosed, K.nonempty⟩

private theorem continuous_toVietoris : Continuous (toVietoris (Y := Y)) := by
  apply continuous_generateFrom_iff.mpr
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · exact NonemptyCompacts.isOpen_subsets_of_isOpen hU
  · exact NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU

/-- The diameters of the nonempty closed sets of a compact connected metric space fill
the closed interval between zero and the diameter of the space. -/
theorem range_diam_eq_Icc (Y : Type) [MetricSpace Y] [CompactSpace Y] [ConnectedSpace Y] :
    range (fun F : VietorisHyperspace Y ↦ diam F.val) = Icc 0 (diam (univ : Set Y)) := by
  apply le_antisymm
  · rintro _ ⟨F, rfl⟩
    exact ⟨diam_nonneg, diam_mono (subset_univ _) isCompact_univ.isBounded⟩
  · have hI := isPreconnected_range (continuous_d (Y := Y))
    let x := Classical.choice (inferInstance : Nonempty Y)
    have hz : 0 ∈ range (d (Y := Y)) := ⟨{x}, diam_singleton⟩
    have hD : diam (univ : Set Y) ∈ range (d (Y := Y)) :=
      ⟨⟨⟨univ, isCompact_univ⟩, univ_nonempty⟩, rfl⟩
    intro r hr
    obtain ⟨K, he⟩ := hI.Icc_subset hz hD hr
    exact ⟨toVietoris K, he⟩

/-- Local shrinkage of positive-diameter tuples and enlargement of submaximal positive
distances imply that the Vietoris diameter map is open onto its range. -/
theorem isOpenMap_diam_of_perturbations (Y : Type) [MetricSpace Y] [CompactSpace Y]
    [LocallyConnectedSpace Y] [ConnectedSpace Y]
    (lower : ∀ (m : ℕ) (p : Fin (m + 1) → Y) (ε : ℝ), 0 < ε → 0 < diam (range p) →
      ∃ q : Fin (m + 1) → Y, (∀ i, dist (q i) (p i) < ε) ∧ diam (range q) < diam (range p))
    (upper : ∀ (x y : Y) (ε : ℝ), 0 < ε → 0 < dist x y → dist x y < diam (univ : Set Y) →
      ∃ a b : Y, dist a x < ε ∧ dist b y < ε ∧ dist x y < dist a b) :
    IsOpenMap (rangeFactorization (fun F : VietorisHyperspace Y ↦ diam F.val)) := by
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨F, hFU, rfl⟩
  let K : NonemptyCompacts Y := ⟨⟨F.val, F.property.1.isCompact⟩, F.property.2⟩
  obtain ⟨W, ⟨hWo, hWc⟩, hKW, hWU⟩ :=
    IsTopologicalBasis.isOpen_isPreconnected.exists_subset_of_mem_open
      (show K ∈ toVietoris ⁻¹' U from hFU) (hU.preimage continuous_toVietoris)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hWo K hKW
  let D := diam (univ : Set Y)
  have hK₀ : 0 ≤ d K := diam_nonneg
  have hKD : d K ≤ D := diam_mono (subset_univ _) isCompact_univ.isBounded
  have hmem : d K ∈ d '' W := ⟨K, hKW, rfl⟩
  obtain ⟨a, ha, hlo⟩ : ∃ a, a < d K ∧
      ∀ r : ℝ, 0 ≤ r → a < r → ∃ s ∈ d '' W, s ≤ r := by
    rcases hK₀.eq_or_lt with h | h
    · exact ⟨-1, by linarith, fun _ hr _ ↦ ⟨_, hmem, h ▸ hr⟩⟩
    · obtain ⟨L, hL, hlt⟩ := nearby_smaller lower K h hε
      exact ⟨d L, hlt, fun _ _ hr ↦ ⟨_, ⟨L, hball hL, rfl⟩, hr.le⟩⟩
  obtain ⟨b, hb, hhi⟩ : ∃ b, d K < b ∧
      ∀ r : ℝ, r ≤ D → r < b → ∃ s ∈ d '' W, r ≤ s := by
    rcases hKD.lt_or_eq with h | h
    · obtain ⟨L, hL, hgt⟩ := nearby_larger upper K h hε
      exact ⟨d L, hgt, fun _ _ hr ↦ ⟨_, ⟨L, hball hL, rfl⟩, hr.le⟩⟩
    · exact ⟨D + 1, by linarith, fun _ hr _ ↦ ⟨_, hmem, h.symm ▸ hr⟩⟩
  let v := fun F : VietorisHyperspace Y ↦ diam F.val
  have ho : IsOpen ((Subtype.val : range v → ℝ) ⁻¹' Ioo a b) :=
    isOpen_Ioo.preimage continuous_subtypeVal
  apply Filter.mem_of_superset (ho.mem_nhds (x := rangeFactorization v F) ⟨ha, hb⟩)
  intro r hr
  have hrI : r.val ∈ Icc 0 D := range_diam_eq_Icc Y ▸ r.property
  obtain ⟨s, hs, hsr⟩ := hlo r.val hrI.1 hr.1
  obtain ⟨t, ht, hrt⟩ := hhi r.val hrI.2 hr.2
  obtain ⟨L, hLW, hL⟩ := (hWc.image _ continuous_d.continuousOn).Icc_subset hs ht
    (show r.val ∈ Icc s t from ⟨hsr, hrt⟩)
  exact ⟨toVietoris L, hWU hLW, Subtype.ext hL⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_007

-- Source: TbeOp3330.lean
section _Consolidated_008

/-!
# Periodic and non-wandering points of the full tent map

Problem TBE-OP-3330 records the question printed as Problem 13 on p. 324 of *Open Problems in
Topology II* (E. Pearl, ed., Elsevier, 2007; Chapter 35, "Open problems on dendroids"),
which is Question 4.7 of J. J. Charatonik and A. Illanes, "Mappings on dendrites", Topology
Appl. 144 (2004): is it true that for every tree `X` and every continuous map `f : X → X` the set
`P(f)` of periodic points and the set `Ω(f)` of non-wandering points have the same cardinality?

As printed in the problem book, the question is answered negatively by a standard example of
one-dimensional dynamics, the full tent map `T x = min (2 x) (2 - 2 x)` on the arc `[0, 1]`
(the map `BucketHandle.tent` of the bucket-handle file). The argument below is a short one of
our own; no published source stating this answer to this question was found, and it is not
claimed as new. The original paper was not read, so whether the printed question omits a
hypothesis of the original question is unknown.

* Every periodic point of `T` is rational: by induction, `T^[n] x = s * 2 ^ n * x + 2 * k` for
  some `s = ± 1` and some integer `k`, so `T^[n] x = x` with `n > 0` forces
  `(1 - s * 2 ^ n) * x = 2 * k` with a nonzero integer coefficient. Hence `P(T)` is countable.
* Every point is non-wandering: for each `n` and each dyadic interval
  `[j / 2 ^ n, (j + 1) / 2 ^ n] ⊆ [0, 1]`, the map `T^[n]` sends that interval onto `[0, 1]`.
  A neighbourhood of `x` contains such an interval around `x`, hence a point mapped to `x`.
  So `Ω(T) = [0, 1]`, which has cardinality `𝔠 > ℵ₀`.

The arc `[0, 1]` is a finite tree in the sense of the catalogue statement: a dendrite whose
endpoints lie in `{0, 1}`.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp3330.disproved`: the negation of
  `Opit2Ch18To37.CharatonikIllanesTreeMapPeriodicCardEqualsNonwanderingCard`.

## References

* E. Pearl (ed.), *Open Problems in Topology II*, Elsevier, 2007, p. 324, Problem 13, with the
  definitions of periodic and non-wandering points on pp. 323–324 (read directly).
* J. J. Charatonik and A. Illanes, "Mappings on dendrites", Topology Appl. 144 (2004),
  Question 4.7 (not read directly; known through the OPIT II chapter).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Function Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3330

/-- The full tent map on the real line, `t y = min (2 y) (2 - 2 y)`. -/
def tent (y : ℝ) : ℝ := min (2 * y) (2 - 2 * y)

/-- The full tent map on the unit interval, `BucketHandle.tent` from the bucket-handle file. -/
abbrev tentI : unitInterval → unitInterval := BucketHandle.tent

/-- Iterates of `tentI` are computed by iterates of `tent`. -/
theorem coe_iterate_tentI (n : ℕ) (x : I) : ((tentI^[n] x : I) : ℝ) = tent^[n] (x : ℝ) := by
  have h : Semiconj (Subtype.val : I → ℝ) tentI tent := fun _ ↦ rfl
  exact h.iterate_right n x

/-- Iterates of the tent map are affine with slope `± 2 ^ n` and an even intercept. -/
theorem tent_iterate_form (n : ℕ) (y : ℝ) :
    ∃ s k : ℤ, (s = 1 ∨ s = -1) ∧ tent^[n] y = s * 2 ^ n * y + 2 * k := by
  induction n with
  | zero => exact ⟨1, 0, Or.inl rfl, by simp⟩
  | succ n ih =>
    obtain ⟨s, k, hs, h⟩ := ih
    rw [iterate_succ_apply', h]
    rcases min_choice (2 * (s * 2 ^ n * y + 2 * k)) (2 - 2 * (s * 2 ^ n * y + 2 * k))
      with h' | h'
    · refine ⟨s, 2 * k, hs, ?_⟩
      rw [tent, h']
      push_cast
      ring
    · refine ⟨-s, 1 - 2 * k, by omega, ?_⟩
      rw [tent, h']
      push_cast
      ring

/-- Every periodic point of the tent map is rational. -/
theorem rational_of_periodic {n : ℕ} (hn : 0 < n) {x : ℝ} (hx : tent^[n] x = x) :
    x ∈ range ((↑) : ℚ → ℝ) := by
  obtain ⟨s, k, hs, h⟩ := tent_iterate_form n x
  have hpow : (2 : ℤ) ^ 1 ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) hn
  have hd : (1 - s * 2 ^ n : ℤ) ≠ 0 := by
    rcases hs with rfl | rfl <;> · norm_num at hpow ⊢; omega
  have hdR : ((1 - s * 2 ^ n : ℤ) : ℝ) ≠ 0 := by exact_mod_cast hd
  refine ⟨(2 * k : ℚ) / (1 - s * 2 ^ n : ℤ), ?_⟩
  push_cast at hdR ⊢
  rw [div_eq_iff hdR]
  linarith

/-- The periodic points of the tent map on the unit interval form a countable set. -/
theorem countable_periodic :
    {x : I | ∃ n : ℕ, 0 < n ∧ tentI^[n] x = x}.Countable := by
  refine ((countable_range ((↑) : ℚ → ℝ)).preimage Subtype.val_injective).mono ?_
  rintro x ⟨n, hn, hx⟩
  have hx' : tent^[n] (x : ℝ) = x := by rw [← coe_iterate_tentI, hx]
  exact rational_of_periodic hn hx'

/-- The `n`-th iterate of the tent map sends each dyadic interval of length `2⁻ⁿ` inside
`[0, 1]` onto `[0, 1]`. The interval is written as `j ≤ 2 ^ n * y ≤ j + 1`. -/
theorem tent_iterate_surj (n : ℕ) : ∀ j : ℕ, j < 2 ^ n → ∀ z : ℝ, 0 ≤ z → z ≤ 1 →
    ∃ y : ℝ, (j : ℝ) ≤ 2 ^ n * y ∧ 2 ^ n * y ≤ j + 1 ∧ tent^[n] y = z := by
  induction n with
  | zero =>
    intro j hj z hz0 hz1
    obtain rfl : j = 0 := by simpa only [pow_zero, Order.lt_one_iff] using hj
    exact ⟨z, by simpa using hz0, by simpa using hz1, rfl⟩
  | succ n ih =>
    intro j hj z hz0 hz1
    have hc : (0 : ℝ) < 2 ^ n := by positivity
    have hpow : (2 : ℕ) ^ (n + 1) = 2 * 2 ^ n := by ring
    by_cases hjn : j < 2 ^ n
    · obtain ⟨y', h1, h2, hy'⟩ := ih j hjn z hz0 hz1
      have hj1 : (j : ℝ) + 1 ≤ 2 ^ n := by exact_mod_cast hjn
      have hy1 : y' ≤ 1 := le_of_mul_le_mul_left (by linarith) hc
      refine ⟨y' / 2, ?_, ?_, ?_⟩
      · rw [pow_succ]; linarith
      · rw [pow_succ]; linarith
      · rw [iterate_succ_apply, tent, min_eq_left (by linarith)]
        rwa [show 2 * (y' / 2) = y' by ring]
    · set j' := 2 ^ (n + 1) - 1 - j with hj'def
      have hj'lt : j' < 2 ^ n := by omega
      have hj'eq : j' + j + 1 = 2 ^ (n + 1) := by omega
      have hj'R : (j' : ℝ) + j + 1 = 2 * 2 ^ n := by
        rw [← pow_succ']; exact_mod_cast hj'eq
      obtain ⟨y', h1, h2, hy'⟩ := ih j' hj'lt z hz0 hz1
      have hj1 : (j' : ℝ) + 1 ≤ 2 ^ n := by exact_mod_cast hj'lt
      have hy1 : y' ≤ 1 := le_of_mul_le_mul_left (by linarith) hc
      refine ⟨1 - y' / 2, ?_, ?_, ?_⟩
      · rw [pow_succ]; linarith
      · rw [pow_succ]; linarith
      · rw [iterate_succ_apply, tent, min_eq_right (by linarith)]
        rwa [show 2 - 2 * (1 - y' / 2) = y' by ring]

/-- Every point of the unit interval is non-wandering for the tent map. -/
theorem nonwandering_eq_univ :
    {x : I | ∀ U : Set I, IsOpen U → x ∈ U → ∃ y ∈ U, ∃ n : ℕ, 0 < n ∧ tentI^[n] y ∈ U} =
      Set.univ := by
  refine Set.eq_univ_of_forall fun x ↦ ?_
  intro U hU hxU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x hxU
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  set n := m + 1
  have hc : (0 : ℝ) < 2 ^ n := by positivity
  have he : (2 : ℝ) ^ n * (1 / 2) ^ n = 1 := by rw [← mul_pow]; norm_num
  have hen : (1 / 2 : ℝ) ^ n < ε :=
    lt_of_le_of_lt (pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ m)) hm
  obtain ⟨hx0, hx1⟩ := x.property
  -- a dyadic interval of level `n` containing `x`
  obtain ⟨j, hjlt, hj1, hj2⟩ : ∃ j : ℕ, j < 2 ^ n ∧ (j : ℝ) ≤ 2 ^ n * x ∧
      2 ^ n * (x : ℝ) ≤ j + 1 := by
    have hcx : 0 ≤ (2 : ℝ) ^ n * x := by positivity
    by_cases hfl : ⌊(2 : ℝ) ^ n * x⌋₊ < 2 ^ n
    · exact ⟨_, hfl, Nat.floor_le hcx, (Nat.lt_floor_add_one _).le⟩
    · refine ⟨2 ^ n - 1, by have := Nat.one_le_two_pow (n := n); omega, ?_, ?_⟩
      · have h1 : (2 : ℕ) ^ n ≤ ⌊(2 : ℝ) ^ n * x⌋₊ := not_lt.mp hfl
        have h2 : ((2 ^ n - 1 : ℕ) : ℝ) ≤ ((2 ^ n : ℕ) : ℝ) := by exact_mod_cast Nat.sub_le _ _
        have h3 := (Nat.le_floor_iff hcx).mp h1
        push_cast at h2 h3
        linarith
      · have h4 : ((2 ^ n - 1 : ℕ) : ℝ) = 2 ^ n - 1 := by
          rw [Nat.cast_sub Nat.one_le_two_pow]; push_cast; ring
        rw [h4]
        nlinarith
  obtain ⟨y, hy1, hy2, hy⟩ := tent_iterate_surj n j hjlt x hx0 hx1
  have hjn : (j : ℝ) + 1 ≤ 2 ^ n := by exact_mod_cast hjlt
  have hy0 : 0 ≤ y := by
    by_contra h
    nlinarith [not_le.mp h, (Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
  have hy1' : y ≤ 1 := le_of_mul_le_mul_left (by linarith) hc
  have hdist : |y - x| < ε := by
    have hu : y - x ≤ (1 / 2) ^ n := le_of_mul_le_mul_left (by linarith) hc
    have hl : x - y ≤ (1 / 2) ^ n := le_of_mul_le_mul_left (by linarith) hc
    exact lt_of_le_of_lt (abs_sub_le_iff.mpr ⟨hu, hl⟩) hen
  refine ⟨⟨y, hy0, hy1'⟩, hball ?_, n, Nat.succ_pos m, ?_⟩
  · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    exact hdist
  · have : tentI^[n] ⟨y, hy0, hy1'⟩ = x := Subtype.ext (by rw [coe_iterate_tentI]; exact hy)
    rw [this]
    exact hxU

/-- The unit interval is a finite tree: a dendrite with at most two endpoints. -/
theorem isFiniteTreeSpace_unitInterval : Opit2Ch18To37.IsFiniteTreeSpace I := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hI : HereditarilyUnicoherentSpace I := fun _ _ _ hS _ hT ↦
    (hS.ordConnected.inter hT.ordConnected).isPreconnected
  refine ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance,
    hI.noSimpleClosedCurve⟩, ?_⟩
  refine (toFinite ({0, 1} : Set I)).subset fun p hp ↦ ?_
  rcases hp id Topology.IsEmbedding.id p rfl with h | h <;> simp [h]

/-- The question printed as OPIT II p. 324 Problem 13 (Charatonik–Illanes Question 4.7) has a
negative answer: for the full tent map on `[0, 1]` the periodic points form a countable set,
while every point is non-wandering. -/
theorem disproved : ¬ Opit2Ch18To37.CharatonikIllanesTreeMapPeriodicCardEqualsNonwanderingCard := by
  intro h
  have hcard := h I tentI isFiniteTreeSpace_unitInterval BucketHandle.tent.continuous
  rw [nonwandering_eq_univ, mk_univ, mk_Icc_real (by norm_num : (0 : ℝ) < 1)] at hcard
  have hle : #({x : I | ∃ n : ℕ, 0 < n ∧ tentI^[n] x = x} : Set I) ≤ ℵ₀ :=
    mk_le_aleph0_iff.mpr countable_periodic.to_subtype
  exact absurd (hcard ▸ hle) (not_le.mpr aleph0_lt_continuum)

end TopologyByExample.OpenProblems.Solutions.TbeOp3330

end
end
end _Consolidated_008

-- Source: TbeOp0740.lean
section _Consolidated_009

/-!
# Not every Dowker space has cardinality at least `ℵ_{ω+1}`

Problem TBE-OP-0740 (Kojman, Shelah and Watson, recorded by Szeptycki in *Open Problems in
Topology II*) asks whether it is consistent that every Dowker space has cardinality at least
`ℵ_{ω+1}`. In a recent preprint Carvalho and Rodrigues construct in ZFC a Dowker space of
cardinality `ℵ₂`, so ZFC refutes the statement and it is not consistent (if ZFC is). Here this is
`TopologyByExample.DowkerAlephTwo.exists_dowkerSpace_card_le_aleph_two`.

## References

* P. J. Szeptycki, *Small Dowker spaces*, in *Open Problems in Topology II* (E. Pearl, ed.),
  Elsevier, 2007, Problem 11 (the question).
* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint (§§6–7 read in full). The mathematics is theirs; the
  library formalizes only the Dowker property and the cardinality bound of their Theorem D, with
  the departures listed in `TopologyByExample.DowkerAlephTwo.Space`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0740

/-- **Carvalho–Rodrigues (preprint).** ZFC proves that some Dowker space has cardinality less
than `ℵ_{ω+1}`. -/
theorem disproved : ¬ Opit2Ch18To37.KojmanShelahWatsonEveryDowkerCardGeAlephOmegaPlusOne := by
  intro h
  obtain ⟨X, _, hX, hcard⟩ := DowkerAlephTwo.exists_dowkerSpace_card_le_aleph_two
  have hle := (h X hX).trans hcard
  refine absurd hle (not_le.mpr (aleph_lt_aleph.mpr ?_))
  exact (Ordinal.ofNat_lt_omega0 2).trans
    (Order.lt_add_one_iff.mpr le_rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp0740

end
end _Consolidated_009

-- Source: TbeOp0058/Hull.lean
section _Consolidated_010

/-!
# Finite arc hulls inside dendroids

The union of the arcs from one point to finitely many others is a finite tree.
We check this using local connectedness of a quotient and the characterization
of endpoints by interior points of embedded arcs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X : Type*} [MetricSpace X]

/-- The two formulations of hereditary unicoherence agree on a dendroid. -/
theorem hereditary (hX : IsDendroid X) : HereditarilyUnicoherentSpace X := by
  intro A B hA ha hB hb
  rcases A.eq_empty_or_nonempty with rfl | h
  · simpa only [empty_subset, inf_of_le_left] using ha
  rcases B.eq_empty_or_nonempty with rfl | k
  · simpa only [empty_subset, inf_of_le_right] using hb
  exact hX.2.2.2 A B ⟨hA, h, ha⟩ ⟨hB, k, hb⟩

/-- A compact connected subset of a dendroid contains every arc between its points. -/
theorem arc_subset (hX : HereditarilyUnicoherentSpace X) {D : Set X}
    (hD : IsCompact D) (hc : IsConnected D) {p : I → X} (hp : IsEmbedding p)
    (ha : p 0 ∈ D) (hb : p 1 ∈ D) : range p ⊆ D := by
  have h : IsPreconnected (p ⁻¹' D) := hp.isInducing.isPreconnected_image.mp (by
    rw [image_preimage_eq_inter_range]
    exact hX _ _ hD hc.isPreconnected (isCompact_range hp.continuous)
      (isPreconnected_range hp.continuous))
  rintro _ ⟨t, rfl⟩
  exact h.ordConnected.out (show (0 : I) ∈ p ⁻¹' D from ha)
    (show (1 : I) ∈ p ⁻¹' D from hb) (show t ∈ Icc (0 : I) 1 from ⟨bot_le, le_top⟩)

private theorem singleton_extension (x : X) : SubtreeExtension {x} := by
  intro A hA _ ha
  rw [ha.nonempty.subset_singleton_iff.mp hA]
  exact extendsInto_singleton x

private theorem rooted_union (hX : HereditarilyUnicoherentSpace X)
    {ι : Type*} (a : X) (D : ι → Set X) (ha : ∀ i, a ∈ D i)
    (hd : ∀ i, IsCompact (D i)) (hc : ∀ i, IsConnected (D i))
    (he : ∀ i, SubtreeExtension (D i)) (s : Set ι) (hs : s.Finite) :
    IsCompact ({a} ∪ ⋃ i ∈ s, D i) ∧ IsConnected ({a} ∪ ⋃ i ∈ s, D i) ∧
      SubtreeExtension ({a} ∪ ⋃ i ∈ s, D i) := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    simp only [biUnion_empty, union_empty]
    exact ⟨isCompact_singleton, isConnected_singleton, singleton_extension a⟩
  | @insert i s _ _ ih =>
    rw [biUnion_insert, union_left_comm]
    have h : (D i ∩ ({a} ∪ ⋃ j ∈ s, D j)).Nonempty := ⟨a, ha i, .inl rfl⟩
    exact ⟨(hd i).union ih.1, IsConnected.union h (hc i) ih.2.1,
      (he i).union hX ih.2.2 (hd i) ih.1 (hc i) ih.2.1⟩

private theorem locallyConnected_union {ι : Type*} [Finite ι] (p : ι → I → X)
    (hp : ∀ i, Continuous (p i)) : LocallyConnectedSpace (↥(⋃ i, range (p i))) := by
  let T := ⋃ i, range (p i)
  let : TopologicalSpace ι := ⊥
  let : DiscreteTopology ι := ⟨rfl⟩
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let q : ι × I → T := fun ⟨i, t⟩ ↦ ⟨p i t, mem_iUnion.mpr ⟨i, mem_range_self t⟩⟩
  have hq : Continuous q := continuous_prod_of_discrete_left.mpr fun i ↦
    (hp i).subtype_mk _
  have hs : Function.Surjective q := by
    intro x
    obtain ⟨i, t, ht⟩ := mem_iUnion.mp x.property
    exact ⟨(i, t), Subtype.ext ht⟩
  exact (hq.isClosedMap.isQuotientMap hq hs).isCoinducing.locallyConnectedSpace

private theorem finite_endpoints {ι : Type*} [Finite ι] (p : ι → I → X)
    (hp : ∀ i, IsEmbedding (p i) ∨ ∀ t, p i t = p i 0) :
    {x : ↥(⋃ i, range (p i)) | IsEndpointInDendroid x}.Finite := by
  let T := ⋃ i, range (p i)
  have h : (range (fun i ↦ p i 0) ∪ range (fun i ↦ p i 1)).Finite :=
    (finite_range _).union (finite_range _)
  refine (h.preimage (f := (Subtype.val : T → X)) Subtype.val_injective.injOn).subset ?_
  intro x hx
  obtain ⟨i, t, ht⟩ := mem_iUnion.mp x.property
  rcases hp i with hi | hi
  · have hsub : ∀ s, p i s ∈ T := fun s ↦ mem_iUnion.mpr ⟨i, mem_range_self s⟩
    rcases hx _ (hi.codRestrict T hsub) t (Subtype.ext ht) with rfl | rfl
    · exact .inl ⟨i, ht⟩
    · exact .inr ⟨i, ht⟩
  · exact .inl ⟨i, (hi t).symm.trans ht⟩

/-- A finite nonempty family of points in a subcontinuum of a dendroid lies on a
finite tree in that subcontinuum, with extension into each of its subcontinua. -/
theorem finite_hull (hX : IsDendroid X) {D : Set X} (hD : IsCompact D)
    (hc : IsConnected D) {ι : Type*} [Finite ι] [Nonempty ι] (b : ι → X) (hb : ∀ i, b i ∈ D) :
    ∃ T ⊆ D, IsCompact T ∧ IsFiniteTreeSpace ↥T ∧ SubtreeExtension T ∧ ∀ i, b i ∈ T := by
  obtain ⟨a, ha⟩ := hc.nonempty
  have paths : ∀ i, ∃ p : I → X, Continuous p ∧ p 0 = a ∧ p 1 = b i ∧
      (IsEmbedding p ∨ ∀ t, p t = p 0) ∧ range p ⊆ D := by
    intro i
    by_cases h : a = b i
    · exact ⟨fun _ ↦ a, continuous_const, rfl, h, .inr (fun _ ↦ rfl), by simpa⟩
    obtain ⟨p, he⟩ := hX.2.1.exists_arc a (b i) h
    exact ⟨p, p.continuous, p.source, p.target, .inl he, arc_subset (hereditary hX) hD hc he
      (p.source.symm ▸ ha) (p.target.symm ▸ hb i)⟩
  choose p hp hp0 hp1 he hsub using paths
  let T := ⋃ i, range (p i)
  have hext : ∀ i, SubtreeExtension (range (p i)) := by
    intro i
    rcases he i with hi | hi
    · exact fun _ hs _ h ↦ extendsInto_subarc hi h hs
    · have h : range (p i) = {a} := by
        rw [show p i = fun _ ↦ a from funext fun t ↦ (hi t).trans (hp0 i)]
        exact range_const
      rw [h]
      exact singleton_extension a
  have hm : ∀ i, a ∈ range (p i) := fun i ↦ ⟨0, hp0 i⟩
  obtain ⟨i⟩ := ‹Nonempty ι›
  have h := rooted_union (hereditary hX) a (fun i ↦ range (p i)) hm
    (fun i ↦ isCompact_range (hp i)) (fun i ↦ isConnected_range (hp i)) hext univ (toFinite _)
  have h₀ : a ∈ T := mem_iUnion.mpr ⟨i, hm i⟩
  rw [biUnion_univ, union_eq_self_of_subset_left (singleton_subset_iff.mpr h₀)] at h
  refine ⟨T, iUnion_subset hsub, h.1, ⟨?_, finite_endpoints p he⟩, h.2.2, ?_⟩
  · exact ⟨isCompact_iff_compactSpace.mp h.1, inferInstance,
      isConnected_iff_connectedSpace.mp h.2.1, locallyConnected_union p hp,
      ((hereditary hX).subtype T).noSimpleClosedCurve⟩
  · exact fun j ↦ mem_iUnion.mpr ⟨j, 1, hp1 j⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_010

-- Source: TbeOp0088/Bing.lean
section _Consolidated_011


/-!
# Identifying chainable hereditarily indecomposable continua

We obtain taut covering chains from small-fiber maps to the interval. The endpoint,
pattern and back-and-forth arguments of `Theorems.PolishSpacesPseudoArc` then work
on two different spaces.

The endpoint and back-and-forth proofs are adapted from the module above, originally
written by Gemini (Google's AI model) under the direction of David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088


open TopologicalSpace PolishSpaces PseudoArcChains

noncomputable section

variable {X : Type} [MetricSpace X] [CompactSpace X]

private theorem small_value_gap (hp : IsChainableContinuum X) {ε : ℝ} (he : 0 < ε) :
    ∃ (f : X → ℝ) (n : ℕ), Continuous f ∧ range f = Icc 0 (n + 1 : ℝ) ∧
      ∀ x y, |f x - f y| ≤ 2 → dist x y < ε := by
  obtain ⟨h, hh, sh, hs⟩ := hp.2 ε he
  let v : X → ℝ := fun x ↦ (h x).val
  have cv : Continuous v := continuous_subtypeVal.comp hh
  let F := {p : X × X | ε ≤ dist p.1 p.2}
  have hF : IsCompact F :=
    (isClosed_le continuous_const (continuous_fst.dist continuous_snd)).isCompact
  have gap : ∃ δ > 0, ∀ p ∈ F, δ ≤ |v p.1 - v p.2| := by
    by_cases hn : F.Nonempty
    · obtain ⟨p, hp, hm⟩ := hF.exists_isMinOn hn
        ((cv.comp continuous_fst).sub (cv.comp continuous_snd)).abs.continuousOn
      refine ⟨|v p.1 - v p.2|, abs_pos.mpr (sub_ne_zero.mpr ?_), fun q hq ↦ hm hq⟩
      intro he
      exact (hs (h p.1) p.1 p.2 rfl (Subtype.ext he.symm)).not_ge hp
    · exact ⟨1, one_pos, fun p hp ↦ (hn ⟨p, hp⟩).elim⟩
  obtain ⟨δ, hδ, hgap⟩ := gap
  obtain ⟨n, hn⟩ := exists_nat_gt (2 / δ)
  let R := (n + 1 : ℝ)
  have hR : 0 < R := by unfold R; positivity
  refine ⟨fun x ↦ R * v x, n, continuous_const.mul cv, ?_, ?_⟩
  · ext t
    constructor
    · rintro ⟨x, rfl⟩
      exact ⟨mul_nonneg hR.le (h x).property.1, mul_le_of_le_one_right hR.le (h x).property.2⟩
    · rintro ⟨ht, ht'⟩
      obtain ⟨x, hx⟩ := sh ⟨t / R, div_nonneg ht hR.le, (div_le_one hR).mpr ht'⟩
      exact ⟨x, by simp [v, hx, mul_div_cancel₀ _ hR.ne']⟩
  · intro x y h
    rw [← mul_sub, abs_mul, abs_of_pos hR] at h
    by_contra! hxy
    have hlow := hgap (x, y) hxy
    have hb : 2 < R * δ :=
      (div_lt_iff₀ hδ).mp (hn.trans (lt_add_one _))
    exact hb.not_ge ((mul_le_mul_of_nonneg_left hlow hR.le).trans h)

private theorem fine_chains (hp : IsChainableContinuum X) {ε : ℝ} (he : 0 < ε) :
    ∃ E : TautCoverChain X, E.HasMesh ε := by
  obtain ⟨f, n, cf, hf, hm⟩ := small_value_gap hp he
  have hr (x : X) : f x ∈ Icc 0 (n + 1 : ℝ) := hf ▸ mem_range_self x
  have hs (t : ℝ) (ht : t ∈ Icc 0 (n + 1 : ℝ)) : ∃ x, f x = t := hf.ge ht
  obtain ⟨p, hp⟩ := hs 0 ⟨le_rfl, by positivity⟩
  obtain ⟨q, hq⟩ := hs _ ⟨by positivity, le_rfl⟩
  obtain ⟨C, hC, _, _, hlink⟩ := exists_tautCoverChain_of_grid cf hp hq hs hr
    (show 2 ≤ n + 2 by omega) (fun j ↦ (j.val : ℝ))
    (fun _ _ h ↦ Nat.cast_lt.mpr h) (by simp) (by simp)
  have hbounds (j : Fin C.length) (x : X) (hx : x ∈ C.link j) :
      j.val - 1 ≤ f x ∧ f x ≤ j.val + 1 := by
    obtain ⟨hlo, hhi⟩ := hlink j (subset_closure hx)
    dsimp only at hlo hhi
    constructor
    · split_ifs at hlo with h
      · rw [h]; simpa only [CharP.cast_eq_zero, zero_sub] using hlo
      · rw [Nat.cast_sub (by omega : 1 ≤ j.val)] at hlo
        push_cast at hlo
        linarith
    · split_ifs at hhi with h
      · rw [h]; simpa only [Nat.add_one_sub_one, Nat.cast_add, Nat.cast_one] using hhi
      · push_cast at hhi
        linarith
  exact ⟨C, fun j x hx y hy ↦ hm x y (abs_le.mpr (by
    have hx' := hbounds j x hx
    have hy' := hbounds j y hy
    constructor <;> linarith))⟩


variable [ConnectedSpace X] [Nontrivial X]

private theorem start_at (hNest : HasNestedSubcontinua X)
    (hch : IsChainableContinuum X) (p : X)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (C : TautCoverChain X),
      2 ≤ C.length ∧ C.HasMesh ε ∧
      (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧
      C.tipLast.Nonempty := by
  obtain ⟨q₀, hq₀p⟩ := exists_ne p
  let ε' := min ε (dist p q₀ / 2)
  have hε' : 0 < ε' := lt_min hε (half_pos (dist_pos.mpr hq₀p.symm))
  obtain ⟨E0, hE0mesh⟩ := fine_chains hch hε'
  have hproper : ∀ i : Fin E0.length, E0.link i ≠ univ := fun i h ↦ by
    have hlt := hE0mesh i p (h ▸ mem_univ p) q₀ (h ▸ mem_univ q₀)
    have hle : ε' ≤ dist p q₀ / 2 := min_le_right _ _
    linarith [dist_pos.mpr hq₀p.symm]
  obtain ⟨E, hE2, hEmesh', hW₀, hWM⟩ := E0.trim_ends _ rfl hproper
  have hEmesh : E.HasMesh ε := fun i x hx y hy ↦
    (hEmesh' ε' hE0mesh i x hx y hy).trans_le (min_le_left _ _)
  have finish : ∀ F : TautCoverChain X, (hF2 : 2 ≤ F.length) →
      F.HasMesh ε → p ∈ F.link ⟨0, by omega⟩ → F.tipLast.Nonempty →
      ∃ C : TautCoverChain X, 2 ≤ C.length ∧ C.HasMesh ε ∧
        (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧ C.tipLast.Nonempty := by
    intro F hF2 hFmesh hpF hFtip
    obtain ⟨C, hClen, hCsub, _, hCexcl⟩ := F.make_exclusive_zero hF2 hpF
    refine ⟨C, by omega, fun i x hx y hy ↦ hFmesh ⟨i.val, by have := i.isLt; omega⟩ x
      (hCsub i hx) y (hCsub i hy), hCexcl, ?_⟩
    obtain ⟨y, hy⟩ := hFtip
    refine ⟨y, ?_⟩
    rw [TautCoverChain.tipLast, mem_compl_iff]
    intro hmem
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hmem
    exact hy (mem_iUnion₂.mpr
      ⟨⟨i.val, by have := i.isLt; omega⟩, by dsimp only; omega, hCsub i hyi⟩)
  by_cases hp0 : p ∈ E.link ⟨0, by omega⟩
  · exact finish E hE2 hEmesh hp0 hWM
  · by_cases hpM : p ∈ E.link ⟨E.length - 1, by omega⟩
    · have hrev_len : E.rev.length = E.length := rfl
      refine finish E.rev (by omega) (TautCoverChain.rev_hasMesh hEmesh) ?_ (by rwa [E.tipLast_rev])
      simpa only [TautCoverChain.rev, tsub_zero] using hpM
    · have hE3 : 3 ≤ E.length := by
        obtain ⟨i, hi⟩ := E.exists_mem p
        have h0 : i.val ≠ 0 := fun h ↦ hp0 ((Fin.ext h : i = ⟨0, by omega⟩) ▸ hi)
        have hl : i.val ≠ E.length - 1 :=
          fun h ↦ hpM ((Fin.ext h : i = ⟨E.length - 1, by omega⟩) ▸ hi)
        have := i.isLt; omega
      obtain ⟨V₀, hV₀o, hW₀V₀, hclV₀⟩ := exists_open_closure_subset E.isClosed_tipZero
        ((E.isOpen_link ⟨0, by omega⟩).sdiff isClosed_singleton)
        (fun x hx ↦ ⟨E.tipZero_subset_link_zero hx, fun hxp ↦ by
          have hx0 := E.tipZero_subset_link_zero hx
          rw [mem_singleton_iff.mp hxp] at hx0; exact hp0 hx0⟩)
      obtain ⟨V_M, hVMo, hWMVM, hclVM⟩ := exists_open_closure_subset E.isClosed_tipLast
        ((E.isOpen_link ⟨E.length - 1, by omega⟩).sdiff isClosed_singleton)
        (fun x hx ↦ ⟨E.tipLast_subset_link_last hx, fun hxp ↦ by
          have hxl := E.tipLast_subset_link_last hx
          rw [mem_singleton_iff.mp hxp] at hxl; exact hpM hxl⟩)
      have hpV₀c : p ∈ V₀ᶜ := fun h ↦ (hclV₀ (subset_closure h)).2 rfl
      have hpVMc : p ∈ V_Mᶜ := fun h ↦ (hclVM (subset_closure h)).2 rfl
      let A := connectedComponentIn V₀ᶜ p
      let B := connectedComponentIn V_Mᶜ p
      rcases hNest A B
          (isClosed_connectedComponentIn_of_isClosed hV₀o.isClosed_compl p).isCompact
          isPreconnected_connectedComponentIn
          (isClosed_connectedComponentIn_of_isClosed hVMo.isClosed_compl p).isCompact
          isPreconnected_connectedComponentIn
          ⟨p, mem_connectedComponentIn hpV₀c, mem_connectedComponentIn hpVMc⟩ with hAB | hBA
      · obtain ⟨F, hF2, hFmesh, hpF, _, hFtip⟩ := unfold_from_disjoint_tip
          hNest E hE3 hW₀ hWM hV₀o hW₀V₀
          (hclV₀.trans sdiff_subset) hWMVM hpV₀c (hAB.trans (connectedComponentIn_subset V_Mᶜ p))
        exact finish F hF2 (hFmesh ε hEmesh) hpF (hWM.mono hFtip)
      · have hrev_len : E.rev.length = E.length := rfl
        have hErev_cl : closure V_M ⊆ E.rev.link ⟨0, by omega⟩ := by
          simpa only [TautCoverChain.rev, tsub_zero] using hclVM.trans sdiff_subset
        obtain ⟨F, hF2, hFmesh, hpF, _, hFtip⟩ := unfold_from_disjoint_tip
          hNest E.rev (by omega) (by rwa [E.tipZero_rev])
          (by rwa [E.tipLast_rev]) hVMo (by rwa [E.tipZero_rev]) hErev_cl
          (by rwa [E.tipLast_rev]) hpVMc (hBA.trans (connectedComponentIn_subset V₀ᶜ p))
        exact finish F hF2 (hFmesh ε (TautCoverChain.rev_hasMesh hEmesh)) hpF
          ((by rwa [E.tipLast_rev] : E.rev.tipLast.Nonempty).mono hFtip)

private theorem endpoints (hNest : HasNestedSubcontinua X)
    (hch : IsChainableContinuum X) {p q : X}
    (hpq : q ∉ composant p) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : TautCoverChain X,
      2 ≤ C.length ∧ C.HasMesh ε ∧
      (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧
      (∀ s : Fin C.length, q ∈ C.link s → s.val = C.length - 1) := by
  have hpq_ne : p ≠ q := fun h ↦ hpq (h ▸ mem_composant_self p)
  let δ := min (ε / 2) (dist p q / 4)
  have hδ : 0 < δ := lt_min (half_pos hε) (div_pos (dist_pos.mpr hpq_ne) (by norm_num))
  obtain ⟨E, hE2, hEmesh, hEp0, hEtip⟩ := start_at hNest hch p hδ
  have hp_in_0 : p ∈ E.link ⟨0, by omega⟩ := by
    obtain ⟨s, hs⟩ := E.exists_mem p
    exact (Fin.ext (hEp0 s hs) : s = ⟨0, by omega⟩) ▸ hs
  have hq_not_0 : q ∉ E.link ⟨0, by omega⟩ := fun hq0 ↦ by
    have hlt := hEmesh ⟨0, by omega⟩ p hp_in_0 q hq0
    have hle : δ ≤ dist p q / 4 := min_le_right _ _
    linarith [dist_pos.mpr hpq_ne]
  have hq_not_1 : q ∉ E.link ⟨1, by omega⟩ := fun hq1 ↦ by
    obtain ⟨z, hz0, hz1⟩ := (E.inter_nonempty ⟨0, by omega⟩ ⟨1, by omega⟩).mpr
      ⟨by dsimp only; omega, by dsimp only; omega⟩
    have h1 := hEmesh ⟨0, by omega⟩ p hp_in_0 z hz0
    have h2 := hEmesh ⟨1, by omega⟩ z hz1 q hq1
    have hle : δ ≤ dist p q / 4 := min_le_right _ _
    linarith [dist_triangle p z q, dist_pos.mpr hpq_ne]
  have hE3 : 3 ≤ E.length := by
    obtain ⟨s, hs⟩ := E.exists_mem q
    have h0 : s.val ≠ 0 := fun h ↦ hq_not_0 ((Fin.ext h : s = ⟨0, by omega⟩) ▸ hs)
    have h1 : s.val ≠ 1 := fun h ↦ hq_not_1 ((Fin.ext h : s = ⟨1, by omega⟩) ▸ hs)
    have := s.isLt; omega
  let ψ : Fin E.length → Fin (E.length - 1) := fun i ↦
    if i.val = 0 then ⟨0, by omega⟩ else ⟨i.val - 1, by have := i.isLt; omega⟩
  have hψ_walk : IsWalk ψ := fun i hi ↦ by dsimp [ψ]; split_ifs <;> dsimp only <;> omega
  have hψ_surj : Function.Surjective ψ := fun j ↦
    ⟨⟨j.val + 1, by have := j.isLt; omega⟩, by dsimp [ψ]⟩
  let E' := E.consolidate (by omega : 0 < E.length - 1) ψ hψ_walk hψ_surj
  have hE'len : E'.length = E.length - 1 := rfl
  have hE'0 : E'.link ⟨0, by omega⟩ = E.link ⟨0, by omega⟩ ∪ E.link ⟨1, by omega⟩ := by
    ext x
    simp only [E', TautCoverChain.consolidate, mem_iUnion, mem_union, exists_prop]
    constructor
    · rintro ⟨t, ht, hxt⟩
      dsimp only [ψ] at ht
      by_cases h0 : t.val = 0
      · exact Or.inl ((Fin.ext h0 : t = ⟨0, by omega⟩) ▸ hxt)
      · simp only [h0, ↓reduceIte] at ht
        have h1 : t.val = 1 := by have := congrArg Fin.val ht; dsimp only at this; omega
        exact Or.inr ((Fin.ext h1 : t = ⟨1, by omega⟩) ▸ hxt)
    · rintro (h0 | h1)
      · exact ⟨⟨0, by omega⟩, by simp [ψ], h0⟩
      · exact ⟨⟨1, by omega⟩, by simp [ψ], h1⟩
  have hE'pos : ∀ (j : Fin E'.length), 1 ≤ j.val →
      E'.link j = E.link ⟨j.val + 1, by have := j.isLt; omega⟩ := by
    intro j hj
    ext x
    simp only [E', TautCoverChain.consolidate, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨t, ht, hxt⟩
      dsimp only [ψ] at ht
      split_ifs at ht with h0
      · have := congrArg Fin.val ht; dsimp only at this; omega
      · have : t = ⟨j.val + 1, by have := j.isLt; omega⟩ :=
          Fin.ext (by have := congrArg Fin.val ht; dsimp only at this ⊢; omega)
        exact this ▸ hxt
    · intro hx
      refine ⟨⟨j.val + 1, by have := j.isLt; omega⟩, ?_, hx⟩
      dsimp [ψ]; exact Fin.ext rfl
  have hE'mesh : E'.HasMesh ε := fun j x hx y hy ↦ by
    by_cases hj0 : j.val = 0
    · have hj_eq : j = ⟨0, by omega⟩ := Fin.ext hj0
      rw [hj_eq, hE'0] at hx hy
      obtain ⟨z, hz0, hz1⟩ := (E.inter_nonempty ⟨0, by omega⟩ ⟨1, by omega⟩).mpr
        ⟨by dsimp only; omega, by dsimp only; omega⟩
      have hδe : δ ≤ ε / 2 := min_le_left _ _
      rcases hx with hx0 | hx1 <;> rcases hy with hy0 | hy1
      · exact (hEmesh ⟨0, by omega⟩ x hx0 y hy0).trans_le (by linarith)
      · linarith [dist_triangle x z y, hEmesh ⟨0, by omega⟩ x hx0 z hz0,
          hEmesh ⟨1, by omega⟩ z hz1 y hy1]
      · linarith [dist_triangle x z y, hEmesh ⟨1, by omega⟩ x hx1 z hz1,
          hEmesh ⟨0, by omega⟩ z hz0 y hy0]
      · exact (hEmesh ⟨1, by omega⟩ x hx1 y hy1).trans_le (by linarith)
    · rw [hE'pos j (by omega)] at hx hy
      have hδe : δ ≤ ε / 2 := min_le_left _ _
      exact (hEmesh _ x hx y hy).trans_le (by linarith)
  have hp_E'0 : p ∈ E'.link ⟨0, by omega⟩ := hE'0 ▸ Or.inl hp_in_0
  have hp_not_cl1 : p ∉ closure (E'.link ⟨1, by omega⟩) := by
    rw [hE'pos ⟨1, by omega⟩ le_rfl]
    intro hp2
    have := E.taut ⟨0, by omega⟩ ⟨2, by omega⟩ ⟨p, subset_closure hp_in_0, hp2⟩
    dsimp only at this; omega
  have hq_not_E'0 : q ∉ E'.link ⟨0, by omega⟩ := by
    rw [hE'0]
    rintro (h | h)
    · exact hq_not_0 h
    · exact hq_not_1 h
  have hE'tip : E'.tipLast.Nonempty := by
    obtain ⟨y, hy⟩ := hEtip
    refine ⟨y, ?_⟩
    rw [TautCoverChain.tipLast, mem_compl_iff]
    intro hmem
    obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp hmem
    by_cases hj0 : j.val = 0
    · have hj_eq : j = ⟨0, by omega⟩ := Fin.ext hj0
      rw [hj_eq, hE'0] at hyj
      rcases hyj with h0 | h1
      · exact hy (mem_iUnion₂.mpr ⟨⟨0, by omega⟩, by dsimp only; omega, h0⟩)
      · exact hy (mem_iUnion₂.mpr ⟨⟨1, by omega⟩, by dsimp only; omega, h1⟩)
    · rw [hE'pos j (by omega)] at hyj
      exact hy (mem_iUnion₂.mpr ⟨⟨j.val + 1, by have := j.isLt; omega⟩, by dsimp only; omega, hyj⟩)
  by_cases hqM : q ∈ E'.link ⟨E'.length - 1, by omega⟩
  · have hE'rev_len : E'.rev.length = E'.length := rfl
    have hq_rev0 : q ∈ E'.rev.link ⟨0, by omega⟩ := by simpa only [TautCoverChain.rev,
        tsub_zero] using hqM
    obtain ⟨R, hRlen, hRsub, _, hRq⟩ := E'.rev.make_exclusive_zero (by omega) hq_rev0
    have hRrev_len : R.rev.length = R.length := rfl
    refine ⟨R.rev, by omega, TautCoverChain.rev_hasMesh (fun i x hx y hy ↦
      TautCoverChain.rev_hasMesh hE'mesh ⟨i.val, by have := i.isLt; omega⟩ x
        (hRsub i hx) y (hRsub i hy)), ?_, ?_⟩
    · intro s hs
      have hsLt : s.val < E'.length := by have := s.isLt; omega
      have hs_old : p ∈ E'.link ⟨s.val, hsLt⟩ := by
        have h1 : p ∈ R.link ⟨R.length - 1 - s.val, by omega⟩ := hs
        have h2 := hRsub ⟨R.length - 1 - s.val, by omega⟩ h1
        have hidx : E'.length - 1 - (R.length - 1 - s.val) = s.val := by omega
        simpa only [TautCoverChain.rev, hidx] using h2
      by_contra hs0
      have h0s := (E'.inter_nonempty ⟨0, by omega⟩ ⟨s.val, hsLt⟩).mp ⟨p, hp_E'0, hs_old⟩
      have hs1 : s.val = 1 := by dsimp only at h0s; omega
      exact hp_not_cl1 (subset_closure ((Fin.ext (by dsimp only; omega) :
        (⟨s.val, hsLt⟩ : Fin E'.length) = ⟨1, by omega⟩) ▸ hs_old))
    · intro s hs
      have hsLt : s.val < R.length := by have := s.isLt; omega
      have h1 := hRq ⟨R.length - 1 - s.val, by omega⟩ hs
      dsimp only at h1; omega
  · have hE'3 : 3 ≤ E'.length := by
      obtain ⟨s, hs⟩ := E'.exists_mem q
      have h0 : s.val ≠ 0 := fun h ↦ hq_not_E'0 ((Fin.ext h : s = ⟨0, by omega⟩) ▸ hs)
      have hl : s.val ≠ E'.length - 1 :=
        fun h ↦ hqM ((Fin.ext h : s = ⟨E'.length - 1, by omega⟩) ▸ hs)
      have := s.isLt; omega
    obtain ⟨V_M, hVMo, hWMVM, hclVM⟩ := exists_open_closure_subset E'.isClosed_tipLast
      ((E'.isOpen_link ⟨E'.length - 1, by omega⟩).sdiff isClosed_singleton)
      (fun x hx ↦ ⟨E'.tipLast_subset_link_last hx, fun hxq ↦ by
        have hxl := E'.tipLast_subset_link_last hx
        rw [mem_singleton_iff.mp hxq] at hxl; exact hqM hxl⟩)
    have hqVMc : q ∈ V_Mᶜ := fun h ↦ (hclVM (subset_closure h)).2 rfl
    let A := connectedComponentIn V_Mᶜ q
    have hAc : IsCompact A :=
      (isClosed_connectedComponentIn_of_isClosed hVMo.isClosed_compl q).isCompact
    have hAp : p ∉ A := fun hpA ↦ hpq ⟨A, hAc, isPreconnected_connectedComponentIn, fun he ↦ by
      obtain ⟨y, hy⟩ := hE'tip
      have hyA : y ∈ A := he ▸ mem_univ y
      exact connectedComponentIn_subset V_Mᶜ q hyA (hWMVM hy), hpA,
      mem_connectedComponentIn hqVMc⟩
    have hUopen : IsOpen (E'.link ⟨0, by omega⟩ \ (A ∪ closure (E'.link ⟨1, by omega⟩))) :=
      (E'.isOpen_link _).sdiff (hAc.isClosed.union isClosed_closure)
    obtain ⟨U_p, hUpo, hpUp_sub, hclUp⟩ := exists_open_closure_subset isClosed_singleton hUopen
      (singleton_subset_iff.mpr ⟨hp_E'0, fun h ↦ h.elim hAp hp_not_cl1⟩)
    have hpUp : p ∈ U_p := hpUp_sub rfl
    have hclUp0 : closure U_p ⊆ E'.link ⟨0, by omega⟩ := hclUp.trans sdiff_subset
    have hclUp1 : Disjoint (closure U_p) (closure (E'.link ⟨1, by omega⟩)) :=
      Set.disjoint_left.mpr fun x hx1 hx2 ↦ (hclUp hx1).2 (Or.inr hx2)
    have hA_disj_Up : A ⊆ U_pᶜ := fun x hxA hxUp ↦ (hclUp (subset_closure hxUp)).2 (Or.inl hxA)
    obtain ⟨E'', hE''len, hE''mesh, _, hE''last, hE''tip0, hE''tipL⟩ :=
      E'.prepend_singleton_cap (by omega) hp_E'0 hUpo hpUp hclUp0 hclUp1
    have hE''rev_len : E''.rev.length = E''.length := rfl
    have hclVM_rev : closure V_M ⊆ E''.rev.link ⟨0, by omega⟩ := by
      have : E''.rev.link ⟨0, by omega⟩ = E'.link ⟨E'.length - 1, by omega⟩ := by
        simpa only [TautCoverChain.rev, tsub_zero] using hE''last
      rw [this]; exact hclVM.trans sdiff_subset
    obtain ⟨F, hF2, hFmesh, hqF, hFexcl, _⟩ := unfold_from_disjoint_tip
      hNest E''.rev (by omega)
      (by rw [E''.tipZero_rev, hE''tipL]; exact hE'tip)
      (by rw [E''.tipLast_rev, hE''tip0]; exact singleton_nonempty p)
      hVMo (by rw [E''.tipZero_rev, hE''tipL]; exact hWMVM) hclVM_rev
      (by rw [E''.tipLast_rev, hE''tip0]; exact singleton_subset_iff.mpr hpUp) hqVMc hA_disj_Up
    obtain ⟨G, hGlen, hGsub, _, hGq⟩ := F.make_exclusive_zero hF2 hqF
    have hGrev_len : G.rev.length = G.length := rfl
    refine ⟨G.rev, by omega, TautCoverChain.rev_hasMesh (fun i x hx y hy ↦
      hFmesh ε (TautCoverChain.rev_hasMesh (hE''mesh ε hE'mesh))
        ⟨i.val, by have := i.isLt; omega⟩ x (hGsub i hx) y (hGsub i hy)), ?_, ?_⟩
    · intro s hs
      have hsLt : s.val < G.length := by have := s.isLt; omega
      have h1 : p ∈ F.link ⟨G.length - 1 - s.val, by omega⟩ :=
        hGsub ⟨G.length - 1 - s.val, by omega⟩ hs
      have hp_tip : p ∈ E''.rev.tipLast := by rw [E''.tipLast_rev, hE''tip0]; rfl
      have h2 := hFexcl p hp_tip ⟨G.length - 1 - s.val, by omega⟩ h1
      dsimp only at h2; omega
    · intro s hs
      have hsLt : s.val < G.length := by have := s.isLt; omega
      have h1 := hGq ⟨G.length - 1 - s.val, by omega⟩ hs
      dsimp only at h1; omega

private theorem map_chains {Y Z : Type*} [MetricSpace Y]
    [MetricSpace Z] [CompactSpace Z]
    (C : ℕ → TautCoverChain Y) (D : ℕ → TautCoverChain Z)
    (hlen : ∀ m, (C m).length = (D m).length)
    (hDmesh : ∀ m, (D m).HasMesh (1 / (m + 1 : ℝ)))
    (r : ∀ m, Fin (C (m + 1)).length → Fin (C m).length)
    (hCref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((C (m + 1)).link j) ⊆ (C m).link (r m j))
    (hDref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((D (m + 1)).link (finCongr (hlen (m + 1)) j)) ⊆
        (D m).link (finCongr (hlen m) (r m j))) :
    ∃ f : Y → Z, Continuous f ∧
      (∀ m x, f x ∈ ⋃ (i : Fin (C m).length), ⋃ (_ : x ∈ (C m).link i),
        closure ((D m).link (finCongr (hlen m) i))) ∧
      (∀ x y, (∀ m, y ∈ ⋃ (i : Fin (C m).length), ⋃ (_ : x ∈ (C m).link i),
        closure ((D m).link (finCongr (hlen m) i))) → y = f x) := by
  let K : ℕ → Y → Set Z := fun m x ↦
    ⋃ (i : Fin (C m).length), ⋃ (_ : x ∈ (C m).link i),
      closure ((D m).link (finCongr (hlen m) i))
  have hK_closed : ∀ m x, IsClosed (K m x) := fun m x ↦
    isClosed_iUnion_of_finite fun i ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure
  have hK_nonempty : ∀ m x, (K m x).Nonempty := fun m x ↦ by
    obtain ⟨i, hi⟩ := (C m).exists_mem x
    obtain ⟨y, hy⟩ := (D m).nonempty_link (finCongr (hlen m) i)
    exact ⟨y, mem_iUnion₂.mpr ⟨i, hi, subset_closure hy⟩⟩
  have hK_anti : ∀ x, Antitone (fun m ↦ K m x) := fun x ↦ antitone_nat_of_succ_le fun m y hy ↦ by
    obtain ⟨j, hxj, hyj⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨r m j, hCref m j (subset_closure hxj),
      subset_closure (hDref m j hyj)⟩
  have hK_diam : ∀ m x y₁ y₂, y₁ ∈ K m x → y₂ ∈ K m x → dist y₁ y₂ ≤ 2 / (m + 1 : ℝ) := by
    intro m x y₁ y₂ hy₁ hy₂
    obtain ⟨i₁, hxi₁, hyi₁⟩ := mem_iUnion₂.mp hy₁
    obtain ⟨i₂, hxi₂, hyi₂⟩ := mem_iUnion₂.mp hy₂
    have hadj := ((C m).inter_nonempty i₁ i₂).mp ⟨x, hxi₁, hxi₂⟩
    obtain ⟨z, hz₁, hz₂⟩ := ((D m).inter_nonempty (finCongr (hlen m) i₁)
      (finCongr (hlen m) i₂)).mpr hadj
    have h1 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hyi₁ hz₁
    have h2 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hyi₂ hz₂
    rw [dist_comm] at h2
    have h2m : (1 : ℝ) / (m + 1 : ℝ) + 1 / (m + 1 : ℝ) = 2 / (m + 1 : ℝ) := by ring
    linarith [dist_triangle y₁ z y₂]
  have hex : ∀ x : Y, ∃ y : Z, ∀ m : ℕ, y ∈ K m x := fun x ↦ by
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun m ↦ K m x) (fun m ↦ hK_anti x (Nat.le_succ m)) (fun m ↦ hK_nonempty m x)
      (hK_closed 0 x).isCompact (fun m ↦ hK_closed m x)
    exact ⟨y, mem_iInter.mp hy⟩
  choose f hf using hex
  have huniq : ∀ x y, (∀ m, y ∈ K m x) → y = f x := by
    intro x y hy
    apply eq_of_dist_eq_zero
    by_contra hne
    have hpos : 0 < dist y (f x) := lt_of_le_of_ne dist_nonneg (Ne.symm hne)
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (half_pos hpos)
    have hle := hK_diam m x y (f x) (hy m) (hf x m)
    have h2m : (2 : ℝ) / (m + 1 : ℝ) = 2 * (1 / (m + 1 : ℝ)) := by ring
    linarith
  have hcont : Continuous f := by
    rw [Metric.continuous_iff]
    intro x₀ ε hε
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (show (0 : ℝ) < ε / 4 by linarith)
    obtain ⟨i, hxi⟩ := (C m).exists_mem x₀
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp ((C m).isOpen_link i) x₀ hxi
    refine ⟨δ, hδ, fun x hx ↦ ?_⟩
    have hxi' : x ∈ (C m).link i := hball hx
    obtain ⟨i₀, hxi₀, hfi₀⟩ := mem_iUnion₂.mp (hf x₀ m)
    obtain ⟨i₁, hxi₁, hfi₁⟩ := mem_iUnion₂.mp (hf x m)
    have hadj0 := ((C m).inter_nonempty i i₀).mp ⟨x₀, hxi, hxi₀⟩
    have hadj1 := ((C m).inter_nonempty i i₁).mp ⟨x, hxi', hxi₁⟩
    obtain ⟨z₀, hz₀i, hz₀0⟩ := ((D m).inter_nonempty (finCongr (hlen m) i)
      (finCongr (hlen m) i₀)).mpr hadj0
    obtain ⟨z₁, hz₁i, hz₁1⟩ := ((D m).inter_nonempty (finCongr (hlen m) i)
      (finCongr (hlen m) i₁)).mpr hadj1
    have hd0 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hfi₀ hz₀0
    have hd1 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hfi₁ hz₁1
    have hdz := hDmesh m (finCongr (hlen m) i) z₁ hz₁i z₀ hz₀i
    have htri1 := dist_triangle (f x) z₁ (f x₀)
    have htri2 := dist_triangle z₁ z₀ (f x₀)
    rw [dist_comm] at hd0
    linarith
  exact ⟨f, hcont, fun m x ↦ hf x m, huniq⟩

private theorem match_chains {Y Z : Type*} [MetricSpace Y] [CompactSpace Y]
    [MetricSpace Z] [CompactSpace Z]
    (C : ℕ → TautCoverChain Y) (D : ℕ → TautCoverChain Z)
    (hlen : ∀ m, (C m).length = (D m).length)
    (hCmesh : ∀ m, (C m).HasMesh (1 / (m + 1 : ℝ)))
    (hDmesh : ∀ m, (D m).HasMesh (1 / (m + 1 : ℝ)))
    (r : ∀ m, Fin (C (m + 1)).length → Fin (C m).length)
    (hCref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((C (m + 1)).link j) ⊆ (C m).link (r m j))
    (hDref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((D (m + 1)).link (finCongr (hlen (m + 1)) j)) ⊆
        (D m).link (finCongr (hlen m) (r m j)))
    {p q : Y} {p' q' : Z}
    (hp : ∀ m (s : Fin (C m).length), p ∈ (C m).link s → s.val = 0)
    (hq : ∀ m (s : Fin (C m).length), q ∈ (C m).link s → s.val = (C m).length - 1)
    (hp' : ∀ m (s : Fin (D m).length), p' ∈ (D m).link s → s.val = 0)
    (hq' : ∀ m (s : Fin (D m).length), q' ∈ (D m).link s → s.val = (D m).length - 1) :
    ∃ h : Y ≃ₜ Z, h p = p' ∧ h q = q' := by
  obtain ⟨f, hf_cont, hf_mem, hf_uniq⟩ :=
    map_chains C D hlen hDmesh r hCref hDref
  let r' : ∀ m, Fin (D (m + 1)).length → Fin (D m).length :=
    fun m j ↦ finCongr (hlen m) (r m (finCongr (hlen (m + 1)).symm j))
  have hDref' : ∀ m (j : Fin (D (m + 1)).length),
      closure ((D (m + 1)).link j) ⊆ (D m).link (r' m j) := fun m j ↦ by
    have h := hDref m (finCongr (hlen (m + 1)).symm j)
    simpa only [finCongr_apply, ge_iff_le, Fin.cast_cast, Fin.cast_eq_self, r'] using h
  have hCref' : ∀ m (j : Fin (D (m + 1)).length),
      closure ((C (m + 1)).link (finCongr (hlen (m + 1)).symm j)) ⊆
        (C m).link (finCongr (hlen m).symm (r' m j)) := fun m j ↦ by
    have h := hCref m (finCongr (hlen (m + 1)).symm j)
    simpa only [finCongr_apply, Fin.cast_cast, Fin.cast_eq_self, ge_iff_le, r'] using h
  obtain ⟨g, hg_cont, hg_mem, hg_uniq⟩ :=
    map_chains D C (fun m ↦ (hlen m).symm) hCmesh r' hDref' hCref'
  have hgf : ∀ x, g (f x) = x := fun x ↦ by
    symm
    apply hg_uniq (f x) x
    intro m
    obtain ⟨j, hxj, hfj⟩ := mem_iUnion₂.mp (hf_mem (m + 1) x)
    refine mem_iUnion₂.mpr ⟨finCongr (hlen m) (r m j), hDref m j hfj, ?_⟩
    simpa only [finCongr_apply, Fin.cast_cast,
        Fin.cast_eq_self] using subset_closure (hCref m j (subset_closure hxj))
  have hfg : ∀ y, f (g y) = y := fun y ↦ by
    symm
    apply hf_uniq (g y) y
    intro m
    obtain ⟨j, hyj, hgj⟩ := mem_iUnion₂.mp (hg_mem (m + 1) y)
    refine mem_iUnion₂.mpr ⟨finCongr (hlen m).symm (r' m j), hCref' m j hgj, ?_⟩
    simpa only [finCongr_apply, Fin.cast_cast,
        Fin.cast_eq_self] using subset_closure (hDref' m j (subset_closure hyj))
  let h : Y ≃ₜ Z :=
    { toFun := f
      invFun := g
      left_inv := hgf
      right_inv := hfg
      continuous_toFun := hf_cont
      continuous_invFun := hg_cont }
  refine ⟨h, ?_, ?_⟩
  · symm
    apply hf_uniq p p'
    intro m
    obtain ⟨s, hs⟩ := (C m).exists_mem p
    obtain ⟨t, ht⟩ := (D m).exists_mem p'
    have hst : finCongr (hlen m) s = t := Fin.ext (by
      change s.val = t.val; rw [hp m s hs, hp' m t ht])
    exact mem_iUnion₂.mpr ⟨s, hs, hst ▸ subset_closure ht⟩
  · symm
    apply hf_uniq q q'
    intro m
    obtain ⟨s, hs⟩ := (C m).exists_mem q
    obtain ⟨t, ht⟩ := (D m).exists_mem q'
    have hst : finCongr (hlen m) s = t := Fin.ext (by
      change s.val = t.val; rw [hq m s hs, hq' m t ht, hlen m])
    exact mem_iUnion₂.mpr ⟨s, hs, hst ▸ subset_closure ht⟩

/-- Data carried at stage `m` of the back-and-forth construction between `(p, q)` and `(p', q')`. -/
private structure Stage (p q : X) (p' q' : PseudoArcConstruction.Space) (m : ℕ) where
  C : TautCoverChain X
  D : TautCoverChain PseudoArcConstruction.Space
  len_ge : 2 ≤ C.length
  len_eq : C.length = D.length
  C_mesh : C.HasMesh (1 / (m + 1 : ℝ))
  D_mesh : D.HasMesh (1 / (m + 1 : ℝ))
  p_excl : ∀ s : Fin C.length, p ∈ C.link s → s.val = 0
  q_excl : ∀ s : Fin C.length, q ∈ C.link s → s.val = C.length - 1
  p'_excl : ∀ s : Fin D.length, p' ∈ D.link s → s.val = 0
  q'_excl : ∀ s : Fin D.length, q' ∈ D.link s → s.val = D.length - 1

/-- Base stage (`m = 0`) of the back-and-forth construction: equalize lengths of two mesh-`< 1`
endpoint chains by monotone subdivision. -/
private theorem initial (hNest : HasNestedSubcontinua X)
    (hch : IsChainableContinuum X) {p q : X} {p' q' : PseudoArcConstruction.Space}
    (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p') :
    Nonempty (Stage p q p' q' 0) := by
  obtain ⟨C0, hC02, hC0m, hC0p, hC0q⟩ :=
    endpoints hNest hch hpq (by norm_num : (0 : ℝ) < 1)
  obtain ⟨D0, hD02, hD0m, hD0p, hD0q⟩ :=
    exists_tautCoverChain_endpoints hp'q' (by norm_num : (0 : ℝ) < 1)
  let M := max C0.length D0.length
  have hM2 : 2 ≤ M := le_trans hC02 (le_max_left _ _)
  let sC : Fin M → Fin C0.length := fun i ↦ ⟨min i.val (C0.length - 1), by omega⟩
  have hsC_mono : Monotone sC := fun a b hab ↦ by
    change min a.val (C0.length - 1) ≤ min b.val (C0.length - 1)
    have : a.val ≤ b.val := hab; omega
  have hsC_walk : IsWalk sC := fun i hi ↦ by dsimp [sC]; omega
  obtain ⟨C, hClen, hCp, hCq, hCsub⟩ := C0.exists_monotone_subdivision hC02 hC0p hC0q hM2 sC
    hsC_mono hsC_walk (by simp [sC]) (by dsimp [sC]; omega)
  let sD : Fin M → Fin D0.length := fun i ↦ ⟨min i.val (D0.length - 1), by omega⟩
  have hsD_mono : Monotone sD := fun a b hab ↦ by
    change min a.val (D0.length - 1) ≤ min b.val (D0.length - 1)
    have : a.val ≤ b.val := hab; omega
  have hsD_walk : IsWalk sD := fun i hi ↦ by dsimp [sD]; omega
  obtain ⟨D, hDlen, hDp, hDq, hDsub⟩ := D0.exists_monotone_subdivision hD02 hD0p hD0q hM2 sD
    hsD_mono hsD_walk (by simp [sD]) (by dsimp [sD]; omega)
  refine ⟨⟨C, D, by omega, by omega, ?_, ?_, hCp, hCq, hDp, hDq⟩⟩
  · intro i x hx y hy
    have h1 := hC0m _ x (hCsub i (subset_closure hx)) y (hCsub i (subset_closure hy))
    simpa only [CharP.cast_eq_zero, zero_add, ne_eq, one_ne_zero, not_false_eq_true, div_self,
        gt_iff_lt] using h1
  · intro i x hx y hy
    have h1 := hD0m _ x (hDsub i (subset_closure hx)) y (hDsub i (subset_closure hy))
    simpa only [CharP.cast_eq_zero, zero_add, ne_eq, one_ne_zero, not_false_eq_true, div_self,
        gt_iff_lt] using h1

/-- Inductive step (`m → m + 1`) of the back-and-forth construction: refine `C`, realize in `D`,
then refine `D'`, realize in `C'`. -/
private theorem step_exists (hNest : HasNestedSubcontinua X)
    (hch : IsChainableContinuum X) {p q : X} {p' q' : PseudoArcConstruction.Space}
    (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p') {m : ℕ}
    (S : Stage p q p' q' m) :
    ∃ (S' : Stage p q p' q' (m + 1))
      (r : Fin S'.C.length → Fin S.C.length),
      (∀ j : Fin S'.C.length, closure (S'.C.link j) ⊆ S.C.link (r j)) ∧
      (∀ j : Fin S'.C.length,
        closure (S'.D.link (finCongr S'.len_eq j)) ⊆
          S.D.link (finCongr S.len_eq (r j))) := by
  have hchain_pq : ∀ ε > 0, ∃ E : TautCoverChain X, E.HasMesh ε ∧
      (∀ s : Fin E.length, p ∈ E.link s → s.val = 0) ∧
      (∀ s : Fin E.length, q ∈ E.link s → s.val = E.length - 1) := fun ε hε ↦ by
    obtain ⟨E, _, h1, h2, h3⟩ := endpoints hNest hch hpq hε; exact ⟨E, h1, h2, h3⟩
  have hchain_p'q' : ∀ ε > 0, ∃ E : TautCoverChain PseudoArcConstruction.Space, E.HasMesh ε ∧
      (∀ s : Fin E.length, p' ∈ E.link s → s.val = 0) ∧
      (∀ s : Fin E.length, q' ∈ E.link s → s.val = E.length - 1) := fun ε hε ↦ by
    obtain ⟨E, _, h1, h2, h3⟩ := exists_tautCoverChain_endpoints hp'q' hε; exact ⟨E, h1, h2, h3⟩
  let μ : ℝ := 1 / ((m + 1 : ℕ) + 1 : ℝ)
  have hμ : 0 < μ := by dsimp [μ]; positivity
  -- Half-step 1: refine S.C to C' of mesh < min μ δ_C, realize pattern in S.D to get D'.
  obtain ⟨δC, hδC, hrefC⟩ := S.C.exists_fine_refinement_walk
  obtain ⟨C', hC'2, hC'm, hC'p, hC'q⟩ :=
    endpoints hNest hch hpq (lt_min hμ hδC)
  have hC'm_μ : C'.HasMesh μ := fun i x hx y hy ↦ (hC'm i x hx y hy).trans_le (min_le_left _ _)
  have hC'm_δ : C'.HasMesh δC := fun i x hx y hy ↦ (hC'm i x hx y hy).trans_le (min_le_right _ _)
  obtain ⟨r₁, hr₁_walk, hr₁_sub, hr₁_uniq⟩ := hrefC C' hC'm_δ
  have hr₁_0 : (r₁ ⟨0, by omega⟩).val = 0 := by
    obtain ⟨s, hs⟩ := C'.exists_mem p
    have hs0 : s = ⟨0, by omega⟩ := Fin.ext (hC'p s hs)
    have h0 := hr₁_uniq p s ⟨0, by have := S.len_ge; omega⟩ hs
      (fun t ht ↦ Fin.ext (S.p_excl t ht))
    rw [← hs0, h0]
  have hr₁_last : (r₁ ⟨C'.length - 1, by omega⟩).val = S.C.length - 1 := by
    obtain ⟨s, hs⟩ := C'.exists_mem q
    have hsl : s = ⟨C'.length - 1, by omega⟩ := Fin.ext (hC'q s hs)
    have hl := hr₁_uniq q s ⟨S.C.length - 1, by have := S.len_ge; omega⟩ hs
      (fun t ht ↦ Fin.ext (S.q_excl t ht))
    rw [← hsl, hl]
  let r₁D : Fin C'.length → Fin S.D.length := fun j ↦ finCongr S.len_eq (r₁ j)
  obtain ⟨D', hD'len, hD'p', hD'q', hD'sub⟩ :=
    TautCoverChain.exists_pattern_realization PseudoArcConstruction.hasNestedSubcontinua hchain_p'q'
      (C'.length - S.D.length) S.D (by have := S.len_ge; have := S.len_eq; omega)
      S.p'_excl S.q'_excl hC'2 r₁D rfl hr₁_walk hr₁_0 (by
        change (r₁ ⟨C'.length - 1, by omega⟩).val = S.D.length - 1
        rw [hr₁_last, S.len_eq])
  -- Half-step 2: refine D' to D'' of mesh < min μ δ_D', realize pattern in C' to get C''.
  obtain ⟨δD', hδD', hrefD'⟩ := D'.exists_fine_refinement_walk
  obtain ⟨D'', hD''2, hD''m, hD''p', hD''q'⟩ :=
    exists_tautCoverChain_endpoints hp'q' (lt_min hμ hδD')
  have hD''m_μ : D''.HasMesh μ := fun i x hx y hy ↦ (hD''m i x hx y hy).trans_le (min_le_left _ _)
  have hD''m_δ : D''.HasMesh δD' := fun i x hx y hy ↦
    (hD''m i x hx y hy).trans_le (min_le_right _ _)
  obtain ⟨r₂, hr₂_walk, hr₂_sub, hr₂_uniq⟩ := hrefD' D'' hD''m_δ
  have hr₂_0 : (r₂ ⟨0, by omega⟩).val = 0 := by
    obtain ⟨s, hs⟩ := D''.exists_mem p'
    have hs0 : s = ⟨0, by omega⟩ := Fin.ext (hD''p' s hs)
    have h0 := hr₂_uniq p' s ⟨0, by omega⟩ hs (fun t ht ↦ Fin.ext (hD'p' t ht))
    rw [← hs0, h0]
  have hr₂_last : (r₂ ⟨D''.length - 1, by omega⟩).val = D'.length - 1 := by
    obtain ⟨s, hs⟩ := D''.exists_mem q'
    have hsl : s = ⟨D''.length - 1, by omega⟩ := Fin.ext (hD''q' s hs)
    have hl := hr₂_uniq q' s ⟨D'.length - 1, by omega⟩ hs (fun t ht ↦ Fin.ext (hD'q' t ht))
    rw [← hsl, hl]
  let r₂C : Fin D''.length → Fin C'.length := fun j ↦ finCongr hD'len (r₂ j)
  obtain ⟨C'', hC''len, hC''p, hC''q, hC''sub⟩ :=
    TautCoverChain.exists_pattern_realization hNest hchain_pq
      (D''.length - C'.length) C' hC'2 hC'p hC'q hD''2 r₂C rfl hr₂_walk hr₂_0 (by
        change (r₂ ⟨D''.length - 1, by omega⟩).val = C'.length - 1
        rw [hr₂_last, hD'len])
  have hC''m_μ : C''.HasMesh μ := fun j x hx y hy ↦
    hC'm_μ _ x (hC''sub j (subset_closure hx)) y (hC''sub j (subset_closure hy))
  let S' : Stage p q p' q' (m + 1) :=
    ⟨C'', D'', by omega, hC''len, hC''m_μ, hD''m_μ, hC''p, hC''q, hD''p', hD''q'⟩
  let r : Fin S'.C.length → Fin S.C.length := fun j ↦ r₁ (r₂C (finCongr hC''len j))
  refine ⟨S', r, ?_, ?_⟩
  · intro j
    have hjLt : j.val < C''.length := j.isLt
    have hsub := hC''sub j
    have heq : (⟨j.val, by omega⟩ : Fin D''.length) = finCongr hC''len j := rfl
    exact hsub.trans (subset_closure.trans (heq ▸ hr₁_sub (r₂C ⟨j.val, by omega⟩)))
  · intro j
    have h1 : closure (D''.link (finCongr hC''len j)) ⊆ D'.link (r₂ (finCongr hC''len j)) :=
      hr₂_sub (finCongr hC''len j)
    have hr2lt : (r₂ (finCongr hC''len j)).val < C'.length := by
      have := (r₂ (finCongr hC''len j)).isLt; omega
    have h2 : D'.link (r₂ (finCongr hC''len j)) ⊆
        S.D.link (r₁D ⟨(r₂ (finCongr hC''len j)).val, hr2lt⟩) :=
      subset_closure.trans (hD'sub (r₂ (finCongr hC''len j)))
    have hidx : r₁D ⟨(r₂ (finCongr hC''len j)).val, hr2lt⟩ = finCongr S.len_eq (r j) := by
      apply Fin.ext; rfl
    exact h1.trans (hidx ▸ h2)

private theorem between
    (hNest : HasNestedSubcontinua X)
    (hch : IsChainableContinuum X) {p q : X} {p' q' : PseudoArcConstruction.Space}
    (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p') :
    ∃ h : X ≃ₜ PseudoArcConstruction.Space,
      h p = p' ∧ h q = q' := by
  let S0 : Stage p q p' q' 0 := Classical.choice (initial hNest hch hpq hp'q')
  let step : ∀ m, Stage p q p' q' m → Stage p q p' q' (m + 1) :=
    fun _ S ↦ Classical.choose (step_exists hNest hch hpq hp'q' S)
  let S : ∀ m, Stage p q p' q' m := Nat.rec S0 step
  have hstep : ∀ m, ∃ r : Fin (S (m + 1)).C.length → Fin (S m).C.length,
      (∀ j, closure ((S (m + 1)).C.link j) ⊆ (S m).C.link (r j)) ∧
      (∀ j, closure ((S (m + 1)).D.link (finCongr (S (m + 1)).len_eq j)) ⊆
        (S m).D.link (finCongr (S m).len_eq (r j))) := fun m ↦
    Classical.choose_spec (step_exists hNest hch hpq hp'q' (S m))
  choose r hCref hDref using hstep
  exact match_chains (fun m ↦ (S m).C) (fun m ↦ (S m).D)
    (fun m ↦ (S m).len_eq) (fun m ↦ (S m).C_mesh) (fun m ↦ (S m).D_mesh) r hCref hDref
    (fun m ↦ (S m).p_excl) (fun m ↦ (S m).q_excl) (fun m ↦ (S m).p'_excl) (fun m ↦ (S m).q'_excl)

omit [CompactSpace X] [Nontrivial X] in
private theorem indecomp (h : HasNestedSubcontinua X) : IndecomposableSpace X := by
  intro A B ca pa cb pb hu
  by_contra! hn
  obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem _).mp hn.1
  obtain ⟨b, hb⟩ := (ne_univ_iff_exists_notMem _).mp hn.2
  have hcov : univ ⊆ A ∪ B := hu.ge
  have ha' := (hcov (mem_univ a)).resolve_left ha
  have hb' := (hcov (mem_univ b)).resolve_right hb
  obtain ⟨x, _, hx⟩ := isPreconnected_closed_iff.mp isPreconnected_univ
    A B ca.isClosed cb.isClosed hcov ⟨b, mem_univ b, hb'⟩ ⟨a, mem_univ a, ha'⟩
  exact (h A B ca pa cb pb ⟨x, hx⟩).elim (fun h ↦ hb (h hb')) (fun h ↦ ha (h ha'))

omit [ConnectedSpace X] [CompactSpace X] [Nontrivial X] in
/-- Bing's identification of a nondegenerate hereditarily indecomposable chainable
metric continuum with the pseudo-arc. -/
theorem bing (hi : IsHereditarilyIndecomposable X) (hc : IsChainableContinuum X) :
    Nonempty (X ≃ₜ PseudoArcConstruction.Space) := by
  have : CompactSpace X := hi.1.2.1
  have : ConnectedSpace X := hi.1.2.2.1
  have : Nontrivial X := hi.1.1
  have hn := nested_of_hi hi
  obtain ⟨p⟩ := (inferInstance : Nonempty X)
  obtain ⟨q, hq⟩ := (ne_univ_iff_exists_notMem _).mp ((indecomp hn).composant_ne_univ p)
  obtain ⟨p'⟩ := (inferInstance : Nonempty PseudoArcConstruction.Space)
  obtain ⟨q', hq'⟩ :=
    (ne_univ_iff_exists_notMem _).mp (pseudoArc_indecomposable.composant_ne_univ p')
  obtain ⟨e, _, _⟩ := between hn hc hq hq'
  exact ⟨e⟩

end

end TopologyByExample.OpenProblems.TierS.Op0088

end
end _Consolidated_011

-- Source: TbeOp0088/Fiber.lean
section _Consolidated_012

/-!
# Intersections and projections of fiber products

We use compactness to pass to intersections of decreasing families of closed
sets and to project closed parts of a fiber product onto the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088

variable {A B X : Type*} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace X]
  [CompactSpace A] [T2Space A] [CompactSpace B] [T2Space B] [T2Space X]
  {f : A → X} {g : B → X} {s : Set A} {t : Set B}

/-- The part of the fiber product lying in the specified rectangle. -/
def fiber (f : A → X) (g : B → X) (s : Set A) (t : Set B) : Set (A × B) :=
  {p | p.1 ∈ s ∧ p.2 ∈ t ∧ f p.1 = g p.2}

omit [CompactSpace A] [T2Space A] [CompactSpace B] [T2Space B] in
/-- The restricted fiber product of closed sets is closed. -/
theorem closed_fiber (hf : Continuous f) (hg : Continuous g) (hs : IsClosed s)
    (ht : IsClosed t) : IsClosed (fiber f g s t) :=
  (hs.preimage continuous_fst).inter ((ht.preimage continuous_snd).inter
    (isClosed_eq (hf.comp continuous_fst) (hg.comp continuous_snd)))

omit [T2Space A] in
private theorem meet_iInter {ι : Type*} [Nonempty ι] {S : ι → Set A}
    (hd : Directed (· ⊇ ·) S) (hs : ∀ i, IsClosed (S i))
    {R : Set A} (hr : IsClosed R) (hh : ∀ i, (S i ∩ R).Nonempty) :
    ((⋂ i, S i) ∩ R).Nonempty := by
  have hdd : Directed (· ⊇ ·) (fun i ↦ S i ∩ R) := by
    intro i j
    obtain ⟨k, hik, hjk⟩ := hd i j
    exact ⟨k, inter_subset_inter_left R hik, inter_subset_inter_left R hjk⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun i ↦ S i ∩ R) hdd hh (fun i ↦ ((hs i).inter hr).isCompact) (fun i ↦ (hs i).inter hr)
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  exact ⟨x, mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).1, (mem_iInter.mp hx i₀).2⟩

omit [T2Space A] in
private theorem image_iInter_of_directed {ι : Type*} [Nonempty ι] {S : ι → Set A}
    (hf : Continuous f) (hd : Directed (· ⊇ ·) S) (hs : ∀ i, IsClosed (S i)) :
    f '' (⋂ i, S i) = ⋂ i, f '' S i := by
  refine Subset.antisymm (image_iInter_subset _ _) ?_
  intro x hx
  obtain ⟨a, ha, he⟩ := meet_iInter hd hs (isClosed_singleton.preimage hf) (fun i ↦ by
    obtain ⟨b, hb, hb'⟩ := mem_iInter.mp hx i
    exact ⟨b, hb, hb'⟩)
  exact ⟨a, ha, he⟩

private theorem connected_iInter {ι : Type*} [Nonempty ι] {S : ι → Set A}
    (hd : Directed (· ⊇ ·) S) (hs : ∀ i, IsClosed (S i)) (hc : ∀ i, IsPreconnected (S i)) :
    IsPreconnected (⋂ i, S i) := by
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_iInter hs)]
  intro U V hU hV hcov hdj
  by_contra! hn
  obtain ⟨a, ha, hav⟩ := not_subset.mp hn.2
  obtain ⟨b, hb, hbu⟩ := not_subset.mp hn.1
  obtain ⟨W, Z, hW, hZ, hu, hv, hwz⟩ := normal_separation hU hV hdj
  have hskip (i : ι) : (S i ∩ (W ∪ Z)ᶜ).Nonempty := by
    by_contra h
    have hsub : S i ⊆ W ∪ Z := fun x hx ↦ by_contra fun hn' ↦ h ⟨x, hx, hn'⟩
    obtain ⟨x, _, hx, hx'⟩ := hc i W Z hW hZ hsub
      ⟨a, mem_iInter.mp ha i, hu ((hcov ha).resolve_right hav)⟩
      ⟨b, mem_iInter.mp hb i, hv ((hcov hb).resolve_left hbu)⟩
    exact hwz.notMem_of_mem_left hx hx'
  obtain ⟨x, hx, hnc⟩ := meet_iInter hd hs (hW.union hZ).isClosed_compl hskip
  exact hnc (union_subset_union hu hv (hcov hx))

private def Hit (f : A → X) (g : B → X) (s : Set A) (t : Set B) (R : Set (A × B)) : Prop :=
  ∃ a ∈ s, ∃ b ∈ t, f a = g b ∧ (a, b) ∈ R

variable {R : Set (A × B)}

private def proj (f : A → X) (g : B → X) (t : Set B) (C : Set (A × B)) : Set A :=
  {a | ∃ b ∈ t, f a = g b ∧ (a, b) ∈ C}

omit [T2Space B] in
private theorem closed_proj (hf : Continuous f) (hg : Continuous g) (ht : IsClosed t)
    (hr : IsClosed R) : IsClosed (proj f g t R) := by
  have he : proj f g t R = Prod.fst '' (fiber f g univ t ∩ R) := by
    ext a
    constructor
    · rintro ⟨b, hb, he, hr'⟩
      exact ⟨(a, b), ⟨⟨mem_univ _, hb, he⟩, hr'⟩, rfl⟩
    · rintro ⟨⟨a', b⟩, ⟨⟨_, hb, he⟩, hr'⟩, rfl⟩
      exact ⟨b, hb, he, hr'⟩
  rw [he]
  exact continuous_fst.isClosedMap _ ((closed_fiber hf hg isClosed_univ ht).inter hr)

end TopologyByExample.OpenProblems.TierS.Op0088

end
end _Consolidated_012

-- Source: TbeOp0088/Order.lean
section _Consolidated_013


/-!
# Downward reachability over a hereditarily indecomposable space

A cut in a compact set of vertically ordered fibers is a relatively clopen subset
which is downward closed on each fiber. The intersection of all cuts containing a
point is its reachable set. Its projection is a continuum. In the absence of
nontrivial cuts, reachability restricted to the inverse image of a subcontinuum
still projects onto the entire subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088

namespace Vertical

variable {A X : Type} [TopologicalSpace A] [TopologicalSpace X]
  {f : A → X} {h : A → ℝ} {S T C D : Set A} {a b : A}

/-- A relatively clopen, fiberwise downward closed subset. -/
structure Cut (f : A → X) (h : A → ℝ) (S C : Set A) : Prop where
  sub : C ⊆ S
  c : IsClosed C
  d : IsClosed (S \ C)
  down : ∀ ⦃a b⦄, a ∈ C → b ∈ S → f a = f b → h b ≤ h a → b ∈ C

/-- A compact region admitting no nontrivial cut. -/
structure Strong (f : A → X) (h : A → ℝ) (S : Set A) : Prop where
  c : IsClosed S
  all : ∀ ⦃C⦄, Cut f h S C → C.Nonempty → S ⊆ C

omit [TopologicalSpace X] in
private theorem Cut.restrict (u : Cut f h S C) (ht : IsClosed T) (hs : T ⊆ S) :
    Cut f h T (T ∩ C) := by
  refine ⟨inter_subset_left, ht.inter u.c, ?_, ?_⟩
  · rw [show T \ (T ∩ C) = T ∩ (S \ C) from Set.ext (fun x ↦ by
      simp only [mem_sdiff, mem_inter_iff]; specialize @hs x; tauto)]
    exact ht.inter u.d
  · exact fun _ _ hx hy he hl ↦ ⟨hy, u.down hx.2 (hs hy) he hl⟩

omit [TopologicalSpace X] in
private theorem Cut.trans (u : Cut f h S C) (v : Cut f h C D) : Cut f h S D := by
  refine ⟨v.sub.trans u.sub, v.c, ?_, ?_⟩
  · rw [show S \ D = (S \ C) ∪ (C \ D) from Set.ext (fun x ↦ by
      have h1 := @u.sub x
      have h2 := @v.sub x
      simp only [mem_sdiff, mem_union]; tauto)]
    exact u.d.union v.d
  · exact fun _ _ hx hy he hl ↦ v.down hx (u.down (v.sub hx) hy he hl) he hl

omit [TopologicalSpace X] in
private theorem Cut.inter (u : Cut f h S C) (v : Cut f h S D) : Cut f h S (C ∩ D) :=
  u.trans (v.restrict u.c u.sub)

omit [TopologicalSpace X] in
private theorem cut_self (f : A → X) (h : A → ℝ) (cs : IsClosed S) : Cut f h S S :=
  ⟨Subset.rfl, cs, by simp, fun _ _ _ hb _ _ ↦ hb⟩

/-- The set reachable from a point by staying on the same side of every cut
containing it. -/
def reach (f : A → X) (h : A → ℝ) (S : Set A) (a : A) : Set A :=
  ⋂ C : {C : Set A // Cut f h S C ∧ a ∈ C}, C.val

section Basic
omit [TopologicalSpace X]

private theorem self_mem (f : A → X) (h : A → ℝ) (S : Set A) (a : A) : a ∈ reach f h S a :=
  mem_iInter.mpr fun i ↦ i.property.2

private theorem reach_le (u : Cut f h S C) (ha : a ∈ C) : reach f h S a ⊆ C :=
  fun _ hb ↦ mem_iInter.mp hb ⟨C, u, ha⟩

private theorem closed_reach : IsClosed (reach f h S a) :=
  isClosed_iInter fun i ↦ i.property.1.c

private theorem reach_sub (cs : IsClosed S) (ha : a ∈ S) : reach f h S a ⊆ S :=
  reach_le (cut_self _ _ cs) ha

private theorem reach_down (ha : b ∈ reach f h S a) {c : A} (hc : c ∈ S)
    (he : f b = f c) (hl : h c ≤ h b) : c ∈ reach f h S a :=
  mem_iInter.mpr fun i ↦ i.property.1.down (mem_iInter.mp ha i) hc he hl

private theorem reach_trans (hb : b ∈ reach f h S a) : reach f h S b ⊆ reach f h S a :=
  fun _ hc ↦ mem_iInter.mpr fun i ↦ reach_le i.property.1 (mem_iInter.mp hb i) hc

end Basic

variable [CompactSpace A] [T2Space X]

private theorem small_member {ι : Type} [Nonempty ι] {K : ι → Set A}
    (hd : Directed (· ⊇ ·) K) (hc : ∀ i, IsClosed (K i))
    {U : Set A} (hu : IsOpen U) (hs : (⋂ i, K i) ⊆ U) : ∃ i, K i ⊆ U := by
  have hdj : Disjoint Uᶜ (⋂ i, K i) := disjoint_left.mpr fun _ h h' ↦ h (hs h')
  obtain ⟨w, hw⟩ := hu.isClosed_compl.isCompact.elim_finite_subfamily_closed K hc hdj
  obtain ⟨i, hi⟩ := hd.finset_le w
  exact ⟨i, fun _ h ↦ by_contra fun hh ↦ hw.notMem_of_mem_left hh
    (mem_iInter₂.mpr fun j hj ↦ hi j hj h)⟩

omit [TopologicalSpace X] [T2Space X] in
private theorem reach_small (cs : IsClosed S) (ha : a ∈ S)
    {U : Set A} (hu : IsOpen U) (hs : reach f h S a ⊆ U) :
    ∃ C, Cut f h S C ∧ a ∈ C ∧ C ⊆ U := by
  let I := {C : Set A // Cut f h S C ∧ a ∈ C}
  have : Nonempty I := ⟨⟨S, cut_self _ _ cs, ha⟩⟩
  have hd : Directed (· ⊇ ·) (fun i : I ↦ i.val) :=
    fun i j ↦ ⟨⟨i.val ∩ j.val, i.property.1.inter j.property.1,
      i.property.2, j.property.2⟩, inter_subset_left, inter_subset_right⟩
  obtain ⟨i, hi⟩ := small_member hd (fun i ↦ i.property.1.c) hu hs
  exact ⟨i.val, i.property.1, i.property.2, hi⟩

private theorem Cut.neighborhood (cf : Continuous f) (ch : Continuous h) (u : Cut f h S C) :
    ∃ W, IsOpen W ∧ S ⊆ W ∧ ∀ T, IsClosed T → S ⊆ T → T ⊆ W →
      ∃ D, Cut f h T D ∧ C ⊆ D ∧ S ∩ D ⊆ C := by
  let E := {p : A × A | f p.1 = f p.2} ∩ {p | h p.2 ≤ h p.1}
  have ce : IsClosed E := (isClosed_eq (cf.comp continuous_fst) (cf.comp continuous_snd)).inter
    (isClosed_le (ch.comp continuous_snd) (ch.comp continuous_fst))
  have sep : C ×ˢ (S \ C) ⊆ Eᶜ := fun _ hx he ↦
    hx.2.2 (u.down hx.1 hx.2.1 he.1 he.2)
  obtain ⟨U, V, hu, hv, hcu, hdv, he⟩ := generalized_tube_lemma u.c.isCompact
    u.d.isCompact ce.isOpen_compl sep
  have dj : Disjoint U V := disjoint_left.mpr fun x h0 k ↦
    he (show (x, x) ∈ U ×ˢ V from ⟨h0, k⟩) ⟨rfl, le_refl (h x)⟩
  refine ⟨U ∪ V, hu.union hv, fun x hx ↦ ?_, fun T ct hst ht ↦ ?_⟩
  · by_cases h : x ∈ C
    · exact Or.inl (hcu h)
    · exact Or.inr (hdv ⟨hx, h⟩)
  · have eq : T \ V = T ∩ U := by
      ext x
      exact ⟨fun h ↦ ⟨h.1, (ht h.1).resolve_right h.2⟩,
        fun h ↦ ⟨h.1, dj.notMem_of_mem_left h.2⟩⟩
    refine ⟨T ∩ U, ⟨inter_subset_left, eq ▸ ct.sdiff hv, ?_, ?_⟩,
      fun _ hx ↦ ⟨hst (u.sub hx), hcu hx⟩, ?_⟩
    · simpa only [inter_comm, sdiff_inf_self_right] using ct.sdiff hu
    · intro x y hx hy heq hle
      exact ⟨hy, (ht hy).resolve_right fun hyv ↦
        he (show (x, y) ∈ U ×ˢ V from ⟨hx.2, hyv⟩) ⟨heq, hle⟩⟩
    · intro x hx
      exact by_contra fun h ↦ dj.notMem_of_mem_left hx.2.2 (hdv ⟨hx.1, h⟩)

private theorem reach_internal (cf : Continuous f) (ch : Continuous h)
    (cs : IsClosed S) (ha : a ∈ S) {C : Set A} (u : Cut f h (reach f h S a) C) (hx : a ∈ C) :
    reach f h S a ⊆ C := by
  obtain ⟨W, hw, hsw, helper⟩ := u.neighborhood cf ch
  obtain ⟨T, ht, hat, htw⟩ := reach_small cs ha hw hsw
  obtain ⟨D, hd, hcd, hrd⟩ := helper T ht.c (reach_le ht hat) htw
  exact fun _ hr ↦ hrd ⟨hr, reach_le (ht.trans hd) (hcd hx) hr⟩

private theorem image_reach_connected (cf : Continuous f) (ch : Continuous h)
    (cs : IsClosed S) (ha : a ∈ S) : IsPreconnected (f '' reach f h S a) := by
  let F := reach f h S a
  have hc : IsClosed F := closed_reach
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (cf.isClosedMap _ hc)]
  intro U V cu cv hsub hd
  have aux (P Q : Set X) (cp : IsClosed P) (cq : IsClosed Q)
      (cov : f '' F ⊆ P ∪ Q) (dj : Disjoint P Q) (hp : f a ∈ P) : f '' F ⊆ P := by
    have eq : F \ (F ∩ f ⁻¹' P) = F ∩ f ⁻¹' Q := by
      ext x
      constructor
      · intro hx
        exact ⟨hx.1, (cov (mem_image_of_mem _ hx.1)).resolve_left fun h ↦ hx.2 ⟨hx.1, h⟩⟩
      · exact fun hx ↦ ⟨hx.1, fun h ↦ dj.notMem_of_mem_left h.2 hx.2⟩
    have u : Cut f h F (F ∩ f ⁻¹' P) :=
      ⟨inter_subset_left, hc.inter (cp.preimage cf), eq.symm ▸ hc.inter (cq.preimage cf),
        fun x y hx hy he _ ↦ ⟨hy, show f y ∈ P from he ▸ (show f x ∈ P from hx.2)⟩⟩
    exact image_subset_iff.mpr ((reach_internal cf ch cs ha u ⟨self_mem _ _ _ _, hp⟩).trans
      inter_subset_right)
  exact (hsub (mem_image_of_mem f (self_mem _ _ _ _))).imp
    (aux U V cu cv hsub hd) (aux V U cv cu (hsub.trans (union_comm U V).le) hd.symm)

omit [T2Space X] in
private theorem Strong.bump (st : Strong f h S) (cf : Continuous f)
    {V : Set X} (hv : IsOpen V) (hn : (f '' S ∩ V).Nonempty) (ha : a ∈ S \ f ⁻¹' V) :
    (f '' reach f h (S \ f ⁻¹' V) a ∩ closure V).Nonempty := by
  by_contra hmiss
  have cs := st.c.sdiff (hv.preimage cf)
  have hs : reach f h (S \ f ⁻¹' V) a ⊆ f ⁻¹' (closure V)ᶜ :=
    fun _ hx hc ↦ hmiss ⟨_, mem_image_of_mem f hx, hc⟩
  obtain ⟨C, u, hx, hC⟩ :=
    reach_small cs ha (isClosed_closure.isOpen_compl.preimage cf) hs
  have eq : S \ C = ((S \ f ⁻¹' V) \ C) ∪ (S ∩ f ⁻¹' closure V) := by
    ext x
    constructor
    · intro h
      by_cases he : f x ∈ V
      · exact Or.inr ⟨h.1, subset_closure he⟩
      · exact Or.inl ⟨⟨h.1, he⟩, h.2⟩
    · rintro (h | h)
      · exact ⟨h.1.1, h.2⟩
      · exact ⟨h.1, fun e ↦ hC e h.2⟩
  have u' : Cut f h S C := by
    refine ⟨u.sub.trans sdiff_subset, u.c, ?_, ?_⟩
    · rw [eq]
      exact u.d.union (st.c.inter (isClosed_closure.preimage cf))
    · intro x y hx hy he hl
      exact u.down hx ⟨hy, fun h ↦ (u.sub hx).2 (show f x ∈ V from he.symm ▸
        (show f y ∈ V from h))⟩ he hl
  obtain ⟨_, ⟨x, hx', rfl⟩, hfx⟩ := hn
  exact (u.sub (st.all u' ⟨a, hx⟩ hx')).2 hfx

private theorem Strong.surj (st : Strong f h S) (hi : HasNestedSubcontinua X)
    (cf : Continuous f) (ch : Continuous h) {K : Set X} (hk : IsCompact K)
    (hp : IsPreconnected K) (hs : K ⊆ f '' S) (ha : a ∈ S ∩ f ⁻¹' K) :
    K ⊆ f '' reach f h (S ∩ f ⁻¹' K) a := by
  let T := S ∩ f ⁻¹' K
  let F := reach f h T a
  by_contra hn
  obtain ⟨x, hx, hx'⟩ := not_subset.mp hn
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := SeparatedNhds.of_isCompact_isCompact
    (show IsCompact (f '' F) from closed_reach.isCompact.image cf)
    isCompact_singleton (disjoint_singleton_right.mpr hx')
  have haV : a ∈ S \ f ⁻¹' V :=
    ⟨ha.1, hd.notMem_of_mem_left (hU (mem_image_of_mem _ (self_mem _ _ _ _)))⟩
  let G := reach f h (S \ f ⁻¹' V) a
  have cs := st.c.sdiff (hv.preimage cf)
  have hg : G ⊆ S \ f ⁻¹' V := reach_sub cs haV
  have hgk : f '' G ⊆ K := by
    apply (hi _ _ (closed_reach.isCompact.image cf) (image_reach_connected cf ch cs haV)
      hk hp ⟨f a, mem_image_of_mem _ (self_mem _ _ _ _), ha.2⟩).resolve_right
    intro h
    obtain ⟨y, hy, he⟩ := h hx
    exact (hg hy).2 (hV he)
  have hgt : G ⊆ T := subset_inter (hg.trans sdiff_subset) (image_subset_iff.mp hgk)
  have hgf : G ⊆ F := by
    intro b hb
    exact mem_iInter.mpr fun i ↦ (reach_internal cf ch cs haV
      (i.property.1.restrict closed_reach hgt) ⟨self_mem _ _ _ _, i.property.2⟩ hb).2
  obtain ⟨z, hz, hv'⟩ := st.bump cf hv ⟨x, hs hx, hV rfl⟩ haV
  exact (hd.closure_right hu).notMem_of_mem_left (hU (image_mono hgf hz)) hv'

private def Low (f : A → X) (h : A → ℝ) (S : Set A) (a : A) : Prop :=
  a ∈ S ∧ ∀ b ∈ S, f b = f a → h a ≤ h b

private theorem Strong.reach_low (st : Strong f h S) (hi : HasNestedSubcontinua X)
    (cf : Continuous f) (ch : Continuous h) {K : Set X} (hk : IsCompact K)
    (hp : IsPreconnected K) (hs : K ⊆ f '' S) (ha : Low f h S a) (hak : f a ∈ K) :
    Strong f h (reach f h (S ∩ f ⁻¹' K) a) := by
  have cs := st.c.inter (hk.isClosed.preimage cf)
  have hat : a ∈ S ∩ f ⁻¹' K := ⟨ha.1, hak⟩
  refine ⟨closed_reach, ?_⟩
  rintro C u ⟨b, hb⟩
  apply reach_internal cf ch cs hat u
  have hb' := u.sub hb
  obtain ⟨c, hc, he⟩ := st.surj hi cf ch hk hp hs (reach_sub cs hat hb') hak
  have hc' := reach_sub cs hat (reach_trans hb' hc)
  have har := reach_down hc hat he (ha.2 _ hc'.1 he)
  have hrt : reach f h _ b ⊆ reach f h _ a := reach_trans hb'
  exact (reach_internal cf ch cs (reach_sub cs hat hb') (u.restrict closed_reach hrt)
    ⟨self_mem _ _ _ _, hb⟩ har).2

/-- Projection of a nonempty strong subset is preconnected. -/
theorem Strong.image (st : Strong f h S) (cf : Continuous f) (ch : Continuous h)
    (hs : S.Nonempty) : IsPreconnected (f '' S) := by
  obtain ⟨a, ha⟩ := hs
  have heq : reach f h S a = S := Subset.antisymm (reach_sub st.c ha)
    (fun _ hx ↦ mem_iInter.mpr fun i ↦ st.all i.property.1 ⟨a, i.property.2⟩ hx)
  rw [← heq]
  exact image_reach_connected cf ch st.c ha

/-- Points inseparable by downward cuts lie in a common strong subset. -/
theorem exists_strong (cf : Continuous f) (ch : Continuous h) (cs : IsClosed S)
    (ha : a ∈ S) (hb : b ∈ S) (hab : ∀ C, Cut f h S C → (a ∈ C ↔ b ∈ C)) :
    ∃ T ⊆ S, Strong f h T ∧ a ∈ T ∧ b ∈ T := by
  let P := {T : Set A | IsClosed T ∧ a ∈ T ∧ b ∈ T ∧
    ∀ C, Cut f h T C → (a ∈ C ↔ b ∈ C)}
  obtain ⟨T, hts, ⟨ct, hat, hbt, eq⟩, hm⟩ := zorn_ge_nonempty₀ P (by
    intro c hc hd t ht
    have : Nonempty c := ⟨⟨t, ht⟩⟩
    let K := ⋂ i : c, i.val
    have dir : Directed (· ⊇ ·) (fun i : c ↦ i.val) := by
      intro i j
      obtain ⟨k, hk, hi, hj⟩ := hd.directedOn _ i.property _ j.property
      exact ⟨⟨k, hk⟩, hi, hj⟩
    have haK : a ∈ K := mem_iInter.mpr fun i ↦ (hc i.property).2.1
    have hbK : b ∈ K := mem_iInter.mpr fun i ↦ (hc i.property).2.2.1
    have cl := fun i : c ↦ (hc i.property).1
    refine ⟨K, ⟨isClosed_iInter cl, haK, hbK, ?_⟩, fun z hz ↦ iInter_subset _ (⟨z, hz⟩ : c)⟩
    intro C u
    obtain ⟨W, hw, hkw, aux⟩ := u.neighborhood cf ch
    obtain ⟨i, hi⟩ := small_member dir cl hw hkw
    obtain ⟨D, v, hcd, hdc⟩ := aux i.val (cl i) (iInter_subset _ i) hi
    have e := (hc i.property).2.2.2 D v
    exact ⟨fun h ↦ hdc ⟨hbK, e.mp (hcd h)⟩, fun h ↦ hdc ⟨haK, e.mpr (hcd h)⟩⟩)
    S ⟨cs, ha, hb, hab⟩
  refine ⟨T, hts, ⟨ct, ?_⟩, hat, hbt⟩
  rintro C u ⟨x, hx⟩
  by_cases hac : a ∈ C
  · exact hm (y := C) ⟨u.c, hac, (eq C u).mp hac, fun D v ↦ eq D (u.trans v)⟩ u.sub
  · have hbc : b ∉ C := mt (eq C u).mpr hac
    have e : ∀ D, Cut f h (T \ C) D → (a ∈ D ↔ b ∈ D) := by
      intro D v
      have w : Cut f h T (C ∪ D) := by
        refine ⟨union_subset u.sub (v.sub.trans sdiff_subset), u.c.union v.c, ?_, ?_⟩
        · rw [← sdiff_sdiff]
          exact v.d
        · intro x y hxy hy he hl
          by_cases hyc : y ∈ C
          · exact Or.inl hyc
          · exact Or.inr (v.down (hxy.resolve_left
              (fun hx ↦ hyc (u.down hx hy he hl))) ⟨hy, hyc⟩ he hl)
      simpa only [mem_union, hac, false_or, hbc] using eq _ w
    have ht := hm (y := T \ C) ⟨u.d, ⟨hat, hac⟩, ⟨hbt, hbc⟩, e⟩ sdiff_subset
    exact ((ht (u.sub hx)).2 hx).elim

private theorem strong_iInter {ι : Type} [Nonempty ι] {K : ι → Set A}
    (cf : Continuous f) (ch : Continuous h)
    (dir : Directed (· ⊇ ·) K) (st : ∀ i, Strong f h (K i)) : Strong f h (⋂ i, K i) := by
  have cl := fun i ↦ (st i).c
  refine ⟨isClosed_iInter cl, ?_⟩
  intro U u hu
  obtain ⟨W, hw, hkw, aux⟩ := u.neighborhood cf ch
  obtain ⟨i, hi⟩ := small_member dir cl hw hkw
  obtain ⟨V, v, huv, hvu⟩ := aux (K i) (cl i) (iInter_subset _ i) hi
  exact fun _ hx ↦ hvu ⟨hx, (st i).all v (hu.mono huv) (mem_iInter.mp hx i)⟩

omit [TopologicalSpace X] [CompactSpace A] [T2Space X] in
private theorem Strong.neg (st : Strong f h S) : Strong f (-h) S := by
  refine ⟨st.c, ?_⟩
  rintro C u ⟨x, hx⟩ y hy
  by_contra hn
  have v : Cut f h S (S \ C) := by
    refine ⟨sdiff_subset, u.d, ?_, ?_⟩
    · simpa only [sdiff_sdiff_right_self, inter_eq_self_of_subset_right u.sub] using u.c
    · exact fun a b ha hb he hle ↦ ⟨hb, fun h ↦ ha.2 (u.down h ha.1 he.symm (neg_le_neg hle))⟩
  exact (st.all v ⟨y, hy, hn⟩ (u.sub hx)).2 hx

variable {B : Type} [TopologicalSpace B] [CompactSpace B] [T2Space B]
  {g : B → X} {k : B → ℝ} {s : Set A} {t : Set B}

private structure Mixed (f : A → X) (g : B → X) (h : A → ℝ) (k : B → ℝ)
    (s : Set A) (t : Set B) : Prop where
  ps : Strong f h s
  ct : IsClosed t
  pt : IsPreconnected t
  eq : f '' s = g '' t
  r : Hit f g s t {p | h p.1 ≤ k p.2}
  l : Hit f g s t {p | k p.2 ≤ h p.1}

private structure Least (f : A → X) (g : B → X) (h : A → ℝ) (k : B → ℝ)
    (s : Set A) (t : Set B) : Prop extends Mixed f g h k s t where
  ne : ∀ a ∈ s, ∀ b ∈ t, f a = g b → h a ≠ k b
  min : ∀ u ⊆ s, ∀ v ⊆ t, Mixed f g h k u v → s ⊆ u ∧ t ⊆ v

private theorem Mixed.inter {ι : Type} [Nonempty ι] {p : ι → Set A × Set B}
    (hf : Continuous f) (hg : Continuous g) (ch : Continuous h) (ck : Continuous k)
    (hp : ∀ i, Mixed f g h k (p i).1 (p i).2) (hd : Directed (· ≥ ·) p) :
    Mixed f g h k (⋂ i, (p i).1) (⋂ i, (p i).2) := by
  have ds : Directed (· ⊇ ·) (fun i ↦ (p i).1) := fun i j ↦ by
    obtain ⟨k, hi, hj⟩ := hd i j
    exact ⟨k, hi.1, hj.1⟩
  have dt : Directed (· ⊇ ·) (fun i ↦ (p i).2) := fun i j ↦ by
    obtain ⟨k, hi, hj⟩ := hd i j
    exact ⟨k, hi.2, hj.2⟩
  have cs := fun i ↦ (hp i).ps.c
  have ct := fun i ↦ (hp i).ct
  have hits (C : Set (A × B)) (hC : IsClosed C)
      (hh : ∀ i, Hit f g (p i).1 (p i).2 C) :
      Hit f g (⋂ i, (p i).1) (⋂ i, (p i).2) C := by
    have dd : Directed (· ⊇ ·) (fun i ↦ (p i).1 ×ˢ (p i).2) := fun i j ↦ by
      obtain ⟨k, hi, hj⟩ := hd i j
      exact ⟨k, prod_mono hi.1 hi.2, prod_mono hj.1 hj.2⟩
    obtain ⟨⟨a, b⟩, h, he, hmem⟩ := meet_iInter dd (fun i ↦ (cs i).prod (ct i))
      ((isClosed_eq (hf.comp continuous_fst) (hg.comp continuous_snd)).inter hC) (fun i ↦ by
        obtain ⟨a, ha, b, hb, he, hmem⟩ := hh i
        exact ⟨(a, b), ⟨ha, hb⟩, he, hmem⟩)
    exact ⟨a, mem_iInter.mpr fun i ↦ (mem_iInter.mp h i).1,
      b, mem_iInter.mpr fun i ↦ (mem_iInter.mp h i).2, he, hmem⟩
  refine ⟨strong_iInter hf ch ds (fun i ↦ (hp i).ps),
    isClosed_iInter ct, connected_iInter dt ct (fun i ↦ (hp i).pt), ?_,
    hits _ (isClosed_le (ch.comp continuous_fst) (ck.comp continuous_snd)) (fun i ↦ (hp i).r),
    hits _ (isClosed_le (ck.comp continuous_snd) (ch.comp continuous_fst)) (fun i ↦ (hp i).l)⟩
  rw [image_iInter_of_directed hf ds cs, image_iInter_of_directed hg dt ct]
  exact iInter_congr (fun i ↦ (hp i).eq)

private theorem mixed_min (hf : Continuous f) (hg : Continuous g)
    (ch : Continuous h) (ck : Continuous k) (m : Mixed f g h k s t)
    (ne : ∀ a ∈ s, ∀ b ∈ t, f a = g b → h a ≠ k b) :
    ∃ u ⊆ s, ∃ v ⊆ t, Least f g h k u v := by
  let S := {p : Set A × Set B | Mixed f g h k p.1 p.2}
  obtain ⟨⟨u, v⟩, huv, hq, hm⟩ := zorn_ge_nonempty₀ S (by
    intro c hcs hchain y hy
    have : Nonempty c := ⟨⟨y, hy⟩⟩
    have hd : Directed (· ≥ ·) (fun p : c ↦ p.val) := by
      intro i j
      obtain ⟨k, hk, hi, hj⟩ := hchain.directedOn i.val i.property j.val j.property
      exact ⟨⟨k, hk⟩, hi, hj⟩
    refine ⟨(_, _), Mixed.inter hf hg ch ck (fun i ↦ hcs i.property) hd, ?_⟩
    exact fun z hz ↦ ⟨iInter_subset _ (⟨z, hz⟩ : c), iInter_subset _ (⟨z, hz⟩ : c)⟩) (s, t) m
  exact ⟨u, huv.1, v, huv.2, hq, fun a ha b hb ↦ ne a (huv.1 ha) b (huv.2 hb),
    fun p hp q hq' hs ↦ hm (y := (p, q)) hs ⟨hp, hq'⟩⟩

omit [TopologicalSpace X] [CompactSpace A] [T2Space X] [CompactSpace B] [T2Space B] in
private theorem Least.neg (m : Least f g h k s t) : Least f g (-h) (-k) s t := by
  have flip {u : Set A} {v : Set B} (p : Mixed f g h k u v) : Mixed f g (-h) (-k) u v := by
    refine ⟨p.ps.neg, p.ct, p.pt, p.eq, ?_, ?_⟩
    · obtain ⟨a, ha, b, hb, he, hle⟩ := p.l
      exact ⟨a, ha, b, hb, he, neg_le_neg (show k b ≤ h a from hle)⟩
    · obtain ⟨a, ha, b, hb, he, hle⟩ := p.r
      exact ⟨a, ha, b, hb, he, neg_le_neg (show h a ≤ k b from hle)⟩
  refine ⟨flip m.toMixed, fun a ha b hb he e ↦ m.ne a ha b hb he (neg_injective e), ?_⟩
  intro u hu v hv p
  refine m.min u hu v hv ⟨by simpa using p.ps.neg, p.ct, p.pt, p.eq, ?_, ?_⟩
  · obtain ⟨a, ha, b, hb, he, hle⟩ := p.l
    exact ⟨a, ha, b, hb, he, neg_le_neg_iff.mp (show -k b ≤ -h a from hle)⟩
  · obtain ⟨a, ha, b, hb, he, hle⟩ := p.r
    exact ⟨a, ha, b, hb, he, neg_le_neg_iff.mp (show -h a ≤ -k b from hle)⟩

private theorem exists_low (cf : Continuous f) (ch : Continuous h) (cs : IsClosed S)
    {x : X} (hx : x ∈ f '' S) : ∃ a, Low f h S a ∧ f a = x := by
  obtain ⟨b, hb, rfl⟩ := hx
  have ht := (cs.inter (isClosed_singleton (x := f b) |>.preimage cf)).isCompact
  obtain ⟨a, ⟨ha, he⟩, hm⟩ := ht.exists_isMinOn ⟨b, hb, rfl⟩ ch.continuousOn
  exact ⟨a, ⟨ha, fun y hy h ↦ hm ⟨hy, h.trans he⟩⟩, he⟩

private theorem Least.lower (m : Least f g h k s t) (hi : HasNestedSubcontinua X)
    (cf : Continuous f) (cg : Continuous g) (ch : Continuous h) (ck : Continuous k) :
    ∀ b ∈ t, ∃ a ∈ s, f a = g b ∧ h a ≤ k b := by
  let R := proj g f s {p | h p.2 ≤ k p.1}
  let L := proj g f s {p | k p.1 ≤ h p.2}
  have cr : IsClosed R :=
    closed_proj cg cf m.ps.c (isClosed_le (ch.comp continuous_snd) (ck.comp continuous_fst))
  have cl : IsClosed L :=
    closed_proj cg cf m.ps.c (isClosed_le (ck.comp continuous_fst) (ch.comp continuous_snd))
  have cov : t ⊆ R ∪ L := by
    intro b hb
    obtain ⟨a, ha, he⟩ := m.eq.ge (mem_image_of_mem g hb)
    exact (le_total (h a) (k b)).imp (fun h ↦ ⟨a, ha, he.symm, h⟩)
      (fun h ↦ ⟨a, ha, he.symm, h⟩)
  obtain ⟨a₁, ha₁, b₁, hb₁, e₁, h₁⟩ := m.r
  obtain ⟨a₂, ha₂, b₂, hb₂, e₂, h₂⟩ := m.l
  obtain ⟨b, hb, ⟨a, ha, e, hl⟩, ⟨a', ha', e', hl'⟩⟩ :=
    isPreconnected_closed_iff.mp m.pt R L cr cl cov
      ⟨b₁, hb₁, a₁, ha₁, e₁.symm, h₁⟩ ⟨b₂, hb₂, a₂, ha₂, e₂.symm, h₂⟩
  obtain ⟨x, hx, ex⟩ := exists_low cf ch m.ps.c (mem_image_of_mem f ha)
  have xe := ex.trans e.symm
  have hxb := (hx.2 a ha ex.symm).trans (show h a ≤ k b from hl)
  have trap : ∀ v ⊆ t, IsClosed v → IsPreconnected v → b ∈ v →
      ¬ g '' t ⊆ g '' v → v ⊆ R := by
    intro v hv cv pv hbv hn
    let K := g '' v
    let W := s ∩ f ⁻¹' K
    let U := reach f h W x
    have ck' := cv.isCompact.image cg
    have pk := pv.image _ cg.continuousOn
    have hks : K ⊆ f '' s := (image_mono hv).trans m.eq.ge
    have hxk : f x ∈ K := ⟨b, hbv, xe.symm⟩
    have hxw : x ∈ W := ⟨hx.1, hxk⟩
    have hU : Strong f h U := m.ps.reach_low hi cf ch ck' pk hks hx hxk
    have huw : U ⊆ W := reach_sub (m.ps.c.inter (ck'.isClosed.preimage cf)) hxw
    have eq : f '' U = g '' v := Subset.antisymm
      (image_subset_iff.mpr (huw.trans inter_subset_right)) (m.ps.surj hi cf ch ck' pk hks hxw)
    intro y hy
    obtain ⟨z, hz, ez⟩ := eq.ge (mem_image_of_mem _ hy)
    refine ⟨z, (huw hz).1, ez.symm, ?_⟩
    change h z ≤ k y
    by_contra! hzy
    have mm := m.min U (huw.trans inter_subset_left) v hv
      ⟨hU, cv, pv, eq, ⟨x, self_mem _ _ _ _, b, hbv, xe, hxb⟩, ⟨z, hz, y, hy, ez, hzy.le⟩⟩
    exact hn (image_mono mm.2)
  obtain ⟨v, hv, cv, pv, hbv, hvr, hev⟩ :=
    exists_covering cg m.ct m.pt Subset.rfl cr hb ⟨a, ha, e, hl⟩ trap
  have eq := m.eq.trans (Subset.antisymm hev (image_mono hv))
  have hmt := (m.min s Subset.rfl v hv
    ⟨m.ps, cv, pv, eq, ⟨a, ha, b, hbv, e.symm, hl⟩, ⟨a', ha', b, hbv, e'.symm, hl'⟩⟩).2
  intro y hy
  obtain ⟨z, hz, ez, hzy⟩ := hvr (hmt hy)
  exact ⟨z, hz, ez.symm, hzy⟩

variable [T2Space A] [CompactSpace X]

private theorem Least.impossible (m : Least f g h k s t) (hi : HasNestedSubcontinua X)
    (cf : Continuous f) (cg : Continuous g) (ch : Continuous h) (ck : Continuous k) :
    False := by
  let R := s ∩ proj f g t {p | h p.1 ≤ k p.2}
  let L := proj f g t {p | k p.2 ≤ h p.1}
  have cr : IsClosed R := m.ps.c.inter
    (closed_proj cf cg m.ct (isClosed_le (ch.comp continuous_fst) (ck.comp continuous_snd)))
  have cl : IsClosed L :=
    closed_proj cf cg m.ct (isClosed_le (ck.comp continuous_snd) (ch.comp continuous_fst))
  have rs : R ⊆ s := inter_subset_left
  have down {x y} (hx : x ∈ R) (hy : y ∈ s) (he : f x = f y) (hl : h y ≤ h x) : y ∈ R := by
    obtain ⟨b, hb, eb, hxb⟩ := hx.2
    exact ⟨hy, b, hb, he.symm.trans eb, hl.trans hxb⟩
  have only {x} (hx : Low f h s x) : x ∉ L := by
    rintro ⟨y, hy, he, hle⟩
    obtain ⟨z, hz, ez, hzy⟩ := m.lower hi cf cg ch ck y hy
    exact m.ne x hx.1 y hy he (le_antisymm ((hx.2 z hz (ez.trans he.symm)).trans hzy) hle)
  have red {x} (hx : x ∈ s) (hn : x ∉ L) : x ∈ R := by
    obtain ⟨b, hb, he⟩ := m.eq.le (mem_image_of_mem _ hx)
    exact ⟨hx, b, hb, he.symm, (le_total (h x) (k b)).resolve_right
      (fun e ↦ hn ⟨b, hb, he.symm, e⟩)⟩
  obtain ⟨x₀, hx₀, _⟩ := m.r
  have hs : ¬ s ⊆ R := by
    intro hs
    obtain ⟨x, hx, hm⟩ := m.ps.c.isCompact.exists_isMaxOn ⟨x₀, hx₀⟩ ch.continuousOn
    obtain ⟨b, hb, he, hxb⟩ := (hs hx).2
    obtain ⟨y, hy, ey, hyb⟩ := m.neg.lower hi cf cg ch.neg ck.neg b hb
    have hy' : k b ≤ h y := neg_le_neg_iff.mp hyb
    exact m.ne x hx b hb he (le_antisymm hxb (hy'.trans (hm hy)))
  -- A smaller strong subset through a fiber minimum cannot have an upper match.
  have pure {a : A} (ha : Low f h s a) {U : Set A} (hu : U ⊆ s) (st : Strong f h U)
      (hau : a ∈ U) (hn : ¬ s ⊆ U) : U ⊆ Lᶜ := by
    rintro z hz ⟨b, hb, he, hzb⟩
    have hkt : f '' U ⊆ g '' t := (image_mono hu).trans m.eq.le
    obtain ⟨v, hv, cv, pv, hbv, e⟩ := lift_through hi cg m.ct m.pt hkt (st.c.isCompact.image cf)
      (st.image cf ch ⟨a, hau⟩) hb ⟨z, hz, he⟩
    obtain ⟨b', hb', eb'⟩ := e.ge (mem_image_of_mem _ hau)
    have hlt : h a ≤ k b' :=
      (le_total _ _).resolve_right fun h ↦ only ha ⟨b', hv hb', eb'.symm, h⟩
    exact hn (m.min U hu v hv ⟨st, cv, pv, e.symm, ⟨a, hau, b', hb', eb'.symm, hlt⟩,
      ⟨z, hz, b, hbv, he, hzb⟩⟩).1
  -- Every nonempty cut inside R must project onto the full common image.
  have full (C : Set A) (u : Cut f h R C) (hne : C.Nonempty) : f '' s ⊆ f '' C := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨a, ha, ea⟩ := exists_low cf ch m.ps.c (mem_image_of_mem _ (rs (u.sub hx)))
    have har := red ha.1 (only ha)
    have hac := u.down hx har ea.symm (ha.2 x (rs (u.sub hx)) ea.symm)
    let D := f '' s
    have cd : IsClosed D := cf.isClosedMap _ m.ps.c
    have pd : IsPreconnected D := m.ps.image cf ch ⟨x, rs (u.sub hx)⟩
    have trap : ∀ K ⊆ D, IsClosed K → IsPreconnected K → f a ∈ K →
        ¬ D ⊆ K → K ⊆ f '' C := by
      intro K hk ck pk hak hn
      let W := s ∩ f ⁻¹' K
      let U := reach f h W a
      have cs : IsClosed W := m.ps.c.inter (ck.preimage cf)
      have haw : a ∈ W := ⟨ha.1, hak⟩
      have hU : Strong f h U := m.ps.reach_low hi cf ch ck.isCompact pk hk ha hak
      have huw : U ⊆ W := reach_sub cs haw
      have hu : U ⊆ s := huw.trans inter_subset_left
      have hau : a ∈ U := self_mem _ _ _ _
      have pure' := pure ha hu hU hau (fun h ↦ hn
        (image_subset_iff.mpr (h.trans (huw.trans inter_subset_right))))
      have hur : U ⊆ R := fun _ hz ↦ red (hu hz) (pure' hz)
      have huc : U ⊆ C :=
        (hU.all (u.restrict hU.c hur) ⟨a, hau, hac⟩).trans inter_subset_right
      exact (m.ps.surj hi cf ch ck.isCompact pk hk haw).trans (image_mono huc)
    obtain ⟨U, _, _, _, _, hU, hcov⟩ := exists_covering continuous_id cd pd
      (show D ⊆ id '' D by simp) (cf.isClosedMap _ u.c) (mem_image_of_mem f ha.1)
      (mem_image_of_mem f hac) (by simpa using trap)
    exact hcov.trans (show id '' U ⊆ f '' C by simpa using hU)
  obtain ⟨a, ha, _⟩ := exists_low cf ch m.ps.c (mem_image_of_mem _ hx₀)
  have har := red ha.1 (only ha)
  have low_mem (C : Set A) (u : Cut f h R C) (hne : C.Nonempty) : a ∈ C := by
    obtain ⟨z, hz, he⟩ := full C u hne (mem_image_of_mem _ ha.1)
    exact u.down hz har he (ha.2 z (rs (u.sub hz)) he)
  let F := reach f h R a
  have hfr : F ⊆ R := reach_sub cr har
  have haf : a ∈ F := self_mem _ _ _ _
  have st : Strong f h F := by
    refine ⟨closed_reach, ?_⟩
    intro C u hne
    apply reach_internal cf ch cr har u
    obtain ⟨W, hw, hfw, aux⟩ := u.neighborhood cf ch
    obtain ⟨T, ht, hat, htw⟩ := reach_small cr har hw hfw
    obtain ⟨D, v, hcd, hdc⟩ := aux T ht.c (reach_le ht hat) htw
    exact hdc ⟨haf, low_mem _ (ht.trans v) (hne.mono hcd)⟩
  have hfl := pure ha (hfr.trans rs) st haf (fun h ↦ hs (h.trans hfr))
  obtain ⟨C, u, hac, hcl⟩ := reach_small cr har cl.isOpen_compl hfl
  have w : Cut f h s C := by
    refine ⟨u.sub.trans rs, u.c, ?_, fun x y hx hy he hl ↦
      u.down hx (down (u.sub hx) hy he hl) he hl⟩
    rw [show s \ C = (R \ C) ∪ (s ∩ L) by
      ext x
      constructor
      · intro hx
        by_cases h : x ∈ L
        · exact Or.inr ⟨hx.1, h⟩
        · exact Or.inl ⟨red hx.1 h, hx.2⟩
      · rintro (h | h)
        · exact ⟨rs h.1, h.2⟩
        · exact ⟨h.1, fun hc ↦ hcl hc h.2⟩]
    exact u.d.union (m.ps.c.inter cl)
  exact hs ((m.ps.all w ⟨a, hac⟩).trans u.sub)

/-- Constant sign on the fiber product when the first domain admits no nontrivial
downward cut and the second is preconnected. -/
theorem Strong.order (st : Strong f h s) (hi : HasNestedSubcontinua X)
    (cf : Continuous f) (cg : Continuous g) (ch : Continuous h) (ck : Continuous k)
    (ct : IsClosed t) (pt : IsPreconnected t) (eq : f '' s = g '' t)
    (hne : ∀ a ∈ s, ∀ b ∈ t, f a = g b → h a ≠ k b)
    {a : A} (ha : a ∈ s) {b : B} (hb : b ∈ t) (he : f a = g b) (hlt : h a < k b) :
    ∀ x ∈ s, ∀ y ∈ t, f x = g y → h x < k y := by
  intro x hx y hy hxy
  by_contra! hn
  obtain ⟨_, _, _, _, m⟩ := mixed_min cf cg ch ck
    ⟨st, ct, pt, eq, ⟨a, ha, b, hb, he, hlt.le⟩, ⟨x, hx, y, hy, hxy, hn⟩⟩ hne
  exact m.impossible hi cf cg ch ck

end Vertical

end TopologyByExample.OpenProblems.TierS.Op0088

end
end _Consolidated_013

-- Source: TbeOp0930/Lift.lean
section _Consolidated_014

/-!
# Approximate lifting through interval surjections

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology unitInterval
namespace TopologyByExample.OpenProblems.Bellamy

/- Given a finite sample of a real-valued path whose first and last values are
its minimum and maximum, split it at the largest drop. This gives three shorter
paths with the same extremal property, after reversing the middle one. A
nondecreasing sample can instead be cut at any intermediate height. The
definition below retains prescribed endpoint values so the lifts can be pasted. -/

variable {X : Type*} [TopologicalSpace X] {q : ℝ → ℝ} {s t ε : ℝ}

private def Lifts (X : Type*) [TopologicalSpace X] (q : ℝ → ℝ) (s t ε : ℝ) : Prop :=
  ∀ η > ε, ∀ f : X → ℝ, Continuous f →
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, f x ≤ q s → g x = s) ∧
      (∀ x, q t ≤ f x → g x = t) ∧ ∀ x, f x ∈ Icc (q s) (q t) → |q (g x) - f x| ≤ η

omit [TopologicalSpace X] in
private theorem lift_error {f g : X → ℝ} {η : ℝ} (hη : 0 ≤ η)
    (hs : ∀ x, f x ≤ q s → g x = s) (ht : ∀ x, q t ≤ f x → g x = t)
    (h : ∀ x, f x ∈ Icc (q s) (q t) → |q (g x) - f x| ≤ η)
    (x : X) {y : ℝ} (hy : y ∈ Icc (q s) (q t)) : |q (g x) - y| ≤ η + |f x - y| := by
  rcases le_total (f x) (q s) with hx | hx
  · rw [hs x hx, abs_le]
    constructor <;> linarith [hy.1, neg_le_abs (f x - y)]
  rcases le_total (q t) (f x) with hx' | hx'
  · rw [ht x hx', abs_le]
    constructor <;> linarith [hy.2, le_abs_self (f x - y)]
  exact (abs_sub_le _ (f x) _).trans (add_le_add_left (h x ⟨hx, hx'⟩) _)

private theorem reverse_lift (h : Lifts X (fun u ↦ -q u) s t ε) : Lifts X q t s ε := by
  intro η hη f hf
  obtain ⟨g, hg, hs, ht, he⟩ := h η hη _ hf.neg
  refine ⟨g, hg, fun x hx ↦ ht x (neg_le_neg hx), fun x hx ↦ hs x (neg_le_neg hx), ?_⟩
  intro x hx
  have h' := he x ⟨neg_le_neg hx.2, neg_le_neg hx.1⟩
  simpa only [Pi.neg_apply, neg_sub_neg, abs_sub_comm (f x)] using h'

private theorem join_lifts {r : ℝ} (hsr : q s < q r) (hrt : q r < q t)
    (h₁ : Lifts X q s r ε) (h₂ : Lifts X q r t ε) : Lifts X q s t ε := by
  intro η hη f hf
  obtain ⟨g, hg, gs, gr, ge⟩ := h₁ η hη f hf
  obtain ⟨k, hk, kr, kt, ke⟩ := h₂ η hη f hf
  refine ⟨fun x ↦ if f x ≤ q r then g x else k x, Continuous.if ?_ hg hk, ?_, ?_, ?_⟩
  · intro x hx
    have he : f x = q r := frontier_le_subset_eq hf continuous_const hx
    exact (gr x he.ge).trans (kr x he.le).symm
  · intro x hx
    dsimp only
    rw [ite_eq_left (hx.trans hsr.le), gs x hx]
  · intro x hx
    dsimp only
    rw [ite_eq_right (hrt.trans_le hx).not_ge, kt x hx]
  · intro x hx
    dsimp only
    split
    next h => exact ge x ⟨hx.1, h⟩
    next h => exact ke x ⟨le_of_not_ge h, hx.2⟩

variable [CompactSpace X] [T2Space X]

private theorem fold_lifts (hn : HasNestedSubcontinua X) (hε : 0 < ε) {r u : ℝ}
    (hs : q s ≤ q u) (hd : q u < q r) (ht : q r ≤ q t)
    (h₁ : Lifts X q s r ε) (h₂ : Lifts X q u r ε) (h₃ : Lifts X q u t ε) :
    Lifts X q s t ε := by
  classical
  intro η hη f hf
  obtain ⟨δ, hδ, hδ'⟩ := exists_between (lt_min (sub_pos.mpr hη)
    (half_pos (sub_pos.mpr hd)))
  obtain ⟨hd₁, hd₂⟩ := lt_min_iff.mp hδ'
  have hgap : q u + δ < q r - δ := by linarith
  obtain ⟨A, B, p, hA, hB, hdj, hp, herr, hlow, hhigh, ha, hb, hfa, hfb⟩ :=
    fold_regions hn hf hδ hgap
  have hη' : ε < η - δ := by linarith
  have hη₀ := (hε.trans hη').le
  obtain ⟨g, hg, gs, gr, ge⟩ := h₁ _ hη' p hp
  obtain ⟨k, hk, ku, kr, ke⟩ := h₂ _ hη' p hp
  obtain ⟨l, hl, lu, lt, le⟩ := h₃ _ hη' p hp
  have hcont : Continuous (fun x ↦ if x ∈ B then l x else k x) :=
    Continuous.if (fun x hx ↦ (lu x (hfb x hx)).trans (ku x (hfb x hx)).symm) hl hk
  refine ⟨fun x ↦ if x ∈ A then g x else if x ∈ B then l x else k x,
    Continuous.if ?_ hg hcont, ?_, ?_, ?_⟩
  · intro x hx
    rw [ite_eq_right (hdj.notMem_of_mem_left (hA.frontier_subset hx)),
      gr x (hfa x hx), kr x (hfa x hx)]
  · intro x hx
    obtain ⟨hm, he⟩ := hlow x (hx.trans hs)
    dsimp only
    rw [ite_eq_left hm, gs x (he.trans hx)]
  · intro x hx
    obtain ⟨hm, he⟩ := hhigh x (ht.trans hx)
    dsimp only
    rw [ite_eq_right (hdj.notMem_of_mem_right hm), ite_eq_left hm, lt x (hx.trans he)]
  · intro x hx
    have hbound : η - δ + |p x - f x| ≤ η := by linarith [herr x]
    dsimp only
    split
    next h => exact (lift_error hη₀ gs gr ge x ⟨hx.1, ha x h⟩).trans hbound
    next h =>
      split
      next h' => exact (lift_error hη₀ lu lt le x ⟨hb x h', hx.2⟩).trans hbound
      next h' =>
        have hl' := le_of_not_ge fun h'' ↦ h (hlow x h'').1
        have hr' := le_of_not_ge fun h'' ↦ h' (hhigh x h'').1
        exact (lift_error hη₀ ku kr ke x ⟨hl', hr'⟩).trans hbound

private theorem short_lift (hst : s ≤ t) (h : q s < q t)
    (hsmall : ∀ z ∈ Icc s t, ∀ w ∈ Icc (q s) (q t), |q z - w| ≤ ε) :
    Lifts X q s t ε := by
  intro η hη f hf
  obtain ⟨a, ha, hb, hc⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_le hf (continuous_const (y := q s)))
    (isClosed_le (continuous_const (y := q t)) hf)
    (disjoint_left.mpr fun x hx hy ↦ h.not_ge (le_trans hy hx))
  let g := fun x ↦ s + a x * (t - s)
  refine ⟨g, by unfold g; fun_prop, ?_, ?_, ?_⟩
  · intro x hx
    have he : a x = 0 := ha hx
    simp only [he, zero_mul, add_zero, g]
  · intro x hx
    have he : a x = 1 := hb hx
    simp only [he, one_mul, add_sub_cancel, g]
  · intro x hx
    refine (hsmall (g x) ?_ _ hx).trans hη.le
    dsimp only [g]
    constructor <;> nlinarith [(hc x).1, (hc x).2]

private theorem max_drop {i j : ℕ} {p : ℕ → ℝ}
    (h : ∃ k l, i ≤ k ∧ k < l ∧ l ≤ j ∧ p l < p k) :
    ∃ k l, i ≤ k ∧ k < l ∧ l ≤ j ∧ p l < p k ∧
      (∀ a, i ≤ a → a ≤ l → p a ≤ p k) ∧ (∀ a, k ≤ a → a ≤ j → p l ≤ p a) := by
  let S := ((Finset.Icc i j) ×ˢ (Finset.Icc i j)).filter (fun ab ↦ ab.1 ≤ ab.2)
  have hmem (a b) (ha : i ≤ a) (hab : a ≤ b) (hb : b ≤ j) : (a, b) ∈ S := by
    simp only [S, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
    omega
  obtain ⟨x, y, hx, hxy, hy, hlt⟩ := h
  obtain ⟨⟨k, l⟩, hkl, hm⟩ := S.exists_max_image (fun ab ↦ p ab.1 - p ab.2)
    ⟨(x, y), hmem x y hx hxy.le hy⟩
  have hp := hm (x, y) (hmem x y hx hxy.le hy)
  dsimp only at hp
  have hd : p l < p k := by linarith
  simp only [S, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc] at hkl
  have hkj : k < l := lt_of_le_of_ne hkl.2 (fun he ↦ hd.ne (congrArg p he.symm))
  refine ⟨k, l, by omega, hkj, by omega, hd, ?_, ?_⟩
  · intro a ha hal
    exact (sub_le_sub_iff_right _).mp (hm (a, l) (hmem a l ha hal (by omega)))
  · intro a hka ha
    exact (sub_le_sub_iff_left _).mp (hm (k, a) (hmem k a (by omega) hka ha))

private theorem grid_lift (hn : HasNestedSubcontinua X) (hε : 0 < ε)
    {a : ℕ → ℝ} (ha : Monotone a) (n : ℕ) (i j : ℕ) (hij : i < j) (hn' : j - i ≤ n)
    (q : ℝ → ℝ) (hq : q (a i) < q (a j))
    (hext : ∀ k, i ≤ k → k ≤ j → q (a k) ∈ Icc (q (a i)) (q (a j)))
    (hstep : ∀ k, i ≤ k → k < j → ∀ z ∈ Icc (a k) (a (k + 1)),
      |q z - q (a k)| ≤ ε / 2) : Lifts X q (a i) (a j) ε := by
  induction n generalizing i j q with
  | zero => omega
  | succ n ih =>
    by_cases hd : ∃ k l, i ≤ k ∧ k < l ∧ l ≤ j ∧ q (a l) < q (a k)
    · obtain ⟨k, l, hik, hkl, hlj, hlk, h₁, h₂⟩ := max_drop (p := q ∘ a) hd
      simp only [comp_apply] at hlk h₁ h₂
      have hil := (hext l (by omega) hlj).1
      have hkj := (hext k hik (by omega)).2
      have hik' : i < k := lt_of_le_of_ne hik fun he ↦ hlk.not_ge (he ▸ hil)
      have hlj' : l < j := lt_of_le_of_ne hlj fun he ↦ hlk.not_ge (he ▸ hkj)
      apply fold_lifts hn hε hil hlk hkj
      · exact ih _ _ hik' (by omega) _ (hil.trans_lt hlk)
          (fun m hm hm' ↦ ⟨(hext m hm (by omega)).1, h₁ m hm (by omega)⟩)
          (fun m hm _ ↦ hstep m hm (by omega))
      · apply reverse_lift
        refine ih _ _ hkl (by omega) _ (neg_lt_neg hlk) ?_ ?_
        · intro m hm hm'
          exact ⟨neg_le_neg (h₁ m (by omega) hm'), neg_le_neg (h₂ m hm (by omega))⟩
        · intro m hm hm' z hz
          simpa only [neg_sub_neg, abs_sub_comm (q (a m))] using
            hstep m (by omega) (by omega) z hz
      · exact ih _ _ hlj' (by omega) _ (hlk.trans_le hkj)
          (fun m hm hm' ↦ ⟨h₂ m (by omega) hm', (hext m (by omega) hm').2⟩)
          (fun m _ hm' ↦ hstep m (by omega) hm')
    have hmono (k l : ℕ) (hik : i ≤ k) (hkl : k ≤ l) (hlj : l ≤ j) : q (a k) ≤ q (a l) := by
      rcases hkl.eq_or_lt with rfl | h
      · exact le_rfl
      · exact le_of_not_gt fun hh ↦ hd ⟨k, l, hik, h, hlj, hh⟩
    by_cases hm : ∃ k, i ≤ k ∧ k ≤ j ∧ q (a i) < q (a k) ∧ q (a k) < q (a j)
    · obtain ⟨k, hik, hkj, h₁, h₂⟩ := hm
      have hik' : i < k := lt_of_le_of_ne hik fun he ↦ h₁.ne (by rw [he])
      have hkj' : k < j := lt_of_le_of_ne hkj fun he ↦ h₂.ne (by rw [he])
      exact join_lifts h₁ h₂
        (ih _ _ hik' (by omega) _ h₁
          (fun m h h' ↦ ⟨(hext m h (by omega)).1, hmono m k h h' hkj⟩)
          (fun m h _ ↦ hstep m h (by omega)))
        (ih _ _ hkj' (by omega) _ h₂
          (fun m h h' ↦ ⟨hmono k m hik h h', (hext m (by omega) h').2⟩)
          (fun m _ h' ↦ hstep m (by omega) h'))
    have hsmall : q (a j) - q (a i) ≤ ε / 2 := by
      by_contra! h
      have aux (k) (hk : i ≤ k) : k ≤ j → q (a k) = q (a i) := by
        induction k, hk using Nat.le_induction with
        | base => exact fun _ ↦ rfl
        | succ k hk ih' =>
          intro hkj
          have hprev := ih' (by omega)
          have hs := (abs_le.mp (hstep k hk hkj _ ⟨ha (Nat.le_succ k), le_rfl⟩)).2
          apply le_antisymm _ (hext _ (by omega) hkj).1
          exact le_of_not_gt fun hl ↦ hm ⟨k+1, by omega, hkj, hl, by linarith⟩
      exact hq.ne (aux j hij.le le_rfl).symm
    apply short_lift (ha hij.le) hq
    intro z hz w hw
    have aux (k) (hk : i ≤ k) : k ≤ j → z ≤ a k →
        ∃ m, i ≤ m ∧ m ≤ j ∧ |q z - q (a m)| ≤ ε / 2 := by
      induction k, hk using Nat.le_induction with
      | base =>
        intro _ h
        exact ⟨i, le_rfl, hij.le, hstep i le_rfl hij z ⟨hz.1, h.trans (ha (Nat.le_succ _))⟩⟩
      | succ k hk ih' =>
        intro hkj h
        rcases le_total z (a k) with hz' | hz'
        · exact ih' (by omega) hz'
        · exact ⟨k, hk, by omega, hstep k hk hkj z ⟨hz', h⟩⟩
    obtain ⟨k, hk, hk', hb⟩ := aux j hij.le le_rfl hz.2
    obtain ⟨hl, hu⟩ := hext k hk hk'
    rw [abs_le] at hb ⊢
    constructor <;> linarith [hw.1, hw.2]

/-- On a compact Hausdorff space with nested intersecting subcontinua, every
interval-valued continuous map lifts with arbitrary accuracy through any
continuous surjection onto the interval from a path-connected space. -/
theorem approximate_lift (hn : HasNestedSubcontinua X)
    {Y : Type*} [TopologicalSpace Y] [PathConnectedSpace Y]
    (b : C(Y, I)) (hb : Surjective b) (f : C(X, I)) {η : ℝ} (hη : 0 < η) :
    ∃ g : C(X, Y), ∀ x, dist (b (g x)) (f x) < η := by
  obtain ⟨s, hs⟩ := hb 0
  obtain ⟨t, ht⟩ := hb 1
  let γ := (PathConnectedSpace.joined s t).somePath
  let q : ℝ → ℝ := fun x ↦ b (γ.extend x)
  have hq : Continuous q := continuous_subtypeVal.comp (b.continuous.comp γ.continuous_extend)
  have hq₀ : q 0 = 0 := by simp only [mem_Icc, Std.le_refl, zero_le_one, and_self,
      Path.extend_apply, Icc.mk_zero, Path.source, hs, Icc.coe_zero, q]
  have hq₁ : q 1 = 1 := by simp only [mem_Icc, zero_le_one, Std.le_refl, and_self,
      Path.extend_apply, Icc.mk_one, Path.target, ht, Icc.coe_one, q]
  let ε := η / 2
  have hε : 0 < ε := half_pos hη
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuousOn_iff.mp
    (isCompact_Icc (a := (0 : ℝ)) (b := 1) |>.uniformContinuousOn_of_continuous hq.continuousOn)
    (ε / 2) (half_pos hε)
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  let a (k : ℕ) := (k : ℝ) / (N + 1 : ℝ)
  have ha : Monotone a :=
    fun _ _ h ↦ div_le_div_of_nonneg_right (Nat.cast_le.mpr h) (by positivity)
  have ha₀ : a 0 = 0 := by simp only [CharP.cast_eq_zero, zero_div, a]
  have ha₁ : a (N + 1) = 1 := by
    unfold a
    rw [Nat.cast_succ, div_self (by positivity)]
  have hi (k) (hk : k ≤ N + 1) : a k ∈ I := by
    exact ⟨ha₀.ge.trans (ha (Nat.zero_le _)), (ha hk).trans ha₁.le⟩
  have H : Lifts X q 0 1 ε := by
    rw [← ha₀, ← ha₁]
    apply grid_lift hn hε ha (N + 1) 0 (N + 1) (by omega) (by omega)
    · rw [ha₀, ha₁, hq₀, hq₁]
      exact zero_lt_one
    · intro k _ _
      rw [ha₀, ha₁, hq₀, hq₁]
      exact (b (γ.extend (a k))).property
    · intro k _ hk z hz
      have hz' := Icc_subset_Icc (hi k hk.le).1 (hi (k+1) hk).2 hz
      have hdis : dist z (a k) < δ := by
        rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hz.1)]
        have he : a (k + 1) = a k + 1 / (N + 1 : ℝ) := by
          unfold a
          rw [Nat.cast_succ, add_div]
        linarith [hz.2]
      exact (hu z hz' _ (hi k hk.le) hdis).le
  obtain ⟨r, hr, hr'⟩ := exists_between (show ε < η from half_lt_self hη)
  obtain ⟨g, hg, _, _, he⟩ :=
    H r hr (fun x ↦ (f x : ℝ)) (continuous_subtypeVal.comp f.continuous)
  refine ⟨⟨fun x ↦ γ.extend (g x), γ.continuous_extend.comp hg⟩, fun x ↦ ?_⟩
  exact (he x (by rw [hq₀, hq₁]; exact (f x).property)).trans_lt hr'

end TopologyByExample.OpenProblems.Bellamy

end
end
end _Consolidated_014

-- Source: TbeOp1205.lean
section _Consolidated_015

/-!
# A chainable continuum whose diagonal has no small connected neighbourhoods

We disprove `Opit2Ch18To37.BellamyChainableDiagonalBaseConnectedOpen`, the statement that for
every chainable metric continuum `X` the diagonal of `X × X` has a neighbourhood base of
connected open sets (`disproved`). The same example also refutes the variant in which the
connected neighbourhoods need not be open (`disproved_nhdsSet`), so the question fails under
either reading. The wording of the question is taken from the catalogue entry; the printed
conjecture in the source chapter was not consulted.

The witness is the double `sin (1/x)` continuum `X = doubleSine` of
`TopologyByExample.OpenProblems.Solutions.TbeOp1205.Continuum`, shown there to be chainable.
Let `U = {(a, b) | |height a - height b| < 1/2}`, an open neighbourhood of the diagonal.
Suppose `V ⊆ U` is a connected neighbourhood of the diagonal, open or not. For `n ≥ 1` let
`P_n` be the set of pairs in `V` whose first point lies on the left branch over
`x ∈ [-1/n, -1/(n+1)]` and whose second point lies on the right branch over
`x ∈ [1/(n+1), 1/n]`. At the endpoints of these intervals the two branches have heights `-1`
and `1`, while the partner point has height of the opposite sign, so such pairs are not in `U`;
hence `P_n` is also the intersection of `V` with an open box, and is clopen in `V`. It misses
the diagonal point at the origin, and it is nonempty for large `n`, because the pairs
`((-s_n, 0), (s_n, 0))` with `s_n = 1 / (n + 1/2)` converge to that point, which lies in the
interior of `V`. So `V` is not connected.

The example and argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. Illanes, *Small connected
neighborhoods containing the diagonal of a product*, Topology Appl. 230 (2017), 506–516,
refutes Bellamy's Conjecture 8 and characterizes which chainable continua have arbitrarily small
connected neighbourhoods of the diagonal (Corollary 3.2). The argument uses the double sine curve
described above. It has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1205

/-- Pairs of points of `doubleSine` whose heights differ by less than `1 / 2`. -/
def nearDiag : Set (doubleSine × doubleSine) := {q | |q.1.val.2 - q.2.val.2| < 1 / 2}

theorem isOpen_nearDiag : IsOpen nearDiag :=
  isOpen_lt (by fun_prop) continuous_const

theorem diag_subset_nearDiag :
    {p : doubleSine × doubleSine | p.1 = p.2} ⊆ nearDiag := by
  rintro ⟨a, b⟩ (rfl : a = b)
  simp only [nearDiag, one_div, mem_ofPred_eq, sub_self, abs_zero, inv_pos, Nat.ofNat_pos]

/-- Pairs whose first point lies over `[-1/n, -1/(n+1)]` and second over `[1/(n+1), 1/n]`. -/
def box (n : ℕ) : Set (doubleSine × doubleSine) :=
  {q | -q.1.val.1 ∈ Icc (1 / ((n : ℝ) + 1)) (1 / n) ∧ q.2.val.1 ∈ Icc (1 / ((n : ℝ) + 1)) (1 / n)}

/-- The interior version of `box`. -/
def openBox (n : ℕ) : Set (doubleSine × doubleSine) :=
  {q | -q.1.val.1 ∈ Ioo (1 / ((n : ℝ) + 1)) (1 / n) ∧ q.2.val.1 ∈ Ioo (1 / ((n : ℝ) + 1)) (1 / n)}

theorem isOpen_openBox (n : ℕ) : IsOpen (openBox n) :=
  (isOpen_Ioo.preimage (by fun_prop)).inter (isOpen_Ioo.preimage (by fun_prop))

theorem isClosed_box (n : ℕ) : IsClosed (box n) :=
  (isClosed_Icc.preimage (by fun_prop)).inter (isClosed_Icc.preimage (by fun_prop))

theorem openBox_subset_box (n : ℕ) : openBox n ⊆ box n :=
  fun _ h => ⟨Ioo_subset_Icc_self h.1, Ioo_subset_Icc_self h.2⟩

/-- Near the diagonal, the closed box agrees with the open box. -/
theorem nearDiag_inter_box_subset (n : ℕ) : nearDiag ∩ box n ⊆ openBox n := by
  rintro ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ ⟨hU, ⟨ha1, ha2⟩, ⟨hb1, hb2⟩⟩
  simp only [nearDiag, mem_ofPred_eq] at hU ha1 ha2 hb1 hb2
  have hn : 0 < 1 / ((n : ℝ) + 1) := by positivity
  have hya : a.2 = -u (-a.1) := ha.2.2.2 (by linarith)
  have hyb : b.2 = u b.1 := hb.2.2.1 (by linarith)
  rw [hya, hyb, abs_lt] at hU
  have hsum : u (-a.1) + u b.1 < 1 / 2 := by linarith
  have k1 : u (1 / ((n : ℝ) + 1)) = 1 := by
    have := u_one_div_nat (n + 1); push_cast at this; exact this
  have k2 : u (1 / (n : ℝ)) = 1 := u_one_div_nat n
  have ua := u_nonneg (-a.1)
  have ub := u_nonneg b.1
  refine ⟨⟨lt_of_le_of_ne ha1 ?_, lt_of_le_of_ne ha2 ?_⟩, lt_of_le_of_ne hb1 ?_,
    lt_of_le_of_ne hb2 ?_⟩ <;> intro heq
  · rw [← heq, k1] at hsum; linarith
  · rw [heq, k2] at hsum; linarith
  · rw [← heq, k1] at hsum; linarith
  · rw [heq, k2] at hsum; linarith

/-- No connected neighbourhood `V` of the diagonal (open or not) satisfies `V ⊆ nearDiag`. -/
theorem not_exists_connected_nhdsSet :
    ¬ ∃ V : Set (doubleSine × doubleSine), IsConnected V ∧
      V ∈ 𝓝ˢ {p : doubleSine × doubleSine | p.1 = p.2} ∧ V ⊆ nearDiag := by
  rintro ⟨V, hVc, hVn, hVU⟩
  set o : doubleSine := ⟨(0, 0), zero_mem_doubleSine⟩
  have hVo : V ∈ 𝓝 (o, o) := mem_nhdsSet_iff_forall.1 hVn _ rfl
  have hoV : (o, o) ∈ V := mem_of_mem_nhds hVo
  let s : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 1 + 1 / 2)
  have hs0 : ∀ n, 0 < s n := fun n => by positivity
  have hs1 : ∀ n, s n ≤ 1 := fun n => by
    rw [div_le_one (by positivity)]; linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]
  have hsu : ∀ n, u (s n) = 0 := fun n => by
    have := u_one_div_half (n + 1); push_cast at this; exact this
  have hmemL : ∀ n, (-s n, (0 : ℝ)) ∈ doubleSine := fun n =>
    ⟨⟨by linarith [hs1 n], by linarith [hs0 n]⟩, ⟨by norm_num, by norm_num⟩,
      fun h => absurd h (by simp only; linarith [hs0 n]), fun _ => by simp [hsu n]⟩
  have hmemR : ∀ n, (s n, (0 : ℝ)) ∈ doubleSine := fun n =>
    ⟨⟨by linarith [hs0 n], hs1 n⟩, ⟨by norm_num, by norm_num⟩, fun _ => by simp [hsu n],
      fun h => absurd h (by simp only; linarith [hs0 n])⟩
  have hs : Tendsto s atTop (𝓝 0) := by
    simp only [s, one_div]
    exact tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_right atTop (2⁻¹ : ℝ)
      (tendsto_atTop_add_const_right atTop (1 : ℝ) tendsto_natCast_atTop_atTop))
  have hT : Tendsto (fun n => ((⟨_, hmemL n⟩ : doubleSine), (⟨_, hmemR n⟩ : doubleSine)))
      atTop (𝓝 (o, o)) := by
    refine Tendsto.prodMk_nhds (tendsto_subtype_rng.2 ?_) (tendsto_subtype_rng.2 ?_)
    · simpa only [neg_zero] using hs.neg.prodMk_nhds tendsto_const_nhds
    · exact hs.prodMk_nhds tendsto_const_nhds
  obtain ⟨n, hn⟩ := (hT.eventually hVo).exists
  have hsn : s n ∈ Ioo (1 / (((n + 1 : ℕ) : ℝ) + 1)) (1 / ((n + 1 : ℕ) : ℝ)) := by
    push_cast
    constructor <;> apply one_div_lt_one_div_of_lt (by positivity) <;> linarith
  have hpre := hVc.2 (openBox (n + 1)) (box (n + 1))ᶜ (isOpen_openBox _)
    (isClosed_box _).isOpen_compl
    (fun q hq => by
      by_cases hb : q ∈ box (n + 1)
      · exact Or.inl (nearDiag_inter_box_subset _ ⟨hVU hq, hb⟩)
      · exact Or.inr hb)
    ⟨_, hn, by simpa using hsn, hsn⟩
    ⟨(o, o), hoV, fun h => by
      have h1 := h.2.1
      simp only [o] at h1
      have : (0 : ℝ) < 1 / (((n + 1 : ℕ) : ℝ) + 1) := by positivity
      linarith⟩
  obtain ⟨q, -, hq1, hq2⟩ := hpre
  exact hq2 (openBox_subset_box _ hq1)

/-- No open connected set `V` with `Δ ⊆ V ⊆ nearDiag` exists. -/
theorem not_exists_connected_nbhd :
    ¬ ∃ V : Set (doubleSine × doubleSine), IsOpen V ∧ IsConnected V ∧
      {p : doubleSine × doubleSine | p.1 = p.2} ⊆ V ∧ V ⊆ nearDiag := by
  rintro ⟨V, hVo, hVc, hΔ, hVU⟩
  exact not_exists_connected_nhdsSet ⟨V, hVc, hVo.mem_nhdsSet.2 hΔ, hVU⟩

/-- Bellamy's question has a negative answer as stated: the double `sin (1/x)` continuum is a
chainable metric continuum whose diagonal has no neighbourhood base of connected open sets. -/
theorem disproved : ¬ Opit2Ch18To37.BellamyChainableDiagonalBaseConnectedOpen := fun h =>
  not_exists_connected_nbhd
    (h doubleSine isChainableContinuum nearDiag isOpen_nearDiag diag_subset_nearDiag)

/-- The variant of Bellamy's question with connected neighbourhoods that need not be open also
has a negative answer: the same continuum is a counterexample. -/
theorem disproved_nhdsSet :
    ¬ ∀ (X : Type) [MetricSpace X], IsChainableContinuum X →
      ∀ U : Set (X × X), IsOpen U → {p : X × X | p.1 = p.2} ⊆ U →
        ∃ V : Set (X × X), IsConnected V ∧ V ∈ 𝓝ˢ {p : X × X | p.1 = p.2} ∧ V ⊆ U :=
  fun h => not_exists_connected_nhdsSet
    (h doubleSine isChainableContinuum nearDiag isOpen_nearDiag diag_subset_nearDiag)

end TopologyByExample.OpenProblems.Solutions.TbeOp1205

end
end _Consolidated_015

-- Source: TbeOp0932/Transfer.lean
section _Consolidated_016

/-!
# Transporting a strictly increasing diameter to the subcontinuum hyperspace

The Vietoris topology on all nonempty compact sets induces the topology used by the
catalogue's hyperspace. A compatible metric transfers along homeomorphisms on these spaces.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

/-- If a metric model of the pseudo-arc has diameter given by a continuous function that
strictly increases under inclusions of subcontinua, it answers Illanes's question negatively. -/
theorem disproved_of_model {Y : Type} [MetricSpace Y] (e : PseudoArcConstruction.Space ≃ₜ Y)
    (w : NonemptyCompacts PseudoArcConstruction.Space → ℝ) (hw : Continuous w)
    (hdiam : ∀ K : NonemptyCompacts Y,
      Metric.diam (K : Set Y) = w (K.map e.symm e.symm.continuous))
    (hstrict : ∀ A B : NonemptyCompacts PseudoArcConstruction.Space,
      IsConnected (A : Set PseudoArcConstruction.Space) →
      IsConnected (B : Set PseudoArcConstruction.Space) → A < B → w A < w B) :
    ¬ IllanesDiameterWhitneyMapImpliesArc := by
  intro hc
  have := e.compactSpace
  have := e.surjective.connectedSpace e.continuous
  have : Nontrivial Y := e.injective.nontrivial
  have hcont : IsMetricContinuum Y :=
    ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
  suffices hWhit : IsWhitneyMapOnSubcontinua (fun K : SubcontinuumHyperspace Y ↦
      Metric.diam K.val.val) by
    obtain ⟨g⟩ := hc Y hcont hWhit
    exact PseudoArcConstruction.not_locallyConnectedSpace
      ((Homeomorph.locallyConnectedSpace_iff (e.trans g)).mpr
        locallyConnectedSpace_of_orderTopology)
  refine ⟨?_, ?_, ?_⟩
  · change Continuous (fun K : SubcontinuumHyperspace Y ↦
      Metric.diam (IllanesContinuum.toNC K : Set Y))
    simp_rw [hdiam]
    exact hw.comp (e.symm.continuous.nonemptyCompacts_map.comp IllanesContinuum.continuous_toNC)
  · intro x K hK
    exact (congrArg Metric.diam hK).trans Metric.diam_singleton
  · intro A B hAB
    change Metric.diam (IllanesContinuum.toNC A : Set Y) <
      Metric.diam (IllanesContinuum.toNC B : Set Y)
    rw [hdiam, hdiam]
    apply hstrict
    · exact A.property.image _ e.symm.continuous.continuousOn
    · exact B.property.image _ e.symm.continuous.continuousOn
    · change e.symm '' A.val.val ⊂ e.symm '' B.val.val
      exact lt_of_le_not_ge (image_mono hAB.le) fun h ↦
        hAB.not_ge ((image_subset_image_iff e.symm.injective).mp h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0932

end
end _Consolidated_016

-- Source: TbeOp0058/Cover.lean
section _Consolidated_017

/-!
# From closed covers with connected cores to small retractions

Choose one subcontinuum inside each member of a finite closed cover, so that
intersecting members have intersecting subcontinua. A finite arc hull through a
point of each subcontinuum then admits a retraction controlled by stars of the
cover. No bound on the multiplicity of the cover is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X ι : Type*} [MetricSpace X]

/-- Closed cover of mesh at most `δ` with compact connected cores realizing every contact. -/
structure CoreCover (P D : ι → Set X) (δ : ℝ) : Prop where
  /-- The covering sets are closed. -/
  closed : ∀ i, IsClosed (P i)
  /-- Every point belongs to some covering set. -/
  cover : ∀ x, ∃ i, x ∈ P i
  /-- Strict mesh bound on each member. -/
  mesh : ∀ i, ∀ x ∈ P i, ∀ y ∈ P i, dist x y < δ
  /-- Each core is compact. -/
  compact : ∀ i, IsCompact (D i)
  /-- Each core is connected and nonempty. -/
  connected : ∀ i, IsConnected (D i)
  /-- Each core lies in the corresponding member. -/
  sub : ∀ i, D i ⊆ P i
  /-- For every contact between members, the two cores meet. -/
  meet : ∀ i j, (P i ∩ P j).Nonempty → (D i ∩ D j).Nonempty

/-- The target conclusion for one space and one scale. -/
def SmallRetraction (X : Type*) [MetricSpace X] (ε : ℝ) : Prop :=
  ∃ (T : Set X) (r : X → ↥T), IsCompact T ∧ IsFiniteTreeSpace ↥T ∧ Continuous r ∧
    (∀ t : ↥T, r t.val = t) ∧ ∀ t : ↥T, ∀ x₁ x₂ : X, r x₁ = t → r x₂ = t → dist x₁ x₂ < ε

namespace CoreCover

variable {P D : ι → Set X} {δ : ℝ} (c : CoreCover P D δ)

/-- A connected space covered by finitely many closed sets has a connected union of cores. -/
theorem connected_union [Finite ι] [ConnectedSpace X] (c : CoreCover P D δ) :
    IsConnected (⋃ i, D i) := by
  obtain ⟨x⟩ := ‹ConnectedSpace X›.toNonempty
  obtain ⟨i, _⟩ := c.cover x
  refine ⟨(c.connected i).nonempty.mono (subset_iUnion D i), ?_⟩
  rw [isPreconnected_closed_iff]
  intro U V hU hV hUV hu hv
  let A (W : Set X) := {j | (D j ∩ W).Nonempty}
  let F (W : Set X) := ⋃ j ∈ A W, P j
  have hF (W : Set X) : IsClosed (F W) :=
    (toFinite (A W)).isClosed_biUnion fun j _ ↦ c.closed j
  have hne (W : Set X) (h : ((⋃ j, D j) ∩ W).Nonempty) : (univ ∩ F W).Nonempty := by
    obtain ⟨y, hy, hw⟩ := h
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact ⟨y, mem_univ _, mem_biUnion ⟨y, hj, hw⟩ (c.sub j hj)⟩
  have hall : (univ : Set X) ⊆ F U ∪ F V := by
    intro y _
    obtain ⟨j, hj⟩ := c.cover y
    obtain ⟨z, hz⟩ := (c.connected j).nonempty
    rcases hUV (mem_iUnion.mpr ⟨j, hz⟩) with h | h
    · exact .inl (mem_biUnion (show j ∈ A U from ⟨z, hz, h⟩) hj)
    · exact .inr (mem_biUnion (show j ∈ A V from ⟨z, hz, h⟩) hj)
  obtain ⟨y, _, hyu, hyv⟩ := isPreconnected_closed_iff.mp isConnected_univ.isPreconnected
    _ _ (hF U) (hF V) hall (hne U hu) (hne V hv)
  obtain ⟨j, hju, hj⟩ := mem_iUnion₂.mp hyu
  obtain ⟨k, hkv, hk⟩ := mem_iUnion₂.mp hyv
  have hjk := IsConnected.union (c.meet j k ⟨y, hj, hk⟩) (c.connected j) (c.connected k)
  have hsub := union_subset (subset_iUnion D j) (subset_iUnion D k)
  obtain ⟨u, hu₁, hu₂⟩ := hju
  obtain ⟨v, hv₁, hv₂⟩ := hkv
  obtain ⟨z, hz, he⟩ := isPreconnected_closed_iff.mp hjk.isPreconnected U V hU hV
    (hsub.trans hUV) ⟨u, .inl hu₁, hu₂⟩ ⟨v, .inr hv₁, hv₂⟩
  exact ⟨z, hsub hz, he⟩

/-- The union of all cores indexed by neighbors of `i`, including `i`. -/
def star (P D : ι → Set X) (i : ι) : Set X :=
  ⋃ j ∈ {j | (P i ∩ P j).Nonempty}, D j

/-- Each star is a subcontinuum. -/
theorem star_continuum [Finite ι] (c : CoreCover P D δ) (i : ι) :
    IsCompact (star P D i) ∧ IsConnected (star P D i) := by
  have hm (j : ι) (h : (P i ∩ P j).Nonempty) : IsConnected (D i ∪ D j) :=
    IsConnected.union (c.meet i j h) (c.connected i) (c.connected j)
  obtain ⟨a, ha⟩ := (c.connected i).nonempty
  have hii : (P i ∩ P i).Nonempty := ⟨a, c.sub i ha, c.sub i ha⟩
  have hs : D i ⊆ star P D i := fun _ hx ↦ mem_iUnion₂.mpr ⟨i, hii, hx⟩
  refine ⟨(toFinite _).isCompact_biUnion (fun j _ ↦ c.compact j), ⟨a, hs ha⟩, ?_⟩
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx
  obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp hy
  refine ⟨(D i ∪ D j) ∪ (D i ∪ D k),
    union_subset (union_subset hs (fun _ h ↦ mem_biUnion hj h))
      (union_subset hs (fun _ h ↦ mem_biUnion hk h)), .inl (.inr hxj), .inr (.inr hyk), ?_⟩
  exact IsPreconnected.union a (.inl ha) (.inl ha)
    (hm j hj).isPreconnected (hm k hk).isPreconnected

/-- A point in a cover member is within twice the mesh bound of every point of its star. -/
theorem dist_star (c : CoreCover P D δ) {i : ι} {x y : X} (hx : x ∈ P i)
    (hy : y ∈ star P D i) : dist x y < 2 * δ := by
  obtain ⟨j, ⟨z, hi, hj⟩, hz⟩ := mem_iUnion₂.mp hy
  rw [two_mul]
  exact (dist_triangle x z y).trans_lt
    (add_lt_add (c.mesh i x hx z hi) (c.mesh j z hj y (c.sub j hz)))

/-- A finite cover with compatible cores produces a retraction with fibers of
pairwise distances less than four times the mesh bound. -/
theorem smallRetraction [Finite ι] (c : CoreCover P D δ) (hX : IsDendroid X) :
    SmallRetraction X (4 * δ) := by
  classical
  let : ConnectedSpace X := hX.1.1.2.2.1
  let : Nonempty ι := (c.cover (Classical.arbitrary X)).nonempty
  let : Fintype ι := Fintype.ofFinite ι
  choose b hb using fun i ↦ (c.connected i).nonempty
  obtain ⟨T, hsub, hT, ht, hext, hbt⟩ :=
    finite_hull hX (isCompact_iUnion c.compact) c.connected_union b
      (fun i ↦ mem_iUnion.mpr ⟨i, hb i⟩)
  have htc : IsConnected T := isConnected_iff_connectedSpace.mpr ht.1.2.2.1
  let K := star P D
  have hfk : ∀ i ∈ (Finset.univ : Finset ι), MapsTo id (T ∩ P i) (K i) := by
    intro i _ x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hsub hx.1)
    exact mem_iUnion₂.mpr ⟨j, ⟨x, hx.2, c.sub j hj⟩, hj⟩
  have hposs : ∀ x ∈ (univ : Set X), ∃ y ∈ T, ∀ i ∈ (Finset.univ : Finset ι),
      x ∈ P i → y ∈ K i := by
    intro x _
    obtain ⟨j, hj⟩ := c.cover x
    exact ⟨b j, hbt j, fun i _ hi ↦
      mem_iUnion₂.mpr ⟨j, ⟨x, hi, hj⟩, hb j⟩⟩
  obtain ⟨g, hg, hgt, hgf, hgk⟩ :=
    hext.constrained (hereditary hX) P K c.closed (fun i ↦ (c.star_continuum i).1)
      (fun i ↦ (c.star_continuum i).2) Finset.univ isClosed_univ (Subset.refl T)
      hT htc.isPreconnected hT.isClosed (subset_univ T) id continuous_id.continuousOn
      (mapsTo_id T) hfk hposs
  let r : X → T := fun x ↦ ⟨g x, hgt (mem_univ _)⟩
  have hd (x : X) : dist x (r x).val < 2 * δ := by
    obtain ⟨i, hi⟩ := c.cover x
    exact c.dist_star hi (hgk i (Finset.mem_univ i) ⟨mem_univ _, hi⟩)
  refine ⟨T, r, hT, ht, (continuousOn_univ.mp hg).subtype_mk _,
    fun t ↦ Subtype.ext (hgf t.property), ?_⟩
  intro t x y hx hy
  have h₁ := hd x
  have h₂ := hd y
  rw [hx] at h₁
  rw [hy, dist_comm] at h₂
  linarith [dist_triangle x t.val y]

end CoreCover

end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_017

-- Source: TbeOp2900/OpenDiameter.lean
section _Consolidated_018

/-!
# The open diameter criterion on a suspension

Moving both latitudes of a pair toward their respective poles increases their height
separation faster than it can decrease the horizontal distance.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

variable {J : Type} [Fintype J] [Nonempty J] {S : Set (J → ℝ)} {l C : ℝ}

omit [Fintype J] [Nonempty J] in
private theorem coordinate_bounds (hl : 0 ≤ l) (hl' : l ≤ 1) (hS : BoundedCoords S)
    (p : susp l S) (j : Bool × J) : p.val j ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨s, x, hx, h⟩ := p.property
  rw [h]
  have hr := radius_nonneg s
  have h₁ : radius s ≤ (s : ℝ) := min_le_left _ _
  have h₂ : radius s ≤ 1 - (s : ℝ) := min_le_right _ _
  have hb : |l * radius s * x j.2| ≤ radius s := calc
    _ = l * radius s * |x j.2| := by rw [abs_mul, abs_of_nonneg (mul_nonneg hl hr)]
    _ ≤ l * radius s := mul_le_of_le_one_right (mul_nonneg hl hr) (hS x hx j.2)
    _ ≤ 1 * radius s := mul_le_mul_of_nonneg_right hl' hr
    _ = _ := one_mul _
  rw [abs_le] at hb
  cases j with
  | mk b i => cases b <;> simp [liftPoint] at * <;> constructor <;> linarith

omit [Nonempty J] in
private theorem diam_susp_le (hl : 0 ≤ l) (hl' : l ≤ 1) (hS : BoundedCoords S) :
    diam (univ : Set (susp l S)) ≤ 1 := by
  apply diam_le_of_forall_dist_le zero_le_one
  intro p _ q _
  change dist p.val q.val ≤ 1
  apply (dist_pi_le_iff zero_le_one).mpr
  intro j
  rw [Real.dist_eq, abs_le]
  have hp := coordinate_bounds hl hl' hS p j
  have hq := coordinate_bounds hl hl' hS q j
  exact ⟨by linarith [hp.1, hq.2], by linarith [hq.1, hp.2]⟩

private def point (l : ℝ) (s : I) (x : S) : susp l S :=
  ⟨liftPoint l s x.val, s, x.val, x.property, rfl⟩

private theorem extend_ordered (hl : 0 ≤ l) (hl' : l < 1) (hS : BoundedCoords S)
    (s t : I) (x y : S) (hst : s ≤ t) (ε : ℝ) (hε : 0 < ε)
    (hd : dist (point l s x) (point l t y) < 1) :
    ∃ a b : susp l S, dist a (point l s x) < ε ∧ dist b (point l t y) < ε ∧
      dist (point l s x) (point l t y) < dist a b := by
  let δ := min (1 / 2 : ℝ) (ε / 4)
  have hδ : 0 < δ := lt_min (by norm_num) (by positivity)
  have hδ₁ : δ ≤ 1 / 2 := min_le_left _ _
  have hδε : δ ≤ ε / 4 := min_le_right _ _
  let u : I := ⟨(1 - δ) * s, by
    exact ⟨mul_nonneg (by linarith) s.property.1,
      (mul_le_of_le_one_left s.property.1 (by linarith)).trans s.property.2⟩⟩
  let v : I := ⟨t + δ * (1 - t), by
    refine ⟨add_nonneg t.property.1 (mul_nonneg hδ.le (sub_nonneg.mpr t.property.2)), ?_⟩
    nlinarith [mul_nonneg (show 0 ≤ 1 - δ by linarith) (sub_nonneg.mpr t.property.2)]⟩
  have hus : (u : ℝ) ≤ s := by
    exact mul_le_of_le_one_left s.property.1 (by linarith)
  have htv : (t : ℝ) ≤ v := le_add_of_nonneg_right (mul_nonneg hδ.le (sub_nonneg.mpr t.property.2))
  have hst' : (s : ℝ) ≤ t := hst
  have hΔs : (s : ℝ) - u ≤ δ := by
    dsimp only [u]
    nlinarith [mul_nonneg hδ.le (sub_nonneg.mpr s.property.2)]
  have hΔt : (v : ℝ) - t ≤ δ := by
    dsimp only [v]
    nlinarith [mul_nonneg hδ.le t.property.1]
  change dist (liftPoint l s x.val) (liftPoint l t y.val) < 1 at hd
  rw [dist_lift, abs_of_nonpos (sub_nonpos.mpr hst')] at hd
  have hg : 0 < (s : ℝ) - u + ((v : ℝ) - t) := by
    have hgap : 0 < (s : ℝ) + (1 - t) := by
      linarith [show 0 ≤ dist (horizontal l s x.val) (horizontal l t y.val) from dist_nonneg]
    dsimp only [u, v]
    nlinarith [mul_pos hδ hgap]
  have hs := horizontal_height hl hS s u x
  have ht := horizontal_height hl hS t v y
  rw [abs_of_nonneg (sub_nonneg.mpr hus)] at hs
  rw [abs_of_nonpos (sub_nonpos.mpr htv)] at ht
  refine ⟨point l u x, point l v y, ?_, ?_, ?_⟩
  · change dist (liftPoint l u x.val) (liftPoint l s x.val) < ε
    rw [dist_comm, dist_lift, abs_of_nonneg (sub_nonneg.mpr hus)]
    nlinarith [mul_nonneg (sub_nonneg.mpr hl'.le) (sub_nonneg.mpr hus)]
  · change dist (liftPoint l v y.val) (liftPoint l t y.val) < ε
    rw [dist_comm, dist_lift, abs_of_nonpos (sub_nonpos.mpr htv)]
    nlinarith [mul_nonneg (sub_nonneg.mpr hl'.le) (sub_nonneg.mpr htv)]
  · change dist (liftPoint l s x.val) (liftPoint l t y.val) <
      dist (liftPoint l u x.val) (liftPoint l v y.val)
    rw [dist_lift, dist_lift, abs_of_nonpos (sub_nonpos.mpr hst'),
      abs_of_nonpos (sub_nonpos.mpr (hus.trans (hst'.trans htv)))]
    nlinarith [dist_triangle4_right (horizontal l s x.val) (horizontal l t y.val)
      (horizontal l u x.val) (horizontal l v y.val), mul_pos (sub_pos.mpr hl') hg]

private theorem enlarge_pair (hl : 0 ≤ l) (hl' : l < 1) (hS : BoundedCoords S)
    (p q : susp l S) (ε : ℝ) (hε : 0 < ε)
    (hd : dist p q < diam (univ : Set (susp l S))) :
    ∃ a b : susp l S, dist a p < ε ∧ dist b q < ε ∧ dist p q < dist a b := by
  obtain ⟨s, x, hx, hpx⟩ := p.property
  obtain ⟨t, y, hy, hqy⟩ := q.property
  let x' : S := ⟨x, hx⟩
  let y' : S := ⟨y, hy⟩
  have hp : p = point l s x' := Subtype.ext hpx
  have hq : q = point l t y' := Subtype.ext hqy
  rw [hp, hq] at hd ⊢
  have h := hd.trans_le (diam_susp_le hl hl'.le hS)
  rcases le_total s t with hst | hts
  · exact extend_ordered hl hl' hS s t x' y' hst ε hε h
  · rw [dist_comm] at h
    obtain ⟨b, a, hb, ha, he⟩ := extend_ordered hl hl' hS t s y' x' hts ε hε h
    exact ⟨a, b, ha, hb, by simpa only [dist_comm] using he⟩

private theorem shrink_tuple {ι : Type} [Fintype ι] {T : Set (ι → ℝ)} (shr : Shrinks T C)
    (m : ℕ) (p : Fin (m + 1) → T) (ε : ℝ) (hε : 0 < ε) (hD : 0 < diam (range p)) :
    ∃ q : Fin (m + 1) → T, (∀ i, dist (q i) (p i) < ε) ∧ diam (range q) < diam (range p) := by
  have H := shr _ p _ hD (fun i j ↦ dist_le_diam_of_mem (finite_range p).isBounded
    (mem_range_self i) (mem_range_self j))
  have hnear : ∀ᶠ h in 𝓝[>] (0 : ℝ), C * h < ε := by
    apply eventually_nhdsWithin_of_eventually_nhds
    exact (isOpen_lt (continuous_const.mul continuous_id) continuous_const).mem_nhds
      (show C * (0 : ℝ) < ε by simpa using hε)
  have hpos : ∀ᶠ h in 𝓝[>] (0 : ℝ), 0 < h := self_mem_nhdsWithin
  obtain ⟨h, hh, hε', q, hq, hd⟩ := (hpos.and (hnear.and H)).exists
  refine ⟨q, fun i ↦ (hq i).trans_lt hε', ?_⟩
  refine (diam_le_of_forall_dist_le_of_nonempty (range_nonempty q) ?_).trans_lt
    (sub_lt_self _ (show 0 < h from hh))
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
  exact hd i j

/-- The diameter map on the locally connected compact suspension model is open whenever
its finite configurations satisfy the uniform shrinking estimate. -/
theorem open_diameter_susp [CompactSpace (susp l S)] [LocallyConnectedSpace (susp l S)]
    [ConnectedSpace (susp l S)] (hl : 0 < l) (hl' : l < 1) (hS : BoundedCoords S)
    (shr : Shrinks (susp l S) C) :
    IsOpenMap (rangeFactorization (fun F : VietorisHyperspace (susp l S) ↦ diam F.val)) :=
  isOpenMap_diam_of_perturbations _ (shrink_tuple shr) fun p q ε hε _ hd ↦
    enlarge_pair hl.le hl' hS p q ε hε hd

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_018
