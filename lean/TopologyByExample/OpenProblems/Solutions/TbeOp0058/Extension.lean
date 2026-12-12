/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import Mathlib.Topology.TietzeExtension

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
