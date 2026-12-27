/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.FiniteSupport
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Operators.OnePoint
import TopologyByExample.Theorems.Subspaces.Compacta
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

-- A separating family on a clopen piece gives ambient separators.
private theorem on_clopen {S : Set X} (hs : IsClopen S) [CorsonCompactSpace S]
    [ScatteredSpace X] : Separates S := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs.isClosed.isCompact
  have : ScatteredSpace S := ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  obtain ⟨A, ha, hp, he⟩ := all_points (X := S)
  let f : Set S → Set X := fun U ↦ Subtype.val '' U
  have mem (x : S) (U) : x.val ∈ f U ↔ x ∈ U :=
    Subtype.val_injective.mem_set_image
  refine ⟨f '' A, ?_, fun x ↦ ?_, fun x hx y hy eq ↦ ?_⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨hs.isClosed.isClosedMap_subtypeVal _ (ha U hu).isClosed,
      hs.isOpen.isOpenMap_subtypeVal _ (ha U hu).isOpen⟩
  · by_cases hx : x ∈ S
    · refine ((hp ⟨x, hx⟩).image f).subset ?_
      rintro _ ⟨⟨U, hu, rfl⟩, hx'⟩
      exact ⟨U, ⟨hu, (mem ⟨x, hx⟩ U).mp hx'⟩, rfl⟩
    · apply finite_empty.subset
      rintro _ ⟨⟨U, -, rfl⟩, y, -, rfl⟩
      exact (hx y.property).elim
  · refine congrArg Subtype.val (he ⟨x, hx⟩ trivial ⟨y, hy⟩ trivial fun U hu ↦ ?_)
    exact (mem ⟨x, hx⟩ U).symm.trans
      ((eq _ (mem_image_of_mem f hu)).trans (mem ⟨y, hy⟩ U))

-- At each point insist that all of its currently active coordinates
-- stay active. A point with k coordinates can then be covered at most
-- 2^k times, as the active coordinates determine the centre.
omit [CompactSpace X] in
private theorem refine_open {S U : Set X} (hs : Separates S) (hu : IsOpen U) (h : U ⊆ S) :
    ∃ V : Set (Set X), (∀ W ∈ V, IsClopen W) ∧ (∀ x, {W ∈ V | x ∈ W}.Finite) ∧
      ⋃₀ V = U := by
  obtain ⟨A, ha, hp, he⟩ := hs
  let B (y : U) := {W ∈ A | y.val ∈ W}
  have hi : Function.Injective B := by
    intro x y eq
    refine Subtype.ext (he _ (h x.property) _ (h y.property) fun W hw ↦ ?_)
    exact ⟨fun hx ↦ (show W ∈ B y from eq ▸ (show W ∈ B x from ⟨hw, hx⟩)).2,
      fun hy ↦ (show W ∈ B x from eq.symm ▸ (show W ∈ B y from ⟨hw, hy⟩)).2⟩
  choose V hv hx hsub using fun y : U ↦ exists_isClopen_mem_of_isOpen
    (hu.inter ((hp y.val).isOpen_biInter fun W hw ↦ (ha _ hw.1).isOpen))
    (show y.val ∈ _ from ⟨y.property, mem_iInter₂.mpr fun _ hw ↦ hw.2⟩)
  refine ⟨range V, forall_mem_range.mpr hv, fun x ↦ ?_, ?_⟩
  · refine (((hp x).powerset.preimage hi.injOn).image V).subset ?_
    rintro _ ⟨⟨y, rfl⟩, hy⟩
    exact ⟨y, fun W hw ↦ ⟨hw.1, mem_iInter₂.mp (hsub y hy).2 W hw⟩, rfl⟩
  · rw [sUnion_range]
    exact Subset.antisymm (iUnion_subset fun y z hz ↦ (hsub y hz).1)
      fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hx _⟩

-- Cover the open part by clopens, then use meta-Lindelöfness and
-- refine each open piece to clopens without losing point countability.
private theorem on_open [ScatteredSpace X] {U : Set X} (hu : IsOpen U)
    [hm : MetaLindelofSpace U] (hc : ∀ S : Set X, IsClopen S → S ⊆ U → CorsonCompactSpace S)
    (hs : Uᶜ.Subsingleton) : Separates (univ : Set X) := by
  classical
  let A := {W : Set U | ∃ S : Set X, IsClopen S ∧ S ⊆ U ∧ Subtype.val ⁻¹' S = W}
  have ho : ∀ W ∈ A, IsOpen W := by
    rintro _ ⟨S, h, -, rfl⟩
    exact h.isOpen.preimage continuous_subtypeVal
  have hA : ⋃₀ A = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨S, h, hx, hsub⟩ := exists_isClopen_mem_of_isOpen hu x.property
    exact mem_sUnion.mpr ⟨_, ⟨S, h, hsub, rfl⟩, hx⟩
  obtain ⟨R, hr, hp⟩ := hm.refineCover A ho hA
  have ex (W : R 0) : ∃ V : Set (Set X), (∀ S ∈ V, IsClopen S) ∧
      (∀ x, {S ∈ V | x ∈ S}.Finite) ∧ ⋃₀ V = Subtype.val '' W.val := by
    obtain ⟨_, ⟨S, h, hsub, rfl⟩, hw⟩ := (hr 0).refines W W.property
    have := hc S h hsub
    exact refine_open (on_clopen h) (hu.isOpenMap_subtypeVal W ((hr 0).isOpen W W.property))
      (image_subset_iff.mpr hw)
  choose V hv hf he using ex
  have hun : ⋃₀ (⋃ W, V W) = U := by
    rw [sUnion_iUnion]
    refine Subset.antisymm (iUnion_subset fun W ↦ ?_) fun x hx ↦ ?_
    · rw [he]
      rintro _ ⟨y, -, rfl⟩
      exact y.property
    · obtain ⟨W, hw, hy⟩ := Refinements.member (hr 0).cover ⟨x, hx⟩
      refine mem_iUnion.mpr ⟨⟨W, hw⟩, ?_⟩
      rw [he]
      exact ⟨⟨x, hx⟩, hy, rfl⟩
  have hcnt (x) : {S ∈ ⋃ W, V W | x ∈ S}.Countable := by
    by_cases hx : x ∈ U
    · let T := {W : R 0 | (⟨x, hx⟩ : U) ∈ W.val}
      have ht : T.Countable := by
        apply countable_of_injective_of_countable_image (f := Subtype.val)
          Subtype.val_injective.injOn
        refine (hp ⟨x, hx⟩).mono ?_
        rintro _ ⟨W, h, rfl⟩
        exact ⟨W.property, h⟩
      refine (ht.biUnion fun W _ ↦ (hf W x).countable).mono ?_
      rintro S ⟨h, h'⟩
      obtain ⟨W, hw⟩ := mem_iUnion.mp h
      have hm : x ∈ ⋃₀ V W := mem_sUnion.mpr ⟨_, hw, h'⟩
      rw [he] at hm
      exact mem_iUnion₂.mpr ⟨W, (Subtype.val_injective.mem_set_image
        (a := (⟨x, hx⟩ : U))).mp hm, hw, h'⟩
    · exact countable_empty.mono fun S h ↦
        (hx (hun.subset (mem_sUnion.mpr ⟨S, h.1, h.2⟩))).elim
  obtain ⟨B, hb, hfin, hB⟩ := CompactHausdorff.alster_pointFinite_refinement
    _ _ le_rfl (forall_mem_iUnion.mpr hv) hcnt
  rw [hun] at hB
  refine glue (fun S h ↦ (hb S h).1) hfin (fun S h ↦ ?_) ?_
  · have := hc S (hb S h).1 (fun x hx ↦ hB.subset (mem_sUnion.mpr ⟨S, h, hx⟩))
    exact on_clopen (hb S h).1
  · rw [hB]
    exact fun _ hx _ hy ↦ hs hx.2 hy.2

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
  classical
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

variable {Y : Type*} [TopologicalSpace Y] [LocallyCompactSpace Y] [ScatteredSpace Y]
  [h : CorsonCompactSpace X] {f : Y → X}

/-- The one-point compactification of a locally compact scattered
subspace of a Corson compactum is Corson. -/
theorem corson_onePoint_of_locallyCompact_scattered (hf : IsEmbedding f) :
    CorsonCompactSpace (OnePoint Y) := by
  have : T2Space X := h.out.2.1
  have : T2Space Y := hf.t2Space
  have : ScatteredSpace (OnePoint Y) := scatteredSpace_onePoint_iff.mpr inferInstance
  have : TotallyDisconnectedSpace (OnePoint Y) := ScatteredSpace.totallyDisconnectedSpace
  have : ZeroDimensionalSpace (OnePoint Y) :=
    SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace
  let U := range ((↑) : Y → OnePoint Y)
  let g : Y ≃ₜ U := OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph
  have he := hf.comp g.symm.isEmbedding
  have := metaLindelof_of_corson he
  have hc (S : Set (OnePoint Y)) (hs : IsClopen S) (hsub : S ⊆ U) : CorsonCompactSpace S := by
    have : CompactSpace S := isCompact_iff_compactSpace.mp hs.isClosed.isCompact
    exact corson_of_compact (he.comp (IsEmbedding.inclusion hsub))
  have hs : Uᶜ.Subsingleton := by
    rw [show Uᶜ = _ from OnePoint.compl_range_coe]
    exact subsingleton_singleton
  obtain ⟨Γ, e, h₁, h₂, -⟩ := ClopenSupports.embedding
    (ClopenSupports.on_open OnePoint.isOpen_range_coe hc hs)
  exact ⟨inferInstance, inferInstance, Γ, e, h₁, fun x ↦ (h₂ x).countable⟩

/-- A locally compact scattered normal subspace of a Corson compactum
is countably paracompact, even when the ambient space is not scattered. -/
theorem countablyParacompact_of_locallyCompact_scattered [NormalSpace Y] (hf : IsEmbedding f) :
    CountablyParacompactSpace Y := by
  have := corson_onePoint_of_locallyCompact_scattered hf
  have : ScatteredSpace (OnePoint Y) := scatteredSpace_onePoint_iff.mpr inferInstance
  exact countablyParacompact_of_scattered_corson OnePoint.isOpenEmbedding_coe.isEmbedding

end TopologyByExample.Subspaces
