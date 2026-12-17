/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.TinyBundle017
public import TopologyByExample.Theorems.BiconnectedBridgeTreeBasic
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.SparseTwin044
import Mathlib.Order.OrderIsoNat
import Mathlib.Topology.Algebra.Order.Floor

/-!
# `TopologyByExample.Theorems.TinyBundle059`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BiconnectedBridgeCover
section _Consolidated_001

/-!
# Closed covers of the bridge tree

A closed part of the ordinary points of the bridge gives a closed disjoint sum of
copies in the tree, one for each parent. Countably many such sums cover the children.
The same argument applied inside an open set expresses it as a countable union of
closed sets when the seed is perfectly normal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type} [TopologicalSpace B]

private def ordinary : Set Space := ({neg} ∪ range topPt)ᶜ

private theorem ordinary_open : IsOpen ordinary := by
  have h : IsClosed (range topPt) := by simpa using isClosed_topPts univ
  exact (isClosed_singleton.union h).isOpen_compl

private theorem ordinary_iff {x : Space} : x ∈ ordinary ↔ x ≠ neg ∧ ∀ n, x ≠ topPt n := by
  simp [ordinary, ne_comm]

private def band (K : BiconnectedBridgeTree B → Set Space) : Set (BiconnectedBridgeTree B) :=
  {x | match x with
    | .child w p => p.val ∈ K w
    | _ => False}

private theorem closed_band {K : BiconnectedBridgeTree B → Set Space}
    (hc : ∀ w, IsClosed (K w)) (ho : ∀ w, K w ⊆ ordinary) : IsClosed (band K) := by
  classical
  apply isClosed_iff.mpr
  refine ⟨isClosed_empty, fun w ↦ ?_⟩
  have he : copy w ⁻¹' band K = K w ∪ (if w ∈ band K then {neg} else ∅) := by
    ext x
    rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
    · have hn : neg ∉ K w := fun hk ↦ (ordinary_iff.mp (ho w hk)).1 rfl
      by_cases h : w ∈ band K <;> simp [h, hn]
    · have hn : topPt n ∉ K w := fun hk ↦ (ordinary_iff.mp (ho w hk)).2 n rfl
      have ha : apex n ∉ band K := id
      by_cases h : w ∈ band K <;> simp [h, hn, ha, topPt_ne_neg]
    · rw [mem_preimage, copy_ord]
      change p.val ∈ K w ↔ _
      by_cases h : w ∈ band K <;> simp [h, p.property.1]
  rw [he]
  split <;> first | exact (hc w).union isClosed_singleton | simpa using hc w

private theorem exists_closed_in_open {Y : Type*} [TopologicalSpace Y] [PerfectlyNormalSpace Y]
    {s : Set Y} (h : IsOpen s) : ∃ K : ℕ → Set Y, (∀ n, IsClosed (K n)) ∧ s = ⋃ n, K n := by
  obtain ⟨G, hG, he⟩ := isGδ_iff_eq_iInter_nat.mp h.isClosed_compl.isGδ
  exact ⟨fun n ↦ (G n)ᶜ, fun n ↦ (hG n).isClosed_compl, by rw [← compl_iInter, ← he, compl_compl]⟩

private def bandMap (K : Set Space) (ho : K ⊆ ordinary)
    (v : Σ _ : BiconnectedBridgeTree B, K) : BiconnectedBridgeTree B :=
  child v.1 ⟨v.2.val, ordinary_iff.mp (ho v.2.property)⟩

private theorem closedEmbedding_bandMap {K : Set Space} (hc : IsClosed K) (ho : K ⊆ ordinary) :
    IsClosedEmbedding (bandMap (B := B) K ho) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · apply continuous_sigma
    intro w
    convert (continuous_copy w).comp (continuous_subtypeVal (p := (· ∈ K))) using 1
    funext x
    exact (copy_ord w ⟨x.val, ordinary_iff.mp (ho x.property)⟩).symm
  · rintro ⟨w, x⟩ ⟨v, y⟩ h
    obtain ⟨rfl, he⟩ := BiconnectedBridgeTree.child.inj h
    have hxy : x = y := Subtype.ext (congrArg (fun z : Ord ↦ z.val) he)
    cases hxy
    rfl
  · intro s hs
    let F (w : BiconnectedBridgeTree B) : Set Space :=
      ((↑) : K → Space) '' ((fun x : K ↦ (⟨w, x⟩ : Σ _ : BiconnectedBridgeTree B, K)) ⁻¹' s)
    have hF (w) : IsClosed (F w) := hc.isClosedEmbedding_subtypeVal.isClosedMap _
      (hs.preimage continuous_sigmaMk)
    have hFK (w) : F w ⊆ K := fun _ ⟨x, _, hx⟩ ↦ hx ▸ x.property
    have he : bandMap K ho '' s = band F := by
      ext x
      constructor
      · rintro ⟨⟨w, y⟩, hy, rfl⟩
        exact ⟨y, hy, rfl⟩
      · cases x with
        | base => intro h; exact False.elim h
        | apex => intro h; exact False.elim h
        | child w p =>
          rintro ⟨y, hy, he⟩
          exact ⟨⟨w,y⟩, hy, congrArg (child w) (Subtype.ext he)⟩
    rw [he]
    exact closed_band hF fun w ↦ (hFK w).trans ho

/-- Countable metacompactness passes from the seed to the whole bridge tree. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace B] :
    CountablyMetacompactSpace (BiconnectedBridgeTree B) := by
  classical
  obtain ⟨K, hc, hk⟩ := exists_closed_in_open ordinary_open
  have ho n : K n ⊆ ordinary := hk ▸ subset_iUnion K n
  let Kmap (n : ℕ) := bandMap (B := B) (K n) (ho n)
  let C : ℕ → Set (BiconnectedBridgeTree B)
    | 0 => range base
    | 1 => range apex
    | n + 2 => range (Kmap n)
  refine countablyMetacompactSpace_of_countable_closed_cover C ?_ ?_ ?_
  · intro n
    match n with
    | 0 => exact isClosedEmbedding_base.isClosed_range
    | 1 => simpa using isClosed_apex_image (B := B) univ
    | n + 2 => exact (closedEmbedding_bandMap (B := B) (hc n) (ho n)).isClosed_range
  · apply eq_univ_of_forall
    intro x
    apply mem_iUnion.mpr
    cases x with
    | apex n => exact ⟨1,n,rfl⟩
    | base b => exact ⟨0,b,rfl⟩
    | child w p =>
      have hp : p.val ∈ ordinary := ordinary_iff.mpr p.property
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hk ▸ hp)
      exact ⟨n+2, ⟨w, ⟨p.val,hn⟩⟩, rfl⟩
  · intro n
    match n with
    | 0 => exact (Homeomorph.countablyMetacompactSpace_iff
        isClosedEmbedding_base.isEmbedding.toHomeomorph).mp inferInstance
    | 1 =>
      change CountablyMetacompactSpace (range (apex (B := B)))
      have : T1Space (range (apex (B := B))) := by
        constructor
        rintro ⟨x,n,rfl⟩
        have hs : IsClosed ({apex n} : Set (BiconnectedBridgeTree B)) := by
          simpa using isClosed_apex_image (B := B) {n}
        convert hs.preimage (continuous_subtypeVal (p := (· ∈ range (apex (B := B))))) using 1
        ext y
        exact Subtype.ext_iff
      have : Countable (range (apex (B := B))) := (countable_range _).to_subtype
      apply countablyMetacompactSpace_of_closed_gdelta
      intro F _
      simpa using (Set.to_countable Fᶜ).isGδ_compl
    | n + 2 =>
      apply (Homeomorph.countablyMetacompactSpace_iff
        (closedEmbedding_bandMap (B := B) (hc n) (ho n)).isEmbedding.toHomeomorph).mp
      have : CountablyMetacompactSpace Space :=
        countablyMetacompactSpace_of_closed_gdelta fun _ h ↦ h.isGδ
      exact countablyMetacompactSpace_sigma fun _ ↦
        (hc n).isClosedEmbedding_subtypeVal.countablyMetacompactSpace

/-- Every closed subset of the bridge tree is a Gδ when the seed is perfectly normal. -/
theorem closed_gdelta [PerfectlyNormalSpace B] {s : Set (BiconnectedBridgeTree B)}
    (hs : IsClosed s) : IsGδ s := by
  classical
  let O := sᶜ
  have hO : IsOpen O := hs.isOpen_compl
  obtain ⟨D, hD, hd⟩ := exists_closed_in_open (hO.preimage continuous_base)
  choose K hK hk using fun w : BiconnectedBridgeTree B ↦
    exists_closed_in_open ((hO.preimage (continuous_copy w)).inter ordinary_open)
  let A : Set (BiconnectedBridgeTree B) := apex '' (apex ⁻¹' O)
  have hA : IsClosed A := isClosed_apex_image _
  let F (n : ℕ) : Set (BiconnectedBridgeTree B) := (base '' D n) ∪ A ∪ band (fun w ↦ K w n)
  have hF n : IsClosed (F n) :=
    ((isClosedEmbedding_base.isClosedMap _ (hD n)).union hA).union
      (closed_band (fun w ↦ hK w n) fun w ↦ (subset_iUnion (K w) n).trans
        ((hk w) ▸ inter_subset_right))
  have he : O = ⋃ n, F n := by
    ext x
    constructor
    · intro hx
      apply mem_iUnion.mpr
      cases x with
      | apex n => exact ⟨0, Or.inl (Or.inr ⟨n,hx,rfl⟩)⟩
      | base b =>
        obtain ⟨n, hn⟩ := mem_iUnion.mp (hd ▸ (show b ∈ base ⁻¹' O from hx))
        exact ⟨n, Or.inl (Or.inl ⟨b,hn,rfl⟩)⟩
      | child w p =>
        have hp : p.val ∈ copy w ⁻¹' O ∩ ordinary := ⟨by simpa using hx,
          ordinary_iff.mpr p.property⟩
        obtain ⟨n,hn⟩ := mem_iUnion.mp (hk w ▸ hp)
        exact ⟨n, Or.inr hn⟩
    · intro hx
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      rcases hn with ((⟨b,hb,rfl⟩ | ⟨i,hi,rfl⟩) | h)
      · change b ∈ base ⁻¹' O
        rw [hd]
        exact mem_iUnion.mpr ⟨n,hb⟩
      · exact hi
      · cases x with
        | apex => exact False.elim h
        | base => exact False.elim h
        | child w p =>
          have hp : p.val ∈ copy w ⁻¹' O ∩ ordinary := (hk w).symm ▸ mem_iUnion.mpr ⟨n,h⟩
          simpa using hp.1
  have h := IsGδ.iInter_of_isOpen fun n ↦ (hF n).isOpen_compl
  rwa [← compl_iUnion, ← he, compl_compl] at h

end TopologyByExample.BiconnectedBridgeTree
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.FewMapsConsequences
section _Consolidated_002

/-!
# Restrictions on spaces with countably many continuous self-maps

A real-valued function on such a space admits a translate avoiding all integers.
Taking floors gives a locally constant map, which necessarily has finite range.

When the space fails T₁, every open set gives a distinct two-valued map.
An infinite strictly increasing chain of open sets would give either a discrete
sequence or a chain for the specialisation preorder, leading in both cases to
uncountably many continuous self-maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CountableEndomorphisms

variable [h : CountableEndomorphisms X]

private theorem no_injection (f : Set ℕ → C(X, X)) (hf : Function.Injective f) : False := by
  have := h.out
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C(X, X)
  exact Function.cantor_injective (e ∘ f) (he.comp hf)

private theorem finite_range_int (u : X → ℤ) (hu : Continuous u) : (range u).Finite := by
  classical
  by_contra hinf
  let e : ℕ ↪ range u := (show (range u).Infinite from hinf).natEmbedding _
  obtain ⟨a, b, hab⟩ : ∃ a b, u a ≠ u b := by
    obtain ⟨a, ha⟩ := (e 0).property
    obtain ⟨b, hb⟩ := (e 1).property
    exact ⟨a, b, fun he ↦ Nat.zero_ne_one (e.injective (Subtype.ext
      (ha.symm.trans (he.trans hb))))⟩
  let v : Set ℕ → range u → X := fun S z ↦ if z ∈ e '' S then a else b
  let f : Set ℕ → C(X, X) := fun S ↦
    ⟨v S ∘ rangeFactorization u, continuous_of_discreteTopology.comp hu.rangeFactorization⟩
  apply no_injection f
  intro S T he
  ext n
  obtain ⟨x, hx⟩ := rangeFactorization_surjective (e n)
  have hh : v S (rangeFactorization u x) = v T (rangeFactorization u x) :=
    DFunLike.congr_fun he x
  have hne : a ≠ b := fun e ↦ hab (congrArg u e)
  simp only [hx, v, e.injective.mem_set_image] at hh
  split_ifs at hh <;> simp_all

/-- After a translation avoiding the integers the floor function is continuous.
Its range bounds the original real function on both sides. -/
theorem pseudocompact : PseudocompactSpace X := by
  have : Countable X := countable_of_countableEndomorphisms
  constructor
  intro f
  obtain ⟨c, _, hc⟩ := not_subset.mp (fun h' ↦ not_countable_univ
    ((countable_range (fun z : X × ℤ ↦ f z.1 - z.2)).mono h'))
  let g : X → ℝ := fun x ↦ f x - c
  have hg : Continuous g := f.continuous.sub continuous_const
  let u : X → ℤ := fun x ↦ ⌊g x⌋
  have lo (x : X) : (u x : ℝ) < g x := by
    refine (Int.floor_le _).lt_of_ne fun he ↦ hc ⟨(x, u x), ?_⟩
    change f x - u x = c
    rw [he]
    simp [g]
  have hu : Continuous u := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply (show ContinuousAt (fun _ ↦ u x) x from continuousAt_const).congr_of_eventuallyEq
    filter_upwards [(hg.tendsto x) (Ioo_mem_nhds (lo x) (Int.lt_floor_add_one _))] with y hy
    exact Int.floor_eq_iff.mpr ⟨hy.1.le, hy.2⟩
  have hf := (finite_range_int u hu).image (fun z : ℤ ↦ (z : ℝ))
  obtain ⟨m, hm⟩ := hf.bddAbove
  obtain ⟨n, hn⟩ := hf.bddBelow
  constructor
  · refine ⟨m + 1 + c, ?_⟩
    rintro _ ⟨x, rfl⟩
    have ha : (u x : ℝ) ≤ m := hm (mem_image_of_mem _ (mem_range_self x))
    exact (sub_le_iff_le_add.mp ((Int.lt_floor_add_one (g x)).le.trans
      (add_le_add_left ha 1)))
  refine ⟨n + c, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact le_sub_iff_add_le.mp ((hn (mem_image_of_mem _ (mem_range_self x))).trans (lo x).le)

private theorem no_chain (x : ℕ → X) (hs : ∀ i j, i < j → x i ⤳ x j)
    (hn : ∀ i j, i < j → ¬ x j ⤳ x i) : False := by
  classical
  let P := fun y : X ↦ ∃ n : ℕ, ¬ x (n + 1) ⤳ y
  let : Nonempty X := ⟨x 0⟩
  let a := Classical.epsilon fun y ↦ ¬P y
  let idx : Set ℕ → ℕ → ℕ := fun S n ↦ if n ∈ S then 2*n else 2*n+1
  have hidx (S : Set ℕ) : StrictMono (idx S) := by
    intro i j h
    unfold idx
    split_ifs <;> omega
  let f : Set ℕ → X → X := fun S y ↦ if h : P y then x (idx S (Nat.find h)) else a
  have hc (S : Set ℕ) : Continuous (f S) := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    change f S y ∈ U at hy
    by_cases h : P y
    · rw [show f S y = _ from dite_eq_left h] at hy
      have hm : y ∈ (closure {x (Nat.find h + 1)})ᶜ :=
        fun he ↦ Nat.find_spec h (specializes_iff_mem_closure.mpr he)
      filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hm] with z hz
      have hz' : ¬ x (Nat.find h + 1) ⤳ z :=
        fun he ↦ hz (specializes_iff_mem_closure.mp he)
      have hp : P z := ⟨Nat.find h, hz'⟩
      rw [mem_preimage, show f S z = _ from dite_eq_left hp]
      rcases (Nat.find_min' hp hz').lt_or_eq with hl | he
      · exact (hs _ _ (hidx S hl)).mem_open hu hy
      exact he.symm ▸ hy
    rw [show f S y = _ from dite_eq_right h] at hy
    have ha : ¬P a := Classical.epsilon_spec (show ∃ z, ¬P z from ⟨y, h⟩)
    apply mem_of_superset univ_mem
    intro z _
    rw [mem_preimage]
    unfold f
    split
    · rename_i hz
      let k := idx S (Nat.find hz)
      have hka : x (k + 1) ⤳ a := by_contra fun h' ↦ ha ⟨k, h'⟩
      exact ((hs _ _ (Nat.lt_succ_self k)).trans hka).mem_open hu hy
    exact hy
  have hfx (S : Set ℕ) (n : ℕ) : f S (x n) = x (idx S n) := by
    have hp : P (x n) := ⟨n, hn _ _ (Nat.lt_succ_self _)⟩
    have he : Nat.find hp = n := by
      refine le_antisymm (Nat.find_min' hp (hn _ _ (Nat.lt_succ_self n))) ?_
      by_contra! hl
      apply Nat.find_spec hp
      rcases Nat.succ_le_iff.mpr hl |>.lt_or_eq with hl' | he
      · exact hs _ _ hl'
      rw [Nat.succ_eq_add_one] at he
      rw [he]
    simp [f, hp, he]
  have inj : Function.Injective x := by
    intro i j he
    rcases lt_trichotomy i j with hl | he' | hl
    · exact (hn i j hl (he ▸ specializes_rfl)).elim
    · exact he'
    exact (hn j i hl (he ▸ specializes_rfl)).elim
  apply no_injection (fun S ↦ ⟨f S, hc S⟩)
  intro S T he
  ext n
  have he' : f S (x n) = f T (x n) := DFunLike.congr_fun he (x n)
  rw [hfx, hfx] at he'
  have eq := inj he'
  unfold idx at eq
  split_ifs at eq <;> grind

/-- If T₁ fails, an infinite increasing sequence of opens would give either
a discrete sequence or a forbidden chain for the specialisation preorder. -/
theorem noetherian (ht : ¬ T1Space X) : NoetherianSpace X := by
  classical
  rw [t1Space_iff_specializes_imp_eq] at ht
  push Not at ht
  obtain ⟨a, b, hab, hne⟩ := ht
  apply wellFounded_iff_isEmpty_descending_chain.mpr
  constructor
  rintro ⟨U, hu⟩
  have hm : StrictMono U := strictMono_nat_of_lt_succ hu
  choose x hx hx' using fun n ↦
    not_subset.mp (show ¬ (U (n+1) : Set X) ⊆ U n from (hm (Nat.lt_succ_self n)).not_ge)
  have hn (i j : ℕ) (hij : i < j) : ¬ x j ⤳ x i :=
    fun he ↦ hx' j (he.mem_open (U j).isOpen (hm.monotone hij (hx i)))
  let : IsTrans X Specializes := ⟨fun _ _ _ ↦ Specializes.trans⟩
  obtain ⟨g, hs | hs⟩ := exists_increasing_or_nonincreasing_subseq Specializes x
  · exact no_chain (x ∘ g) hs (fun _ _ h ↦ hn _ _ (g.strictMono h))
  let V := fun n ↦ (U (g n + 1) : Set X) \ ⋃ j ∈ Iio n, closure {x (g j)}
  have ho (n) : IsOpen (V n) :=
    (U _).isOpen.sdiff ((finite_Iio n).isClosed_biUnion (fun _ _ ↦ isClosed_closure))
  have hv (i j) : x (g i) ∈ V j ↔ i = j := by
    constructor
    · intro h
      rcases lt_trichotomy i j with hl | he | hl
      · exact (h.2 (mem_iUnion₂.mpr ⟨i, hl, subset_closure (mem_singleton _)⟩)).elim
      · exact he
      exact (hx' _ (hm.monotone (g.strictMono hl) h.1)).elim
    rintro rfl
    refine ⟨hx _, ?_⟩
    intro h
    obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp h
    exact hs _ _ hj (specializes_iff_mem_closure.mpr he)
  let W := fun S : Set ℕ ↦ ⋃ j ∈ S, V j
  have hw (S) : IsOpen (W S) := isOpen_biUnion fun j _ ↦ ho j
  let f := fun S ↦ (W S).piecewise (fun _ ↦ a) (fun _ ↦ b)
  have hf (S) : Continuous (f S) :=
    (hw S).continuous_piecewise_of_specializes continuous_const continuous_const (fun _ ↦ hab)
  apply no_injection (fun S ↦ ⟨f S, hf S⟩)
  intro S T he
  ext n
  have he' : f S (x (g n)) = f T (x (g n)) := DFunLike.congr_fun he _
  simp [f, piecewise, W, hv] at he'
  split_ifs at he' <;> grind

/-- The T₁ branch is countable, and the other branch is compact. -/
theorem metacompact : MetacompactSpace X := by
  by_cases ht : T1Space X
  · have : Countable X := countable_of_countableEndomorphisms
    exact metacompactSpace_of_countable_of_t1Space
  have : NoetherianSpace X := noetherian ht
  have : ParacompactSpace X := paracompactSpace_of_compactSpace
  infer_instance

/-- Two indistinguishable points would allow arbitrary binary choices. -/
theorem t0_of_infinite [Infinite X] : T0Space X := by
  classical
  rw [t0Space_iff_not_inseparable]
  intro a b hne hab
  let e : ℕ ↪ X := Infinite.natEmbedding X
  let f : Set ℕ → X → X := fun S z ↦ if z ∈ e '' S then a else b
  have hf (S) : Continuous (f S) := by
    refine (continuous_congr_of_inseparable (g := fun _ ↦ b) ?_).mpr continuous_const
    intro x
    unfold f
    split
    · exact hab
    exact Inseparable.rfl
  apply no_injection (fun S ↦ ⟨f S, hf S⟩)
  intro S T he
  ext n
  have he' : f S (e n) = f T (e n) := DFunLike.congr_fun he _
  simp only [f, e.injective.mem_set_image] at he'
  split_ifs at he' <;> grind

end CountableEndomorphisms

/-- At a generic point a refinement of order one must contain the entire space. -/
theorem ultraconnected_of_generic_subpara [h : HasGenericPoint X] [s : SubparacompactSpace X] :
    UltraconnectedSpace X := by
  obtain ⟨p, hp⟩ := h.out
  constructor
  intro a b
  by_contra hne
  let U : Set (Set X) := {(closure {a})ᶜ, (closure {b})ᶜ}
  have hc : ⋃₀ U = univ := by
    simp [U, ← compl_inter, not_nonempty_iff_eq_empty.mp hne]
  obtain ⟨V, hv, hs⟩ := s.refineCover U (by
    rintro u (rfl | hu)
    · exact isClosed_closure.isOpen_compl
    · rw [mem_singleton_iff.mp hu]
      exact isClosed_closure.isOpen_compl) hc
  obtain ⟨n, hn⟩ := hs p
  have pick (x : X) : ∃ v ∈ V n, x ∈ v := mem_sUnion.mp (by rw [(hv n).cover]; trivial)
  obtain ⟨A, ha, ha'⟩ := pick a
  obtain ⟨B, hb, hb'⟩ := pick b
  have he : A = B := hn ⟨ha, (hp a).mem_open ((hv n).isOpen _ ha) ha'⟩
    ⟨hb, (hp b).mem_open ((hv n).isOpen _ hb) hb'⟩
  obtain ⟨u, hu, hsub⟩ := (hv n).refines _ ha
  rcases hu with rfl | hu
  · exact hsub ha' (subset_closure (mem_singleton _))
  rw [mem_singleton_iff.mp hu, he] at hsub
  exact hsub hb' (subset_closure (mem_singleton _))

/-- The added point is a cut point whenever its removal leaves a disconnected space. -/
theorem ClosedExtension.cut_of_disconnected (h : ¬ PreconnectedSpace X) :
    HasCutPoint (ClosedExtension X) := by
  refine { exists_point := ⟨point, ?_⟩ }
  rwa [← range_some, ← image_univ, isEmbedding_some.isInducing.isPreconnected_image,
    preconnectedSpace_iff_univ.symm]

end TopologyByExample
end

end _Consolidated_002
