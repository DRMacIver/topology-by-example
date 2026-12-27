/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DendroidTreeRetractions
public import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.MetricSpace.Closeds
import Mathlib.Tactic.Linarith

/-!
# Extension of maps to finite unions of arcs in dendroids

A map to two closed sets can be extended by splitting the domain along a level set
on which it takes values in their intersection. This gives extension to every
subcontinuum of a finite union of arcs in a hereditarily unicoherent space.
A second induction lets us impose finitely many closed constraints on the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
It was integrated into the library by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Metric unitInterval

namespace TopologyByExample.DendroidTrees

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

end TopologyByExample.DendroidTrees

end

/-!
# Finite arc hulls inside dendroids

The union of the arcs from one point to finitely many others is a finite tree.
We check this using local connectedness of a quotient and the characterization
of endpoints by interior points of embedded arcs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.DendroidTrees

variable {X : Type*} [MetricSpace X]

/-- The two formulations of hereditary unicoherence agree on a dendroid. -/
theorem hereditary (hX : Dendroids.Dendroid X) : HereditarilyUnicoherentSpace X := by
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
    {x : ↥(⋃ i, range (p i)) | Dendroids.IsArcEnd x}.Finite := by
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
theorem finite_hull (hX : Dendroids.Dendroid X) {D : Set X} (hD : IsCompact D)
    (hc : IsConnected D) {ι : Type*} [Finite ι] [Nonempty ι] (b : ι → X) (hb : ∀ i, b i ∈ D) :
    ∃ T ⊆ D, IsCompact T ∧ Dendroids.FiniteTree ↥T ∧ SubtreeExtension T ∧ ∀ i, b i ∈ T := by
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

end TopologyByExample.DendroidTrees

end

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

namespace TopologyByExample.DendroidTrees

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
theorem smallRetraction [Finite ι] (c : CoreCover P D δ) (hX : Dendroids.Dendroid X) :
    Dendroids.SmallRetraction X (4 * δ) := by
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

end TopologyByExample.DendroidTrees

end
