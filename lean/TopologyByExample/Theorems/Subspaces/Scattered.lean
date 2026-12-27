/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.FiniteSupport
public import TopologyByExample.Theorems.Subspaces.OnePointSupport
public import TopologyByExample.Operators.OnePoint
import all TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems

/-!
# Normal subspaces of scattered Corson compacta

Alster's point-finite refinement argument gives a separating point-finite
family of clopen sets in any scattered Corson compactum. Their indicators
give a finite-support presentation. Consequently every normal subspace is
countably paracompact. A locally compact scattered subspace of an
arbitrary Corson compactum has a scattered Corson one-point
compactification, so the same conclusion applies to it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

universe u

variable {X : Type u} [TopologicalSpace X]

namespace ClopenSupports

private def Separates (S : Set X) : Prop :=
  ∃ A : Set (Set X), (∀ U ∈ A, IsClopen U) ∧ (∀ x, {U ∈ A | x ∈ U}.Finite) ∧
    ∀ x ∈ S, ∀ y ∈ S, (∀ U ∈ A, x ∈ U ↔ y ∈ U) → x = y

private theorem glue {S : Set X} {V : Set (Set X)} (hv : ∀ U ∈ V, IsClopen U)
    (hf : ∀ x, {U ∈ V | x ∈ U}.Finite) (hl : ∀ U ∈ V, Separates U)
    (hs : (S \ ⋃₀ V).Subsingleton) : Separates S := by
  classical
  choose A ha hp he using fun U : V ↦ hl _ U.property
  let B (U : V) := (fun W ↦ U.val ∩ W) '' A U
  refine ⟨V ∪ ⋃ U, B U, ?_, fun x ↦ ?_, fun x hx y hy eq ↦ ?_⟩
  · rintro U (h | h)
    · exact hv U h
    obtain ⟨Q, W, hw, rfl⟩ := mem_iUnion.mp h
    exact (hv Q Q.property).inter (ha Q W hw)
  · let T := {U : V | x ∈ U.val}
    have ht : T.Finite := ((hf x).preimage (f := Subtype.val) Subtype.val_injective.injOn).subset
      fun U hu ↦ ⟨U.property, hu⟩
    refine ((hf x).union (ht.biUnion fun U _ ↦
      (hp U x).image (fun W ↦ U.val ∩ W))).subset ?_
    rintro W ⟨h | h, hx⟩
    · exact .inl ⟨h, hx⟩
    obtain ⟨U, Q, hQ, rfl⟩ := mem_iUnion.mp h
    exact .inr (mem_iUnion₂.mpr ⟨U, hx.1, Q, ⟨hQ, hx.2⟩, rfl⟩)
  · by_cases h : x ∈ ⋃₀ V
    · obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp h
      have hyu := (eq U (.inl hu)).mp hxu
      refine he ⟨U, hu⟩ x hxu y hyu fun Q hQ ↦ ?_
      have e := eq (U ∩ Q) (.inr (mem_iUnion.mpr ⟨⟨U, hu⟩, Q, hQ, rfl⟩))
      simpa only [mem_inter_iff, hxu, hyu, true_and] using e
    · refine hs ⟨hx, h⟩ ⟨hy, fun h' ↦ ?_⟩
      obtain ⟨U, hu, hyu⟩ := mem_sUnion.mp h'
      exact h (mem_sUnion.mpr ⟨U, hu, (eq U (.inl hu)).mpr hyu⟩)

-- A compact subset of the region where separation is possible is
-- covered by finitely many of the witnesses.
private theorem on_compact {S : Set X} (hs : IsCompact S)
    (h : ∀ x ∈ S, ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ Separates U) : Separates S := by
  choose U hu hx hsep using fun x : S ↦ h x x.property
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover U (fun x ↦ (hu x).isOpen)
    fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩
  refine glue (V := U '' (t : Set S)) (by rintro _ ⟨x, -, rfl⟩; exact hu x)
    (fun _ ↦ (t.finite_toSet.image _).subset fun _ h ↦ h.1)
    (by rintro _ ⟨x, -, rfl⟩; exact hsep x) ?_
  rw [sUnion_image]
  change (S \ ⋃ x ∈ t, U x).Subsingleton
  rw [sdiff_eq_empty.mpr ht]
  exact subsingleton_empty

variable [CompactSpace X] [ZeroDimensionalSpace X]

private theorem clopen_between {S U : Set X} (hs : IsClosed S) (hu : IsOpen U) (h : S ⊆ U) :
    ∃ V, IsClopen V ∧ S ⊆ V ∧ V ⊆ U := by
  choose V hv hx hsub using fun x : S ↦ exists_isClopen_mem_of_isOpen hu (h x.property)
  obtain ⟨t, ht⟩ := hs.isCompact.elim_finite_subcover V (fun x ↦ (hv x).isOpen)
    fun x hy ↦ mem_iUnion.mpr ⟨⟨x, hy⟩, hx _⟩
  exact ⟨_, isClopen_biUnion_finset (s := t) (fun x _ ↦ hv x), ht,
    iUnion₂_subset fun x _ ↦ hsub x⟩

-- Cover a punctured clopen set by clopens counted by the coordinates
-- where a point differs from the puncture.
private theorem puncture [h : CorsonCompactSpace X] [ScatteredSpace X]
    {S : Set X} (hs : IsClopen S) (p : X) :
    ∃ V : Set (Set X), (∀ U ∈ V, IsClopen U) ∧ (∀ x, {U ∈ V | x ∈ U}.Finite) ∧
      ⋃₀ V = S \ {p} := by
  classical
  obtain ⟨Γ, f, hf, hc⟩ := h.out.2.2
  let D (i : Γ) := {x | f x i ≠ f p i}
  let A (i : Γ) (n : ℕ) := {x | 1 / ((n : ℝ) + 1) ≤ |f x i - f p i|}
  have ex (q : Γ × ℕ) : ∃ V, IsClopen V ∧ S ∩ A q.1 q.2 ⊆ V ∧ V ⊆ S ∩ D q.1 := by
    have hcont := (continuous_apply q.1).comp hf.continuous
    apply clopen_between (hs.isClosed.inter
      (isClosed_le continuous_const (hcont.sub continuous_const).abs))
      (hs.isOpen.inter (isOpen_ne_fun hcont continuous_const))
    intro x hx
    refine ⟨hx.1, fun eq ↦ ?_⟩
    have hl : 1 / ((q.2 : ℝ) + 1) ≤ |f x q.1 - f p q.1| := hx.2
    change f x q.1 = f p q.1 at eq
    rw [eq, sub_self, abs_zero] at hl
    exact (not_lt.mpr hl) (by positivity)
  choose U hu ha hd using ex
  have hp (x) : {W ∈ range U | x ∈ W}.Countable := by
    refine ((((hc x).union (hc p)).prod (countable_univ (α := ℕ))).image U).mono ?_
    rintro _ ⟨⟨q, rfl⟩, hx⟩
    refine ⟨q, ⟨?_, trivial⟩, rfl⟩
    exact or_iff_not_imp_left.mpr fun h' hp ↦
      (hd q hx).2 ((not_ne_iff.mp h').trans hp.symm)
  obtain ⟨V, hv, hfin, hun⟩ := CompactHausdorff.alster_pointFinite_refinement
    _ (range U) le_rfl (forall_mem_range.mpr hu) hp
  refine ⟨V, fun v h ↦ (hv v h).1, hfin, hun.trans ?_⟩
  rw [sUnion_range]
  apply Subset.antisymm
  · refine iUnion_subset fun q x hx ↦ ⟨(hd q hx).1, fun he ↦ ?_⟩
    exact (hd q hx).2 (congrFun (congrArg f (mem_singleton_iff.mp he)) _)
  · rintro x ⟨hx, hne⟩
    obtain ⟨i, hi⟩ := not_forall.mp (fun he ↦ hne (hf.injective (funext he)))
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hi))
    exact mem_iUnion.mpr ⟨(i, n), ha (i, n) ⟨hx, hn.le⟩⟩

private theorem all_points [CorsonCompactSpace X] [h : ScatteredSpace X] :
    Separates (univ : Set X) := by
  classical
  let G := {x : X | ∃ U, IsClopen U ∧ x ∈ U ∧ Separates U}
  apply on_compact isCompact_univ
  suffices Gᶜ = ∅ from fun x _ ↦ Classical.byContradiction fun hx ↦
    notMem_empty x (this.subset hx)
  by_contra hne
  obtain ⟨p, hp, O, hO, ho⟩ :=
    (scatteredSpace_iff_exists_isolated.mp h) Gᶜ (ne_empty_iff_nonempty.mp hne)
  obtain ⟨W, hw, hwo, hwp⟩ := mem_nhds_iff.mp hO
  obtain ⟨S, hs, hps, hsw⟩ := exists_isClopen_mem_of_isOpen hwo hwp
  obtain ⟨V, hv, hf, hV⟩ := puncture hs p
  refine hp ⟨S, hs, hps, glue hv hf (fun U hu ↦ ?_) ?_⟩
  · apply on_compact (hv U hu).isClosed.isCompact
    intro x hx
    have hxp : x ∈ S \ {p} := hV.subset (mem_sUnion.mpr ⟨U, hu, hx⟩)
    exact Classical.byContradiction fun h' ↦ hxp.2 (ho ⟨hw (hsw hxp.1), h'⟩)
  · rw [hV]
    have sub : S \ (S \ {p}) ⊆ {p} := fun x hx ↦
      Classical.byContradiction fun h ↦ hx.2 ⟨hx.1, h⟩
    exact fun _ hx _ hy ↦ subsingleton_singleton (sub hx) (sub hy)

omit [ZeroDimensionalSpace X] in
private theorem embedding [T2Space X] (h : Separates (univ : Set X)) :
    ∃ (Γ : Type u) (e : X → Γ → ℝ), IsEmbedding e ∧
      (∀ x, {i | e x i ≠ 0}.Finite) ∧ ∀ x i, e x i = 0 ∨ e x i = 1 := by
  classical
  obtain ⟨A, ha, hp, hsep⟩ := h
  let e (x : X) (U : A) := U.val.indicator (fun _ ↦ (1 : ℝ)) x
  have hc : Continuous e :=
    continuous_pi fun U ↦ (ha U U.property).continuous_indicator continuous_const
  have hi : Function.Injective e := by
    intro x y eq
    refine hsep x trivial y trivial fun U hu ↦ ?_
    have he := congrFun eq ⟨U, hu⟩
    by_cases hx : x ∈ U <;> by_cases hy : y ∈ U <;> simp [e, hx, hy] at he ⊢
  refine ⟨A, e, (hc.isClosedEmbedding hi).isEmbedding, fun x ↦ ?_, fun x i ↦ ?_⟩
  · refine ((hp x).preimage (f := Subtype.val) Subtype.val_injective.injOn).subset ?_
    exact fun U hU ↦ ⟨U.property, mem_of_indicator_ne_zero hU⟩
  · by_cases hx : x ∈ i.val <;> simp [e, hx]

end ClopenSupports

/-- A scattered Corson compactum embeds in the finite-support part of a
real cube. The coordinates take only the values zero and one. -/
theorem finite_support_of_scattered_corson [h : CorsonCompactSpace X] [ScatteredSpace X] :
    ∃ (Γ : Type u) (e : X → Γ → ℝ), IsEmbedding e ∧
      (∀ x, {i | e x i ≠ 0}.Finite) ∧ ∀ x i, e x i = 0 ∨ e x i = 1 := by
  have : CompactSpace X := h.out.1
  have : T2Space X := h.out.2.1
  have : TotallyDisconnectedSpace X := ScatteredSpace.totallyDisconnectedSpace
  have : ZeroDimensionalSpace X := SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace
  exact ClopenSupports.embedding ClopenSupports.all_points

/-- A normal subspace of a scattered Corson compactum is countably paracompact. -/
theorem countablyParacompact_of_scattered_corson [CorsonCompactSpace X] [ScatteredSpace X]
    {Y : Type*} [TopologicalSpace Y] [NormalSpace Y] {f : Y → X} (hf : IsEmbedding f) :
    CountablyParacompactSpace Y := by
  obtain ⟨Γ, e, he, hs, -⟩ := finite_support_of_scattered_corson (X := X)
  exact countablyParacompact_of_finite_support (he.comp hf).isInducing (fun _ ↦ 0)
    (fun y ↦ hs (f y))

/-- A locally compact scattered normal subspace of a Corson compactum
is countably paracompact. -/
theorem countablyParacompact_of_locallyCompact_scattered [CorsonCompactSpace X]
    {Y : Type*} [TopologicalSpace Y] [LocallyCompactSpace Y] [ScatteredSpace Y]
    [NormalSpace Y] {f : Y → X} (hf : IsEmbedding f) :
    CountablyParacompactSpace Y := by
  have := corson_onePoint_of_locallyCompact hf
  have : ScatteredSpace (OnePoint Y) := scatteredSpace_onePoint_iff.mpr inferInstance
  exact countablyParacompact_of_scattered_corson OnePoint.isOpenEmbedding_coe.isEmbedding

end TopologyByExample.Subspaces
