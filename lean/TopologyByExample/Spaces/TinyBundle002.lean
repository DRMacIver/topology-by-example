/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Spaces.TinyBundle001
public import TopologyByExample.Theorems.SparseTwin022
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# `TopologyByExample.Spaces.TinyBundle002`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.KannanSpace
section _Consolidated_001

/-!
# The Kannan–Rajagopalan–Hart topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

/-- One tree per integer, together with the two ends. -/
inductive Space
  | bot
  | top
  | pt (i : ℤ) (x : Node)

open Space

/-- Increasing or decreasing the layer number. -/
def adj (i : ℤ) (s : Bool) := if s then i - 1 else i + 1

/-- Nodes get distinct labels to select incomparable ultrafilters. -/
def label := reindex (ℤ × Node) ℕ

/-- Ultrafilter at an individual tree node. -/
def u (i : ℤ) (x : Node) : Ultrafilter D :=
  exists_incomparable.choose (label (i, x))

theorem u_le (i : ℤ) (x : Node) : (u i x : Filter D) ≤ rows :=
  exists_incomparable.choose_spec.1 _

theorem u_ne {i j : ℤ} {x y : Node} (h : pt i x ≠ pt j y) (g : D → D) :
    (u i x).map g ≠ u j y :=
  exists_incomparable.choose_spec.2 _ _ (fun he ↦ h
    (congrArg (fun p : ℤ × Node ↦ pt p.1 p.2) (label.injective he))) g

/-- The row coordinate tends to infinity while the tag is almost always zero. -/
theorem large (i : ℤ) (x : Node) {P : D → Prop}
    (h : ∀ᶠ n : ℕ in atTop, ∀ a : Aux, P (n, 0, a)) : ∀ᶠ d in (u i x : Filter D), P d := by
  apply u_le
  exact mem_bind.mpr ⟨_, h, fun n hn ↦ mem_map.mpr (univ_mem' fun a ↦ hn a)⟩

theorem late (i : ℤ) (x : Node) (n : ℕ) :
    ∀ᶠ d in (u i x : Filter D), n < d.1 :=
  large i x ((eventually_gt_atTop n).mono fun _ h _ ↦ h)

/-- The entire subtree above a letter in the assigned row. -/
def arm (p : Node × ℕ) (b : Branch) (y : Node) : Prop := (p.2, b) :: p.1 <:+ y

/-- Openness combines the tree conditions, the adjacent layers and the two tails. -/
structure Admissible (U : Set Space) : Prop where
  /-- The immediate children belong on an ultrafilter-large set. -/
  tree : ∀ i x, pt i x ∈ U → ∀ᶠ d in (u i x : Filter D), pt i (d :: x) ∈ U
  /-- At non-root even nodes take cofinitely many branches in each assigned row. -/
  bridge : ∀ i : ℤ, i % 2 = 0 → ∀ x, x ≠ [] → pt i x ∈ U → ∀ s,
    ∀ᶠ b in cofinite, ∀ y, arm (port s x) b y → pt (adj i s) y ∈ U
  /-- A lower tail at the negative end. -/
  lower : bot ∈ U → ∀ᶠ i in atBot, ∀ x, pt i x ∈ U
  /-- An upper tail at the positive end. -/
  upper : top ∈ U → ∀ᶠ i in atTop, ∀ x, pt i x ∈ U

instance : TopologicalSpace Space where
  IsOpen := Admissible
  isOpen_univ := ⟨fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
    fun _ _ _ _ _ _ ↦ Eventually.of_forall fun _ _ _ ↦ trivial,
    fun _ ↦ Eventually.of_forall fun _ _ ↦ trivial,
    fun _ ↦ Eventually.of_forall fun _ _ ↦ trivial⟩
  isOpen_inter := by
    intro U V hu hv
    constructor
    · exact fun i x h ↦ (hu.tree i x h.1).and (hv.tree i x h.2)
    · intro i he x hx h s
      filter_upwards [hu.bridge i he x hx h.1 s, hv.bridge i he x hx h.2 s] with b hb hc
      exact fun y hy ↦ ⟨hb y hy, hc y hy⟩
    · intro h
      filter_upwards [hu.lower h.1, hv.lower h.2] with i a b
      exact fun x ↦ ⟨a x, b x⟩
    · intro h
      filter_upwards [hu.upper h.1, hv.upper h.2] with i a b
      exact fun x ↦ ⟨a x, b x⟩
  isOpen_sUnion := by
    intro S hS
    constructor
    · rintro i x ⟨U, hu, hx⟩
      exact ((hS _ hu).tree i x hx).mono fun _ h ↦ mem_sUnion_of_mem h hu
    · rintro i he x hx ⟨U, hu, h⟩ s
      exact ((hS _ hu).bridge i he x hx h s).mono fun _ hb y hy ↦
        mem_sUnion_of_mem (hb y hy) hu
    · rintro ⟨U, hu, h⟩
      exact ((hS _ hu).lower h).mono fun i hi x ↦ mem_sUnion_of_mem (hi x) hu
    · rintro ⟨U, hu, h⟩
      exact ((hS _ hu).upper h).mono fun i hi x ↦ mem_sUnion_of_mem (hi x) hu

theorem open_iff {U : Set Space} : IsOpen U ↔ Admissible U := Iff.rfl

instance : Infinite Space := Infinite.of_injective (fun i : ℤ ↦ pt i [])
  (fun _ _ h ↦ (pt.inj h).1)

instance : Countable Space := by
  let f : Space → Bool ⊕ (ℤ × Node)
    | bot => .inl false
    | top => .inl true
    | pt i x => .inr (i, x)
  exact Function.Injective.countable (f := f) (by
    intro x y; cases x <;> cases y <;> simp [f])

/-- A layer of the space. -/
def layer (i : ℤ) : Set Space := range (pt i)

@[simp] theorem in_layer {i j : ℤ} {x : Node} : pt i x ∈ layer j ↔ j = i := by
  simp [layer]

/-- Unions of whole layers following the adjacency condition. -/
def block (P : ℤ → Prop) (l r : Prop) : Set Space := {x | match x with
  | bot => l
  | top => r
  | pt i _ => P i}

theorem block_open {P : ℤ → Prop} {l r : Prop}
    (ha : ∀ i, i % 2 = 0 → P i → ∀ s, P (adj i s))
    (hl : l → ∀ᶠ i in atBot, P i) (hr : r → ∀ᶠ i in atTop, P i) :
    IsOpen (block P l r) := by
  exact open_iff.mpr ⟨fun _ _ h ↦ Eventually.of_forall fun _ ↦ h,
    fun i hi _ _ h s ↦ Eventually.of_forall fun _ _ _ ↦ ha i hi h s,
    fun h ↦ (hl h).mono fun _ a _ ↦ a, fun h ↦ (hr h).mono fun _ a _ ↦ a⟩

/-- An odd layer is open. -/
theorem odd_open {i : ℤ} (hi : i % 2 = 1) : IsOpen (layer i) := by
  have he : layer i = block (· = i) False False := by
    ext x
    cases x <;> simp [layer, block, eq_comm]
  rw [he]
  exact block_open (fun j hj h ↦ by omega) False.elim False.elim

/-- Open tail starting at an odd layer. -/
theorem upper_open {i : ℤ} (hi : i % 2 = 1) :
    IsOpen (block (i ≤ ·) False True) :=
  block_open (fun j hj h s ↦ by unfold adj; split <;> omega)
    False.elim fun _ ↦ eventually_ge_atTop _

/-- Open tail ending at an odd layer. -/
theorem lower_open {i : ℤ} (hi : i % 2 = 1) :
    IsOpen (block (· ≤ i) True False) :=
  block_open (fun j hj h s ↦ by unfold adj; split <;> omega)
    (fun _ ↦ eventually_le_atBot _) False.elim

/-- An even layer together with its two neighbours. -/
theorem band_open {i : ℤ} (hi : i % 2 = 0) :
    IsOpen (block (fun j ↦ i - 1 ≤ j ∧ j ≤ i + 1) False False) :=
  block_open (fun j hj h s ↦ by unfold adj; split <;> omega) False.elim False.elim

end TopologyByExample.Kannan
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.VanMill.Connected
section _Consolidated_002

/-!
# `TopologyByExample.Spaces.VanMill.Connected`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.VanMill.Baire
section _Consolidated_001

/-!
# The Baire property of van Mill's subgroup

A set meeting every uncountable closed set in a perfect Polish space meets every
uncountable Gδ set, since such a set contains a compact copy of Cantor space. In
particular it intersects every dense Gδ set densely, which makes it a Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Filter Set Topology Cardinal

namespace TopologyByExample.VanMill

variable {X : Type} [TopologicalSpace X] [PolishSpace X] {S : Set X}
  (h : ∀ K : Set X, IsClosed K → ¬ K.Countable → (K ∩ S).Nonempty)

private theorem residual_compl_countable [PerfectSpace X] {A : Set X} (hA : A.Countable) :
    Aᶜ ∈ residual X := by
  have : Countable A := hA.to_subtype
  have hr : (⋂ x : A, {x.val}ᶜ) ∈ residual X :=
    countable_iInter_mem.mpr fun x ↦
      residual_of_dense_open isOpen_compl_singleton (dense_compl_singleton x.val)
  exact mem_of_superset hr fun x hx hxA ↦ mem_iInter.mp hx ⟨x, hxA⟩ rfl

/-- Removing countably many points from a square leaves a dense path-connected grid.
Use every row and column that misses the deleted points. -/
public theorem dense_grid [Nontrivial X] [PathConnectedSpace X]
    (K : Set (X × X)) (hK : K.Countable) :
    ∃ D : Set (X × X), Dense D ∧ IsPathConnected D ∧ Disjoint D K := by
  let A := (Prod.fst '' K)ᶜ
  let B := (Prod.snd '' K)ᶜ
  have ha : Dense A := dense_of_mem_residual (residual_compl_countable (hK.image Prod.fst))
  have hb : Dense B := dense_of_mem_residual (residual_compl_countable (hK.image Prod.snd))
  obtain ⟨a, ha'⟩ := ha.nonempty
  obtain ⟨b, hb'⟩ := hb.nonempty
  refine ⟨A ×ˢ Set.univ ∪ Set.univ ×ˢ B,
    (ha.prod dense_univ).mono subset_union_left, ?_, ?_⟩
  · refine ⟨(a, b), Or.inl ⟨ha', trivial⟩, ?_⟩
    rintro ⟨x, y⟩ hxy
    have hx := joinedIn_univ.mpr (PathConnectedSpace.joined a x)
    have hy := joinedIn_univ.mpr (PathConnectedSpace.joined b y)
    rcases hxy with h | h
    · exact ((hx.prod (JoinedIn.refl hb')).mono subset_union_right).trans
        (((JoinedIn.refl h.1).prod hy).mono subset_union_left)
    · exact (((JoinedIn.refl ha').prod hy).mono subset_union_left).trans
        ((hx.prod (JoinedIn.refl h.2)).mono subset_union_right)
  · apply disjoint_left.mpr
    rintro p (hp | hp) h
    · exact hp.1 ⟨p, h, rfl⟩
    · exact hp.2 ⟨p, h, rfl⟩

include h

/-- Meeting all uncountable closed sets suffices to meet all uncountable Gδ sets. -/
public theorem meets_gdelta_of_meets_closed {A : Set X} (hA : IsGδ A) (hc : ¬ A.Countable) :
    (A ∩ S).Nonempty := by
  have := hA.polishSpace
  have hu : ¬ (univ : Set A).Countable :=
    fun h' ↦ hc (countable_coe_iff.mp (countable_univ_iff.mp h'))
  obtain ⟨f, _, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu
  have hi' := Subtype.val_injective.comp hi
  have hr : ¬ (range (Subtype.val ∘ f)).Countable := by
    intro hcount
    have hcard : #(ℕ → Bool) = 𝔠 := by simp [Cardinal.mk_pi, Cardinal.two_power_aleph0]
    have : Countable (ℕ → Bool) := by
      apply countable_univ_iff.mp
      apply (hcount.preimage hi').mono
      intro x _
      exact ⟨x, rfl⟩
    have hle := Cardinal.mk_le_aleph0 (α := ℕ → Bool)
    rw [hcard] at hle
    exact aleph0_lt_continuum.not_ge hle
  obtain ⟨_, ⟨t, rfl⟩, ht⟩ := h _ (isCompact_range (continuous_subtypeVal.comp hf)).isClosed hr
  exact ⟨_, (f t).property, ht⟩

variable [PerfectSpace X]

/-- Every dense Gδ set intersects the subgroup densely in the ambient space. -/
public theorem dense_inter_of_meets_closed {D : Set X} (hD : IsGδ D) (hd : Dense D) :
    Dense (D ∩ S) := by
  apply dense_iff_inter_open.mpr
  intro U ho hu
  rw [← inter_assoc]
  apply meets_gdelta_of_meets_closed h (ho.isGδ.inter hD)
  intro hc
  have hr := residual_compl_countable hc
  obtain ⟨x, hx, hxD, hx'⟩ := (dense_of_mem_residual
    (inter_mem (residual_of_dense_Gδ hD hd) hr)).inter_open_nonempty U ho hu
  exact hx' ⟨hx, hxD⟩

/-- A subset of a perfect Polish space meeting every uncountable closed set is Baire. -/
public theorem baireSpace_of_meets_closed : BaireSpace S := by
  have hd : Dense S := by
    simpa using dense_inter_of_meets_closed h isOpen_univ.isGδ dense_univ
  constructor
  intro f ho hf
  choose g hgo hgd hg using fun n ↦ exists_open_dense_of_open_dense_subtype hd (ho n) (hf n)
  have hi := dense_inter_of_meets_closed h (IsGδ.iInter_of_isOpen hgo)
    (dense_iInter_of_isOpen hgo hgd)
  apply Subtype.dense_iff.mpr
  have he : Subtype.val '' (⋂ n, f n) = (⋂ n, g n) ∩ S := by
    simp_rw [← hg, ← preimage_iInter, image_preimage_eq_inter_range, Subtype.range_val]
  rw [he]
  exact fun x _ ↦ hi x

/-- Every open subspace also has the Baire property. -/
public theorem baireSpace_open_of_meets_closed {U : Set S} (ho : IsOpen U) :
    BaireSpace U := by
  have := baireSpace_of_meets_closed h
  exact ho.baireSpace

end TopologyByExample.VanMill

end _Consolidated_001

-- Source: TopologyByExample.Spaces.VanMill.Connected
section _Consolidated_002

/-!
# Connected traces of large sets on open rectangles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

variable {X : Type} [TopologicalSpace X]

/-- A nondegenerate connected set in a metric space has size at least continuum. -/
theorem large_connected [MetrizableSpace X] {s : Set X} (hc : IsPreconnected s)
    {x y : X} (hx : x ∈ s) (hy : y ∈ s) (hne : x ≠ y) : 𝔠 ≤ #s := by
  let := metrizableSpaceMetric X
  have h := hc.intermediate_value hx hy (f := fun z ↦ dist z x)
    (continuous_id.dist continuous_const).continuousOn
  rw [dist_self] at h
  exact (mk_Icc_real (dist_pos.mpr hne.symm)).ge.trans
    ((mk_le_mk_of_subset h).trans mk_image_le)

/-- Every nonempty open set in a nontrivial connected metric space is large. -/
theorem large_open [MetrizableSpace X] [ConnectedSpace X] [Nontrivial X]
    {s : Set X} (ho : IsOpen s) (hn : s.Nonempty) : 𝔠 ≤ #s := by
  let := metrizableSpaceMetric X
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp ho x hx
  have h := isPreconnected_univ.intermediate_value (mem_univ x) (mem_univ y)
    (f := fun z ↦ dist z x) (continuous_id.dist continuous_const).continuousOn
  rw [dist_self] at h
  have hi : Icc 0 (min (r / 2) (dist y x)) ⊆ (fun z ↦ dist z x) '' s := by
    intro t ht
    obtain ⟨z, -, rfl⟩ := h ⟨ht.1, ht.2.trans (min_le_right _ _)⟩
    exact mem_image_of_mem _ (hs (lt_of_le_of_lt (ht.2.trans (min_le_left _ _)) (half_lt_self hr)))
  exact (mk_Icc_real (lt_min (half_pos hr) (dist_pos.mpr hy))).ge.trans
    ((mk_le_mk_of_subset hi).trans mk_image_le)

/-- Meeting every uncountable closed subset of the ambient space. -/
abbrev Hits (S : Set X) : Prop :=
  ∀ K : Set X, IsClosed K → ¬ K.Countable → (K ∩ S).Nonempty

/-- A relatively closed set missed in an open subspace is countable. -/
theorem Hits.small [PolishSpace X] {S : Set X} (hit : Hits S) {W U : Set X}
    (hw : IsOpen W) (hu : IsOpen U) (hs : W ∩ S ⊆ U) : (W \ U).Countable := by
  by_contra he
  obtain ⟨x, ⟨hx, hn⟩, hxs⟩ := meets_gdelta_of_meets_closed hit
    (hw.isGδ.inter hu.isClosed_compl.isGδ) he
  exact hn (hs ⟨hx, hxs⟩)

/-- The trace is dense. -/
theorem Hits.dense [PolishSpace X] [ConnectedSpace X] [Nontrivial X]
    {S : Set X} (hit : Hits S) : Dense S := by
  apply dense_iff_inter_open.mpr
  intro W hw hn
  by_contra he
  have h := hit.small hw isOpen_empty (fun x hx ↦ (he ⟨x, hx⟩).elim)
  rw [sdiff_empty] at h
  exact aleph0_lt_continuum.not_ge ((large_open hw hn).trans
    (Cardinal.mk_le_aleph0_iff.mpr h))

variable [PolishSpace X] [ConnectedSpace X] [Nontrivial X]

/-- A countable obstruction misses entire coordinate lines. Two such lines cross. -/
theorem Hits.rectangle {S : Set (X × X)} (hit : Hits S) {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (cu : IsPreconnected U) (cv : IsPreconnected V) :
    IsPreconnected ((U ×ˢ V) ∩ S) := by
  let W := U ×ˢ V
  have hw : IsOpen W := hu.prod hv
  intro a b ha hb hab hna hnb
  have hd := hit.small hw (ha.union hb) hab
  have pick {T : Set X} (ht : IsOpen T) (hn : T.Nonempty) {D : Set X}
      (hD : D.Countable) : ∃ x ∈ T, x ∉ D := by
    by_contra! h
    exact aleph0_lt_continuum.not_ge ((large_open ht hn).trans
      (Cardinal.mk_le_aleph0_iff.mpr (hD.mono h)))
  obtain ⟨p, ⟨hp, -⟩, hpa⟩ := hna
  obtain ⟨q, ⟨hq, -⟩, hqb⟩ := hnb
  obtain ⟨x, ⟨u, ⟨huW, hua⟩, rfl⟩, hx⟩ := pick (isOpenMap_fst _ (hw.inter ha))
    ⟨_, mem_image_of_mem _ (show p ∈ W ∩ a from ⟨hp, hpa⟩)⟩ (hd.image Prod.fst)
  obtain ⟨y, ⟨v, ⟨hvW, hvb⟩, rfl⟩, hy⟩ := pick (isOpenMap_snd _ (hw.inter hb))
    ⟨_, mem_image_of_mem _ (show q ∈ W ∩ b from ⟨hq, hqb⟩)⟩ (hd.image Prod.snd)
  let A := (fun z ↦ (u.1, z)) '' V
  let B := (fun z ↦ (z, v.2)) '' U
  have ca : IsPreconnected A := cv.image _ (continuous_const.prodMk continuous_id).continuousOn
  have cb : IsPreconnected B := cu.image _ (continuous_id.prodMk continuous_const).continuousOn
  have c := ca.union (u.1, v.2) (mem_image_of_mem _ hvW.2)
    (show (u.1, v.2) ∈ B from ⟨_, huW.1, rfl⟩) cb
  have sub : A ∪ B ⊆ W := by
    rintro _ (⟨z, hz, rfl⟩ | ⟨z, hz, rfl⟩)
    · exact ⟨huW.1, hz⟩
    · exact ⟨hz, hvW.2⟩
  have cov : A ∪ B ⊆ a ∪ b := by
    intro z hz
    by_contra h
    have hd' : z ∈ W \ (a ∪ b) := ⟨sub hz, h⟩
    rcases hz with ⟨t, -, rfl⟩ | ⟨t, -, rfl⟩
    · exact hx ⟨_, hd', rfl⟩
    · exact hy ⟨_, hd', rfl⟩
  obtain ⟨z, hz, hz'⟩ := c a b ha hb cov
    ⟨u, Or.inl (mem_image_of_mem _ huW.2), hua⟩
    ⟨v, Or.inr (mem_image_of_mem _ hvW.1), hvb⟩
  obtain ⟨t, ⟨ht, ht'⟩, hts⟩ := hit.dense.inter_open_nonempty _
    (hw.inter (ha.inter hb)) ⟨z, sub hz, hz'⟩
  exact ⟨t, ⟨ht, hts⟩, ht'⟩



/-- Connectedness of the whole trace. -/
theorem Hits.connected {S : Set (X × X)} (hit : Hits S) : IsPreconnected S := by
  simpa using hit.rectangle isOpen_univ isOpen_univ isPreconnected_univ isPreconnected_univ

/-- Open connected rectangles supply connected neighbourhoods. -/
theorem Hits.local [LocallyConnectedSpace X] {Y : Type} [TopologicalSpace Y]
    {f : Y → X × X} (hit : Hits (range f)) (hi : IsInducing f) : LocallyConnectedSpace Y := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro y W hw
  obtain ⟨A, ha, hao, hy⟩ := mem_nhds_iff.mp hw
  obtain ⟨B, hb, rfl⟩ := hi.isOpen_iff.mp hao
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp (hb.mem_nhds (show f y ∈ B from hy))
  have h := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    (inferInstance : LocallyConnectedSpace X)
  obtain ⟨u, hsu, hou, hyu, hcu⟩ := h _ _ hu
  obtain ⟨v, hsv, hov, hyv, hcv⟩ := h _ _ hv
  have hym : y ∈ f ⁻¹' (u ×ˢ v) := ⟨hyu, hyv⟩
  refine ⟨_, (preimage_mono ((prod_mono hsu hsv).trans hsub)).trans ha,
    (hou.prod hov).preimage hi.continuous, hym, ⟨y, hym⟩, hi.isPreconnected_image.mp ?_⟩
  rw [image_preimage_eq_inter_range]
  exact hit.rectangle hou hov hcu.2 hcv.2

end TopologyByExample.VanMill

end
end _Consolidated_002

end _Consolidated_002
