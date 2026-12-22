/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Connected
public import TopologyByExample.Operators.ColimitPower
public import TopologyByExample.Operators.CompactChain
public import TopologyByExample.Spaces.FuzzySlalom
public import TopologyByExample.Spaces.GatedAmbient
public import TopologyByExample.Spaces.GatedBeta
public import TopologyByExample.Spaces.GatedRealise
public import TopologyByExample.Spaces.GatedSuccessor
import TopologyByExample.Theorems.LeafBundle021
import TopologyByExample.Theorems.LeafBundle028
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.WellOrderUpperSets

/-!
# Gated slalom continuum, its colimit power, and its countable chain

Starting the gated transfinite iteration of `GatedRealise` from the compact, connected,
locally connected, `σ`-linked, non-separable space `FuzzySlalom.Space` instead of the
initial Hilbert cube block produces a compact Hausdorff space `GatedSlalom.Space` which is:
* connected and locally connected;
* sequentially discrete and containing `βℕ` in every infinite closed set;
* `σ`-linked (in particular satisfying the countable chain condition in all finite powers);
* non-separable (surjecting continuously onto `FuzzySlalom.Space`);
* of cardinality `2^𝔠`.

Applying `ColimitPower` and `CompactChain` to `GatedSlalom.Space` then produces meagre
`σ`-compact and locally compact `σ`-compact non-compact counterparts with the same
ccc / non-separable / connected / locally connected / sequentially discrete / cardinality `2^𝔠`
profile.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal Function
open scoped unitInterval

namespace TopologyByExample.GatedSlalom

open Gated Gated.Iteration

/-- The base space for stage `0`: the fuzzy slalom compactum. -/
abbrev Base : Type := FuzzySlalom.Space

/-- Ambient product: `Base` at stage `0`, followed by one `Block = ℝ → I` per countable ordinal. -/
abbrev SA : Type := Base × (OmegaOne → Block)

/-- A rule prescribing the new `Block` coordinates at each countable ordinal stage. -/
abbrev SRule : Type := OmegaOne → SA → Block

/-- `Base` is connected (being arc connected). -/
private theorem connectedSpace_base : ConnectedSpace Base := by
  have hpc : PathConnectedSpace Base := by
    refine ⟨inferInstance, fun x y ↦ ?_⟩
    by_cases h : x = y
    · subst h; exact Joined.refl _
    · obtain ⟨γ, _⟩ := FuzzySlalom.arcConnected.exists_injective_path x y h
      exact ⟨γ⟩
  exact hpc.connectedSpace

/-- `Base` is locally connected (being locally arc connected). -/
private theorem locallyConnectedSpace_base : LocallyConnectedSpace Base := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
  obtain ⟨V, hVo, hxV, hVW, hVarc⟩ := FuzzySlalom.locallyArcConnected.exists_open x W hWo hxW
  refine ⟨V, hVW.trans hWU, hVo, hxV, ⟨x, hxV⟩, ?_⟩
  have hpc : PathConnectedSpace V := by
    refine ⟨⟨⟨x, hxV⟩⟩, fun y z ↦ ?_⟩
    by_cases h : y = z
    · subst h; exact Joined.refl _
    · obtain ⟨γ, _⟩ := hVarc.exists_injective_path y z h
      exact ⟨γ⟩
  have hconn : IsPreconnected (Set.univ : Set V) := hpc.connectedSpace.isPreconnected_univ
  simpa only [image_univ, Subtype.range_coe_subtype,
      ofPred_mem_eq] using hconn.image Subtype.val continuous_subtypeVal.continuousOn

/-- All coordinates of `SA` can be indexed by `ℝ`. -/
private theorem exists_sep_SA :
    ∃ sep : ℝ → C(SA, I), Function.Injective (fun x ↦ fun i ↦ sep i x) := by
  have hidx : #((ℕ × ℕ) ⊕ SlalomChain.Index) ≤ 𝔠 := by
    have hi : #SlalomChain.Index ≤ 𝔠 := by
      simpa only [← power_def, mk_nat, aleph0_power_aleph0] using SlalomChain.index_le
    rw [mk_sum, lift_id, lift_id, mk_denumerable (α := ℕ × ℕ)]
    exact (add_le_add aleph0_le_continuum hi).trans continuum_add_self.le
  have htot : #(((ℕ × ℕ) ⊕ SlalomChain.Index) ⊕ (OmegaOne × ℝ)) ≤ #ℝ := by
    have hω : #OmegaOne ≤ 𝔠 :=
      OrdinalCardinalities.omegaOne.trans_le aleph_one_le_continuum
    simp only [mk_sum, mk_prod, lift_id, mk_real]
    exact (add_le_add hidx ((mul_le_mul' hω le_rfl).trans_eq continuum_mul_self)).trans_eq
      continuum_add_self
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp htot
  let f : (((ℕ × ℕ) ⊕ SlalomChain.Index) ⊕ (OmegaOne × ℝ)) → C(SA, I)
    | .inl p => ⟨fun x ↦ x.1.val p, (continuous_apply p).comp (continuous_subtypeVal.comp
        continuous_fst)⟩
    | .inr (a, i) => ⟨fun x ↦ x.2 a i, (continuous_apply i).comp
        ((continuous_apply a).comp continuous_snd)⟩
  refine ⟨fun i ↦ f (Function.invFun e i), ?_⟩
  intro x y he
  have eq (j) : f j x = f j y := by
    simpa only [Function.leftInverse_invFun e.injective j] using congrFun he (e j)
  refine Prod.ext (Subtype.ext (funext fun p ↦ eq (.inl p)))
    (funext fun a ↦ funext fun i ↦ eq (.inr (a, i)))

private theorem mk_SA_le : #SA ≤ 2 ^ 𝔠 := by
  obtain ⟨_, hi⟩ := exists_sep_SA
  exact (mk_le_of_injective hi).trans_eq mk_block

section Iteration

variable {P Q R : Set OmegaOne} (f : SRule)

/-- Forget the blocks outside a given index set `P`. -/
def scut (P : Set OmegaOne) (x : SA) : SA := by
  classical
  exact (x.1, fun i ↦ if i ∈ P then x.2 i else 0)

theorem continuous_scut (P : Set OmegaOne) : Continuous (scut P) := by
  classical
  refine continuous_fst.prodMk (continuous_pi fun i ↦ ?_)
  by_cases hi : i ∈ P
  · simpa [hi, Function.comp_def] using
      (continuous_apply i (A := fun _ : OmegaOne ↦ Block)).comp (continuous_snd (X := Base))
  · simp only [hi, ↓reduceIte, continuous_const]

theorem scut_scut (h : Q ⊆ P) (x : SA) : scut Q (scut P x) = scut Q x := by
  refine Prod.ext rfl (funext fun i ↦ ?_)
  by_cases hi : i ∈ Q
  · simp only [scut, hi, ↓reduceIte, h hi]
  · simp only [scut, hi, ↓reduceIte]

/-- The compact prefix determined by `f` on `P`. -/
def SK (f : SRule) (P : Set OmegaOne) : Set SA :=
  closure (range fun x ↦ scut P (x.1, fun i ↦ f i x))

instance instCompactSpaceSK (P) : CompactSpace (SK f P) :=
  isCompact_iff_compactSpace.mp isClosed_closure.isCompact

/-- Parametrisation of the prefix `SK f P`. -/
def sparam (P) (x : SA) : SK f P :=
  ⟨scut P (x.1, fun i ↦ f i x), subset_closure (mem_range_self x)⟩

theorem scut_image (h : Q ⊆ P) : scut Q '' SK f P = SK f Q := by
  apply Subset.antisymm
  · exact (image_closure_subset_closure_image (continuous_scut Q)).trans
      (closure_mono (by
        rw [← range_comp]
        simp only [Function.comp_def, scut_scut h]
        exact Subset.rfl))
  · refine closure_minimal ?_ ((continuous_scut Q).isClosedMap _ isClosed_closure)
    rintro _ ⟨x, rfl⟩
    exact ⟨_, (sparam f P x).property, scut_scut h _⟩

theorem sfixed (p : SK f P) : scut P p.val = p.val := by
  refine closure_minimal ?_ (isClosed_eq (continuous_scut P) continuous_id) p.property
  rintro _ ⟨x, rfl⟩
  exact scut_scut Subset.rfl _

/-- Restriction to an earlier stage. -/
def srestrict (h : Q ⊆ P) : C(SK f P, SK f Q) :=
  ⟨fun p ↦ ⟨scut Q p.val, scut_image f h ▸ (mem_image_of_mem (scut Q) p.property)⟩,
    ((continuous_scut Q).comp continuous_subtypeVal).subtype_mk _⟩

theorem sonto (h : Q ⊆ P) : Function.Surjective (srestrict f h) := by
  intro q
  obtain ⟨p, hp, he⟩ := (show q.val ∈ scut Q '' SK f P by rw [scut_image f h]; exact q.property)
  exact ⟨⟨p, hp⟩, Subtype.ext he⟩

theorem srestrict_comp (h : Q ⊆ P) (g : R ⊆ Q) (p : SK f P) :
    srestrict f g (srestrict f h p) = srestrict f (g.trans h) p :=
  Subtype.ext (scut_scut g _)

theorem srestrict_sparam (h : Q ⊆ P) (x : SA) :
    srestrict f h (sparam f P x) = sparam f Q x :=
  Subtype.ext (scut_scut h _)

/-- Inductive invariants for each prefix stage. -/
structure SGood (f : SRule) (P : Set OmegaOne) : Prop where
  /-- Connectedness. -/
  conn : ConnectedSpace (SK f P)
  /-- Local connectedness. -/
  loc : LocallyConnectedSpace (SK f P)
  /-- Every completed earlier stage has connected fibers. -/
  mono : ∀ i, ∀ h : Iic i ⊆ P, HasConnectedFibers (srestrict f h)
  /-- Open sets are reached on an open set of parameters. -/
  dense : Rich (sparam f P)

section Limit

variable [Nonempty P] (lo : IsLowerSet P)
include lo

private theorem sseparate (p q : SK f P)
    (e : ∀ i : P, srestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) p =
      srestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) q) : p = q := by
  apply Subtype.ext
  refine Prod.ext (congrArg (fun p : SK f (Iic (Classical.arbitrary P).val) ↦ p.val.1)
    (e (Classical.arbitrary P))) ?_
  funext i
  by_cases hi : i ∈ P
  · have he := congrArg (fun p : SK f (Iic i) ↦ p.val.2 i) (e ⟨i, hi⟩)
    simpa only [srestrict, scut, mem_Iic, ContinuousMap.coe_mk, Std.le_refl, ↓reduceIte] using he
  · rw [← sfixed f p, ← sfixed f q]
    simp only [scut, hi, ↓reduceIte]

private theorem sdistinguish {U V : Set (SK f P)} (hu : IsCompact U) (hv : IsCompact V)
    (hd : Disjoint U V) :
    ∃ i : P, ∀ x ∈ U, ∀ y ∈ V, srestrict f
      (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) x ≠
      srestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) y := by
  let r (i : P) := srestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property)
  let W (i : P) := {p : SK f P × SK f P | r i p.1 ≠ r i p.2}
  have hw (i) : IsOpen (W i) := isOpen_ne_fun ((r i).continuous.comp continuous_fst)
    ((r i).continuous.comp continuous_snd)
  have cov : U ×ˢ V ⊆ ⋃ i, W i := by
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    by_contra hn
    have he : x = y := sseparate f lo x y fun i ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨i, h⟩)
    exact disjoint_left.mp hd hx (he.symm ▸ hy)
  have hm : Monotone W := by
    intro i j hij p hp e
    exact hp ((srestrict_comp f _ (Iic_subset_Iic.mpr (show i.val ≤ j.val from hij)) p.1).symm.trans
      ((congrArg (srestrict f (Iic_subset_Iic.mpr (show i.val ≤ j.val from hij))) e).trans
        (srestrict_comp f _ _ p.2)))
  obtain ⟨i, hi⟩ := (hu.prod hv).elim_directed_cover W hw cov hm.directed_le
  exact ⟨i, fun x hx y hy ↦ hi (show (x, y) ∈ U ×ˢ V from ⟨hx, hy⟩)⟩

private theorem sconnected_image {F : Set (SK f P)} (hc : IsClosed F)
    (H : ∀ i : P, IsPreconnected
      (srestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property) '' F)) :
    IsPreconnected F := by
  apply isPreconnected_closed_iff.mpr
  intro U V hu hv h hn hm
  by_contra he
  have hd : Disjoint (F ∩ U) (F ∩ V) :=
    disjoint_left.mpr fun x hx hy ↦ he ⟨x, hx.1, hx.2, hy.2⟩
  obtain ⟨i, hi⟩ := sdistinguish f lo (hc.inter hu).isCompact (hc.inter hv).isCompact hd
  let r := srestrict f (show Iic i.val ⊆ P from fun _ h ↦ lo h i.property)
  have cov : r '' F ⊆ r '' (F ∩ U) ∪ r '' (F ∩ V) := by
    rw [← image_union, ← inter_union_distrib_left, inter_eq_self_of_subset_left h]
  obtain ⟨_, _, ⟨x, hx, rfl⟩, y, hy, e⟩ := isPreconnected_closed_iff.mp (H i)
    _ _ (r.continuous.isClosedMap _ (hc.inter hu)) (r.continuous.isClosedMap _ (hc.inter hv))
    cov ((hn.image r).mono (subset_inter (image_mono inter_subset_left) Subset.rfl))
    ((hm.image r).mono (subset_inter (image_mono inter_subset_left) Subset.rfl))
  exact hi x hx y hy e.symm

theorem slimitGood (H : ∀ i ∈ P, SGood f (Iic i)) : SGood f P := by
  let h (i : P) : Iic i.val ⊆ P := fun _ h ↦ lo h i.property
  let r (i : P) := srestrict f (h i)
  have mono (i : P) : HasConnectedFibers (r i) := by
    intro x
    apply sconnected_image f lo (isClosed_singleton.preimage (r i).continuous)
    intro j
    rcases le_total i j with e | e
    · let u := Iic_subset_Iic.mpr (show i.val ≤ j.val from e)
      have he : r j '' (r i ⁻¹' {x}) = srestrict f u ⁻¹' {x} := by
        ext z
        constructor
        · rintro ⟨p, hp, rfl⟩; exact (srestrict_comp f (h j) u p).trans hp
        · intro hz
          obtain ⟨p, rfl⟩ := sonto f (h j) z
          exact ⟨p, (srestrict_comp f (h j) u p).symm.trans hz, rfl⟩
      rw [he]
      exact (H j j.property).mono i u _
    · let u := Iic_subset_Iic.mpr (show j.val ≤ i.val from e)
      apply Set.Subsingleton.isPreconnected
      rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩
      exact (srestrict_comp f (h i) u p).symm.trans
        ((congrArg (srestrict f u) ((show r i p = x from hp).trans
          (show r i q = x from hq).symm)).trans (srestrict_comp f (h i) u q))
  have basis (x : SK f P) (U : Set (SK f P)) (hu : U ∈ 𝓝 x) :
      ∃ (i : P) (V : Set (SK f (Iic i.val))), IsOpen V ∧ r i x ∈ V ∧ r i ⁻¹' V ⊆ U := by
    obtain ⟨i, hi⟩ := sdistinguish f lo (isCompact_singleton (x := x))
      (isOpen_interior (s := U)).isClosed_compl.isCompact
      (disjoint_singleton_left.mpr (not_not.mpr (mem_interior_iff_mem_nhds.mpr hu)))
    exact ⟨i, _, ((r i).continuous.isClosedMap _ isOpen_interior.isClosed_compl).isOpen_compl,
      fun ⟨y, hy, he⟩ ↦ hi x rfl y hy he.symm, fun y hy ↦ interior_subset
        (by_contra fun hn ↦ hy (mem_image_of_mem _ hn))⟩
  refine ⟨?_, ?_, fun i hi ↦ mono ⟨i, hi (mem_Iic.mpr le_rfl)⟩, ?_⟩
  · have : Nonempty (SK f P) := ⟨sparam f P (Classical.arbitrary Base, 0)⟩
    have : PreconnectedSpace (SK f P) := by
      constructor
      apply sconnected_image f lo isClosed_univ
      intro i
      have := (H i i.property).conn
      rw [image_univ, range_eq_univ.mpr (sonto f _)]
      exact isPreconnected_univ
    exact { toPreconnectedSpace := inferInstance, toNonempty := inferInstance }
  · apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
    intro x U hu
    obtain ⟨i, V, hv, hx, hvu⟩ := basis x U hu
    obtain ⟨W, hwv, hw, hxw, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (H i i.property).loc _ V (hv.mem_nhds hx)
    exact ⟨_, (preimage_mono hwv).trans hvu, hw.preimage (r i).continuous, hxw, ⟨⟨x, hxw⟩,
      isPreconnected_preimage_of_connectedFibers (r i).continuous.isClosedMap (mono i)
        hc.isPreconnected (by rw [range_eq_univ.mpr (sonto f (h i))]; exact subset_univ _)⟩⟩
  · rintro U hu ⟨x, hx⟩
    obtain ⟨i, V, hv, hx, hvu⟩ := basis x U (hu.mem_nhds hx)
    apply ((H i i.property).dense V hv ⟨_, hx⟩).mono
    exact interior_mono fun p hp ↦ hvu (show r i (sparam f P p) ∈ V by
      unfold r; rw [srestrict_sparam]; exact hp)

end Limit

private theorem sappend_rich {X : Type} [TopologicalSpace X] (g : SA → X)
    (hg : Rich g) (i : OmegaOne) (ind : ∀ x, g (scut (Iio i) x) = g x) :
    Rich (fun p : SA ↦ (g p, p.2 i)) := by
  classical
  rintro U ho ⟨⟨x, t⟩, h⟩
  obtain ⟨V, hv, W, hw, sub⟩ := mem_prod_iff.mp (show U ∈ 𝓝 x ×ˢ 𝓝 t by
    rw [← nhds_prod_eq]; exact ho.mem_nhds h)
  obtain ⟨p, hp⟩ := hg _ isOpen_interior ⟨x, mem_interior_iff_mem_nhds.mpr hv⟩
  let q : SA := (p.1, Function.update p.2 i t)
  let replace (z : SA) : SA := (z.1, Function.update z.2 i (p.2 i))
  have hc : Continuous replace := by
    refine continuous_fst.prodMk (continuous_pi fun j ↦ ?_)
    by_cases e : j = i
    · subst j; simp only [update_self, continuous_const]
    · simpa [Function.update_of_ne e, Function.comp_def] using
        (continuous_apply j (A := fun _ : OmegaOne ↦ Block)).comp (continuous_snd (X := Base))
  have eq : replace q = p := by simp only [update_idem, update_eq_self, Prod.mk.eta, replace, q]
  have he (z : SA) : g (replace z) = g z := by
    rw [← ind (replace z), ← ind z]
    congr 1
    refine Prod.ext rfl (funext fun j ↦ ?_)
    by_cases e : j = i
    · subst j; simp only [scut, mem_Iio, lt_self_iff_false, ↓reduceIte]
    · simp only [scut, mem_Iio, ne_eq, e, not_false_eq_true, update_of_ne, replace]
  have ht : q.2 i = t := by simp only [update_self, q]
  refine ⟨q, mem_interior_iff_mem_nhds.mpr ?_⟩
  have hm := (hc.tendsto q) (isOpen_interior.mem_nhds (eq.symm ▸ hp :
    replace q ∈ interior (g ⁻¹' interior V)))
  have hn := ((continuous_apply i (A := fun _ : OmegaOne ↦ Block)).comp
    (continuous_snd (X := Base))).tendsto q
  filter_upwards [hm, hn (show W ∈ 𝓝 (q.2 i) by rw [ht]; exact hw)] with z hz hz'
  exact sub ⟨interior_subset (show g z ∈ interior V by
    rw [← he]; exact (interior_subset hz : replace z ∈ g ⁻¹' interior V)), hz'⟩

private theorem srealise {X : Type} [TopologicalSpace X] [CompactSpace X]
    {e : X → SA} (hc : Continuous e) (hi : Function.Injective e)
    {u : SA → X} (hu : Rich u) (he : ∀ x, e (u x) = (sparam f P x).val) :
    ∃ H : X ≃ₜ SK f P, (∀ p, (H p).val = e p) ∧ Rich (sparam f P) := by
  have eq : range e = SK f P := by
    refine Subset.antisymm ?_ (closure_minimal (by rintro _ ⟨x, rfl⟩; exact ⟨_, he x⟩)
      (isCompact_range hc).isClosed)
    rintro _ ⟨p, rfl⟩
    have h := image_closure_subset_closure_image hc (mem_image_of_mem e (hu.dense p))
    refine closure_mono ?_ h
    rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    exact ⟨x, (he x).symm⟩
  let H := (hc.isClosedEmbedding hi).isEmbedding.toHomeomorph.trans (Homeomorph.setCongr eq)
  refine ⟨H, fun _ ↦ rfl, ?_⟩
  have heq : sparam f P = H ∘ u := funext fun x ↦ Subtype.ext (he x).symm
  rw [heq]
  exact fun U ho hn ↦ hu _ (ho.preimage H.continuous) (hn.preimage H.surjective)

private theorem semptyGood : SGood f ∅ := by
  have := connectedSpace_base
  have := locallyConnectedSpace_base
  let e (p : Base) : SA := (p, 0)
  have hu : Rich (Prod.fst : SA → Base) := by
    rintro U ho ⟨x, hx⟩
    exact ⟨(x, 0), mem_interior_iff_mem_nhds.mpr
      ((ho.preimage continuous_fst).mem_nhds (show (x, 0) ∈ (Prod.fst : SA → Base) ⁻¹' U from hx))⟩
  obtain ⟨H, _, hd⟩ := srealise (f := f) (P := ∅) (e := e)
    (continuous_id.prodMk continuous_const) (fun _ _ h ↦ congrArg Prod.fst h)
    hu (fun x ↦ by ext <;> simp [e, sparam, scut])
  refine ⟨H.surjective.connectedSpace H.continuous,
    H.symm.isOpenEmbedding.locallyConnectedSpace, fun i h ↦ ?_, hd⟩
  exact (h (mem_Iic.mpr le_rfl)).elim

private def sprior (i : OmegaOne) (x : SA) : SA := (sparam f (Iio i) x).val

private def SCausal : Prop := ∀ i x, sprior f i (scut (Iio i) x) = sprior f i x

private def sbundle (g : SA → SA) (h : ConnectedSpace ↥(closure (range g)) ∧
    LocallyConnectedSpace ↥(closure (range g))) : Stage where
  carrier := ↥(closure (range g))
  comp := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  conn := h.1
  loc := h.2
  sep := fun i ↦ ⟨fun x ↦ exists_sep_SA.choose i x.val,
    (exists_sep_SA.choose i).continuous.comp continuous_subtypeVal⟩
  inj := fun _ _ e ↦ Subtype.ext (exists_sep_SA.choose_spec e)

private def sgenerate (g : SA → SA) : SA → Block → Block := by
  classical
  exact if h : ConnectedSpace ↥(closure (range g)) ∧ LocallyConnectedSpace ↥(closure (range g))
    then fun x t i ↦ (extend (sbundle g h)).1.sep i
      ((extend (sbundle g h)).2.2.lift (⟨g x, subset_closure (mem_range_self x)⟩, t))
    else fun _ _ ↦ 0

private theorem srecursion :
    ∃ f : SRule, SCausal f ∧ ∀ i x, f i x = sgenerate (sprior f i) (scut (Iio i) x) (x.2 i) := by
  classical
  let F (i : OmegaOne) (r : ∀ j, j < i → SA → Block) (x : SA) :=
    sgenerate (fun p ↦ (p.1, fun j ↦ if h : j < i then r j h p else 0))
      (scut (Iio i) x) (x.2 i)
  let f := wellFounded_lt.fix (C := fun _ : OmegaOne ↦ SA → Block) F
  have he (i : OmegaOne) (x : SA) :
      f i x = sgenerate (sprior f i) (scut (Iio i) x) (x.2 i) := by
    have eq : f i = F i (fun j _ ↦ f j) := wellFounded_lt.fix_eq _ _
    rw [eq]
    unfold F
    congr 2
    funext p
    refine Prod.ext rfl (funext fun j ↦ ?_)
    by_cases e : j < i <;> simp [sprior, sparam, scut, e]
  refine ⟨f, ?_, he⟩
  intro i x
  refine Prod.ext rfl (funext fun j ↦ ?_)
  by_cases e : j < i
  · have h : f j (scut (Iio i) x) = f j x := by
      rw [he, he j x, scut_scut (Iio_subset_Iio e.le)]
      simp only [scut, mem_Iio, e, ↓reduceIte]
    simpa only [sprior, sparam, scut, mem_Iio, e, ↓reduceIte] using h
  · simp only [sprior, sparam, scut, mem_Iio, e, ↓reduceIte]

/-- At stage `i`, every converging sequence is eventually fixed on all previous blocks. -/
def SStops (i : OmegaOne) : Prop :=
  ∀ (v : ℕ → SK f (Iic i)) (p : SK f (Iic i)), Tendsto v atTop (𝓝 p) →
    ∀ᶠ n in atTop, scut (Iio i) (v n).val = scut (Iio i) p.val

/-- Binary colourings of a subsequence extend whenever projection to earlier stages separates it. -/
def SColours (i : OmegaOne) : Prop :=
  ∀ v : ℕ → SK f (Iic i), Function.Injective (fun n ↦ scut (Iio i) (v n).val) →
    ∃ k : ℕ → ℕ, Function.Injective k ∧ ∀ S : Set ℕ, ∃ g : C(SK f (Iic i), I),
      ∀ n, (n ∈ S → g (v (k n)) = 1) ∧ (n ∉ S → g (v (k n)) = 0)

private theorem ssuccessor (i : OmegaOne) (h : SGood f (Iio i))
    (ind : SCausal f)
    (eq : ∀ x, f i x = sgenerate (sprior f i) (scut (Iio i) x) (x.2 i)) :
    SGood f (Iic i) ∧ SStops f i ∧ SColours f i := by
  classical
  let X := sbundle (sprior f i) ⟨h.conn, h.loc⟩
  let Y := (extend X).1
  let b : Step X Y := (extend X).2.1
  let L : Param b := (extend X).2.2
  let old : Y → SK f (Iio i) := b.f
  let z (y : Y) (k : ℝ) := Y.sep k y
  let e (y : Y) : SA := ((old y).val.1, Function.update (old y).val.2 i (z y))
  have hc : Continuous e := by
    have c : Continuous (fun y ↦ (old y).val) := continuous_subtypeVal.comp b.f.continuous
    refine c.fst.prodMk (continuous_pi fun j ↦ ?_)
    by_cases hj : j = i
    · subst j
      simp only [Function.update_self]
      exact continuous_pi fun k ↦ (Y.sep k).continuous
    · simp only [Function.update_of_ne hj]
      exact (continuous_apply j).comp c.snd
  have hi : Function.Injective e := by
    intro p q hp
    have he := congrArg (fun x : SA ↦ x.2 i) hp
    apply Y.inj
    simpa [e, z] using he
  let u (p : SA) := L.lift (sparam f (Iio i) p, p.2 i)
  have hu : Rich u := Rich.comp (show Rich L.lift from L.dense)
    (sappend_rich (sparam f (Iio i)) h.dense i (fun x ↦ Subtype.ext (ind i x)))
  have hu' (p : SA) : z (u p) = f i p := by
    rw [eq]
    have hp : sparam f (Iio i) (scut (Iio i) p) = sparam f (Iio i) p :=
      Subtype.ext (ind i p)
    unfold sgenerate
    rw [dite_eq_left (show ConnectedSpace ↥(closure (range (sprior f i))) ∧
        LocallyConnectedSpace ↥(closure (range (sprior f i))) from ⟨h.conn, h.loc⟩)]
    change z (u p) = z (L.lift (sparam f (Iio i) (scut (Iio i) p), p.2 i))
    rw [hp]
  have he (p : SA) : e (u p) = (sparam f (Iic i) p).val := by
    have hold : old (u p) = sparam f (Iio i) p := L.proj _
    unfold e
    rw [hold, hu']
    refine Prod.ext rfl (funext fun j ↦ ?_)
    rcases lt_trichotomy j i with hj | rfl | hj
    · simp only [sparam, scut, mem_Iio, Function.update_of_ne hj.ne, hj, ↓reduceIte, mem_Iic, hj.le]
    · simp only [sparam, scut, mem_Iio, update_self, mem_Iic, Std.le_refl, ↓reduceIte]
    · simp only [sparam, scut, mem_Iio, Function.update_of_ne hj.ne', hj.not_gt, ↓reduceIte,
        mem_Iic, hj.not_ge]
  obtain ⟨H, hH, hd⟩ := srealise f hc hi hu he
  have key (y : Y) : scut (Iio i) (H y).val = (old y).val := by
    rw [hH]
    conv_rhs => rw [← sfixed f (old y)]
    refine Prod.ext rfl (funext fun j ↦ ?_)
    by_cases hj : j = i
    · subst j; simp only [scut, mem_Iio, lt_self_iff_false, ↓reduceIte]
    · simp only [scut, mem_Iio, ne_eq, hj, not_false_eq_true, update_of_ne, e]
  have key' (p : SK f (Iic i)) : scut (Iio i) p.val = (old (H.symm p)).val := by
    simpa only [Homeomorph.apply_symm_apply] using key (H.symm p)
  refine ⟨⟨H.surjective.connectedSpace H.continuous, H.symm.isOpenEmbedding.locallyConnectedSpace,
    ?_, hd⟩, ?_, ?_⟩
  · intro j hj x
    rcases lt_or_eq_of_le (show j ≤ i from hj (mem_Iic.mpr le_rfl)) with lt | rfl
    · have sub : Iic j ⊆ Iio i := Iic_subset_Iio.mpr lt
      let T := srestrict f sub ⁻¹' {x}
      have ht : IsPreconnected T := h.mono j sub x
      have hc' := isPreconnected_preimage_of_connectedFibers b.f.continuous.isClosedMap
        b.mono ht (by rw [range_eq_univ.mpr b.onto]; exact subset_univ _)
      have heq : srestrict f hj ⁻¹' {x} = H.symm ⁻¹' (old ⁻¹' T) := by
        ext p
        change srestrict f hj p = x ↔ srestrict f sub (old (H.symm p)) = x
        have ha : srestrict f hj p = srestrict f sub (old (H.symm p)) :=
          Subtype.ext ((scut_scut sub _).symm.trans (congrArg (scut (Iic j)) (key' p)))
        rw [ha]
      rw [heq]
      exact H.symm.isInducing.isPreconnected_image.mp (by
        rw [image_preimage_eq _ H.symm.surjective]; exact hc')
    · have heq : srestrict f hj ⁻¹' {x} = {x} := by
        ext p
        rw [mem_preimage, show srestrict f hj p = p from Subtype.ext (sfixed f p)]
      rw [heq]
      exact isPreconnected_singleton
  · intro v p hv
    filter_upwards [b.kill _ _ ((H.symm.continuous.tendsto p).comp hv)] with n hn
    rw [key', key']
    exact congrArg (fun x : SK f (Iio i) ↦ x.val) hn
  · intro v hv
    have hinj : Function.Injective (fun n ↦ b.f (H.symm (v n))) := by
      intro n m he
      apply hv
      simp only [key']
      exact congrArg (fun x : SK f (Iio i) ↦ x.val) he
    obtain ⟨k, hk, hc⟩ := b.colour (H.symm ∘ v) hinj
    refine ⟨k, hk, fun S ↦ ?_⟩
    obtain ⟨g, hg⟩ := hc S
    exact ⟨g.comp H.symm.toContinuousMap, hg⟩

theorem sallStages :
    ∃ f : SRule, SGood f univ ∧ ∀ i, SStops f i ∧ SColours f i := by
  obtain ⟨g, ind, eq⟩ := srecursion
  have h (i : OmegaOne) : SGood g (Iic i) ∧ SStops g i ∧ SColours g i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      refine ssuccessor g i ?_ ind (eq i)
      rcases (Iio i).eq_empty_or_nonempty with e | he
      · rw [e]; exact semptyGood g
      · let : Nonempty (Iio i) := he.to_subtype
        exact slimitGood g (fun _ _ e hl ↦ lt_of_le_of_lt e hl) fun j hj ↦ (ih j hj).1
  exact ⟨g, slimitGood g (fun _ _ _ _ ↦ trivial) (fun i _ ↦ (h i).1), fun i ↦ (h i).2⟩

end Iteration

/-! ### 1. `GatedSlalom.Space`: the compact ccc non-separable gated continuum -/

/-- The chosen rule for the gated slalom iteration. -/
def rules : SRule := sallStages.choose

/-- The gated slalom continuum. -/
abbrev Space : Type := SK rules univ

instance instConnectedSpace : ConnectedSpace Space := sallStages.choose_spec.1.conn
instance instLocallyConnectedSpace : LocallyConnectedSpace Space := sallStages.choose_spec.1.loc
instance instNonempty : Nonempty Space := ⟨sparam rules univ (Classical.arbitrary Base, 0)⟩

/-- Embedding of `Base` into `Space` at zero later parameters. -/
def start (x : Base) : Space := sparam rules univ (x, 0)

/-- Projection back onto `Base`. -/
def projBase (p : Space) : Base := p.val.1

theorem continuous_projBase : Continuous projBase :=
  continuous_fst.comp continuous_subtypeVal

theorem projBase_surjective : Function.Surjective projBase :=
  fun b ↦ ⟨start b, rfl⟩

/-- `Space` is not separable because it maps continuously onto `FuzzySlalom.Space`. -/
theorem not_separableSpace : ¬SeparableSpace Space := fun _hs ↦
  FuzzySlalom.not_separable (projBase_surjective.denseRange.separableSpace continuous_projBase)

/-- Every finite power of `SA` is `σ`-linked, hence ccc. -/
private theorem ccc_pow_SA (n : ℕ) :
    ∀ S : Set (Set (Fin n → SA)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  obtain ⟨C, _, c, hc⟩ := FuzzySlalom.exists_countable_coloring
  have hsep_omega : SeparableSpace (OmegaOne → Block) := by
    have := separable_A
    have hsurj : Function.Surjective (Prod.snd : A → (OmegaOne → Block)) :=
      fun y ↦ ⟨(0, y), rfl⟩
    exact hsurj.denseRange.separableSpace continuous_snd
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense (OmegaOne → Block)
  have hpick : ∀ s : S, ∃ (U : Fin n → Set Base) (d : Fin n → D),
      (∀ k, IsOpen (U k) ∧ (U k).Nonempty) ∧
      ∃ V : Fin n → Set (OmegaOne → Block),
        (∀ k, IsOpen (V k) ∧ (d k).val ∈ V k) ∧
        {x : Fin n → SA | ∀ k, (x k).1 ∈ U k ∧ (x k).2 ∈ V k} ⊆ s.val := by
    rintro ⟨s, hs⟩
    obtain ⟨hso, ⟨x, hxs⟩⟩ := hSo s hs
    obtain ⟨J, W, hW, hJW⟩ := isOpen_pi_iff.1 hso x hxs
    have hcoord : ∀ k : Fin n, ∃ (U : Set Base) (V : Set (OmegaOne → Block)) (d : D),
        IsOpen U ∧ U.Nonempty ∧ IsOpen V ∧ d.val ∈ V ∧
        (k ∈ J → U ×ˢ V ⊆ W k) := by
      intro k
      by_cases hk : k ∈ J
      · obtain ⟨U, V, hUo, hVo, hxU, hxV, hUV⟩ :=
          isOpen_prod_iff.1 (hW k hk).1 (x k).1 (x k).2 (hW k hk).2
        obtain ⟨y, hyV, hyD⟩ := hDdense.inter_open_nonempty V hVo ⟨(x k).2, hxV⟩
        exact ⟨U, V, ⟨y, hyD⟩, hUo, ⟨(x k).1, hxU⟩, hVo, hyV, fun _ ↦ hUV⟩
      · obtain ⟨y, hyD⟩ := hDdense.nonempty
        exact ⟨univ, univ, ⟨y, hyD⟩, isOpen_univ, ⟨(x k).1, trivial⟩, isOpen_univ, trivial,
          fun h ↦ (hk h).elim⟩
    choose U V d hUo hUne hVo hdV hsub using hcoord
    refine ⟨U, d, fun k ↦ ⟨hUo k, hUne k⟩, V, fun k ↦ ⟨hVo k, hdV k⟩, fun y hy ↦ ?_⟩
    exact hJW fun k hk ↦ hsub k hk ⟨(hy k).1, (hy k).2⟩
  choose fU fd hfU fV hfV hsub using hpick
  have : Countable D := countable_coe_iff.2 hDcnt
  let color : S → (Fin n → C × D) := fun s k ↦ (c ⟨fU s k, hfU s k⟩, fd s k)
  have hcolor_inj : Function.Injective color := by
    intro s₁ s₂ heq
    apply Subtype.ext
    by_contra hne
    have hpt : ∀ k : Fin n, ∃ b : Base, b ∈ fU s₁ k ∧ b ∈ fU s₂ k := by
      intro k
      have hk := congrFun heq k
      exact hc ⟨fU s₁ k, hfU s₁ k⟩ ⟨fU s₂ k, hfU s₂ k⟩ (congrArg Prod.fst hk)
    choose b hb1 hb2 using hpt
    have hd_eq : ∀ k, fd s₁ k = fd s₂ k := fun k ↦ congrArg Prod.snd (congrFun heq k)
    let y : Fin n → SA := fun k ↦ (b k, (fd s₁ k).val)
    have hy1 : y ∈ s₁.val := hsub s₁ fun k ↦ ⟨hb1 k, (hfV s₁ k).2⟩
    have hy2 : y ∈ s₂.val := hsub s₂ fun k ↦ ⟨hb2 k, by
      change (fd s₁ k).val ∈ fV s₂ k
      rw [hd_eq k]
      exact (hfV s₂ k).2⟩
    exact disjoint_left.mp (hSd s₁.property s₂.property hne) hy1 hy2
  exact countable_coe_iff.mp hcolor_inj.countable

/-- Finite powers of `Space` are `Rich` images of finite powers of `SA`, hence satisfy ccc. -/
theorem ccc_pow (n : ℕ) :
    ∀ S : Set (Set (Fin n → Space)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  let g : (Fin n → SA) → (Fin n → Space) := fun x k ↦ sparam rules univ (x k)
  have hg_rich : Rich g := by
    rintro U hUo ⟨y, hyU⟩
    obtain ⟨J, W, hW, hJW⟩ := isOpen_pi_iff.1 hUo y hyU
    have hpick : ∀ k : Fin n, ∃ p : SA, p ∈ interior (sparam rules univ ⁻¹'
        (if k ∈ J then W k else univ)) := by
      intro k
      by_cases hk : k ∈ J
      · simp only [hk, ite_true]
        exact sallStages.choose_spec.1.dense (W k) (hW k hk).1 ⟨y k, (hW k hk).2⟩
      · simp only [hk, ite_false, preimage_univ, interior_univ]
        exact ⟨(Classical.arbitrary Base, 0), trivial⟩
    choose p hp using hpick
    refine ⟨p, mem_interior_iff_mem_nhds.2 ?_⟩
    let O : Set (Fin n → SA) :=
      {x | ∀ k : Fin n, x k ∈ interior (sparam rules univ ⁻¹' (if k ∈ J then W k else univ))}
    have hOo : IsOpen O := by
      have : O = ⋂ k : Fin n, (fun x : Fin n → SA ↦ x k) ⁻¹'
          interior (sparam rules univ ⁻¹' (if k ∈ J then W k else univ)) := by
        ext x; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, O]
      rw [this]
      exact isOpen_iInter_of_finite fun k ↦ isOpen_interior.preimage (continuous_apply k)
    exact Filter.mem_of_superset (hOo.mem_nhds hp) fun x hx ↦ hJW fun k hk ↦ by
      have hxk : x k ∈ sparam rules univ ⁻¹' (if k ∈ J then W k else univ) :=
        interior_subset (hx k)
      have hkJ : k ∈ J := Finset.mem_coe.1 hk
      simpa only [hkJ, ↓reduceIte, mem_preimage, g] using hxk
  let h : S → Set (Fin n → SA) := fun s ↦ interior (g ⁻¹' s.val)
  have hh_open : ∀ u ∈ range h, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨s, rfl⟩
    exact ⟨isOpen_interior, hg_rich s.val (hSo s.val s.property).1 (hSo s.val s.property).2⟩
  have hh_inj : Function.Injective h := by
    intro s₁ s₂ heq
    apply Subtype.ext
    by_contra hne
    obtain ⟨x, hx⟩ := hg_rich s₁.val (hSo s₁.val s₁.property).1 (hSo s₁.val s₁.property).2
    have hx1 : x ∈ g ⁻¹' s₁.val := interior_subset hx
    have hx2 : x ∈ g ⁻¹' s₂.val := interior_subset (show x ∈ h s₂ from heq ▸ hx)
    exact disjoint_left.mp (hSd s₁.property s₂.property hne) hx1 hx2
  have hh_disj : (range h).PairwiseDisjoint id := by
    rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
    have hsne : s₁ ≠ s₂ := fun e ↦ hne (congrArg h e)
    change Disjoint (h s₁) (h s₂)
    rw [Set.disjoint_left]
    intro x hx1 hx2
    have hg1 : x ∈ g ⁻¹' s₁.val := interior_subset hx1
    have hg2 : x ∈ g ⁻¹' s₂.val := interior_subset hx2
    exact disjoint_left.mp (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hsne)) hg1 hg2
  have hrc : (range h).Countable := ccc_pow_SA n (range h) hh_open hh_disj
  have hSc : Countable S :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective h hh_inj).symm
  exact countable_coe_iff.1 hSc

/-- `Space` satisfies the countable chain condition. -/
theorem ccc :
    ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  let e : (Fin 1 → Space) ≃ₜ Space := Homeomorph.funUnique (Fin 1) Space
  let g : S → Set (Fin 1 → Space) := fun s ↦ e ⁻¹' s.val
  have hg_inj : Function.Injective g := fun s₁ s₂ heq ↦ Subtype.ext <| by
    ext x; have := Set.ext_iff.1 heq (e.symm x); simpa only [mem_preimage,
        Homeomorph.apply_symm_apply, g] using this
  have hrc := ccc_pow 1 (range g)
    (by
      rintro _ ⟨s, rfl⟩
      obtain ⟨ho, ⟨x, hx⟩⟩ := hSo s.val s.property
      exact ⟨ho.preimage e.continuous, ⟨e.symm x, by simpa [g] using hx⟩⟩)
    (by
      rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
      have hsne : s₁ ≠ s₂ := fun eq ↦ hne (congrArg g eq)
      exact (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hsne)).preimage e)
  have hSc : Countable S :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective g hg_inj).symm
  exact countable_coe_iff.1 hSc

private theorem separate_seq (u : ℕ → Space) :
    ∃ i : OmegaOne, ∀ n m, scut (Iio i) (u n).val = scut (Iio i) (u m).val → u n = u m := by
  classical
  have chooseCoord (p : ℕ × ℕ) : ∃ j : OmegaOne,
      ((u p.1).val.2 j = (u p.2).val.2 j → (u p.1).val.2 = (u p.2).val.2) := by
    by_cases h : (u p.1).val.2 = (u p.2).val.2
    · exact ⟨Classical.arbitrary _, fun _ ↦ h⟩
    · obtain ⟨j, hj⟩ := Function.ne_iff.mp h
      exact ⟨j, fun e ↦ (hj e).elim⟩
  choose j hj using chooseCoord
  obtain ⟨k, hk⟩ := OmegaOne.bddAbove_of_countable (countable_range j)
  obtain ⟨i, hi⟩ := exists_gt k
  refine ⟨i, fun n m h ↦ ?_⟩
  have h1 := congrArg (fun x : SA ↦ x.1) h
  refine Subtype.ext (Prod.ext h1 (hj (n, m) ?_))
  have hl : j (n, m) < i := lt_of_le_of_lt (hk (mem_range_self _)) hi
  simpa only [scut, mem_Iio, hl, ↓reduceIte] using congrArg (fun p : SA ↦ p.2 (j (n, m))) h

private def sproject (i : OmegaOne) : C(Space, SK rules (Iic i)) :=
  srestrict rules (subset_univ _)

private theorem sprev (i : OmegaOne) (p : Space) :
    scut (Iio i) (sproject i p).val = scut (Iio i) p.val :=
  scut_scut Iio_subset_Iic_self _

instance instSequentiallyDiscreteSpace : SequentiallyDiscreteSpace Space where
  eventually_eq_of_tendsto u x h := by
    obtain ⟨i, hi⟩ := separate_seq (fun n ↦ if n = 0 then x else u (n - 1))
    filter_upwards [(sallStages.choose_spec.2 i).1 _ _ (((sproject i).continuous.tendsto x).comp h)]
      with n hn
    have he : scut (Iio i) (u n).val = scut (Iio i) x.val := by
      simpa only [Function.comp_apply, sprev] using hn
    simpa using hi (n + 1) 0 (by simpa using he)

/-- Every infinite closed subset of `Space` contains a copy of `βℕ`. -/
theorem closed_beta (F : Set Space) (hc : IsClosed F) (hi : F.Infinite) : ContainsBetaNat F := by
  refine closed_containsBetaNat_of_colourings ?_ F hc hi
  intro u hu
  obtain ⟨i, h⟩ := separate_seq u
  have hinj : Function.Injective (fun n ↦ scut (Iio i) (sproject i (u n)).val) := by
    intro n m he
    exact hu (h n m (by simpa only [sprev] using he))
  obtain ⟨k, hk, hc'⟩ := (sallStages.choose_spec.2 i).2 (sproject i ∘ u) hinj
  refine ⟨k, hk, fun S ↦ ?_⟩
  obtain ⟨g, hg⟩ := hc' S
  exact ⟨g.comp (sproject i), hg⟩

/-- `Space` contains a copy of `βℕ`. -/
theorem beta : ContainsBetaNat Space := by
  have hnt : Nontrivial Space := by
    have : Nontrivial Base := by
      have hcard : #Base = 𝔠 := FuzzySlalom.card_eq
      exact Cardinal.one_lt_iff_nontrivial.1 (by
        rw [hcard]; exact lt_of_lt_of_le (by norm_num) aleph0_le_continuum)
    exact Function.Injective.nontrivial (f := start)
      (fun _ _ h ↦ congrArg (fun p : Space ↦ p.val.1) h)
  have hi : (univ : Set Space).Infinite :=
    isPreconnected_univ.infinite_of_nontrivial nontrivial_univ
  obtain ⟨u, hu⟩ := (closed_beta _ isClosed_univ hi).out
  exact ⟨⟨_, IsEmbedding.subtypeVal.comp hu⟩⟩

/-- `#Space = 2 ^ 𝔠`. -/
theorem card : #Space = 2 ^ 𝔠 := by
  apply le_antisymm
  · exact (mk_set_le _).trans mk_SA_le
  · obtain ⟨f, hf⟩ := beta.out
    have hβ : #(Ultrafilter ℕ) = 2 ^ 𝔠 := by
      rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    exact hβ ▸ Cardinal.mk_le_of_injective hf.injective

instance instNontrivial : Nontrivial Space :=
  Cardinal.one_lt_iff_nontrivial.1 (by
    rw [card]
    exact lt_of_lt_of_le (by norm_num) (aleph0_le_continuum.trans (cantor 𝔠).le))

instance instInfinite : Infinite Space :=
  Cardinal.infinite_iff.2 (by rw [card]; exact aleph0_le_continuum.trans (cantor 𝔠).le)

/-- `Space` embeds continuously into `[0, 1]^ℝ` via `exists_sep_SA`, so its weight is at most
`𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space := by
  classical
  obtain ⟨sep, hsep⟩ := exists_sep_SA
  obtain ⟨B, hBcnt, -, hBbasis⟩ := exists_countable_basis I
  let φ : Space → (ℝ → I) := fun x i ↦ sep i x.val
  have hφ_cont : Continuous φ :=
    continuous_pi fun i ↦ (sep i).continuous.comp continuous_subtypeVal
  have hφ_inj : Function.Injective φ := fun x y h ↦ Subtype.ext (hsep h)
  have hφ_emb : IsEmbedding φ := (hφ_cont.isClosedEmbedding hφ_inj).isEmbedding
  let cyl : Finset (ℝ × B) → Set Space :=
    fun F ↦ ⋂ p ∈ F, (fun x : Space ↦ sep p.1 x.val) ⁻¹' p.2.val
  refine ⟨⟨range cyl, ?_, ?_⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨F, rfl⟩
      exact isOpen_biInter_finset fun p _ ↦
        (hBbasis.isOpen p.2.property).preimage ((sep p.1).continuous.comp continuous_subtypeVal)
    · intro x U hxU hUo
      obtain ⟨W, hWo, hWU⟩ := hφ_emb.isInducing.isOpen_iff.mp hUo
      have hxW : φ x ∈ W := by rwa [← mem_preimage, hWU]
      obtain ⟨s, u, hu, hsW⟩ := isOpen_pi_iff.mp hWo (φ x) hxW
      have hchoose : ∀ i : s, ∃ b : B, sep i.val x.val ∈ b.val ∧ b.val ⊆ u i.val := by
        intro i
        obtain ⟨b, hbB, hxb, hbu⟩ :=
          hBbasis.mem_nhds_iff.mp ((hu i.val i.property).1.mem_nhds (hu i.val i.property).2)
        exact ⟨⟨b, hbB⟩, hxb, hbu⟩
      choose bf hbf_mem hbf_sub using hchoose
      let F : Finset (ℝ × B) := s.attach.image fun i ↦ (i.val, bf i)
      refine ⟨cyl F, ⟨F, rfl⟩, ?_, ?_⟩
      · simp only [cyl, mem_iInter, mem_preimage, F, Finset.mem_image, Finset.mem_attach,
          true_and, Subtype.exists]
        rintro _ ⟨i, hi, rfl⟩
        exact hbf_mem ⟨i, hi⟩
      · intro y hy
        rw [← hWU]
        apply hsW
        intro i hi
        have hp : (i, bf ⟨i, hi⟩) ∈ F :=
          Finset.mem_image.mpr ⟨⟨i, hi⟩, Finset.mem_attach _ _, rfl⟩
        exact hbf_sub ⟨i, hi⟩ (mem_iInter₂.mp hy (i, bf ⟨i, hi⟩) hp)
  · have : Nonempty B := by
      obtain ⟨b, hbB, -, -⟩ := hBbasis.mem_nhds_iff.mp (isOpen_univ.mem_nhds (mem_univ (0 : I)))
      exact ⟨⟨b, hbB⟩⟩
    have : Countable B := hBcnt.to_subtype
    have hRB : #(ℝ × B) ≤ 𝔠 := by
      rw [mk_prod, lift_id, lift_id, mk_real]
      exact (mul_le_mul_right (mk_le_aleph0.trans aleph0_le_continuum) 𝔠).trans_eq
        continuum_mul_self
    have hfin : #(Finset (ℝ × B)) ≤ 𝔠 := by
      rw [mk_finset_of_infinite]
      exact hRB
    exact mk_range_le.trans hfin

/-! ### 2. `ColimitSpace`: `ColimitPower` of `GatedSlalom.Space` -/

/-- Distinguished base point in `Space`. -/
def basePt : Space := Classical.arbitrary Space

/-- A second distinct point in `Space`. -/
def otherPt : Space := (exists_ne basePt).choose

theorem basePt_ne_otherPt : basePt ≠ otherPt :=
  (exists_ne basePt).choose_spec.symm

/-- The colimit power `varinjlim_n Space^n` of the gated slalom continuum. -/
abbrev ColimitSpace : Type := ColimitPower.Space Space basePt

private theorem not_isOpen_singleton_basePt : ¬IsOpen ({basePt} : Set Space) := by
  intro ho
  rcases isClopen_iff.1 ⟨isClosed_singleton, ho⟩ with h0 | huniv
  · exact (singleton_nonempty basePt).ne_empty h0
  · exact basePt_ne_otherPt (mem_singleton_iff.1 (huniv ▸ mem_univ otherPt)).symm

theorem colimitSpace_t2 : T2Space ColimitSpace := inferInstance
theorem colimitSpace_normal : NormalSpace ColimitSpace := ColimitPower.normalSpace basePt
theorem colimitSpace_sigmaCompact : SigmaCompactSpace ColimitSpace := inferInstance
theorem colimitSpace_not_compact : ¬CompactSpace ColimitSpace :=
  ColimitPower.not_compactSpace not_isOpen_singleton_basePt
theorem colimitSpace_meagre : IsMeagre (Set.univ : Set ColimitSpace) :=
  ColimitPower.isMeagre not_isOpen_singleton_basePt
theorem colimitSpace_not_secondCategory : ¬¬IsMeagre (Set.univ : Set ColimitSpace) :=
  fun h ↦ h colimitSpace_meagre
theorem colimitSpace_connected : ConnectedSpace ColimitSpace :=
  ColimitPower.connectedSpace basePt
theorem colimitSpace_locallyConnected : LocallyConnectedSpace ColimitSpace :=
  ColimitPower.locallyConnectedSpace basePt
theorem colimitSpace_seqDiscrete : SequentiallyDiscreteSpace ColimitSpace :=
  ColimitPower.sequentiallyDiscrete basePt
theorem colimitSpace_beta : ContainsBetaNat ColimitSpace :=
  ColimitPower.containsBetaNat basePt beta

theorem colimitSpace_ccc :
    ∀ S : Set (Set ColimitSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  have hcov : S = ⋃ n : ℕ, {s ∈ S | (ColimitPower.embed basePt n ⁻¹' s).Nonempty} := by
    ext s
    simp only [mem_iUnion, mem_ofPred_eq]
    constructor
    · intro hs
      obtain ⟨_, ⟨x, hxs⟩⟩ := hSo s hs
      obtain ⟨N, hN⟩ := x.eventually_eq
      have hxstage : x ∈ ColimitPower.stage basePt N :=
        ColimitPower.mem_stage_iff.2 hN
      obtain ⟨y, hy⟩ := hxstage
      exact ⟨N, hs, y, by simpa [hy] using hxs⟩
    · rintro ⟨_, hs, _⟩; exact hs
  rw [hcov]
  refine countable_iUnion fun n ↦ ?_
  let Sn : Set (Set ColimitSpace) := {s ∈ S | (ColimitPower.embed basePt n ⁻¹' s).Nonempty}
  let g : Sn → Set (Fin n → Space) := fun s ↦ ColimitPower.embed basePt n ⁻¹' s.val
  have hg_inj : Function.Injective g := by
    intro s₁ s₂ heq
    apply Subtype.ext
    by_contra hne
    obtain ⟨y, hy⟩ := s₁.property.2
    have hy2 : y ∈ g s₂ := heq ▸ hy
    exact disjoint_left.mp (hSd s₁.property.1 s₂.property.1 hne) hy hy2
  have hrc : (range g).Countable := ccc_pow n (range g)
    (by
      rintro _ ⟨s, rfl⟩
      exact ⟨(hSo s.val s.property.1).1.preimage (ColimitPower.continuous_embed basePt n),
        s.property.2⟩)
    (by
      rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
      have hsne : s₁ ≠ s₂ := fun e ↦ hne (congrArg g e)
      exact (hSd s₁.property.1 s₂.property.1 (Subtype.coe_ne_coe.2 hsne)).preimage _)
  have hSn : Countable Sn :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective g hg_inj).symm
  exact countable_coe_iff.1 hSn

theorem colimitSpace_not_separable : ¬SeparableSpace ColimitSpace := by
  intro hs
  have hcont : Continuous (fun z : ColimitSpace ↦ z.val 0) :=
    ColimitPower.continuous_coord basePt 0
  have hsurj : Function.Surjective (fun z : ColimitSpace ↦ z.val 0) := fun x ↦
    ⟨ColimitPower.embed basePt 1 (fun _ ↦ x), by simp [ColimitPower.embed]⟩
  exact not_separableSpace (hsurj.denseRange.separableSpace hcont)

theorem colimitSpace_card : #ColimitSpace = 2 ^ 𝔠 := by
  rw [ColimitPower.card_eq basePt, card]

/-! ### 3. `ChainSpace`: `CompactChain` of `GatedSlalom.Space` -/

/-- The countable end-to-end chain of copies of `GatedSlalom.Space`. -/
abbrev ChainSpace : Type := CompactChain.Space basePt_ne_otherPt

theorem chainSpace_t2 : T2Space ChainSpace := inferInstance
theorem chainSpace_sigmaCompact : SigmaCompactSpace ChainSpace := inferInstance
theorem chainSpace_locallyCompact : LocallyCompactSpace ChainSpace := inferInstance
theorem chainSpace_not_compact : ¬CompactSpace ChainSpace :=
  CompactChain.not_compactSpace basePt_ne_otherPt
theorem chainSpace_connected : ConnectedSpace ChainSpace :=
  CompactChain.connectedSpace basePt_ne_otherPt
theorem chainSpace_locallyConnected : LocallyConnectedSpace ChainSpace :=
  CompactChain.locallyConnectedSpace basePt_ne_otherPt
theorem chainSpace_seqDiscrete : SequentiallyDiscreteSpace ChainSpace :=
  CompactChain.sequentiallyDiscreteSpace basePt_ne_otherPt
theorem chainSpace_beta : ContainsBetaNat ChainSpace :=
  CompactChain.containsBetaNat basePt_ne_otherPt beta

theorem chainSpace_ccc :
    ∀ S : Set (Set ChainSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  have hcov : S = ⋃ n : ℕ, {s ∈ S | (CompactChain.link basePt_ne_otherPt n ⁻¹' s).Nonempty} := by
    ext s
    simp only [mem_iUnion, mem_ofPred_eq]
    constructor
    · intro hs
      obtain ⟨_, ⟨z, hzs⟩⟩ := hSo s hs
      obtain ⟨⟨n, x⟩, rfl⟩ := CompactChain.mkQ_surjective basePt_ne_otherPt z
      exact ⟨n, hs, x, hzs⟩
    · rintro ⟨_, hs, _⟩; exact hs
  rw [hcov]
  refine countable_iUnion fun n ↦ ?_
  let Sn : Set (Set ChainSpace) :=
    {s ∈ S | (CompactChain.link basePt_ne_otherPt n ⁻¹' s).Nonempty}
  let g : Sn → Set Space := fun s ↦ CompactChain.link basePt_ne_otherPt n ⁻¹' s.val
  have hg_inj : Function.Injective g := by
    intro s₁ s₂ heq
    apply Subtype.ext
    by_contra hne
    obtain ⟨x, hx⟩ := s₁.property.2
    have hx2 : x ∈ g s₂ := heq ▸ hx
    exact disjoint_left.mp (hSd s₁.property.1 s₂.property.1 hne) hx hx2
  have hrc : (range g).Countable := ccc (range g)
    (by
      rintro _ ⟨s, rfl⟩
      exact ⟨(hSo s.val s.property.1).1.preimage (CompactChain.continuous_link basePt_ne_otherPt n),
        s.property.2⟩)
    (by
      rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
      have hsne : s₁ ≠ s₂ := fun e ↦ hne (congrArg g e)
      exact (hSd s₁.property.1 s₂.property.1 (Subtype.coe_ne_coe.2 hsne)).preimage _)
  have hSn : Countable Sn :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective g hg_inj).symm
  exact countable_coe_iff.1 hSn

theorem chainSpace_not_separable : ¬SeparableSpace ChainSpace := by
  intro hs
  have hopen := CompactChain.isOpenEmbedding_link_compl basePt_ne_otherPt
  have hsep_sub : SeparableSpace ({x : Space | x ≠ basePt ∧ x ≠ otherPt}) := by
    obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense ChainSpace
    let f := fun p : ({x : Space | x ≠ basePt ∧ x ≠ otherPt}) ↦
      CompactChain.link basePt_ne_otherPt 0 p.val
    refine ⟨f ⁻¹' D, ?_, ?_⟩
    · exact hDcnt.preimage hopen.injective
    · intro x
      rw [mem_closure_iff]
      intro U hUo hxU
      have hUopen : IsOpen (f '' U) := hopen.isOpenMap U hUo
      obtain ⟨y, hyU, hyD⟩ :=
        hDdense.inter_open_nonempty (f '' U) hUopen ⟨f x, mem_image_of_mem f hxU⟩
      obtain ⟨z, hzU, rfl⟩ := hyU
      exact ⟨z, hzU, hyD⟩
  have hdense : Dense ({x : Space | x ≠ basePt ∧ x ≠ otherPt}) := by
    intro x
    rw [mem_closure_iff]
    intro U hUo hxU
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    have hsub : U ⊆ ({basePt, otherPt} : Set Space) := by
      intro y hy
      by_contra hne
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at hne
      exact Set.eq_empty_iff_forall_notMem.1 hempty y ⟨hy, hne⟩
    have hUfin : U.Finite := (Set.toFinite {basePt, otherPt}).subset hsub
    have hUcl : IsClosed U := hUfin.isClosed
    have hUclopen : IsClopen U := ⟨hUcl, hUo⟩
    rcases isClopen_iff.1 hUclopen with rfl | rfl
    · exact hxU
    · exact Set.infinite_univ hUfin
  have hsep : SeparableSpace Space :=
    hdense.denseRange_subtypeVal.separableSpace continuous_subtypeVal
  exact not_separableSpace hsep

theorem chainSpace_card : #ChainSpace = 2 ^ 𝔠 := by
  rw [CompactChain.card_eq basePt_ne_otherPt, card]

end TopologyByExample.GatedSlalom
