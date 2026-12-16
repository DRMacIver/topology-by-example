/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Path
import Mathlib.Topology.MetricSpace.CantorScheme
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Metrizable.Real
public import TopologyByExample.Spaces.VanMill.Connected
public import TopologyByExample.Spaces.VanMill.Main
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.LeafBundle028`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.VanMill.Self
section _Consolidated_001

/-!
# Fixed points and H-space structures on a rigid puncture

If every continuous self-map is constant or the identity, a nonempty space has
the fixed-point property. On a totally path disconnected space the homotopy unit
of an H-space would be a strict unit. Left and right multiplication by points
other than that unit must be constant, with incompatible values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.VanMill

variable {X : Type} [TopologicalSpace X]
  (h : ∀ f : X → X, Continuous f → (∀ x y, f x = f y) ∨ f = id)

include h

/-- Constant maps fix their values and the identity fixes every point. -/
theorem fixedPointProperty_of_constant_or_id [Nonempty X] : FixedPointProperty X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨fun f hf ↦ ?_⟩
  rcases h f hf with hc | rfl
  · exact ⟨f x, hc (f x) x⟩
  · exact ⟨x, rfl⟩

/-- No nontrivial totally path disconnected space whose nonconstant continuous
self-maps are identities can be an H-space. -/
theorem not_admitsHSpaceStructure_of_constant_or_id [Nontrivial X]
    [TotallyPathDisconnectedSpace X] : ¬AdmitsHSpaceStructure X := by
  classical
  intro hX
  obtain ⟨H⟩ := hX.out
  obtain ⟨x, hx⟩ := exists_ne H.e
  have : Infinite X := by
    refine ⟨fun hfin ↦ ?_⟩
    let f : X → X := fun y ↦ if y = H.e then x else H.e
    obtain ⟨y, hy⟩ := (fixedPointProperty_of_constant_or_id h).out f continuous_of_discreteTopology
    by_cases he : y = H.e
    · exact hx (by simpa [f, he] using hy)
    · exact he (by simpa [f, he] using hy.symm)
  obtain ⟨y, hy⟩ := ((Set.finite_singleton H.e).insert x).exists_notMem
  have hl : H.hmul (x, H.e) = x :=
    TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨H.hmulE.toHomotopy.evalAt x⟩
  have hr : H.hmul (H.e, y) = y :=
    TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨H.eHmul.toHomotopy.evalAt y⟩
  have he : H.hmul (x, y) = x := by
    rcases h (fun z ↦ H.hmul (x, z))
        (H.hmul.continuous.comp (continuous_const.prodMk continuous_id)) with hc | hi
    · exact (hc y H.e).trans hl
    · exact (hx (hl.symm.trans (congrFun hi H.e))).elim
  rcases h (fun z ↦ H.hmul (z, y))
      (H.hmul.continuous.comp (continuous_id.prodMk continuous_const)) with hc | hi
  · exact hy (Or.inl (hr.symm.trans ((hc H.e x).trans he)))
  · exact hy (Or.inr (hr.symm.trans (congrFun hi H.e)))

end TopologyByExample.VanMill

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.VanMill.Dimension
section _Consolidated_002

/-!
# Strong infinite dimension of large subspaces of a square

A trace meeting every uncountable closed set carries the strong infinite dimension of the
factor. Lift the sides of a sequence of partitions to the square. Only countably many points
can witness failure of the required inclusions, so some horizontal section preserves them all.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology

namespace TopologyByExample.VanMill

variable {X Y : Type} [TopologicalSpace X] [PolishSpace X] [Nontrivial X] [ConnectedSpace X]
  [TopologicalSpace Y] {f : Y → X × X}

omit [TopologicalSpace Y] [PolishSpace X] [Nontrivial X] [ConnectedSpace X] in
private theorem countable_error (hit : Hits (range f)) {C U : Set (X × X)}
    (hc : IsClosed C) (hu : IsOpen U) (h : f ⁻¹' C ⊆ f ⁻¹' U) : (C \ U).Countable := by
  by_contra he
  obtain ⟨_, ⟨hx, hn⟩, y, rfl⟩ := hit _ (hc.sdiff hu) he
  exact hn (h hx)

private theorem lift_partition (hi : IsInducing f) (hit : Hits (range f))
    {A B : Set X} (ha : IsClosed A) (hb : IsClosed B) {L : Set Y}
    (hp : IsPartitionBetween L ((Prod.fst ∘ f) ⁻¹' A) ((Prod.fst ∘ f) ⁻¹' B)) :
    ∃ U V : Set (X × X), IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      (Prod.fst ⁻¹' A \ U).Countable ∧ (Prod.fst ⁻¹' B \ V).Countable ∧ f ⁻¹' (U ∪ V) = Lᶜ := by
  obtain ⟨-, R, S, hr, hs, hd, har, hbs, he⟩ := hp
  obtain ⟨U, hu, rfl⟩ := hi.isOpen_iff.mp hr
  obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp hs
  refine ⟨U, V, hu, hv, ?_, countable_error hit (ha.preimage continuous_fst) hu har,
    countable_error hit (hb.preimage continuous_fst) hv hbs, he⟩
  refine disjoint_left.mpr fun x hx hx' ↦ ?_
  obtain ⟨_, ⟨hy, hy'⟩, y, rfl⟩ := hit.dense.inter_open_nonempty _
    (hu.inter hv) ⟨x, hx, hx'⟩
  exact disjoint_left.mp hd (show y ∈ f ⁻¹' U from hy) hy'

/-- If the factor is strongly infinite-dimensional, so is any subspace of its square
meeting all uncountable closed sets. -/
public theorem not_weaklyInfiniteDimensional_of_hits (hi : IsInducing f)
    (hit : Hits (range f)) (hd : ¬WeaklyInfiniteDimensionalSpace X) :
    ¬WeaklyInfiniteDimensionalSpace Y := by
  intro hY
  apply hd
  refine ⟨fun A B hAB ↦ ?_⟩
  have hc := continuous_fst.comp hi.continuous
  have hpre (n : ℕ) : IsClosed ((Prod.fst ∘ f) ⁻¹' A n) ∧
      IsClosed ((Prod.fst ∘ f) ⁻¹' B n) ∧
      Disjoint ((Prod.fst ∘ f) ⁻¹' A n) ((Prod.fst ∘ f) ⁻¹' B n) :=
    ⟨(hAB n).1.preimage hc, (hAB n).2.1.preimage hc, (hAB n).2.2.preimage _⟩
  obtain ⟨L, hpart, hempty⟩ := WeaklyInfiniteDimensionalSpace.out _ _ hpre
  choose U V hu hv hdisj hA hB heq using fun n ↦
    lift_partition hi hit (hAB n).1 (hAB n).2.1 (hpart n)
  let W := ⋃ n, U n ∪ V n
  have hcover : (univ \ W).Countable := by
    apply countable_error hit isClosed_univ (isOpen_iUnion fun n ↦ (hu n).union (hv n))
    rw [preimage_iUnion, preimage_univ]
    simp_rw [heq]
    rw [← compl_iInter, hempty, compl_empty]
  let bad := (univ \ W) ∪ (⋃ n, (Prod.fst ⁻¹' A n \ U n) ∪ (Prod.fst ⁻¹' B n \ V n))
  have hbad : bad.Countable := hcover.union (countable_iUnion fun n ↦ (hA n).union (hB n))
  obtain ⟨y, hy⟩ : ∃ y : X, y ∉ Prod.snd '' bad := by
    by_contra! h
    have hu : (univ : Set X).Countable := (hbad.image Prod.snd).mono fun y _ ↦ h y
    exact Cardinal.aleph0_lt_continuum.not_ge
      ((large_open isOpen_univ univ_nonempty).trans hu.le_aleph0)
  let g : X → X × X := fun x ↦ (x, y)
  have hg : Continuous g := continuous_id.prodMk continuous_const
  have good (x : X) : g x ∉ bad := fun hx ↦ hy ⟨g x, hx, rfl⟩
  refine ⟨fun n ↦ (g ⁻¹' (U n ∪ V n))ᶜ, fun n ↦ ?_, ?_⟩
  · refine ⟨((hu n).union (hv n) |>.preimage hg).isClosed_compl, g ⁻¹' U n, g ⁻¹' V n,
      (hu n).preimage hg, (hv n).preimage hg, (hdisj n).preimage g, ?_, ?_, ?_⟩
    · intro x hx
      by_contra hn
      exact good x (.inr (mem_iUnion.mpr ⟨n, Or.inl ⟨hx, hn⟩⟩))
    · intro x hx
      by_contra hn
      exact good x (.inr (mem_iUnion.mpr ⟨n, Or.inr ⟨hx, hn⟩⟩))
    · rw [compl_compl, preimage_union]
  · refine eq_empty_of_forall_notMem fun x hx ↦ good x (.inl ⟨mem_univ _, ?_⟩)
    intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact mem_iInter.mp hx n hn

end TopologyByExample.VanMill

end _Consolidated_002

-- Source: TopologyByExample.Spaces.VanMill.Powers
section _Consolidated_003

/-!
# Dimension of the group and its puncture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- The countable power contains a closed copy of the Hilbert cube. -/
theorem factor_power : ¬WeaklyInfiniteDimensionalSpace (ℕ → Factor) := by
  apply PolishSpaces.piNat_not_weaklyInfiniteDimensional_of_not_totallyPathDisconnected
  intro h
  obtain ⟨x, y, hn⟩ := exists_pair_ne Factor
  exact hn (h.eq_of_joined x y (PathConnectedSpace.joined x y))

/-- The subgroup is strongly infinite-dimensional. -/
theorem not_weaklyInfiniteDimensional : ¬WeaklyInfiniteDimensionalSpace Carrier := by
  apply not_weaklyInfiniteDimensional_of_hits
    (f := (Subtype.val : Carrier → Plane)) IsInducing.subtypeVal _ factor_power
  rw [Subtype.range_val]
  exact hits

/-- The puncture remains strongly infinite-dimensional. -/
theorem Punctured.not_weaklyInfiniteDimensional :
    ¬WeaklyInfiniteDimensionalSpace Punctured := by
  apply not_weaklyInfiniteDimensional_of_hits
    (f := Subtype.val ∘ (Subtype.val : Punctured → Carrier))
    (IsInducing.subtypeVal.comp IsInducing.subtypeVal) _ factor_power
  rw [range_comp, Subtype.range_val]
  exact hits_compl (mk_le_aleph0.trans_lt aleph0_lt_continuum)

end TopologyByExample.VanMill

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.VanMill.Matching
section _Consolidated_004

/-!
# Simultaneous injectivity on a Cantor family

For three continuous maps on a Polish space, there is a dichotomy. Either countably many
fibres of the maps cover the given set, or its closure contains a copy of Cantor space
on which all three maps are injective. After discarding all open patches admitting such
a countable cover, we split each remaining patch at a pair separated by all three maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace Filter Function Metric CantorScheme PiNat
open scoped ENNReal

namespace TopologyByExample.VanMill

private theorem separated_core {X Y : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (p q r : X → Y) (B : Set X)
    (h : ¬ ∃ S : Set Y, S.Countable ∧ ∀ x ∈ B, p x ∈ S ∨ q x ∈ S ∨ r x ∈ S) :
    ∃ C ⊆ B, C.Nonempty ∧ ∀ U : Set X, IsOpen U → (U ∩ C).Nonempty →
      ∃ x ∈ U ∩ C, ∃ y ∈ U ∩ C, p x ≠ p y ∧ q x ≠ q y ∧ r x ≠ r y := by
  let I := {w : Set X × Set Y // IsOpen w.1 ∧ w.2.Countable ∧
    ∀ x ∈ B, x ∈ w.1 → p x ∈ w.2 ∨ q x ∈ w.2 ∨ r x ∈ w.2}
  let F : I → Set X := fun w ↦ w.val.1
  obtain ⟨J, hj, he⟩ := isOpen_iUnion_countable F (fun i ↦ i.property.1)
  let S := ⋃ i ∈ J, i.val.2
  have hs : S.Countable := hj.biUnion fun i _ ↦ i.property.2.1
  let C := B \ ⋃ i, F i
  have cov {x : X} (hx : x ∈ B) (hn : x ∉ C) : p x ∈ S ∨ q x ∈ S ∨ r x ∈ S := by
    have hm : x ∈ ⋃ i, F i := by_contra fun h' ↦ hn ⟨hx, h'⟩
    rw [← he] at hm
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
    have hsub : i.val.2 ⊆ S := fun _ hz ↦ mem_iUnion₂.mpr ⟨i, hi, hz⟩
    exact (i.property.2.2 x hx hxi).imp (fun h ↦ hsub h) (Or.imp (fun h ↦ hsub h) (fun h ↦ hsub h))
  refine ⟨C, sdiff_subset, ?_, ?_⟩
  · by_contra hem
    exact h ⟨S, hs, fun x hx ↦ cov hx fun hx' ↦ hem ⟨x, hx'⟩⟩
  rintro U ho ⟨x, hxu, hxc⟩
  refine ⟨x, ⟨hxu, hxc⟩, ?_⟩
  by_contra hn
  let T := insert (p x) (insert (q x) (insert (r x) S))
  have ht : T.Countable := ((hs.insert _).insert _).insert _
  have hh : ∀ y ∈ B, y ∈ U → p y ∈ T ∨ q y ∈ T ∨ r y ∈ T := by
    intro y hy hyu
    by_cases hyc : y ∈ C
    · by_contra! hy'
      exact hn ⟨y, ⟨hyu, hyc⟩, fun e ↦ hy'.1 (e ▸ Or.inl rfl),
        fun e ↦ hy'.2.1 (e ▸ Or.inr (Or.inl rfl)),
        fun e ↦ hy'.2.2 (e ▸ Or.inr (Or.inr (Or.inl rfl)))⟩
    have hsub : S ⊆ T := fun _ hz ↦ Or.inr (Or.inr (Or.inr hz))
    exact (cov hy hyc).imp (fun h ↦ hsub h) (Or.imp (fun h ↦ hsub h) (fun h ↦ hsub h))
  exact hxc.2 (mem_iUnion.mpr ⟨⟨(U, T), ho, ht, hh⟩, hxu⟩)

section Scheme

variable {X : Type} [MetricSpace X] {C : Set X}

private abbrev Patch (C : Set X) := {U : Set X // IsOpen U ∧ (U ∩ C).Nonempty}

private theorem small_patch (U : Patch C) {x : X} (hx : x ∈ U.val ∩ C)
    {V : Set X} (hv : V ∈ 𝓝 x) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ W : Patch C, closure W.val ⊆ U.val ∧ ediam W.val ≤ ε ∧ W.val ⊆ V := by
  obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset (U.property.1.mem_nhds hx.1)
  have hr : 0 < ε / 2 := ENNReal.div_pos_iff.mpr ⟨hε.ne', by simp⟩
  let W := interior K ∩ interior V ∩ eball x (ε / 2)
  have hw : IsOpen W := (isOpen_interior.inter isOpen_interior).inter isOpen_eball
  have hxw : x ∈ W := ⟨⟨mem_interior_iff_mem_nhds.mpr hk, mem_interior_iff_mem_nhds.mpr hv⟩,
    mem_eball_self hr⟩
  refine ⟨⟨W, hw, x, hxw, hx.2⟩, (closure_minimal ?_ hkc).trans hku,
    (ediam_mono (show W ⊆ eball x (ε / 2) from inter_subset_right)).trans ?_, ?_⟩
  · exact fun _ hz ↦ interior_subset hz.1.1
  · exact ediam_eball_le.trans_eq (by rw [mul_comm, ENNReal.div_mul_cancel] <;> simp)
  · exact fun _ hz ↦ interior_subset hz.1.2

private theorem branch_family [CompleteSpace X] (hc : C.Nonempty)
    (R : Set (X × X)) (ho : IsOpen R) (hs : ∀ x y, (x, y) ∈ R → (y, x) ∈ R)
    (h : ∀ U : Set X, IsOpen U → (U ∩ C).Nonempty →
      ∃ x ∈ U ∩ C, ∃ y ∈ U ∩ C, (x, y) ∈ R) :
    ∃ g : (ℕ → Bool) → X, Continuous g ∧ range g ⊆ closure C ∧
      ∀ a b, a ≠ b → (g a, g b) ∈ R := by
  obtain ⟨ε, -, he, ht⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one' ℝ≥0∞)
  have split (U : Patch C) (n : ℕ) : ∃ f : Bool → Patch C,
      (∀ b, closure (f b).val ⊆ U.val ∧ ediam (f b).val ≤ ε n) ∧
      ∀ i j, i ≠ j → (f i).val ×ˢ (f j).val ⊆ R := by
    obtain ⟨x, hx, y, hy, hxy⟩ := h U.val U.property.1 U.property.2
    obtain ⟨V, hv, W, hw, hvw⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hxy)
    obtain ⟨L, hl, hld, hlv⟩ := small_patch U hx hv (he n).1
    obtain ⟨M, hm, hmd, hmw⟩ := small_patch U hy hw (he n).1
    refine ⟨fun b ↦ if b then M else L, ?_, ?_⟩
    · rintro (_ | _)
      · exact ⟨hl, hld⟩
      · exact ⟨hm, hmd⟩
    · rintro (_ | _) (_ | _) hij ⟨a, b⟩ hab
      · exact (hij rfl).elim
      · exact hvw ⟨hlv hab.1, hmw hab.2⟩
      · exact hs b a (hvw ⟨hlv hab.2, hmw hab.1⟩)
      · exact (hij rfl).elim
  choose child hn hr using split
  let T : List Bool → Patch C :=
    List.rec ⟨univ, isOpen_univ, by simpa using hc⟩ (fun b l u ↦ child u l.length b)
  let D : List Bool → Set X := fun l ↦ (T l).val ∩ closure C
  have ha : ClosureAntitone D := by
    intro l b
    exact subset_inter ((closure_mono inter_subset_left).trans (hn (T l) l.length b).1)
      (closure_minimal inter_subset_right isClosed_closure)
  have hd : VanishingDiam D := by
    intro a
    rw [← tendsto_add_atTop_iff_nat 1]
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds ht
    · exact Eventually.of_forall fun _ ↦ bot_le
    · refine Eventually.of_forall fun n ↦ ?_
      have hb := (hn (T (res a n)) (res a n).length (a n)).2
      exact (ediam_mono inter_subset_left).trans (hb.trans_eq (congrArg ε (res_length a n)))
  have htotal : (inducedMap D).1 = univ := by
    apply ha.map_of_vanishingDiam hd
    intro l
    obtain ⟨x, hx, hx'⟩ := (T l).property.2
    exact ⟨x, hx, subset_closure hx'⟩
  let branch (a : ℕ → Bool) : (inducedMap D).1 := ⟨a, htotal.symm ▸ mem_univ a⟩
  let g := (inducedMap D).2 ∘ branch
  have hg (a : ℕ → Bool) (n : ℕ) : g a ∈ D (res a n) := map_mem (branch a) n
  refine ⟨g, hd.map_continuous.comp (continuous_id.subtype_mk _), ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact (hg a 0).2
  intro a b hab
  let n := firstDiff a b
  have hb := (hg b (n + 1)).1
  have heq : res a n = res b n := res_eq_res.mpr fun _ hm ↦ apply_eq_of_lt_firstDiff hm
  rw [res_succ, ← heq] at hb
  exact hr (T (res a n)) (res a n).length (a n) (b n) (apply_firstDiff_ne hab)
    ⟨(hg a (n + 1)).1, hb⟩

end Scheme

/-- If countably many fibres of three continuous maps do not cover a set, its
closure contains a Cantor family on which all three maps are injective. -/
public theorem matching {X Y : Type} [TopologicalSpace X] [PolishSpace X]
    [TopologicalSpace Y] [T2Space Y] (p q r : X → Y)
    (hp : Continuous p) (hq : Continuous q) (hr : Continuous r) (B : Set X)
    (h : ¬ ∃ S : Set Y, S.Countable ∧ ∀ x ∈ B, p x ∈ S ∨ q x ∈ S ∨ r x ∈ S) :
    ∃ g : (ℕ → Bool) → X, Continuous g ∧ range g ⊆ closure B ∧
      Injective (p ∘ g) ∧ Injective (q ∘ g) ∧ Injective (r ∘ g) := by
  let := upgradeIsCompletelyMetrizable X
  obtain ⟨C, hcb, hc, hs⟩ := separated_core p q r B h
  let R := {z : X × X | p z.1 ≠ p z.2 ∧ q z.1 ≠ q z.2 ∧ r z.1 ≠ r z.2}
  have ho : IsOpen R := (isOpen_ne_fun (hp.comp continuous_fst) (hp.comp continuous_snd)).inter
    ((isOpen_ne_fun (hq.comp continuous_fst) (hq.comp continuous_snd)).inter
    (isOpen_ne_fun (hr.comp continuous_fst) (hr.comp continuous_snd)))
  obtain ⟨g, hg, hgc, hj⟩ := branch_family hc R ho
    (fun _ _ h ↦ ⟨h.1.symm, h.2.1.symm, h.2.2.symm⟩) hs
  exact ⟨g, hg, hgc.trans (closure_mono hcb),
    fun _ _ he ↦ by_contra fun hn ↦ (hj _ _ hn).1 he,
    fun _ _ he ↦ by_contra fun hn ↦ (hj _ _ hn).2.1 he,
    fun _ _ he ↦ by_contra fun hn ↦ (hj _ _ hn).2.2 he⟩

end TopologyByExample.VanMill

end _Consolidated_004

-- Source: TopologyByExample.Spaces.VanMill.Maps
section _Consolidated_005

/-!
# A countable set of values and displacements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- Extract a countable cover of the graph by constant and translation graphs. -/
theorem countable_cover (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) :
    ∃ S : Set Carrier, S.Countable ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S := by
  let e : ↥Aᶜ → Plane := fun x ↦ x.val.val
  let u : ↥Aᶜ → Plane := fun x ↦ (f x.val).val
  let B := range (fun x ↦ (e x, u x))
  by_cases h : ∃ S : Set Plane, S.Countable ∧ ∀ x ∈ B, x.1 ∈ S ∨ x.2 ∈ S ∨ x.2 + x.1 ∈ S
  · obtain ⟨S, hs, hc⟩ := h
    let T : Set Carrier := Subtype.val ⁻¹' S
    have ht : T.Countable := hs.preimage Subtype.val_injective
    refine ⟨T ∪ f '' T, ht.union (ht.image _), fun x hx ↦ ?_⟩
    rcases hc _ (mem_range_self (f := fun x ↦ (e x, u x)) ⟨x, hx⟩) with h₁ | h₂ | h₃
    · exact Or.inl (Or.inr ⟨x, h₁, rfl⟩)
    · exact Or.inl (Or.inl h₂)
    · exact Or.inr (Or.inl h₃)
  obtain ⟨g, hg, hb, hp, hq, hr⟩ :=
    matching Prod.fst Prod.snd (fun x ↦ x.2 + x.1) continuous_fst continuous_snd
      (continuous_snd.add continuous_fst) B h
  let p := fun t ↦ (g t).1
  let q := fun t ↦ (g t).2
  let r := fun t ↦ q t + p t
  have hi : IsInducing e :=
    IsEmbedding.subtypeVal.isInducing.comp IsEmbedding.subtypeVal.isInducing
  have hu : Continuous u := continuous_subtypeVal.comp hf.domRestrict
  obtain ⟨F, hF, hgraph⟩ := (hi.prodMap (IsInducing.id (X := Plane))).isClosed_iff.mp
    hu.isClosed_graph
  have hs : B ⊆ F := by
    rintro _ ⟨x, rfl⟩
    change (x, u x) ∈ Prod.map e id ⁻¹' F
    rw [hgraph, Function.mem_graph]
  have agrees (t) (x : Carrier) (hx : x ∈ Aᶜ) (he : p t = x.val) :
      (f x).val = q t := by
    have hh : (p t, q t) ∈ F := closure_minimal hs hF (hb (mem_range_self t))
    rw [he] at hh
    change ((⟨x, hx⟩ : ↥Aᶜ), q t) ∈ Prod.map e id ⁻¹' F at hh
    rw [hgraph, Function.mem_graph] at hh
    exact hh
  obtain ⟨S, hS, hsmall⟩ := construction.2.2 A ha f hf
  let T : Set Plane := Subtype.val '' S
  let D := q ⁻¹' T ∪ r ⁻¹' T
  have ht : #T < 𝔠 := mk_image_le.trans_lt hS
  have hd : #D < 𝔠 := (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_le_continuum ((mk_preimage_of_injective q T hq).trans_lt ht)
      ((mk_preimage_of_injective r T hr).trans_lt ht))
  have sub : range p ∩ (subgroup : Set Plane) ⊆ Subtype.val '' A ∪ p '' D := by
    rintro _ ⟨⟨t, rfl⟩, hx⟩
    let x : Carrier := ⟨p t, hx⟩
    by_cases he : x ∈ A
    · exact Or.inl ⟨x, he, rfl⟩
    refine Or.inr ⟨t, ?_, rfl⟩
    have eq := agrees t x he rfl
    rcases hsmall x he with h₁ | h₂
    · exact Or.inl ⟨f x, h₁, eq⟩
    · exact Or.inr ⟨f x + x, h₂, congrArg (· + p t) eq⟩
  have hn : ¬(range p).Countable := by
    intro hc
    have he := le_aleph0_iff_set_countable.mpr hc
    have hp' : Function.Injective p := hp
    rw [mk_range_eq p hp', show #(ℕ → Bool) = 𝔠 by simp] at he
    exact aleph0_lt_continuum.not_ge he
  have hh := construction.2.1 _ (isCompact_range hg.fst).isClosed hn
  exact False.elim ((hh.ge.trans (mk_le_mk_of_subset sub)).not_gt
    ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      ((le_aleph0_iff_set_countable.mpr (ha.image Subtype.val)).trans_lt aleph0_lt_continuum)
      (mk_image_le.trans_lt hd))))

/-- The constant-or-translation alternative follows without CH for this subgroup. -/
theorem classified (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) :
    (∃ a, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a, ∀ x ∈ Aᶜ, f x = x + a := by
  obtain ⟨S, hs, hc⟩ := countable_cover A ha f hf
  exact constant_or_translation subgroup (fun _ ↦ meets_gdelta_of_meets_closed hits)
    dense_grid boolean A ha f hf S hs hc

/-- Only constants and the identity act continuously on the puncture. -/
theorem Punctured.classified (f : Punctured → Punctured) (hf : Continuous f) :
    (∀ x y, f x = f y) ∨ f = id :=
  VanMillProfile.punctured_constant_or_id TopologyByExample.VanMill.classified 0 f hf

/-- The rigid puncture has the fixed-point property for continuous maps. -/
theorem Punctured.fixedPointProperty : FixedPointProperty Punctured :=
  fixedPointProperty_of_constant_or_id Punctured.classified

/-- Removing the identity destroys even the possibility of an H-space structure. -/
theorem Punctured.not_hSpace : ¬AdmitsHSpaceStructure Punctured := by
  have : TotallyPathDisconnectedSpace Punctured :=
    PolishSpaces.punctiform_totallyPathDisconnected
  exact not_admitsHSpaceStructure_of_constant_or_id Punctured.classified

end TopologyByExample.VanMill

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.VanMill.All
section _Consolidated_006

/-!
# The complete profiles of van Mill's group and its puncture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.VanMill

/-- Finitely many orbits and a torsion homeomorphism group do not imply
countability of that group, even for a connected metrizable space. -/
public theorem counterexample :
    T1Space Carrier ∧ FinitelyManyOrbitsSpace Carrier ∧ TorsionHomeomorphismGroup Carrier ∧
      ¬CountableHomeomorphismGroup Carrier := by
  have : HomogeneousSpace Carrier := HomeoGroups.uniquelyHomogeneous_homogeneous
  exact ⟨inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits, inferInstance,
    uncountable_group⟩

end TopologyByExample.VanMill

end _Consolidated_006
