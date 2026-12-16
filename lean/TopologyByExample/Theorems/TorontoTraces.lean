/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.TorontoTraces`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.TorontoPairs
section _Consolidated_001

/-!
# Full-size subspaces in Toronto spaces

Deleting one point preserves the cardinality of an infinite space. So does
passing to one of the two sides of any partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Cardinal

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

/-- Compact Toronto spaces in which compact sets are closed are finite. -/
theorem finite_of_compact_kc [CompactSpace X] [KCSpace X] : Finite X := by
  by_contra! hi
  have hd : DiscreteTopology X := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have he := mk_compl_of_infinite ({x} : Set X)
      ((mk_singleton x).trans_lt (one_lt_aleph0.trans_le (aleph0_le_mk X)))
    obtain ⟨e⟩ := out _ (Cardinal.eq.mp he.symm)
    have hc : CompactSpace (({x} : Set X)ᶜ : Set X) := e.compactSpace
    exact isClosed_compl_iff.mp (KCSpace.isClosed_of_isCompact _
      (isCompact_iff_compactSpace.mpr hc))
  exact Infinite.not_finite (finite_of_compact_of_discrete (X := X))

omit [TorontoSpace X] in
private theorem noCollapse (hf : Finite (Opens X)) (s : Set X) (e : X ≃ₜ s)
    (A B : Opens X) (he : ∀ x ∈ s, x ∈ A ↔ x ∈ B) : A = B := by
  let f (x : X) := (e x).val
  have hi : IsInducing f := IsInducing.subtypeVal.comp e.isInducing
  let F (V : Opens X) : Opens X := ⟨f ⁻¹' V, V.isOpen.preimage hi.continuous⟩
  have hs : Function.Surjective F := by
    intro V
    obtain ⟨U, hu, heq⟩ := hi.isOpen_iff.mp V.isOpen
    exact ⟨⟨U, hu⟩, SetLike.ext' heq⟩
  exact (Finite.injective_iff_surjective.mpr hs) (SetLike.ext fun x ↦ he _ (e x).property)

/-- An infinite Toronto space with finitely many open sets must be indiscrete. -/
theorem indiscrete_of_finiteOpens [Infinite X] (hf : Finite (Opens X)) :
    IndiscreteTopology X := by
  apply IndiscreteTopology.of_forall_inseparable
  intro x y
  refine inseparable_iff_forall_isOpen.mpr fun U hu ↦ ?_
  let V : Opens X := ⟨U, hu⟩
  rcases (mk_set_le U).eq_or_lt with h | h
  · obtain ⟨e⟩ := out _ (Cardinal.eq.mp h.symm)
    have he : V = ⊤ := noCollapse hf U e V ⊤ fun _ ha ↦ iff_of_true ha trivial
    exact iff_of_true (show x ∈ V by rw [he]; trivial) (show y ∈ V by rw [he]; trivial)
  · obtain ⟨e⟩ := out _ (Cardinal.eq.mp (mk_compl_of_infinite U h).symm)
    have he : V = ⊥ := noCollapse hf Uᶜ e V ⊥ fun _ ha ↦ iff_of_false ha id
    exact iff_of_false (show x ∉ V by rw [he]; exact id) (show y ∉ V by rw [he]; exact id)

/-- A countable Hausdorff Toronto space is discrete. -/
theorem discrete_of_countable [Countable X] [T2Space X] : DiscreteTopology X := by
  cases finite_or_infinite X with
  | inl _ => infer_instance
  | inr _ =>
    obtain ⟨D, hd, ht⟩ := exists_infinite_discreteTopology X
    have : Infinite D := hd.to_subtype
    obtain ⟨e⟩ := out D (Cardinal.eq.mp (by rw [mk_eq_aleph0, mk_eq_aleph0]))
    exact e.symm.discreteTopology

end TopologyByExample.TorontoSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.TorontoTraces
section _Consolidated_002

/-!
# Traces on the isolated points of a Toronto space

For an infinite Toronto space with isolates, the isolates are dense. Each
permutation of the isolates determines the change in their closure traces
under an embedding onto a full subspace retaining the isolates. Counting
the permutations under GCH forces identical traces at all nonisolated
points of a nondiscrete space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Cardinal Function TopologicalSpace

universe u

namespace TopologyByExample.TorontoTraces

/-- GCH implies the continuum hypothesis. -/
theorem ch (h : Cardinals.GCH.{u}) : continuum.{0} = Cardinal.aleph 1 := by
  apply Cardinal.lift_injective.{u}
  simpa using Cardinals.ch_of_gch h

variable {X : Type u} [TopologicalSpace X]

/-- The isolated points of a space. -/
def iso (X : Type u) [TopologicalSpace X] : Set X := {x | IsOpen ({x} : Set X)}

/-- The trace of closure on sets of isolated points, at one point. -/
def label (x : X) : Set (Set X) := {A | A ⊆ iso X ∧ x ∈ closure A}

private theorem open_iso {A : Set X} (h : A ⊆ iso X) : IsOpen A :=
  isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨{x},singleton_subset_iff.mpr hx,h hx,rfl⟩

private theorem iso_pre {f : X → X} (hf : IsEmbedding f) {x : X}
    (hx : f x ∈ iso X) : x ∈ iso X := by
  have h : IsOpen (f ⁻¹' {f x}) := IsOpen.preimage hf.continuous hx
  rw [show f ⁻¹' {f x} = {x} by ext y; exact hf.injective.eq_iff] at h
  exact h

private theorem iso_image {f : X → X} (hf : IsEmbedding f) (hd : iso X ⊆ range f)
    {x : X} (hx : x ∈ iso X) : f x ∈ iso X ∨ f x ∉ closure (iso X) := by
  obtain ⟨U,hu,he⟩ := hf.isInducing.isOpen_iff.mp hx
  by_cases h : f x ∈ closure (iso X)
  · obtain ⟨z,hz,hi⟩ := mem_closure_iff.mp h U hu
      (show x ∈ f ⁻¹' U by rw [he]; exact rfl)
    obtain ⟨y,rfl⟩ := hd hi
    obtain rfl : y = x := show y ∈ ({x} : Set X) from he ▸ (show y ∈ f ⁻¹' U from hz)
    exact Or.inl hi
  exact Or.inr h

variable [TorontoSpace X]

private theorem chooseMap {A : Set X} (hA : #A = #X) :
    ∃ f : X → X, IsEmbedding f ∧ range f = A := by
  obtain ⟨e⟩ := TorontoSpace.out A (Cardinal.eq.mp hA.symm)
  exact ⟨Subtype.val ∘ e, IsEmbedding.subtypeVal.comp e.isEmbedding,
    by rw [range_comp,e.surjective.range_eq,image_univ,Subtype.range_coe]⟩

private theorem rel_iso (hi : (iso X).Nonempty) {A : Set X} (hA : #A = #X) :
    ∃ x ∈ A, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ A, y ∈ U → y = x := by
  obtain ⟨f,hf,rfl⟩ := chooseMap hA
  obtain ⟨x,hx⟩ := hi
  obtain ⟨U,hu,he⟩ := hf.isInducing.isOpen_iff.mp hx
  refine ⟨f x, mem_range_self _, U, hu, ?_, ?_⟩
  · exact show x ∈ f ⁻¹' U by rw [he]; exact rfl
  rintro _ ⟨y,rfl⟩ hy
  exact congrArg f (show y ∈ ({x} : Set X) from he ▸ (show y ∈ f ⁻¹' U from hy))

/-- In an infinite Toronto space with an isolated point, the isolates are dense. -/
theorem dense_iso [Infinite X] (hi : (iso X).Nonempty) : Dense (iso X) := by
  let A := interior (closure (iso X))
  have hA : #(Aᶜ : Set X) < #X := by
    apply (mk_set_le _).lt_of_ne
    intro he
    obtain ⟨x,hx,U,hu,hxu,hh⟩ := rel_iso hi he
    have hc : U ⊆ closure (iso X) := by
      intro y hy
      by_contra hn
      have he : y = x := hh y (fun h ↦ hn (interior_subset h)) hy
      subst y
      have eq : U ∩ (closure (iso X))ᶜ = {x} := by
        ext z
        exact ⟨fun hz ↦ hh z (fun h ↦ hz.2 (interior_subset h)) hz.1,
          by rintro rfl; exact ⟨hxu,hn⟩⟩
      have ho : IsOpen (U ∩ (closure (iso X))ᶜ) := hu.inter isClosed_closure.isOpen_compl
      rw [eq] at ho
      exact hn (subset_closure (show x ∈ iso X from ho))
    exact hx (mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset (hu.mem_nhds hxu) hc))
  obtain ⟨f,hf,he⟩ := chooseMap (A := A) (by simpa using mk_compl_of_infinite _ hA)
  have hs : iso X ⊆ range f := he.symm ▸ interior_maximal subset_closure (open_iso Subset.rfl)
  intro x
  rw [hf.closure_eq_preimage_closure_image]
  have ht : f x ∈ closure (iso X) := interior_subset (show f x ∈ A from he ▸ mem_range_self x)
  apply closure_mono _ ht
  intro y hy
  obtain ⟨z,rfl⟩ := hs hy
  exact ⟨z,iso_pre hf hy,rfl⟩

private theorem small_iso (h : ¬ DiscreteTopology X) : #(iso X) < #X := by
  apply (mk_set_le _).lt_of_ne
  intro he
  obtain ⟨f,hf,he⟩ := chooseMap he
  apply h
  exact discreteTopology_iff_isOpen_singleton.mpr fun x ↦ iso_pre hf (he ▸ mem_range_self x)

omit [TorontoSpace X] in
private theorem label_iff {f : X → X} (hf : IsEmbedding f) (hd : iso X ⊆ range f)
    (hp : ∀ x, f x ∈ iso X ↔ x ∈ iso X) (x y : X) :
    label (f x) = label (f y) ↔ label x = label y := by
  constructor
  · intro he
    ext A
    by_cases ha : A ⊆ iso X
    · have hb : f '' A ⊆ iso X := by
        rintro _ ⟨a,h,rfl⟩
        exact (hp a).mpr (ha h)
      have h := Set.ext_iff.mp he (f '' A)
      simp only [label,mem_ofPred_eq,hb,true_and] at h
      simp only [label,mem_ofPred_eq,ha,true_and,hf.closure_eq_preimage_closure_image A,
        mem_preimage,h]
    simp [label,ha]
  intro he
  ext A
  by_cases ha : A ⊆ iso X
  · have hb : f ⁻¹' A ⊆ iso X := fun _ h ↦ (hp _).mp (ha h)
    have h := Set.ext_iff.mp he (f ⁻¹' A)
    simp only [label,mem_ofPred_eq,hb,true_and,hf.closure_eq_preimage_closure_image (f ⁻¹' A),
      image_preimage_eq_of_subset (ha.trans hd),mem_preimage] at h
    simp [label,ha,h]
  simp [label,ha]

omit [TorontoSpace X] in
private theorem same_label {f g : X → X} (hf : IsEmbedding f) (hg : IsEmbedding g)
    (hf' : iso X ⊆ range f) (hg' : iso X ⊆ range g)
    (he : ∀ x ∈ iso X, f x = g x) (x : X) : label (f x) = label (g x) := by
  ext A
  by_cases ha : A ⊆ iso X
  · have h : f ⁻¹' A = g ⁻¹' A := by
      ext a
      change f a ∈ A ↔ g a ∈ A
      exact ⟨fun h ↦ (he a (iso_pre hf (ha h))) ▸ (show f a ∈ A from h),
        fun h ↦ (he a (iso_pre hg (ha h))).symm ▸ (show g a ∈ A from h)⟩
    have h' := congrArg (fun s ↦ x ∈ closure s) h
    simp only [hf.closure_eq_preimage_closure_image (f ⁻¹' A),
      hg.closure_eq_preimage_closure_image (g ⁻¹' A),image_preimage_eq_of_subset (ha.trans hf'),
      image_preimage_eq_of_subset (ha.trans hg'),mem_preimage] at h'
    simp [label,ha,h']
  simp [label,ha]

private theorem preserving (hi : Dense (iso X)) {A : Set X} (ha : #A = #X)
    (hA : iso X ⊆ A) :
    ∃ f : X → X, IsEmbedding f ∧ range f = A ∧ ∀ x, f x ∈ iso X ↔ x ∈ iso X := by
  obtain ⟨f,hf,rfl⟩ := chooseMap ha
  exact ⟨f,hf,rfl,fun x ↦ ⟨iso_pre hf, fun h ↦
    (iso_image hf hA h).resolve_right (not_not.mpr (hi _))⟩⟩

/-- If the isolates admit fewer self-maps than there are subsets of the space,
the nonisolated points have strictly fewer distinct labels than the size of the space. -/
theorem few [Infinite X] (hi : Dense (iso X)) (hsize : #(iso X → iso X) < 2 ^ #X) :
    #(label '' (iso X)ᶜ) < #X := by
  classical
  apply (mk_image_le.trans (mk_set_le _)).lt_of_ne
  intro he
  let R := label '' (iso X)ᶜ
  obtain ⟨e⟩ : Nonempty ((X × X) ≃ R) := Cardinal.eq.mp (by
    rw [mk_prod,lift_id,mul_eq_self (aleph0_le_mk X)]
    exact he.symm)
  obtain ⟨a,b,hab⟩ := exists_pair_ne X
  let A (s : Set X) := {x | x ∈ iso X ∨ ∃ z : X, label x = (e (a,z)).val ∨
    (z ∈ s ∧ label x = (e (b,z)).val)}
  have hA (s) : iso X ⊆ A s := fun _ h ↦ Or.inl h
  have hcard (s) : #(A s) = #X := by
    have hex (z : X) : ∃ x : X, x ∈ (iso X)ᶜ ∧ label x = (e (a,z)).val :=
      (e (a,z)).property
    choose p hp using hex
    let f (z : X) : A s := ⟨p z, Or.inr ⟨z,Or.inl (hp z).2⟩⟩
    apply le_antisymm (mk_set_le _)
    apply mk_le_of_injective (f := f)
    intro z w h
    have hh : p z = p w := congrArg Subtype.val h
    exact congrArg Prod.snd (e.injective (Subtype.ext
      ((hp z).2.symm.trans ((congrArg label hh).trans (hp w).2))))
  choose f hf hr hp using fun s ↦ preserving hi (hcard s) (hA s)
  let g (s : Set X) (x : iso X) : iso X := ⟨f s x, (hp s _).mpr x.property⟩
  have mark (s : Set X) (z : X) :
      z ∈ s ↔ ∃ x ∈ (iso X)ᶜ, label (f s x) = (e (b,z)).val := by
    constructor
    · intro hz
      obtain ⟨y,hy,he⟩ := (e (b,z)).property
      have h : y ∈ range (f s) := by
        rw [hr]
        exact Or.inr ⟨z,Or.inr ⟨hz,he⟩⟩
      obtain ⟨x,rfl⟩ := h
      exact ⟨x,fun h ↦ hy ((hp s _).mpr h),he⟩
    rintro ⟨x,hx,he⟩
    have h : f s x ∈ A s := (hr s) ▸ mem_range_self x
    rcases h with h | ⟨w, hw | ⟨hw, he'⟩⟩
    · exact (hx ((hp s _).mp h)).elim
    · exact (hab (congrArg Prod.fst (e.injective (Subtype.ext (hw.symm.trans he))))).elim
    exact (show w = z from congrArg Prod.snd
      (e.injective (Subtype.ext (he'.symm.trans he)))) ▸ hw
  have hg : Injective g := by
    intro s t he
    have h : ∀ x ∈ iso X, f s x = f t x :=
      fun x hx ↦ congrArg Subtype.val (congrFun he ⟨x,hx⟩)
    have hl := same_label (hf s) (hf t) (by rw [hr]; exact hA s) (by rw [hr]; exact hA t) h
    ext z
    rw [mark s,mark t]
    simp_rw [hl]
  have h := (mk_le_of_injective hg).trans_lt hsize
  rw [mk_set] at h
  exact lt_irrefl _ h

private theorem no_unique [Infinite X] (hd : Dense (iso X))
    (hc : #(label '' (iso X)ᶜ) < #X) (x : X) (hx : x ∉ iso X) :
    ∃ y ∉ iso X, label x = label y ∧ x ≠ y := by
  let B := {z : X | z ∉ iso X ∧ ∀ w ∉ iso X, label z = label w → z = w}
  let f (z : B) : label '' (iso X)ᶜ := ⟨label z,mem_image_of_mem _ z.property.1⟩
  have hi : Injective f := fun x y h ↦ Subtype.ext
    (x.property.2 _ y.property.1 (congrArg Subtype.val h))
  obtain ⟨g,hg,he,hp⟩ := preserving hd
    (mk_compl_of_infinite B ((mk_le_of_injective hi).trans_lt hc))
    (fun _ h h' ↦ h'.1 h)
  have hd' : iso X ⊆ range g := by rw [he]; exact fun _ h h' ↦ h'.1 h
  have hn : g x ∉ B := show g x ∈ Bᶜ from he ▸ mem_range_self x
  obtain ⟨z,hz,hz',hz''⟩ : ∃ z ∉ iso X, label (g x) = label z ∧ g x ≠ z := by
    by_contra! h
    exact hn ⟨fun h ↦ hx ((hp x).mp h),h⟩
  have : z ∈ range g := by
    rw [he]
    exact fun h ↦ hz'' (h.2 _ (fun h ↦ hx ((hp x).mp h)) hz'.symm).symm
  obtain ⟨y,rfl⟩ := this
  exact ⟨y,fun h ↦ hz ((hp y).mpr h),(label_iff hg hd' hp x y).mp hz',
    fun h ↦ hz'' (congrArg g h)⟩

/-- A small number of labels forces all nonisolated points to have the same label. -/
theorem uniform [Infinite X] (hd : Dense (iso X))
    (hc : #(label '' (iso X)ᶜ) < #X) {x y : X} (hx : x ∉ iso X) (hy : y ∉ iso X) :
    label x = label y := by
  let B := {z : X | z ∉ iso X ∧ label z = label x ∧ z ≠ x}
  by_cases h : #B = #X
  · let A := B ∪ iso X
    have hA : #A = #X := le_antisymm (mk_set_le _) (h ▸ mk_le_mk_of_subset
      (show B ⊆ A from subset_union_left))
    obtain ⟨f,hf,he,hp⟩ := preserving hd hA subset_union_right
    have hd' : iso X ⊆ range f := by rw [he]; exact subset_union_right
    have common (z : X) (hz : z ∉ iso X) : label (f z) = label x :=
      ((show f z ∈ A from he ▸ mem_range_self z).resolve_right
        (fun h ↦ hz ((hp z).mp h))).2.1
    exact (label_iff hf hd' hp x y).mp ((common _ hx).trans (common _ hy).symm)
  obtain ⟨f,hf,he,hp⟩ := preserving hd (mk_compl_of_infinite B ((mk_set_le B).lt_of_ne h))
    (fun _ h h' ↦ h'.1 h)
  have hd' : iso X ⊆ range f := by rw [he]; exact fun _ h h' ↦ h'.1 h
  have hit : x ∈ range f := by rw [he]; exact fun h ↦ h.2.2 rfl
  obtain ⟨u,rfl⟩ := hit
  obtain ⟨z,hz,hz',hne⟩ := no_unique hd hc u (fun h ↦ hx ((hp u).mpr h))
  have hn : f z ∉ B := show f z ∈ Bᶜ from he ▸ mem_range_self z
  exact (hn ⟨fun h ↦ hz ((hp z).mp h), ((label_iff hf hd' hp _ _).mpr hz').symm,
    fun h ↦ hne (hf.injective h.symm)⟩).elim

private theorem size_gch [Infinite X] (hgch : Cardinals.GCH.{u}) (hn : ¬ DiscreteTopology X) :
    #(iso X → iso X) ≤ #X := by
  rcases finite_or_infinite (iso X) with h|h
  · exact (mk_lt_aleph0_iff.mpr (inferInstance : Finite (iso X → iso X))).le.trans
      (aleph0_le_mk X)
  rw [mk_arrow,lift_id,power_self_eq (aleph0_le_mk _), hgch _ (aleph0_le_mk _)]
  exact Order.succ_le_of_lt (small_iso hn)

/-- Under GCH the common label conclusion holds in every infinite Toronto space
with at least one isolated point. -/
theorem uniform_gch [Infinite X] (hgch : Cardinals.GCH.{u}) (hi : (iso X).Nonempty)
    {x y : X} (hx : x ∉ iso X) (hy : y ∉ iso X) : label x = label y := by
  have hn : ¬ DiscreteTopology X := fun _ ↦ hx (isOpen_discrete _)
  exact uniform (dense_iso hi)
    (few (dense_iso hi) ((size_gch hgch hn).trans_lt (Cardinal.cantor _))) hx hy

private theorem isolated_of_disjoint [Infinite X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hU : U.Nonempty) (hV : V.Nonempty) (hd : Disjoint U V) :
    (iso X).Nonempty := by
  have aux (W : Set X) (ho : IsOpen W) (hn : W.Nonempty) (h : #(Wᶜ : Set X) = #X) :
      (iso X).Nonempty := by
    obtain ⟨x,hx⟩ := hn
    have ha : #(insert x Wᶜ : Set X) = #X :=
      le_antisymm (mk_set_le _) (h ▸ mk_le_mk_of_subset (subset_insert x Wᶜ))
    obtain ⟨f,hf,he⟩ := chooseMap ha
    obtain ⟨z,rfl⟩ := show x ∈ range f by rw [he]; exact mem_insert _ _
    have he' : f ⁻¹' W = {z} := by
      ext y
      constructor
      · intro hy
        have h : f y ∈ insert (f z) Wᶜ := he ▸ mem_range_self y
        exact hf.injective (h.resolve_right fun h ↦ h hy)
      rintro rfl
      exact hx
    exact ⟨z,show IsOpen ({z} : Set X) by rw [← he']; exact ho.preimage hf.continuous⟩
  by_cases h : #(Uᶜ : Set X) = #X
  · exact aux U hu hU h
  have he : #U = #X := by
    simpa using mk_compl_of_infinite Uᶜ ((mk_set_le _).lt_of_ne h)
  exact aux V hv hV (le_antisymm (mk_set_le _)
    (he ▸ mk_le_mk_of_subset (disjoint_left.mp hd : U ⊆ Vᶜ)))

/-- In an infinite Toronto space under GCH, two nonisolated points cannot
have disjoint open neighbourhoods. -/
theorem meet [Infinite X] (hgch : Cardinals.GCH.{u}) {x y : X}
    (hx : x ∉ iso X) (hy : y ∉ iso X) {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hU : x ∈ U) (hV : y ∈ V) : ¬ Disjoint U V := by
  intro hd
  have hi := isolated_of_disjoint hu hv ⟨x,hU⟩ ⟨y,hV⟩ hd
  have hm : U ∩ iso X ∈ label x := by
    refine ⟨inter_subset_right,mem_closure_iff.mpr fun W hw hxw ↦ ?_⟩
    obtain ⟨z,hi,⟨hz,hz'⟩⟩ := (dense_iso hi).exists_mem_open (hw.inter hu) ⟨x,hxw,hU⟩
    exact ⟨z,hz,hz',hi⟩
  rw [uniform_gch hgch hi hx hy] at hm
  obtain ⟨z,hz,hz',_⟩ := mem_closure_iff.mp hm.2 V hv hV
  exact disjoint_left.mp hd hz' hz

/-- Under GCH every Hausdorff Toronto space is discrete. -/
theorem discrete [T2Space X] (hgch : Cardinals.GCH.{u}) : DiscreteTopology X := by
  rcases finite_or_infinite X with _|_
  · infer_instance
  obtain ⟨a,b,h⟩ := exists_pair_ne X
  obtain ⟨U,V,hu,hv,ha,hb,hd⟩ := t2_separation h
  have hi := isolated_of_disjoint hu hv ⟨a,ha⟩ ⟨b,hb⟩ hd
  by_contra hn
  obtain ⟨x,hx⟩ : ∃ x : X, x ∉ iso X :=
    not_forall.mp (fun h ↦ hn (discreteTopology_iff_isOpen_singleton.mpr h))
  obtain ⟨y,hy,_,hne⟩ := no_unique (dense_iso hi)
    (few (dense_iso hi) ((size_gch hgch hn).trans_lt (Cardinal.cantor _))) x hx
  obtain ⟨_,_,hu,hv,ha,hb,hd⟩ := t2_separation hne
  exact meet hgch hx hy hu hv ha hb hd

open ZeroSets

private theorem zero [Infinite X] (hgch : Cardinals.GCH.{u}) {A : Set X} (ha : IsZeroSet A)
    {x y : X} (hx : x ∉ iso X) (hy : y ∉ iso X) (h : x ∈ A) : y ∈ A := by
  obtain ⟨f,hf,rfl⟩ := ha
  by_contra hn
  have hne : f x ≠ f y := fun he ↦ hn (show f y = 0 from he.symm.trans h)
  obtain ⟨_,_,hu,hv,ha,hb,hd⟩ := t2_separation hne
  exact meet hgch hx hy (hu.preimage hf) (hv.preimage hf) ha hb (hd.preimage f)

omit [TorontoSpace X] in
private theorem finite_zero [Finite X] {A : Set X} (ha : IsZeroSet A) : IsOpen A := by
  obtain ⟨f,hf,rfl⟩ := ha
  apply isClosed_compl_iff.mp
  have he : (f ⁻¹' {0})ᶜ = f ⁻¹' (range f \ {0}) := by ext; simp
  rw [he]
  exact (finite_range f).sdiff.isClosed.preimage hf

/-- Under GCH every Toronto space is strongly zero-dimensional. -/
theorem strong (hgch : Cardinals.GCH.{u}) : StronglyZeroDimensionalSpace X := by
  constructor
  intro A B ha hb hd
  by_cases h : IsOpen A
  · exact ⟨A,⟨ha.isClosed,h⟩,Subset.rfl,fun _ hx h ↦ disjoint_left.mp hd h hx⟩
  have : Infinite X := not_finite_iff_infinite.mp fun _ ↦ h (finite_zero ha)
  obtain ⟨x,hx,hx'⟩ := not_subset.mp (fun hs ↦ h (open_iso (A := A) hs))
  have ho : IsOpen B := open_iso fun y hy ↦ by
    by_contra hn
    exact disjoint_left.mp hd (zero hgch ha hx' hn hx) hy
  exact ⟨Bᶜ,(show IsClopen B from ⟨hb.isClosed,ho⟩).compl,
    fun _ hx h ↦ disjoint_left.mp hd hx h,by simp⟩

omit [TorontoSpace X] in
private theorem sub_cozero (hi : IsCozero (iso X)) {S : Set X} (hs : S ⊆ iso X) :
    IsCozero S := by
  classical
  obtain ⟨f,hf,he⟩ := hi
  let g (x : X) := if x ∈ S then f x else 0
  refine ⟨g,continuous_def.mpr ?_,?_⟩
  · intro W hw
    by_cases h : 0 ∈ W
    · have eq : g ⁻¹' W = f ⁻¹' W ∪ (iso X \ S) := by
        ext x
        by_cases hx : x ∈ S
        · simp [g,hx]
        by_cases hi : x ∈ iso X
        · simp [g,hx,hi,h]
        have hz : f x = 0 := show x ∈ f ⁻¹' {0} by rw [he]; exact hi
        simp [g,hx,hz,h]
      rw [eq]
      exact (hw.preimage hf).union (open_iso sdiff_subset)
    apply open_iso
    intro x hx
    by_contra hn
    exact h (by simpa [g,show x ∉ S from fun h ↦ hn (hs h)] using hx)
  ext x
  by_cases h : x ∈ S
  · have hn : f x ≠ 0 := fun hz ↦ (show x ∈ (iso X)ᶜ from he ▸
      (show x ∈ f ⁻¹' {0} from hz)) (hs h)
    simp [g,h,hn]
  simp [g,h]

/-- Under GCH every Toronto space is cozero complemented. -/
theorem cozero (hgch : Cardinals.GCH.{u}) : CozeroComplementedSpace X := by
  constructor
  intro U hu
  by_cases hc : IsClosed U
  · refine ⟨Uᶜ,?_,disjoint_compl_right,by simp⟩
    rw [IsCozero,compl_compl]
    have h : IsClopen U := ⟨hc,hu.isOpen⟩
    refine ⟨Uᶜ.indicator (fun _ ↦ 1), h.compl.continuous_indicator continuous_const, ?_⟩
    ext x
    by_cases hx : x ∈ U <;> simp [hx]
  have : Infinite X := not_finite_iff_infinite.mp fun _ ↦ hc
    (isOpen_compl_iff.mp (finite_zero hu))
  obtain ⟨x,hx,hx'⟩ := not_subset.mp
    (show ¬ closure U ⊆ U from fun h ↦
      hc (closure_eq_iff_isClosed.mp (Subset.antisymm h subset_closure)))
  have hn : x ∉ iso X := by
    intro h
    obtain ⟨_,rfl,hy⟩ := mem_closure_iff.mp hx _ h rfl
    exact hx' hy
  have hs : U ⊆ iso X := fun y hy ↦ by
    by_contra h
    exact (zero hgch hu hn h hx') hy
  have hi : (iso X).Nonempty := by
    obtain ⟨z,_,hz⟩ := mem_closure_iff.mp hx _ isOpen_univ trivial
    exact ⟨z,hs hz⟩
  have hd := dense_iso hi
  have hit (y : X) (hy : y ∉ iso X) : y ∈ closure U := by
    have he : U ∈ label x := ⟨hs,hx⟩
    rw [uniform_gch hgch hi hn hy] at he
    exact he.2
  let A := U ∪ (iso X)ᶜ
  have hcard : #A = #X := le_antisymm (mk_set_le _) (le_trans
    (mk_compl_of_infinite (iso X) (small_iso (fun _ ↦ hn (isOpen_discrete _)))).ge
    (mk_le_mk_of_subset subset_union_right))
  obtain ⟨f,hf,he⟩ := chooseMap hcard
  have hi : f ⁻¹' U = iso X := by
    ext y
    constructor
    · intro h
      exact iso_pre hf (hs h)
    intro h
    have hA : f y ∈ A := he ▸ mem_range_self _
    rcases hA with h'|h'
    · exact h'
    have h' : f y ∈ closure U := hit _ h'
    have hz : y ∈ closure (f ⁻¹' U) := by
      rw [hf.closure_eq_preimage_closure_image,image_preimage_eq_of_subset
        (show U ⊆ range f by rw [he]; exact subset_union_left)]
      exact h'
    obtain ⟨z,hz1,hz2⟩ := mem_closure_iff.mp hz _ h rfl
    exact (show z = y from hz1) ▸ hz2
  have hco := hu.preimage hf.continuous
  rw [hi] at hco
  exact ⟨iso X \ U,sub_cozero hco sdiff_subset,disjoint_sdiff_right,
    hd.mono fun _ h ↦ (em _).imp_right fun he ↦ ⟨h,he⟩⟩

end TopologyByExample.TorontoTraces

end
end _Consolidated_002
