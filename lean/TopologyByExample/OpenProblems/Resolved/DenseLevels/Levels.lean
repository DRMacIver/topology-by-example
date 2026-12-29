/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.GDelta.Basic

/-!
# Discrete levels in crowded monotonically normal spaces

At each stage take a maximal collection of disjoint operator neighbourhoods in the
part of a given open set that lies outside the closure of the earlier centres.
Stop at the first stage when the earlier centres are somewhere dense. In some open
patch, each nonempty open set meets every sufficiently late level of centres.
Consequently an almost disjoint family of cofinal subsets of the stage indices
gives an almost resolution of the patch. We glue these resolutions across
a maximal disjoint family of patches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.DenseLevels

open RecentProgress3Part2

variable {X : Type}

/-- A maximal disjoint selection meets every candidate. -/
private theorem select {A : Type} (P : A → Prop) (f : A → Set X)
    (h : ∀ a, P a → (f a).Nonempty) :
    ∃ S : Set A, (∀ a ∈ S, P a) ∧ S.PairwiseDisjoint f ∧
      ∀ b, P b → ∃ a ∈ S, (f b ∩ f a).Nonempty := by
  let T : Set (Set A) := {S | (∀ a ∈ S, P a) ∧ S.PairwiseDisjoint f}
  have hu (c : Set (Set A)) (hc : c ⊆ T) (hd : IsChain (· ⊆ ·) c) :
      ∃ S ∈ T, ∀ s ∈ c, s ⊆ S := by
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ hs ↦ subset_sUnion_of_mem hs⟩
    · rintro a ⟨s, hs, ha⟩
      exact (hc hs).1 a ha
    · rintro a ⟨s, hs, ha⟩ b ⟨t, ht, hb⟩ hn
      rcases hd.total hs ht with hst | hts
      · exact (hc ht).2 (hst ha) hb hn
      · exact (hc hs).2 ha (hts hb) hn
  obtain ⟨S, ⟨hs, hd⟩, hm⟩ := zorn_subset T hu
  refine ⟨S, hs, hd, ?_⟩
  intro b hb
  by_contra hn
  have hdis (a : A) (ha : a ∈ S) : Disjoint (f b) (f a) :=
    Set.disjoint_left.mpr fun _ hx hy ↦ hn ⟨a, ha, _, hx, hy⟩
  have hin : insert b S ∈ T := by
    refine ⟨?_, Set.Pairwise.insert hd fun a ha _ ↦ ⟨hdis a ha, (hdis a ha).symm⟩⟩
    rintro a (rfl | ha)
    · exact hb
    · exact hs a ha
  obtain ⟨x, hx⟩ := h b hb
  exact hn ⟨b, hm hin (subset_insert b S) (mem_insert b S), x, hx, hx⟩

variable [TopologicalSpace X]

private structure Operator (H : X → Set X → Set X) : Prop where
  patch : ∀ x U, IsOpen U → x ∈ U → IsOpen (H x U) ∧ x ∈ H x U ∧ H x U ⊆ U
  overlap : ∀ x y U V, IsOpen U → x ∈ U → IsOpen V → y ∈ V →
    (H x U ∩ H y V).Nonempty → x ∈ V ∨ y ∈ U

private theorem discrete [T1Space X] (hX : IsCrowdedSpace X) {S : Set X}
    (hs : ∀ x ∈ S, ∃ V, IsOpen V ∧ x ∈ V ∧ V ∩ S ⊆ {x}) : IsNowhereDense S := by
  apply isNowhereDense_iff_disjoint.mpr
  apply Set.disjoint_left.mpr
  intro x hx hi
  obtain ⟨V, ho, hv, hsub⟩ := hs x hx
  refine hX x ((show {x} = V ∩ interior (closure S) from ?_).symm ▸ ho.inter isOpen_interior)
  refine Subset.antisymm (singleton_subset_iff.mpr ⟨hv, hi⟩) ?_
  exact (inter_subset_inter_right V interior_subset).trans
    (ho.inter_closure.trans (closure_minimal hsub isClosed_singleton))

variable {H : X → Set X → Set X}

private def Level (H : X → Set X → Set X) (R C : Set X) : Prop :=
  C ⊆ R ∧ IsNowhereDense C ∧ (R.Nonempty → C.Nonempty) ∧
    ∀ x ∉ R, ∀ V, IsOpen V → x ∈ V → (H x V ∩ R).Nonempty → (V ∩ C).Nonempty

/-- If the operator neighbourhood of an exterior point meets the open region,
the original neighbourhood contains a selected centre. -/
private theorem exists_level [T1Space X] (hX : IsCrowdedSpace X) (h : Operator H)
    (R : Set X) (ho : IsOpen R) : ∃ C, Level H R C := by
  let P (a : X × Set X) := IsOpen a.2 ∧ a.1 ∈ a.2 ∧ a.2 ⊆ R
  let f (a : X × Set X) := H a.1 a.2
  have hmem (a) (ha : P a) : a.1 ∈ f a := (h.patch _ _ ha.1 ha.2.1).2.1
  obtain ⟨S, hs, hd, hm⟩ := select P f fun a ha ↦ ⟨_, hmem a ha⟩
  refine ⟨Prod.fst '' S, ?_, discrete hX ?_, ?_, ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    exact (hs a ha).2.2 (hs a ha).2.1
  · rintro _ ⟨a, ha, rfl⟩
    obtain ⟨h₁, h₂, -⟩ := hs a ha
    refine ⟨f a, (h.patch _ _ h₁ h₂).1, hmem a (hs a ha), ?_⟩
    rintro _ ⟨hy, b, hb, rfl⟩
    have he : a = b := by
      by_contra hn
      exact Set.disjoint_left.mp (hd ha hb hn) hy (hmem b (hs b hb))
    rw [he]
    exact mem_singleton _
  · rintro ⟨x, hx⟩
    obtain ⟨a, ha, -⟩ := hm (x, R) ⟨ho, hx, Subset.rfl⟩
    exact ⟨_, mem_image_of_mem _ ha⟩
  · rintro x hx V hv hV ⟨z, hz⟩
    have ht := (h.patch x V hv hV).1.inter ho
    obtain ⟨a, ha, w, hw, hw'⟩ := hm (z, H x V ∩ R) ⟨ht, hz, inter_subset_right⟩
    obtain ⟨h₁, h₂, h₃⟩ := hs a ha
    have hwV : w ∈ H x V := ((h.patch z _ ht hz).2.2 hw).1
    exact ⟨a.1, (h.overlap x a.1 V a.2 hv hV h₁ h₂ ⟨w, hwV, hw'⟩).resolve_left
      (fun hxa ↦ hx (h₃ hxa)), mem_image_of_mem _ ha⟩

variable {I : Type} [LinearOrder I] {W : Set X}

private def earlier (C : I → Set X) (i : I) : Set X := {x | ∃ j, ∃ _ : j < i, x ∈ C j}

private theorem levels [WellFoundedLT I] [T1Space X] (hX : IsCrowdedSpace X)
    (h : Operator H) (ho : IsOpen W) :
    ∃ C : I → Set X, ∀ i, Level H (W \ closure (earlier C i)) (C i) := by
  choose f hf using fun A : Set X ↦
    exists_level hX h (W \ closure A) (ho.sdiff isClosed_closure)
  let step (i : I) (rec : ∀ j, j < i → Set X) : Set X :=
    f {x | ∃ j, ∃ hj : j < i, x ∈ rec j hj}
  let C : I → Set X := wellFounded_lt.fix step
  refine ⟨C, fun i ↦ ?_⟩
  have he : C i = f (earlier C i) := wellFounded_lt.fix_eq step i
  rw [he]
  exact hf _

private theorem avoid {S V : Set X} (hs : IsNowhereDense S) (hv : IsOpen V)
    (hne : V.Nonempty) : (V \ closure S).Nonempty := by
  by_contra hn
  have hsub : V ⊆ closure S := fun x hx ↦ by
    by_contra hh
    exact hn ⟨x, hx, hh⟩
  exact hne.ne_empty (Set.eq_empty_of_subset_empty ((interior_maximal hsub hv).trans hs.subset))

variable {C : I → Set X}

/-- We cannot select nonempty levels throughout a sequence longer than the space. -/
private theorem stop [WellFoundedLT I] (hI : #X < #I)
    (ho : IsOpen W) (hne : W.Nonempty) (hc : ∀ i, Level H (W \ closure (earlier C i)) (C i)) :
    ∃ i, ¬IsNowhereDense (earlier C i) ∧ ∀ j < i, IsNowhereDense (earlier C j) := by
  let T : Set I := {i | ¬IsNowhereDense (earlier C i)}
  have ht : T.Nonempty := by
    by_contra hnone
    have hnon (i : I) : (C i).Nonempty := by
      have hnd : IsNowhereDense (earlier C i) := by
        by_contra hn
        exact hnone ⟨i, hn⟩
      exact (hc i).2.2.1 (avoid hnd ho hne)
    choose x hx using hnon
    have hlt (i j : I) (hij : i < j) : x i ≠ x j := by
      intro he
      exact ((hc j).1 (hx j)).2 (subset_closure (show x j ∈ earlier C j from
        ⟨i, hij, he ▸ hx i⟩))
    exact hI.not_ge (mk_le_of_injective (f := x) fun i j he ↦ le_antisymm
      (le_of_not_gt fun hji ↦ hlt j i hji he.symm) (le_of_not_gt fun hij ↦ hlt i j hij he))
  refine ⟨wellFounded_lt.min T ht, wellFounded_lt.min_mem T ht, fun j hj ↦ ?_⟩
  by_contra hn
  exact wellFounded_lt.not_lt_min T (show j ∈ T from hn) hj

private def Patch (W : Set X) : Prop :=
  IsOpen W ∧ W.Nonempty ∧ ∃ D : ℝ → Set X, (∀ r, D r ⊆ W ∧ W ⊆ closure (D r)) ∧
    ∀ r s, r ≠ s → IsNowhereDense (D r ∩ D s)

private theorem patch {i : I} (h : Operator H) (ho : IsOpen W)
    (hc : ∀ j, Level H (W \ closure (earlier C j)) (C j))
    (hi : ¬IsNowhereDense (earlier C i)) (he : ∀ j < i, IsNowhereDense (earlier C j))
    (hB : ∀ (J : Type) [LinearOrder J] [WellFoundedLT J] [Nonempty J] [NoMaxOrder J],
      ∃ B : ℝ → Set J, (∀ r, IsCofinal (B r)) ∧ ∀ r s, r ≠ s → BddAbove (B r ∩ B s))
    [WellFoundedLT I] : ∃ U ⊆ W, Patch U := by
  obtain ⟨x, hx, hix⟩ := Set.not_disjoint_iff.mp (mt isNowhereDense_iff_disjoint.mpr hi)
  obtain ⟨k, hk, hxk⟩ := hx
  let U := W ∩ interior (closure (earlier C i))
  let : Nonempty (Iio i) := ⟨⟨k, hk⟩⟩
  let : NoMaxOrder (Iio i) := by
    refine ⟨fun j ↦ ?_⟩
    by_contra hn
    apply hi
    refine IsNowhereDense.mono ?_ ((he j j.property).union (hc j).2.1)
    rintro z ⟨l, hl, hzl⟩
    rcases lt_trichotomy l j.val with hlj | hlj | hlj
    · exact Or.inl ⟨l, hlj, hzl⟩
    · exact Or.inr (hlj ▸ hzl)
    · exact (hn ⟨⟨l, hl⟩, hlj⟩).elim
  obtain ⟨B, hb, hd⟩ := hB (Iio i)
  let D (r : ℝ) := {z | z ∈ U ∧ ∃ j ∈ B r, z ∈ C j.val}
  refine ⟨U, inter_subset_left, ho.inter isOpen_interior, ⟨x, ((hc k).1 hxk).1, hix⟩,
    D, fun r ↦ ⟨fun _ hz ↦ hz.1, ?_⟩, ?_⟩
  · intro z hz
    apply mem_closure_iff.mpr
    intro V hv hzv
    have hv' : IsOpen (V ∩ U) := hv.inter (ho.inter isOpen_interior)
    have hz' : z ∈ closure (earlier C i) := interior_subset hz.2
    obtain ⟨a, ha, l, hl, hal⟩ := mem_closure_iff.mp hz' (V ∩ U) hv' ⟨hzv, hz⟩
    obtain ⟨m, hm⟩ := exists_gt (⟨l, hl⟩ : Iio i)
    obtain ⟨j, hj, hmj⟩ := hb r m
    have hlj : l < j.val := lt_of_lt_of_le hm hmj
    obtain ⟨ht, hat, hsub⟩ := h.patch a (V ∩ U) hv' ha
    obtain ⟨b, hb', hb''⟩ := avoid (he j j.property) ht ⟨a, hat⟩
    have hnot : a ∉ W \ closure (earlier C j.val) :=
      fun h' ↦ h'.2 (subset_closure ⟨l, hlj, hal⟩)
    obtain ⟨y, hy, hy'⟩ := (hc j).2.2.2 a hnot _ hv' ha
      ⟨b, hb', (hsub hb').2.1, hb''⟩
    exact ⟨y, hy.1, hy.2, j, hj, hy'⟩
  · intro r s hrs
    obtain ⟨j, hj⟩ := hd r s hrs
    obtain ⟨m, hm⟩ := exists_gt j
    refine IsNowhereDense.mono ?_ (he m m.property)
    rintro z ⟨⟨-, k₁, hk₁, hz₁⟩, -, k₂, hk₂, hz₂⟩
    have hlt (l k : Iio i) (hl : z ∈ C l) (hk : z ∈ C k) : ¬l < k :=
      fun hlk ↦ ((hc k).1 hk).2 (subset_closure ⟨l, hlk, hl⟩)
    have heq : k₂ = k₁ :=
      le_antisymm (le_of_not_gt (hlt k₁ k₂ hz₁ hz₂)) (le_of_not_gt (hlt k₂ k₁ hz₂ hz₁))
    subst k₂
    exact ⟨k₁, lt_of_le_of_lt (hj ⟨hk₁, hk₂⟩) hm, hz₁⟩

private theorem glue (h : ∀ W : Set X, IsOpen W → W.Nonempty → ∃ U ⊆ W, Patch U) :
    IsAlmostKappaResolvable X ℝ := by
  obtain ⟨S, hs, hd, hm⟩ := select (X := X) Patch id (fun _ hU ↦ hU.2.1)
  choose D hD hE using fun U : S ↦ (hs U U.property).2.2
  let G (r : ℝ) := ⋃ U, D U r
  have hsub (r : ℝ) (U : S) : U.val ∩ G r ⊆ D U r := by
    rintro x ⟨hx, hx'⟩
    obtain ⟨V, hv⟩ := mem_iUnion.mp hx'
    have he : U = V := by
      apply Subtype.ext
      by_contra hn
      exact Set.disjoint_left.mp (hd U.property V.property hn) hx ((hD V r).1 hv)
    exact he.symm ▸ hv
  refine ⟨G, fun r x ↦ mem_closure_iff.mpr ?_, ?_⟩
  · intro V hv hx
    obtain ⟨U, hsub', hu⟩ := h V hv ⟨x, hx⟩
    obtain ⟨W, hw, z, hz, hz'⟩ := hm U hu
    obtain ⟨y, hy, hy'⟩ :=
      mem_closure_iff.mp ((hD ⟨W, hw⟩ r).2 hz') _ hv (hsub' hz)
    exact ⟨y, hy, mem_iUnion.mpr ⟨_, hy'⟩⟩
  · intro r s hrs
    apply isNowhereDense_iff_disjoint.mpr
    apply Set.disjoint_left.mpr
    rintro x ⟨hxr, hxs⟩ hcl
    obtain ⟨U, hxU⟩ := mem_iUnion.mp hxr
    have hop := (hs U U.property).1
    have hx := (hD U r).1 hxU
    have hst : U.val ∩ (G r ∩ G s) ⊆ D U r ∩ D U s :=
      fun y hy ↦ ⟨hsub r U ⟨hy.1, hy.2.1⟩, hsub s U ⟨hy.1, hy.2.2⟩⟩
    have he : U.val ∩ interior (closure (G r ∩ G s)) ⊆ closure (D U r ∩ D U s) :=
      (inter_subset_inter_right _ interior_subset).trans
        (hop.inter_closure.trans (closure_mono hst))
    have hmem := interior_maximal he (hop.inter isOpen_interior) (show
      x ∈ U.val ∩ interior (closure (G r ∩ G s)) from ⟨hx, hcl⟩)
    exact (hE U r s hrs).subset hmem

/-- A cofinal family with bounded pairwise intersections on every limit well-order
suffices for almost resolvability in a crowded monotonically normal space. -/
public theorem of_cofinal (hB : ∀ (J : Type) [LinearOrder J] [WellFoundedLT J]
    [Nonempty J] [NoMaxOrder J], ∃ B : ℝ → Set J,
      (∀ r, IsCofinal (B r)) ∧ ∀ r s, r ≠ s → BddAbove (B r ∩ B s)) :
    JuhaszSoukupSzentmiklossyMonotonicallyNormalAlmostContinuumResolvable := by
  rintro Y _ ⟨hT, F, hf, hg⟩ hY
  let H (x : Y) (U : Set Y) := F x U ∩ U
  have hh : Operator H := by
    constructor
    · intro x U hu hx
      obtain ⟨ho, hv⟩ := hf x U hu hx
      exact ⟨ho.inter hu, ⟨hv, hx⟩, inter_subset_right⟩
    · rintro x y U V hu hx hv hy ⟨z, hz, hz'⟩
      exact hg x y U V hu hx hv hy ⟨z, hz.1, hz'.1⟩
  apply glue
  intro W hw hne
  let J := (Order.succ (#Y)).ord.ToType
  have hj : #Y < #J := (Order.lt_succ (#Y)).trans_eq (mk_ord_toType _).symm
  obtain ⟨C, hc⟩ := levels (I := J) hY hh hw
  obtain ⟨i, hi, he⟩ := stop hj hw hne hc
  exact patch hh hw hc hi he hB

end TopologyByExample.OpenProblems.Resolved.DenseLevels
