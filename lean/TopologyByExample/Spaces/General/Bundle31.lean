/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.Topology.Sets.Opens
public import Mathlib.Topology.Spectral.Basic
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.DomainTheory.Bundle05
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.GroupsAndActions.Bundle08
public import TopologyByExample.Spaces.Polish.Bundle17
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle03
import all TopologyByExample.Theorems.AlgebraicTopology.Bundle03
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle04
import all TopologyByExample.Theorems.AlgebraicTopology.Bundle04
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexes.Bundle02
import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle08
public import TopologyByExample.Theorems.Compactness.Bundle09
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle26
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle07
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle08
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.MetricAndDimension.Bundle05
public import TopologyByExample.Theorems.MetricAndDimension.Bundle09
import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# `TopologyByExample.Spaces.General.Bundle31`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.ChenCore
section _Consolidated_001

/-!
# Core compactness by finite-coordinate limits

The selected points form a core-compact Scott space as in Yuxu Chen's
*A non-sober core-compact meet-continuous dcpo*. Instead of using an ambient
compact lattice we take an ultrafilter limit separately in each finite alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample.ChenDcpo

open Chen

/-- With any positive height margin, an arbitrary compatible mask can be
enlarged to the mask of a selected point without changing its prefix. -/
theorem realize (n : ℕ) {t : ℚ} {u : ℝ} (ht : 0 < (t : ℝ)) (htu : (t : ℝ) < u) (hu : u ≤ 1)
    {A : Mask} (hA : Fits u A) :
    ∃ x : ChenDcpo, x.val.h = t ∧ (∀ j, A j ⊆ x.val.A j) ∧
      ∀ j < n, x.val.A j = A j := by
  obtain ⟨s, hts, hsu⟩ := exists_between htu
  obtain ⟨b, hb, he⟩ := reference hsu hu hA
  obtain ⟨k, hk⟩ := eventually_atTop.mp
    ((he.and (double hts (hsu.le.trans hu))).and (eventually_ge_atTop n))
  have hleg : Legal t (initWord A k) b := by
    refine ⟨ht, htu.trans_le hu, fun i ↦ (hA i.val).trans_le (cap_anti htu.le _), ?_⟩
    intro j hj
    have hd := (hk j hj).1.2
    have hfit := hb j
    omega
  obtain ⟨a, ha, hm, htail⟩ := selection.choose_spec.seed t _ b hleg
  have hm' (j : ℕ) (hj : j < k) : (pt a 0).val.A j = A j := hm ⟨j,hj⟩
  refine ⟨pt a 0, ha, fun j ↦ ?_, fun j hj ↦ hm' j (hj.trans_le (hk k le_rfl).2)⟩
  by_cases hj : j < k
  · exact (hm' _ hj).ge
  · have := (hk j (le_of_not_gt hj)).1.1
    exact this.trans (htail _ (le_of_not_gt hj))


private theorem way_of_limit {V U : Set ChenDcpo} (hsub : V ⊆ U)
    (hlim : ∀ f : Ultrafilter ChenDcpo, V ∈ f → ∃ x ∈ U, (f : Filter ChenDcpo) ≤ 𝓝 x) :
    WayBelowOpen V U := by
  refine ⟨hsub, fun B ho hcov ↦ ?_⟩
  by_contra! hn
  have miss (F : Finset B) : ∃ x ∈ V, ∀ W ∈ F, x ∉ W.val := by
    obtain ⟨x, hx, hx'⟩ := not_subset.mp (hn (Subtype.val '' (F : Set B))
      (image_subset_iff.mpr fun W _ ↦ W.property) (F.finite_toSet.image _))
    exact ⟨x, hx, fun W hw hm ↦ hx' ⟨_, mem_image_of_mem _ hw, hm⟩⟩
  choose x hx hx' using miss
  let f := Ultrafilter.map x (Ultrafilter.of atTop)
  obtain ⟨z, hz, hle⟩ := hlim f (by
    change V ∈ (f : Filter ChenDcpo)
    unfold f
    rw [Ultrafilter.coe_map, mem_map]
    exact mem_of_superset univ_mem fun i _ ↦ hx i)
  obtain ⟨W, hw, hzw⟩ := hcov hz
  have he : ∀ᶠ i in (Ultrafilter.of (atTop : Filter (Finset B)) : Filter (Finset B)), x i ∈ W := by
    have hm := hle ((ho _ hw).mem_nhds hzw)
    unfold f at hm
    rwa [Ultrafilter.coe_map, mem_map] at hm
  let w : B := ⟨W,hw⟩
  obtain ⟨i, hi, hi'⟩ := (he.and ((eventually_ge_atTop ({w} : Finset B)).filter_mono
    (Ultrafilter.of_le _))).exists
  exact hx' i w (hi' (Finset.mem_singleton_self w)) hi

private theorem cyl_limit (f : Ultrafilter ChenDcpo) {t u : ℝ} (htu : t < u) (hu : u < 1)
    {B : Mask} {n : ℕ} (hf : cyl u B n ∈ f) :
    ∃ p ∈ cyl t B n, (f : Filter ChenDcpo) ≤ 𝓝 p := by
  have he (j : ℕ) : ∃ S, ∀ᶠ x in (f : Filter ChenDcpo), x.val.A j = S :=
    Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_,rfl⟩)
  choose A ha using he
  have hmem : ∀ᶠ x in (f : Filter ChenDcpo), x ∈ cyl u B n := hf
  have hsub (j) (hj : j < n) : A j ⊆ B j := by
    obtain ⟨x, hx, hx'⟩ := (hmem.and (ha j)).exists
    exact hx' ▸ hx.2 j hj
  have hex : ∃ p : ChenDcpo, p ∈ cyl t B n ∧ p.val.h ≤ max u 0 ∧
      ∀ j, A j ⊆ p.val.A j := by
    by_cases ht : t < 0
    · exact ⟨ground A, ⟨ht,hsub⟩, le_max_right _ _, fun _ ↦ Finset.Subset.refl _⟩
    have hpos := le_of_not_gt ht
    have hfit : Fits u A := by
      intro j
      obtain ⟨x, hx, hx'⟩ := (hmem.and (ha j)).exists
      rw [← hx']
      exact (x.val.fits (hpos.trans_lt (htu.trans hx.1)) j).trans_le (cap_anti hx.1.le j)
    obtain ⟨q, hq, hqu⟩ := exists_rat_btwn htu
    obtain ⟨p, hp, hs, hm⟩ := realize n (hpos.trans_lt hq) hqu hu.le hfit
    exact ⟨p, ⟨hq.trans_eq hp.symm, fun j hj ↦ (hm j hj).le.trans (hsub j hj)⟩,
      hp.le.trans (hqu.le.trans (le_max_left _ _)), hs⟩
  obtain ⟨p, hp, hh, hA⟩ := hex
  refine ⟨p, hp, fun U hU ↦ ?_⟩
  obtain ⟨W, hw, ho, hpw⟩ := mem_nhds_iff.mp hU
  obtain ⟨r, hr, k, hk⟩ := ho _ hpw
  have hm : ∀ᶠ x in (f : Filter ChenDcpo), ∀ j ∈ Finset.range k, x.val.A j = A j :=
    (eventually_all_finset _).mpr fun j _ ↦ ha j
  apply mem_of_superset (hmem.and hm)
  rintro x ⟨hx, hx'⟩
  exact hw (hk ⟨hr.trans_le (hh.trans (max_le hx.1.le x.val.low)), fun j hj ↦
    (hx' j (Finset.mem_range.mpr hj)).le.trans (hA j)⟩)

instance : CoreCompactSpace ChenDcpo where
  exists_wayBelowOpen U ho x hx := by
    obtain ⟨t, ht, n, hn⟩ := ho x hx
    obtain ⟨u, htu, hu⟩ := exists_between ht
    refine ⟨cyl u x.val.A n, open_cyl _ _ _, ⟨hu, fun _ _ ↦ Finset.Subset.refl _⟩,
      way_of_limit (fun _ hy ↦ hn ⟨htu.trans hy.1, hy.2⟩) ?_⟩
    intro f hf
    obtain ⟨p, hp, hl⟩ := cyl_limit f htu (hu.trans x.val.high) hf
    exact ⟨p, hn hp, hl⟩

end TopologyByExample.ChenDcpo

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.DescendingCircles
section _Consolidated_002

/-!
# Relative contractions without simply connected neighbourhoods

A sequence of nested tails contracts one level at a time. Every neighbourhood
of the limit point nevertheless has a retract homeomorphic to the pseudocircle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DescendingCircles

/-- The limit point, two increasing chains and two maximal points at each level. -/
inductive Point
  | p
  | r (n : ℕ)
  | c (n : ℕ)
  | tip (n : ℕ) (b : Bool)

open Point

instance : Countable Point := by
  let f : Point → Unit ⊕ ℕ ⊕ ℕ ⊕ (ℕ × Bool)
    | p => .inl ()
    | r n => .inr (.inl n)
    | c n => .inr (.inr (.inl n))
    | tip n b => .inr (.inr (.inr (n, b)))
  exact Function.Injective.countable (f := f) (by
    rintro (_ | _ | _ | _) (_ | _ | _ | _) <;> simp [f])

instance : Nontrivial Point := ⟨p, r 0, by simp⟩

/-- The right chain joins the central chain one level later. -/
def rel : Point → Point → Prop
  | p, r _ => False
  | p, _ => True
  | r i, r j => i ≤ j
  | r i, c j => i < j
  | c i, c j => i ≤ j
  | r i, tip j _ => i ≤ j
  | c i, tip j _ => i ≤ j
  | tip i a, tip j b => i = j ∧ a = b
  | _, _ => False

variable {x y z : Point}

private theorem rel_self (x : Point) : rel x x := by cases x <;> simp [rel]

private theorem rel_trans (h : rel x y) (g : rel y z) : rel x z := by
  cases x <;> cases y <;> cases z <;> simp [rel] at * <;> grind

private theorem rel_antisymm (h : rel x y) (g : rel y x) : x = y := by
  cases x <;> cases y <;> simp [rel] at * <;> grind

instance : TopologicalSpace Point where
  IsOpen U := (∀ x ∈ U, ∀ y, rel x y → y ∈ U) ∧ (p ∈ U → ∃ n, r n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun _ hx _ h ↦ ⟨hu.1 _ hx.1 _ h, hv.1 _ hx.2 _ h⟩, fun hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 hs.1
    obtain ⟨m, hm⟩ := hv.2 hs.2
    exact ⟨max n m, hu.1 _ hn _ (le_max_left _ _), hv.1 _ hm _ (le_max_right _ _)⟩
  isOpen_sUnion S hs := by
    refine ⟨fun _ ⟨u, hu, hx⟩ _ h ↦ ⟨u, hu, (hs u hu).1 _ hx _ h⟩, ?_⟩
    rintro ⟨u, hu, hx⟩
    obtain ⟨n, hn⟩ := (hs u hu).2 hx
    exact ⟨n, u, hu, hn⟩

private theorem spec_iff : y ⤳ x ↔ rel x y := by
  rw [specializes_iff_forall_open]
  refine ⟨fun h ↦ ?_, fun g _ ho hx ↦ ho.1 _ hx _ g⟩
  have ho : IsOpen {z | ¬rel z y} := by
    refine ⟨fun a ha b hab hby ↦ ha (rel_trans hab hby), fun hs ↦ ?_⟩
    cases y with
    | r n => exact ⟨n + 1, Nat.not_succ_le_self n⟩
    | _ => exact (hs trivial).elim
  by_contra hn
  exact h _ ho hn (rel_self y)

instance : T0Space Point := (t0Space_iff_inseparable _).mpr fun _ _ h ↦
  rel_antisymm (spec_iff.mp h.symm.specializes) (spec_iff.mp h.specializes)

private def tail (n : ℕ) : Set Point := {x | ∀ i, x = r i → n ≤ i}

private theorem p_mem (n : ℕ) : p ∈ tail n := by simp [tail]

private theorem tail_upper {n : ℕ} (hx : x ∈ tail n) (h : rel x y) : y ∈ tail n := by
  intro i hi
  subst y
  cases x with
  | r j => exact (hx j rfl).trans h
  | _ => contradiction

private theorem tail_open (n : ℕ) : IsOpen (tail n) :=
  ⟨fun _ hx _ h ↦ tail_upper hx h, fun _ ↦ ⟨n, by simp [tail]⟩⟩

private theorem tail_sub {W : Set Point} (hw : W ∈ 𝓝 p) : ∃ n, tail n ⊆ W := by
  obtain ⟨U, hu, ho, hp⟩ := mem_nhds_iff.mp hw
  obtain ⟨n, hn⟩ := ho.2 hp
  refine ⟨n, fun x hx ↦ hu ?_⟩
  cases x with
  | r i => exact ho.1 _ hn _ (hx i rfl)
  | _ => exact ho.1 _ hp _ trivial

private def shift : Point → Point
  | r n => r (n - 1)
  | x => x

private def cross : Point → Point
  | r n => c n
  | x => x

private theorem shift_cont : Continuous shift := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨fun x hx y h ↦ hu.1 _ hx _ ?_, fun hp ↦ ?_⟩
  · cases x <;> cases y <;> simp [shift, rel] at * <;> omega
  obtain ⟨n, hn⟩ := hu.2 hp
  exact ⟨n + 1, hn⟩

private theorem cross_cont : Continuous cross := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨fun x hx y h ↦ hu.1 _ hx _ ?_, fun hp ↦ ?_⟩
  · cases x <;> cases y <;> simp [cross, rel] at * <;> omega
  exact ⟨0, hu.1 p hp (c 0) trivial⟩

private theorem shift_mem {n : ℕ} (hx : x ∈ tail (n + 1)) : shift x ∈ tail n := by
  intro i hi
  cases x with
  | r j => rw [← r.inj hi]; exact Nat.le_sub_one_of_lt (hx j rfl)
  | _ => contradiction

private theorem cross_mem (n : ℕ) (x : Point) : cross x ∈ tail n := by
  cases x <;> simp [cross, tail]

private theorem shift_cross {n : ℕ} (hx : x ∈ tail (n + 1)) : rel (shift x) (cross x) := by
  cases x with
  | r i => exact Nat.sub_lt ((Nat.zero_le n).trans_lt (hx i rfl)) Nat.one_pos
  | _ => exact rel_self _

/-- The inclusion of the next tail contracts by three specialisation jumps. -/
theorem lc : LocallyContractibleSpace Point := by
  intro x U hu
  by_cases he : x = p
  · subst x
    obtain ⟨n, hn⟩ := tail_sub hu
    have hsub : tail (n + 1) ⊆ U := fun x hx ↦ hn fun i hi ↦
      (Nat.le_succ n).trans (hx i hi)
    refine ⟨_, hsub, (tail_open _).mem_nhds (p_mem _), ⟨⟨p, hn (p_mem n)⟩, ?_⟩⟩
    let s : C(tail (n + 1), U) :=
      ⟨fun y ↦ ⟨shift y.val, hn (shift_mem y.property)⟩,
        (shift_cont.comp continuous_subtypeVal).subtype_mk _⟩
    let t : C(tail (n + 1), U) :=
      ⟨fun y ↦ ⟨cross y.val, hn (cross_mem n y)⟩,
        (cross_cont.comp continuous_subtypeVal).subtype_mk _⟩
    have hs : (ContinuousMap.inclusion hsub).Homotopic s :=
      SpecializationContractions.homotopic_of_specializes fun y ↦
        (subtype_specializes_iff _ _).mpr (spec_iff.mpr (by
          change rel (shift y.val) y.val
          cases y.val <;> simp [rel, shift]))
    have ht : t.Homotopic s :=
      SpecializationContractions.homotopic_of_specializes fun y ↦
        (subtype_specializes_iff _ _).mpr (spec_iff.mpr (shift_cross y.property))
    refine (hs.trans ht.symm).trans (SpecializationContractions.homotopic_of_specializes ?_)
    intro y
    exact (subtype_specializes_iff _ _).mpr (spec_iff.mpr (show rel p (cross y.val) by
      cases y.val <;> trivial))
  let A := {y | rel x y}
  have ha : IsOpen A := by
    refine ⟨fun _ hx _ h ↦ rel_trans hx h, fun hp ↦ ?_⟩
    cases x <;> contradiction
  have hx : x ∈ A := rel_self _
  have hi : A ⊆ U := by
    obtain ⟨W, hw, ho, h⟩ := mem_nhds_iff.mp hu
    exact fun _ hy ↦ hw (ho.1 _ h _ hy)
  have : ContractibleSpace A := SpecializationContractions.contractible_of_extremum
    ⟨x, hx⟩ (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (spec_iff.mpr y.property))
  exact ⟨A, hi, ha.mem_nhds hx, (id_nullhomotopic A).comp_right (ContinuousMap.inclusion hi)⟩


open TwoTops

/-- Labels for the two lower points of the pseudocircle. -/
abbrev Label := Multiplicative (ZMod 2)

private def other : Label := Multiplicative.ofAdd 1

private theorem other_ne : other ≠ 1 := fun h ↦ one_ne_zero
  (show (1 : ZMod 2) = 0 from congrArg Multiplicative.toAdd h)

private def branch (n : ℕ) : TwoTops Label → Point
  | a => tip n false
  | b => tip n true
  | TwoTops.lower s => if s = 1 then p else r n

private theorem continuous_branch (n : ℕ) : Continuous (branch n) := by
  apply continuous_def.mpr
  intro U hu s hs
  change (if s = 1 then p else r n) ∈ U at hs
  split at hs
  · exact ⟨hu.1 _ hs (tip n false) trivial, hu.1 _ hs (tip n true) trivial⟩
  exact ⟨hu.1 _ hs (tip n false) le_rfl, hu.1 _ hs (tip n true) le_rfl⟩

private def collapse (n : ℕ) : Point → TwoTops Label
  | p => lower 1
  | r m => if m = n then lower other else a
  | c m => if m ≤ n then lower 1 else a
  | tip m d => if m = n ∧ d = true then b else a

private theorem retract (n : ℕ) : Function.LeftInverse (collapse n) (branch n) := by
  rintro (_ | _ | i)
  · simp [branch, collapse]
  · simp [branch, collapse]
  have hi : i = 1 ∨ i = other :=
    ((show ∀ t : ZMod 2, t = 0 ∨ t = 1 by decide) i.toAdd).imp
      (fun h ↦ Multiplicative.toAdd.injective h)
      (fun h ↦ Multiplicative.toAdd.injective h)
  rcases hi with rfl | rfl <;> simp [branch, collapse, other_ne]

private theorem collapse_upper {n : ℕ} {U : Set (TwoTops Label)} (hu : IsOpen U)
    (hx : x ∈ tail n) (h : rel x y) (he : collapse n x ∈ U) : collapse n y ∈ U := by
  have h₁ : TwoTops.lower (1 : Label) ∈ U → a ∈ U ∧ b ∈ U := hu 1
  have h₂ : TwoTops.lower other ∈ U → a ∈ U ∧ b ∈ U := hu other
  cases x <;> cases y <;> simp [rel, collapse, tail] at h he hx ⊢ <;> grind

private theorem continuous_collapse {n : ℕ} {W : Set Point} (hw : W ⊆ tail n) :
    Continuous (fun x : W ↦ collapse n x.val) := by
  apply continuous_def.mpr
  intro U hu
  have ho : IsOpen (tail n ∩ collapse n ⁻¹' U) := by
    refine ⟨fun x hx y hy ↦ ⟨tail_upper hx.1 hy, collapse_upper hu hx.1 hy hx.2⟩, fun hp ↦ ?_⟩
    have ha := (hu 1 hp.2).1
    exact ⟨n + 1, by simp [tail], by simpa [collapse] using ha⟩
  convert ho.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ W)) using 1
  ext x
  exact ⟨fun h ↦ ⟨hw x.property, h⟩, fun h ↦ h.2⟩

/-- Each neighbourhood of the limit point retracts onto a pseudocircle. -/
theorem circle_retract {W : Set Point} (hw : W ∈ 𝓝 p) :
    ∃ i : C(TwoTops Label, W), ∃ q : C(W, TwoTops Label), Function.LeftInverse q i := by
  classical
  obtain ⟨m, hm⟩ := tail_sub hw
  have hex : ∃ n, r n ∈ W := ⟨m, hm (by simp [tail])⟩
  let n := Nat.find hex
  have hs : W ⊆ tail n := by
    intro x hx i hi
    subst x
    exact Nat.find_min' hex hx
  have hi (s : TwoTops Label) : branch n s ∈ W := by
    cases s with
    | a | b => exact hm (by simp [branch, tail])
    | lower s =>
      simp only [branch]
      split
      · exact mem_of_mem_nhds hw
      exact Nat.find_spec hex
  exact ⟨⟨fun s ↦ ⟨_, hi s⟩, (continuous_branch n).subtype_mk hi⟩,
    ⟨_, continuous_collapse hs⟩, retract n⟩

/-- The limit point has no simply connected neighbourhood. -/
theorem not_weak : ¬LocalHomotopy.WeakLocalSimple Point := by
  intro h
  obtain ⟨W, hw, hs⟩ := h p
  obtain ⟨i, q, he⟩ := circle_retract hw
  have : Subsingleton (FundamentalGroup (TwoTops Label) a) := by
    apply LocalHomotopy.subsingleton_of_loops
    intro γ
    exact LocalHomotopy.contract_section i q he a univ
      (fun _ _ ↦ SimplyConnectedSpace.paths_homotopic _ _) γ (fun _ ↦ trivial)
  obtain ⟨f, hf⟩ := TwoTops.quotient (G := Label)
  exact not_subsingleton Label hf.subsingleton

/-- The two minimal points witness compactness. -/
theorem compact : CompactSpace Point := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_univ (r 0)))
  refine ⟨{i, j}, fun x _ ↦ ?_⟩
  cases x with
  | r k => exact mem_biUnion (by simp : j ∈ ({i, j} : Finset _)) ((hu j).1 _ hj _ (Nat.zero_le k))
  | _ => exact mem_biUnion (by simp : i ∈ ({i, j} : Finset _)) ((hu i).1 _ hi _ trivial)

end TopologyByExample.DescendingCircles

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.FiniteNonabelian
section _Consolidated_003

/-!
# A finite space with finite nonabelian fundamental group

Take three copies of the space of nonzero sign triples. Besides independently reversing the
first two triples, we may reverse the third while interchanging the first two. The resulting
group of order eight acts by covering transformations on a simply connected space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
noncomputable section

namespace TopologyByExample.SignSymmetries

open scoped SignTriples
open SignTriples (Sheet)

/-- The two possible sign changes on one factor. -/
abbrev Bit := Multiplicative (ZMod 2)

/-- The nonidentity element interchanges the two copies of the sign group. -/
def permute : Bit →* MulAut (Bit × Bit) where
  toFun g := if g.toAdd = 0 then 1 else MulEquiv.prodComm
  map_one' := ite_eq_left rfl
  map_mul' g h := by
    ext x <;> rcases SignTriples.sign_cases g with rfl | rfl <;>
      rcases SignTriples.sign_cases h with rfl | rfl <;>
      simp [show (1 : ZMod 2) + 1 = 0 by decide]

/-- The group generated by two independent sign changes and the interchange. -/
abbrev Symmetry := (Bit × Bit) ⋊[permute] Bit

/-- Three copies of the finite space of nonzero sign triples. -/
abbrev Total := (Sheet × Sheet) × Sheet

/-- The explicit action on three nonzero sign triples. -/
def act (g : Symmetry) (x : Total) : Total :=
  if g.right.toAdd = 0 then
    ((g.left.1 • x.1.1, g.left.2 • x.1.2), g.right • x.2)
  else
    ((g.left.1 • x.1.2, g.left.2 • x.1.1), g.right • x.2)

/-- Interchanging the first pair of factors is accompanied by reversal of the last. -/
scoped instance symmetryAction : MulAction Symmetry Total where
  smul := act
  one_smul x := by
    change act 1 x = x
    simp [act, SemidirectProduct.one_left, SemidirectProduct.one_right]
  mul_smul g h x := by
    change act (g * h) x = act g (act h x)
    rw [SemidirectProduct.mul_def]
    rcases g with ⟨⟨a, b⟩, c⟩
    rcases h with ⟨⟨d, e⟩, f⟩
    rcases SignTriples.sign_cases c with rfl | rfl <;>
      rcases SignTriples.sign_cases f with rfl | rfl <;>
      simp [act, permute, -SemidirectProduct.mk_eq_inl_mul_inr, mul_smul,
        show (1 : ZMod 2) + 1 = 0 by decide]

/-- The finite orbit space. -/
abbrev Space := Quotient (MulAction.orbitRel Symmetry Total)

/-- Projection onto the orbit space. -/
def project : Total → Space := Quotient.mk _

/-- The product neighbourhoods for the sign covers separate all translates. -/
theorem covering : IsQuotientCoveringMap project Symmetry where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    let hc := SignTriples.quotient_covering.continuous_const_smul
    change Continuous (act g)
    unfold act
    split_ifs
    · exact ((hc _ |>.comp (continuous_fst.comp continuous_fst)).prodMk
        (hc _ |>.comp (continuous_snd.comp continuous_fst))).prodMk (hc _ |>.comp continuous_snd)
    · exact ((hc _ |>.comp (continuous_snd.comp continuous_fst)).prodMk
        (hc _ |>.comp (continuous_fst.comp continuous_fst))).prodMk (hc _ |>.comp continuous_snd)
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint p := by
    obtain ⟨U, hu, du⟩ := SignTriples.quotient_covering.disjoint p.1.1
    obtain ⟨V, hv, dv⟩ := SignTriples.quotient_covering.disjoint p.1.2
    obtain ⟨W, hw, dw⟩ := SignTriples.quotient_covering.disjoint p.2
    refine ⟨(U ×ˢ V) ×ˢ W, prod_mem_nhds (prod_mem_nhds hu hv) hw, ?_⟩
    rintro ⟨⟨a, b⟩, c⟩ ⟨_, ⟨x, hx, rfl⟩, hy⟩
    change act ⟨(a, b), c⟩ x ∈ (U ×ˢ V) ×ˢ W at hy
    have hc : c = 1 := dw c ⟨_, ⟨x.2, hx.2, rfl⟩, by
      unfold act at hy
      split at hy <;> exact hy.2⟩
    subst c
    simp only [act, toAdd_one, ↓reduceIte, one_smul, mem_prod] at hy
    have ha : a = 1 := du a ⟨_, ⟨x.1.1, hx.1.1, rfl⟩, hy.1.1⟩
    have hb : b = 1 := dv b ⟨_, ⟨x.1.2, hx.1.2, rfl⟩, hy.1.2⟩
    subst a b
    rfl

/-- The quotient of a finite space is finite. -/
theorem finite : Finite Space := Finite.of_surjective _ covering.surjective

/-- The quotient is nonempty. -/
theorem nonempty : Nonempty Space := by
  have := SignTriples.sheet_nonempty
  exact Nonempty.map project inferInstance

/-- Two distinct antipodal orbits in the third factor give distinct points. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨u, v, h⟩ := SignTriples.nontrivial.exists_pair_ne
  obtain ⟨x, rfl⟩ := SignTriples.quotient_covering.surjective u
  obtain ⟨y, rfl⟩ := SignTriples.quotient_covering.surjective v
  refine ⟨project ((x, x), x), project ((x, x), y), fun e ↦ h ?_⟩
  obtain ⟨g, hg⟩ := covering.apply_eq_iff_mem_orbit.mp e
  apply SignTriples.quotient_covering.apply_eq_iff_mem_orbit.mpr
  refine ⟨g.right, ?_⟩
  change act g _ = _ at hg
  unfold act at hg
  split at hg <;> exact congrArg Prod.snd hg

/-- Covering charts transfer the T₀ property to the quotient. -/
theorem t0 : T0Space Space := by
  refine T0Space.of_open_cover fun x ↦ ?_
  obtain ⟨v, rfl⟩ := covering.surjective x
  obtain ⟨e, hv, he⟩ := covering.isCoveringMap.isLocalHomeomorph v
  exact ⟨e.target, by rw [he]; exact e.map_source hv, e.open_target,
    e.toHomeomorphSourceTarget.t0Space⟩

private theorem simplyConnected : SimplyConnectedSpace Total :=
  CWComplexes.prod_simplyConnected_iff.mpr
    ⟨CWComplexes.prod_simplyConnected_iff.mpr
      ⟨SignTriples.simplyConnected, SignTriples.simplyConnected⟩, SignTriples.simplyConnected⟩

/-- Paths in the covering space project to paths in the quotient. -/
theorem path_connected : PathPreconnectedSpace Space := by
  have := simplyConnected
  exact ⟨(covering.surjective.pathConnectedSpace covering.continuous).joined⟩

/-- The fundamental group is the semidirect product of the two sign changes by interchange. -/
theorem fundamentalGroup (x : Space) : Nonempty (FundamentalGroup Space x ≃* Symmetry) := by
  have := simplyConnected
  obtain ⟨v, hv⟩ := covering.surjective x
  exact ⟨(covering.fundamentalGroupEquiv (x := x) ⟨v, hv⟩).trans
    (mulOppositeInvEquiv Symmetry)⟩

/-- Three binary choices give a finite group. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space := by
  constructor
  intro x
  obtain ⟨e⟩ := fundamentalGroup x
  exact Finite.of_equiv _ (e.toEquiv.trans SemidirectProduct.equivProd).symm

/-- A change of the first sign fails to commute with interchange. -/
theorem not_abelian : ¬ AbelianFundamentalGroupSpace Space := by
  intro h
  obtain ⟨x⟩ := nonempty
  obtain ⟨e⟩ := fundamentalGroup x
  let t : Bit := Multiplicative.ofAdd (1 : ZMod 2)
  let a : Symmetry := ⟨(t, 1), 1⟩
  let b : Symmetry := ⟨(1, 1), t⟩
  have he : a * b = b * a := by
    obtain ⟨r, hr⟩ := e.surjective a
    obtain ⟨s, hs⟩ := e.surjective b
    rw [← hr, ← hs, ← map_mul, h.out, map_mul]
  rw [SemidirectProduct.mul_def, SemidirectProduct.mul_def] at he
  have hf := congrArg (fun g : Symmetry ↦ g.left.1.toAdd) he
  simp [a, b, t, permute, -SemidirectProduct.mk_eq_inl_mul_inr] at hf

/-- An aspherical quotient would force the third factor of its cover to be aspherical. -/
theorem not_aspherical : ¬ AsphericalSpace Space := fun _ ↦ by
  have := SignTriples.sheet_nonempty
  exact SignTriples.not_aspherical (CWComplexes.prod_aspherical_iff.mp
    (CWManifolds.aspherical_of_isCoveringMap_aspherical covering.isCoveringMap)).2

end TopologyByExample.SignSymmetries

end
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.FiniteRSWProfile
section _Consolidated_004

/-!
# Dimension and separation of the finite-coordinate sections and their sum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRSW

/-- Each finite-coordinate section has finite covering dimension. -/
theorem finiteDimensional (N : ℕ) : FiniteDimensionalSpace (Cut N) := by
  let _ : MetricSpace (Cut N) := metrizableSpaceMetric _
  obtain ⟨ι, hf, U, hu, hz⟩ := finite_cover N
  exact PolishSpaces.finiteDimensional_of_finite_zero_cover U hu hz

/-- The section with two free coordinates has dimension greater than one. -/
theorem not_dimAtMostOne : ¬ DimAtMostOneSpace (Cut 2) :=
  fun h ↦ not_coveringDimLe 1 h.out

/-- The two-coordinate section is not a singleton. -/
theorem cut_nontrivial : Nontrivial (Cut 2) :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_dimAtMostOne PolishSpaces.dimAtMostOne_of_subsingleton

/-- The sum contains at least two distinct points. -/
theorem sum_nontrivial : Nontrivial SumSpace :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_finiteDimensional PolishSpaces.finiteDimensional_of_subsingleton

private theorem separated {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TotallySeparatedSpace Y] {f : X → Y} (hc : Continuous f) (hi : Injective f) :
    TotallySeparatedSpace X := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated (hi.ne hxy)
  exact ⟨f ⁻¹' U, hU.preimage hc, hx, hy⟩

private def includeCut (N : ℕ) (x : Cut N) : RSWSpace := ⟨x.val, x.property.1⟩

private theorem continuous_includeCut (N : ℕ) : Continuous (includeCut N) :=
  continuous_subtypeVal.subtype_mk _

/-- Total separation is inherited from the Rubin–Schori–Walsh space. -/
theorem cut_totallySeparated (N : ℕ) : TotallySeparatedSpace (Cut N) := by
  have := rswSpace_totallySeparated
  exact separated (continuous_includeCut N) fun _ _ h ↦
    Subtype.ext (congrArg (fun t : RSWSpace ↦ t.val) h)

/-- A continuous injection to the product of a discrete space with the
original Rubin–Schori–Walsh space witnesses total separation. -/
theorem sum_totallySeparated : TotallySeparatedSpace SumSpace := by
  have := rswSpace_totallySeparated
  let f (x : SumSpace) : ℕ × RSWSpace := (x.1, includeCut _ x.2)
  have hc : Continuous f := continuous_sigma_iff.mpr
    fun n ↦ continuous_const.prodMk (continuous_includeCut _)
  apply separated hc
  rintro ⟨m, x⟩ ⟨n, y⟩ h
  have he : m = n := congrArg Prod.fst h
  subst n
  have he : x = y := Subtype.ext (congrArg (fun t : ℕ × RSWSpace ↦ t.2.val) h)
  rw [he]

/-- The two-coordinate section is finite-dimensional. -/
theorem cut_two_finiteDimensional : FiniteDimensionalSpace (Cut 2) := finiteDimensional 2

/-- The two-coordinate section is totally separated. -/
theorem cut_two_totallySeparated : TotallySeparatedSpace (Cut 2) := cut_totallySeparated 2

end TopologyByExample.FiniteRSW

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.FiniteSupportPaths
section _Consolidated_005

/-!
# Two paths in a finite support extension

An open copy of the real line supplies a path between two points, while the vertex on
the pair supplies another. A compact homotopy meets only finitely many vertices, so
a cut of the real interval outside all their supports separates the two paths.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FiniteSupportExtension

/-- The separated-overlap obstruction needs an open cover only of the homotopy image. -/
private theorem obstruct_on {X : Type*} [TopologicalSpace X] {x y : X} {p q : Path x y}
    (H : p.Homotopy q) {U V L R : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (hl : IsOpen L) (hr : IsOpen R) (hc : Set.range H ⊆ U ∪ V)
    (hd : Disjoint L R) (hs : U ∩ V ⊆ L ∪ R) (hx : x ∈ L) (hy : y ∈ R)
    (hp : ∀ t, p t ∈ U) (hq : ∀ t, q t ∈ V) : False := by
  let S := U ∪ V
  let a : S := ⟨x, .inl (p.source ▸ hp 0)⟩
  let b : S := ⟨y, .inl (p.target ▸ hp 1)⟩
  let u : Path a b := ⟨⟨fun t ↦ ⟨p t, .inl (hp t)⟩, p.continuous.subtype_mk _⟩,
    Subtype.ext p.source, Subtype.ext p.target⟩
  let v : Path a b := ⟨⟨fun t ↦ ⟨q t, .inr (hq t)⟩, q.continuous.subtype_mk _⟩,
    Subtype.ext q.source, Subtype.ext q.target⟩
  have h : u.Homotopic v := ⟨{
    toFun := fun z ↦ ⟨H z, hc (mem_range_self _)⟩
    continuous_toFun := H.continuous.subtype_mk _
    map_zero_left := fun t ↦ Subtype.ext (H.map_zero_left t)
    map_one_left := fun t ↦ Subtype.ext (H.map_one_left t)
    prop' := fun s t ht ↦ Subtype.ext (H.prop' s t ht) }⟩
  exact HomotopyMore.obstruct (hu.preimage continuous_subtypeVal)
    (hv.preimage continuous_subtypeVal) (hl.preimage continuous_subtypeVal)
    (hr.preimage continuous_subtypeVal) (fun z ↦ z.property) (hd.preimage Subtype.val)
    (fun _ hz ↦ hs hz) hx hy u v hp hq h

variable {Y : Type*} [TopologicalSpace Y]

/-- Any two original points can be joined through the vertex supported by the pair. -/
private theorem joined_pair [DecidableEq Y] (a b : Y) :
    JoinedIn {x : FiniteSupportExtension Y | support x ⊆ {a, b}} (base a) (base b) := by
  let F : Finset Y := {a, b}
  have ha : support (base a) ⊆ F := by simp [F]
  have hb : support (base b) ⊆ F := by simp [F]
  have hF : support (vertex F) ⊆ F := Finset.Subset.refl _
  exact ((specializes_vertex ha).joinedIn ha hF).trans
    ((specializes_vertex hb).joinedIn hb hF).symm

/-- With an open copy of the real line in a T₁ space, its extension is not simply connected. -/
theorem not_simplyConnected_of_real [T1Space Y] {f : ℝ → Y} (hf : IsOpenEmbedding f) :
    ¬ SimplyConnectedSpace (FiniteSupportExtension Y) := by
  classical
  intro h
  let i := base ∘ f
  have hi : IsOpenEmbedding i := isOpenEmbedding_base.comp hf
  obtain ⟨p, hp⟩ := (isPathConnected_range hi.continuous).joinedIn (i 0) (mem_range_self _)
    (i 1) (mem_range_self _)
  obtain ⟨q, hq⟩ := joined_pair (f 0) (f 1)
  obtain ⟨H⟩ := SimplyConnectedSpace.paths_homotopic p q
  obtain ⟨A, hA⟩ := exists_chart (isCompact_range H.continuous)
  have inj := hf.isEmbedding.injective
  obtain ⟨t, ⟨ht, ht'⟩, hmiss⟩ := (Ioo_infinite (zero_lt_one : (0 : ℝ) < 1)).exists_notMem_finite
    (A.finite_toSet.preimage inj.injOn)
  let B := ({f t} : Set Y)ᶜ
  refine obstruct_on H hi.isOpen_range
    (isOpen_support_subset (U := B) isClosed_singleton.isOpen_compl)
    (hi.isOpenMap _ isOpen_Iio) (hi.isOpenMap _ isOpen_Ioi) ?_ ?_ ?_
    ⟨0, ht, rfl⟩ ⟨1, ht', rfl⟩ hp ?_
  · rintro (y | F) hz
    · by_cases he : y = f t
      · exact .inl ⟨t, by simp [i, he]⟩
      · exact .inr (by simp [B, Ne.symm he])
    · right
      rintro y hy he
      obtain rfl : y = f t := he
      exact hmiss (vertex_mem_chart.mp (hA hz) hy)
  · apply disjoint_left.mpr
    rintro _ ⟨r, hr, rfl⟩ ⟨s, hs, he⟩
    exact lt_asymm ((hi.isEmbedding.injective he).symm ▸ hr : s < t) hs
  · rintro _ ⟨⟨r, rfl⟩, hr⟩
    have hn : r ≠ t := by
      rintro rfl
      exact hr (show f r ∈ (support (i r) : Set Y) by simp [i]) rfl
    exact hn.lt_or_gt.imp (fun h ↦ ⟨r, h, rfl⟩) (fun h ↦ ⟨r, h, rfl⟩)
  · intro u y hy he
    obtain rfl : y = f t := he
    have hm : f t ∈ ({f 0, f 1} : Finset Y) := hq u hy
    simp [inj.eq_iff, ht.ne', ht'.ne] at hm

/-- The finite support extension of the real line is not simply connected. -/
theorem not_simplyConnected_real : ¬ SimplyConnectedSpace (FiniteSupportExtension ℝ) :=
  not_simplyConnected_of_real IsOpenEmbedding.id

/-- The extension of the real line contains a compact copy of the unit interval. -/
theorem not_anticompact_real : ¬ AnticompactSpace (FiniteSupportExtension ℝ) := by
  intro h
  exact ((Icc_infinite (zero_lt_one : (0 : ℝ) < 1)).image
    isOpenEmbedding_base.isEmbedding.injective.injOn)
    (h.finite_of_isCompact _ (isCompact_Icc.image continuous_base))

/-! ## Consequences of the empty vertex -/

instance : HasIsolatedPoint (FiniteSupportExtension Y) :=
  ⟨vertex ∅, isOpen_empty_vertex⟩

/-- The empty vertex prevents the extension from being meagre. -/
theorem not_meagre : ¬ IsMeagre (univ : Set (FiniteSupportExtension Y)) :=
  not_isMeagre_univ_of_hasIsolatedPoint

/-- An injective path cannot start at the isolated vertex. -/
theorem not_injectivelyPathConnected [Nonempty Y] : ¬ InjectivelyPathConnectedSpace
    (FiniteSupportExtension Y) := by
  intro h
  obtain ⟨p, hi⟩ := h.exists_injective_path (vertex ∅) (base (Classical.arbitrary Y)) (by simp)
  have ho : IsOpen ({0} : Set I) := by
    have he : p ⁻¹' {vertex ∅} = {0} := by
      ext t
      exact ⟨fun ht ↦ hi ((mem_singleton_iff.mp ht).trans p.source.symm),
        fun ht ↦ (mem_singleton_iff.mp ht) ▸ p.source⟩
    rw [← he]
    exact isOpen_empty_vertex.preimage p.continuous
  have hcl : IsClopen ({0} : Set I) := ⟨isClosed_singleton, ho⟩
  have h₁ : (1 : I) ∈ ({0} : Set I) := hcl.eq_univ (singleton_nonempty _) ▸ mem_univ _
  exact one_ne_zero h₁

/-- A nonempty original space yields a nondiscrete extension with an isolated point. -/
theorem not_homogeneous [Nonempty Y] : ¬ HomogeneousSpace (FiniteSupportExtension Y) := by
  intro h
  have : DiscreteTopology (FiniteSupportExtension Y) :=
    PolishSpaces.homogeneous_hasIsolatedPoint_discrete
  exact not_t1 (Y := Y) inferInstance

/-- A dense subset of the original space together with the empty vertex is dense. -/
theorem dense_insert_empty_vertex {D : Set Y} (hd : Dense D) :
    Dense (insert (vertex ∅) (base '' D)) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨y | F, hy⟩
  · obtain ⟨z, hz, hz'⟩ := dense_iff_inter_open.mp hd (base ⁻¹' U) (isOpen_iff.mp ho).1 ⟨y, hy⟩
    exact ⟨base z, hz, mem_insert_of_mem _ (mem_image_of_mem _ hz')⟩
  · exact ⟨vertex ∅, (isOpen_iff.mp ho).2 F hy _ (by simp), mem_insert _ _⟩

/-- In a T₁ original space, no other point specialises to an original point. -/
theorem eq_of_specializes_base [T1Space Y] {x : FiniteSupportExtension Y} {y : Y}
    (h : x ⤳ base y) : x = base y := by
  obtain ⟨z, rfl⟩ := specializes_iff_forall_open.mp h (range base)
    isOpenEmbedding_base.isOpen_range (mem_range_self _)
  exact congrArg base (isOpenEmbedding_base.isEmbedding.isInducing.specializes_iff.mp h).eq

/-- Adjoining a nonempty vertex to a countable dense set can introduce a pair of
distinct comparable points for the first time. -/
theorem not_cdh [Nonempty Y] [T1Space Y] [TopologicalSpace.SeparableSpace Y] :
    ¬ CountableDenseHomogeneousSpace (FiniteSupportExtension Y) := by
  intro h
  obtain ⟨D, hc, hd⟩ := TopologicalSpace.exists_countable_dense Y
  let E := insert (vertex ∅) (base '' D)
  have hE : E.Countable := (hc.image base).insert _
  have hD : Dense E := dense_insert_empty_vertex hd
  let y := Classical.arbitrary Y
  obtain ⟨e, he⟩ := h.out E (insert (vertex {y}) E) hE hD (hE.insert _)
    (hD.mono (subset_insert _ _))
  obtain ⟨x, hx, hxy⟩ : vertex {y} ∈ e '' E := he.symm ▸ mem_insert _ _
  have hv : vertex (∅ : Finset Y) ⤳ vertex {y} := specializes_vertex (by simp)
  have hs : e.symm (vertex ∅) ⤳ x := by
    rw [← hxy] at hv
    simpa using hv.map e.symm.continuous
  have heq : e.symm (vertex ∅) = x := by
    rcases hx with hx | ⟨z, _, rfl⟩
    · subst x
      exact specializes_iff_forall_open.mp hs _ isOpen_empty_vertex rfl
    · exact eq_of_specializes_base hs
  have : vertex (∅ : Finset Y) = vertex {y} := by rw [← hxy, ← heq, e.apply_symm_apply]
  exact (Finset.singleton_nonempty y).ne_empty (vertex.inj this.symm)

/-- The extension of the real line is not countable dense homogeneous. -/
theorem not_cdh_real : ¬ CountableDenseHomogeneousSpace (FiniteSupportExtension ℝ) := not_cdh

end TopologyByExample.FiniteSupportExtension

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.OpenSpectrum
section _Consolidated_006

/-!
# Spectral spaces of prime filters of opens

The prime filters on the lattice of opens, with basic opens given by
membership, form a spectral space. For compact Hausdorff spaces the
neighbourhood map has a continuous left inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-- Prime filters on the lattice of open subsets. -/
@[ext]
structure OpenSpectrum (X : Type*) [TopologicalSpace X] where
  /-- Membership of an open set. -/
  has : Opens X → Prop
  /-- The whole space belongs. -/
  top : has ⊤
  /-- The empty set does not. -/
  bot : ¬has ⊥
  /-- Finite intersections belong exactly when both opens do. -/
  inter : ∀ U V, has (U ⊓ V) ↔ has U ∧ has V
  /-- A union of two opens belongs exactly when one of them does. -/
  union : ∀ U V, has (U ⊔ V) ↔ has U ∨ has V

namespace OpenSpectrum

variable {X : Type*} [TopologicalSpace X]

/-- Basic open given by membership of U. -/
def basic (U : Opens X) : Set (OpenSpectrum X) := {p | p.has U}

private theorem basic_top : basic (⊤ : Opens X) = univ := eq_univ_of_forall fun p ↦ p.top

private theorem basic_bot : basic (⊥ : Opens X) = ∅ :=
  eq_empty_iff_forall_notMem.mpr fun p ↦ p.bot

private theorem basic_inter (U V : Opens X) : basic (U ⊓ V) = basic U ∩ basic V :=
  Set.ext fun p ↦ p.inter U V

private theorem basic_union (U V : Opens X) : basic (U ⊔ V) = basic U ∪ basic V :=
  Set.ext fun p ↦ p.union U V

instance : TopologicalSpace (OpenSpectrum X) := generateFrom (range basic)

private theorem basis : IsTopologicalBasis (range (basic (X := X))) := by
  apply isTopologicalBasis_of_subbasis_of_finiteInter rfl
  refine ⟨⟨_, basic_top⟩, ?_⟩
  rintro _ ⟨U, rfl⟩ _ ⟨V, rfl⟩
  exact ⟨_, basic_inter U V⟩

private theorem open_basic (U : Opens X) : IsOpen (basic U) :=
  basis.isOpen (mem_range_self _)

private theorem smaller {p : OpenSpectrum X} {O : Set (OpenSpectrum X)} (h : O ∈ 𝓝 p) :
    ∃ U : Opens X, p.has U ∧ basic U ⊆ O := by
  obtain ⟨_, ⟨U, rfl⟩, hp, hs⟩ := basis.mem_nhds_iff.mp h
  exact ⟨U, hp, hs⟩

instance : T0Space (OpenSpectrum X) := by
  rw [t0Space_iff_inseparable]
  intro p q h
  exact OpenSpectrum.ext (funext fun U ↦ propext (h.mem_open_iff (open_basic U)))

private def ultralimit (L : Ultrafilter (OpenSpectrum X)) : OpenSpectrum X where
  has U := basic U ∈ L
  top := by rw [basic_top]; exact Filter.univ_mem
  bot := by rw [basic_bot]; exact Filter.empty_notMem (L : Filter (OpenSpectrum X))
  inter U V := by rw [basic_inter]; exact Filter.inter_mem_iff
  union U V := by rw [basic_union]; exact Ultrafilter.union_mem_iff

private theorem compact_basic (U : Opens X) : IsCompact (basic U) := by
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun L hL ↦ ⟨ultralimit L, hL, ?_⟩
  intro O ho
  obtain ⟨V, hv, hs⟩ := smaller ho
  exact mem_of_superset hv hs

private def generic {C : Set (OpenSpectrum X)} (hc : IsIrreducible C) : OpenSpectrum X where
  has U := (C ∩ basic U).Nonempty
  top := by rw [basic_top, inter_univ]; exact hc.1
  bot := by simp [basic_bot]
  inter U V := by
    rw [basic_inter]
    refine ⟨?_, fun h ↦ hc.2 _ _ (open_basic U) (open_basic V) h.1 h.2⟩
    rintro ⟨x, hx, hu, hv⟩
    exact ⟨⟨x, hx, hu⟩, ⟨x, hx, hv⟩⟩
  union U V := by rw [basic_union, inter_union_distrib_left, union_nonempty]

instance : QuasiSober (OpenSpectrum X) := by
  constructor
  intro C hc hC
  let p := generic hc
  have hm : p ∈ C := by
    by_contra hn
    obtain ⟨U, hu, hs⟩ := smaller (hC.isOpen_compl.mem_nhds hn)
    obtain ⟨q, hq, h⟩ := hu
    exact hs h hq
  refine ⟨p, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hm) hC) ?_⟩
  intro q hq
  apply mem_closure_iff.mpr
  intro O ho h
  obtain ⟨U, hu, hs⟩ := smaller (ho.mem_nhds h)
  exact ⟨p, hs ⟨q, hq, hu⟩, rfl⟩

/-- The basic opens are compact, and irreducible closed sets have generic points. -/
instance spectral : SpectralSpace (OpenSpectrum X) where
  isCompact_univ := (basic_top (X := X)) ▸ compact_basic (⊤ : Opens X)
  __ := QuasiSeparatedSpace.of_isTopologicalBasis basis fun i j ↦
    (basic_inter i j) ▸ compact_basic (i ⊓ j)
  __ := PrespectralSpace.of_isTopologicalBasis' basis compact_basic

/-- The prime filter of open neighbourhoods of a point. -/
def atPoint (x : X) : OpenSpectrum X where
  has U := x ∈ U
  top := trivial
  bot := id
  inter _ _ := Iff.rfl
  union _ _ := Iff.rfl

private theorem cont_point : Continuous (atPoint (X := X)) := by
  refine continuous_def.mpr fun O ho ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hs⟩ := smaller (ho.mem_nhds (show atPoint x ∈ O from hx))
  exact mem_of_superset (U.isOpen.mem_nhds hu) fun y hy ↦ hs hy

private theorem has_centre [CompactSpace X] (p : OpenSpectrum X) :
    ∃ x : X, ∀ U : Opens X, x ∈ U → p.has U := by
  classical
  by_contra! hn
  choose U hu h using hn
  obtain ⟨I, hi⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ (U x : Set X))
    (fun x ↦ (U x).isOpen) (fun x _ ↦ mem_iUnion.mpr ⟨x, hu x⟩)
  have ht : I.sup U = ⊤ := by
    apply top_unique
    intro x _
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hi (mem_univ x))
    exact (show U y ≤ I.sup U from Finset.le_sup hy) hxy
  have he (J : Finset X) : ¬p.has (J.sup U) := by
    induction J using Finset.induction_on with
    | empty => simpa using p.bot
    | @insert x s hx ih =>
      rw [Finset.sup_insert, p.union]
      exact not_or.mpr ⟨h x, ih⟩
  exact he I (ht.symm ▸ p.top)

/-- Every compact Hausdorff space is a retract of the spectrum of its open sets. -/
theorem retraction [CompactSpace X] [T2Space X] :
    ∃ i : C(X, OpenSpectrum X), ∃ r : C(OpenSpectrum X, X), LeftInverse r i := by
  choose r hr using fun p : OpenSpectrum X ↦ has_centre p
  have hcl (p : OpenSpectrum X) (U : Opens X) (hu : p.has U) : r p ∈ closure (U : Set X) := by
    apply mem_closure_iff.mpr
    intro V hv hx
    let W : Opens X := ⟨V, hv⟩
    by_contra hn
    have he : W ⊓ U = ⊥ := by
      ext x
      exact ⟨fun h ↦ (hn ⟨x, h⟩).elim, fun h ↦ h.elim⟩
    exact p.bot (he ▸ (p.inter W U).mpr ⟨hr p W hx, hu⟩)
  have hc : Continuous r := by
    refine continuous_def.mpr fun V hv ↦ isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
    obtain ⟨W, hw, hrp, hs⟩ := normal_exists_closure_subset isClosed_singleton hv
      (singleton_subset_iff.mpr (show r p ∈ V from hp))
    exact mem_of_superset ((open_basic ⟨W, hw⟩).mem_nhds (hr p _ (hrp rfl)))
      fun q hq ↦ hs (hcl q _ hq)
  refine ⟨⟨atPoint, cont_point⟩, ⟨r, hc⟩, fun x ↦ ?_⟩
  by_contra hn
  exact (hr (atPoint x) ⟨{x}ᶜ, isOpen_compl_singleton⟩ hn) rfl

end OpenSpectrum

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Restricting a shrinking of a pulled-back cover preserves its multiplicity bound. -/
theorem CoveringDimLe.of_retract {n : ℕ} (h : CoveringDimLe Y n) (i : C(X, Y))
    (r : C(Y, X)) (hi : LeftInverse r i) : CoveringDimLe X n := by
  intro m U hu hc
  obtain ⟨V, hv, hs, hv', hh⟩ := h m (fun j ↦ r ⁻¹' U j)
    (fun j ↦ (hu j).preimage r.continuous) (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun j ↦ i ⁻¹' V j, fun j ↦ (hv j).preimage i.continuous, fun j x hx ↦ ?_,
    by rw [← preimage_iUnion, hv', preimage_univ], fun x ↦ hh (i x)⟩
  exact hi x ▸ (show r (i x) ∈ U j from hs j hx)

/-- Strong zero-dimensionality descends along a retraction. -/
theorem StronglyZeroDimensionalSpace.of_retract (h : StronglyZeroDimensionalSpace Y)
    (i : C(X, Y)) (r : C(Y, X)) (hi : LeftInverse r i) : StronglyZeroDimensionalSpace X := by
  constructor
  intro A B ha hb hd
  have pull (S : Set X) (hs : ZeroSets.IsZeroSet S) : ZeroSets.IsZeroSet (r ⁻¹' S) := by
    obtain ⟨f, hf, rfl⟩ := hs
    exact ⟨f ∘ r, hf.comp r.continuous, rfl⟩
  obtain ⟨U, hu, hA, hB⟩ := h.out _ _ (pull A ha) (pull B hb) (hd.preimage r)
  exact ⟨_, hu.preimage i.continuous, fun x hx ↦ hA (show r (i x) ∈ A from (hi x).symm ▸ hx),
    fun x hx ↦ hB (show r (i x) ∈ B from (hi x).symm ▸ hx)⟩

namespace OpenSpectrum

variable [CompactSpace X] [T2Space X]

/-- Finite covering dimension of the spectrum passes to its compact Hausdorff retract. -/
theorem finiteDimensional [h : FiniteDimensionalSpace (OpenSpectrum X)] :
    FiniteDimensionalSpace X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  obtain ⟨n, hn⟩ := h.out
  exact ⟨n, hn.of_retract i r hi⟩

/-- Clopen separators of zero sets in the spectrum restrict to its compact Hausdorff retract. -/
theorem stronglyZero [h : StronglyZeroDimensionalSpace (OpenSpectrum X)] :
    StronglyZeroDimensionalSpace X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  exact h.of_retract i r hi

/-- Abelian fundamental groups of the spectrum imply the same for a compact Hausdorff input. -/
theorem abelian [AbelianFundamentalGroupSpace (OpenSpectrum X)] :
    AbelianFundamentalGroupSpace X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  exact abelianFundamentalGroupSpace_of_retract i r hi

/-- Semilocal simple connectivity of the spectrum restricts to the compact Hausdorff input. -/
theorem semi (h : LocalHomotopy.SemiSimple (OpenSpectrum X)) : LocalHomotopy.SemiSimple X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  exact h.of_retract i r hi

end OpenSpectrum

namespace FigureEightSpectrum

/-- Prime filters of opens of the countable power of the figure-eight. -/
abbrev Space := OpenSpectrum (ℕ → FigureEight)

local instance : CompactSpace FigureEight := FigureEight.compactSpace

/-- The figure-eight is also a retract by taking constant sequences. -/
theorem figure_eight_retract :
    ∃ i : C(FigureEight, Space), ∃ r : C(Space, FigureEight), LeftInverse r i := by
  obtain ⟨i, r, hi⟩ := OpenSpectrum.retraction (X := ℕ → FigureEight)
  exact ⟨i.comp ⟨fun x _ ↦ x, continuous_pi fun _ ↦ continuous_id⟩,
    ⟨fun p ↦ r p 0, (continuous_apply 0).comp r.continuous⟩, fun x ↦
      congrFun (hi (fun _ ↦ x)) 0⟩

instance : Nontrivial Space := by
  have : Nontrivial FigureEight := Bouquet.nontrivial
  obtain ⟨_, _, hi⟩ := figure_eight_retract
  exact hi.injective.nontrivial

/-- The constant sequences give distinct points of the power. -/
theorem nontrivial_power : Nontrivial (ℕ → FigureEight) := by
  have : Nontrivial FigureEight := Bouquet.nontrivial
  infer_instance

end FigureEightSpectrum

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.StarHomotopy
section _Consolidated_007

/-!
# Homotopy and homology of the uniquely homogeneous extension

The return map preserves continuity on connected first-countable sources,
including paths, cubes and simplices. This supplies left inverses on the
fundamental group, all higher homotopy groups and singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.RigidStarTree

variable {X : Type} [TopologicalSpace X] [Nonempty X] [T1Space X]

/-- The inclusion as a continuous map. -/
def inclusion (X : Type) [TopologicalSpace X] [Nonempty X] : C(X, Extension X) :=
  ⟨includeX X, include_embedding.continuous⟩

private def back {x : X} (p : Path (includeX X x) (includeX X x)) : Path x x where
  toFun := returnX X ∘ p
  continuous_toFun := return_cont _ p.continuous
  source' := by simp [return_include]
  target' := by simp [return_include]

private theorem back_hom {x : X} {p q : Path (includeX X x) (includeX X x)}
    (h : p.Homotopic q) : (back p).Homotopic (back q) := by
  obtain ⟨H⟩ := h
  exact ⟨{
    toContinuousMap := ⟨_, return_cont _ H.continuous⟩
    map_zero_left := fun t ↦ congrArg (returnX X) (H.apply_zero t)
    map_one_left := fun t ↦ congrArg (returnX X) (H.apply_one t)
    prop' := fun s t ht ↦ congrArg (returnX X) (H.prop' s t ht)
  }⟩

private theorem back_trans {x : X} (p q : Path (includeX X x) (includeX X x)) :
    back (p.trans q) = (back p).trans (back q) := by
  ext t
  rw [Path.trans_apply]
  change returnX X (p.trans q t) = _
  rw [Path.trans_apply]
  split_ifs <;> rfl

private def pull (x : X) : FundamentalGroup (Extension X) (includeX X x) →*
    FundamentalGroup X x where
  toFun a := .fromPath (Quotient.map back (fun _ _ h ↦ back_hom h) a.toPath)
  map_one' := by
    apply congrArg CategoryTheory.End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl (Path.refl x)).cast
      (by ext; exact (return_include x).symm) rfl⟩
  map_mul' := by
    rintro ⟨p⟩ ⟨q⟩
    refine Quotient.inductionOn₂ p q fun u v ↦ ?_
    apply congrArg CategoryTheory.End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl _).cast (back_trans v u).symm rfl⟩

/-- The injection on fundamental groups admits a homomorphic left inverse. -/
theorem fundamental_split (x : X) :
    ∃ r : FundamentalGroup (Extension X) (includeX X x) →* FundamentalGroup X x,
      LeftInverse r (FundamentalGroup.map (inclusion X) x) := by
  refine ⟨pull x, ?_⟩
  rintro ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (return_include (γ t)).symm) rfl⟩

/-- Semilocal simple connectivity is reflected by the extension. -/
theorem semiSimple (h : LocalHomotopy.SemiSimple (Extension X)) :
    LocalHomotopy.SemiSimple X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h (includeX X x)
  have hi := (include_embedding (X := X)).continuous
  refine ⟨_, hi.continuousAt.preimage_mem_nhds hs, fun p hp ↦ ?_⟩
  obtain ⟨H⟩ := back_hom (hc (p.map hi) hp)
  exact ⟨H.cast (by ext t; exact return_include (p t)) (by ext t; exact return_include x)⟩

/-- Higher homotopy groups vanish downstairs if they vanish in the extension. -/
theorem aspherical (h : AsphericalSpace (Extension X)) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  let i := inclusion X
  let mapI : HomotopyGroup.Pi n X x → HomotopyGroup.Pi n (Extension X) (i x) :=
    Quotient.map'
      (fun f ↦ ⟨i.comp f.val, fun t ht ↦ by simp [f.property t ht]⟩)
      (fun f g ⟨H⟩ ↦ ⟨{
        toContinuousMap := i.comp H.toContinuousMap
        map_zero_left := fun t ↦ by simp
        map_one_left := fun t ↦ by simp
        prop' := fun s t ht ↦ congrArg i (H.prop' s t ht)
      }⟩)
  have hi : Injective mapI := by
    intro a b
    refine Quotient.inductionOn₂ a b fun f g he ↦ ?_
    obtain ⟨H⟩ := Quotient.exact he
    apply Quotient.sound
    exact ⟨{
      toContinuousMap := ⟨_, return_cont _ H.continuous⟩
      map_zero_left := fun t ↦ (congrArg (returnX X) (H.apply_zero t)).trans (return_include _)
      map_one_left := fun t ↦ (congrArg (returnX X) (H.apply_one t)).trans (return_include _)
      prop' := fun s t ht ↦ (congrArg (returnX X) (H.prop' s t ht)).trans (return_include _)
    }⟩
  have := h.out (i x) n hn
  exact hi.subsingleton

section Homology

open CategoryTheory AlgebraicTopology Convexity

local instance (n : ℕ) : FirstCountableTopology (StdSimplex ℝ (Fin n)) :=
  (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin n)).firstCountableTopology

private def singularReturn :
    TopCat.toSSet.obj (TopCat.of (Extension X)) ⟶ TopCat.toSSet.obj (TopCat.of X) where
  app n := TypeCat.ofHom fun p ↦
    ((TopCat.of X).toSSetObjEquiv n).symm
      ⟨_, return_cont _ (((TopCat.of (Extension X)).toSSetObjEquiv n) p).continuous⟩
  naturality _ _ _ := rfl

private theorem singular_split :
    TopCat.toSSet.map (TopCat.ofHom (inclusion X)) ≫ singularReturn = 𝟙 _ := by
  ext n p
  apply ((TopCat.of X).toSSetObjEquiv n).injective
  ext t
  exact return_include _

/-- The inclusion induces a split injection on singular homology. -/
theorem homology_split (R : Type) [CommRing R] (n : ℕ) :
    ∃ r : SingularHomology R (Extension X) n ⟶ SingularHomology R X n,
      singularHomologyMap R (inclusion X) n ≫ r = 𝟙 _ := by
  let F := (SSet.chainComplexFunctor (ModuleCat.{0} R)).obj (ModuleCat.of R (ULift.{0} R))
  refine ⟨HomologicalComplex.homologyMap (F.map singularReturn) n, ?_⟩
  change HomologicalComplex.homologyMap
    (F.map (TopCat.toSSet.map (TopCat.ofHom (inclusion X)))) n ≫ _ = _
  erw [← HomologicalComplex.homologyMap_comp, ← F.map_comp, singular_split, F.map_id,
    HomologicalComplex.homologyMap_id]
  rfl

private theorem inject_homology (n : ℕ) :
    Injective (singularHomologyMap ℤ (inclusion X) n).hom := by
  obtain ⟨r, hr⟩ := homology_split (X := X) ℤ n
  exact LeftInverse.injective (g := r.hom) fun x ↦ by
    change (singularHomologyMap ℤ (inclusion X) n ≫ r) x = x
    rw [hr]
    rfl

private theorem torsion_free (h : TorsionFreeHomologySpace (Extension X)) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  apply inject_homology
  rw [map_zero]
  exact h.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

private theorem trivial_first (h : TrivialFirstHomologySpace (Extension X)) :
    TrivialFirstHomologySpace X :=
  have := h.out
  ⟨(inject_homology 1).subsingleton⟩

end Homology

private theorem abelian (h : AbelianFundamentalGroupSpace (Extension X)) :
    AbelianFundamentalGroupSpace X := by
  constructor
  intro x a b
  obtain ⟨_, hi⟩ := fundamental_split x
  apply hi.injective
  rw [map_mul, map_mul, h.out]

private theorem fg (h : FinitelyGeneratedFundamentalGroupSpace (Extension X)) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨r, hr⟩ := fundamental_split x
  have := h.out (includeX X x)
  exact Group.fg_of_surjective hr.surjective

private theorem tf (h : TorsionFreeFundamentalGroupSpace (Extension X)) :
    TorsionFreeFundamentalGroupSpace X := by
  constructor
  intro x a n hn ha
  obtain ⟨_, hi⟩ := fundamental_split x
  apply hi.injective
  rw [map_one]
  exact h.out _ _ n hn (by rw [← map_pow, ha, map_one])

namespace Example

open CWComplexes

/-- The four summands supplying the desired subspace and homotopy obstructions. -/
abbrev Base := Ultrafilter ℕ ⊕ HawaiianEarring ⊕ IntegerPuncturedPlane.Space ⊕ RealProjectivePlane

private theorem t1 : T1Space Base := by
  have := RealProjectivePlane.t2Space
  unfold Base
  infer_instance

attribute [local instance] t1

/-- A uniquely homogeneous extension of four spaces. -/
abbrev Space := Extension Base

/-- The tree admits a unique homeomorphism between any two specified points. -/
theorem unique : UniquelyHomogeneousSpace Space := homogeneous

/-- The first summand embeds as a subspace. -/
theorem beta : ContainsBetaNat Space :=
  ⟨_, include_embedding.comp IsEmbedding.inl⟩

/-- The Hawaiian earring supplies arbitrarily small essential loops. -/
theorem not_semiSimple : ¬ LocalHomotopy.SemiSimple Space := by
  intro h
  have hs := semiSimple h
  exact HomotopyMore.earring (LocalHomotopy.sum_semiSimple_iff.mp
    (LocalHomotopy.sum_semiSimple_iff.mp hs).2).1

/-- The integer-punctured plane supplies a nonabelian fundamental group. -/
theorem not_abelian : ¬ AbelianFundamentalGroupSpace Space := by
  intro h
  have hs := abelian h
  exact IntegerPuncturedPlane.not_abelian (sum_abelianFundamentalGroup_iff.mp
    (sum_abelianFundamentalGroup_iff.mp (sum_abelianFundamentalGroup_iff.mp hs).2).2).1

/-- A fundamental group surjects onto the infinitely generated one of the punctured plane. -/
theorem not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have hs := fg h
  exact IntegerPuncturedPlane.not_fg (sum_finitelyGeneratedFundamentalGroup_iff.mp
    (sum_finitelyGeneratedFundamentalGroup_iff.mp
      (sum_finitelyGeneratedFundamentalGroup_iff.mp hs).2).2).1

/-- The real projective plane supplies torsion in a fundamental group. -/
theorem not_tf : ¬ TorsionFreeFundamentalGroupSpace Space := by
  intro h
  have hs := tf h
  exact CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
    (sum_torsionFreeFundamentalGroup_iff.mp (sum_torsionFreeFundamentalGroup_iff.mp
      (sum_torsionFreeFundamentalGroup_iff.mp hs).2).2).2

/-- Higher homotopy survives from the projective plane. -/
theorem not_aspherical : ¬ AsphericalSpace Space := by
  intro h
  have hs := aspherical h
  exact CWManifolds.realProjectivePlane_not_aspherical (sum_aspherical_iff.mp
    (sum_aspherical_iff.mp (sum_aspherical_iff.mp hs).2).2).2

/-- Integral homology contains torsion from the real projective plane. -/
theorem not_torsionFreeHomology : ¬ TorsionFreeHomologySpace Space := by
  intro h
  have hs := torsion_free h
  exact CWManifolds.realProjectivePlane_not_torsionFreeHomology (sum_torsionFreeHomology_iff.mp
    (sum_torsionFreeHomology_iff.mp (sum_torsionFreeHomology_iff.mp hs).2).2).2

/-- Nonzero first homology survives from the real projective plane. -/
theorem not_trivialFirstHomology : ¬ TrivialFirstHomologySpace Space := by
  intro h
  have hs := trivial_first h
  exact CWManifolds.realProjectivePlane_not_trivialFirstHomology (sum_trivialFirstHomology_iff.mp
    (sum_trivialFirstHomology_iff.mp (sum_trivialFirstHomology_iff.mp hs).2).2).2

end Example

end TopologyByExample.RigidStarTree

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.UltraconnectedSupports
section _Consolidated_008

/-!
# Singular homology in ultraconnected extensions by finite supports

We adapt the lower extension and finite-point collapse from Evgenii
Pavlov's solution of TBE-OP-6956. The compact-set argument works also for
singular homology, since a bounding singular chain uses finitely many
compact simplices.

The original construction was written by Codex (OpenAI GPT-6) under the
direction of Evgenii Pavlov. This file was written by Codex (OpenAI's AI
model) working under the direction of David R. MacIver, who reviews it and
is responsible for it.
-/

public section

open Set Topology TopologicalSpace Convexity CategoryTheory
open scoped unitInterval

namespace TopologyByExample

namespace CompactReturns

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private abbrev Simplex (Y : Type*) [TopologicalSpace Y] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), Y)

private noncomputable def send (r : Y → X) {n : ℕ} (s : Simplex Y n) : Simplex X n := by
  classical
  exact if h : Continuous (r ∘ s) then ⟨r ∘ s, h⟩ else
    ContinuousMap.const _ (r (s (Classical.choice inferInstance)))

private theorem send_apply {r : Y → X} {n : ℕ} {s : Simplex Y n} (h : Continuous (r ∘ s)) :
    ⇑(send r s) = r ∘ s := by
  rw [send, dite_eq_left h]
  rfl

variable (R : Type) [CommRing R]

private noncomputable def push (r : Y → X) (n : ℕ) :
    ConcreteChain R Y n →ₗ[R] ConcreteChain R X n := Finsupp.lmapDomain R R (send r)

private theorem on_image {r : Y → X} {i : C(X, Y)} {f : C(X, X)}
    (h : ∀ x, r (i x) = f x) (n : ℕ) (z : ConcreteChain R X n) :
    push R r n (concreteMapChain R i n z) = concreteMapChain R f n z := by
  refine Finsupp.induction_linear z (by simp) (fun u v hu hv ↦ by simp [hu, hv]) fun s t ↦ ?_
  have he : r ∘ i.comp s = f.comp s := funext fun u ↦ h (s u)
  have hs : send r (i.comp s) = f.comp s :=
    DFunLike.coe_injective ((send_apply (he.symm ▸ (f.comp s).continuous)).trans he)
  simp only [push, concreteMapChain_single, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, hs]

private theorem on_boundary {r : Y → X} {n : ℕ} (b : ConcreteChain R Y (n + 1))
    (h : ∀ s ∈ b.support, Continuous (r ∘ s)) :
    concreteBoundary R X n (push R r _ b) = push R r _ (concreteBoundary R Y n b) := by
  rw [← b.sum_single]
  simp only [Finsupp.sum, map_sum]
  refine Finset.sum_congr rfl fun s hs ↦ ?_
  have he (j : Fin (n + 2)) : (send r s).comp (stdFaceMap j) =
      send r (s.comp (stdFaceMap j)) := by
    have hj : Continuous (r ∘ s.comp (stdFaceMap j)) :=
      (h s hs).comp (stdFaceMap j).continuous
    apply DFunLike.coe_injective
    rw [send_apply hj, ContinuousMap.coe_comp, send_apply (h s hs)]
    rfl
  simp only [push, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, concreteBoundary_single,
    map_sum, map_smul, he]

section

universe u

variable {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]

private theorem zero_iff (i : C(A, B)) (n : ℕ) (x : SingularHomology R A n)
    (z : (concreteSingularChainComplex R A).cycles n)
    (hz : (concreteSingularChainComplex R A).homologyπ n z =
      (singularHomologyIsoConcrete R A n).hom x) :
    singularHomologyMap R i n x = 0 ↔
      ∃ b : ConcreteChain R B (n + 1), concreteBoundary R B n b =
        concreteMapChain R i n ((concreteSingularChainComplex R A).iCycles n z) := by
  let K := concreteSingularChainComplex R A
  let L := concreteSingularChainComplex R B
  let g := concreteSingularChainMap R i
  let e := singularHomologyIsoConcrete R B n
  have hm := (ModuleCat.mono_iff_injective (e.hom ≫ L.homologyι n)).mp inferInstance
  rw [← hm.eq_iff, map_zero, ← ConcreteCategory.comp_apply,
    ← Category.assoc, singularHomologyMap, singularHomologyIsoConcrete_naturality,
    Category.assoc, ConcreteCategory.comp_apply, ← hz]
  change (K.homologyπ n ≫ HomologicalComplex.homologyMap g n ≫ L.homologyι n) z = 0 ↔ _
  rw [← Category.assoc, HomologicalComplex.homologyπ_naturality, Category.assoc,
    HomologicalComplex.homology_π_ι, ← Category.assoc, HomologicalComplex.cyclesMap_i,
    Category.assoc]
  change (L.sc n).pOpcycles ((g.f n) (K.iCycles n z)) = 0 ↔ _
  rw [ShortComplex.moduleCat_pOpcycles_eq_zero_iff, chainComplex_sc_f_eq]
  let a := eqToHom (congrArg L.X (by simp : (ComplexShape.down ℕ).prev n = n + 1))
  change (∃ w, (a ≫ L.d (n + 1) n) w = (g.f n) (K.iCycles n z)) ↔ _
  have hd : L.d (n + 1) n = ModuleCat.ofHom (concreteBoundary R B n) :=
    concreteSingularChainComplex_d_succ _ _ _
  rw [hd]
  constructor
  · rintro ⟨w, hw⟩
    exact ⟨a w, hw⟩
  rintro ⟨w, hw⟩
  obtain ⟨t, ht⟩ := (ModuleCat.epi_iff_surjective a).mp inferInstance w
  exact ⟨t, by rw [ConcreteCategory.comp_apply, ht]; exact hw⟩

/-- If a map has left inverses up to homotopy continuous on any prescribed
compact set, it is injective on homology in every degree. -/
theorem injective (i : C(A, B)) (h : ∀ K : Set B, IsCompact K → ∃ r : B → A,
    ContinuousOn r K ∧ ∃ f : C(A, A), (ContinuousMap.id A).Homotopic f ∧ ∀ x, r (i x) = f x)
    (n : ℕ) : Function.Injective (singularHomologyMap R i n) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro x hx
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective
    ((concreteSingularChainComplex R A).homologyπ n)).mp inferInstance
      ((singularHomologyIsoConcrete R A n).hom x)
  obtain ⟨b, hb⟩ := (zero_iff R i n x z hz).mp hx
  let K := ⋃ s ∈ b.support, range s
  have hk : IsCompact K :=
    b.support.finite_toSet.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
  obtain ⟨r, hr, f, hf, he⟩ := h K hk
  have hm : singularHomologyMap R f n x = 0 := by
    apply (zero_iff R f n x z hz).mpr
    refine ⟨push R r _ b, ?_⟩
    rw [on_boundary, hb, on_image R he]
    intro s hs
    exact hr.comp_continuous s.continuous fun t ↦ mem_iUnion₂.mpr ⟨s, hs, mem_range_self t⟩
  rwa [← singularHomologyMap_congr_homotopic R hf, singularHomologyMap_id] at hm

end

end CompactReturns


namespace FiniteSupportExtension

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def extend (e : X ≃ₜ Y) : FiniteSupportExtension X → FiniteSupportExtension Y
  | base x => base (e x)
  | vertex s => vertex (s.map e.toEquiv.toEmbedding)

private theorem continuous_extend (e : X ≃ₜ Y) : Continuous (extend e) := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨hu.1.preimage e.continuous, ?_⟩
  intro F hf z hz
  apply hu.2 (F.map e.toEquiv.toEmbedding) hf
  cases z with
  | base x =>
    change support (base (e x)) ⊆ _
    rw [support_base, Finset.singleton_subset_iff]
    exact Finset.mem_map_of_mem _ (hz (Finset.mem_singleton_self _))
  | vertex t =>
    exact Finset.map_subset_map.mpr hz

/-- Transport a finite support extension by mapping each support along a homeomorphism. -/
def congr (e : X ≃ₜ Y) : FiniteSupportExtension X ≃ₜ FiniteSupportExtension Y where
  toFun := extend e
  invFun := extend e.symm
  left_inv := by
    rintro (x | s)
    · simp [extend]
    apply congrArg vertex
    ext x
    simp
  right_inv := by
    rintro (y | s)
    · simp [extend]
    apply congrArg vertex
    ext y
    simp
  continuous_toFun := continuous_extend e
  continuous_invFun := continuous_extend e.symm

/-- Any two points specialise to the vertex indexed by the union of their supports. -/
theorem ultraconnected : UltraconnectedSpace (FiniteSupportExtension X) := inferInstance

/-- An uncountable discrete space gives an extension which is not weakly Lindelöf. -/
theorem not_weaklyLindelof (hx : ¬Countable X) [DiscreteTopology X] :
    ¬WeaklyLindelofSpace (FiniteSupportExtension X) := by
  classical
  let U (F : Finset X) := {x : FiniteSupportExtension X | (support x : Set X) ⊆ F}
  have hu (F) : IsOpen (U F) := isOpen_support_subset (isOpen_discrete _)
  have hc : ⋃₀ range U = univ := by
    exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self (support x), Subset.rfl⟩
  intro h
  obtain ⟨V, hv, hct, hd⟩ := h.out (range U) (by rintro _ ⟨F, rfl⟩; exact hu F) hc
  have hi (u : Set (FiniteSupportExtension X)) (hh : u ∈ V) : (base ⁻¹' u).Countable := by
    obtain ⟨F, rfl⟩ := hv hh
    exact F.finite_toSet.countable.mono fun x hx ↦ hx (Finset.mem_singleton_self x)
  apply hx
  apply countable_univ_iff.mp
  refine (hct.biUnion hi).mono fun x _ ↦ ?_
  have ho := isOpenEmbedding_base.isOpenMap _ (isOpen_discrete ({x} : Set X))
  obtain ⟨y, ⟨z, hz, rfl⟩, hy⟩ :=
    mem_closure_iff.mp (hd (base x)) _ ho (mem_image_of_mem _ (mem_singleton _))
  obtain rfl : z = x := hz
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp hy
  exact mem_iUnion₂.mpr ⟨u, hu, hx⟩

private theorem move [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (b x : X) : ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ f x = b := by
  classical
  by_cases h : x = b
  · exact ⟨_, .refl _, h⟩
  obtain ⟨V, hV, hv, hc⟩ := hl x Set.univ Filter.univ_mem
  let inc : C(V, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hn : inc.Nullhomotopic := hc.comp_right ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨a, ⟨H⟩⟩ := hn
  obtain ⟨p⟩ := PathConnectedSpace.joined a b
  let G : inc.Homotopy (ContinuousMap.const V b) := H.trans p.toHomotopyConst
  obtain ⟨K, hk, hkc, hs⟩ := exists_mem_nhds_isClosed_subset
    (Filter.inter_mem hv (isClosed_singleton.isOpen_compl.mem_nhds (show x ∉ {b} from h)))
  obtain ⟨φ, hφ, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular x (interior K)ᶜ
    isOpen_interior.isClosed_compl (not_not.mpr (mem_interior_iff_mem_nhds.mpr hk))
  let τ (z : I × X) := z.1 * unitInterval.symm (φ z.2)
  have hτ : Continuous τ :=
    continuous_fst.mul (unitInterval.continuous_symm.comp (hφ.comp continuous_snd))
  let g (z : I × X) : X := if hy : z.2 ∈ K then G (τ z, ⟨z.2, (hs hy).1⟩) else z.2
  have hg : Continuous g := by
    let A := (Prod.snd : I × X → X) ⁻¹' K
    let B := (Prod.snd : I × X → X) ⁻¹' (interior K)ᶜ
    have hA : ContinuousOn g A := by
      refine continuousOn_iff_continuous_domRestrict.mpr ?_
      let m : A → V := fun z ↦ ⟨z.val.2, (hs z.property).1⟩
      have hm : Continuous m := continuous_subtypeVal.snd.subtype_mk _
      refine (G.continuous.comp ((hτ.comp continuous_subtypeVal).prodMk hm)).congr ?_
      intro z
      change G (τ z.val, m z) = g z.val
      unfold g
      rw [dite_eq_left (show z.val.2 ∈ K from z.property)]
    have hB : ContinuousOn g B := by
      apply continuous_snd.continuousOn.congr
      intro z hz
      unfold g
      split
      · have ht : φ z.2 = 1 := h₁ hz
        simp only [τ, ht, unitInterval.symm_one, mul_zero]
        exact G.map_zero_left _
      · rfl
    have he : A ∪ B = univ := eq_univ_of_forall fun z ↦
      (em (z.2 ∈ interior K)).imp (fun h ↦ show z.2 ∈ K from interior_subset h) id
    have hh := hA.union_of_isClosed hB (hkc.preimage continuous_snd)
      (isOpen_interior.isClosed_compl.preimage continuous_snd)
    exact continuousOn_univ.mp (he ▸ hh)
  let f : C(X, X) := ⟨fun y ↦ g (1, y), hg.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨f, ⟨{
    toContinuousMap := ⟨g, hg⟩
    map_zero_left := ?_
    map_one_left := fun _ ↦ rfl
    prop' := ?_ }⟩, ?_⟩
  · intro y
    change g (0, y) = y
    unfold g
    split
    · simp only [τ, zero_mul]
      exact G.map_zero_left _
    · rfl
  · intro t y hy
    have ey : y = b := hy
    subst y
    change g (t, b) = b
    unfold g
    exact dite_eq_right (show b ∉ K from fun hb ↦ (hs hb).2 rfl)
  · change g (1, x) = b
    simp only [g, dite_eq_left (mem_of_mem_nhds hk), τ, h₀, unitInterval.symm_zero, mul_one]
    exact G.map_one_left _

/-- A finite subset of a path connected normal Hausdorff LC space can be
collapsed to a point by a map homotopic to the identity relative to that point. -/
theorem collapse [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (b : X) {S : Set X} (hs : S.Finite) :
    ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ ∀ x ∈ S, f x = b := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, .refl _, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨f, hf, he⟩ := ih
    obtain ⟨g, ⟨H⟩, hg⟩ := move hl b (f x)
    have hb : f b = b := (hf.fst_eq_snd (mem_singleton b)).symm
    have hgb : g b = b := (H.fst_eq_snd (mem_singleton b)).symm
    refine ⟨g.comp f, hf.trans ⟨{
      toHomotopy := H.toHomotopy.compContinuousMap f
      prop' := ?_ }⟩, ?_⟩
    · rintro t _ rfl
      exact H.prop' t _ hb
    · rintro y (rfl | hy)
      · exact hg
      · exact (congrArg g (he _ hy)).trans hgb


/-- Embedding the original space induces injections on all singular homology groups. -/
theorem injective [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (R : Type) [CommRing R] (n : ℕ) :
    Function.Injective (singularHomologyMap R
      (⟨base, continuous_base⟩ : C(X, FiniteSupportExtension X)) n) := by
  apply CompactReturns.injective
  intro K hk
  let b := Classical.choice (inferInstance : Nonempty X)
  obtain ⟨A, ha⟩ := exists_chart hk
  obtain ⟨f, ⟨H⟩, he⟩ := collapse hl b A.finite_toSet
  let r : FiniteSupportExtension X → X
    | base x => f x
    | vertex _ => b
  refine ⟨r, continuousOn_iff.mpr ?_, f, ⟨H.toHomotopy⟩, fun _ ↦ rfl⟩
  intro z hz U hu h
  have ho := hu.preimage f.continuous
  cases z with
  | base x =>
    refine ⟨base '' (f ⁻¹' U), isOpenEmbedding_base.isOpenMap _ ho,
      mem_image_of_mem base (show x ∈ f ⁻¹' U from h), ?_⟩
    rintro _ ⟨⟨y, hy, rfl⟩, _⟩
    exact hy
  | vertex F =>
    change b ∈ U at h
    have hp : (F : Set X) ⊆ f ⁻¹' U := by
      intro x hx
      change f x ∈ U
      exact (he x ((vertex_mem_chart.mp (ha hz)) hx)).symm ▸ h
    refine ⟨_, isOpen_support_subset ho, hp, ?_⟩
    rintro (x | t) ht
    · exact ht.1 (Finset.mem_singleton_self x)
    exact h

section

variable [T1Space X] [NormalSpace X] [Nonempty X] [PathPreconnectedSpace X]

/-- Torsion-free homology of the extension implies torsion-free homology of the original space. -/
theorem torsionFree (hl : LocallyContractibleSpace X)
    (h : TorsionFreeHomologySpace (FiniteSupportExtension X)) : TorsionFreeHomologySpace X := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  refine ⟨fun n x k hk hx ↦ ?_⟩
  apply injective hl ℤ n
  rw [map_zero]
  exact h.out _ _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- Trivial first homology of the extension implies trivial first homology of the original space. -/
theorem trivialFirst (hl : LocallyContractibleSpace X)
    (h : TrivialFirstHomologySpace (FiniteSupportExtension X)) : TrivialFirstHomologySpace X := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have := h.out
  exact ⟨(injective hl ℤ 1).subsingleton⟩

/-- Finite generation of total homology passes back to the original space. -/
theorem fg (hl : LocallyContractibleSpace X)
    (h : FinitelyGeneratedHomologySpace (FiniteSupportExtension X)) :
    FinitelyGeneratedHomologySpace X := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨⟨N, hv⟩, hf⟩ := h
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hv n hn
    exact (injective hl ℤ n).subsingleton
  have := hf n
  exact Module.Finite.of_injective (singularHomologyMap ℤ
    (⟨base, continuous_base⟩ : C(X, FiniteSupportExtension X)) n).hom (injective hl ℤ n)

end

end FiniteSupportExtension

/-- Finite compact tests force all intersections of open sets to be open. -/
theorem alexandrov_of_anticompact_k1 {X : Type*} [TopologicalSpace X] [h : AnticompactSpace X]
    [CompactlyCoherentSpace X] : AlexandrovDiscrete X := by
  constructor
  intro S hS
  refine CompactlyCoherentSpace.isOpen_iff.mpr fun K hk ↦ ?_
  have : Finite K := h.finite_of_isCompact _ hk
  rw [preimage_sInter]
  exact isOpen_iInter₂ fun U hu ↦ (hS U hu).preimage continuous_subtypeVal

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.WithGenericPoint
section _Consolidated_009

/-!
# A hereditarily separable space with a dispersion point that is not hereditarily Lindelöf

Given a space `Y`, adjoin a point `g` that lies in every nonempty open set: the open sets of
`WithGeneric Y` are the empty set and the sets `{g} ∪ V` with `V` open in `Y`. The space `Y` sits
in it as a subspace, the complement of `g`, and the new space is connected, since any two nonempty
open sets meet in `g`. A subspace containing `g` has the dense point `g`; a subspace avoiding `g` is
a subspace of `Y`. So:

* if `Y` is totally disconnected, then `g` is a dispersion point;
* if `Y` is hereditarily separable, so is `WithGeneric Y`;
* if `Y` is not Lindelöf, then `WithGeneric Y` is not hereditarily Lindelöf.

The countable ordinals with the Cantor topology refined by initial segments
(`TopologyByExample.OmegaOneInitialCantor`) are totally separated, hereditarily separable and not
Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WithGenericPoint

universe u

/-- A space `Y` with an added point lying in every nonempty open set. -/
def WithGeneric (Y : Type u) : Type u := Option Y

variable {Y : Type u} [TopologicalSpace Y]

/-- The added point. -/
def gen : WithGeneric Y := none

/-- The inclusion of `Y`. -/
def emb : Y → WithGeneric Y := some

/-- The open sets are the empty set and the sets `{g} ∪ V` with `V` open in `Y`. -/
instance : TopologicalSpace (WithGeneric Y) where
  IsOpen U := U = ∅ ∨ (gen ∈ U ∧ IsOpen (emb ⁻¹' U))
  isOpen_univ := Or.inr ⟨trivial, isOpen_univ⟩
  isOpen_inter s t hs ht := by
    rcases hs with rfl | ⟨hs1, hs2⟩
    · exact Or.inl (empty_inter t)
    rcases ht with rfl | ⟨ht1, ht2⟩
    · exact Or.inl (inter_empty s)
    exact Or.inr ⟨⟨hs1, ht1⟩, hs2.inter ht2⟩
  isOpen_sUnion F hF := by
    by_cases h : ∃ U ∈ F, gen ∈ U
    · obtain ⟨U, hU, hgU⟩ := h
      refine Or.inr ⟨⟨U, hU, hgU⟩, ?_⟩
      rw [preimage_sUnion]
      exact isOpen_biUnion fun V hV ↦ (hF V hV).elim (fun h ↦ h ▸ isOpen_empty) (·.2)
    · push Not at h
      exact Or.inl (sUnion_eq_empty.2 fun U hU ↦ (hF U hU).resolve_right fun h' ↦ h U hU h'.1)

/-- Open sets of `WithGeneric Y`, unfolded. -/
theorem isOpen_iff {U : Set (WithGeneric Y)} :
    IsOpen U ↔ U = ∅ ∨ (gen ∈ U ∧ IsOpen (emb ⁻¹' U)) := Iff.rfl

/-- Every nonempty open set contains the added point. -/
theorem gen_mem {U : Set (WithGeneric Y)} (hU : IsOpen U) (hne : U.Nonempty) : gen ∈ U := by
  rcases hU with rfl | ⟨h, -⟩
  · exact (not_nonempty_empty hne).elim
  · exact h

omit [TopologicalSpace Y] in
/-- Every point other than the added one lies in the image of `Y`. -/
theorem exists_emb_eq {x : WithGeneric Y} (hx : x ≠ gen) : ∃ y, emb y = x := by
  rcases x with _ | y
  · exact (hx rfl).elim
  · exact ⟨y, rfl⟩

/-- `Y` is a subspace of `WithGeneric Y`. -/
theorem isInducing_emb : IsInducing (emb : Y → WithGeneric Y) := by
  refine ⟨TopologicalSpace.ext (funext fun V ↦ propext ?_)⟩
  rw [isOpen_induced_iff]
  constructor
  · intro hV
    have h : emb ⁻¹' insert gen (emb '' V) = V := by
      ext y
      constructor
      · rintro (h | ⟨z, hz, hzy⟩)
        · cases h
        · rwa [← Option.some_injective _ hzy]
      · exact fun hy ↦ Or.inr ⟨y, hy, rfl⟩
    exact ⟨insert gen (emb '' V), Or.inr ⟨mem_insert _ _, by rwa [h]⟩, h⟩
  · rintro ⟨U, hU | ⟨-, hU⟩, rfl⟩
    · rw [hU, preimage_empty]
      exact isOpen_empty
    · exact hU

/-- The space with the added point is preconnected. -/
instance : PreconnectedSpace (WithGeneric Y) where
  isPreconnected_univ := by
    intro U V hU hV _ hUne hVne
    rw [univ_inter] at hUne hVne ⊢
    exact ⟨gen, gen_mem hU hUne, gen_mem hV hVne⟩

/-- If `Y` is totally disconnected, the added point is a dispersion point. -/
theorem hasDispersionPoint [TotallyDisconnectedSpace Y] : HasDispersionPoint (WithGeneric Y) := by
  refine ⟨⟨gen, fun t ht htc ↦ ?_⟩⟩
  have ht' : emb '' (emb ⁻¹' t) = t := by
    refine image_preimage_eq_of_subset fun x hx ↦ ?_
    exact exists_emb_eq (ht hx)
  rw [← ht'] at htc ⊢
  have := (isInducing_emb.isPreconnected_image).1 htc
  exact (TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) this).image _

/-- If `Y` is hereditarily separable, so is `WithGeneric Y`. -/
theorem hereditarilySeparableSpace [HereditarilySeparableSpace Y] :
    HereditarilySeparableSpace (WithGeneric Y) := by
  refine hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ ?_
  by_cases hg : gen ∈ S
  · refine ⟨{gen}, singleton_subset_iff.2 hg, countable_singleton _, fun x _ ↦ ?_⟩
    refine mem_closure_iff.2 fun o ho hxo ↦ ⟨gen, gen_mem ho ⟨x, hxo⟩, rfl⟩
  · obtain ⟨E, hES, hEc, hSE⟩ :=
      HereditarilySeparableSpace.exists_countable_subset_closure (emb ⁻¹' S)
    refine ⟨emb '' E, image_subset_iff.2 hES, hEc.image _, fun x hx ↦ ?_⟩
    obtain ⟨y, rfl⟩ := exists_emb_eq (fun h : x = gen ↦ hg (h ▸ hx))
    exact image_closure_subset_closure_image isInducing_emb.continuous ⟨y, hSE hx, rfl⟩

/-- If `Y` is not Lindelöf, then `WithGeneric Y` is not hereditarily Lindelöf. -/
theorem not_hereditarilyLindelofSpace (hY : ¬ LindelofSpace Y) :
    ¬ HereditarilyLindelofSpace (WithGeneric Y) := by
  intro h
  have := HereditarilyLindelofSpace.isLindelof (emb '' (univ : Set Y))
  exact hY (isLindelof_univ_iff.1 ((isInducing_emb.isLindelof_iff).2 this))

end TopologyByExample.WithGenericPoint

end

end _Consolidated_009
