/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.TinyBundle003
public import TopologyByExample.Cardinals.TinyBundle009
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.FinitePresentation22851dff
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.OpenLongRayUpper
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.UniformUltrafilterDoubledCantor
import TopologyByExample.Cardinals.StandardCofinality
import TopologyByExample.Cardinals.StandardLong
import TopologyByExample.Spaces.LongSpaceCardinalities

/-!
# `TopologyByExample.Cardinals.LeafBundle002`

Sparse DAG bundle of 20 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.FiniteProfileNecessary
section _Consolidated_001

/-!
# Constraints on the sizes of finite profiles

Take an antichain of maximum size. If the density is smaller, there is
a class strictly above a member of the antichain. Dually the Lindelöf
degree detects a class strictly below a member. They are distinct even
when the two members coincide.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Cardinals.Unfloored

open Set Cardinal

variable {X : Type} [TopologicalSpace X] [Finite X] {D : Set (Set X)}

private abbrev kernels (X : Type) [TopologicalSpace X] :=
  range fun x : X ↦ nhdsKer {x}

private theorem smaller (hD : IsAntichain (· ≤ ·) D) (hk : D ⊆ kernels X)
    (ha : density X < #D) : ∃ U ∈ D, ∃ V ∈ kernels X, V ∉ D ∧ V < U := by
  rw [density_eq_mk_minimalOpens] at ha
  obtain ⟨U, hu, hn⟩ := not_subset.mp (fun hs ↦ ha.not_ge (mk_le_mk_of_subset hs))
  obtain ⟨x, rfl⟩ := hk hu
  have ho : IsOpen (nhdsKer {x}) ∧ (nhdsKer {x}).Nonempty :=
    ⟨isOpen_nhdsKer, x, subset_nhdsKer (mem_singleton x)⟩
  obtain ⟨W, hw, hsub, hne⟩ : ∃ W, (IsOpen W ∧ W.Nonempty) ∧ W ≤ nhdsKer {x} ∧
      ¬ nhdsKer {x} ≤ W := by
    by_contra! h
    exact hn ⟨ho, fun _ hw hsub ↦ h _ hw hsub⟩
  obtain ⟨y, hy⟩ := hw.2
  have hl := lt_of_le_of_lt (nhdsKer_minimal (singleton_subset_iff.2 hy) hw.1)
    (lt_of_le_not_ge hsub hne)
  exact ⟨_, hu, _, ⟨y, rfl⟩, fun hd ↦ hl.ne (hD.eq hd hu hl.le), hl⟩

private theorem larger (hD : IsAntichain (· ≤ ·) D) (hk : D ⊆ kernels X)
    (hb : lindelofDegree X < #D) : ∃ U ∈ D, ∃ V ∈ kernels X, V ∉ D ∧ U < V := by
  rw [lindelofDegree_eq_mk_maximalKernels] at hb
  obtain ⟨U, hu, hn⟩ := not_subset.mp (fun hs ↦ hb.not_ge (mk_le_mk_of_subset hs))
  obtain ⟨V, hsub, hm⟩ := Finite.exists_le_maximal (p := (· ∈ kernels X)) (hk hu)
  have hl := lt_of_le_of_ne hsub (fun he ↦ hn (he.symm ▸ hm))
  exact ⟨_, hu, V, hm.1, fun hd ↦ hl.ne (hD.eq hu hd hl.le), hl⟩

private theorem needed {r w a b : ℕ} (hn : weight X = r) (hw : spread X = w)
    (ha : density X = a) (hb : lindelofDegree X = b) :
    w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r := by
  obtain ⟨A, hA, hd⟩ := exists_isAntichain_mk_eq_spread X
  let k (x : X) := nhdsKer {x}
  let D := k '' A
  have hk : D ⊆ kernels X := image_subset_range _ _
  have hD : IsAntichain (· ≤ ·) D := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne hsub
    exact hne (congrArg k (hA.eq hx hy (specializes_iff_nhdsKer_subset.mpr hsub)))
  have he : #D = w := by
    refine (mk_image_eq_of_injOn k A ?_).trans (hd.trans hw)
    exact fun _ hx _ hy h ↦ hA.eq hx hy (specializes_iff_nhdsKer_subset.mpr h.le)
  rw [weight_eq_mk_range_nhdsKer] at hn
  have one {y : Set X} (hy' : y ∈ kernels X) (hy : y ∉ D) : w + 1 ≤ r := by
    have h := (mk_le_mk_of_subset (insert_subset hy' hk)).trans_eq hn
    rw [mk_insert hy, he] at h
    exact_mod_cast h
  split
  · rename_i ha'
    obtain ⟨x, hx, y, hy', hy, hyx⟩ := smaller hD hk (by rw [ha, he]; exact_mod_cast ha')
    split
    · rename_i hb'
      obtain ⟨u, hu, z, hz', hz, huz⟩ := larger hD hk (by rw [hb, he]; exact_mod_cast hb')
      have hz'' : z ∉ insert y D := by
        rintro (rfl | hz'')
        · have hl := huz.trans hyx
          exact hl.ne (hD.eq hu hx hl.le)
        exact hz hz''
      have h := (mk_le_mk_of_subset (insert_subset hz' (insert_subset hy' hk))).trans_eq hn
      rw [mk_insert hz'', mk_insert hy, he] at h
      exact_mod_cast h
    simpa only [add_zero, Order.add_one_le_iff, gt_iff_lt] using one hy' hy
  split
  · rename_i hb'
    obtain ⟨_, _, y, hy', hy, _⟩ := larger hD hk (by rw [hb, he]; exact_mod_cast hb')
    simpa only [add_zero, Order.add_one_le_iff, gt_iff_lt] using one hy' hy
  have h := he.ge.trans ((mk_le_mk_of_subset hk).trans_eq hn)
  simpa only [add_zero, ge_iff_le] using (show w ≤ r by exact_mod_cast h)

/-- Necessary conditions for the unfloored invariants on a nonempty finite space. -/
theorem size_constraints [Nonempty X] {n r w a b e : ℕ} (h : Profile X n r a b w e) :
    0 < a ∧ 0 < b ∧ a ≤ w ∧ b ≤ w ∧
    w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r := by
  refine ⟨?_, ?_, ?_, ?_, needed h.weight h.spread h.density h.lindelofDegree⟩
  · obtain ⟨B, hB, _⟩ := (isPiBase_minimalOpens X).2 univ isOpen_univ univ_nonempty
    have hne := mk_ne_zero_iff.mpr (show Nonempty ↥(minimalOpens X) from ⟨B, hB⟩)
    rw [← density_eq_mk_minimalOpens, h.density] at hne
    exact Nat.pos_of_ne_zero (by exact_mod_cast hne)
  · obtain ⟨B, hB, _⟩ := sUnion_eq_univ_iff.mp (sUnion_maximalKernels X)
      (Classical.arbitrary X)
    have hne := mk_ne_zero_iff.mpr (show Nonempty ↥(maximalKernels X) from ⟨B, hB⟩)
    rw [← lindelofDegree_eq_mk_maximalKernels, h.lindelofDegree] at hne
    exact Nat.pos_of_ne_zero (by exact_mod_cast hne)
  · exact_mod_cast h.density.ge.trans ((density_le_spread X).trans_eq h.spread)
  · exact_mod_cast h.lindelofDegree.ge.trans ((lindelofDegree_le_spread X).trans_eq h.spread)

assert_standard_axioms size_constraints

/-- Counting repeated least neighbourhoods. Each maximal kernel not represented by
a closed point costs one extra copy. If there is an extra copy anywhere, some
kernel is not represented by a closed point. -/
theorem repetition_constraints {n r w a b e : ℕ} (h : Profile X n r a b w e) :
    e ≤ b ∧ r + (b - e) ≤ n ∧ (r < n → b < r ∨ e < b) := by
  let k (x : X) := nhdsKer {x}
  let C := {x : X | IsClosed ({x} : Set X)}
  have hr : #(range k) = r := (weight_eq_mk_range_nhdsKer X).symm.trans h.weight
  have he : #C = e := (extent_eq_mk_closed X).symm.trans h.extent
  have hb := (lindelofDegree_eq_mk_maximalKernels X).symm.trans h.lindelofDegree
  have hclosed {x y : X} (hx : x ∈ C) (hxy : k x ⊆ k y) : y = x := by
    have hc : IsClosed ({x} : Set X) := hx
    exact mem_singleton_iff.mp ((closure_subset_iff_isClosed.mpr hc)
      (specializes_iff_mem_closure.mp (specializes_iff_nhdsKer_subset.mpr hxy)))
  have he' : #(k '' C) = e :=
    (mk_image_eq_of_injOn _ _ (fun _ hx _ _ heq ↦ (hclosed hx heq.le).symm)).trans he
  have hsub : k '' C ⊆ maximalKernels X := by
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨⟨x, rfl⟩, ?_⟩
    rintro _ ⟨y, rfl⟩ hxy
    obtain rfl := hclosed hx hxy
    exact le_rfl
  have heb := he'.ge.trans ((mk_le_mk_of_subset hsub).trans_eq hb)
  obtain ⟨R, hR, hi⟩ := exists_image_eq_injOn_of_subset_range (Subset.refl (range k))
  have hr' : #R = r := by rw [← mk_image_eq_of_injOn k R hi, hR, hr]
  have hsum := (mk_sum_compl R).trans h.size
  rw [hr'] at hsum
  have hex : maximalKernels X ⊆ k '' C ∪ k '' Rᶜ := by
    intro U hU
    obtain ⟨x, hx, rfl⟩ := show U ∈ k '' R by rw [hR]; exact hU.1
    by_cases hc : IsClosed ({x} : Set X)
    · exact Or.inl ⟨x, hc, rfl⟩
    obtain ⟨y, hy, hne⟩ := not_subset.mp (fun hs ↦ hc (closure_subset_iff_isClosed.mp hs))
    have hxy : k x ⊆ k y :=
      specializes_iff_nhdsKer_subset.mp (specializes_iff_mem_closure.mpr hy)
    have hyx := (hU.2 ⟨y, rfl⟩ hxy).antisymm hxy
    exact Or.inr ⟨y, fun hyR ↦ hne (mem_singleton_iff.mpr (hi hyR hx hyx)), hyx⟩
  have hle := hb.ge.trans ((mk_le_mk_of_subset hex).trans
    ((mk_union_le _ _).trans (add_le_add he'.le mk_image_le)))
  have hbn : (r : Cardinal) + b ≤ e + n := by
    rw [← hsum, add_left_comm (e : Cardinal)]
    exact add_le_add_right hle _
  have hbn' : r + b ≤ e + n := by exact_mod_cast hbn
  have heb' : e ≤ b := by exact_mod_cast heb
  refine ⟨heb', by omega, fun hrn ↦ ?_⟩
  obtain ⟨y, hy⟩ : ∃ y, y ∉ R := by
    by_contra! hall
    rw [eq_univ_of_forall hall, mk_univ, h.size] at hr'
    exact hrn.ne (by exact_mod_cast hr'.symm)
  have hy' : k y ∉ k '' C := by
    rintro ⟨x, hx, heq⟩
    have hyx := hclosed hx heq.le
    subst y
    obtain ⟨z, hz, heq'⟩ := show k x ∈ k '' R by rw [hR]; exact mem_range_self x
    exact hy (hclosed hx heq'.ge ▸ hz)
  have hlt := (mk_le_mk_of_subset
    (insert_subset (mem_range_self (f := k) y) (image_subset_range k C))).trans_eq hr
  rw [mk_insert hy', he'] at hlt
  have : e + 1 ≤ r := by exact_mod_cast hlt
  omega

assert_standard_axioms repetition_constraints

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.FiniteProfileExistence
section _Consolidated_002

/-!
# Finite T₀ spaces of prescribed width and extremal counts

Start with a chain and isolated incomparable points. Comparisons with
the top and bottom of the chain reduce the two extremal counts. The size
condition leaves a point on the chain incomparable with all outside
points, giving the required width.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal

namespace ChainWitness

/-- The topology of upper sets realizes a finite partial order. A cofinal antichain
counts the maximal points, a coinitial antichain counts the minimal points, and
matching antichain and chain cover give the width. -/
theorem topology_of_order {X : Type} [Finite X] {n w a b : ℕ} (hs : #X = n)
    (r : X → X → Prop) (hr : ∀ x, r x x)
    (ht : ∀ x y z, r x y → r y z → r x z)
    (ha : ∀ x y, r x y → r y x → x = y)
    (u : Fin a → X) (hu : ∀ i j, r (u i) (u j) → i = j) (hcu : ∀ x, ∃ i, r x (u i))
    (v : Fin b → X) (hv : ∀ i j, r (v i) (v j) → i = j) (hcv : ∀ x, ∃ j, r (v j) x)
    (p : Fin w → X) (hp : ∀ i j, r (p i) (p j) → i = j)
    (c : X → Fin w) (hc : ∀ x y, c x = c y → r x y ∨ r y x) :
    ∃ _ : TopologicalSpace X, T0Space X ∧ Profile X n n a b w b := by
  let : PartialOrder X := { le := r, le_refl := hr, le_trans := ht, le_antisymm := ha }
  let : TopologicalSpace X := Topology.upperSet X
  have spec (x y : X) : x ⤳ y ↔ r y x := Topology.IsUpperSet.specializes_iff_le
  have h0 : T0Space X := (t0Space_iff_inseparable X).mpr fun x y h ↦
    ha x y ((spec _ _).mp h.specializes') ((spec _ _).mp h.specializes)
  have hl := lindelofDegree_of_generators v
    (fun i j h ↦ (hv j i ((spec _ _).mp h)).symm)
    (fun x ↦ (hcv x).imp fun _ h ↦ (spec _ _).mpr h)
  refine ⟨_, h0, profile hs ((weight_eq_mk X).trans hs) ?_ hl ?_
    ((extent_eq_lindelofDegree X).trans hl)⟩
  · exact density_of_generators u (fun i j h ↦ (hu j i ((spec _ _).mp h)).symm)
      (fun x ↦ (hcu x).imp fun _ h ↦ (spec _ _).mpr h)
  · exact spread_of_chains p c (fun i j h ↦ (hp j i ((spec _ _).mp h)).symm)
      (fun x y h ↦ (hc y x h.symm).imp (spec _ _).mpr (spec _ _).mpr)

variable {n w a b : ℕ}

/-- The last n − w + 1 labels form a chain. Its endpoints also compare to
the outside points above the respective cutoffs. -/
def rel (w a b : ℕ) (x y : Fin n) : Prop :=
  x.val = y.val ∨
  w ≤ x.val + 1 ∧ x.val ≤ y.val ∨
  a ≤ x.val + 1 ∧ y.val + 1 = n ∨
  x.val + 1 = w ∧ b ≤ y.val + 1

theorem trans (ha : a ≤ w) (hb : b ≤ w) (hn : w ≤ n)
    (he : w = n → a = w ∧ b = w) :
    ∀ x y z : Fin n, rel w a b x y → rel w a b y z → rel w a b x z := by
  intro x y z
  unfold rel
  omega

theorem antisymm (he : w = n → a = w ∧ b = w) :
    ∀ x y : Fin n, rel w a b x y → rel w a b y x → x = y := by
  intro x y
  unfold rel
  omega

/-- Take the first k − 1 outside points together with a chosen chain point. -/
def family {k : ℕ} (h : k ≤ n) (z : Fin n) (i : Fin k) : Fin n :=
  if i.val + 1 = k then z else ⟨i.val, i.isLt.trans_le h⟩

theorem antichain {k : ℕ} (h : k ≤ n) (hk : k ≤ w) (z : Fin n)
    (hz : w ≤ z.val + 1) (hu : z.val + 1 = n → k ≤ a) (hl : z.val + 1 = w → k ≤ b) :
    ∀ i j, rel w a b (family h z i) (family h z j) → i = j := by
  intro i j
  unfold rel family
  split_ifs <;> simp only <;> omega

theorem cofinal (ha : 0 < a) (h : a ≤ n) (z : Fin n) (hz : z.val + 1 = n) :
    ∀ x, ∃ i, rel w a b x (family h z i) := by
  intro x
  by_cases hx : a ≤ x.val + 1
  · refine ⟨⟨a - 1, by omega⟩, ?_⟩
    simp only [family, ite_eq_left (show a - 1 + 1 = a by omega)]
    exact Or.inr (Or.inr (Or.inl ⟨hx, hz⟩))
  · refine ⟨⟨x.val, by omega⟩, ?_⟩
    simp only [family, ite_eq_right (show x.val + 1 ≠ a by omega)]
    exact Or.inl rfl

theorem coinitial (hb : 0 < b) (h : b ≤ n) (z : Fin n) (hz : z.val + 1 = w) :
    ∀ x, ∃ j, rel w a b (family h z j) x := by
  intro x
  by_cases hx : b ≤ x.val + 1
  · refine ⟨⟨b - 1, by omega⟩, ?_⟩
    simp only [family, ite_eq_left (show b - 1 + 1 = b by omega)]
    exact Or.inr (Or.inr (Or.inr ⟨hz, hx⟩))
  · refine ⟨⟨x.val, by omega⟩, ?_⟩
    simp only [family, ite_eq_right (show x.val + 1 ≠ b by omega)]
    exact Or.inl rfl

/-- A labelled partial order with certificates of width and both extremal counts. -/
structure Presentation (n w a b : ℕ) where
  /-- The order relation on the labels. -/
  r : Fin n → Fin n → Prop
  refl : ∀ x, r x x
  trans : ∀ x y z, r x y → r y z → r x z
  antisymm : ∀ x y, r x y → r y x → x = y
  /-- Maximal labels. -/
  upper : Fin a → Fin n
  upper_anti : ∀ i j, r (upper i) (upper j) → i = j
  cofinal : ∀ x, ∃ i, r x (upper i)
  /-- Minimal labels. -/
  lower : Fin b → Fin n
  lower_anti : ∀ i j, r (lower i) (lower j) → i = j
  coinitial : ∀ x, ∃ i, r (lower i) x
  /-- A largest antichain. -/
  middle : Fin w → Fin n
  middle_anti : ∀ i j, r (middle i) (middle j) → i = j
  /-- A chain cover of the same size. -/
  chain : Fin n → Fin w
  comparable : ∀ x y, chain x = chain y → r x y ∨ r y x

/-- The first w − 1 labels are incomparable. The remaining labels form
a chain whose endpoints control both extremal counts. -/
theorem exists_presentation (n w a b : ℕ) (ha : 0 < a) (hb : 0 < b) (haw : a ≤ w)
    (hbw : b ≤ w) (hn : w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ n) :
    Nonempty (Presentation n w a b) := by
  have hw : w ≤ n := by omega
  have he : w = n → a = w ∧ b = w := by split_ifs at hn <;> omega
  let u : Fin n := ⟨n - 1, by omega⟩
  let v : Fin n := ⟨w - 1, by omega⟩
  let z : Fin n := ⟨w - 1 + (if b < w then 1 else 0), by omega⟩
  let c (x : Fin n) : Fin w := ⟨min x.val (w - 1), by omega⟩
  have hu : u.val + 1 = n := by dsimp only [u]; omega
  have hv : v.val + 1 = w := by dsimp only [v]; omega
  have hz : z.val + 1 = w + (if b < w then 1 else 0) := by dsimp only [z]; omega
  refine ⟨Presentation.mk (rel w a b) (fun _ ↦ Or.inl rfl)
    (ChainWitness.trans haw hbw hw he) (ChainWitness.antisymm he)
    (family (haw.trans hw) u) (antichain _ haw u (by omega) (fun _ ↦ le_rfl) (by omega))
    (cofinal ha _ u hu)
    (family (hbw.trans hw) v) (antichain _ hbw v hv.ge (by omega) (fun _ ↦ le_rfl))
    (coinitial hb _ v hv)
    (family hw z) (antichain _ le_rfl z (by omega) ?_ ?_) c ?_⟩
  · intro he
    by_contra! h
    rw [ite_eq_left h] at hn
    omega
  · intro he
    by_contra! h
    rw [ite_eq_left h] at hz
    omega
  · intro x y h
    have h' : min x.val (w - 1) = min y.val (w - 1) := congrArg Fin.val h
    unfold rel
    omega

end ChainWitness

open ChainWitness

/-- All feasible positive widths and counts of maximal and minimal points occur
in the topology of upper sets of a finite partial order. -/
theorem exists_t0_profile (n w a b : ℕ) (ha : 0 < a) (hb : 0 < b) (haw : a ≤ w)
    (hbw : b ≤ w) (hn : w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ n) :
    ∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ Profile X n n a b w b := by
  obtain ⟨P⟩ := exists_presentation n w a b ha hb haw hbw hn
  exact ⟨Fin n, topology_of_order (mk_fin n) P.r P.refl P.trans P.antisymm P.upper
    P.upper_anti P.cofinal P.lower P.lower_anti P.coinitial P.middle P.middle_anti
    P.chain P.comparable⟩

assert_standard_axioms exists_t0_profile

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.FiniteProfileGeneral
section _Consolidated_003

/-!
# Realizing finite profiles with indistinguishable points

Repeat selected labels in the partial order, using the topology of upper
sets of the resulting preorder. The minimal labels without repetitions
are exactly the closed points. Each other minimal label must be repeated
at least once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal

namespace ChainWitness.Presentation

variable {n r w a b e k : ℕ} (P : Presentation r w a b)

theorem lower_injective : Function.Injective P.lower :=
  fun i j h ↦ P.lower_anti i j (h ▸ P.refl _)

/-- Every minimal label outside the first e occurs at least once among the
extra points. The first e never occur there. -/
theorem repetitions (he : e ≤ b) (hsize : r + (b - e) ≤ n)
    (hextra : r < n → e < r) :
    ∃ f : Fin (n - r) → Fin r, ∀ i : Fin b, (∃ j, f j = P.lower i) ↔ e ≤ i.val := by
  have hex (j : Fin (n - r)) : ∃ x : Fin r, ∀ i : Fin b, i.val < e → x ≠ P.lower i := by
    by_contra! h
    have hs : Function.Surjective (fun t : Fin e ↦ P.lower (Fin.castLE he t)) := by
      intro x
      obtain ⟨i, hi, hx⟩ := h x
      exact ⟨⟨i.val, hi⟩, hx.symm⟩
    have hle := Fintype.card_le_of_surjective _ hs
    rw [Fintype.card_fin, Fintype.card_fin] at hle
    have hj := j.isLt
    exact (hextra (by omega)).not_ge hle
  choose y hy using hex
  let f (j : Fin (n - r)) : Fin r :=
    if h : e + j.val < b then P.lower ⟨e + j.val, h⟩ else y j
  refine ⟨f, fun i ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨j, hj⟩
    unfold f at hj
    split at hj
    · have heq := congrArg Fin.val (P.lower_injective hj)
      dsimp only at heq
      omega
    · exact le_of_not_gt fun h ↦ hy j i h hj
  · intro hi
    let j : Fin (n - r) := ⟨i.val - e, by omega⟩
    have hj : e + j.val = i.val := by dsimp only [j]; omega
    refine ⟨j, ?_⟩
    unfold f
    rw [dite_eq_left (show e + j.val < b by omega)]
    exact congrArg P.lower (Fin.ext hj)

/-- Repeating labels preserves the width and both extremal counts. The
extent is the number of minimal labels which occur exactly once. -/
theorem profile_of_repetitions (he : e ≤ b) (hn : r + k = n) (f : Fin k → Fin r)
    (hf : ∀ i : Fin b, (∃ j, f j = P.lower i) ↔ e ≤ i.val) :
    ∃ _ : TopologicalSpace (Fin r ⊕ Fin k), Profile (Fin r ⊕ Fin k) n r a b w e := by
  let q : Fin r ⊕ Fin k → Fin r := Sum.elim id f
  let : Preorder (Fin r ⊕ Fin k) :=
    { le := fun x y ↦ P.r (q x) (q y)
      lt := fun x y ↦ P.r (q x) (q y) ∧ ¬P.r (q y) (q x)
      le_refl := fun x ↦ P.refl (q x)
      le_trans := fun _ _ _ ↦ P.trans _ _ _ }
  let : TopologicalSpace (Fin r ⊕ Fin k) := Topology.upperSet _
  have spec (x y : Fin r ⊕ Fin k) : x ⤳ y ↔ P.r (q y) (q x) :=
    Topology.IsUpperSet.specializes_iff_le
  refine ⟨_, profile ?_ ?_ ?_ ?_ ?_ ?_⟩
  · rw [mk_sum, lift_id, lift_id, mk_fin, mk_fin, ← Nat.cast_add, hn]
  · refine weight_of_representatives Sum.inl
      (fun _ _ h h' ↦ P.antisymm _ _ ((spec _ _).mp h') ((spec _ _).mp h)) ?_
    exact fun x ↦ ⟨q x, (spec _ _).mpr (P.refl _), (spec _ _).mpr (P.refl _)⟩
  · refine density_of_generators (fun i ↦ Sum.inl (P.upper i))
      (fun i j h ↦ (P.upper_anti j i ((spec _ _).mp h)).symm) ?_
    exact fun x ↦ (P.cofinal (q x)).imp fun _ h ↦ (spec _ _).mpr h
  · refine lindelofDegree_of_generators (fun i ↦ Sum.inl (P.lower i))
      (fun i j h ↦ (P.lower_anti j i ((spec _ _).mp h)).symm) ?_
    exact fun x ↦ (P.coinitial (q x)).imp fun _ h ↦ (spec _ _).mpr h
  · exact spread_of_chains (fun i ↦ Sum.inl (P.middle i)) (P.chain ∘ q)
      (fun i j h ↦ (P.middle_anti j i ((spec _ _).mp h)).symm)
      (fun x y h ↦ (P.comparable _ _ h.symm).imp (spec _ _).mpr (spec _ _).mpr)
  · refine extent_of_closed (fun i ↦ Sum.inl (P.lower (Fin.castLE he i)))
      (fun _ _ h ↦ Fin.ext (congrArg (@Fin.val b) (P.lower_injective (Sum.inl.inj h)))) ?_
    intro x
    constructor
    · intro hx
      obtain ⟨i, hi⟩ := P.coinitial (q x)
      have hl : Sum.inl (P.lower i) = x := hx _ ((spec _ _).mpr hi)
      have hie : i.val < e := by
        by_contra! hle
        obtain ⟨j, hj⟩ := (hf i).mpr hle
        have hr : Sum.inr j = x :=
          hx _ ((spec _ _).mpr (show P.r (f j) (q x) from hj.symm ▸ hi))
        exact Sum.inl_ne_inr (hl.trans hr.symm)
      exact ⟨⟨i.val, hie⟩, hl⟩
    · rintro ⟨i, rfl⟩ y hy
      have hle : P.r (q y) (P.lower (Fin.castLE he i)) := (spec _ _).mp hy
      obtain ⟨j, hj⟩ := P.coinitial (q y)
      have heq := P.lower_anti j _ (P.trans _ _ _ hj hle)
      subst j
      have hq := P.antisymm _ _ hle hj
      rcases y with y | y
      · exact congrArg Sum.inl hq
      · exact (i.isLt.not_ge ((hf _).mp ⟨y, hq⟩)).elim

end ChainWitness.Presentation

/-- Feasible class counts, width and extremal counts, together with any
feasible number of closed points, are realized by a finite space. -/
theorem exists_finite_profile (n r w a b e : ℕ) (ha : 0 < a) (hb : 0 < b) (haw : a ≤ w)
    (hbw : b ≤ w) (hn : w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r)
    (he : e ≤ b) (hsize : r + (b - e) ≤ n) (hextra : r < n → b < r ∨ e < b) :
    ∃ (X : Type) (_ : TopologicalSpace X), Profile X n r a b w e := by
  obtain ⟨P⟩ := ChainWitness.exists_presentation r w a b ha hb haw hbw hn
  obtain ⟨f, hf⟩ := P.repetitions he hsize (by omega)
  exact ⟨_, P.profile_of_repetitions he (by omega) f hf⟩

assert_standard_axioms exists_finite_profile

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.FiniteClassification
section _Consolidated_004

/-!
# Classification of the unfloored finite profiles

In the T₀ quotient one needs at most two points in addition to a largest
antichain to prescribe both the density and the Lindelöf degree. In the
whole space, prescribe the extent by repeating minimal points of this quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal

variable {n r w a b e : ℕ}

/-- The possible triples of density, Lindelöf degree and spread at each positive
finite size in the T₀ case. -/
theorem t0_profile_iff (hn : 0 < n) :
    (∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ Profile X n n a b w b) ↔
      0 < a ∧ 0 < b ∧ a ≤ w ∧ b ≤ w ∧
      w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ n := by
  constructor
  · rintro ⟨X, t, _, h⟩
    have : Finite X := mk_lt_aleph0_iff.mp (by rw [h.size]; exact natCast_lt_aleph0)
    have : Nonempty X := mk_ne_zero_iff.mp (by rw [h.size]; exact_mod_cast hn.ne')
    exact size_constraints h
  rintro ⟨ha, hb, haw, hbw, hr⟩
  exact exists_t0_profile n w a b ha hb haw hbw hr

/-- The complete list of constraints on all six counts at each positive finite size. -/
theorem finite_profile_iff (hn : 0 < n) :
    (∃ (X : Type) (_ : TopologicalSpace X), Profile X n r a b w e) ↔
      0 < a ∧ 0 < b ∧ a ≤ w ∧ b ≤ w ∧
      w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r ∧
      e ≤ b ∧ r + (b - e) ≤ n ∧ (r < n → b < r ∨ e < b) := by
  constructor
  · rintro ⟨X, t, h⟩
    have : Finite X := mk_lt_aleph0_iff.mp (by rw [h.size]; exact natCast_lt_aleph0)
    have : Nonempty X := mk_ne_zero_iff.mp (by rw [h.size]; exact_mod_cast hn.ne')
    obtain ⟨ha, hb, haw, hbw, hr⟩ := size_constraints h
    exact ⟨ha, hb, haw, hbw, hr, repetition_constraints h⟩
  rintro ⟨ha, hb, haw, hbw, hr, he, hs, hx⟩
  exact exists_finite_profile n r w a b e ha hb haw hbw hr he hs hx

/-- The only profile at size zero has every count zero. -/
theorem empty_profile_iff :
    (∃ (X : Type) (_ : TopologicalSpace X), Profile X 0 r a b w e) ↔
      r = 0 ∧ a = 0 ∧ b = 0 ∧ w = 0 ∧ e = 0 := by
  constructor
  · rintro ⟨X, t, h⟩
    have : IsEmpty X := mk_eq_zero_iff.mp (by simp only [h.size, CharP.cast_eq_zero])
    have h' := profile_discrete h.size
    exact ⟨by exact_mod_cast h.weight.symm.trans h'.weight,
      by exact_mod_cast h.density.symm.trans h'.density,
      by exact_mod_cast h.lindelofDegree.symm.trans h'.lindelofDegree,
      by exact_mod_cast h.spread.symm.trans h'.spread,
      by exact_mod_cast h.extent.symm.trans h'.extent⟩
  rintro ⟨rfl, rfl, rfl, rfl, rfl⟩
  let : TopologicalSpace Empty := ⊥
  exact ⟨Empty, inferInstance, profile_discrete (by simp only [mk_eq_zero, CharP.cast_eq_zero])⟩

/-- The triple of the 93-point example first occurs on 47 points. -/
theorem example_triple_iff (hn : 0 < n) :
    (∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ Profile X n n 6 42 45 42) ↔
      47 ≤ n := by
  rw [t0_profile_iff hn]
  norm_num

assert_standard_axioms t0_profile_iff
assert_standard_axioms finite_profile_iff
assert_standard_axioms empty_profile_iff
assert_standard_axioms example_triple_iff

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_004

-- Source: TopologyByExample.Cardinals.FiniteProfilePresentation
section _Consolidated_005

/-!
# The 93-point presentation space

Six minimal opens and 42 closed points give the density and the
Lindelöf degree. An antichain of 45 points consists of the labels
20 through 39, 62 through 85, and 88. A chain cover with 45 colors
certifies that this antichain has maximum size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open FinitePoset FinitePoset.Pi1Cert.Examples

namespace Examples

private def presentation : Table (Fin 93) sample22851dffSpaceCode.Space where
  point := (Code.equivFin (c := sample22851dffSpaceCode)).symm
  rel i j := (sample22851dffSpaceCode.row i).testBit j
  spec i j := Topology.IsUpperSet.specializes_iff_le (a := ⟨i, i.isLt⟩)
    (b := (⟨j, j.isLt⟩ : sample22851dffSpaceCode.Space))

private def sources : Fin 6 → Fin 93 := ![86, 87, 89, 90, 91, 92]

private def sinks : Fin 42 → Fin 93 :=
  ![0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19,
    40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61]

private def middle : Fin 45 → Fin 93 :=
  ![20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39,
    62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81,
    82, 83, 84, 85, 88]

private def chains : Fin 93 → Fin 45 :=
  ![14, 43, 38, 41, 42, 0, 1, 39, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13,
    43, 38, 41, 42, 0, 1, 39, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14,
    35, 44, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34,
    44, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35,
    36, 37, 38, 39, 40, 41, 42, 43, 44]

set_option maxHeartbeats 1200000 in
-- Verify comparability for the chain cover and antichain on all 93 points in the kernel.
/-- The 93-point finite presentation example has spread 45. -/
theorem finitePresentation22851dff :
    Profile sample22851dffSpaceCode.Space 93 93 6 42 45 42 :=
  presentation.profile_t0 sources sinks middle chains (by decide +kernel)

assert_standard_axioms finitePresentation22851dff

end Examples

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_005

-- Source: TopologyByExample.Cardinals.StandardBox
section _Consolidated_006

/-!
# The countable box power of the reals

Pointwise domination gives neighbourhood bases of size 𝔡 by shrinking
box radii. The sequences with no zero coordinates are dense, and any
subfamily still accumulating at zero must have size at least 𝔡. This
gives matching lower bounds on tightness and π-character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open BoxRealPower CardinalCharacteristics Filter Metric

theorem box_cellularity : 𝔠 ≤ cellularity Space := by
  rw [← mk_real, ← mk_range_eq _ drift_boxes_injective]
  apply mk_le_cellularity
  · rintro _ ⟨r, rfl⟩
    exact ⟨isOpen_unitBox _, ⟨_, mem_unitBox _⟩⟩
  rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
  exact disjoint_drift_boxes (fun he ↦ hne (he ▸ rfl))

private def radius (k : ℕ) : ℝ := 1 / (k + 1 : ℝ)

private theorem radius_pos (k : ℕ) : 0 < radius k := by unfold radius; positivity

private theorem radius_anti : Antitone radius := by
  intro m n h
  apply one_div_le_one_div_of_le (by positivity)
  gcongr

private def around (x : Space) (f : ℕ → ℕ) : Set Space :=
  box (fun i ↦ ball (x.coord i) (radius (f i)))

private theorem around_open (x : Space) (f : ℕ → ℕ) : IsOpen (around x f) :=
  isOpen_box (fun _ ↦ isOpen_ball)

private theorem mem_around (x : Space) (f : ℕ → ℕ) : x ∈ around x f :=
  fun _ ↦ mem_ball_self (radius_pos _)

private theorem around_refines {U : Set Space} {x : Space} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ g : ℕ → ℕ, ∀ f, g ≤ f → around x f ⊆ U := by
  obtain ⟨_, ⟨V, hV, rfl⟩, hv, hs⟩ := BoxRealPower.basis.isOpen_iff.mp ho x hx
  choose ε hp hr using fun i ↦ Metric.mem_nhds_iff.mp ((hV i).mem_nhds (hv i))
  choose g hg using fun i ↦ exists_nat_one_div_lt (hp i)
  refine ⟨g, fun f hf y hy ↦ hs fun i ↦ hr i ?_⟩
  exact ball_subset_ball ((radius_anti (hf i)).trans (hg i).le) (hy i)

theorem box_character : character Space ≤ dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  rw [character_le_iff hk]
  intro x
  obtain ⟨F, hd, hm⟩ := exists_dominating_cardinal_eq
  let b (p : ℕ × F) := around x (fun i ↦ max p.1 (p.2.val i))
  refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨around_open _ _, mem_around _ _⟩
  · intro U ho hx
    obtain ⟨g, hg⟩ := around_refines ho hx
    obtain ⟨f, hf, hh⟩ := hd g
    obtain ⟨j, hj⟩ := eventually_atTop.mp hh
    let m := (Finset.range j).sup g
    refine ⟨_, mem_range_self (m, ⟨f, hf⟩), hg _ fun i ↦ ?_⟩
    rcases lt_or_ge i j with h | h
    · exact le_max_of_le_left (Finset.le_sup (f := g) (Finset.mem_range.mpr h))
    exact le_max_of_le_right (hj i h)
  rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]

private def nonzeroCoords : Set Space := {x | ∀ i, x.coord i ≠ 0}

private theorem dense_nonzeroCoords : Dense nonzeroCoords := by
  rw [dense_iff_inter_open]
  intro U ho ⟨x, hx⟩
  obtain ⟨g, hg⟩ := around_refines ho hx
  have h : ∀ i, ∃ r ∈ ball (x.coord i) (radius (g i)), r ≠ 0 := by
    intro i
    by_cases he : x.coord i = 0
    · rw [he]
      have hp := radius_pos (g i)
      refine ⟨radius (g i) / 2, ?_, by positivity⟩
      rw [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos (by positivity)]
      linarith
    exact ⟨_, mem_ball_self (radius_pos _), he⟩
  choose y hy hn using h
  exact ⟨⟨y⟩, hg _ le_rfl hy, hn⟩

private def origin : Space := ⟨fun _ ↦ 0⟩

private theorem dominates_of_mem_closure {D : Set Space} (hd : D ⊆ nonzeroCoords)
    (hx : origin ∈ closure D) : dominatingNumber ≤ #D := by
  choose g hg using fun d : D ↦ fun i ↦ exists_nat_one_div_lt (abs_pos.mpr (hd d.property i))
  refine le_trans (b := #(range g)) (IsDominating.dominatingNumber_le ?_) mk_range_le
  intro f
  obtain ⟨d, hm, hD⟩ := mem_closure_iff.mp hx _ (around_open origin f) (mem_around _ _)
  refine ⟨_, mem_range_self ⟨d, hD⟩, Eventually.of_forall fun i ↦ ?_⟩
  have h : |d.coord i| < radius (f i) := by
    simpa only [origin, dist_zero_right, Real.norm_eq_abs] using mem_ball.mp (hm i)
  exact le_of_not_gt (fun he ↦ (h.trans_le (radius_anti he.le)).not_ge (hg ⟨d, hD⟩ i).le)

theorem box_tightness : dominatingNumber ≤ tightness Space := by
  obtain ⟨D, hd, hb, hx⟩ := (tightness_le_iff (aleph0_le_tightness Space)).mp le_rfl
    nonzeroCoords origin (dense_nonzeroCoords origin)
  exact (dominates_of_mem_closure hd hx).trans hb

theorem box_piCharacter : dominatingNumber ≤ piCharacter Space := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff (aleph0_le_piCharacter Space)).mp le_rfl origin
  choose d hm hd using fun b : B ↦ dense_nonzeroCoords.inter_open_nonempty _
    (ho b.val b.property).1 (ho b.val b.property).2
  refine (dominates_of_mem_closure (D := range d) ?_ ?_).trans (mk_range_le.trans hb)
  · rintro _ ⟨b, rfl⟩
    exact hd b
  rw [_root_.mem_closure_iff]
  intro U hu hx
  obtain ⟨b, hB, hs⟩ := hr _ hu hx
  exact ⟨_, hs (hm ⟨b, hB⟩), mem_range_self _⟩

assert_standard_axioms box_cellularity
assert_standard_axioms box_tightness
assert_standard_axioms box_piCharacter
assert_standard_axioms box_character

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_006

-- Source: TopologyByExample.Cardinals.StandardCountDensityZero
section _Consolidated_007

/-!
# The density-zero ideal dominates Baire space

Use the rate of convergence to zero on a cofinal family of density-zero
sets. An interval of relative length about one over the square of n
forces a lower bound on the corresponding threshold. Moving such intervals
to the right allows the threshold functions to dominate any given sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter CardinalCharacteristics

/-- The cofinality of the ideal of asymptotic density zero, ordered by inclusion. -/
def densityZeroCof : Cardinal.{0} := Order.cof {A : Set ℕ // IsDensityZero A}

theorem densityZeroCof_le_continuum : densityZeroCof ≤ 𝔠 := by
  refine (Order.cof_le_cardinalMk _).trans ((mk_subtype_le _).trans_eq ?_)
  simp only [mk_set, mk_eq_aleph0, two_power_aleph0]

namespace Blocks

variable (m : ℕ → ℕ)

private def start (n : ℕ) : ℕ := (n + 1) ^ 2 * m n

private def blocks : Set ℕ := ⋃ n, Ico (start m n) (start m n + m n)

private theorem count_le (hm : Monotone m) {M n : ℕ}
    (h : ∀ i, start m i ≤ M → i ≤ n) :
    countBelow (blocks m) M ≤ (n + 1) * m n := by
  let e (p : ℕ × ℕ) := start m p.1 + p.2
  have hf := (finite_Iio (n + 1)).prod (finite_Iio (m n))
  have hs : blocks m ∩ Iio M ⊆ e '' (Iio (n + 1) ×ˢ Iio (m n)) := by
    rintro x ⟨hx, hM⟩
    obtain ⟨i, hi, hj⟩ := mem_iUnion.mp hx
    have hn := h i (hi.trans (le_of_lt hM))
    refine ⟨(i, x - start m i), ⟨Nat.lt_succ_of_le hn, ?_⟩, Nat.add_sub_of_le hi⟩
    exact lt_of_lt_of_le (by omega) (hm hn)
  apply (ncard_le_ncard hs (hf.image e)).trans
  exact (ncard_image_le hf).trans_eq (by rw [ncard_prod, ncard_Iio_nat, ncard_Iio_nat])

private theorem zero (hm : Monotone m) (hp : ∀ n, 0 < m n) :
    IsDensityZero (blocks m) := by
  apply tendsto_order.mpr
  constructor
  · intro b hb
    exact Eventually.of_forall fun _ ↦ hb.trans_le (by positivity)
  intro b hb
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hb
  filter_upwards [eventually_ge_atTop (start m N)] with M hM
  have hf : {n | start m n ≤ M}.Finite := by
    refine (finite_Iic M).subset fun n hn ↦ ?_
    have h : n ≤ (n + 1) ^ 2 := by nlinarith
    exact (h.trans (Nat.le_mul_of_pos_right _ (hp n))).trans hn
  obtain ⟨n, hn, h⟩ := hf.isCompact.exists_isGreatest ⟨N, hM⟩
  have hNn : N ≤ n := h hM
  have hcount := count_le m hm (M := M) (n := n) (fun i hi ↦ h hi)
  have hprod : countBelow (blocks m) M * (N + 1) ≤ M := by
    refine (Nat.mul_le_mul hcount (Nat.add_le_add_right hNn 1)).trans (le_trans ?_ hn)
    unfold start
    exact le_of_eq (by ring)
  have hpN := hp N
  have hpos : 0 < M := lt_of_lt_of_le (by unfold start; positivity) hM
  refine lt_of_le_of_lt ?_ hN
  rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  exact_mod_cast hprod

private theorem count_ge (n : ℕ) :
    m n ≤ countBelow (blocks m) (start m n + m n) := by
  have hs : Ico (start m n) (start m n + m n) ⊆ blocks m ∩ Iio (start m n + m n) :=
    fun _ h ↦ ⟨mem_iUnion.mpr ⟨n, h⟩, h.2⟩
  simpa only [countBelow, ge_iff_le, ncard_Ico_nat,
      add_tsub_cancel_left] using ncard_le_ncard hs ((finite_Iio _).inter_of_right _)

end Blocks

open Blocks

theorem dominating_le_densityZeroCof : dominatingNumber ≤ densityZeroCof := by
  rw [densityZeroCof, Order.le_cof_iff]
  intro F hF
  have h (A : F) (n : ℕ) := A.val.property.eventually_lt_const
    (show (0 : ℝ) < 1 / (((n : ℝ) + 1) ^ 2 + 1) by positivity)
  choose f hf using fun A n ↦ eventually_atTop.mp (h A n)
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) mk_range_le
  intro g
  let m (n : ℕ) := (Finset.range (n + 1)).sup g + 1
  have hm : Monotone m := fun _ _ h ↦ Nat.succ_le_succ
    (Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ h)))
  have hp (n : ℕ) : 0 < m n := Nat.succ_pos _
  obtain ⟨A, ha, hsub⟩ := hF ⟨blocks m, Blocks.zero m hm hp⟩
  let a : F := ⟨A, ha⟩
  refine ⟨_, mem_range_self a, Eventually.of_forall fun n ↦ ?_⟩
  have hgn : g n ≤ m n :=
    (Finset.le_sup (f := g) (Finset.mem_range.mpr (Nat.lt_succ_self n))).trans
      (Nat.le_succ _)
  by_contra hn
  let M := start m n + m n
  have hl := (count_ge m n).trans (countBelow_mono hsub M)
  have hm' : m n ≤ M := Nat.le_add_left _ _
  have hM : 0 < M := (hp n).trans_le hm'
  have hh := hf a n M (le_trans (le_of_not_ge hn) (hgn.trans hm'))
  rw [div_lt_div_iff₀ (by positivity) (by positivity), one_mul] at hh
  have hh' : countBelow A.val M * ((n + 1) ^ 2 + 1) < M := by exact_mod_cast hh
  apply hh'.not_ge
  refine le_trans ?_ (Nat.mul_le_mul_right _ hl)
  unfold M start
  exact le_of_eq (by ring)

theorem aleph_one_le_densityZeroCof : ℵ₁ ≤ densityZeroCof :=
  aleph_one_le_iff.mpr (aleph0_lt_boundingNumber.trans_le
    (boundingNumber_le_dominatingNumber.trans dominating_le_densityZeroCof))

assert_standard_axioms dominating_le_densityZeroCof
assert_standard_axioms densityZeroCof_le_continuum

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_007

-- Source: TopologyByExample.Cardinals.StandardCountAppert
section _Consolidated_008

/-!
# Character of Appert space

Complementation reverses inclusion between exceptional neighbourhoods
and sets of density zero, up to adjoining or removing zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Appert

private def appertOpen (A : {s : Set ℕ // IsDensityZero s}) :=
  insert point (ofNat '' A.val)ᶜ

private theorem appertOpen_open (A) : IsOpen (appertOpen A) := by
  refine Appert.isOpen_iff.mpr fun _ ↦ A.property.mono ?_
  intro n hn
  by_contra hm
  exact hn (Or.inr fun h ↦ hm (ofNat_injective.mem_set_image.mp h))

theorem appert_character : character Appert = densityZeroCof := by
  have hk := aleph0_lt_aleph_one.le.trans aleph_one_le_densityZeroCof
  refine le_antisymm ((character_le_iff hk).mpr ?_) ?_
  · intro x
    by_cases he : x = point
    · subst x
      obtain ⟨F, hf, hc⟩ := Order.exists_cof_eq {A : Set ℕ // IsDensityZero A}
      refine ⟨appertOpen '' F, ?_, ?_, mk_image_le.trans_eq hc⟩
      · rintro _ ⟨A, -, rfl⟩
        exact ⟨appertOpen_open _, mem_insert _ _⟩
      intro U hu hx
      obtain ⟨A, ha, hs⟩ := hf ⟨(ofNat ⁻¹' U)ᶜ, Appert.isOpen_iff.mp hu hx⟩
      refine ⟨_, mem_image_of_mem _ ha, insert_subset hx ?_⟩
      intro y hy
      obtain ⟨n, rfl⟩ := exists_eq_ofNat y
      exact by_contra fun hn ↦ hy (mem_image_of_mem ofNat (hs hn))
    exact ⟨{{x}}, by simpa using Appert.isOpen_singleton_of_ne he,
      fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (aleph0_le_character Appert)).mp le_rfl point
  let f (b : B) : {A : Set ℕ // IsDensityZero A} :=
    ⟨(ofNat ⁻¹' b.val)ᶜ ∪ {0}, (Appert.isOpen_iff.mp
      (ho _ b.property).1 (ho _ b.property).2).union (.of_finite (finite_singleton 0))⟩
  refine le_trans (b := #(range f)) (Order.cof_le ?_) (mk_range_le.trans hb)
  intro A
  obtain ⟨V, hv, hs⟩ := hr _ (appertOpen_open A) (mem_insert _ _)
  refine ⟨_, mem_range_self ⟨V, hv⟩, ?_⟩
  intro n hn
  by_cases he : n = 0
  · exact Or.inr he
  exact Or.inl fun h ↦ (hs h).elim (ofNat_ne_point he)
    fun hm ↦ hm (mem_image_of_mem ofNat hn)

assert_standard_axioms appert_character

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_008

-- Source: TopologyByExample.Cardinals.StandardOrdinalFan
section _Consolidated_009

/-!
# Vaughan's space and its two-apex quotient

The ordinal fan has countable π-character. Each apex is approached along
one sequence of isolated points. At a limit column one can approach from
successor columns on the same row. Removing the other apex and each of
the countably many closed rows exhibits each apex as a Gδ point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Filter Order

namespace TopologyByExample.Cardinals.Standard

open VaughanSpace OrdinalFan

private def vaughanCode : VaughanSpace → OmegaOne × (ℕ ⊕ Bool)
  | pt a n => (a, .inl n)
  | tip a _ => (a, .inr (tipColour a))
  | top a _ c => (a, .inr c)

private theorem vaughanCode_injective : Function.Injective vaughanCode := by
  rintro (⟨a, m⟩ | ⟨a, h⟩ | ⟨a, h, c⟩) (⟨b, n⟩ | ⟨b, k⟩ | ⟨b, k, d⟩) he <;>
    simp only [vaughanCode, Prod.mk.injEq, Sum.inl.injEq, Sum.inr.injEq,
      reduceCtorEq, and_false] at he <;> grind

theorem mk_vaughan : #VaughanSpace = ℵ₁ := by
  refine le_antisymm ((mk_le_of_injective vaughanCode_injective).trans ?_) ?_
  · rw [mk_prod, lift_id, lift_id, mk_omegaOne]
    exact (mul_le_mul' le_rfl (mk_le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le)
  rw [← mk_omegaOne]
  exact mk_le_of_injective (f := fun a ↦ pt a 0) fun _ _ h ↦ congrArg rank h

theorem mk_ordinalFan : #OrdinalFan = ℵ₁ := by
  refine le_antisymm ((mk_le_of_surjective surjective_collapse).trans_eq mk_vaughan) ?_
  rw [← mk_omegaOne]
  exact mk_le_of_injective (f := fun a ↦ grid a 0) fun _ _ h ↦ (grid.inj h).1

private theorem open_grid {a : OmegaOne} (ha : ¬IsSuccLimit a) (n : ℕ) :
    IsOpen ({grid a n} : Set OrdinalFan) := by
  apply isOpen_coinduced.mpr
  have he : collapse ⁻¹' {grid a n} = {pt a n} := by
    ext x
    cases x <;> simp [collapse]
  rw [he, ← basic_pt_of_not_isSuccLimit ha n (⊥, 0)]
  exact isOpen_basic (isIndex_bot _ _)

theorem piCharacter_ordinalFan : piCharacter OrdinalFan ≤ ℵ₀ := by
  apply piCharacter_le_of_closure le_rfl
  rintro (⟨a, i⟩ | ⟨c⟩) hn
  · have ha : IsSuccLimit a := by_contra fun h ↦ hn (open_grid h i)
    let f (b : OmegaOne) := grid (succ b) i
    refine ⟨f '' Iio a, le_aleph0_iff_set_countable.mpr ((OmegaOne.countable_Iio a).image f),
      ?_, mem_closure_iff.mpr ?_⟩
    · rintro _ ⟨b, _, rfl⟩
      exact open_grid (not_isSuccLimit_succ b) i
    intro U hu hx
    obtain ⟨k, hk, hs⟩ := (hasBasis_nhds (pt a i)).mem_iff.mp
      ((hu.preimage continuous_collapse).mem_nhds (show pt a i ∈ collapse ⁻¹' U from hx))
    have h := hk.lt ha
    exact ⟨f k.1, hs (show pt (succ k.1) i ∈ basic (pt a i) k from
      ⟨_, rfl, fun _ ↦ ⟨lt_succ _, (ha.succ_lt h).le⟩, fun hn ↦ (hn ha).elim⟩),
      mem_image_of_mem f h⟩
  · obtain ⟨a, _, ha, rfl⟩ := exists_gt_tipColour ⊥ c
    refine ⟨range (grid a), le_aleph0_iff_set_countable.mpr (countable_range _), ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact open_grid ha n
    exact mem_closure_of_tendsto
      ((continuous_collapse.tendsto _).comp (tendsto_pt_tip a ha))
      (Eventually.of_forall fun n ↦ mem_range_self n)

private theorem open_row (a : OmegaOne) (i : ℕ) :
    IsOpen ((fun b ↦ grid b i) '' Iic a) := by
  apply isOpen_coinduced.mpr
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨b, hb, h⟩ := hx
  cases x with
  | tip | top => cases h
  | pt c j =>
    obtain ⟨rfl, rfl⟩ := grid.inj h
    refine (hasBasis_nhds _).mem_of_superset (isIndex_bot _ 0) fun y hy ↦ ?_
    obtain ⟨d, rfl⟩ := exists_pt_of_mem_basic_pt hy
    exact ⟨d, (rank_le_of_mem_basic hy).trans hb, rfl⟩

private theorem grid_gdelta (a : OmegaOne) (i : ℕ) : IsGδ ({grid a i} : Set OrdinalFan) := by
  let U := (fun b ↦ grid b i) '' Iic a
  have ho : IsOpen U := open_row a i
  have hc : (U \ {grid a i}).Countable :=
    ((OmegaOne.countable_Iic a).image (fun b ↦ grid b i)).mono sdiff_subset
  have he : U ∩ (U \ {grid a i})ᶜ = {grid a i} := by
    have hx : grid a i ∈ U := mem_image_of_mem _ (mem_Iic.mpr le_rfl)
    ext x
    simp only [mem_inter_iff, mem_compl_iff, Set.mem_sdiff, mem_singleton_iff]
    grind
  exact he ▸ ho.isGδ.inter hc.isGδ_compl

private theorem closed_row (i : ℕ) : IsClosed (range fun a ↦ grid a i) := by
  have he : (range fun a ↦ grid a i) = collapse '' (range fun a ↦ pt a i) :=
    range_comp collapse (fun a ↦ pt a i)
  rw [he]
  apply isClosedMap_collapse
  refine isClosed_of_forall fun y hy ↦ ?_
  obtain ⟨k, hk, hd⟩ := exists_basic_subset_ne_pt (i := i) (y := y)
    (fun a h ↦ hy ⟨a, h.symm⟩)
  exact ⟨k, hk, fun z hz ⟨a, h⟩ ↦ hd z hz a h.symm⟩

theorem pseudocharacter_ordinalFan : pseudocharacter OrdinalFan = ℵ₀ := by
  rw [pseudocharacter_eq_aleph0_iff]
  rintro (⟨a, i⟩ | ⟨c⟩)
  · exact grid_gdelta _ _
  have he : ({apex c} : Set OrdinalFan) =
      {apex (!c)}ᶜ ∩ ⋂ i : ℕ, (range fun a ↦ grid a i)ᶜ := by
    ext x
    cases x with
    | grid a i => simp only [mem_singleton_iff, reduceCtorEq, mem_inter_iff, mem_compl_iff,
        not_false_eq_true, mem_iInter, mem_range, grid.injEq, exists_eq_left, forall_eq, and_false]
    | apex b => cases c <;> cases b <;> simp
  rw [he]
  exact isClosed_singleton.isOpen_compl.isGδ.inter
    (IsGδ.iInter_of_isOpen fun i ↦ (closed_row i).isOpen_compl)

assert_standard_axioms mk_ordinalFan
assert_standard_axioms piCharacter_ordinalFan
assert_standard_axioms pseudocharacter_ordinalFan

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_009

-- Source: TopologyByExample.Cardinals.StandardFanFalse
section _Consolidated_010

/-!
# Column thresholds at the false apex

A neighbourhood contains a tail in every column of this colour. At a
limit rank, its thresholds must be bounded by the coherent function
on a final segment. Coherence extends this bound to the whole initial
segment with only finitely many exceptions. Conversely such thresholds
give an open neighbourhood by taking the indicated tails and the apex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology Order

namespace TopologyByExample.Cardinals.Standard.OrdinalFanOrder

open VaughanSpace OrdinalFan OmegaOne

/-- An apex and the column tails specified by a threshold. -/
def tails (g : Poset) : Set OrdinalFan :=
  {x | match x with
    | apex c => c = false
    | grid a n => ∃ h, g.val ⟨a, h⟩ ≤ n}

theorem tails_subset {g h : Poset} : tails h ⊆ tails g ↔ g ≤ h := by
  constructor
  · intro hs j
    obtain ⟨_, he⟩ := hs (show grid j.val (h.val j) ∈ tails h from ⟨j.property, le_rfl⟩)
    exact he
  · rintro hle (⟨a, n⟩ | ⟨c⟩) hx
    · obtain ⟨h, hn⟩ := hx
      exact ⟨h, (hle ⟨a, h⟩).trans hn⟩
    exact hx

theorem isOpen_tails (g : Poset) : IsOpen (tails g) := by
  apply isOpen_coinduced.mpr
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro (⟨a, i⟩ | ⟨a, ha⟩ | ⟨μ, hμ, c⟩) hx
  · obtain ⟨h, _⟩ := (show grid a i ∈ tails g from hx)
    refine (hasBasis_nhds _).mem_of_superset (isIndex_bot _ 0) ?_
    rw [basic_pt_of_not_isSuccLimit h.1]
    exact singleton_subset_iff.mpr hx
  · have h : tipColour a = false := hx
    let j : Column := ⟨a, ha, h⟩
    refine (hasBasis_nhds _).mem_of_superset (isIndex_bot _ (g.val j)) ?_
    rintro _ (rfl | ⟨n, rfl, hn⟩)
    · exact hx
    · exact ⟨j.property, hn⟩
  · change c = false at hx
    subst c
    obtain ⟨b, hb, hm⟩ := exists_lt_forall_le_of_finite hμ.bot_lt
      ((g.property μ).image Subtype.val) (by rintro _ ⟨j, hj, rfl⟩; exact hj.1)
    refine (hasBasis_nhds _).mem_of_superset (show IsIndex _ (b, 0) from Or.inr hb) ?_
    rintro (⟨a, n⟩ | ⟨a, ha⟩ | ⟨a, ha, c⟩) ⟨hl, hu, hc, _⟩
    · obtain ⟨ha, he, hn⟩ := colour_pt_eq_false_iff.mp hc
      let j : Column := ⟨a, ha, he⟩
      have hlt : a < μ := lt_of_le_of_ne hu (fun h ↦ ha (h.symm ▸ hμ))
      refine ⟨j.property, le_trans ?_ hn⟩
      exact not_lt.mp fun h ↦ hl.not_ge (hm a (mem_image_of_mem _
        (show j ∈ exceptions g.val μ from ⟨hlt, h⟩)))
    · exact hc
    · exact hc

private theorem finite_below (g : Column → ℕ) {b μ : OmegaOne} (h : b < μ)
    (hf : (exceptions g b).Finite) :
    {j : Column | j.val < b ∧ coherentSeq μ j.val < g j}.Finite := by
  refine (hf.union (smallChanges h)).subset fun j hj ↦ ?_
  by_cases he : coherentSeq μ j.val = coherentSeq b j.val
  · exact Or.inl ⟨hj.1, he ▸ hj.2⟩
  exact Or.inr ⟨hj.1, he⟩

private theorem finite_exceptions (g : Column → ℕ)
    (h : ∀ μ, IsSuccLimit μ → ∃ b < μ, ∃ n : ℕ,
      ∀ j : Column, b < j.val → j.val < μ → g j ≤ max n (coherentSeq μ j.val))
    (μ : OmegaOne) : (exceptions g μ).Finite := by
  induction μ using (wellFounded_lt : WellFounded (fun a b : OmegaOne ↦ a < b)).induction with
  | h μ ih =>
    rcases isMin_or_mem_range_succ_or_isSuccLimit μ with hm | ⟨b, rfl⟩ | hμ
    · exact finite_empty.subset fun _ hj ↦ (hm.not_lt hj.1).elim
    · have hf := finite_below g (lt_succ b) (ih b (lt_succ b))
      have ha : {j : Column | j.val = b}.Finite :=
        (finite_singleton b).preimage Subtype.val_injective.injOn
      refine (hf.union ha).subset fun j hj ↦ ?_
      rcases (le_of_lt_succ hj.1).eq_or_lt with he | hl
      · exact Or.inr he
      · exact Or.inl ⟨hl, hj.2⟩
    obtain ⟨b, hb, n, hn⟩ := h μ hμ
    have hl := hμ.succ_lt hb
    have hf := finite_below g hl (ih _ hl)
    have ha : {j : Column | j.val < μ ∧ coherentSeq μ j.val ≤ n}.Finite :=
      (finite_coherentSeq_le μ n).preimage Subtype.val_injective.injOn
    refine (hf.union ha).subset fun j hj ↦ ?_
    rcases lt_or_ge j.val (succ b) with h' | h'
    · exact Or.inl ⟨h', hj.2⟩
    have hle := hn j ((lt_succ b).trans_le h') hj.1
    have hgt := hj.2
    exact Or.inr ⟨hj.1, by omega⟩

theorem exists_tails_subset {U : Set OrdinalFan} (hu : IsOpen U) (hx : apex false ∈ U) :
    ∃ g : Poset, tails g ⊆ U := by
  have ho := hu.preimage continuous_collapse
  have hex (j : Column) : ∃ n, ∀ i ≥ n, grid j.val i ∈ U := by
    have h : tip j.val j.property.1 ∈ collapse ⁻¹' U := by
      simpa only [mem_preimage, collapse, j.property.2] using hx
    obtain ⟨k, _, hs⟩ := (hasBasis_nhds _).mem_iff.mp (ho.mem_nhds h)
    exact ⟨k.2, fun i hi ↦ hs (show pt j.val i ∈ basic (tip j.val j.property.1) k from
      Or.inr ⟨i, rfl, hi⟩)⟩
  classical
  let g (j : Column) := Nat.find (hex j)
  have hf (μ : OmegaOne) : (exceptions g μ).Finite := by
    refine finite_exceptions g ?_ μ
    intro a ha
    have h : top a ha false ∈ collapse ⁻¹' U := hx
    obtain ⟨k, hk, hs⟩ := (hasBasis_nhds _).mem_iff.mp (ho.mem_nhds h)
    refine ⟨k.1, hk.lt ha, k.2, fun j hl hu ↦ Nat.find_min' (hex j) ?_⟩
    intro i hi
    exact hs (show pt j.val i ∈ basic (top a ha false) k from
      ⟨hl, hu.le, colour_pt_eq_false_iff.mpr
        ⟨j.property.1, j.property.2, (le_max_right _ _).trans hi⟩, (le_max_left _ _).trans hi⟩)
  refine ⟨⟨g, hf⟩, ?_⟩
  rintro (⟨a, i⟩ | ⟨c⟩) hy
  · obtain ⟨h, hn⟩ := hy
    exact Nat.find_spec (hex ⟨a, h⟩) i hn
  · change c = false at hy
    exact hy.symm ▸ hx

/-- Taking a cofinal family of thresholds gives a local base and conversely. -/
theorem localCharacter_false : localCharacter OrdinalFan (apex false) = Order.cof Poset := by
  apply le_antisymm
  · obtain ⟨S, hs, he⟩ := Order.exists_cof_eq Poset
    refine (localCharacter_le_of_basis (B := tails '' S) ?_ ?_).trans
      (mk_image_le.trans_eq he)
    · rintro _ ⟨g, _, rfl⟩
      exact ⟨isOpen_tails g, rfl⟩
    intro U hu hx
    obtain ⟨g, hg⟩ := exists_tails_subset hu hx
    obtain ⟨t, ht, hgt⟩ := hs g
    exact ⟨tails t, mem_image_of_mem _ ht, (tails_subset.mpr hgt).trans hg⟩
  obtain ⟨B, ho, hr, hb⟩ := exists_nhds_basis_mk_eq_localCharacter (apex false)
  choose f hf using fun b : B ↦
    exists_tails_subset (ho _ b.property).1 (ho _ b.property).2
  refine (Order.cof_le (s := range f) ?_).trans (mk_range_le.trans_eq hb)
  intro g
  obtain ⟨b, h, hs⟩ := hr _ (isOpen_tails g) rfl
  exact ⟨_, mem_range_self (⟨b, h⟩ : B), tails_subset.mp ((hf ⟨b, h⟩).trans hs)⟩

assert_standard_axioms localCharacter_false

end TopologyByExample.Cardinals.Standard.OrdinalFanOrder

end
end _Consolidated_010

-- Source: TopologyByExample.Cardinals.StandardFanTrue
section _Consolidated_011

/-!
# Character and weight of the ordinal fan

At the true apex each neighbourhood covers a final rectangle of the grid.
Otherwise arbitrarily high rows would omit unbounded sets of ranks.
A simultaneous limit of those ranks would give arbitrarily high omissions
on a true column. The bounded part of the fibre is compact, so a finite
union of members of a fixed base suffices there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Order

namespace TopologyByExample.Cardinals.Standard

namespace OrdinalFanOrder

open VaughanSpace OrdinalFan OmegaOne

/-- Countably many unbounded sets approach a common countable limit from below. -/
private theorem common_limit (A : ℕ → Set OmegaOne) (ha : ∀ i, ¬ BddAbove (A i)) :
    ∃ μ, IsSuccLimit μ ∧ ∀ i, ∀ b < μ, ∃ a ∈ A i, b < a ∧ a < μ := by
  choose f hf using fun i ↦ not_bddAbove_iff.mp (ha i)
  have step (n : ℕ) (x : OmegaOne) : ∃ y : OmegaOne, x < y ∧ ∀ i ≤ n, f i x ≤ y := by
    obtain ⟨y, hy⟩ := bddAbove_of_countable
      ((to_countable (Iic n)).image (fun i ↦ f i x))
    have h (i) (hi : i ≤ n) : f i x ≤ y := hy (mem_image_of_mem _ hi)
    exact ⟨y, (hf n x).2.trans_le (h n le_rfl), h⟩
  choose g hg h' using step
  let t (n : ℕ) : OmegaOne := Nat.rec ⊥ g n
  have hm : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ hg n (t n)
  let μ := ⨆ n, t n
  have hle (n : ℕ) : t n ≤ μ := le_ciSup (bddAbove_of_countable (countable_range _)) n
  have hlt (n : ℕ) : t n < μ := (hm n.lt_succ_self).trans_le (hle (n + 1))
  refine ⟨μ, ⟨not_isMin_of_lt (hlt 0), isSuccPrelimit_iff_succ_lt.mpr ?_⟩, ?_⟩
  · intro b hb
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hb
    exact (succ_le_of_lt hn).trans_lt (hlt n)
  intro i b hb
  obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hb
  let m := max i n
  exact ⟨f i (t m), (hf _ _).1, (hn.trans_le (hm.monotone (le_max_right i n))).trans
    (hf i (t m)).2, (h' m (t m) i (le_max_left _ _)).trans_lt (hlt (m + 1))⟩

/-- Neighbourhoods of the true apex contain a final rectangle. -/
theorem final_rectangle {U : Set OrdinalFan} (hu : IsOpen U) (hx : apex true ∈ U) :
    ∃ b : OmegaOne, ∃ n : ℕ, ∀ a > b, ∀ i ≥ n, grid a i ∈ U := by
  let A (i : ℕ) := {a : OmegaOne | grid a i ∉ U}
  suffices ∃ n, ∀ i ≥ n, BddAbove (A i) by
    obtain ⟨n, hn⟩ := this
    choose d hd using fun i : Ici n ↦ hn i.val i.property
    obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range d)
    exact ⟨b, n, fun a ha i hi ↦ by_contra fun h ↦
      ha.not_ge ((hd (⟨i, hi⟩ : Ici n) h).trans (hb (mem_range_self _)))⟩
  by_contra! h
  choose r hr hb using h
  obtain ⟨μ, hμ, hl⟩ := common_limit (A ∘ r) hb
  have ho := hu.preimage continuous_collapse
  obtain ⟨k, hk, hs⟩ := (hasBasis_nhds _).mem_iff.mp
    (ho.mem_nhds (show top μ hμ true ∈ collapse ⁻¹' U from hx))
  let i := r k.2
  have hm : pt μ i ∈ collapse ⁻¹' U :=
    hs ⟨hk.lt hμ, le_rfl, colour_pt_of_isSuccLimit hμ, hr k.2⟩
  obtain ⟨l, h, hs⟩ := (hasBasis_nhds _).mem_iff.mp (ho.mem_nhds hm)
  obtain ⟨a, ha, h₁, h₂⟩ := hl k.2 l.1 (h.lt hμ)
  exact ha (hs (show pt a i ∈ basic (pt μ i) l from
    ⟨a, rfl, fun _ ↦ ⟨h₁, h₂.le⟩, fun hn ↦ (hn hμ).elim⟩))

private def finalPart (b : OmegaOne) (n : ℕ) : Set VaughanSpace :=
  {x | b < rank x} ∩ {x | OffStrip n x} ∩ {x | IsExtra false x}ᶜ

private theorem open_finalPart (b : OmegaOne) (n : ℕ) : IsOpen (finalPart b n) := by
  have ho : IsOpen {x | b < rank x} := by
    have he : {x | b < rank x} = {x | rank x ≤ b}ᶜ := by ext; simp only [mem_ofPred_eq,
        mem_compl_iff, not_le]
    rw [he]
    exact (isClosed_setOf_rank_le b).isOpen_compl
  refine (ho.inter (isOpen_iff_mem_nhds.mpr ?_)).inter (isClosed_setOf_isExtra _).isOpen_compl
  intro x hx
  exact (hasBasis_nhds _).mem_of_superset (isIndex_bot _ n)
    (fun _ h ↦ offStrip_of_mem_basic hx h)

private theorem cover_finalPart {U : Set OrdinalFan} (hx : apex true ∈ U)
    {b : OmegaOne} {n : ℕ} (h : ∀ a > b, ∀ i ≥ n, grid a i ∈ U) :
    finalPart b n ⊆ collapse ⁻¹' U := by
  rintro (⟨a, i⟩ | ⟨a, ha⟩ | ⟨a, ha, c⟩) ⟨⟨hb, hn⟩, he⟩
  · exact h a hb i hn
  · change tipColour a ≠ false at he
    simpa only [mem_preimage, collapse, Bool.eq_true_of_not_eq_false he] using hx
  · change c ≠ false at he
    simpa only [Bool.eq_true_of_not_eq_false he, mem_preimage, collapse] using hx

private theorem fibre_apex (x : VaughanSpace) : collapse x = apex true ↔ IsExtra true x := by
  cases x <;> simp [collapse, IsExtra]

private theorem small_basis : ∃ B : Set (Set VaughanSpace), IsTopologicalBasis B ∧ #B ≤ ℵ₁ :=
  (weight_le_iff aleph0_lt_aleph_one.le).mp (weight_le_of_card_character
    ((card_le_iff aleph0_lt_aleph_one.le).mpr mk_vaughan.le)
    ((character_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))

private theorem local_le_of_fibre {x : OrdinalFan} (D : Set (Set VaughanSpace))
    (hd : #D ≤ ℵ₁) (h : ∀ U : Set OrdinalFan, IsOpen U → x ∈ U →
      ∃ V ∈ D, IsOpen V ∧ collapse ⁻¹' {x} ⊆ V ∧ V ⊆ collapse ⁻¹' U) :
    localCharacter OrdinalFan x ≤ ℵ₁ := by
  let C := {V ∈ D | IsOpen V ∧ collapse ⁻¹' {x} ⊆ V}
  let q (V : Set VaughanSpace) := (collapse '' Vᶜ)ᶜ
  refine (localCharacter_le_of_basis (B := q '' C) ?_ ?_).trans
    (mk_image_le.trans ((mk_le_mk_of_subset (show C ⊆ D from fun _ h ↦ h.1)).trans hd))
  · rintro _ ⟨V, h, rfl⟩
    refine ⟨(isClosedMap_collapse _ h.2.1.isClosed_compl).isOpen_compl, ?_⟩
    rintro ⟨y, hy, he⟩
    exact hy (h.2.2 he)
  · intro U hu hx
    obtain ⟨V, hv, ho, hs, he⟩ := h U hu hx
    refine ⟨q V, mem_image_of_mem _ (show V ∈ C from ⟨hv, ho, hs⟩), ?_⟩
    intro y hy
    obtain ⟨z, rfl⟩ := surjective_collapse y
    exact he (by_contra fun hz ↦ hy ⟨z, hz, rfl⟩)

theorem localCharacter_grid (a : OmegaOne) (i : ℕ) :
    localCharacter OrdinalFan (grid a i) ≤ ℵ₁ := by
  obtain ⟨B, hb, hs⟩ := small_basis
  refine local_le_of_fibre B hs fun U hu hx ↦ ?_
  obtain ⟨V, hv, h, hV⟩ := hb.exists_subset_of_mem_open
    (show pt a i ∈ collapse ⁻¹' U from hx) (hu.preimage continuous_collapse)
  refine ⟨V, hv, hb.isOpen hv, ?_, hV⟩
  have he : collapse ⁻¹' {grid a i} = {pt a i} := by
    ext x
    cases x <;> simp [collapse]
  rwa [he, singleton_subset_iff]

theorem localCharacter_true : localCharacter OrdinalFan (apex true) ≤ ℵ₁ := by
  classical
  obtain ⟨B, hb, hs⟩ := small_basis
  let Y (p : OmegaOne × ℕ × Finset B) : Set VaughanSpace :=
    finalPart p.1 p.2.1 ∪ ⋃ j ∈ p.2.2, j.val
  refine local_le_of_fibre (range Y) (mk_range_le.trans ?_) ?_
  · have hf : #(Finset B) ≤ ℵ₁ := by
      cases finite_or_infinite B with
      | inl h => exact mk_le_aleph0.trans aleph0_lt_aleph_one.le
      | inr h => exact (mk_finset_of_infinite B).trans_le hs
    simp only [mk_prod, lift_id, mk_omegaOne, mk_nat]
    exact (mul_le_mul' le_rfl ((mul_le_mul' aleph0_lt_aleph_one.le hf).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le))).trans_eq (mul_eq_self aleph0_lt_aleph_one.le)
  intro U hu hx
  obtain ⟨b, n, hr⟩ := final_rectangle hu hx
  let S := {j : B | j.val ⊆ collapse ⁻¹' U}
  have hc := (isCompact_setOf_rank_le b).inter_right (isClosed_setOf_isExtra true)
  obtain ⟨F, hF, hf, hc⟩ := hc.elim_finite_subcover_image (b := S) (c := Subtype.val)
    (fun j _ ↦ hb.isOpen j.property) (by
      intro z hz
      obtain ⟨V, hv, h, hV⟩ := hb.exists_subset_of_mem_open
        (show z ∈ collapse ⁻¹' U from
          show collapse z ∈ U by rw [(fibre_apex z).mpr hz.2]; exact hx)
        (hu.preimage continuous_collapse)
      exact mem_iUnion₂.mpr ⟨⟨V, hv⟩, hV, h⟩)
  refine ⟨Y (b, n, hf.toFinset), mem_range_self _, (open_finalPart b n).union
    (isOpen_biUnion fun j _ ↦ hb.isOpen j.property), ?_, ?_⟩
  · intro z hz
    have he := (fibre_apex z).mp hz
    rcases le_or_gt (rank z) b with h | h
    · obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (hc ⟨h, he⟩)
      exact Or.inr (mem_iUnion₂.mpr ⟨j, hf.mem_toFinset.mpr hj, h⟩)
    refine Or.inl ⟨⟨h, ?_⟩, fun h' ↦ disjoint_left.mp disjoint_setOf_isExtra he h'⟩
    change OffStrip n z
    cases z with
    | pt => exact he.elim
    | tip | top => trivial
  · exact union_subset (cover_finalPart hx hr) (iUnion₂_subset fun j hj ↦
      hF (hf.mem_toFinset.mp hj))

end OrdinalFanOrder

open OrdinalFanOrder

/-- The threshold cofinality exactly measures character. -/
theorem character_ordinalFan : character OrdinalFan = ordinalFanCof := by
  rw [ordinalFanCof_eq]
  refine le_antisymm (max_le (aleph0_lt_aleph_one.le.trans uncountable_cof)
    (ciSup_le' ?_)) (localCharacter_false.ge.trans (localCharacter_le_character _))
  rintro (⟨a, i⟩ | ⟨c⟩)
  · exact (localCharacter_grid _ _).trans uncountable_cof
  cases c
  · exact localCharacter_false.le
  · exact localCharacter_true.trans uncountable_cof

/-- The space has only ℵ₁ points, so weight agrees with character. -/
theorem weight_ordinalFan : weight OrdinalFan = ordinalFanCof :=
  le_antisymm (weight_le_of_card_character
    ((card_le_iff (aleph0_lt_aleph_one.le.trans aleph_one_le_ordinalFanCof)).mpr
      (mk_ordinalFan.trans_le aleph_one_le_ordinalFanCof)) character_ordinalFan.le)
    (character_ordinalFan.ge.trans (character_le_weight _))

assert_standard_axioms character_ordinalFan
assert_standard_axioms weight_ordinalFan

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_011

-- Source: TopologyByExample.Cardinals.StandardRays
section _Consolidated_012

/-!
# Cofinite rays and a reversed tail

In the cofinite left rays an infinite bounded set is dense above its bound.
In the cofinite right rays any nonempty open has countable complement.
Adding a reversed copy of the natural numbers above the closed ordinal
interval gives a countable local π-base at its last ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals.Standard

/-- An infinite subspace has a countable initial segment with infinitely many points,
and this segment is dense in the whole subspace. -/
theorem hereditaryDensity_cofiniteLeft :
    hereditaryDensity CofiniteLeftRayOmegaOne = ℵ₀ := by
  refine le_antisymm ((hereditaryDensity_le_iff le_rfl).mpr ?_) (aleph0_le_hereditaryDensity _)
  intro S
  by_cases hs : S.Finite
  · exact (density_le_card _).trans ((card_le_iff le_rfl).mpr
      (le_aleph0_iff_set_countable.mpr hs.countable))
  obtain ⟨T, ht, htc, hti⟩ := Set.Infinite.exists_subset_countable_infinite hs
  obtain ⟨b, hb⟩ : BddAbove T := OmegaOne.bddAbove_of_countable htc
  let D : Set S := Subtype.val ⁻¹' Iic b
  refine (density_le_iff le_rfl).mpr ⟨D, ?_, le_aleph0_iff_set_countable.mpr ?_⟩
  · intro x
    by_cases hx : x.val ≤ b
    · exact subset_closure hx
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    refine CofiniteLeftRayOmegaOne.mem_closure_of_infinite (hti.mono ?_)
    intro y hy
    exact ⟨⟨⟨y, ht hy⟩, hb hy, rfl⟩, (hb hy).trans (le_of_not_ge hx)⟩
  · have hc : (Iic b).Countable := OmegaOne.countable_Iic b
    exact hc.preimage Subtype.val_injective

section Right

open CofiniteRightRayOmegaOnePlusOne

/-- There are only ℵ₁ possible finite sets of exceptions. -/
theorem weight_cofiniteRight : weight CofiniteRightRayOmegaOnePlusOne ≤ ℵ₁ := by
  classical
  let f (p : OmegaOne × Finset CofiniteRightRayOmegaOnePlusOne) :=
    Ici (point p.1) \ (p.2 : Set CofiniteRightRayOmegaOnePlusOne)
  have hi : basis ⊆ range f := by
    rintro _ ⟨a, F, hf, rfl⟩
    exact ⟨(a, hf.toFinset), by simp only [Finite.coe_toFinset, f]⟩
  refine (weight_le_iff aleph0_lt_aleph_one.le).mpr
    ⟨_, isTopologicalBasis, (mk_le_mk_of_subset hi).trans (mk_range_le.trans ?_)⟩
  rw [mk_prod, lift_id, lift_id, mk_omegaOne]
  have : Infinite CofiniteRightRayOmegaOnePlusOne :=
    aleph0_le_mk_iff.mp (cardinality.symm ▸ aleph0_lt_aleph_one.le)
  rw [mk_finset_of_infinite, cardinality, mul_eq_self aleph0_lt_aleph_one.le]

/-- Nonempty opens contain all but countably many points. -/
theorem piCharacter_cofiniteRight : ℵ₁ ≤ piCharacter CofiniteRightRayOmegaOnePlusOne := by
  rw [← cardinality]
  apply mk_le_piCharacter ⊤
  intro U ho hu
  obtain ⟨a, ha⟩ := contains_tail ho hu
  refine (((OmegaOne.countable_Iic a).image point).union (countable_singleton ⊤)).mono ?_
  intro x hx
  by_cases he : x = ⊤
  · exact Or.inr he
  obtain ⟨b, hb⟩ := WithTop.ne_top_iff_exists.mp
    (show (x : WithTop OmegaOne) ≠ ⊤ from he)
  have he' : point b = x := hb
  exact Or.inl ⟨b, le_of_not_ge fun h ↦ hx (he' ▸ ha _ h), he'⟩

end Right

section Reverse

open OmegaOnePlusOnePlusReverseOmega

/-- An open countable neighbourhood in a scattered space supplies countably
many isolated points accumulating at its centre. -/
theorem isolated_of_countable_open {X : Type} [TopologicalSpace X] (hs : ScatteredSpace X)
    {x : X} {U : Set X} (ho : IsOpen U) (hu : U.Countable) (hx : x ∈ U) :
    ∃ D : Set X, #D ≤ ℵ₀ ∧ (∀ d ∈ D, IsOpen ({d} : Set X)) ∧ x ∈ closure D := by
  refine ⟨{d ∈ U | IsOpen ({d} : Set X)}, le_aleph0_iff_set_countable.mpr
    (hu.mono fun _ h ↦ h.1), fun _ h ↦ h.2, mem_closure_iff.mpr ?_⟩
  intro V hv hxv
  obtain ⟨d, hd, W, hw, he⟩ := scatteredSpace_iff_exists_isolated.mp hs (V ∩ U)
    ⟨x, hxv, hx⟩
  refine ⟨d, hd.1, hd.2, (isOpen_singleton_iff_nhds_eq_pure _).mpr ?_⟩
  exact le_antisymm (le_pure_iff.mpr (mem_of_superset
    (inter_mem hw ((hv.inter ho).mem_nhds hd)) he)) (pure_le_nhds d)

/-- The reversed tail provides the isolated points at the exceptional limit. -/
theorem piCharacter_reverseOmega : piCharacter OmegaOnePlusOnePlusReverseOmega = ℵ₀ := by
  refine le_antisymm (piCharacter_le_of_closure le_rfl ?_) (aleph0_le_piCharacter _)
  intro x hx
  rcases eq_ofTop_or_eq_ofNat x with ⟨a, rfl⟩ | ⟨n, rfl⟩
  · cases a using WithTop.recTopCoe with
    | top =>
      refine ⟨range ofNat, le_aleph0_iff_set_countable.mpr (countable_range _), ?_,
        mem_closure_of_tendsto tendsto_ofNat (Eventually.of_forall fun _ ↦ mem_range_self _)⟩
      rintro _ ⟨n, rfl⟩
      exact isOpen_singleton_ofNat n
    | coe a =>
      refine isolated_of_countable_open scatteredSpace (isOpen_Iic_ofTop_coe a) ?_
        (mem_Iic.mpr le_rfl)
      refine ((OmegaOne.countable_Iic a).image fun b ↦ ofTop (b : WithTop OmegaOne)).mono ?_
      intro y hy
      rcases eq_ofTop_or_eq_ofNat y with ⟨b, rfl⟩ | ⟨n, rfl⟩
      · cases b using WithTop.recTopCoe with
        | top => exact (WithTop.coe_ne_top (top_le_iff.mp (ofTop_le_ofTop.mp hy))).elim
        | coe b => exact ⟨b, WithTop.coe_le_coe.mp (ofTop_le_ofTop.mp hy), rfl⟩
      · exact (not_ofNat_le_ofTop hy).elim
  · exact (hx (isOpen_singleton_ofNat n)).elim

/-- The complete order is compact, so its cardinality bounds its weight. -/
theorem weight_reverseOmega : weight OmegaOnePlusOnePlusReverseOmega ≤ ℵ₁ := by
  obtain ⟨o, ho⟩ := exists_completeLinearOrder_orderTopology
  let := o
  have : CompactSpace OmegaOnePlusOnePlusReverseOmega := inferInstance
  exact (weight_le_networkWeight_of_compact _).trans ((networkWeight_le_card _).trans
    ((card_le_iff aleph0_lt_aleph_one.le).mpr OrdinalCardinalities.reverseOmega.le))

end Reverse

assert_standard_axioms hereditaryDensity_cofiniteLeft
assert_standard_axioms weight_cofiniteRight
assert_standard_axioms piCharacter_cofiniteRight
assert_standard_axioms piCharacter_reverseOmega
assert_standard_axioms weight_reverseOmega

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_012

-- Source: TopologyByExample.Cardinals.StandardStoneBaire
section _Consolidated_013

/-!
# Attaching Baire space to the chosen free ultrafilter

Basic neighbourhoods on Baire space are accompanied by an ultrafilter
member. For a network, one can keep the two families separate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter TopologicalSpace UltrafilterBaireExtension

private theorem trace (U : Set UltrafilterBaireExtension) (ho : IsOpen U)
    (hn : U.Nonempty) : nat ⁻¹' U ∈ hyperfilter ℕ :=
  (ho.resolve_left hn.ne_empty).1

private def joinOpen (A : Set ℕ) (V : Set (ℕ → ℕ)) := nat '' A ∪ seq '' V

private theorem isOpen_joinOpen {A : Set ℕ} (ha : A ∈ hyperfilter ℕ)
    {V : Set (ℕ → ℕ)} (hv : IsOpen V) : IsOpen (joinOpen A V) := by
  refine Or.inr ⟨mem_of_superset ha fun n hn ↦ Or.inl (mem_image_of_mem nat hn), ?_⟩
  have he : UltrafilterBaireExtension.seq ⁻¹' joinOpen A V = V := by ext; simp only [joinOpen,
      preimage_union, mem_union, mem_preimage, mem_image, reduceCtorEq, and_false, exists_const,
      seq.injEq, exists_eq_right, false_or]
  rwa [he]

private theorem open_nat (A : Set ℕ) (ha : A ∈ hyperfilter ℕ) : IsOpen (nat '' A) := by
  simpa only [joinOpen, image_empty, empty_subset,
      sup_of_le_left] using isOpen_joinOpen ha (isOpen_empty (X := ℕ → ℕ))

theorem ultraBaire_size : #UltrafilterBaireExtension = 𝔠 := by
  have he : #(ℕ → ℕ) = 𝔠 := by
    rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
  refine le_antisymm ?_ (he.ge.trans (mk_le_of_injective seq_injective))
  have hs : Set.univ ⊆ range nat ∪ range seq := by
    rintro (n | x) _
    exacts [Or.inl (mem_range_self n), Or.inr (mem_range_self x)]
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hs).trans ((mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans (mk_nat.trans_le aleph0_le_continuum))
      (mk_range_le.trans_eq he)).trans_eq (add_eq_self aleph0_le_continuum)))

theorem ultraBaire_piCharacter : hyperCharacter ≤ piCharacter UltrafilterBaireExtension :=
  ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite nat_injective open_nat
    (fun U ho hn _ ↦ trace U ho hn)

private theorem baire_basis :
    ∃ B : Set (Set (ℕ → ℕ)), IsTopologicalBasis B ∧ #B ≤ ℵ₀ :=
  (weight_le_iff le_rfl).mp (weight_eq_aleph0_iff.mpr inferInstance).le

theorem ultraBaire_networkWeight : networkWeight UltrafilterBaireExtension ≤ ℵ₀ := by
  obtain ⟨B, hb, hc⟩ := baire_basis
  let N := range (fun n ↦ ({nat n} : Set UltrafilterBaireExtension)) ∪ Set.image seq '' B
  refine (networkWeight_le_iff le_rfl).mpr
    ⟨N, ?_, le_aleph0_iff_set_countable.mpr ((countable_range _).union
      ((le_aleph0_iff_set_countable.mp hc).image _))⟩
  rintro (n | x) U ho hx
  · exact ⟨_, Or.inl (mem_range_self n), mem_singleton _, singleton_subset_iff.mpr hx⟩
  obtain ⟨V, hv, hm, hs⟩ := hb.exists_subset_of_mem_open
    (show x ∈ UltrafilterBaireExtension.seq ⁻¹' U from hx)
        (ho.resolve_left (nonempty_of_mem hx).ne_empty).2
  exact ⟨_, Or.inr (mem_image_of_mem _ hv), mem_image_of_mem _ hm, image_subset_iff.mpr hs⟩

theorem ultraBaire_weight : weight UltrafilterBaireExtension ≤ hyperCharacter := by
  have hk := aleph0_le_hyperCharacter
  obtain ⟨B, hb, hc⟩ := baire_basis
  obtain ⟨C, hm, hr, hd⟩ := (ultraCharacter_le_iff (hyperfilter ℕ)).mp (le_refl hyperCharacter)
  let W := fun p : (ℕ × C) × (insert (∅ : Set (ℕ → ℕ)) B : Set (Set (ℕ → ℕ))) ↦
    joinOpen (insert p.1.1 p.1.2.val) p.2.val
  refine (weight_le_iff hk).mpr ⟨range W, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    mk_range_le.trans ?_⟩
  · rintro _ ⟨⟨⟨n, b⟩, ⟨V, hV⟩⟩, rfl⟩
    apply isOpen_joinOpen (mem_of_superset (hm _ b.property) (subset_insert n _))
    exact hV.elim (fun h ↦ h.symm ▸ isOpen_empty) (fun h ↦ hb.isOpen h)
  · intro x U hx ho
    have hu := trace U ho ⟨x, hx⟩
    obtain ⟨A, ha, hs⟩ := hr _ hu
    cases x with
    | nat n =>
      refine ⟨_, mem_range_self ((n, (⟨A, ha⟩ : C)), ⟨∅, mem_insert _ _⟩),
        Or.inl (mem_image_of_mem _ (mem_insert _ _)), ?_⟩
      exact union_subset (image_subset_iff.mpr (insert_subset hx hs)) (by simp)
    | seq y =>
      obtain ⟨V, hV, hy, hv⟩ := hb.exists_subset_of_mem_open
        (show y ∈ UltrafilterBaireExtension.seq ⁻¹' U from hx)
        (ho.resolve_left (nonempty_of_mem hx).ne_empty).2
      obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem hu
      refine ⟨_, mem_range_self ((n, (⟨A, ha⟩ : C)), ⟨V, mem_insert_of_mem _ hV⟩),
        Or.inr (mem_image_of_mem _ hy), ?_⟩
      exact union_subset (image_subset_iff.mpr (insert_subset hn hs)) (image_subset_iff.mpr hv)
  simp only [mk_prod, lift_id]
  have he := le_aleph0_iff_set_countable.mpr
    ((le_aleph0_iff_set_countable.mp hc).insert (∅ : Set (ℕ → ℕ)))
  exact (mul_le_mul' ((mul_le_mul' (mk_nat.trans_le hk) hd).trans_eq (mul_eq_self hk))
    (he.trans hk)).trans_eq (mul_eq_self hk)

theorem ultraBaire_pseudocharacter : pseudocharacter UltrafilterBaireExtension ≤ ℵ₀ := by
  rw [pseudocharacter_le_iff le_rfl]
  intro x
  let T (i : ℕ) := ({i}ᶜ : Set ℕ)
  have ht (i : ℕ) : T i ∈ hyperfilter ℕ :=
    hyperfilter_le_cofinite (finite_singleton i).compl_mem_cofinite
  cases x with
  | nat n =>
    let V := fun i ↦ nat '' insert n (T i)
    refine ⟨range V, ?_, ?_, mk_range_le.trans_eq mk_nat⟩
    · rintro _ ⟨i, rfl⟩
      exact open_nat _ (mem_of_superset (ht i) (subset_insert _ _))
    rw [sInter_range]
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr
      (mem_iInter.mpr fun i ↦ mem_image_of_mem _ (mem_insert _ _)))
    rintro (m | f) h
    · simpa [V, T] using mem_iInter.mp h m
    simpa [V] using mem_iInter.mp h 0
  | seq f =>
    let V := fun i ↦ joinOpen (T i) {g | g i = f i}
    refine ⟨range V, ?_, ?_, mk_range_le.trans_eq mk_nat⟩
    · rintro _ ⟨i, rfl⟩
      exact isOpen_joinOpen (ht i)
        ((isOpen_discrete ({f i} : Set ℕ)).preimage (continuous_apply (A := fun _ : ℕ ↦ ℕ) i))
    rw [sInter_range]
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr
      (mem_iInter.mpr fun i ↦ Or.inr (mem_image_of_mem _ rfl)))
    rintro (m | g) h
    · simpa [V, T, joinOpen] using mem_iInter.mp h m
    exact congrArg UltrafilterBaireExtension.seq
      (funext fun i ↦ by simpa [V, joinOpen] using mem_iInter.mp h i)

assert_standard_axioms ultraBaire_weight
assert_standard_axioms ultraBaire_networkWeight
assert_standard_axioms ultraBaire_pseudocharacter

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_013

-- Source: TopologyByExample.Cardinals.StandardStoneDoubleUniform
section _Consolidated_014

/-!
# Uniform ultrafilter doubled Cantor space

Separating the two copies of the same Cantor point forces a large
basis even when the attached ultrafilter has small character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UniformUltrafilterDoubledCantor

/-- The two Cantor layers over the uniform ultrafilter space. -/
def uniformDoubleDiagram :
    Doubled.Diagram UniformUltrafilterDoubledCantor UniformUltrafilterOmegaOne F where
  d := core
  b := base
  t := dup
  R := ∅
  small := countable_empty
  extra := by simp only [mem_empty_iff_false, IsEmpty.forall_iff, implies_true]
  cover := by rintro (x | x | x) <;> simp
  hi := fun _ _ h ↦ core.inj h
  bi := fun _ _ h ↦ base.inj h
  ti := fun _ _ h ↦ dup.inj h
  ne := by simp only [ne_eq, reduceCtorEq, not_false_eq_true, implies_true]
  open_d := by
    intro A ha
    have hb : base ⁻¹' (core '' A) = ∅ := by ext; simp only [mem_preimage, mem_image, reduceCtorEq,
        and_false, exists_const, mem_empty_iff_false]
    refine ⟨fun _ ↦ mem_of_superset ha (subset_preimage_image _ _),
      ?_, by simp⟩
    rw [hb]
    exact isOpen_empty
  mem_d := fun _ ho ↦ ho.1
  open_b := by
    intro W hw
    refine ⟨by simp,  ?_, by simp⟩
    rwa [preimage_image_eq _ (fun _ _ h ↦ base.inj h)]
  cont_b := continuous_def.mpr fun _ ho ↦ ho.2.1
  mem_t := by
    intro U hu z hz
    obtain ⟨V, hv, hm, ht, hb, hf⟩ := hu.2.2 z hz
    exact ⟨V, hv, hm, image_subset_iff.mpr (fun _ h ↦ ht _ h),
      image_subset_iff.mpr (fun _ h ↦ hb _ h.1 h.2), hf⟩
  open_t := by
    intro A ha V hv z
    let U := core '' A ∪ dup '' V ∪ base '' (V \ {z})
    have hm : core ⁻¹' U ∈ F :=
      mem_of_superset ha fun _ h ↦ Or.inl (Or.inl (mem_image_of_mem _ h))
    have hb : base ⁻¹' U = V \ {z} := by ext; simp only [preimage_union, mem_union, mem_preimage,
        mem_image, reduceCtorEq, and_false, exists_const, or_self, Set.mem_sdiff,
        mem_singleton_iff, base.injEq, exists_eq_right, false_or, U]
    refine ⟨fun _ ↦ hm,  ?_, ?_⟩
    · change IsOpen (base ⁻¹' U)
      rw [hb]
      exact hv.sdiff isClosed_singleton
    intro y hy
    have hyV : y ∈ V := by simpa only [mem_union, mem_image, reduceCtorEq, and_false, exists_const,
        dup.injEq, exists_eq_right, false_or, Set.mem_sdiff, mem_singleton_iff, or_false] using hy
    by_cases he : y = z
    · subst y
      exact ⟨V, hv, hyV, fun _ h ↦ Or.inl (Or.inr (mem_image_of_mem _ h)),
        fun _ h hn ↦ Or.inr (mem_image_of_mem _ ⟨h, hn⟩), hm⟩
    exact ⟨V \ {z}, hv.sdiff isClosed_singleton, ⟨hyV, he⟩,
      fun _ h ↦ Or.inl (Or.inr (mem_image_of_mem _ h.1)),
      fun _ h _ ↦ Or.inr (mem_image_of_mem _ h), hm⟩

theorem uniformDouble_size : #UniformUltrafilterDoubledCantor = 𝔠 :=
  uniformDoubleDiagram.size (uniform_size.trans_le aleph_one_le_continuum)

theorem uniformDouble_networkWeight : networkWeight UniformUltrafilterDoubledCantor ≤ ℵ₁ := by
  rw [← uniform_size]
  exact uniformDoubleDiagram.networkWeight (uniform_size.ge.trans' aleph0_lt_aleph_one.le)

theorem uniformDouble_piCharacter :
    uniformCharacter ≤ piCharacter UniformUltrafilterDoubledCantor :=
  uniformDoubleDiagram.piCharacter (fun _ h ↦
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl (mem_cofinite.mp h).countable)

theorem uniformDouble_character :
    character UniformUltrafilterDoubledCantor ≤ uniformCharacter :=
  uniformDoubleDiagram.character (aleph0_lt_aleph_one.le.trans Layer.uniform_large)

theorem uniformDouble_weight :
    weight UniformUltrafilterDoubledCantor = max 𝔠 uniformCharacter := by
  have hc := (card_le_iff aleph0_le_continuum).mpr uniformDouble_size.le
  exact le_antisymm ((weight_le_max_card_character _).trans
    (max_le_max hc uniformDouble_character))
    (max_le uniformDoubleDiagram.continuum_le_weight (uniformDouble_piCharacter.trans
      ((piCharacter_le_piWeight _).trans (piWeight_le_weight _))))

theorem uniformDouble_pseudocharacter : pseudocharacter UniformUltrafilterDoubledCantor ≤ ℵ₀ :=
  uniformDoubleDiagram.pseudocharacter _ UniformUltrafilterOmegaOne.tail_mem_ultra
    (fun i ↦ ⟨i.2 + 1, Nat.not_succ_le_self _⟩)

assert_standard_axioms uniformDouble_weight
assert_standard_axioms uniformDouble_pseudocharacter

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_014

-- Source: TopologyByExample.Cardinals.StandardStoneDoubleCells
section _Consolidated_015

/-!
# Cellularity and extent in the uniform ultrafilter doubled Cantor space

The ultrafilter core and the open Cantor copy form a dense union.
Any disjoint open family has at most one member meeting the core,
and only countably many meeting the Cantor copy. A horizontal layer
of the core remains closed discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UniformUltrafilterDoubledCantor

private theorem open_core : IsOpenEmbedding core := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr ?_) core_injective ?_
  · intro U ho
    rcases (core ⁻¹' U).eq_empty_or_nonempty with h | ⟨x, hx⟩
    · rw [h]
      exact isOpen_empty
    exact Or.inl (ho.1 ⟨x, hx⟩)
  intro A ha
  rcases UniformUltrafilterOmegaOne.isOpen_iff.mp ha with h | rfl
  · exact uniformDoubleDiagram.open_d _ h
  simp only [image_empty, isOpen_empty]

theorem uniformDouble_tightness : ℵ₁ ≤ tightness UniformUltrafilterDoubledCantor :=
  uniform_tightness.trans (tightness_le_of_isEmbedding open_core.isEmbedding)

theorem uniformDouble_extent : ℵ₁ ≤ extent UniformUltrafilterDoubledCantor := by
  let g : OmegaOne → UniformUltrafilterDoubledCantor := fun a ↦ core (a, 0)
  have hi : Function.Injective g := fun _ _ h ↦ congrArg Prod.fst (core_injective h)
  have hm : core ⁻¹' (range g)ᶜ ∈ F := by
    refine mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 1) ?_
    intro x hx
    rintro ⟨a, ha⟩
    have h : (a, 0) = x := core_injective ha
    subst x
    exact Nat.not_succ_le_zero 0 hx
  have hop (S : Set UniformUltrafilterDoubledCantor) (hs : (range g)ᶜ ⊆ S) : IsOpen S := by
    have hb (c) : base c ∈ S := hs (by simp [g])
    have ht (c) : dup c ∈ S := hs (by simp [g])
    have hf : core ⁻¹' S ∈ F := mem_of_superset hm (preimage_mono hs)
    refine ⟨fun _ ↦ hf, ?_, fun _ _ ↦ ⟨Set.univ, isOpen_univ, mem_univ _,
      fun c _ ↦ ht c, fun c _ _ ↦ hb c, hf⟩⟩
    rw [show base ⁻¹' S = Set.univ from eq_univ_of_forall hb]
    exact isOpen_univ
  rw [← mk_omegaOne, ← mk_range_eq _ hi]
  apply mk_le_extent (isOpen_compl_iff.mp (hop _ Subset.rfl))
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, hop _ (subset_insert x _), Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  rintro y ⟨hy, h⟩
  exact hy.resolve_right (fun hn ↦ hn h)

theorem uniformDouble_cellularity : cellularity UniformUltrafilterDoubledCantor ≤ ℵ₀ := by
  obtain ⟨B, hb, hc⟩ := Doubled.c_basis
  have : Countable B := mk_le_aleph0_iff.mp hc
  rw [cellularity_le_iff le_rfl]
  intro U ho hd
  have h (u : U) : ∃ i : Option B,
      (i = none → core ⁻¹' u.val ∈ F) ∧
      ∀ b, i = some b → b.val.Nonempty ∧ base '' b.val ⊆ u.val := by
    obtain ⟨hU, hx⟩ := ho _ u.property
    rcases hx with ⟨x | x | x, hx⟩
    · exact ⟨none, fun _ ↦ hU.1 ⟨x, hx⟩, by simp⟩
    · obtain ⟨V, hv, hm, hs⟩ := hb.exists_subset_of_mem_open
        (show x ∈ base ⁻¹' u.val from hx) hU.2.1
      refine ⟨some ⟨V, hv⟩, by simp only [reduceCtorEq, IsEmpty.forall_iff], fun b h ↦ ?_⟩
      obtain rfl := Option.some.inj h
      exact ⟨⟨x, hm⟩, image_subset_iff.mpr hs⟩
    obtain ⟨_, _, _, _, _, hf⟩ := hU.2.2 x hx
    exact ⟨none, fun _ ↦ hf, by simp⟩
  choose f hf hg using h
  have hi : Function.Injective f := by
    intro u v huv
    by_contra hn
    have hd' : Disjoint u.val v.val :=
      hd u.property v.property (fun he ↦ hn (Subtype.ext he))
    cases hfu : f u with
    | none =>
      obtain ⟨i, hu, hv⟩ := Ultrafilter.nonempty_of_mem
        (inter_mem (hf u hfu) (hf v (huv.symm.trans hfu)))
      exact disjoint_left.mp hd' hu hv
    | some b =>
      obtain ⟨⟨x, hx⟩, hu⟩ := hg u b hfu
      have hv := (hg v b (huv.symm.trans hfu)).2
      exact disjoint_left.mp hd' (hu (mem_image_of_mem _ hx)) (hv (mem_image_of_mem _ hx))
  exact (mk_le_of_injective hi).trans mk_le_aleph0

assert_standard_axioms uniformDouble_extent
assert_standard_axioms uniformDouble_cellularity

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_015

-- Source: TopologyByExample.Cardinals.StandardStoneDoubleCompact
section _Consolidated_016

/-!
# Compact ultrafilter doubled Cantor space

Separating the two copies of the same Cantor point forces a large
basis even when the attached ultrafilter has small character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter CompactUltrafilterDoubledCantor

private theorem extraBase : Doubled.HasBase CompactUltrafilterDoubledCantor infty ℵ₀ := by
  let V := fun s : Finset ℕ ↦ insert infty (nat '' (s : Set ℕ)ᶜ)
  refine ⟨range V, ?_, ?_, mk_range_le.trans mk_le_aleph0⟩
  · rintro _ ⟨s, rfl⟩
    refine ⟨⟨fun _ ↦ mem_of_superset (hyperfilter_le_cofinite s.finite_toSet.compl_mem_cofinite)
      (fun i hi ↦ mem_insert_of_mem _ (mem_image_of_mem _ hi)),
      fun _ ↦ s.finite_toSet.subset ?_, ?_, ?_⟩, mem_insert _ _⟩
    · intro i hi
      exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (mem_image_of_mem _ hn))
    · have he : base ⁻¹' V s = ∅ := by ext; simp only [mem_preimage, mem_insert_iff, reduceCtorEq,
        mem_image, mem_compl_iff, SetLike.mem_coe, and_false, exists_const, or_self,
        mem_empty_iff_false, V]
      rw [he]
      exact isOpen_empty
    · simp only [mem_insert_iff, reduceCtorEq, mem_image, mem_compl_iff, SetLike.mem_coe,
        and_false, exists_const, or_self, imp_false, ne_eq, not_not, nat.injEq, exists_eq_right,
        false_or, Ultrafilter.mem_coe, IsEmpty.forall_iff, implies_true, V]
  intro U ho hx
  have hf := ho.2.1 hx
  refine ⟨_, mem_range_self hf.toFinset, insert_subset hx (image_subset_iff.mpr ?_)⟩
  intro i hi
  exact by_contra fun hn ↦ hi (hf.mem_toFinset.mpr hn)

/-- The two Cantor layers over the natural numbers with a free ultrafilter. -/
def compactDoubleDiagram : Doubled.Diagram CompactUltrafilterDoubledCantor ℕ (hyperfilter ℕ) where
  d := nat
  b := base
  t := dup
  R := {infty}
  small := countable_singleton _
  extra := by simpa only [mem_singleton_iff, forall_eq] using extraBase
  cover := by rintro (_ | x | x | x) <;> simp
  hi := fun _ _ h ↦ nat.inj h
  bi := fun _ _ h ↦ base.inj h
  ti := fun _ _ h ↦ dup.inj h
  ne := by simp only [ne_eq, reduceCtorEq, not_false_eq_true, implies_true]
  open_d := by
    intro A ha
    have hb : base ⁻¹' (nat '' A) = ∅ := by ext; simp only [mem_preimage, mem_image, reduceCtorEq,
        and_false, exists_const, mem_empty_iff_false]
    refine ⟨fun _ ↦ mem_of_superset ha (subset_preimage_image _ _), by simp,
      ?_, by simp⟩
    rw [hb]
    exact isOpen_empty
  mem_d := fun _ ho ↦ ho.1
  open_b := by
    intro W hw
    refine ⟨by simp, by simp, ?_, by simp⟩
    rwa [preimage_image_eq _ (fun _ _ h ↦ base.inj h)]
  cont_b := continuous_def.mpr fun _ ho ↦ ho.2.2.1
  mem_t := by
    intro U hu z hz
    obtain ⟨V, hv, hm, ht, hb, hf⟩ := hu.2.2.2 z hz
    exact ⟨V, hv, hm, image_subset_iff.mpr (fun _ h ↦ ht _ h),
      image_subset_iff.mpr (fun _ h ↦ hb _ h.1 h.2), hf⟩
  open_t := by
    intro A ha V hv z
    let U := nat '' A ∪ dup '' V ∪ base '' (V \ {z})
    have hm : nat ⁻¹' U ∈ (hyperfilter ℕ) :=
      mem_of_superset ha fun _ h ↦ Or.inl (Or.inl (mem_image_of_mem _ h))
    have hb : base ⁻¹' U = V \ {z} := by ext; simp only [preimage_union, mem_union, mem_preimage,
        mem_image, reduceCtorEq, and_false, exists_const, or_self, Set.mem_sdiff,
        mem_singleton_iff, base.injEq, exists_eq_right, false_or, U]
    refine ⟨fun _ ↦ hm, by simp, ?_, ?_⟩
    · change IsOpen (base ⁻¹' U)
      rw [hb]
      exact hv.sdiff isClosed_singleton
    intro y hy
    have hyV : y ∈ V := by simpa only [mem_union, mem_image, reduceCtorEq, and_false, exists_const,
        dup.injEq, exists_eq_right, false_or, Set.mem_sdiff, mem_singleton_iff, or_false] using hy
    by_cases he : y = z
    · subst y
      exact ⟨V, hv, hyV, fun _ h ↦ Or.inl (Or.inr (mem_image_of_mem _ h)),
        fun _ h hn ↦ Or.inr (mem_image_of_mem _ ⟨h, hn⟩), hm⟩
    exact ⟨V \ {z}, hv.sdiff isClosed_singleton, ⟨hyV, he⟩,
      fun _ h ↦ Or.inl (Or.inr (mem_image_of_mem _ h.1)),
      fun _ h _ ↦ Or.inr (mem_image_of_mem _ h), hm⟩

theorem compactDouble_size : #CompactUltrafilterDoubledCantor = 𝔠 :=
  compactDoubleDiagram.size (mk_nat.trans_le aleph0_le_continuum)

theorem compactDouble_networkWeight : networkWeight CompactUltrafilterDoubledCantor ≤ ℵ₀ := by
  rw [← mk_nat]
  exact compactDoubleDiagram.networkWeight (mk_nat.ge.trans' le_rfl)

theorem compactDouble_piCharacter :
    hyperCharacter ≤ piCharacter CompactUltrafilterDoubledCantor :=
  compactDoubleDiagram.piCharacter hyperfilter_le_cofinite

theorem compactDouble_character :
    character CompactUltrafilterDoubledCantor ≤ hyperCharacter :=
  compactDoubleDiagram.character aleph0_le_hyperCharacter

theorem compactDouble_weight :
    weight CompactUltrafilterDoubledCantor = 𝔠 := by
  have hc := (card_le_iff aleph0_le_continuum).mpr compactDouble_size.le
  exact le_antisymm ((weight_le_max_card_character _).trans
    (max_le hc (compactDouble_character.trans hyperCharacter_le_continuum)))
    compactDoubleDiagram.continuum_le_weight

theorem compactDouble_pseudocharacter : pseudocharacter CompactUltrafilterDoubledCantor ≤ ℵ₀ :=
  compactDoubleDiagram.pseudocharacter (fun i ↦ ({i}ᶜ : Set ℕ))
    (fun i ↦ hyperfilter_le_cofinite (finite_singleton i).compl_mem_cofinite)
    (fun i ↦ ⟨i, fun h ↦ h rfl⟩)

assert_standard_axioms compactDouble_weight
assert_standard_axioms compactDouble_pseudocharacter

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_016

-- Source: TopologyByExample.Cardinals.StandardStoneHalf
section _Consolidated_017

/-!
# A half compact extension of a free ultrafilter

At infinity a neighbourhood must contain almost all of a prescribed
set in addition to a filter member. Finite omissions cost only a
countable factor in the local base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UltrafilterHalfCompactExtension

private theorem open_nat_half (S : Set ℕ) (hs : S ∈ hyperfilter ℕ) : IsOpen (nat '' S) :=
  Or.inr ⟨mem_of_superset hs (subset_preimage_image _ _), by simp⟩

theorem ultraHalf_piCharacter : hyperCharacter ≤ piCharacter UltrafilterHalfCompactExtension :=
  ultraCharacter_le_piCharacter_of_trace hyperfilter_le_cofinite nat_injective open_nat_half
    (fun _ ho hn _ ↦ (ho.resolve_left hn.ne_empty).1)

theorem ultraHalf_character : character UltrafilterHalfCompactExtension ≤ hyperCharacter := by
  have hk := aleph0_le_hyperCharacter
  rw [character_le_iff hk]
  rintro (n | _)
  · refine local_base_of_trace (p := hyperfilter ℕ) (ι := nat) le_rfl
      (fun _ h hx ↦ (h.resolve_left (nonempty_of_mem hx).ne_empty).1) ?_
    intro S hs
    rw [← image_insert_eq]
    exact open_nat_half _ (mem_of_superset hs (subset_insert _ _))
  obtain ⟨C, hm, hr, hc⟩ := (ultraCharacter_le_iff (hyperfilter ℕ)).mp (le_refl hyperCharacter)
  let V := fun p : C × Finset ℕ ↦ insert infty (nat '' (p.1.val ∪ (A \ ↑p.2)))
  refine ⟨range V, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    refine ⟨Or.inr ⟨mem_of_superset (hm _ p.1.property) (fun _ hn ↦ mem_insert_of_mem _
      (mem_image_of_mem _ (Or.inl hn))), fun _ ↦ p.2.finite_toSet.subset ?_⟩, mem_insert _ _⟩
    rintro i ⟨ha, hn⟩
    exact by_contra fun h ↦ hn (mem_insert_of_mem _ (mem_image_of_mem _ (Or.inr ⟨ha, h⟩)))
  · intro U ho hx
    obtain ⟨hu, hf⟩ := ho.resolve_left (nonempty_of_mem hx).ne_empty
    obtain ⟨S, hS, hs⟩ := hr _ hu
    refine ⟨_, mem_range_self ((⟨S, hS⟩ : C), (hf hx).toFinset),
      insert_subset hx (image_subset_iff.mpr (union_subset hs ?_))⟩
    rintro i ⟨ha, hn⟩
    exact by_contra fun h ↦ hn ((hf hx).mem_toFinset.mpr ⟨ha, h⟩)
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hc (mk_le_aleph0.trans hk)).trans_eq (mul_eq_self hk)

assert_standard_axioms ultraHalf_piCharacter
assert_standard_axioms ultraHalf_character

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_017

-- Source: TopologyByExample.Cardinals.StandardStoneHorizontal
section _Consolidated_018

/-!
# Limits of horizontal layers in the uniform ultrafilter topology

Both extensions have the same weight and character. Where only one
layer receives its own limit, another layer remains closed discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

section SigmaCompact

open SigmaCompactUniformUltrafilterOmegaOne

private theorem sigmaUniform_profile : Layer.Profile SigmaCompactUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp only [mem_image, reduceCtorEq, and_false, exists_const, not_exists, not_and,
        IsEmpty.forall_iff, implies_true]
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_range tip).mono (by rintro (a | n) h <;> simp_all)
  · exact ⟨tip 0, by simp⟩
  · rintro (x | n) hx
    · exact (hx (mem_range_self x)).elim
    refine Layer.of_finite mk_omegaOne (fun a ↦ core (a, n)) (by simp) ?_ ?_
    · intro U ho hx
      exact (ho.resolve_left (nonempty_of_mem hx).ne_empty).2 n hx
    intro b hb A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), ?_⟩
    intro m hm
    obtain rfl : m = n := by simpa only [mem_insert_iff, tip.injEq, mem_union, mem_image,
        reduceCtorEq, and_false, exists_const, mem_compl_iff, or_self, or_false] using hm
    refine hb.subset fun i hi ↦ ?_
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem sigmaUniform_size : #SigmaCompactUniformUltrafilterOmegaOne = ℵ₁ :=
  sigmaUniform_profile.size

theorem sigmaUniform_character :
    character SigmaCompactUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  sigmaUniform_profile.character

theorem sigmaUniform_piCharacter :
    uniformCharacter ≤ piCharacter SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.piCharacter

theorem sigmaUniform_pseudocharacter :
    ℵ₁ ≤ pseudocharacter SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.pseudocharacter

theorem sigmaUniform_tightness : ℵ₁ ≤ tightness SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.tightness

theorem sigmaUniform_spread : ℵ₁ ≤ spread SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.spread

assert_standard_axioms sigmaUniform_profile

end SigmaCompact

section NonHomogeneous

open NonHomogeneousUniformUltrafilterOmegaOne

private theorem nonHomogeneousUniform_profile :
    Layer.Profile NonHomogeneousUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp only [mem_image, reduceCtorEq, and_false, exists_const, not_exists, not_and,
        IsEmpty.forall_iff]
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_singleton infty).mono (by rintro (a | _) h <;> simp_all)
  · exact ⟨infty, by simp⟩
  · rintro (x | _) hx
    · exact (hx (mem_range_self x)).elim
    refine Layer.of_finite mk_omegaOne (fun a ↦ core (a, 0)) (by simp) ?_ ?_
    · intro U ho hx
      exact (ho.resolve_left (nonempty_of_mem hx).ne_empty).2 hx
    intro b hb A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), fun _ ↦ hb.subset ?_⟩
    intro i hi
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem nonHomogeneousUniform_size : #NonHomogeneousUniformUltrafilterOmegaOne = ℵ₁ :=
  nonHomogeneousUniform_profile.size

theorem nonHomogeneousUniform_character :
    character NonHomogeneousUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  nonHomogeneousUniform_profile.character

theorem nonHomogeneousUniform_piCharacter :
    uniformCharacter ≤ piCharacter NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.piCharacter

theorem nonHomogeneousUniform_pseudocharacter :
    ℵ₁ ≤ pseudocharacter NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.pseudocharacter

theorem nonHomogeneousUniform_tightness : ℵ₁ ≤ tightness NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.tightness

theorem nonHomogeneousUniform_spread : ℵ₁ ≤ spread NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.spread

theorem nonHomogeneousUniform_extent : ℵ₁ ≤ extent NonHomogeneousUniformUltrafilterOmegaOne := by
  let g : OmegaOne → NonHomogeneousUniformUltrafilterOmegaOne := fun a ↦ core (a, 1)
  have hi : Function.Injective g := fun _ _ h ↦ congrArg Prod.fst (core_injective h)
  have hm : core ⁻¹' (range g)ᶜ ∈ F := by
    refine mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 2) ?_
    intro x hx
    rintro ⟨a, ha⟩
    have h : (a, 1) = x := core_injective ha
    subst x
    exact Nat.not_succ_le_self 1 hx
  have hop (S : Set NonHomogeneousUniformUltrafilterOmegaOne) (hs : (range g)ᶜ ⊆ S) :
      IsOpen S := by
    refine Or.inr ⟨mem_of_superset hm (preimage_mono hs), fun _ ↦ finite_empty.subset ?_⟩
    intro i hi
    apply (hi (hs ?_)).elim
    rintro ⟨a, he⟩
    exact Nat.one_ne_zero (congrArg Prod.snd (core_injective he))
  rw [← mk_omegaOne, ← mk_range_eq _ hi]
  apply mk_le_extent (isOpen_compl_iff.mp (hop _ Subset.rfl))
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, hop _ (subset_insert x _), Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  rintro y ⟨hy, h⟩
  exact hy.resolve_right (fun hn ↦ hn h)

assert_standard_axioms nonHomogeneousUniform_profile
assert_standard_axioms nonHomogeneousUniform_extent

end NonHomogeneous

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_018

-- Source: TopologyByExample.Cardinals.StandardStoneUnbounded
section _Consolidated_019

/-!
# Compact and Lindelöf extensions of the uniform ultrafilter topology

The neighbourhoods of the additional point omit finitely many or
countably many points of the core. Both families admit a basis of
size at most ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology Filter

namespace TopologyByExample.Cardinals.Standard

section Compact

open CompactUniformUltrafilterOmegaOne

private theorem compactUniform_profile : Layer.Profile CompactUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp only [mem_image, reduceCtorEq, and_false, exists_const, IsEmpty.forall_iff]
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_singleton infty).mono (by rintro (a | _) h <;> simp_all)
  · exact ⟨infty, by simp⟩
  · rintro (x | _) hx
    · exact (hx (mem_range_self x)).elim
    refine Layer.of_finite uniform_size core (by simp) ?_ ?_
    · intro U ho hx
      exact (ho.resolve_left (nonempty_of_mem hx).ne_empty).2 hx
    intro b hb A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), fun _ ↦ hb.subset ?_⟩
    intro i hi
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem compactUniform_size : #CompactUniformUltrafilterOmegaOne = ℵ₁ :=
  compactUniform_profile.size

theorem compactUniform_character :
    character CompactUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  compactUniform_profile.character

theorem compactUniform_piCharacter :
    uniformCharacter ≤ piCharacter CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.piCharacter

theorem compactUniform_pseudocharacter : ℵ₁ ≤ pseudocharacter CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.pseudocharacter

theorem compactUniform_tightness : ℵ₁ ≤ tightness CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.tightness

theorem compactUniform_spread : ℵ₁ ≤ spread CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.spread

assert_standard_axioms compactUniform_profile

end Compact

section Lindelof

open LindelofUniformUltrafilterOmegaOne

private theorem lindelofUniform_profile : Layer.Profile LindelofUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp only [mem_image, reduceCtorEq, and_false, exists_const, IsEmpty.forall_iff]
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_singleton infty).mono (by rintro (a | _) h <;> simp_all)
  · exact ⟨infty, by simp⟩
  · rintro (x | _) hx
    · exact (hx (mem_range_self x)).elim
    obtain ⟨B, hb, hc, hr⟩ := CountableCover.alephOne uniform_size.le
    refine ⟨_, core, B, uniform_size, hb, by simp, hc, ?_, ?_⟩
    · intro U ho hx
      obtain ⟨b, hB, hb⟩ := hr _ ((ho.resolve_left (nonempty_of_mem hx).ne_empty).2 hx)
      exact ⟨b, hB, image_subset_iff.mpr (compl_subset_comm.mp hb)⟩
    intro b hB A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), fun _ ↦ (hc b hB).mono ?_⟩
    intro i hi
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem lindelofUniform_size : #LindelofUniformUltrafilterOmegaOne = ℵ₁ :=
  lindelofUniform_profile.size

theorem lindelofUniform_character :
    character LindelofUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  lindelofUniform_profile.character

theorem lindelofUniform_piCharacter :
    uniformCharacter ≤ piCharacter LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.piCharacter

theorem lindelofUniform_pseudocharacter : ℵ₁ ≤ pseudocharacter LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.pseudocharacter

theorem lindelofUniform_tightness : ℵ₁ ≤ tightness LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.tightness

theorem lindelofUniform_spread : ℵ₁ ≤ spread LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.spread

assert_standard_axioms lindelofUniform_profile

end Lindelof

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_019

-- Source: TopologyByExample.Cardinals.StandardUpper
section _Consolidated_020

/-!
# Cardinal functions for the upper-set topology on the open long ray

Cofinal sets are dense in the upper-set topology. Coinitial sets
select subcovers. The two directions of the open long ray have
different cofinalities, and its hereditary invariants reflect this.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals.Standard

/-- Adding the greatest point, if present, turns a dense set into a
cofinal set. Apply this separately in each subspace. -/
theorem hereditaryDensity_upperSet_le (X : Type) [LinearOrder X] [TopologicalSpace X]
    [OrderClosedTopology X] : hereditaryDensity (WithUpperSet X) ≤ hereditaryDensity X := by
  have hk := aleph0_le_hereditaryDensity X
  rw [hereditaryDensity_le_iff hk]
  intro S
  let A : Set X := WithUpperSet.toUpperSet ⁻¹' S
  let e : A ≃ S := Equiv.refl _
  obtain ⟨D, hd, hs⟩ := exists_dense_mk_le_density A
  let T := {x : A | IsTop x}
  have ht : T.Subsingleton := fun _ ha _ hb ↦ le_antisymm (hb _) (ha _)
  have hc : #(D ∪ T : Set A) ≤ hereditaryDensity X :=
    (mk_union_le _ _).trans ((add_le_add
      (hs.trans (density_subspace_le_hereditaryDensity A))
      ((le_aleph0_iff_set_countable.mpr ht.countable).trans hk)).trans_eq (add_eq_self hk))
  refine (density_le_iff hk).mpr ⟨e '' (D ∪ T), ?_, mk_image_le.trans hc⟩
  intro x
  obtain ⟨a, rfl⟩ := e.surjective x
  obtain ⟨y, hy, hay⟩ := (hd.mono (subset_union_left (s := D) (t := T))).exists_ge'
    (fun _ h ↦ Or.inr h) a
  have h : e y ⤳ e a := (subtype_specializes_iff _ _).mpr
    (Topology.IsUpperSet.specializes_iff_le.mpr hay)
  exact closure_mono (singleton_subset_iff.mpr (mem_image_of_mem _ hy)) h.mem_closure

/-- In a first-countable conditionally complete order with a least element,
every nonempty family admits a countable coinitial sequence of indices. -/
theorem exists_coinitial_seq {X I : Type} [ConditionallyCompleteLinearOrderBot X]
    [TopologicalSpace X] [OrderTopology X] [FirstCountableTopology X] [Nonempty I] (f : I → X) :
    ∃ s : ℕ → I, ∀ i, ∃ n, f (s n) ≤ f i := by
  have h := isGLB_csInf (range_nonempty f) (OrderBot.bddBelow _)
  by_cases he : sInf (range f) ∈ range f
  · obtain ⟨i, hi⟩ := he
    exact ⟨fun _ ↦ i, fun j ↦ ⟨0, hi.trans_le (h.1 (mem_range_self j))⟩⟩
  obtain ⟨u, _, _, hu, ht⟩ := h.exists_seq_strictAnti_tendsto_of_notMem he (range_nonempty f)
  choose s hs using ht
  refine ⟨s, fun i ↦ ?_⟩
  have hl : sInf (range f) < f i :=
    lt_of_le_of_ne (h.1 (mem_range_self i)) (fun h ↦ he ⟨i, h.symm⟩)
  obtain ⟨n, hn⟩ := (hu.eventually (gt_mem_nhds hl)).exists
  exact ⟨n, (hs n).trans_le (le_of_lt hn)⟩

/-- Changing topology preserves the continuum cardinality. -/
theorem mk_openLongRayUpper : #OpenLongRayUpper = 𝔠 := LongSpaceCardinalities.openLongRay

/-- All distinct principal upper sets must appear in every basis. -/
theorem weight_openLongRayUpper : weight OpenLongRayUpper = 𝔠 := by
  let := OpenLongRayUpper.t0
  rw [Unfloored.weight_eq_max, Unfloored.weight_eq_mk, mk_openLongRayUpper,
    max_eq_right aleph0_lt_continuum.le]

/-- Distinct least neighbourhoods force the same lower bound on networks. -/
theorem networkWeight_openLongRayUpper : networkWeight OpenLongRayUpper = 𝔠 := by
  let := OpenLongRayUpper.t0
  rw [Unfloored.networkWeight_eq_max, Unfloored.networkWeight_eq_mk, mk_openLongRayUpper,
    max_eq_right aleph0_lt_continuum.le]

/-- A cofinal family can be chosen in every subspace using the ordinary topology. -/
theorem hereditaryDensity_openLongRayUpper : hereditaryDensity OpenLongRayUpper ≤ ℵ₁ :=
  (hereditaryDensity_upperSet_le OpenLongRay).trans ((hereditaryDensity_le_networkWeight _).trans
    ((networkWeight_le_weight _).trans weight_openLongRay))

/-- Select one member of a cover at each term of a coinitial sequence. -/
theorem hereditaryLindelof_openLongRayUpper : hereditaryLindelof OpenLongRayUpper = ℵ₀ := by
  refine le_antisymm ((hereditaryLindelof_le_iff le_rfl).mpr ?_) (aleph0_le_hereditaryLindelof _)
  intro S
  rw [lindelofDegree_le_iff le_rfl]
  intro U ho hu
  cases isEmpty_or_nonempty S with
  | inl h =>
    exact ⟨∅, empty_subset _, le_aleph0_iff_set_countable.mpr countable_empty,
      eq_univ_of_forall fun x ↦ isEmptyElim x⟩
  | inr h =>
    let f : S → LongRay := fun x ↦ (WithUpperSet.ofUpperSet x.val).val
    obtain ⟨s, hs⟩ := exists_coinitial_seq f
    have hex (n : ℕ) : ∃ V ∈ U, s n ∈ V :=
      mem_sUnion.mp (show s n ∈ ⋃₀ U by rw [hu]; trivial)
    choose V hv hsV using hex
    refine ⟨range V, range_subset_iff.mpr hv,
      le_aleph0_iff_set_countable.mpr (countable_range _), eq_univ_of_forall fun x ↦ ?_⟩
    obtain ⟨n, hn⟩ := hs x
    refine mem_sUnion.mpr ⟨V n, mem_range_self _, ?_⟩
    have hsp := hsV n
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (ho _ (hv n))
    rw [← he] at hsp ⊢
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hw
      (show (s n).val ≤ x.val from hn) hsp

assert_standard_axioms weight_openLongRayUpper
assert_standard_axioms hereditaryDensity_openLongRayUpper
assert_standard_axioms hereditaryLindelof_openLongRayUpper

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_020
