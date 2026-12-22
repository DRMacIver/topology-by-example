/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.MonotoneLight
import TopologyByExample.Theorems.NoetherianDispersion
import TopologyByExample.Theorems.ForcingBaseTwin092
import Mathlib.Topology.Sets.VietorisTopology
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fin.VecNotation

/-!
# Light factorization under a countability condition

In a hereditarily paracompact space, a subset whose points cannot be
separated by disjoint open sets is Noetherian. With a countable dispersion
set, each such subset is countable. In a locally Hausdorff space each
compact such subset is finite. For T₁ targets, Sierpiński's theorem then
controls the images of limits of connected subsets of fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.MonotoneLight

universe u v

variable {X : Type v} [TopologicalSpace X]

/-- A compact set is countable whenever each nonempty finite family of ambient
opens meeting the set has a common point. -/
@[expose] def CountableContacts (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ B : Set X, IsCompact B →
    (∀ n : ℕ, ∀ U : Fin (n + 1) → Set X, (∀ i, IsOpen (U i)) →
      (∀ i, (B ∩ U i).Nonempty) → ∃ z, ∀ i, z ∈ U i) → B.Countable

private theorem contacts_of_pairs
    (h : ∀ B : Set X, IsCompact B →
      (∀ U V : Set X, IsOpen U → IsOpen V → (B ∩ U).Nonempty → (B ∩ V).Nonempty →
        (U ∩ V).Nonempty) → B.Countable) : CountableContacts X := by
  intro B hb he
  apply h B hb
  intro U V hu hv hm hn
  have ho (i : Fin 2) : IsOpen (![U, V] i) := by
    fin_cases i
    · exact hu
    · exact hv
  have hh (i : Fin 2) : (B ∩ ![U, V] i).Nonempty := by
    fin_cases i
    · exact hm
    · exact hn
  obtain ⟨z, hz⟩ := he 1 _ ho hh
  exact ⟨z, hz 0, hz 1⟩

/-- Each Hausdorff chart contains at most one point of the compact set. -/
theorem contacts_of_locallyHausdorff [LocallyHausdorffSpace X] : CountableContacts X := by
  classical
  apply contacts_of_pairs
  intro B hb he
  choose U hu ht using LocallyHausdorffSpace.out (X := X)
  let V (x : X) := interior (U x)
  have hv (x : X) : x ∈ V x := mem_interior_iff_mem_nhds.mpr (hu x)
  obtain ⟨s, hs⟩ := hb.elim_finite_subcover V (fun _ ↦ isOpen_interior)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hv x⟩)
  have hf (x : X) : (B ∩ V x).Subsingleton := by
    have : T2Space (V x) :=
      (IsEmbedding.inclusion (interior_subset : V x ⊆ U x)).t2Space
    intro a ha b hb
    by_contra hab
    let a' : V x := ⟨a, ha.2⟩
    let b' : V x := ⟨b, hb.2⟩
    have hne : a' ≠ b' := fun e ↦ hab (congrArg Subtype.val e)
    obtain ⟨P, Q, hp, hq, ha', hb', hd⟩ := t2_separation hne
    have ho : IsOpen (V x) := isOpen_interior
    obtain ⟨z, hz, hz'⟩ := he _ _ (ho.isOpenMap_subtypeVal P hp)
      (ho.isOpenMap_subtypeVal Q hq) ⟨a, ha.1, a', ha', rfl⟩ ⟨b, hb.1, b', hb', rfl⟩
    exact disjoint_left.mp (disjoint_image_of_injective Subtype.val_injective hd) hz hz'
  refine (s.finite_toSet.biUnion (fun i _ ↦ (hf i).finite)).countable.mono fun x hx ↦ ?_
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (hs hx)
  exact mem_iUnion₂.mpr ⟨i, hi, hx, hi'⟩

section HereditarilyParacompact

variable [HereditarilyParacompactSpace X]

/-- A subset of a hereditarily paracompact space in which no pair can be separated
by disjoint open sets of the ambient space is Noetherian. -/
theorem noetherian_of_contact {B : Set X}
    (hB : ∀ U V : Set X, IsOpen U → IsOpen V → (B ∩ U).Nonempty → (B ∩ V).Nonempty →
      (U ∩ V).Nonempty) : NoetherianSpace B := by
  classical
  apply (noetherianSpace_set_iff B).mpr
  intro A ha
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, hA⟩
  · exact isCompact_empty
  let T := A ∪ (closure A)ᶜ
  have := HereditarilyParacompactSpace.out T
  let S : Set T := Subtype.val ⁻¹' closure A
  have hs : IsClosed S := isClosed_closure.preimage continuous_subtypeVal
  have hea (x : T) : x ∈ S ↔ x.val ∈ A :=
    ⟨fun h ↦ x.property.resolve_right (fun he ↦ he h), fun h ↦ subset_closure h⟩
  have meet (U V : Set T) (hu : IsOpen U) (hv : IsOpen V)
      (hu' : (S ∩ U).Nonempty) (hv' : (S ∩ V).Nonempty) : (U ∩ V).Nonempty := by
    obtain ⟨u, ho, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hu
    obtain ⟨v, hp, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hv
    obtain ⟨x, hx, hx'⟩ := hu'
    obtain ⟨y, hy, hy'⟩ := hv'
    obtain ⟨z, hz⟩ := hB u v ho hp ⟨x, ha ((hea _).mp hx), hx'⟩
      ⟨y, ha ((hea _).mp hy), hy'⟩
    by_cases h : z ∈ closure A
    · obtain ⟨b, hb, hb'⟩ := mem_closure_iff.mp h _ (ho.inter hp) hz
      exact ⟨⟨b, Or.inl hb'⟩, hb⟩
    exact ⟨⟨z, Or.inr h⟩, hz⟩
  apply isCompact_of_finite_subcover
  intro ι U hu hcov
  obtain ⟨V, hv, hc, hl, hr⟩ := precise_refinement_set hs
    (fun i ↦ Subtype.val ⁻¹' U i) (fun i ↦ (hu i).preimage continuous_subtypeVal)
    (fun x hx ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ((hea _).mp hx))
      exact mem_iUnion.mpr ⟨i, hi⟩)
  let a' : T := ⟨a, Or.inl hA⟩
  obtain ⟨W, hw, hf⟩ := hl a'
  refine ⟨hf.toFinset, fun x hx ↦ ?_⟩
  let x' : T := ⟨x, Or.inl hx⟩
  have hx' := (hea x').mpr hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx')
  obtain ⟨y, hy, hyw⟩ := meet (V i) (interior W) (hv i) isOpen_interior
    ⟨x', hx', hi⟩ ⟨a', (hea a').mpr hA, mem_interior_iff_mem_nhds.mpr hw⟩
  exact mem_iUnion₂.mpr ⟨i, hf.mem_toFinset.mpr ⟨y, hy, interior_subset hyw⟩, hr i hi⟩

variable [HasCountableDispersionSet X]

/-- Countable dispersion bounds the size of each subset of pairwise inseparable points. -/
theorem countable_of_contact {B : Set X}
    (hB : ∀ U V : Set X, IsOpen U → IsOpen V → (B ∩ U).Nonempty → (B ∩ V).Nonempty →
      (U ∩ V).Nonempty) : B.Countable := by
  have := noetherian_of_contact hB
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  have hs : IsTotallyDisconnected (Subtype.val ⁻¹' Dᶜ : Set B) :=
    IsEmbedding.subtypeVal.isTotallyDisconnected_image.mp
      (fun s h ↦ ht s (h.trans (image_preimage_subset _ _)))
  have : HasCountableDispersionSet B :=
    ⟨Subtype.val ⁻¹' D, hd.preimage Subtype.val_injective, hs⟩
  exact countable_coe_iff.mp HasCountableDispersionSet.countable_of_noetherianSpace

/-- Under hereditary paracompactness and countable dispersion even the unrestricted
sets of pairwise nonseparable points are countable. -/
theorem contacts_of_dispersion : CountableContacts X :=
  contacts_of_pairs fun _ _ h ↦ countable_of_contact h

end HereditarilyParacompact

variable {A : Type u} [TopologicalSpace A] [CompactSpace A] [T2Space A]

private theorem preconnected_limit {D : Set (Compacts A)}
    (hd : ∀ H ∈ D, IsPreconnected (H : Set A)) {K : Compacts A} (hk : K ∈ closure D) :
    IsPreconnected (K : Set A) := by
  intro U V hu hv hc hm hn
  by_contra he
  have h₁ := K.isCompact.isClosed.sdiff hv
  have h₂ := K.isCompact.isClosed.sdiff hu
  have hd' : Disjoint ((K : Set A) \ V) ((K : Set A) \ U) :=
    disjoint_left.mpr fun _ hx hy ↦ hx.2 ((hc hx.1).resolve_left hy.2)
  obtain ⟨W, Z, hw, hz, hw', hz', hwz⟩ := normal_separation h₁ h₂ hd'
  have hs : (K : Set A) ⊆ W ∪ Z := by
    intro a ha
    by_cases h : a ∈ U
    · exact Or.inl (hw' ⟨ha, fun h' ↦ he ⟨a, ha, h, h'⟩⟩)
    exact Or.inr (hz' ⟨ha, h⟩)
  obtain ⟨x, hx, hx'⟩ := hm
  obtain ⟨y, hy, hy'⟩ := hn
  have hm' : ((K : Set A) ∩ W).Nonempty :=
    ⟨x, hx, hw' ⟨hx, fun h ↦ he ⟨x, hx, hx', h⟩⟩⟩
  have hn' : ((K : Set A) ∩ Z).Nonempty :=
    ⟨y, hy, hz' ⟨hy, fun h ↦ he ⟨y, hy, h, hy'⟩⟩⟩
  obtain ⟨H, ⟨hcov, hmH, hnH⟩, hH⟩ := mem_closure_iff.mp hk _
    ((Compacts.isOpen_subsets_of_isOpen (hw.union hz)).inter
      ((Compacts.isOpen_inter_nonempty_of_isOpen hw).inter
        (Compacts.isOpen_inter_nonempty_of_isOpen hz))) ⟨hs, hm', hn'⟩
  obtain ⟨z, -, hzw, hzz⟩ := hd H hH W Z hw hz hcov hmH hnH
  exact disjoint_left.mp hwz hzw hzz

section T1

variable [T1Space X]

private theorem closed_pieces (h : CountableContacts X) (f : C(A, X)) :
    IsClosed {H : Compacts A | IsPreconnected (H : Set A) ∧
      (f '' (H : Set A)).Subsingleton} := by
  refine isClosed_of_closure_subset fun K hk ↦ ?_
  have hc := preconnected_limit (D := {H : Compacts A | IsPreconnected (H : Set A) ∧
    (f '' (H : Set A)).Subsingleton}) (fun _ h ↦ h.1) hk
  refine ⟨hc, ?_⟩
  have hct : (f '' (K : Set A)).Countable := by
    refine h _ (K.isCompact.image f.continuous) fun n U ho hu ↦ ?_
    let V (i : Fin (n + 1)) := {H : Compacts A | ((H : Set A) ∩ f ⁻¹' U i).Nonempty}
    have hv (i) : IsOpen (V i) :=
      Compacts.isOpen_inter_nonempty_of_isOpen ((ho i).preimage f.continuous)
    have hm : K ∈ ⋂ i, V i := by
      apply mem_iInter.mpr
      intro i
      obtain ⟨_, ⟨x, hx, rfl⟩, hfx⟩ := hu i
      exact ⟨x, hx, hfx⟩
    obtain ⟨H, hH, -, hf⟩ := mem_closure_iff.mp hk _ (isOpen_iInter_of_finite hv) hm
    obtain ⟨a, ha, -⟩ := mem_iInter.mp hH 0
    refine ⟨f a, fun i ↦ ?_⟩
    obtain ⟨b, hb, hbi⟩ := mem_iInter.mp hH i
    rw [hf (mem_image_of_mem f ha) (mem_image_of_mem f hb)]
    exact hbi
  let B := f '' (K : Set A)
  have : Countable B := hct.to_subtype
  let F (y : B) := f ⁻¹' {y.val}
  have hf (y : B) : IsClosed (F y) := isClosed_singleton.preimage f.continuous
  have hd : Pairwise (Disjoint on F) :=
    fun _ _ h ↦ (disjoint_singleton.mpr (Subtype.val_injective.ne h)).preimage f
  have hs : (K : Set A) ⊆ ⋃ y, F y :=
    fun x hx ↦ mem_iUnion.mpr ⟨⟨f x, mem_image_of_mem f hx⟩, rfl⟩
  have h := hc.subsingleton_setOf_inter_nonempty hf hd K.isCompact hs
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  exact congrArg Subtype.val (h (x := ⟨f x, mem_image_of_mem f hx⟩)
    (y := ⟨f y, mem_image_of_mem f hy⟩) ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

private theorem component_closed (h : CountableContacts X) (f : C(A, X)) :
    IsClosed {z : A × A | z.2 ∈ connectedComponentIn (f ⁻¹' {f z.1}) z.1} := by
  let T : Set ((A × A) × Compacts A) := {w |
    (IsPreconnected (w.2 : Set A) ∧ (f '' (w.2 : Set A)).Subsingleton) ∧
    w.1.1 ∈ w.2 ∧ w.1.2 ∈ w.2}
  have ht : IsClosed T := ((closed_pieces h f).preimage continuous_snd).inter
    ((Compacts.isClosed_setOfPred_mem.preimage (continuous_fst.fst.prodMk continuous_snd)).inter
      (Compacts.isClosed_setOfPred_mem.preimage (continuous_fst.snd.prodMk continuous_snd)))
  convert isClosedMap_fst_of_compactSpace T ht using 1
  ext ⟨x, y⟩
  constructor
  · intro hy
    let H := connectedComponentIn (f ⁻¹' {f x}) x
    have hc : IsClosed H := by
      rw [show H = _ from connectedComponentIn_eq_image (F := f ⁻¹' {f x}) (x := x) rfl]
      exact (isClosed_singleton.preimage f.continuous).isClosedMap_subtypeVal _
        isClosed_connectedComponent
    refine ⟨((x, y), ⟨H, hc.isCompact⟩), ⟨⟨isPreconnected_connectedComponentIn, ?_⟩,
      mem_connectedComponentIn rfl, hy⟩, rfl⟩
    have hm : f '' H ⊆ {f x} :=
      image_subset_iff.mpr (connectedComponentIn_subset (f ⁻¹' {f x}) x)
    exact fun _ ha _ hb ↦ subsingleton_singleton (hm ha) (hm hb)
  · rintro ⟨⟨⟨s, t⟩, H⟩, ⟨⟨hc, hf⟩, hs, ht⟩, he⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (show (s, t) = (x, y) from he)
    exact hc.subset_connectedComponentIn hs
      (fun _ ha ↦ hf (mem_image_of_mem f ha) (mem_image_of_mem f hs)) ht

private theorem quotient_t2 {Y : Type*} [TopologicalSpace Y] {p : A → Y}
    (hp : IsQuotientMap p) (hs : IsClosed {z : A × A | p z.1 = p z.2}) : T2Space Y := by
  have hc : IsClosedMap p := by
    intro C hC
    have he : p ⁻¹' (p '' C) =
        Prod.snd '' ({z : A × A | p z.1 = p z.2} ∩ (C ×ˢ univ)) := by
      ext y
      constructor
      · rintro ⟨x, hx, he⟩
        exact ⟨(x, y), ⟨he, hx, trivial⟩, rfl⟩
      · rintro ⟨⟨x, y⟩, ⟨he, hx, -⟩, rfl⟩
        exact ⟨x, hx, he⟩
    rw [← hp.isClosed_preimage, he]
    exact isClosedMap_snd_of_compactSpace _ (hs.inter (hC.prod isClosed_univ))
  have : T1Space Y := by
    refine ⟨fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hp.surjective y
    rw [← image_singleton]
    exact hc _ isClosed_singleton
  have hproper : IsProperMap p := isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨hp.continuous, hc, fun _ ↦ (isClosed_singleton.preimage hp.continuous).isCompact⟩
  have hprod := hproper.prodMap hproper
  have hq := hprod.isClosedMap.isQuotientMap hprod.continuous (hp.surjective.prodMap hp.surjective)
  exact t2_iff_isClosed_diagonal.mpr (hq.isClosed_preimage.mp hs)

/-- In a T₁ space with countable contact sets, maps from compact Hausdorff spaces
have a monotone–light factorisation through compact Hausdorff spaces. -/
theorem factorization_of_contacts (h : CountableContacts X) (f : C(A, X)) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : CompactSpace Y) (_ : T2Space Y)
      (p : C(A, Y)) (q : C(Y, X)), Surjective p ∧ HasConnectedFibers p ∧
      (∀ x, IsTotallyDisconnected (q ⁻¹' {x})) ∧ q.comp p = f := by
  let c (a : A) := connectedComponentIn (f ⁻¹' {f a}) a
  have hmem (a : A) : a ∈ c a := mem_connectedComponentIn rfl
  have hval {a b : A} (he : c a = c b) : f a = f b :=
    connectedComponentIn_subset _ _ (he ▸ hmem a)
  let Y := Quotient (Setoid.ker c)
  let p : C(A, Y) := ⟨Quotient.mk (Setoid.ker c), continuous_quotient_mk'⟩
  have hp : IsQuotientMap p := isQuotientMap_quotient_mk'
  let q : C(Y, X) := ⟨Quotient.lift f (fun _ _ he ↦ hval he),
    f.continuous.quotient_lift _⟩
  have hfib (a : A) : p ⁻¹' {p a} = c a := by
    ext b
    change p b = p a ↔ b ∈ c a
    constructor
    · intro he
      exact (show c b = c a from Quotient.exact he) ▸ hmem b
    · intro hb
      apply Quotient.sound
      have he : f b = f a := connectedComponentIn_subset _ _ hb
      change connectedComponentIn (f ⁻¹' {f b}) b = c a
      rw [he]
      exact (connectedComponentIn_eq hb).symm
  have hc : HasConnectedFibers p := by
    intro y
    obtain ⟨a, rfl⟩ := hp.surjective y
    rw [hfib]
    exact isPreconnected_connectedComponentIn
  have : T2Space Y := by
    apply quotient_t2 hp
    convert component_closed h f using 1
    ext z
    exact eq_comm.trans (Set.ext_iff.mp (hfib z.1) z.2)
  have : CompactSpace Y := hp.surjective.compactSpace p.continuous
  refine ⟨Y, inferInstance, inferInstance, inferInstance, p, q, hp.surjective, hc, ?_, rfl⟩
  intro x S hS hs y hy z hz
  obtain ⟨a, rfl⟩ := hp.surjective y
  obtain ⟨b, rfl⟩ := hp.surjective z
  have hpre := isPreconnected_preimage_of_connectedFibers p.continuous.isClosedMap hc hs
    (fun w _ ↦ hp.surjective w)
  have hsub : p ⁻¹' S ⊆ f ⁻¹' {f a} := fun _ ha ↦
    (show q (p _) = x from hS ha).trans (show q (p a) = x from hS hy).symm
  have hb : b ∈ c a := hpre.subset_connectedComponentIn hy hsub hz
  exact (show p b = p a from (hfib a).ge hb).symm

end T1

/-- A map from a compact Hausdorff space into a hereditarily paracompact T₁ space
with a countable dispersion set factors through a compact Hausdorff space by
a surjection with connected fibres followed by a map with totally disconnected fibres. -/
theorem factorization_of_dispersion [HereditarilyParacompactSpace X]
    [HasCountableDispersionSet X] [T1Space X] (f : C(A, X)) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : CompactSpace Y) (_ : T2Space Y)
      (p : C(A, Y)) (q : C(Y, X)), Surjective p ∧ HasConnectedFibers p ∧
      (∀ x, IsTotallyDisconnected (q ⁻¹' {x})) ∧ q.comp p = f :=
  factorization_of_contacts contacts_of_dispersion f

/-- Local Hausdorffness suffices for monotone–light factorisation through a
compact Hausdorff space. -/
theorem factorization_of_locallyHausdorff [LocallyHausdorffSpace X] (f : C(A, X)) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : CompactSpace Y) (_ : T2Space Y)
      (p : C(A, Y)) (q : C(Y, X)), Surjective p ∧ HasConnectedFibers p ∧
      (∀ x, IsTotallyDisconnected (q ⁻¹' {x})) ∧ q.comp p = f := by
  have := LocallyHausdorffSpace.t1 (X := X)
  exact factorization_of_contacts contacts_of_locallyHausdorff f

end TopologyByExample.MonotoneLight
