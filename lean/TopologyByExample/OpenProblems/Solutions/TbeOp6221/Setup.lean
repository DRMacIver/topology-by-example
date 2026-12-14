/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Constructions
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.Index

/-!
# TBE-OP-6221: the coset-generated topology `τ` on `ι → A`

Generic setup. A *generator family* is a family of continuous surjective-in-pairs homomorphisms
`ell X : (ι → A) →+ A` with `A` discrete. The `ρ`-closed sets are intersections of finite unions of
cosets of the kernels. The `τ`-closed sets are `F ∪ N` with `F` `ρ`-closed and `N` nowhere dense
for the product topology `σ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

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

end TopologyByExample.OpenProblems.Solutions.TbeOp6221
