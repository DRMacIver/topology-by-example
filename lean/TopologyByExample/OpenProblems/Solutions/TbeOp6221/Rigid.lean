/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6221.Basic

/-!
# TBE-OP-6221: homeomorphisms permute the generator cosets

Cosets of generators are the maximal irreducible proper τ-closed sets. Hence a homeomorphism
fixing `0` induces a bijection `φ` of the generators with `f(c + X) = f c + φ X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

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

end TopologyByExample.OpenProblems.Solutions.TbeOp6221
