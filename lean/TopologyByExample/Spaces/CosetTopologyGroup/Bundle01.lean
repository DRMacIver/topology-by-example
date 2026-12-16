/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Finsupp.Fintype
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.Index
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.CosetTopologyGroup.Bundle01`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CosetTopologyGroup.Setup
section _Consolidated_001

/-!
# Coset topology Boolean group: the coset-generated topology `τ` on `ι → A`

Generic setup. A *generator family* is a family of continuous surjective-in-pairs homomorphisms
`ell X : (ι → A) →+ A` with `A` discrete. The `ρ`-closed sets are intersections of finite unions of
cosets of the kernels. The `τ`-closed sets are `F ∪ N` with `F` `ρ`-closed and `N` nowhere dense
for the product topology `σ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set
open scoped Pointwise

variable {ι A Gen : Type} [AddCommGroup A] [TopologicalSpace A]

/-- A generator family: homomorphisms `(ι → A) →+ A`, continuous for the product topology `σ`,
any two distinct ones jointly onto `A × A`. -/
structure Setup (ι A Gen : Type) [AddCommGroup A] [TopologicalSpace A] where
  /-- The generator functionals. -/
  ell : Gen → ((ι → A) →+ A)
  cont : ∀ X, Continuous (ell X)
  joint : ∀ X Y, X ≠ Y → Function.Surjective (fun v : ι → A => (ell X v, ell Y v))

/-- The underlying type of the space `X = (G, τ)`; the topology `τ` is the instance. -/
def Tau (_S : Setup ι A Gen) : Type := ι → A

namespace Setup

variable (S : Setup ι A Gen)

instance : AddCommGroup (Tau S) := inferInstanceAs (AddCommGroup (ι → A))

/-- The coset `c + ker (ell X)`, as a set in `ι → A`. -/
def coset (X : Gen) (c : ι → A) : Set (ι → A) := {v | S.ell X (v + c) = 0}

/-- Basic ρ-closed sets: finite unions of cosets of generators. -/
def IsBasic (s : Set (ι → A)) : Prop :=
  ∃ T : Finset (Gen × (ι → A)), s = ⋃ p ∈ T, S.coset p.1 p.2

/-- ρ-closed sets: intersections of (possibly empty) families of basic ρ-closed sets. -/
def IsRho (s : Set (ι → A)) : Prop :=
  ∃ B : Set (Set (ι → A)), (∀ b ∈ B, S.IsBasic b) ∧ s = ⋂₀ B

/-- τ-closed sets: `F ∪ N` with `F` ρ-closed and `N` σ-nowhere dense (σ = product topology). -/
def IsTauClosed (s : Set (ι → A)) : Prop :=
  ∃ F N : Set (ι → A), S.IsRho F ∧ IsNowhereDense N ∧ s = F ∪ N

theorem IsBasic.union {s t : Set (ι → A)} (hs : S.IsBasic s) (ht : S.IsBasic t) :
    S.IsBasic (s ∪ t) := by
  classical
  obtain ⟨T, rfl⟩ := hs
  obtain ⟨T', rfl⟩ := ht
  exact ⟨T ∪ T', by rw [Finset.set_biUnion_union]⟩

/-- A set is ρ-closed iff it is the intersection of its basic ρ-closed supersets. -/
theorem isRho_iff {s : Set (ι → A)} : S.IsRho s ↔ s = ⋂₀ {b | S.IsBasic b ∧ s ⊆ b} := by
  constructor
  · rintro ⟨B, hB, rfl⟩
    refine Subset.antisymm (fun x hx b hb => hb.2 hx) (fun x hx b hb => ?_)
    exact hx b ⟨hB b hb, sInter_subset_of_mem hb⟩
  · intro h
    exact ⟨{b | S.IsBasic b ∧ s ⊆ b}, fun _ hb => hb.1, h⟩

theorem IsRho.empty : S.IsRho ∅ :=
  ⟨{∅}, fun b hb => ⟨∅, by rw [mem_singleton_iff.1 hb]; simp⟩, by simp⟩

theorem IsRho.univ : S.IsRho univ := ⟨∅, by simp, by simp⟩

theorem IsRho.union {s t : Set (ι → A)} (hs : S.IsRho s) (ht : S.IsRho t) :
    S.IsRho (s ∪ t) := by
  obtain ⟨B, hB, rfl⟩ := hs
  obtain ⟨B', hB', rfl⟩ := ht
  refine ⟨(fun p => p.1 ∪ p.2) '' (B ×ˢ B'), ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact (hB _ hp.1).union S (hB' _ hp.2)
  · rw [sInter_union_sInter, sInter_image]

theorem IsRho.sInter {C : Set (Set (ι → A))} (h : ∀ s ∈ C, S.IsRho s) : S.IsRho (⋂₀ C) := by
  refine ⟨{b | S.IsBasic b ∧ ∃ s ∈ C, s ⊆ b}, fun b hb => hb.1, ?_⟩
  refine Subset.antisymm ?_ ?_
  · rintro x hx b ⟨-, s, hs, hsb⟩
    exact hsb (hx s hs)
  · intro x hx s hs
    rw [(S.isRho_iff).1 (h s hs)]
    exact fun b hb => hx b ⟨hb.1, s, hs, hb.2⟩

omit [AddCommGroup A] in
/-- Lemma 3.1: nowhere density is local for the product topology. -/
theorem nwd_local {M : Set (ι → A)} {J : Type} (U : J → Set (ι → A))
    (hU : ∀ j, IsOpen (U j)) (hcov : M ⊆ ⋃ j, U j) (h : ∀ j, IsNowhereDense (M ∩ U j)) :
    IsNowhereDense M := by
  rw [IsNowhereDense, eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨m, hmW, hmM⟩ : (interior (closure M) ∩ M).Nonempty :=
    mem_closure_iff.1 (interior_subset hx) _ isOpen_interior hx
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov hmM)
  have hsub : interior (closure M) ∩ U j ⊆ closure (M ∩ U j) := by
    intro y hy
    have := (hU j).inter_closure ⟨hy.2, interior_subset hy.1⟩
    rwa [inter_comm] at this
  have hm : m ∈ interior (closure (M ∩ U j)) :=
    interior_maximal hsub (isOpen_interior.inter (hU j)) ⟨hmW, hj⟩
  rw [h j] at hm
  exact hm

theorem IsTauClosed.empty : S.IsTauClosed ∅ :=
  ⟨∅, ∅, IsRho.empty S, isNowhereDense_empty, by simp⟩
theorem IsTauClosed.univ : S.IsTauClosed univ :=
  ⟨Set.univ, ∅, IsRho.univ S, isNowhereDense_empty, by simp⟩
theorem IsTauClosed.union {s t : Set (ι → A)} (hs : S.IsTauClosed s) (ht : S.IsTauClosed t) :
    S.IsTauClosed (s ∪ t) := by
  obtain ⟨F, N, hF, hN, rfl⟩ := hs
  obtain ⟨F', N', hF', hN', rfl⟩ := ht
  exact ⟨F ∪ F', N ∪ N', hF.union S hF', hN.union hN', union_union_union_comm _ _ _ _⟩
theorem coset_preimage_add (g : ι → A) (X : Gen) (c : ι → A) :
    (· + g) ⁻¹' S.coset X c = S.coset X (g + c) := by
  ext v
  simp [coset, add_assoc]

theorem IsBasic.preimage_add (g : ι → A) {s : Set (ι → A)} (h : S.IsBasic s) :
    S.IsBasic ((· + g) ⁻¹' s) := by
  classical
  obtain ⟨T, rfl⟩ := h
  refine ⟨T.image (fun p => (p.1, g + p.2)), ?_⟩
  simp only [preimage_iUnion, coset_preimage_add, Finset.set_biUnion_finset_image]

theorem IsRho.preimage_add (g : ι → A) {s : Set (ι → A)} (h : S.IsRho s) :
    S.IsRho ((· + g) ⁻¹' s) := by
  obtain ⟨B, hB, rfl⟩ := h
  refine ⟨(fun b => (· + g) ⁻¹' b) '' B, ?_, ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact (hB b hb).preimage_add S g
  · rw [preimage_sInter, sInter_image]

theorem ell_surjective [Nontrivial Gen] (X : Gen) : Function.Surjective (S.ell X) := by
  obtain ⟨Y, hY⟩ := exists_ne X
  intro a
  obtain ⟨v, hv⟩ := S.joint X Y hY.symm (a, 0)
  exact ⟨v, congrArg Prod.fst hv⟩

theorem coset_eq_vadd (X : Gen) (c : ι → A) :
    S.coset X c = (-c) +ᵥ ((S.ell X).ker : Set (ι → A)) := by
  ext v
  rw [mem_leftAddCoset_iff, neg_neg]
  simp [coset, add_comm]

/-- Lemma 3.3(a): every subset of a nowhere dense set is τ-closed. -/
theorem isTauClosed_of_subset_nwd {N M : Set (ι → A)} (hN : IsNowhereDense N) (h : M ⊆ N) :
    S.IsTauClosed M :=
  ⟨∅, M, IsRho.empty S, hN.mono h, by simp⟩

variable [DiscreteTopology A]

theorem isClosed_coset (X : Gen) (c : ι → A) : IsClosed (S.coset X c) :=
  (isClosed_discrete ({0} : Set A)).preimage ((S.cont X).comp (continuous_id.add continuous_const))

theorem IsBasic.isClosed {s : Set (ι → A)} (h : S.IsBasic s) : IsClosed s := by
  obtain ⟨T, rfl⟩ := h
  exact isClosed_biUnion_finset fun p _ => S.isClosed_coset p.1 p.2

theorem IsRho.isClosed {s : Set (ι → A)} (h : S.IsRho s) : IsClosed s := by
  obtain ⟨B, hB, rfl⟩ := h
  exact isClosed_sInter fun b hb => (hB b hb).isClosed S

theorem IsTauClosed.sInter {C : Set (Set (ι → A))} (h : ∀ s ∈ C, S.IsTauClosed s) :
    S.IsTauClosed (⋂₀ C) := by
  choose! F N hF hN hs using h
  have hF' : S.IsRho (⋂₀ (F '' C)) := IsRho.sInter S (by
    rintro _ ⟨s, hs, rfl⟩
    exact hF s hs)
  have hsub : ⋂₀ (F '' C) ⊆ ⋂₀ C := fun x hx s hsC => by
    rw [hs s hsC]
    exact Or.inl (hx _ ⟨s, hsC, rfl⟩)
  refine ⟨_, ⋂₀ C \ ⋂₀ (F '' C), hF', ?_, (union_sdiff_cancel hsub).symm⟩
  refine nwd_local (J := C) (fun s => (F s)ᶜ) (fun s => ((hF s s.property).isClosed S).isOpen_compl)
    ?_ ?_
  · rintro x ⟨hxC, hxF⟩
    simp only [sInter_image, mem_iInter, not_forall] at hxF
    obtain ⟨s, hsC, hxs⟩ := hxF
    exact mem_iUnion.2 ⟨⟨s, hsC⟩, hxs⟩
  · rintro ⟨s, hsC⟩
    refine (hN s hsC).mono ?_
    rintro x ⟨⟨hxC, -⟩, hxF⟩
    have hx := hxC s hsC
    rw [hs s hsC] at hx
    exact hx.resolve_left hxF

/-- The topology `τ`. -/
@[instance_reducible]
def tauTopology : TopologicalSpace (ι → A) :=
  TopologicalSpace.ofClosed {s | S.IsTauClosed s} (IsTauClosed.empty S)
    (fun _ hC => IsTauClosed.sInter S hC) (fun _ hs _ ht => IsTauClosed.union S hs ht)

instance : TopologicalSpace (Tau S) := S.tauTopology

theorem isClosed_tau_iff {s : Set (Tau S)} : IsClosed s ↔ S.IsTauClosed (s : Set (ι → A)) := by
  rw [← isOpen_compl_iff]
  exact iff_of_eq (congrArg S.IsTauClosed (compl_compl (s : Set (ι → A))))

theorem IsTauClosed.preimage_add (g : ι → A) {s : Set (ι → A)} (h : S.IsTauClosed s) :
    S.IsTauClosed ((· + g) ⁻¹' s) := by
  obtain ⟨F, N, hF, hN, rfl⟩ := h
  refine ⟨_, _, hF.preimage_add S g, ?_, preimage_union⟩
  have := (Homeomorph.addRight (-g)).isInducing.isNowhereDense_image hN
  rwa [Homeomorph.coe_addRight, image_add_right, neg_neg] at this

theorem continuous_add_right_tau (g : Tau S) : Continuous (fun v : Tau S => v + g) :=
  continuous_iff_isClosed.2 fun _ hs =>
    (S.isClosed_tau_iff).2 (IsTauClosed.preimage_add S (g : ι → A) ((S.isClosed_tau_iff).1 hs))

/-- Translation by `g` is a homeomorphism of `(G, τ)`. -/
def translate (g : Tau S) : Tau S ≃ₜ Tau S where
  toEquiv := Equiv.addRight g
  continuous_toFun := S.continuous_add_right_tau g
  continuous_invFun := by
    simpa [sub_eq_add_neg] using S.continuous_add_right_tau (-g)

theorem translate_apply (g : Tau S) (v : Tau S) : S.translate g v = v + g := rfl

omit [AddCommGroup A] [DiscreteTopology A] in
/-- In `ι → A` with `ι` infinite and `A` nontrivial discrete, no singleton is open. -/
theorem not_isOpen_singleton [Infinite ι] [Nontrivial A] (d : ι → A) :
    ¬ IsOpen ({d} : Set (ι → A)) := by
  classical
  intro h
  have hd : ({d} : Set (ι → A)) ∈ nhds d := h.mem_nhds rfl
  rw [nhds_pi, Filter.mem_pi'] at hd
  obtain ⟨I, t, ht, hsub⟩ := hd
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset I
  obtain ⟨a, ha⟩ := exists_ne (d i)
  have hmem : Function.update d i a ∈ ({d} : Set (ι → A)) := by
    refine hsub fun j hj => ?_
    have hji : j ≠ i := fun e => hi (e ▸ hj)
    rw [Function.update_of_ne hji]
    exact mem_of_mem_nhds (ht j)
  have := congrFun (mem_singleton_iff.1 hmem) i
  rw [Function.update_self] at this
  exact ha this

omit [AddCommGroup A] in
/-- Lemma 3.3(b): σ-discrete sets are nowhere dense (needs no isolated points). -/
theorem nwd_of_discrete [Infinite ι] [Nontrivial A] {D : Set (ι → A)}
    (hD : DiscreteTopology D) : IsNowhereDense D := by
  rw [IsNowhereDense, eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨d, hdW, hdD⟩ : (interior (closure D) ∩ D).Nonempty :=
    mem_closure_iff.1 (interior_subset hx) _ isOpen_interior hx
  obtain ⟨U, hU, hUD⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨d, hdD⟩} : Set D))
  have hdU : d ∈ U := by
    have : (⟨d, hdD⟩ : D) ∈ Subtype.val ⁻¹' U := by rw [hUD]; rfl
    exact this
  have hDU : D ∩ U ⊆ {d} := by
    rintro y ⟨hyD, hyU⟩
    have : (⟨y, hyD⟩ : D) ∈ Subtype.val ⁻¹' U := hyU
    rw [hUD] at this
    exact congrArg Subtype.val this
  have hW : interior (closure D) ∩ U = {d} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.2 ⟨hdW, hdU⟩)
    intro y hy
    have := hU.inter_closure ⟨hy.2, interior_subset hy.1⟩
    rw [inter_comm] at this
    exact (closure_mono hDU).trans (closure_singleton).subset this
  exact not_isOpen_singleton d (hW ▸ isOpen_interior.inter hU)

omit [DiscreteTopology A] in
/-- Lemma 3.3(d) (Neumann): no finite union of generator cosets is everything. Needs ≥ 2 generators
and `A` infinite. -/
theorem finite_union_coset_ne_univ [Infinite A] [Nontrivial Gen] (T : Finset (Gen × (ι → A))) :
    (⋃ p ∈ T, S.coset p.1 p.2) ≠ univ := by
  intro h
  simp only [coset_eq_vadd] at h
  obtain ⟨p, -, hp⟩ := AddSubgroup.exists_finiteIndex_of_leftCoset_cover
    (H := fun p : Gen × (ι → A) => (S.ell p.1).ker) (g := fun p => -p.2) h
  apply hp.index_ne_zero
  rw [AddSubgroup.index_ker, AddMonoidHom.range_eq_top.2 (S.ell_surjective p.1)]
  simp [Nat.card_eq_zero_of_infinite]

end Setup

end TopologyByExample.CosetTopologyGroup

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CosetTopologyGroup.Basic
section _Consolidated_002

/-!
# Coset topology Boolean group: elementary properties of `τ`

T1, hyperconnected (so not T2), every compact set finite (so not compact), separable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set

variable {ι A Gen : Type} [AddCommGroup A] [TopologicalSpace A] [DiscreteTopology A]
  (S : Setup ι A Gen)

namespace Setup

omit [AddCommGroup A] [DiscreteTopology A] in
/-- A σ-open set contained in a σ-nowhere dense set is empty. -/
theorem eq_empty_of_isOpen_subset_nwd {U N : Set (ι → A)} (hU : IsOpen U)
    (hN : IsNowhereDense N) (h : U ⊆ N) : U = ∅ :=
  subset_empty_iff.1 <| (hN : interior (closure N) = ∅) ▸
    interior_maximal (h.trans subset_closure) hU

omit [DiscreteTopology A] in
/-- A basic ρ-closed set is not everything. -/
theorem IsBasic.ne_univ [Infinite A] [Nontrivial Gen] {C : Set (ι → A)} (hC : S.IsBasic C) :
    C ≠ univ := by
  obtain ⟨T, rfl⟩ := hC
  exact S.finite_union_coset_ne_univ T

omit [DiscreteTopology A] in
/-- A proper τ-closed set is contained in `C ∪ N` with `C` basic ρ-closed and `N` nowhere
dense. -/
theorem exists_basic_of_isTauClosed {s : Set (ι → A)} (hs : S.IsTauClosed s) (hne : s ≠ univ) :
    ∃ C N : Set (ι → A), S.IsBasic C ∧ IsNowhereDense N ∧ s ⊆ C ∪ N := by
  obtain ⟨F, N, ⟨B, hB, rfl⟩, hN, rfl⟩ := hs
  rcases B.eq_empty_or_nonempty with hB0 | ⟨b, hb⟩
  · subst hB0
    exact absurd (by simp) hne
  · exact ⟨b, N, hB b hb, hN, union_subset_union_left _ (sInter_subset_of_mem hb)⟩

theorem t1 [Infinite ι] [Nontrivial A] : T1Space (Tau S) := by
  refine ⟨fun v => (S.isClosed_tau_iff).2 ?_⟩
  have : DiscreteTopology ({v} : Set (ι → A)) := (subsingleton_singleton).isDiscrete.to_subtype
  exact S.isTauClosed_of_subset_nwd (nwd_of_discrete this) subset_rfl

/-- Any two nonempty τ-open sets meet (Neumann). -/
@[nolint unusedArguments]
theorem hyperconnected [Infinite ι] [Nontrivial A] [Infinite A] [Nontrivial Gen]
    {U V : Set (Tau S)} (hU : IsOpen U) (hV : IsOpen V) (hU' : U.Nonempty) (hV' : V.Nonempty) :
    (U ∩ V).Nonempty := by
  classical
  by_contra hUV
  rw [not_nonempty_iff_eq_empty] at hUV
  have key : ∀ W : Set (Tau S), IsOpen W → W.Nonempty → ∃ C N : Set (ι → A),
      S.IsBasic C ∧ IsNowhereDense N ∧ (Wᶜ : Set (ι → A)) ⊆ C ∪ N := by
    intro W hW hW'
    refine S.exists_basic_of_isTauClosed ((S.isClosed_tau_iff).1 hW.isClosed_compl) ?_
    intro h
    obtain ⟨w, hw⟩ := hW'
    exact (show w ∈ (Wᶜ : Set (Tau S)) from h ▸ mem_univ w) hw
  obtain ⟨C₁, N₁, hC₁, hN₁, h₁⟩ := key U hU hU'
  obtain ⟨C₂, N₂, hC₂, hN₂, h₂⟩ := key V hV hV'
  apply (hC₁.union S hC₂).ne_univ S
  have hcl : IsClosed (C₁ ∪ C₂) := (hC₁.union S hC₂).isClosed S
  have hsub : (C₁ ∪ C₂)ᶜ ⊆ N₁ ∪ N₂ := by
    intro x hx
    simp only [mem_compl_iff, mem_union, not_or] at hx
    by_cases hxU : (x : Tau S) ∈ U
    · have hxV : (x : Tau S) ∉ V := fun hxV =>
        (show x ∈ (∅ : Set (Tau S)) from hUV ▸ ⟨hxU, hxV⟩)
      rcases h₂ hxV with h | h
      · exact absurd h hx.2
      · exact Or.inr h
    · rcases h₁ hxU with h | h
      · exact absurd h hx.1
      · exact Or.inl h
  have := eq_empty_of_isOpen_subset_nwd hcl.isOpen_compl (hN₁.union hN₂) hsub
  exact compl_empty_iff.1 this

theorem not_t2 [Infinite ι] [Nontrivial A] [Infinite A] [Nontrivial Gen] : ¬ T2Space (Tau S) := by
  intro h
  have : Nontrivial (Tau S) := inferInstanceAs (Nontrivial (ι → A))
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (Tau S)
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
  exact (S.hyperconnected hU hV ⟨x, hxU⟩ ⟨y, hyV⟩).ne_empty hUV.inter_eq

/-- Every τ-compact set is finite. -/
theorem finite_of_isCompact [Infinite ι] [Nontrivial A] {K : Set (Tau S)} (hK : IsCompact K) :
    K.Finite := by
  by_contra hKi
  let K' : Set (ι → A) := K
  have : Infinite K' := (Set.infinite_coe_iff.2 hKi)
  obtain ⟨s, hsi, hsd⟩ := exists_infinite_discreteTopology K'
  let D : Set (ι → A) := Subtype.val '' s
  have hDd : IsDiscrete D :=
    (isDiscrete_iff_discreteTopology.2 hsd).image Topology.IsInducing.subtypeVal
  have hDn : IsNowhereDense D := nwd_of_discrete hDd.to_subtype
  have hDi : D.Infinite := hsi.image Subtype.val_injective.injOn
  let DT : Set (Tau S) := D
  have hclosed : ∀ t ⊆ DT, IsClosed t := fun t ht =>
    (S.isClosed_tau_iff).2 (S.isTauClosed_of_subset_nwd hDn ht)
  have hDK : DT ⊆ K := by
    rintro _ ⟨x, -, rfl⟩
    exact x.property
  have hDc : IsCompact DT := hK.of_isClosed_subset (hclosed _ subset_rfl) hDK
  have hDd' : IsDiscrete DT :=
    isDiscrete_iff_forall_mem_exists_isClosed.2 fun t ht =>
      ⟨t, hclosed t ht, inter_eq_left.2 ht⟩
  exact hDi (hDc.finite hDd')

theorem not_compactSpace [Infinite ι] [Nontrivial A] : ¬ CompactSpace (Tau S) := by
  intro h
  have hf := S.finite_of_isCompact (isCompact_univ (X := Tau S))
  have : Infinite (ι → A) := inferInstance
  exact (Set.infinite_univ (α := ι → A)) hf

/-- A countable τ-dense subset exists (when `ι`, `A` are countable). -/
theorem exists_countable_dense [Countable ι] [Countable A] [Infinite A] [Nontrivial Gen] :
    ∃ D : Set (Tau S), D.Countable ∧ Dense D := by
  obtain ⟨Q, hQc, hQd⟩ := TopologicalSpace.exists_countable_dense (ι → A)
  let Q' : Set (Tau S) := Q
  refine ⟨Q', hQc, ?_⟩
  rw [dense_iff_inter_open]
  intro U hU hU'
  obtain ⟨C, N, hC, hN, hsub⟩ := S.exists_basic_of_isTauClosed
    ((S.isClosed_tau_iff).1 hU.isClosed_compl) (by
      intro h
      obtain ⟨w, hw⟩ := hU'
      exact (show w ∈ (Uᶜ : Set (Tau S)) from h ▸ mem_univ w) hw)
  have hW : IsOpen ((C ∪ closure N)ᶜ : Set (ι → A)) :=
    ((hC.isClosed S).union isClosed_closure).isOpen_compl
  have hWne : ((C ∪ closure N)ᶜ : Set (ι → A)).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    apply hC.ne_univ S
    have h' : (Cᶜ : Set (ι → A)) ⊆ closure N := by
      intro x hx
      have : x ∈ C ∪ closure N := h ▸ mem_univ x
      exact this.resolve_left hx
    have := eq_empty_of_isOpen_subset_nwd (hC.isClosed S).isOpen_compl hN.closure h'
    exact compl_empty_iff.1 this
  obtain ⟨q, hqW, hqQ⟩ := hQd.inter_open_nonempty _ hW hWne
  refine ⟨q, ?_, hqQ⟩
  by_contra hqU
  have := hsub (show q ∈ ((Uᶜ : Set (Tau S)) : Set (ι → A)) from hqU)
  simp only [mem_compl_iff, mem_union, not_or] at hqW
  rcases this with h | h
  · exact hqW.1 h
  · exact hqW.2 (subset_closure h)

end Setup

end TopologyByExample.CosetTopologyGroup

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CosetTopologyGroup.Conjuncts
section _Consolidated_003

/-!
# Coset topology Boolean group: the ten conjuncts from "every homeomorphism is a translation"

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set TopologyByExample

variable {ι A Gen : Type} [AddCommGroup A] [TopologicalSpace A] [DiscreteTopology A]
  (S : Setup ι A Gen)

namespace Setup

/-- Hypothesis bundle: every homeomorphism of `Tau S` is a translation, and `A` is Boolean. -/
structure Rigid : Prop where
  boolean : ∀ a : A, a + a = 0
  translation : ∀ f : Tau S ≃ₜ Tau S, ∃ g : Tau S, ∀ v : Tau S, f v = v + g

variable {S}

/-- In a Boolean group every element is its own inverse. -/
theorem Rigid.add_self (h : S.Rigid) (g : Tau S) : g + g = 0 :=
  funext fun i => h.boolean (g i)

/-- Under rigidity every homeomorphism is the translation by its value at `0`. -/
theorem Rigid.eq_translate (h : S.Rigid) (f : Tau S ≃ₜ Tau S) : f = S.translate (f 0) := by
  obtain ⟨g, hg⟩ := h.translation f
  ext v
  rw [translate_apply, hg, hg 0, zero_add]

/-- Under rigidity every homeomorphism is an involution. -/
theorem Rigid.apply_apply (h : S.Rigid) (f : Tau S ≃ₜ Tau S) (v : Tau S) : f (f v) = v := by
  rw [h.eq_translate f]
  simp only [translate_apply, add_assoc, h.add_self, add_zero]

variable (S)

omit [DiscreteTopology A] in
/-- `Tau S` is uncountable when `ι` is infinite and `A` nontrivial. -/
theorem not_countable_tau [Infinite ι] [Nontrivial A] : ¬ Countable (Tau S) := by
  intro hc
  have h1 : Cardinal.mk (ι → A) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hc
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id] at h1
  have h2 : Cardinal.aleph0 < Cardinal.mk A ^ Cardinal.aleph0 :=
    Cardinal.cantor' _ (Cardinal.one_lt_iff_nontrivial.2 inferInstance)
  have h3 : Cardinal.mk A ^ Cardinal.aleph0 ≤ Cardinal.mk A ^ Cardinal.mk ι :=
    Cardinal.power_le_power_left (Cardinal.mk_ne_zero A) (Cardinal.aleph0_le_mk ι)
  exact absurd (h2.trans_le (h3.trans h1)) (lt_irrefl _)

variable {S}

/-- The translations form an injective family. -/
theorem translate_injective : Function.Injective S.translate := by
  intro g g' hgg
  have := congrArg (fun f : Tau S ≃ₜ Tau S => f 0) hgg
  simpa [translate_apply] using this

theorem uniquelyHomogeneous (h : S.Rigid) : UniquelyHomogeneousSpace (Tau S) := by
  refine ⟨fun x y => ⟨S.translate (y - x), by
    change S.translate (y - x) x = y
    rw [translate_apply, add_sub_cancel], ?_⟩⟩
  intro f hf
  rw [h.eq_translate f]
  congr 1
  obtain ⟨g, hg⟩ := h.translation f
  rw [hg] at hf
  rw [hg, zero_add, ← hf, add_sub_cancel_left]

theorem notCountableHomeo [Infinite ι] [Nontrivial A] (_h : S.Rigid) :
    ¬ CountableHomeomorphismGroup (Tau S) := by
  rintro ⟨hc⟩
  exact not_countable_tau S translate_injective.countable

theorem abelian (h : S.Rigid) : AbelianHomeomorphismGroup (Tau S) := by
  refine ⟨fun f g => ?_⟩
  ext v
  rw [h.eq_translate f, h.eq_translate g]
  simp only [Homeomorph.trans_apply, translate_apply, add_right_comm]

theorem torsion (h : S.Rigid) : TorsionHomeomorphismGroup (Tau S) := by
  refine ⟨fun f => ⟨2, two_pos, funext fun v => ?_⟩⟩
  simp only [Function.iterate_succ, Function.iterate_zero, Function.comp_apply, id_eq]
  exact h.apply_apply f v

theorem bihomogeneous (h : S.Rigid) : BihomogeneousSpace (Tau S) := by
  refine ⟨fun x y => ⟨S.translate (x + y), ?_, ?_⟩⟩
  · rw [translate_apply, ← add_assoc, h.add_self, zero_add]
  · rw [translate_apply, add_comm x y, ← add_assoc, h.add_self, zero_add]

/-- Evaluation at `0` is continuous for the compact-open topology. -/
theorem continuous_eval_zero :
    letI : TopologicalSpace (Tau S ≃ₜ Tau S) := compactOpenHomeoTopology (Tau S)
    Continuous fun f : Tau S ≃ₜ Tau S => f 0 := by
  let _ : TopologicalSpace (Tau S ≃ₜ Tau S) := compactOpenHomeoTopology (Tau S)
  have hc : Continuous (Homeomorph.toContinuousMap : (Tau S ≃ₜ Tau S) → C(Tau S, Tau S)) :=
    continuous_induced_dom
  exact (continuous_eval_const (F := C(Tau S, Tau S)) (0 : Tau S)).comp hc

variable [Infinite ι] [Nontrivial A]

/-- Translation `g ↦ translate g` is continuous from `Tau S` to the compact-open topology. -/
theorem continuous_translate_compactOpen :
    letI : TopologicalSpace (Tau S ≃ₜ Tau S) := compactOpenHomeoTopology (Tau S)
    Continuous S.translate := by
  let _ : TopologicalSpace (Tau S ≃ₜ Tau S) := compactOpenHomeoTopology (Tau S)
  refine continuous_induced_rng.2 (ContinuousMap.continuous_compactOpen.2 ?_)
  intro K hK U hU
  have hKf : K.Finite := finite_of_isCompact S hK
  have : {g : Tau S | MapsTo ((S.translate g).toContinuousMap) K U} =
      ⋂ k ∈ K, (S.translate k) ⁻¹' U := by
    ext g
    simp only [mem_ofPred_eq, MapsTo, mem_iInter, mem_preimage]
    refine forall₂_congr fun k _ => ?_
    change S.translate g k ∈ U ↔ S.translate k g ∈ U
    rw [translate_apply, translate_apply, add_comm]
  simp only [Function.comp_def]
  rw [this]
  exact hKf.isOpen_biInter fun k _ => hU.preimage (S.translate k).continuous

/-- Compact-open topology on `Homeo` is τ since compacta are finite; composition = addition
cannot be continuous since τ is not Hausdorff. -/
theorem not_compactOpenHomeoGroup [Infinite A] [Nontrivial Gen] (h : S.Rigid) :
    ¬ CompactOpenHomeoGroup (Tau S) := by
  intro hG
  let _ : TopologicalSpace (Tau S ≃ₜ Tau S) := compactOpenHomeoTopology (Tau S)
  have hc : Continuous (fun p : (Tau S ≃ₜ Tau S) × (Tau S ≃ₜ Tau S) ↦ p.1.trans p.2) :=
    hG.continuous_comp
  have hadd : Continuous fun p : Tau S × Tau S => p.1 + p.2 := by
    have := continuous_eval_zero.comp (hc.comp
      ((continuous_translate_compactOpen.comp continuous_fst).prodMk
        (continuous_translate_compactOpen.comp continuous_snd)))
    convert this using 2 with p
    simp [translate_apply]
  have := t1 S
  apply not_t2 S
  rw [t2_iff_isClosed_diagonal]
  have : Set.diagonal (Tau S) = (fun p : Tau S × Tau S => p.1 + p.2) ⁻¹' {0} := by
    ext ⟨a, b⟩
    simp only [mem_diagonal_iff, mem_preimage, mem_singleton_iff]
    constructor
    · rintro rfl; exact h.add_self a
    · intro hab
      calc a = a + (b + b) := by rw [h.add_self, add_zero]
        _ = (a + b) + b := (add_assoc _ _ _).symm
        _ = b := by rw [hab, zero_add]
  rw [this]
  exact isClosed_singleton.preimage hadd

theorem not_cdh [Infinite A] [Nontrivial Gen] [Countable ι] [Countable A] (h : S.Rigid) :
    ¬ CountableDenseHomogeneousSpace (Tau S) := by
  rintro ⟨hcdh⟩
  obtain ⟨Q, hQc, hQd⟩ := exists_countable_dense S
  obtain ⟨x, hx⟩ : ∃ x, x ∉ Q := by
    by_contra! hall
    exact not_countable_tau S (Set.countable_univ_iff.1 (by
      rwa [eq_univ_of_forall hall] at hQc))
  obtain ⟨f, hf⟩ := hcdh Q (insert x Q) hQc hQd (hQc.insert x)
    (hQd.mono (subset_insert x Q))
  apply hx
  have hff : f '' (f '' Q) = Q := by
    rw [image_image]
    simp [h.apply_apply f]
  rw [← hff, hf]
  exact image_mono (subset_insert x Q) (hf ▸ mem_insert x Q)

end Setup

end TopologyByExample.CosetTopologyGroup

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CosetTopologyGroup.Graph
section _Consolidated_004

/-!
# Coset topology Boolean group: labelled graphs and their generator families

Vertices are `ℕ`, the `k`-th edge is `edge k = (a_k, b_k)` with an additive automorphism
`lab k` of `A`. Generators: `inl i` with functional `v ↦ v i`, and `inr k` with functional
`v ↦ v a_k + lab k (v b_k)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set

variable {A : Type} [AddCommGroup A]

/-- A labelled graph on vertex set `ℕ`: simple, loopless, triangle-free, locally finite, all
degrees at least 2. -/
structure LGraph (A : Type) [AddCommGroup A] where
  /-- The `k`-th edge `(a_k, b_k)`. -/
  edge : ℕ → ℕ × ℕ
  /-- The label of the `k`-th edge. -/
  lab : ℕ → (A ≃+ A)
  ne : ∀ k, (edge k).1 ≠ (edge k).2
  simple : ∀ k l, ({(edge k).1, (edge k).2} : Set ℕ) = {(edge l).1, (edge l).2} → k = l
  trifree : ∀ a b c : ℕ, (∃ k, edge k = (a, b) ∨ edge k = (b, a)) →
    (∃ k, edge k = (b, c) ∨ edge k = (c, b)) →
    (∃ k, edge k = (a, c) ∨ edge k = (c, a)) → False
  locfin : ∀ i : ℕ, {j : ℕ | ∃ k, edge k = (i, j) ∨ edge k = (j, i)}.Finite
  deg2 : ∀ i : ℕ, ∃ j l : ℕ, j ≠ l ∧ (∃ k, edge k = (i, j) ∨ edge k = (j, i)) ∧
    (∃ k, edge k = (i, l) ∨ edge k = (l, i))

namespace LGraph

variable (L : LGraph A)

/-- Adjacency. -/
def Adj (a b : ℕ) : Prop := ∃ k, L.edge k = (a, b) ∨ L.edge k = (b, a)

/-- The generator functionals. -/
def ell : ℕ ⊕ ℕ → ((ℕ → A) →+ A)
  | .inl i => Pi.evalAddMonoidHom (fun _ : ℕ => A) i
  | .inr k => Pi.evalAddMonoidHom (fun _ : ℕ => A) (L.edge k).1 +
      (L.lab k : A →+ A).comp (Pi.evalAddMonoidHom (fun _ : ℕ => A) (L.edge k).2)

@[simp] theorem ell_inl (i : ℕ) (v : ℕ → A) : L.ell (.inl i) v = v i := rfl
@[simp] theorem ell_inr (k : ℕ) (v : ℕ → A) :
    L.ell (.inr k) v = v (L.edge k).1 + L.lab k (v (L.edge k).2) := rfl

/-- A triangular criterion for joint surjectivity: `f` is onto along some coordinate `p`, and
along some coordinate `q` the map `f` vanishes while `g` is onto. -/
theorem joint_of_single {f g : (ℕ → A) →+ A} (p q : ℕ)
    (hp : Function.Surjective (fun x : A => f (Pi.single p x)))
    (hf : ∀ y : A, f (Pi.single q y) = 0)
    (hq : Function.Surjective (fun y : A => g (Pi.single q y))) :
    Function.Surjective (fun v : ℕ → A => (f v, g v)) := by
  rintro ⟨x, y⟩
  obtain ⟨x', hx'⟩ := hp x
  obtain ⟨y', hy'⟩ := hq (y - g (Pi.single p x'))
  refine ⟨Pi.single p x' + Pi.single q y', ?_⟩
  simp only at hx' hy'
  simp [map_add, hx', hy', hf]

theorem ell_inl_single_of_ne {i q : ℕ} (h : q ≠ i) (y : A) :
    L.ell (.inl i) (Pi.single q y) = 0 := by
  simp [Ne.symm h]

theorem ell_inl_single_surj (i : ℕ) :
    Function.Surjective (fun y : A => L.ell (.inl i) (Pi.single i y)) :=
  fun y => ⟨y, by simp⟩

theorem ell_inr_single_of_notMem {k q : ℕ} (h1 : q ≠ (L.edge k).1) (h2 : q ≠ (L.edge k).2)
    (y : A) : L.ell (.inr k) (Pi.single q y) = 0 := by
  simp [Ne.symm h1, Ne.symm h2]

theorem ell_inr_single_fst_surj (k : ℕ) :
    Function.Surjective (fun y : A => L.ell (.inr k) (Pi.single (L.edge k).1 y)) :=
  fun y => ⟨y, by simp [Ne.symm (L.ne k)]⟩

theorem ell_inr_single_snd_surj (k : ℕ) :
    Function.Surjective (fun y : A => L.ell (.inr k) (Pi.single (L.edge k).2 y)) :=
  fun y => ⟨(L.lab k).symm y, by simp [L.ne k]⟩

/-- Every generator is onto along some coordinate. -/
theorem ell_single_surj (X : ℕ ⊕ ℕ) :
    ∃ p, Function.Surjective (fun x : A => L.ell X (Pi.single p x)) := by
  rcases X with i | k
  · exact ⟨i, L.ell_inl_single_surj i⟩
  · exact ⟨_, L.ell_inr_single_fst_surj k⟩

theorem joint_swap {f g : (ℕ → A) →+ A}
    (h : Function.Surjective (fun v : ℕ → A => (f v, g v))) :
    Function.Surjective (fun v : ℕ → A => (g v, f v)) := by
  rintro ⟨x, y⟩
  obtain ⟨v, hv⟩ := h (y, x)
  exact ⟨v, by simpa [Prod.ext_iff, and_comm] using hv⟩

theorem joint_inl_inr (i k : ℕ) :
    Function.Surjective (fun v : ℕ → A => (L.ell (.inl i) v, L.ell (.inr k) v)) := by
  by_cases hi : (L.edge k).1 = i
  · refine joint_of_single i (L.edge k).2 (L.ell_inl_single_surj i)
      (L.ell_inl_single_of_ne ?_) (L.ell_inr_single_snd_surj k)
    rw [← hi]; exact Ne.symm (L.ne k)
  · exact joint_of_single i (L.edge k).1 (L.ell_inl_single_surj i)
      (L.ell_inl_single_of_ne hi) (L.ell_inr_single_fst_surj k)

theorem joint_inr_inr (k l : ℕ) (h : k ≠ l) :
    Function.Surjective (fun v : ℕ → A => (L.ell (.inr k) v, L.ell (.inr l) v)) := by
  obtain ⟨p, hp⟩ := L.ell_single_surj (.inr k)
  set a := (L.edge k).1
  set b := (L.edge k).2
  by_cases hc : (L.edge l).1 = a ∨ (L.edge l).1 = b
  · by_cases hd : (L.edge l).2 = a ∨ (L.edge l).2 = b
    · exfalso
      apply h
      apply L.simple
      have hne := L.ne l
      rcases hc with hc | hc <;> rcases hd with hd | hd
      · exact absurd (hc.trans hd.symm) hne
      · rw [hc, hd]
      · rw [hc, hd, Set.pair_comm]
      · exact absurd (hc.trans hd.symm) hne
    · push Not at hd
      exact joint_of_single p _ hp (L.ell_inr_single_of_notMem hd.1 hd.2)
        (L.ell_inr_single_snd_surj l)
  · push Not at hc
    exact joint_of_single p _ hp (L.ell_inr_single_of_notMem hc.1 hc.2)
      (L.ell_inr_single_fst_surj l)

/-- Lemma 2.1: any two distinct generators are jointly onto `A × A`. -/
theorem joint (X Y : ℕ ⊕ ℕ) (h : X ≠ Y) :
    Function.Surjective (fun v : ℕ → A => (L.ell X v, L.ell Y v)) := by
  rcases X with i | k <;> rcases Y with j | l
  · exact joint_of_single i j (L.ell_inl_single_surj i)
      (L.ell_inl_single_of_ne fun hji => h (by rw [hji])) (L.ell_inl_single_surj j)
  · exact L.joint_inl_inr i l
  · exact joint_swap (L.joint_inl_inr j k)
  · exact L.joint_inr_inr k l fun hkl => h (by rw [hkl])

variable [TopologicalSpace A] [DiscreteTopology A]

theorem continuous_ell (X : ℕ ⊕ ℕ) : Continuous (L.ell X) := by
  rcases X with i | k
  · exact continuous_apply i
  · have h1 : Continuous fun v : ℕ → A => (v (L.edge k).1, v (L.edge k).2) :=
      (continuous_apply _).prodMk (continuous_apply _)
    have h2 : Continuous fun p : A × A => p.1 + L.lab k p.2 := continuous_of_discreteTopology
    exact h2.comp h1

/-- The generator family as a `Setup`. -/
def setup : Setup ℕ A (ℕ ⊕ ℕ) where
  ell := L.ell
  cont := L.continuous_ell
  joint := L.joint

@[simp] theorem setup_ell : L.setup.ell = L.ell := rfl

end LGraph

end TopologyByExample.CosetTopologyGroup

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CosetTopologyGroup.Concrete
section _Consolidated_005

/-!
# Coset topology Boolean group: the concrete labelled graph

\`A = ℤ →₀ ZMod 2\` (Laurent polynomials over \`F₂\`, discrete), shift \`Sh\` and swap \`Sw\`.
Graph: theta graph on \`0..5\` (edges \`01,12,23,34,45,50,03\`) with a ray \`1–6–7–⋯\`. Edge indices
\`0..6\` the core in this order, edge \`7 = (1,6)\`, edge \`k = (k-2, k-1)\` for \`k ≥ 8\`. Labels:
\`lab 6 = Sh\` (edge \`(0,3)\`), \`lab 4 = Sw\` (edge \`(4,5)\`), identity elsewhere.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set

/-- Laurent polynomials over \`F₂\`. -/
abbrev LA : Type := ℤ →₀ ZMod 2

instance : TopologicalSpace LA := ⊥
instance : DiscreteTopology LA := ⟨rfl⟩

/-- Multiplication by \`x\`. -/
noncomputable def Sh : LA ≃+ LA := Finsupp.domCongr (Equiv.addRight (1 : ℤ))
/-- Swap of \`x⁰\` and \`x¹\`. -/
noncomputable def Sw : LA ≃+ LA := Finsupp.domCongr (Equiv.swap (0 : ℤ) 1)

theorem LA_boolean (a : LA) : a + a = 0 := by
  ext i
  simp only [Finsupp.coe_add, Pi.add_apply, Finsupp.coe_zero, Pi.zero_apply]
  generalize a i = x
  revert x
  decide

/-- Edges of the concrete graph. -/
def cedge : ℕ → ℕ × ℕ
  | 0 => (0, 1)
  | 1 => (1, 2)
  | 2 => (2, 3)
  | 3 => (3, 4)
  | 4 => (4, 5)
  | 5 => (5, 0)
  | 6 => (0, 3)
  | 7 => (1, 6)
  | k + 8 => (k + 6, k + 7)

@[simp] theorem cedge_add_eight (k : ℕ) : cedge (k + 8) = (k + 6, k + 7) := rfl

/-- The neighbours of each vertex of the concrete graph. -/
def nbrs : ℕ → List ℕ
  | 0 => [1, 5, 3]
  | 1 => [0, 2, 6]
  | 2 => [1, 3]
  | 3 => [2, 4, 0]
  | 4 => [3, 5]
  | 5 => [4, 0]
  | 6 => [1, 7]
  | n + 7 => [n + 6, n + 8]

@[simp] theorem nbrs_add_seven (n : ℕ) : nbrs (n + 7) = [n + 6, n + 8] := rfl

/-- Explicit description of adjacency in the concrete graph. -/
theorem cadj_iff (a b : ℕ) : (∃ k, cedge k = (a, b) ∨ cedge k = (b, a)) ↔ b ∈ nbrs a := by
  constructor
  · rintro ⟨k, hk | hk⟩
    · rcases k with _ | _ | _ | _ | _ | _ | _ | _ | k <;>
        simp only [cedge, Prod.mk.injEq] at hk <;>
        obtain ⟨rfl, rfl⟩ := hk <;> try decide
      rcases k with _ | k
      · decide
      · change k + 8 ∈ nbrs (k + 7)
        simp
    · rcases k with _ | _ | _ | _ | _ | _ | _ | _ | k <;>
        simp only [cedge, Prod.mk.injEq] at hk <;>
        obtain ⟨rfl, rfl⟩ := hk <;> simp [nbrs]
  · intro hb
    rcases a with _ | _ | _ | _ | _ | _ | _ | a <;>
      simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at hb
    · rcases hb with rfl | rfl | rfl
      exacts [⟨0, by simp [cedge]⟩, ⟨5, by simp [cedge]⟩, ⟨6, by simp [cedge]⟩]
    · rcases hb with rfl | rfl | rfl
      exacts [⟨0, by simp [cedge]⟩, ⟨1, by simp [cedge]⟩, ⟨7, by simp [cedge]⟩]
    · rcases hb with rfl | rfl
      exacts [⟨1, by simp [cedge]⟩, ⟨2, by simp [cedge]⟩]
    · rcases hb with rfl | rfl | rfl
      exacts [⟨2, by simp [cedge]⟩, ⟨3, by simp [cedge]⟩, ⟨6, by simp [cedge]⟩]
    · rcases hb with rfl | rfl
      exacts [⟨3, by simp [cedge]⟩, ⟨4, by simp [cedge]⟩]
    · rcases hb with rfl | rfl
      exacts [⟨4, by simp [cedge]⟩, ⟨5, by simp [cedge]⟩]
    · rcases hb with rfl | rfl
      exacts [⟨7, by simp [cedge]⟩, ⟨8, by simp [cedge]⟩]
    · rcases hb with rfl | rfl
      · exact ⟨a + 8, Or.inr (by simp)⟩
      · exact ⟨a + 9, Or.inl rfl⟩

/-- Adjacent vertices of the concrete graph have different parities. -/
theorem cadj_parity {a b : ℕ} (h : b ∈ nbrs a) : a % 2 ≠ b % 2 := by
  rcases a with _ | _ | _ | _ | _ | _ | _ | a <;>
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h <;>
    omega

/-- Neighbours in the concrete graph are not much larger. -/
theorem cadj_lt {a b : ℕ} (h : b ∈ nbrs a) : b < a + 8 := by
  rcases a with _ | _ | _ | _ | _ | _ | _ | a <;>
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h <;>
    omega

/-- `v` has three pairwise distinct neighbours. -/
def Deg3 (v : ℕ) : Prop :=
  ∃ x y z, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x ∈ nbrs v ∧ y ∈ nbrs v ∧ z ∈ nbrs v

/-- Only `0`, `1` and `3` have three neighbours. -/
theorem eq_of_deg3 {v : ℕ} (h : Deg3 v) : v = 0 ∨ v = 1 ∨ v = 3 := by
  obtain ⟨x, y, z, hxy, hxz, hyz, hx, hy, hz⟩ := h
  rcases v with _ | _ | _ | _ | _ | _ | _ | v <;>
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at hx hy hz <;> omega

/-- Among `0, 1, 3`, only `0` is adjacent to two others. -/
theorem nbrs_key0 (p q r : ℕ) (hp : p = 0 ∨ p = 1 ∨ p = 3) (hq : q = 0 ∨ q = 1 ∨ q = 3)
    (hr : r = 0 ∨ r = 1 ∨ r = 3) (hqr : q ≠ r) (h1 : q ∈ nbrs p) (h2 : r ∈ nbrs p) : p = 0 := by
  rcases hp with rfl | rfl | rfl <;> rcases hq with rfl | rfl | rfl <;>
    rcases hr with rfl | rfl | rfl <;> simp_all [nbrs]

/-- No path `1, w, u, 0` with `w, u` of degree two. -/
theorem nbrs_key1 (w u : ℕ) (hw : w ∈ nbrs 1) (hu : u ∈ nbrs w) (h0 : 0 ∈ nbrs u)
    (hw0 : w ≠ 0) (hu1 : u ≠ 1) (hu3 : u ≠ 3) : False := by
  simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at hw
  rcases hw with rfl | rfl | rfl
  · exact hw0 rfl
  · simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at hu; omega
  · simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at hu
    rcases hu with rfl | rfl
    · exact hu1 rfl
    · simp [nbrs] at h0

/-- Lemma 1.1: the concrete graph has no nontrivial automorphism. -/
theorem nbrs_asym (π : ℕ ≃ ℕ) (h : ∀ a b, b ∈ nbrs a → π b ∈ nbrs (π a)) :
    π = Equiv.refl ℕ := by
  have inj := π.injective
  have d : ∀ v, Deg3 v → Deg3 (π v) := by
    rintro v ⟨x, y, z, hxy, hxz, hyz, hx, hy, hz⟩
    exact ⟨π x, π y, π z, inj.ne hxy, inj.ne hxz, inj.ne hyz, h _ _ hx, h _ _ hy, h _ _ hz⟩
  have d0 := eq_of_deg3 (d 0 ⟨1, 5, 3, by decide⟩)
  have d1 := eq_of_deg3 (d 1 ⟨0, 2, 6, by decide⟩)
  have d3 := eq_of_deg3 (d 3 ⟨2, 4, 0, by decide⟩)
  have e0 : π 0 = 0 := nbrs_key0 _ _ _ d0 d1 d3 (inj.ne (by decide))
    (h _ _ (by decide)) (h _ _ (by decide))
  have n01 := inj.ne (show (0 : ℕ) ≠ 1 by decide)
  have n03 := inj.ne (show (0 : ℕ) ≠ 3 by decide)
  have n13 := inj.ne (show (1 : ℕ) ≠ 3 by decide)
  rw [e0] at n01 n03
  have e1 : π 1 = 1 := by
    by_contra hne
    have e1 : π 1 = 3 := by omega
    have e3 : π 3 = 1 := by omega
    have h4 := h 3 4 (by decide)
    have h5 := h 4 5 (by decide)
    have h0 := h 5 0 (by decide)
    rw [e3] at h4
    rw [e0] at h0
    have n40 := inj.ne (show (4 : ℕ) ≠ 0 by decide)
    have n51 := inj.ne (show (5 : ℕ) ≠ 1 by decide)
    have n53 := inj.ne (show (5 : ℕ) ≠ 3 by decide)
    rw [e0] at n40
    rw [e1] at n51
    rw [e3] at n53
    exact nbrs_key1 _ _ h4 h5 h0 n40 (by omega) (by omega)
  have e3 : π 3 = 3 := by omega
  have nb : ∀ {a b c : ℕ}, b ∈ nbrs a → π a = a → b ≠ c → π c = c → π b ∈ nbrs a ∧ π b ≠ c :=
    fun {a b c} hab ha hbc hc => ⟨ha ▸ h _ _ hab, hc ▸ inj.ne hbc⟩
  have e2 : π 2 = 2 := by
    obtain ⟨h1, h1'⟩ := nb (show 2 ∈ nbrs 1 by decide) e1 (show 2 ≠ 0 by decide) e0
    obtain ⟨h3, -⟩ := nb (show 2 ∈ nbrs 3 by decide) e3 (show 2 ≠ 0 by decide) e0
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h1 h3; omega
  have e4 : π 4 = 4 := by
    obtain ⟨h1, h1'⟩ := nb (show 4 ∈ nbrs 3 by decide) e3 (show 4 ≠ 0 by decide) e0
    obtain ⟨-, h2'⟩ := nb (show 4 ∈ nbrs 3 by decide) e3 (show 4 ≠ 2 by decide) e2
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h1; omega
  have e5 : π 5 = 5 := by
    obtain ⟨h1, h1'⟩ := nb (show 5 ∈ nbrs 4 by decide) e4 (show 5 ≠ 3 by decide) e3
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h1; omega
  have e6 : π 6 = 6 := by
    obtain ⟨h1, h1'⟩ := nb (show 6 ∈ nbrs 1 by decide) e1 (show 6 ≠ 0 by decide) e0
    obtain ⟨-, h2'⟩ := nb (show 6 ∈ nbrs 1 by decide) e1 (show 6 ≠ 2 by decide) e2
    simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h1; omega
  have ray : ∀ n, π (n + 6) = n + 6 ∧ π (n + 7) = n + 7 := by
    intro n
    induction n with
    | zero =>
      refine ⟨e6, show π 7 = 7 from ?_⟩
      obtain ⟨h1, h1'⟩ := nb (show 7 ∈ nbrs 6 by decide) e6 (show 7 ≠ 1 by decide) e1
      simp only [nbrs, List.mem_cons, List.not_mem_nil, or_false] at h1; omega
    | succ n ih =>
      refine ⟨ih.2, show π (n + 8) = n + 8 from ?_⟩
      obtain ⟨h1, h1'⟩ := nb (show n + 8 ∈ nbrs (n + 7) by simp) ih.2
        (show n + 8 ≠ n + 6 by omega) ih.1
      simp only [nbrs_add_seven, List.mem_cons, List.not_mem_nil, or_false] at h1; omega
  ext m
  simp only [Equiv.refl_apply]
  rcases m with _ | _ | _ | _ | _ | _ | m
  exacts [e0, e1, e2, e3, e4, e5, (ray m).1]

/-- The labels of the concrete graph. -/
noncomputable def clab (k : ℕ) : LA ≃+ LA :=
  if k = 6 then Sh else if k = 4 then Sw else AddEquiv.refl _

/-- The concrete graph. -/
noncomputable def concrete : LGraph LA where
  edge := cedge
  lab := clab
  ne k := by
    rcases k with _ | _ | _ | _ | _ | _ | _ | _ | k <;> simp [cedge]
  simple k l h := by
    rw [Set.pair_eq_pair_iff] at h
    rcases k with _ | _ | _ | _ | _ | _ | _ | _ | k <;>
      rcases l with _ | _ | _ | _ | _ | _ | _ | _ | l <;>
      simp [cedge] at h ⊢
    omega
  trifree a b c hab hbc hac := by
    have h1 := cadj_parity ((cadj_iff a b).1 hab)
    have h2 := cadj_parity ((cadj_iff b c).1 hbc)
    have h3 := cadj_parity ((cadj_iff a c).1 hac)
    omega
  locfin i := (Set.finite_lt_nat (i + 8)).subset fun j hj => cadj_lt ((cadj_iff i j).1 hj)
  deg2 i := by
    simp only [cadj_iff]
    rcases i with _ | _ | _ | _ | _ | _ | _ | i
    exacts [⟨1, 5, by simp [nbrs]⟩, ⟨0, 2, by simp [nbrs]⟩, ⟨1, 3, by simp [nbrs]⟩,
      ⟨2, 4, by simp [nbrs]⟩, ⟨3, 5, by simp [nbrs]⟩, ⟨4, 0, by simp [nbrs]⟩,
      ⟨1, 7, by simp [nbrs]⟩, ⟨i + 6, i + 8, by simp⟩]

/-- Adjacency in the concrete graph. -/
@[simp] theorem concrete_adj_iff (a b : ℕ) : concrete.Adj a b ↔ b ∈ nbrs a := cadj_iff a b

theorem concrete_asym (π : ℕ ≃ ℕ) (h : ∀ a b, concrete.Adj a b ↔ concrete.Adj (π a) (π b)) :
    π = Equiv.refl ℕ :=
  nbrs_asym π fun a b hab => (concrete_adj_iff _ _).1 ((h a b).1 ((concrete_adj_iff _ _).2 hab))

end TopologyByExample.CosetTopologyGroup

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.CosetTopologyGroup.ConcreteAlg
section _Consolidated_006

/-!
# Coset topology Boolean group: coordinate maps commuting with shift and swap

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set

namespace ConcreteAlg

/-- `Sh` in coordinates. -/
theorem Sh_apply (p : LA) (m : ℤ) : Sh p m = p (m - 1) := by
  simp [Sh, Finsupp.domCongr_apply, Finsupp.equivMapDomain_apply]
  rfl

/-- `Sw` in coordinates. -/
theorem Sw_apply (p : LA) (m : ℤ) : Sw p m = p (Equiv.swap (0 : ℤ) 1 m) := by
  simp [Sw, Finsupp.domCongr_apply, Finsupp.equivMapDomain_apply]

/-- `Sh` on monomials. -/
theorem Sh_single (n : ℤ) : Sh (Finsupp.single n 1) = Finsupp.single (n + 1) 1 := by
  simp [Sh, Finsupp.domCongr_apply, Finsupp.equivMapDomain_single]

/-- `Sw` on `x⁰`. -/
theorem Sw_single0 : Sw (Finsupp.single 0 1) = Finsupp.single 1 1 := by
  simp [Sw, Finsupp.domCongr_apply, Finsupp.equivMapDomain_single]

/-- A nonzero `p` with `Sw p = Sh p` is `x⁰`. -/
theorem eq_single_of_Sw_eq_Sh (p : LA) (hp : p ≠ 0) (h : Sw p = Sh p) :
    p = Finsupp.single 0 1 := by
  have hm : ∀ m, p (Equiv.swap (0 : ℤ) 1 m) = p (m - 1) := fun m => by
    rw [← Sw_apply, ← Sh_apply, h]
  have up : ∀ m : ℤ, 1 ≤ m → p m = p 1 := by
    intro m hm1
    obtain ⟨k, rfl⟩ : ∃ k : ℕ, m = 1 + k := ⟨(m - 1).toNat, by omega⟩
    induction k with
    | zero => simp
    | succ n ih =>
      have := hm (1 + (n + 1 : ℕ))
      rw [Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)] at this
      rw [this, ← ih (by omega)]
      congr 1
      push_cast
      ring
  have h1 : p 1 = 0 := by
    by_contra hne
    apply Set.Ici_infinite (1 : ℤ)
    refine p.support.finite_toSet.subset fun m (hm1 : 1 ≤ m) => ?_
    rw [Finset.mem_coe, Finsupp.mem_support_iff, up m hm1]
    exact hne
  have hm1 : p (-1) = 0 := by
    have := hm 0
    rw [Equiv.swap_apply_left, zero_sub] at this
    rw [← this, h1]
  have down : ∀ m : ℤ, m ≤ -1 → p m = 0 := by
    intro m hm'
    obtain ⟨k, rfl⟩ : ∃ k : ℕ, m = -1 - k := ⟨(-1 - m).toNat, by omega⟩
    induction k with
    | zero => simpa using hm1
    | succ n ih =>
      have := hm (-1 - n)
      rw [Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)] at this
      have e : (-1 - ((n + 1 : ℕ) : ℤ)) = -1 - n - 1 := by push_cast; ring
      rw [e, ← this, ih (by omega)]
  have hz : ∀ m : ℤ, m ≠ 0 → p m = 0 := by
    intro m hm0
    rcases lt_or_gt_of_ne hm0 with h' | h'
    · exact down m (by omega)
    · rw [up m (by omega), h1]
  have h0 : p 0 = 1 := by
    have : p 0 ≠ 0 := by
      intro h0'
      apply hp
      ext m
      by_cases hm0 : m = 0
      · subst hm0; simpa using h0'
      · simpa using hz m hm0
    generalize p 0 = c at this
    fin_cases c
    · exact absurd rfl this
    · rfl
  ext m
  by_cases hm0 : m = 0
  · subst hm0; simp [h0]
  · simp [hz m hm0, Ne.symm hm0]

/-- A single additive bijection commuting with `Sh` and `Sw` is the identity. -/
theorem eq_id_of_comm (f : LA → LA) (hinj : Function.Injective f)
    (h0 : f 0 = 0) (hadd : ∀ a b, f (a + b) = f a + f b)
    (hSh : ∀ x, Sh (f x) = f (Sh x)) (hSw : ∀ x, Sw (f x) = f (Sw x)) :
    ∀ a, f a = a := by
  have hp : f (Finsupp.single 0 1) = Finsupp.single 0 1 := by
    apply eq_single_of_Sw_eq_Sh
    · intro h
      have := hinj (h.trans h0.symm)
      exact (by decide : (1 : ZMod 2) ≠ 0) (Finsupp.single_eq_zero.mp this)
    · rw [hSw, Sw_single0, hSh, Sh_single, zero_add]
  have hs : ∀ n : ℤ, f (Finsupp.single n 1) = Finsupp.single n 1 := by
    intro n
    induction n using Int.induction_on with
    | zero => exact hp
    | succ n ih => rw [← Sh_single, ← hSh, ih]
    | pred n ih =>
      apply Sh.injective
      rw [hSh, Sh_single, sub_add_cancel]
      rw [← sub_add_cancel (-(n : ℤ)) 1, ← Sh_single, ← hSh, ih] at *
  intro a
  induction a using Finsupp.induction with
  | zero => exact h0
  | single_add n b a _ hb ih =>
    rw [hadd, ih]
    obtain rfl : b = 1 := (by decide : ∀ c : ZMod 2, c ≠ 0 → c = 1) b hb
    rw [hs n]

end ConcreteAlg

/-- The final algebraic step: coordinate maps that are additive bijections, intertwined along
every edge, are the identity. -/
theorem coords_id (g : ℕ → LA → LA) (hbij : ∀ i, Function.Bijective (g i))
    (h0 : ∀ i, g i 0 = 0) (hadd : ∀ i a b, g i (a + b) = g i a + g i b)
    (hlab : ∀ k x, concrete.lab k (g (concrete.edge k).2 x) =
      g (concrete.edge k).1 (concrete.lab k x)) :
    ∀ i a, g i a = a := by
  have e : ∀ k x, clab k (g (cedge k).2 x) = g (cedge k).1 (clab k x) := hlab
  have eq : ∀ k, k ≠ 4 → k ≠ 6 → g (cedge k).2 = g (cedge k).1 := fun k h4 h6 => by
    funext x
    simpa [clab, h4, h6] using e k x
  have h01 := eq 0 (by decide) (by decide)
  have h12 := eq 1 (by decide) (by decide)
  have h23 := eq 2 (by decide) (by decide)
  have h34 := eq 3 (by decide) (by decide)
  have h50 := eq 5 (by decide) (by decide)
  have h16 := eq 7 (by decide) (by decide)
  simp only [cedge] at h01 h12 h23 h34 h50 h16
  have hall : ∀ i, g i = g 0 := by
    have ray : ∀ k, g (k + 6) = g 0 := by
      intro k
      induction k with
      | zero => rw [h16, h01]
      | succ k ih =>
        have := eq (k + 8) (by omega) (by omega)
        simp only [cedge] at this
        rw [show k + 1 + 6 = k + 7 by omega, this, ih]
    intro i
    match i with
    | 0 => rfl
    | 1 => exact h01
    | 2 => rw [h12, h01]
    | 3 => rw [h23, h12, h01]
    | 4 => rw [h34, h23, h12, h01]
    | 5 => rw [← h50]
    | k + 6 => exact ray k
  have hSh : ∀ x, Sh (g 0 x) = g 0 (Sh x) := fun x => by
    simpa [clab, cedge, hall 3] using e 6 x
  have hSw : ∀ x, Sw (g 0 x) = g 0 (Sw x) := fun x => by
    simpa [clab, cedge, hall 4, hall 5] using e 4 x
  intro i a
  rw [hall i]
  exact ConcreteAlg.eq_id_of_comm (g 0) (hbij 0).1 (h0 0) (hadd 0) hSh hSw a

end TopologyByExample.CosetTopologyGroup

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.CosetTopologyGroup.Coords
section _Consolidated_007

/-!
# Coset topology Boolean group: a map preserving all generator cosets acts coordinatewise

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set

variable {A : Type} [AddCommGroup A]

namespace LGraph

variable (L : LGraph A)

/-- In a Boolean group, `x + y = 0` exactly when `x = y`. -/
private theorem add_eq_zero_iff_eq_of_bool (hb : ∀ a : A, a + a = 0) {x y : A} :
    x + y = 0 ↔ x = y := by
  rw [add_eq_zero_iff_eq_neg, neg_eq_of_add_eq_zero_left (hb y)]

/-- Lemma 5.6, first half. -/
theorem coords (hb : ∀ a : A, a + a = 0) (f : (ℕ → A) → (ℕ → A))
    (hf : Function.Bijective f) (hf0 : f 0 = 0)
    (h : ∀ (X : ℕ ⊕ ℕ) (c v : ℕ → A), L.ell X (v + c) = 0 ↔ L.ell X (f v + f c) = 0) :
    ∃ g : ℕ → A → A, (∀ v i, f v i = g i (v i)) ∧ (∀ i, Function.Bijective (g i)) ∧
      (∀ i, g i 0 = 0) ∧ (∀ i a b, g i (a + b) = g i a + g i b) ∧
      (∀ k x, L.lab k (g (L.edge k).2 x) = g (L.edge k).1 (L.lab k x)) := by
  have hB : ∀ {x y : A}, x + y = 0 ↔ x = y := add_eq_zero_iff_eq_of_bool hb
  -- the generator relation, in the form `ℓ_X v = ℓ_X c ↔ ℓ_X (f v) = ℓ_X (f c)`
  have hE : ∀ (X : ℕ ⊕ ℕ) (c v : ℕ → A), L.ell X v = L.ell X c ↔
      L.ell X (f v) = L.ell X (f c) := by
    intro X c v
    have := h X c v
    rwa [map_add, map_add, hB, hB] at this
  set g : ℕ → A → A := fun i a => f (Pi.single i a) i with hg
  have hcoord : ∀ v i, f v i = g i (v i) := by
    intro v i
    have := (hE (.inl i) (Pi.single i (v i)) v).1 (by simp)
    simpa [hg] using this
  have hg0 : ∀ i, g i 0 = 0 := by
    intro i
    simp [hg, hf0]
  have hbij : ∀ i, Function.Bijective (g i) := by
    intro i
    refine ⟨fun a b hab => ?_, fun y => ?_⟩
    · have := (hE (.inl i) (Pi.single i b) (Pi.single i a)).2 (by simpa [hg] using hab)
      simpa using this
    · obtain ⟨v, hv⟩ := hf.2 (Pi.single i y)
      exact ⟨v i, by rw [← hcoord, hv]; simp⟩
  -- the edge relation
  have hK : ∀ k a b a' b', a + L.lab k b = a' + L.lab k b' →
      g (L.edge k).1 a + L.lab k (g (L.edge k).2 b) =
        g (L.edge k).1 a' + L.lab k (g (L.edge k).2 b') := by
    intro k a b a' b' hab
    have hne := L.ne k
    set u : A → A → ℕ → A := fun a b =>
      Pi.single (L.edge k).1 a + Pi.single (L.edge k).2 b with hu
    have hu1 : ∀ a b, u a b (L.edge k).1 = a := by
      intro a b; simp [hu, hne]
    have hu2 : ∀ a b, u a b (L.edge k).2 = b := by
      intro a b; simp [hu, hne.symm]
    have := (hE (.inr k) (u a' b') (u a b)).1 (by simp [hu1, hu2, hab])
    simpa [hcoord, hu1, hu2] using this
  have hlab : ∀ k x, L.lab k (g (L.edge k).2 x) = g (L.edge k).1 (L.lab k x) := by
    intro k x
    have := hK k (L.lab k x) 0 0 x (by simp)
    simpa [hg0] using this.symm
  -- additivity at the first endpoint of every edge
  have hadd1 : ∀ k a b, g (L.edge k).1 (a + b) = g (L.edge k).1 a + g (L.edge k).1 b := by
    intro k a b
    obtain ⟨y, rfl⟩ := (L.lab k).surjective b
    have := hK k (a + L.lab k y) 0 a y (by simp)
    rw [hg0, map_zero, add_zero, hlab] at this
    exact this
  have hadd : ∀ i a b, g i (a + b) = g i a + g i b := by
    intro i a b
    obtain ⟨j, -, -, ⟨k, hk | hk⟩, -⟩ := L.deg2 i
    · have h1 : (L.edge k).1 = i := by rw [hk]
      rw [← h1]; exact hadd1 k a b
    · have h2 : (L.edge k).2 = i := by rw [hk]
      rw [← h2]
      apply (L.lab k).injective
      rw [map_add, hlab, hlab, hlab, map_add, hadd1]
  exact ⟨g, hcoord, hbij, hg0, hadd, hlab⟩

end LGraph

end TopologyByExample.CosetTopologyGroup

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.CosetTopologyGroup.Rigid
section _Consolidated_008

/-!
# Coset topology Boolean group: homeomorphisms permute the generator cosets

Cosets of generators are the maximal irreducible proper τ-closed sets. Hence a homeomorphism
fixing `0` induces a bijection `φ` of the generators with `f(c + X) = f c + φ X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set
open scoped Pointwise

variable {ι A Gen : Type} [AddCommGroup A] [TopologicalSpace A] [DiscreteTopology A]
  (S : Setup ι A Gen)

namespace Setup

omit [DiscreteTopology A] in
theorem mem_coset {X : Gen} {c v : ι → A} : v ∈ S.coset X c ↔ S.ell X (v + c) = 0 := Iff.rfl

omit [DiscreteTopology A] in
theorem neg_mem_coset (X : Gen) (c : ι → A) : -c ∈ S.coset X c := by
  simp [mem_coset]

omit [DiscreteTopology A] in
theorem ell_eq_of_mem_coset {X : Gen} {c d v : ι → A} (hc : v ∈ S.coset X c)
    (hd : v ∈ S.coset X d) : S.ell X c = S.ell X d := by
  rw [mem_coset, map_add] at hc hd
  exact add_left_cancel (hc.trans hd.symm)

omit [DiscreteTopology A] in
theorem coset_eq_of_ell_eq {X : Gen} {c d : ι → A} (h : S.ell X c = S.ell X d) :
    S.coset X c = S.coset X d := by
  ext v
  simp only [mem_coset, map_add, h]

omit [DiscreteTopology A] in
/-- Any two distinct generators have jointly prescribed values. -/
theorem exists_ell_eq {X Y : Gen} (hXY : X ≠ Y) (a b : A) :
    ∃ v, S.ell X v = a ∧ S.ell Y v = b := by
  obtain ⟨v, hv⟩ := S.joint X Y hXY (a, b)
  exact ⟨v, (Prod.ext_iff.mp hv).1, (Prod.ext_iff.mp hv).2⟩

omit [DiscreteTopology A] in
/-- Cosets of distinct generators meet. -/
theorem coset_inter_nonempty {X Y : Gen} (hXY : X ≠ Y) (c d : ι → A) :
    (S.coset X c ∩ S.coset Y d).Nonempty := by
  obtain ⟨v, hv, hw⟩ := S.exists_ell_eq hXY (-S.ell X c) (-S.ell Y d)
  exact ⟨v, by simp [mem_coset, map_add, hv], by simp [mem_coset, map_add, hw]⟩

omit [DiscreteTopology A] in
theorem coset_subset_iff [Nontrivial A] {X Y : Gen} {c d : ι → A} :
    S.coset X c ⊆ S.coset Y d ↔ X = Y ∧ S.ell X c = S.ell X d := by
  constructor
  · intro h
    by_cases hXY : X = Y
    · subst hXY
      exact ⟨rfl, S.ell_eq_of_mem_coset (S.neg_mem_coset X c) (h (S.neg_mem_coset X c))⟩
    · exfalso
      obtain ⟨b, hb⟩ := exists_ne (S.ell Y d)
      obtain ⟨v, -, hv⟩ := S.exists_ell_eq hXY 0 b
      obtain ⟨w, hw1, hw2⟩ := S.coset_inter_nonempty hXY c v
      exact hb (by rw [← hv]; exact (S.ell_eq_of_mem_coset (h hw1) hw2).symm)
  · rintro ⟨rfl, h⟩
    exact (S.coset_eq_of_ell_eq h).le

omit [DiscreteTopology A] in
theorem coset_eq_iff [Nontrivial A] {X Y : Gen} {c d : ι → A} :
    S.coset X c = S.coset Y d ↔ X = Y ∧ S.ell X c = S.ell X d := by
  refine ⟨fun h => S.coset_subset_iff.mp h.le, ?_⟩
  rintro ⟨rfl, h⟩
  exact S.coset_eq_of_ell_eq h

omit [DiscreteTopology A] in
theorem coset_infinite [Infinite A] [Nontrivial Gen] (X : Gen) (c : ι → A) :
    (S.coset X c).Infinite := by
  obtain ⟨Y, hY⟩ := exists_ne X
  refine Set.Infinite.of_image (S.ell Y) ?_
  convert Set.infinite_univ (α := A)
  refine eq_univ_of_forall fun a => ?_
  obtain ⟨v, hv, hw⟩ := S.exists_ell_eq hY.symm (-S.ell X c) a
  exact ⟨v, by simp [mem_coset, map_add, hv], hw⟩

omit [DiscreteTopology A] in
theorem coset_eq_preimage (X : Gen) (c : ι → A) :
    S.coset X c = S.ell X ⁻¹' {-S.ell X c} := by
  ext v
  simp [mem_coset, map_add, eq_neg_iff_add_eq_zero]

/-- Cosets of generators are open for the product topology. -/
theorem isOpen_coset (X : Gen) (c : ι → A) : IsOpen (S.coset X c) := by
  rw [coset_eq_preimage]
  exact (isOpen_discrete _).preimage (S.cont X)

/-- Cosets of generators are τ-closed. -/
theorem isClosed_coset_tau (X : Gen) (c : ι → A) : IsClosed (X := Tau S) (S.coset X c) := by
  refine S.isClosed_tau_iff.mpr
    ⟨S.coset X c, ∅, ⟨{S.coset X c}, ?_, (sInter_singleton _).symm⟩, isNowhereDense_empty,
      (union_empty _).symm⟩
  simp only [mem_singleton_iff, forall_eq]
  exact ⟨{(X, c)}, by simp⟩

/-- A τ-closed set avoiding a point lies in a basic ρ-closed set avoiding it, up to a nowhere
dense set. -/
theorem exists_basic_of_notMem {z : Set (ι → A)} (hz : IsClosed (X := Tau S) z) {x : ι → A}
    (hx : x ∉ z) :
    ∃ T : Finset (Gen × (ι → A)), ∃ N : Set (ι → A), IsNowhereDense N ∧
      x ∉ ⋃ p ∈ T, S.coset p.1 p.2 ∧ z ⊆ (⋃ p ∈ T, S.coset p.1 p.2) ∪ N := by
  obtain ⟨F, N, ⟨Bs, hBs, rfl⟩, hN, hzF⟩ := S.isClosed_tau_iff.mp hz
  have hxF : x ∉ ⋂₀ Bs := fun h => hx (by rw [hzF]; exact Or.inl h)
  simp only [mem_sInter, not_forall] at hxF
  obtain ⟨b, hb, hxb⟩ := hxF
  obtain ⟨T, rfl⟩ := hBs b hb
  refine ⟨T, N, hN, hxb, ?_⟩
  rw [hzF]
  exact union_subset_union_left _ (sInter_subset_of_mem hb)

omit [DiscreteTopology A] in
/-- Neumann's lemma, applied inside a generator coset: if a coset of `X` is covered by finitely
many generator cosets, one of them is that coset. -/
theorem exists_mem_eq_of_coset_subset [Infinite A] (X : Gen) (c : ι → A)
    (T : Finset (Gen × (ι → A))) (h : S.coset X c ⊆ ⋃ p ∈ T, S.coset p.1 p.2) :
    ∃ p ∈ T, p.1 = X ∧ S.ell X p.2 = S.ell X c := by
  classical
  by_contra hne
  push Not at hne
  set K := (S.ell X).ker
  let T' := T.filter (fun p => p.1 ≠ X)
  have hT' : ∀ v ∈ S.coset X c, ∃ p ∈ T', v ∈ S.coset p.1 p.2 := by
    intro v hv
    obtain ⟨p, hp, hvp⟩ := mem_iUnion₂.mp (h hv)
    refine ⟨p, Finset.mem_filter.mpr ⟨hp, fun hpX => ?_⟩, hvp⟩
    exact hne p hp hpX (S.ell_eq_of_mem_coset (hpX ▸ hvp) hv)
  have hg : ∀ i : T', ∃ k : K, S.ell i.val.1 ((k : ι → A) - c + i.val.2) = 0 := by
    intro i
    have hi : i.val.1 ≠ X := (Finset.mem_filter.mp i.property).2
    obtain ⟨w, hw1, hw2⟩ := S.coset_inter_nonempty hi.symm c i.val.2
    exact ⟨⟨w + c, (AddMonoidHom.mem_ker).mpr hw1⟩, by simpa [mem_coset] using hw2⟩
  choose g hg using hg
  let H : T' → AddSubgroup K := fun i => ((S.ell i.val.1).comp K.subtype).ker
  have hcov : ⋃ i ∈ (Finset.univ : Finset T'), g i +ᵥ (H i : Set K) = univ := by
    refine eq_univ_of_forall fun k => ?_
    have hk : (k : ι → A) - c ∈ S.coset X c := by
      simpa [mem_coset] using (AddMonoidHom.mem_ker).mp k.property
    obtain ⟨p, hp, hkp⟩ := hT' _ hk
    refine mem_iUnion₂.mpr ⟨⟨p, hp⟩, Finset.mem_univ _, ?_⟩
    rw [mem_leftAddCoset_iff]
    change S.ell p.1 (K.subtype (-(g ⟨p, hp⟩) + k)) = 0
    have e : K.subtype (-(g ⟨p, hp⟩) + k) =
        ((k : ι → A) - c + p.2) - ((g ⟨p, hp⟩ : ι → A) - c + p.2) := by
      simp only [map_add, map_neg, AddSubgroup.coe_subtype]
      abel
    rw [e, map_sub, hg ⟨p, hp⟩, sub_zero]
    exact hkp
  obtain ⟨i, -, hi⟩ := AddSubgroup.exists_finiteIndex_of_leftCoset_cover hcov
  have hiX : X ≠ i.val.1 := fun h => (Finset.mem_filter.mp i.property).2 h.symm
  have hsurj : Function.Surjective ((S.ell i.val.1).comp K.subtype) := by
    intro a
    obtain ⟨v, hv1, hv2⟩ := S.exists_ell_eq hiX 0 a
    exact ⟨⟨v, (AddMonoidHom.mem_ker).mpr hv1⟩, hv2⟩
  apply hi.index_ne_zero
  change ((S.ell i.val.1).comp K.subtype).ker.index = 0
  rw [AddSubgroup.index_ker, AddMonoidHom.range_eq_top.mpr hsurj, AddSubgroup.card_top]
  exact Nat.card_eq_zero_of_infinite

/-- Lemma 5.2: cosets of generators are τ-irreducible. -/
theorem isIrreducible_coset [Infinite A] (X : Gen) (c : ι → A) :
    IsIrreducible (X := Tau S) (S.coset X c) := by
  classical
  refine ⟨⟨-c, S.neg_mem_coset X c⟩, isPreirreducible_iff_isClosed_union_isClosed.mpr ?_⟩
  intro z1 z2 hz1 hz2 hsub
  by_contra! hne
  obtain ⟨h1, h2⟩ := hne
  obtain ⟨x1, hx1c, hx1⟩ := not_subset.mp h1
  obtain ⟨x2, hx2c, hx2⟩ := not_subset.mp h2
  obtain ⟨T1, N1, hN1, hx1T, hz1T⟩ := S.exists_basic_of_notMem hz1 hx1
  obtain ⟨T2, N2, hN2, hx2T, hz2T⟩ := S.exists_basic_of_notMem hz2 hx2
  set U := S.coset X c \ ((⋃ p ∈ T1, S.coset p.1 p.2) ∪ ⋃ p ∈ T2, S.coset p.1 p.2)
  have hUo : IsOpen U := (S.isOpen_coset X c).sdiff
    ((IsBasic.isClosed S ⟨T1, rfl⟩).union (IsBasic.isClosed S ⟨T2, rfl⟩))
  have hUN : U ⊆ N1 ∪ N2 := by
    rintro v ⟨hv, hv'⟩
    rcases hsub hv with h | h
    · rcases hz1T h with h' | h'
      · exact absurd (Or.inl h') hv'
      · exact Or.inl h'
    · rcases hz2T h with h' | h'
      · exact absurd (Or.inr h') hv'
      · exact Or.inr h'
  have hU : U = ∅ := by
    have := interior_maximal (hUN.trans subset_closure) hUo
    rw [show interior (closure (N1 ∪ N2)) = ∅ from hN1.union hN2] at this
    exact subset_empty_iff.mp this
  have hcov : S.coset X c ⊆ ⋃ p ∈ T1 ∪ T2, S.coset p.1 p.2 := by
    rw [Finset.set_biUnion_union]
    intro v hv
    by_contra hv'
    exact (hU ▸ (⟨hv, hv'⟩ : v ∈ U) : v ∈ (∅ : Set (ι → A)))
  obtain ⟨p, hp, hpX, hpc⟩ := S.exists_mem_eq_of_coset_subset X c (T1 ∪ T2) hcov
  have hpe : S.coset p.1 p.2 = S.coset X c := by
    rw [hpX]
    exact S.coset_eq_of_ell_eq hpc
  rcases Finset.mem_union.mp hp with hp | hp
  · exact hx1T (mem_iUnion₂.mpr ⟨p, hp, hpe ▸ hx1c⟩)
  · exact hx2T (mem_iUnion₂.mpr ⟨p, hp, hpe ▸ hx2c⟩)

/-- A proper irreducible τ-closed set lies in a generator coset or is a singleton. -/
theorem subset_coset_or_singleton {B : Set (ι → A)} (hB : IsClosed (X := Tau S) B)
    (hirr : IsIrreducible (X := Tau S) B) (hne : B ≠ univ) :
    (∃ X c, B ⊆ S.coset X c) ∨ ∃ x, B = {x} := by
  classical
  obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem B).mp hne
  obtain ⟨T, N, hN, -, hBT⟩ := S.exists_basic_of_notMem hB hx
  have hNc : ∀ M ⊆ N, IsClosed (X := Tau S) M := fun M hM =>
    S.isClosed_tau_iff.mpr (S.isTauClosed_of_subset_nwd hN hM)
  let t : Finset (Set (Tau S)) := insert N (T.image fun p => S.coset p.1 p.2)
  have ht : ∀ z ∈ t, IsClosed z := by
    intro z hz
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hNc _ subset_rfl
    · obtain ⟨p, -, rfl⟩ := Finset.mem_image.mp hz
      exact S.isClosed_coset_tau _ _
  have hBt : B ⊆ ⋃₀ (t : Set (Set (Tau S))) := by
    intro v hv
    rcases hBT hv with h | h
    · obtain ⟨p, hp, hvp⟩ := mem_iUnion₂.mp h
      exact mem_sUnion.mpr ⟨_, Finset.mem_coe.mpr
        (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hp)), hvp⟩
    · exact mem_sUnion.mpr ⟨N, Finset.mem_coe.mpr (Finset.mem_insert_self _ _), h⟩
  obtain ⟨z, hz, hBz⟩ := (isIrreducible_iff_sUnion_isClosed.mp hirr) t ht hBt
  rcases Finset.mem_insert.mp hz with rfl | hz
  · right
    obtain ⟨y, hy⟩ := hirr.nonempty
    refine ⟨y, ?_⟩
    have := (isPreirreducible_iff_isClosed_union_isClosed.mp hirr.isPreirreducible) {y} (B \ {y})
      (hNc _ (singleton_subset_iff.mpr (hBz hy))) (hNc _ (sdiff_subset.trans hBz))
      (fun v hv => by
        by_cases hvy : v = y
        · exact Or.inl hvy
        · exact Or.inr ⟨hv, hvy⟩)
    rcases this with h | h
    · exact Subset.antisymm h (singleton_subset_iff.mpr hy)
    · exact absurd (h hy).2 (by simp)
  · left
    obtain ⟨p, -, rfl⟩ := Finset.mem_image.mp hz
    exact ⟨p.1, p.2, hBz⟩

omit [DiscreteTopology A] in
theorem coset_ne_univ [Nontrivial A] [Nontrivial Gen] (X : Gen) (c : ι → A) :
    S.coset X c ≠ univ := by
  obtain ⟨Y, hY⟩ := exists_ne X
  obtain ⟨a, ha⟩ := exists_ne (0 : A)
  obtain ⟨v, hv, -⟩ := S.exists_ell_eq hY.symm a 0
  intro h
  have : v - c ∈ S.coset X c := h ▸ mem_univ _
  simp [mem_coset, hv, ha] at this

/-- The maximal elements among the irreducible proper τ-closed sets. -/
def IsMaxIrr (B : Set (Tau S)) : Prop :=
  IsClosed B ∧ IsIrreducible B ∧ B ≠ univ ∧
    ∀ B' : Set (Tau S), IsClosed B' → IsIrreducible B' → B' ≠ univ → B ⊆ B' → B' ⊆ B

/-- Lemma 5.3: the maximal irreducible proper τ-closed sets are exactly the generator cosets. -/
theorem isMaxIrr_iff [Nontrivial A] [Infinite A] [Nontrivial Gen] (B : Set (Tau S)) :
    S.IsMaxIrr B ↔ ∃ X c, B = S.coset X c := by
  constructor
  · rintro ⟨hc, hi, hne, hmax⟩
    rcases S.subset_coset_or_singleton hc hi hne with ⟨X, c, hB⟩ | ⟨x, rfl⟩
    · exact ⟨X, c, Subset.antisymm hB (hmax _ (S.isClosed_coset_tau X c)
        (S.isIrreducible_coset X c) (S.coset_ne_univ X c) hB)⟩
    · exfalso
      obtain ⟨X⟩ := (inferInstance : Nonempty Gen)
      have hx : x ∈ S.coset X (-x) := by simp [mem_coset]
      have := hmax _ (S.isClosed_coset_tau X (-x)) (S.isIrreducible_coset X (-x))
        (S.coset_ne_univ X (-x)) (singleton_subset_iff.mpr hx)
      exact S.coset_infinite X (-x) ((finite_singleton x).subset this)
  · rintro ⟨X, c, rfl⟩
    refine ⟨S.isClosed_coset_tau X c, S.isIrreducible_coset X c, S.coset_ne_univ X c,
      fun B' hc hi hne hsub => ?_⟩
    rcases S.subset_coset_or_singleton hc hi hne with ⟨Y, d, hB'⟩ | ⟨x, rfl⟩
    · obtain ⟨rfl, h⟩ := S.coset_subset_iff.mp (hsub.trans hB')
      exact hB'.trans (S.coset_eq_of_ell_eq h).ge
    · exact absurd ((finite_singleton x).subset hsub) (S.coset_infinite X c)

/-- Homeomorphisms preserve maximal irreducible proper closed sets. -/
theorem IsMaxIrr.image {B : Set (Tau S)} (hB : S.IsMaxIrr B) (f : Tau S ≃ₜ Tau S) :
    S.IsMaxIrr (f '' B) := by
  obtain ⟨hc, hi, hne, hmax⟩ := hB
  have hpre : ∀ B' : Set (Tau S), B' ≠ univ → f ⁻¹' B' ≠ univ := by
    intro B' hB' h
    apply hB'
    refine eq_univ_of_forall fun y => ?_
    have : f.symm y ∈ f ⁻¹' B' := h ▸ mem_univ _
    simpa using this
  refine ⟨f.isClosed_image.mpr hc, hi.image f f.continuous.continuousOn, ?_, ?_⟩
  · intro h
    apply hne
    rw [← f.preimage_image B, h, preimage_univ]
  · intro B' hc' hi' hne' hsub'
    have hsymm : f.symm '' B' = f ⁻¹' B' := by rw [f.image_symm]
    have := hmax (f.symm '' B') (f.symm.isClosed_image.mpr hc')
      (hi'.image _ f.symm.continuous.continuousOn) (hsymm ▸ hpre B' hne')
      (hsymm ▸ image_subset_iff.mp hsub')
    intro y hy
    exact ⟨f.symm y, this ⟨y, hy, rfl⟩, by simp⟩

omit [DiscreteTopology A] in
theorem mem_coset_iff_of_mem {Y : Gen} {d p q : ι → A} (hq : q ∈ S.coset Y d) :
    p ∈ S.coset Y d ↔ S.ell Y (p - q) = 0 := by
  rw [mem_coset, map_add] at hq
  rw [mem_coset, map_add, map_sub, eq_neg_of_add_eq_zero_right hq, sub_eq_add_neg]

/-- Lemma 5.4, without assuming `A` Boolean: a homeomorphism permutes the generators, sending
the coset `-c + X` to the coset of `φ X` through `f (-c)`. -/
theorem exists_phi_gen [Nontrivial A] [Infinite A] [Nontrivial Gen] (f : Tau S ≃ₜ Tau S) :
    ∃ φ : Gen ≃ Gen, ∀ (X : Gen) (c v : ι → A),
      S.ell X (v + c) = 0 ↔ S.ell (φ X) (f v - f (-c)) = 0 := by
  have himg : ∀ X c, ∃ Y d, f '' S.coset X c = S.coset Y d := fun X c =>
    (S.isMaxIrr_iff _).mp (IsMaxIrr.image S ((S.isMaxIrr_iff _).mpr ⟨X, c, rfl⟩) f)
  choose ψ d hψ using himg
  have hconst : ∀ X c, ψ X c = ψ X 0 := by
    intro X c
    by_contra hne
    obtain ⟨w, hw1, hw2⟩ := S.coset_inter_nonempty hne (d X c) (d X 0)
    rw [← hψ] at hw1 hw2
    obtain ⟨a, ha, rfl⟩ := hw1
    obtain ⟨b, hb, hab⟩ := hw2
    obtain rfl := f.injective hab
    have he : S.coset X c = S.coset X 0 := S.coset_eq_of_ell_eq (S.ell_eq_of_mem_coset ha hb)
    have : S.coset (ψ X c) (d X c) = S.coset (ψ X 0) (d X 0) := by rw [← hψ, ← hψ, he]
    exact hne (S.coset_eq_iff.mp this).1
  have key : ∀ X c v, v ∈ S.coset X c ↔ f v ∈ S.coset (ψ X 0) (d X c) := by
    intro X c v
    rw [← hconst X c, ← hψ]
    exact ⟨fun h => ⟨v, h, rfl⟩, fun ⟨w, hw, he⟩ => f.injective he ▸ hw⟩
  have hinj : Function.Injective (fun X => ψ X 0) := by
    intro X X' h
    have h0 : ∀ Y : Gen, (0 : ι → A) ∈ S.coset Y 0 := fun Y => by simp [mem_coset]
    have e1 := (key X 0 0).mp (h0 X)
    have e2 := (key X' 0 0).mp (h0 X')
    simp only at h
    rw [h] at e1
    have he : S.coset (ψ X 0) (d X 0) = S.coset (ψ X' 0) (d X' 0) := by
      rw [h]
      exact S.coset_eq_of_ell_eq (S.ell_eq_of_mem_coset e1 e2)
    rw [← hψ, ← hψ] at he
    exact (S.coset_eq_iff.mp (f.injective.image_injective he)).1
  have hsurj : Function.Surjective (fun X => ψ X 0) := by
    intro Y
    obtain ⟨X, e, he⟩ := (S.isMaxIrr_iff _).mp
      (IsMaxIrr.image S ((S.isMaxIrr_iff _).mpr ⟨Y, 0, rfl⟩) f.symm)
    have h1 : f '' S.coset X e = S.coset Y 0 := by
      rw [← he]
      exact f.toEquiv.image_symm_image _
    rw [hψ, hconst] at h1
    exact ⟨X, (S.coset_eq_iff.mp h1).1⟩
  refine ⟨Equiv.ofBijective _ ⟨hinj, hsurj⟩, fun X c v => ?_⟩
  have hc := (key X c (-c)).mp (S.neg_mem_coset X c)
  rw [← mem_coset, key X c v]
  exact S.mem_coset_iff_of_mem hc

/-- Key rigidity output: a homeomorphism fixing `0` permutes the generators. The hypothesis that
`A` is Boolean is needed: in general `f` maps `-c + X` to the coset through `f (-c)`. -/
@[nolint unusedArguments]
theorem exists_phi [Infinite ι] [Nontrivial A] [Infinite A] [Nontrivial Gen]
    (f : Tau S ≃ₜ Tau S) (_hf0 : f 0 = 0) (hA : ∀ a : A, a + a = 0) :
    ∃ φ : Gen ≃ Gen, ∀ (X : Gen) (c v : ι → A),
      S.ell X (v + c) = 0 ↔ S.ell (φ X) (f v + f c) = 0 := by
  obtain ⟨φ, hφ⟩ := S.exists_phi_gen f
  have hneg : ∀ w : ι → A, -w = w := fun w =>
    neg_eq_of_add_eq_zero_right (funext fun i => hA (w i))
  refine ⟨φ, fun X c v => ?_⟩
  rw [hφ, hneg c, sub_eq_add_neg]
  exact (congrArg (fun w : Tau S => S.ell (φ X) (f v + w) = 0) (hneg (f c))).to_iff

end Setup

end TopologyByExample.CosetTopologyGroup

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.CosetTopologyGroup.Triples
section _Consolidated_009

/-!
# Coset topology Boolean group: the triple hypergraph of generators

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set

variable {A : Type} [AddCommGroup A]

namespace LGraph

variable (L : LGraph A)

/-- `X ∩ Y ⊆ Z` for the kernels. -/
def Sub (X Y Z : ℕ ⊕ ℕ) : Prop := ∀ v : ℕ → A, L.ell X v = 0 → L.ell Y v = 0 → L.ell Z v = 0

/-- `{X, Y, Z} = {H_i, H_j, K_k}` for an edge `k` joining `i` and `j`. -/
def IsTriple (X Y Z : ℕ ⊕ ℕ) : Prop :=
  ∃ k i j, L.edge k = (i, j) ∧ ({X, Y, Z} : Set (ℕ ⊕ ℕ)) = {.inl i, .inl j, .inr k}

/-- `m` is a vertex on which the functional of `X` depends. -/
def Mem (m : ℕ) : ℕ ⊕ ℕ → Prop
  | .inl i => m = i
  | .inr k => m = (L.edge k).1 ∨ m = (L.edge k).2

@[simp] theorem mem_inl {m i : ℕ} : L.Mem m (.inl i) ↔ m = i := Iff.rfl

@[simp] theorem mem_inr {m k : ℕ} :
    L.Mem m (.inr k) ↔ m = (L.edge k).1 ∨ m = (L.edge k).2 := Iff.rfl

theorem ell_single_of_not_mem {m : ℕ} {X : ℕ ⊕ ℕ} (h : ¬ L.Mem m X) (c : A) :
    L.ell X (Pi.single m c) = 0 := by
  rcases X with i | k
  · simp only [mem_inl] at h
    simp [Ne.symm h]
  · simp only [mem_inr, not_or] at h
    simp [Ne.symm h.1, Ne.symm h.2]

theorem eq_zero_of_ell_single {m : ℕ} {X : ℕ ⊕ ℕ} (h : L.Mem m X) {c : A}
    (hc : L.ell X (Pi.single m c) = 0) : c = 0 := by
  have hne := L.ne
  rcases X with i | k
  · simp only [mem_inl] at h
    subst h
    simpa using hc
  · simp only [mem_inr] at h
    rcases h with rfl | rfl
    · simpa [Pi.single_apply, Ne.symm (hne k)] using hc
    · simpa [Pi.single_apply, hne k] using hc

theorem exists_ell_single {m : ℕ} {X : ℕ ⊕ ℕ} (h : L.Mem m X) (t : A) :
    ∃ d : A, L.ell X (Pi.single m d) = t := by
  have hne := L.ne
  rcases X with i | k
  · simp only [mem_inl] at h
    subst h
    exact ⟨t, by simp⟩
  · simp only [mem_inr] at h
    rcases h with rfl | rfl
    · exact ⟨t, by simp [Ne.symm (hne k)]⟩
    · exact ⟨(L.lab k).symm t, by simp [hne k]⟩

theorem Sub.swap {X Y Z : ℕ ⊕ ℕ} (h : L.Sub X Y Z) : L.Sub Y X Z :=
  fun v h1 h2 => h v h2 h1

theorem mem_of_sub_of_mem_right [Nontrivial A] {X Y Z : ℕ ⊕ ℕ} (h : L.Sub X Y Z) {m : ℕ}
    (hm : L.Mem m Z) : L.Mem m X ∨ L.Mem m Y := by
  by_contra hc
  push Not at hc
  obtain ⟨c, hc0⟩ := exists_ne (0 : A)
  exact hc0 (L.eq_zero_of_ell_single hm
    (h _ (L.ell_single_of_not_mem hc.1 c) (L.ell_single_of_not_mem hc.2 c)))

theorem mem_of_sub_of_mem_left [Nontrivial A] {X Y Z : ℕ ⊕ ℕ} (h : L.Sub X Y Z) (hYZ : Y ≠ Z)
    {m : ℕ} (hm : L.Mem m X) : L.Mem m Y ∨ L.Mem m Z := by
  by_contra hc
  push Not at hc
  obtain ⟨c, hc0⟩ := exists_ne (0 : A)
  obtain ⟨w, hw⟩ := L.joint Y Z hYZ (0, c)
  simp only [Prod.mk.injEq] at hw
  obtain ⟨d, hd⟩ := L.exists_ell_single hm (-L.ell X w)
  have := h (w + Pi.single m d) (by rw [map_add, hd, add_neg_cancel])
    (by rw [map_add, hw.1, L.ell_single_of_not_mem hc.1, add_zero])
  rw [map_add, hw.2, L.ell_single_of_not_mem hc.2, add_zero] at this
  exact hc0 this

/-- Every vertex on which one of `X`, `Y`, `Z` depends is one on which another depends. -/
def Cov (X Y Z : ℕ ⊕ ℕ) : Prop :=
  ∀ m, (L.Mem m X → L.Mem m Y ∨ L.Mem m Z) ∧ (L.Mem m Y → L.Mem m X ∨ L.Mem m Z) ∧
    (L.Mem m Z → L.Mem m X ∨ L.Mem m Y)

theorem cov_of_sub [Nontrivial A] {X Y Z : ℕ ⊕ ℕ} (h : L.Sub X Y Z) (hXZ : X ≠ Z)
    (hYZ : Y ≠ Z) : L.Cov X Y Z := fun _ =>
  ⟨L.mem_of_sub_of_mem_left h hYZ, L.mem_of_sub_of_mem_left h.swap hXZ,
    L.mem_of_sub_of_mem_right h⟩

theorem Cov.swap12 {X Y Z : ℕ ⊕ ℕ} (h : L.Cov X Y Z) : L.Cov Y X Z := by
  intro m; have := h m; tauto

theorem Cov.swap23 {X Y Z : ℕ ⊕ ℕ} (h : L.Cov X Y Z) : L.Cov X Z Y := by
  intro m; have := h m; tauto

theorem IsTriple.swap12 {X Y Z : ℕ ⊕ ℕ} (h : L.IsTriple X Y Z) : L.IsTriple Y X Z := by
  obtain ⟨k, i, j, he, hs⟩ := h
  exact ⟨k, i, j, he, by rw [← hs, Set.insert_comm]⟩

theorem IsTriple.swap23 {X Y Z : ℕ ⊕ ℕ} (h : L.IsTriple X Y Z) : L.IsTriple X Z Y := by
  obtain ⟨k, i, j, he, hs⟩ := h
  exact ⟨k, i, j, he, by rw [← hs, Set.pair_comm]⟩

theorem adj_of_mem {p q n : ℕ} (hpq : p ≠ q) (hp : L.Mem p (.inr n)) (hq : L.Mem q (.inr n)) :
    L.Adj p q := by
  simp only [mem_inr] at hp hq
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl
  · exact absurd rfl hpq
  · exact ⟨n, Or.inl rfl⟩
  · exact ⟨n, Or.inr rfl⟩
  · exact absurd rfl hpq

theorem eq_of_mem_mem {k l : ℕ} (ha : L.Mem (L.edge k).1 (.inr l))
    (hb : L.Mem (L.edge k).2 (.inr l)) : k = l := by
  apply L.simple
  have h1 := L.ne k
  have h2 := L.ne l
  simp only [mem_inr] at ha hb
  ext x
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

theorem cov_hhh {i j n : ℕ} (h : L.Cov (.inl i) (.inl j) (.inl n)) (hin : i ≠ n)
    (hjn : j ≠ n) : False := by
  rcases (h n).2.2 rfl with h | h
  · exact hin (h : n = i).symm
  · exact hjn (h : n = j).symm

theorem isTriple_of_cov_hhk {i j k : ℕ} (h : L.Cov (.inl i) (.inl j) (.inr k)) :
    L.IsTriple (.inl i) (.inl j) (.inr k) := by
  have h1 : (L.edge k).1 = i ∨ (L.edge k).1 = j := (h _).2.2 (Or.inl rfl)
  have h2 : (L.edge k).2 = i ∨ (L.edge k).2 = j := (h _).2.2 (Or.inr rfl)
  have hne := L.ne k
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact absurd (h1.trans h2.symm) hne
  · exact ⟨k, i, j, Prod.ext h1 h2, rfl⟩
  · exact ⟨k, j, i, Prod.ext h1 h2, Set.insert_comm _ _ _⟩
  · exact absurd (h1.trans h2.symm) hne

theorem cov_hkk {i k l : ℕ} (h : L.Cov (.inl i) (.inr k) (.inr l)) (hkl : k ≠ l) : False := by
  have hi : i = (L.edge k).1 ∨ i = (L.edge k).2 ∨ i = (L.edge l).1 ∨ i = (L.edge l).2 := by
    have := (h i).1 rfl; simp only [mem_inr] at this; tauto
  have ha := (h (L.edge k).1).2.1 (Or.inl rfl)
  have hb := (h (L.edge k).2).2.1 (Or.inr rfl)
  have hc := (h (L.edge l).1).2.2 (Or.inl rfl)
  have hd := (h (L.edge l).2).2.2 (Or.inr rfl)
  simp only [mem_inl, mem_inr] at ha hb hc hd
  have h1 := L.ne k
  have h2 := L.ne l
  have key : ((L.edge k).1 = (L.edge l).1 ∨ (L.edge k).1 = (L.edge l).2) ∧
      ((L.edge k).2 = (L.edge l).1 ∨ (L.edge k).2 = (L.edge l).2) := by omega
  exact hkl (L.eq_of_mem_mem key.1 key.2)

theorem cov_kkk_aux {k l n x : ℕ} (h : L.Cov (.inr k) (.inr l) (.inr n)) (hkl : k ≠ l)
    (ha : L.Mem (L.edge k).1 (.inr l)) (hx : L.Mem x (.inr l)) (hxa : x ≠ (L.edge k).1) :
    False := by
  have hbl : ¬ L.Mem (L.edge k).2 (.inr l) := fun hb => hkl (L.eq_of_mem_mem ha hb)
  have hbn : L.Mem (L.edge k).2 (.inr n) := ((h _).1 (Or.inr rfl)).resolve_left hbl
  have hbx : (L.edge k).2 ≠ x := fun e => hbl (e ▸ hx)
  have hxn : L.Mem x (.inr n) := by
    refine ((h x).2.1 hx).resolve_left ?_
    simp only [mem_inr]
    omega
  exact L.trifree _ _ x (L.adj_of_mem (L.ne k) (Or.inl rfl) (Or.inr rfl))
    (L.adj_of_mem hbx hbn hxn) (L.adj_of_mem (Ne.symm hxa) ha hx)

theorem cov_kkk_aux' {k l n : ℕ} (h : L.Cov (.inr k) (.inr l) (.inr n)) (hkl : k ≠ l)
    (ha : L.Mem (L.edge k).1 (.inr l)) : False := by
  have hl := L.ne l
  rcases ha' : ha with e | e
  · exact L.cov_kkk_aux h hkl ha (x := (L.edge l).2) (Or.inr rfl) (by rw [e]; exact Ne.symm hl)
  · exact L.cov_kkk_aux h hkl ha (x := (L.edge l).1) (Or.inl rfl) (by rw [e]; exact hl)

theorem cov_kkk {k l n : ℕ} (h : L.Cov (.inr k) (.inr l) (.inr n)) (hkl : k ≠ l)
    (hkn : k ≠ n) : False := by
  rcases (h _).1 (Or.inl rfl) with ha | ha
  · exact L.cov_kkk_aux' h hkl ha
  · exact L.cov_kkk_aux' h.swap23 hkn ha

theorem sub_of_isTriple {X Y Z : ℕ ⊕ ℕ} (hXY : X ≠ Y) (hXZ : X ≠ Z) (hYZ : Y ≠ Z)
    (h : L.IsTriple X Y Z) : L.Sub X Y Z := by
  obtain ⟨k, i, j, he, hs⟩ := h
  have hmem : ∀ W ∈ ({X, Y, Z} : Set (ℕ ⊕ ℕ)), W = .inl i ∨ W = .inl j ∨ W = .inr k := by
    intro W hW
    rw [hs] at hW
    simpa only [Set.mem_insert_iff, Set.mem_singleton_iff] using hW
  have hX := hmem X (by simp)
  have hY := hmem Y (by simp)
  have hZ := hmem Z (by simp)
  have hk : ∀ v : ℕ → A, L.ell (.inr k) v = v i + L.lab k (v j) := by
    intro v; simp [he]
  rcases hX with rfl | rfl | rfl <;> rcases hY with rfl | rfl | rfl <;>
    rcases hZ with rfl | rfl | rfl <;>
    first
    | exact absurd rfl ‹_›
    | (intro v h1 h2; simp only [hk, ell_inl] at h1 h2 ⊢; simp_all)

/-- Lemma 2.4: the triple hypergraph. (The statement does not need `[TopologicalSpace A]`.) -/
theorem sub_iff_isTriple [Nontrivial A] (X Y Z : ℕ ⊕ ℕ) (hXY : X ≠ Y) (hXZ : X ≠ Z)
    (hYZ : Y ≠ Z) : L.Sub X Y Z ↔ L.IsTriple X Y Z := by
  refine ⟨fun h => ?_, L.sub_of_isTriple hXY hXZ hYZ⟩
  have hc := L.cov_of_sub h hXZ hYZ
  rcases X with i | k <;> rcases Y with j | l <;> rcases Z with n | o <;>
    simp only [ne_eq, reduceCtorEq, not_false_eq_true, Sum.inl.injEq, Sum.inr.injEq]
      at hXY hXZ hYZ
  · exact (L.cov_hhh hc hXZ hYZ).elim
  · exact L.isTriple_of_cov_hhk hc
  · exact (L.isTriple_of_cov_hhk hc.swap23).swap23
  · exact (L.cov_hkk hc hYZ).elim
  · exact ((L.isTriple_of_cov_hhk hc.swap12.swap23).swap23).swap12
  · exact (L.cov_hkk hc.swap12 hXZ).elim
  · exact (L.cov_hkk hc.swap23.swap12 hXY).elim
  · exact (L.cov_kkk hc hXY hXZ).elim

end LGraph

end TopologyByExample.CosetTopologyGroup

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.CosetTopologyGroup.GraphRigid
section _Consolidated_010

/-!
# Coset topology Boolean group: rigidity of the labelled-graph generator family

Lemma 5.5 (a generator permutation preserving the triples is the identity when the graph is
asymmetric) and the first half of Lemma 5.6 (a map preserving all generator cosets acts
coordinatewise by additive bijections intertwined along edges).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set

variable {A : Type} [AddCommGroup A]

namespace LGraph

variable (L : LGraph A)

section Triple

variable [Nontrivial A]

/-- `X`, `Y`, `Z` are pairwise distinct and `X ∩ Y ⊆ Z` for the kernels. -/
def DSub (X Y Z : ℕ ⊕ ℕ) : Prop := X ≠ Y ∧ X ≠ Z ∧ Y ≠ Z ∧ L.Sub X Y Z

/-- Every two distinct-kernel triples through `X` share their second entry with the first. -/
def UniqTriple (X : ℕ ⊕ ℕ) : Prop :=
  ∀ Y Z Y' Z', L.DSub X Y Z → L.DSub X Y' Z' → Y' = Y ∨ Y' = Z

theorem dSub_iff (X Y Z : ℕ ⊕ ℕ) :
    L.DSub X Y Z ↔ X ≠ Y ∧ X ≠ Z ∧ Y ≠ Z ∧ L.IsTriple X Y Z := by
  constructor
  · rintro ⟨h1, h2, h3, h⟩
    exact ⟨h1, h2, h3, (L.sub_iff_isTriple X Y Z h1 h2 h3).1 h⟩
  · rintro ⟨h1, h2, h3, h⟩
    exact ⟨h1, h2, h3, (L.sub_iff_isTriple X Y Z h1 h2 h3).2 h⟩

omit [Nontrivial A] in
theorem isTriple_iff_mem {X Y Z : ℕ ⊕ ℕ} : L.IsTriple X Y Z ↔ ∃ k i j, L.edge k = (i, j) ∧
    ∀ W, (W = X ∨ W = Y ∨ W = Z) ↔ (W = .inl i ∨ W = .inl j ∨ W = .inr k) := by
  unfold IsTriple
  simp only [Set.ext_iff, Set.mem_insert_iff, Set.mem_singleton_iff]

theorem dSub_inr {k : ℕ} {Y Z : ℕ ⊕ ℕ} (h : L.DSub (.inr k) Y Z) :
    ∃ i j, L.edge k = (i, j) ∧ (Y = .inl i ∨ Y = .inl j) ∧ (Z = .inl i ∨ Z = .inl j) := by
  obtain ⟨h1, h2, h3, ht⟩ := (L.dSub_iff _ _ _).1 h
  obtain ⟨k', i, j, he, hW⟩ := L.isTriple_iff_mem.1 ht
  have hk : k = k' := by
    have := (hW (.inr k)).1 (Or.inl rfl)
    simpa using this
  subst hk
  have hY := (hW Y).1 (Or.inr (Or.inl rfl))
  have hZ := (hW Z).1 (Or.inr (Or.inr rfl))
  refine ⟨i, j, he, ?_, ?_⟩
  · rcases hY with hY | hY | hY
    · exact Or.inl hY
    · exact Or.inr hY
    · exact absurd hY.symm h1
  · rcases hZ with hZ | hZ | hZ
    · exact Or.inl hZ
    · exact Or.inr hZ
    · exact absurd hZ.symm h2

theorem dSub_inl_inl_inr {a b k : ℕ} (h : L.DSub (.inl a) (.inl b) (.inr k)) :
    L.edge k = (a, b) ∨ L.edge k = (b, a) := by
  obtain ⟨h1, -, -, ht⟩ := (L.dSub_iff _ _ _).1 h
  obtain ⟨k', i, j, he, hW⟩ := L.isTriple_iff_mem.1 ht
  have hk : k = k' := by simpa using (hW (.inr k)).1 (Or.inr (Or.inr rfl))
  subst hk
  have ha : a = i ∨ a = j := by simpa using (hW (.inl a)).1 (Or.inl rfl)
  have hb : b = i ∨ b = j := by simpa using (hW (.inl b)).1 (Or.inr (Or.inl rfl))
  have hab : a ≠ b := fun e => h1 (by rw [e])
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · exact absurd rfl hab
  · exact Or.inl he
  · exact Or.inr he
  · exact absurd rfl hab

theorem dSub_of_edge {a b k : ℕ} (he : L.edge k = (a, b)) :
    L.DSub (.inr k) (.inl a) (.inl b) ∧ L.DSub (.inl a) (.inl b) (.inr k) ∧
      L.DSub (.inl b) (.inl a) (.inr k) := by
  have hab : a ≠ b := by have := L.ne k; rwa [he] at this
  have hab' : (Sum.inl a : ℕ ⊕ ℕ) ≠ .inl b := fun e => hab (Sum.inl_injective e)
  refine ⟨(L.dSub_iff _ _ _).2 ⟨Sum.inr_ne_inl, Sum.inr_ne_inl, hab', ?_⟩,
    (L.dSub_iff _ _ _).2 ⟨hab', Sum.inl_ne_inr, Sum.inl_ne_inr, ?_⟩,
    (L.dSub_iff _ _ _).2 ⟨hab'.symm, Sum.inl_ne_inr, Sum.inl_ne_inr, ?_⟩⟩ <;>
  exact L.isTriple_iff_mem.2 ⟨k, a, b, he, fun W => by tauto⟩

theorem uniqTriple_inr (k : ℕ) : L.UniqTriple (.inr k) := by
  intro Y Z Y' Z' h h'
  obtain ⟨i, j, he, hY, hZ⟩ := L.dSub_inr h
  obtain ⟨i', j', he', hY', -⟩ := L.dSub_inr h'
  rw [he] at he'
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj he'
  have hYZ := h.2.2.1
  rcases hY with rfl | rfl <;> rcases hZ with rfl | rfl <;> rcases hY' with rfl | rfl <;>
    simp_all

theorem not_uniqTriple_inl (i : ℕ) : ¬ L.UniqTriple (.inl i) := by
  intro hQ
  obtain ⟨j, l, hjl, ⟨k, hk⟩, ⟨k', hk'⟩⟩ := L.deg2 i
  have t1 : L.DSub (.inl i) (.inl j) (.inr k) := by
    rcases hk with hk | hk
    · exact (L.dSub_of_edge hk).2.1
    · exact (L.dSub_of_edge hk).2.2
  have t2 : L.DSub (.inl i) (.inl l) (.inr k') := by
    rcases hk' with hk' | hk'
    · exact (L.dSub_of_edge hk').2.1
    · exact (L.dSub_of_edge hk').2.2
  rcases hQ _ _ _ _ t1 t2 with h | h
  · exact hjl (Sum.inl_injective h).symm
  · exact Sum.inl_ne_inr h

theorem uniqTriple_iff (X : ℕ ⊕ ℕ) : L.UniqTriple X ↔ X.isRight := by
  cases X with
  | inl i => simpa using L.not_uniqTriple_inl i
  | inr k => simpa using L.uniqTriple_inr k

section Preserve

variable {L} {ψ : (ℕ ⊕ ℕ) ≃ (ℕ ⊕ ℕ)} (hψ : ∀ X Y Z, L.Sub X Y Z ↔ L.Sub (ψ X) (ψ Y) (ψ Z))
include hψ

omit [Nontrivial A] in
theorem dSub_map (X Y Z : ℕ ⊕ ℕ) : L.DSub X Y Z ↔ L.DSub (ψ X) (ψ Y) (ψ Z) := by
  simp only [DSub, ψ.injective.ne_iff, ← hψ]

omit [Nontrivial A] in
theorem uniqTriple_map (X : ℕ ⊕ ℕ) : L.UniqTriple (ψ X) ↔ L.UniqTriple X := by
  constructor
  · intro hQ Y Z Y' Z' h h'
    rcases hQ _ _ _ _ ((dSub_map hψ _ _ _).1 h) ((dSub_map hψ _ _ _).1 h') with e | e
    · exact Or.inl (ψ.injective e)
    · exact Or.inr (ψ.injective e)
  · intro hQ Y Z Y' Z' h h'
    obtain ⟨Y, rfl⟩ := ψ.surjective Y
    obtain ⟨Z, rfl⟩ := ψ.surjective Z
    obtain ⟨Y', rfl⟩ := ψ.surjective Y'
    obtain ⟨Z', rfl⟩ := ψ.surjective Z'
    rcases hQ _ _ _ _ ((dSub_map hψ _ _ _).2 h) ((dSub_map hψ _ _ _).2 h') with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr rfl

theorem isRight_map (X : ℕ ⊕ ℕ) : (ψ X).isRight = X.isRight := by
  have := uniqTriple_map hψ X
  rw [L.uniqTriple_iff, L.uniqTriple_iff] at this
  simpa using this

theorem exists_map_inl (i : ℕ) : ∃ j, ψ (.inl i) = .inl j := by
  have := isRight_map hψ (.inl i)
  cases h : ψ (.inl i) with
  | inl j => exact ⟨j, rfl⟩
  | inr k => rw [h] at this; simp at this

theorem exists_map_inr (k : ℕ) : ∃ k', ψ (.inr k) = .inr k' := by
  have := isRight_map hψ (.inr k)
  cases h : ψ (.inr k) with
  | inl j => rw [h] at this; simp at this
  | inr k' => exact ⟨k', rfl⟩

theorem adj_map {f : ℕ → ℕ} (hf : ∀ i, ψ (.inl i) = .inl (f i)) {a b : ℕ} (h : L.Adj a b) :
    L.Adj (f a) (f b) := by
  obtain ⟨k, hk⟩ := h
  have t : L.DSub (.inl a) (.inl b) (.inr k) := by
    rcases hk with hk | hk
    · exact (L.dSub_of_edge hk).2.1
    · exact (L.dSub_of_edge hk).2.2
  obtain ⟨k', hk'⟩ := exists_map_inr hψ k
  have t' := (dSub_map hψ _ _ _).1 t
  rw [hf, hf, hk'] at t'
  exact ⟨k', L.dSub_inl_inl_inr t'⟩

end Preserve

end Triple

/-- Lemma 5.5. (The statement needs `A` nontrivial: for trivial `A` every `Sub` holds.) -/
theorem phi_eq_refl [Nontrivial A]
    (hasym : ∀ π : ℕ ≃ ℕ, (∀ a b, L.Adj a b ↔ L.Adj (π a) (π b)) → π = Equiv.refl ℕ)
    (φ : (ℕ ⊕ ℕ) ≃ (ℕ ⊕ ℕ)) (hφ : ∀ X Y Z, L.Sub X Y Z ↔ L.Sub (φ X) (φ Y) (φ Z)) :
    φ = Equiv.refl _ := by
  have hφ' : ∀ X Y Z, L.Sub X Y Z ↔ L.Sub (φ.symm X) (φ.symm Y) (φ.symm Z) := by
    intro X Y Z
    rw [hφ (φ.symm X), φ.apply_symm_apply, φ.apply_symm_apply, φ.apply_symm_apply]
  choose f hf using exists_map_inl hφ
  choose g hg using exists_map_inl hφ'
  have hgf : ∀ i, g (f i) = i := fun i => by
    have := hg (f i)
    rw [← hf, φ.symm_apply_apply] at this
    exact (Sum.inl_injective this).symm
  have hfg : ∀ i, f (g i) = i := fun i => by
    have := hf (g i)
    rw [← hg, φ.apply_symm_apply] at this
    exact (Sum.inl_injective this).symm
  let π : ℕ ≃ ℕ := ⟨f, g, hgf, hfg⟩
  have hπ := hasym π fun a b => ⟨adj_map hφ hf, fun h => by
    have := adj_map hφ' hg h
    exact (hgf a ▸ hgf b ▸ this :)⟩
  have hfid : ∀ i, f i = i := fun i => congrArg (fun e : ℕ ≃ ℕ => e i) hπ
  ext1 X
  cases X with
  | inl i => rw [hf, hfid]; rfl
  | inr k =>
    obtain ⟨k', hk'⟩ := exists_map_inr hφ k
    obtain ⟨a, b, he⟩ : ∃ a b, L.edge k = (a, b) := ⟨_, _, rfl⟩
    have t' := (dSub_map hφ _ _ _).1 (L.dSub_of_edge he).1
    rw [hk', hf, hf, hfid, hfid] at t'
    obtain ⟨i, j, he', hY, hZ⟩ := L.dSub_inr t'
    have hab : a ≠ b := by have := L.ne k; rwa [he] at this
    have hpair : ({(L.edge k').1, (L.edge k').2} : Set ℕ) = {(L.edge k).1, (L.edge k).2} := by
      rw [he, he']
      simp only [Sum.inl.injEq] at hY hZ
      rcases hY with rfl | rfl <;> rcases hZ with rfl | rfl
      · exact absurd rfl hab
      · rfl
      · exact Set.pair_comm _ _
      · exact absurd rfl hab
    rw [hk', L.simple k' k hpair]
    rfl

end LGraph

end TopologyByExample.CosetTopologyGroup

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.CosetTopologyGroup.Space
section _Consolidated_011

/-!
# The coset-topology Boolean group

The Boolean group `A^ℕ`, `A = F₂[x, x⁻¹]`, carrying a coset topology whose closed sets are
intersections of finite unions of cosets of coordinate subgroups and edge-labelled subgroups of an
asymmetric graph, together with product-nowhere-dense sets. Its homeomorphisms are exactly the
translations, every compact set is finite and the space is hyperconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set

/-- The coset-topology Boolean group built from the concrete asymmetric graph. -/
abbrev Space : Type := Tau concrete.setup

/-- Every homeomorphism of the concrete coset-topology space is a translation. -/
theorem concrete_rigid : concrete.setup.Rigid := by
  refine ⟨LA_boolean, fun f => ⟨f 0, fun v => ?_⟩⟩
  let f' : Tau concrete.setup ≃ₜ Tau concrete.setup := f.trans (concrete.setup.translate (f 0))
  have hf' : ∀ w, f' w = f w + f 0 := fun w => concrete.setup.translate_apply _ _
  have hbool : ∀ w : Tau concrete.setup, w + w = 0 := fun w => by
    show (w : ℕ → LA) + (w : ℕ → LA) = 0
    funext i
    exact LA_boolean _
  have hf'0 : f' 0 = 0 := by rw [hf']; exact hbool _
  obtain ⟨φ, hφ⟩ := concrete.setup.exists_phi f' hf'0 LA_boolean
  have key : ∀ X (w : ℕ → LA), concrete.ell X w = 0 ↔ concrete.ell (φ X) (f' w) = 0 := by
    intro X w
    have := hφ X 0 w
    rw [show f' (0 : ℕ → LA) = (0 : Tau concrete.setup) from hf'0] at this
    simpa using this
  have hsub : ∀ X Y Z, concrete.Sub X Y Z ↔ concrete.Sub (φ X) (φ Y) (φ Z) := by
    intro X Y Z
    constructor
    · intro h w hX hY
      have hw : f' (f'.symm w) = w := f'.apply_symm_apply w
      rw [← hw] at hX hY ⊢
      exact (key Z _).1 (h _ ((key X _).2 hX) ((key Y _).2 hY))
    · intro h w hX hY
      exact (key Z w).2 (h _ ((key X w).1 hX) ((key Y w).1 hY))
  have hφ1 : φ = Equiv.refl _ := concrete.phi_eq_refl concrete_asym φ hsub
  have h : ∀ (X : ℕ ⊕ ℕ) (c w : ℕ → LA),
      concrete.ell X (w + c) = 0 ↔ concrete.ell X (f' w + f' c) = 0 := by
    intro X c w
    have := hφ X c w
    rw [hφ1] at this
    simpa using this
  obtain ⟨g, hg, hbij, h0, hadd, hlab⟩ :=
    concrete.coords LA_boolean (fun w => f' w) f'.bijective hf'0 h
  have hid : f' v = v := by
    funext i
    exact (hg v i).trans (coords_id g hbij h0 hadd hlab i (v i))
  have : f v + f 0 = v := (hf' v).symm.trans hid
  calc f v = f v + f 0 + f 0 := by rw [add_assoc, hbool, add_zero]
    _ = v + f 0 := by rw [this]

end TopologyByExample.CosetTopologyGroup

end

end _Consolidated_011
