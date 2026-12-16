/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.Order.Zorn
public import Mathlib.Topology.Maps.Proper.Basic
public import TopologyByExample.Spaces.GroupsAndActions.Bundle01
import TopologyByExample.Spaces.GroupsAndActions.Bundle08
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.General.Bundle02
import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.RigidCubeQuotient.Bundle01`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.RigidCubeQuotient.Fibers
section _Consolidated_001

/-!
# Fiber cardinalities in quotients of cubes

Suppose at most one fiber of a quotient map varies in each coordinate, and uncountably many
coordinates are constant on every fiber. A homeomorphism of the quotient preserves the sizes
of the fibers. To compare two fibers, take the closure of the correspondence given by the
homeomorphism away from those fibers. The countable chain condition on the product makes this
closed correspondence one-to-one over the two fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.RigidCubeQuotient

variable {I B X : Type} [TopologicalSpace B]

/-- Outside countably many coordinates, replacing a single entry preserves the closure of
an open set. Take the union of the supports of a maximal disjoint family of cylinders. -/
private theorem closure_update [DecidableEq I] [DyadicSpace (I → B)] {U : Set (I → B)}
    (hU : IsOpen U) :
    ∃ S : Set I, S.Countable ∧ ∀ i ∉ S, ∀ b : B,
      MapsTo (fun x ↦ update x i b) (closure U) (closure U) := by
  classical
  let P (V : Set (I → B)) := V ⊆ U ∧ IsOpen V ∧ V.Nonempty ∧
    ∃ F : Finset I, ∀ i ∉ F, ∀ b : B, MapsTo (fun x ↦ update x i b) V V
  let families := {C : Set (Set (I → B)) | C ⊆ {V | P V} ∧ C.PairwiseDisjoint id}
  obtain ⟨C, ⟨hC, hd⟩, hmax⟩ := zorn_subset families fun c hc hchain ↦ by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun V hV ↦ (hc hV).1, ?_⟩, fun _ ↦ subset_sUnion_of_mem⟩
    exact (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun V hV ↦ (hc hV).2
  have hcov : closure (⋃₀ C) = closure U := by
    refine le_antisymm (closure_mono (sUnion_subset fun V hV ↦ (hC hV).1))
      (closure_minimal ?_ isClosed_closure)
    intro x hx
    by_contra h
    obtain ⟨F, u, hu, hsub⟩ :=
      isOpen_pi_iff.mp (hU.inter isClosed_closure.isOpen_compl) x ⟨hx, h⟩
    let V := (F : Set I).pi u
    have hxV : x ∈ V := fun j hj ↦ (hu j hj).2
    have hV : P V := by
      refine ⟨hsub.trans inter_subset_left,
        isOpen_set_pi F.finite_toSet (fun j hj ↦ (hu j hj).1), ⟨x, hxV⟩, F, ?_⟩
      intro i hi b y hy j hj
      change update y i b j ∈ u j
      rw [update_of_ne (show j ≠ i from fun e ↦ hi (e ▸ hj))]
      exact hy j hj
    have hins : insert V C ∈ families := by
      refine ⟨insert_subset hV hC, hd.insert fun W hW _ ↦ ?_⟩
      exact disjoint_left.mpr fun _ hy hz ↦ (hsub hy).2 (subset_closure (mem_sUnion_of_mem hz hW))
    have hVC : V ∈ C := hmax hins (subset_insert V C) (mem_insert V C)
    exact h (subset_closure (mem_sUnion_of_mem hxV hVC))
  have hc : C.Countable := CompactHausdorff.dyadic_ccc C
    (fun _ hV ↦ ⟨(hC hV).2.1, (hC hV).2.2.1⟩) hd
  choose F hF using fun V : C ↦ (hC V.property).2.2.2
  have : Countable C := hc.to_subtype
  refine ⟨⋃ V : C, (F V : Set I), countable_iUnion fun V ↦ (F V).countable_toSet, ?_⟩
  intro i hi b
  rw [← hcov]
  apply MapsTo.closure _ (continuous_id.update _ continuous_const)
  intro x hx
  obtain ⟨V, hV, hxV⟩ := mem_sUnion.mp hx
  exact mem_sUnion_of_mem (hF ⟨V, hV⟩ i (fun h ↦ hi (mem_iUnion.mpr ⟨⟨V, hV⟩, h⟩)) b hxV) hV

variable {q : (I → B) → X}

/-- A point in two open-set closures can be perturbed within the intersection to change
its image under the quotient. -/
private theorem perturb [Nontrivial B] [DyadicSpace (I → B)]
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i)
    {U V : Set (I → B)} (hU : IsOpen U) (hV : IsOpen V) {x : I → B}
    (hx : x ∈ closure U) (hy : x ∈ closure V) :
    ∃ y ∈ closure U ∩ closure V, q y ≠ q x := by
  classical
  obtain ⟨D, hD, hq⟩ := hfree
  obtain ⟨S, hS, hs⟩ := closure_update hU
  obtain ⟨T, hT, ht⟩ := closure_update hV
  obtain ⟨i, hi, hi'⟩ := not_subset.mp (show ¬ D ⊆ S ∪ T from fun h ↦ hD ((hS.union hT).mono h))
  obtain ⟨b, hb⟩ := exists_ne (x i)
  refine ⟨update x i b, ⟨hs i (fun h ↦ hi' (.inl h)) b hx,
    ht i (fun h ↦ hi' (.inr h)) b hy⟩, fun he ↦ hb ?_⟩
  simpa using hq _ _ he i hi

variable [TopologicalSpace X] [CompactSpace B] [T2Space B]
  [Nontrivial B] [DyadicSpace (I → B)]

/-- The correspondence away from the two distinguished fibers. -/
private def offFiber (q : (I → B) → X) (h : X ≃ₜ X) (p : X) :
    Set ((I → B) × (I → B)) := {r | h (q r.1) = q r.2 ∧ q r.1 ≠ p}

/-- The closed correspondence projects onto the source cube. -/
private theorem exists_partner (hs : Surjective q)
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i)
    (h : X ≃ₜ X) {p : X} {x : I → B} (hx : q x = p) :
    ∃ z, (x, z) ∈ closure (offFiber q h p) := by
  let C := Prod.fst '' closure (offFiber q h p)
  have hC : IsClosed C := (isClosed_closure.isCompact.image continuous_fst).isClosed
  have hxC : x ∈ C := by
    by_contra hxc
    obtain ⟨U, hU, hxU, hUc, -⟩ := exists_open_between_and_isCompact_closure
      isCompact_singleton hC.isOpen_compl (singleton_subset_iff.mpr hxc)
    replace hxU := singleton_subset_iff.mp hxU
    obtain ⟨y, ⟨hy, -⟩, hy'⟩ := perturb hfree hU hU (subset_closure hxU) (subset_closure hxU)
    obtain ⟨z, hz⟩ := hs (h (q y))
    have hyC : (y, z) ∈ offFiber q h p := ⟨hz.symm, fun he ↦ hy' (he.trans hx.symm)⟩
    have hyc : y ∈ C := ⟨(y, z), subset_closure hyC, rfl⟩
    exact hUc hy hyc
  obtain ⟨⟨_, z⟩, hz, rfl⟩ := hxC
  exact ⟨z, hz⟩

variable [T2Space X]

omit [CompactSpace B] [T2Space B] [Nontrivial B] [DyadicSpace (I → B)] in
/-- The original correspondence equation persists after taking the closure. -/
private theorem partner_eq (hq : Continuous q) {h : X ≃ₜ X} {p : X} {x z : I → B}
    (hz : (x, z) ∈ closure (offFiber q h p)) : h (q x) = q z := by
  have hclosed : IsClosed {r : (I → B) × (I → B) | h (q r.1) = q r.2} :=
    isClosed_eq (h.continuous.comp (hq.comp continuous_fst)) (hq.comp continuous_snd)
  exact closure_minimal (s := offFiber q h p) (fun _ hr ↦ hr.1) hclosed hz

/-- For each point in the target fiber there is at most one partner in the source fiber. -/
private theorem partner_unique (hq : Continuous q) (hs : Surjective q)
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i)
    (hcut : ∀ x y z w, q x = q y → q z = q w → ∀ i : I, x i ≠ y i → z i ≠ w i → q x = q z)
    {h : X ≃ₜ X} {p : X} {x y z : I → B}
    (hx : q x = p) (hy : q y = p) (hxz : (x, z) ∈ closure (offFiber q h p))
    (hyz : (y, z) ∈ closure (offFiber q h p)) : x = y := by
  funext i
  by_contra hne
  have hvar : ∀ u v, q u = q v → u i ≠ v i → q u = p :=
    fun u v huv huv' ↦ (hcut u v x y huv (hx.trans hy.symm) i huv' hne).trans hx
  obtain ⟨V, hxV, hV, W, hyW, hW, hd⟩ := exists_open_nhds_disjoint_closure hne
  let cut (T : Set B) := {v : I → B | v i ∈ T}
  let U (T : Set B) := q ⁻¹' (h '' (q '' (cut T)ᶜ))ᶜ
  have hU (T : Set B) (hT : IsOpen T) : IsOpen (U T) := by
    have ht : IsOpen (cut T) := hT.preimage (continuous_apply i)
    exact (h.isClosedMap _ (hq.isClosedMap _ ht.isClosed_compl)).isOpen_compl.preimage hq
  have hz (T : Set B) (hT : IsOpen T) {a : I → B} (ha : a i ∈ T)
      (haz : (a, z) ∈ closure (offFiber q h p)) : z ∈ closure (U T) := by
    rw [mem_closure_iff]
    intro N hN hzN
    have ht : IsOpen (cut T) := hT.preimage (continuous_apply i)
    obtain ⟨⟨u, v⟩, ⟨hu, hv⟩, huv, hup⟩ :=
      mem_closure_iff.mp haz _ (ht.prod hN) ⟨ha, hzN⟩
    refine ⟨v, hv, ?_⟩
    rintro ⟨_, ⟨w, hw, rfl⟩, hwv⟩
    exact hup (hvar u w (h.injective (huv.trans hwv.symm)) (fun e ↦ hw (show w i ∈ T from e ▸ hu)))
  have hsub (T : Set B) : closure (U T) ⊆ q ⁻¹' (h '' (q '' cut (closure T))) := by
    have ht : IsClosed (cut (closure T)) := isClosed_closure.preimage (continuous_apply i)
    refine closure_minimal ?_ ((h.isClosedMap _ (hq.isClosedMap _ ht)).preimage hq)
    intro v hv
    obtain ⟨u, hu⟩ := hs (h.symm (q v))
    have huv : h (q u) = q v := (congrArg h hu).trans (h.apply_symm_apply _)
    have huT : u ∈ cut T := by
      by_contra hn
      exact hv ⟨q u, ⟨u, hn, rfl⟩, huv⟩
    exact ⟨q u, ⟨u, subset_closure huT, rfl⟩, huv⟩
  obtain ⟨v, ⟨hvV, hvW⟩, hvne⟩ :=
    perturb hfree (hU V hV) (hU W hW) (hz V hV hxV hxz) (hz W hW hyW hyz)
  obtain ⟨_, ⟨u, hu, rfl⟩, huv⟩ := hsub V hvV
  obtain ⟨_, ⟨w, hw, rfl⟩, hwv⟩ := hsub W hvW
  have huw : q u = p := hvar u w (h.injective (huv.trans hwv.symm)) (fun e ↦
    disjoint_left.mp hd (show u i ∈ closure V from hu) (e.symm ▸ hw))
  exact hvne (huv.symm.trans ((congrArg h (huw.trans hx.symm)).trans (partner_eq hq hxz)))

/-- Under the two coordinate conditions, the cardinality of a fiber cannot decrease. -/
private theorem fiber_card_le (hq : Continuous q) (hs : Surjective q)
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i)
    (hcut : ∀ x y z w, q x = q y → q z = q w → ∀ i : I, x i ≠ y i → z i ≠ w i → q x = q z)
    (h : X ≃ₜ X) (p : X) : Cardinal.mk (q ⁻¹' {p}) ≤ Cardinal.mk (q ⁻¹' {h p}) := by
  choose f hf using fun x : q ⁻¹' {p} ↦ exists_partner hs hfree h (show q x = p from x.property)
  let g : (q ⁻¹' {p}) → (q ⁻¹' {h p}) := fun x ↦
    ⟨f x, (partner_eq hq (hf x)).symm.trans (congrArg h x.property)⟩
  apply Cardinal.mk_le_of_injective (f := g)
  intro x y he
  have hxy : f x = f y := congrArg Subtype.val he
  exact Subtype.ext (partner_unique hq hs hfree hcut x.property y.property
    (hf x) (hxy.symm ▸ hf y))

/-- If uncountably many coordinates are constant on each fiber, and each coordinate varies
on at most one fiber, every self-homeomorphism of the quotient preserves fiber cardinalities. -/
theorem fiber_card (hq : Continuous q) (hs : Surjective q)
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i)
    (hcut : ∀ x y z w, q x = q y → q z = q w → ∀ i : I, x i ≠ y i → z i ≠ w i → q x = q z)
    (h : X ≃ₜ X) (p : X) : Cardinal.mk (q ⁻¹' {p}) = Cardinal.mk (q ⁻¹' {h p}) := by
  apply le_antisymm (fiber_card_le hq hs hfree hcut h p)
  simpa using fiber_card_le hq hs hfree hcut h.symm (h p)

end TopologyByExample.RigidCubeQuotient

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.RigidCubeQuotient.Labels
section _Consolidated_002

/-!
# Disjoint closed sets of different cardinalities in a cube

Choose one centre for each finite partial assignment, distinguishing the centres by
infinite rows of reserved coordinates. Each centre can be varied in one coordinate
from a block of its own. The resulting closed sets have distinct cardinalities.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology Cardinal
open scoped Cardinal

namespace TopologyByExample.RigidCubeQuotient

open RigidCellLabels

/-- Coordinates in the block reserved for the centre with index `a`. -/
abbrev Block (a : CellIndex) := (label (0, a)).out

/-- The first summand distinguishes centres and the second allows variations. -/
abbrev Coord := (CellIndex × ℕ) ⊕ Σ a, Block a

/-- Binary markers in a space of cardinality at most the continuum. -/
structure Data (B : Type) where
  /-- The background value. -/
  zero : B
  /-- The distinguished value. -/
  one : B
  /-- The two values differ. -/
  ne : zero ≠ one
  /-- The alphabet is small enough to enumerate finite patterns. -/
  small : #B ≤ 𝔠

/-- The index type is larger than the continuum. -/
theorem continuum_lt_index : 𝔠 < #CellIndex :=
  (cantor _).trans large_index

private theorem index_size : ℵ₀ ≤ #CellIndex :=
  aleph0_le_continuum.trans continuum_lt_index.le

private theorem coord_size : #Coord = #CellIndex := by
  rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_nat,
    ← mk_congr (fiberEquiv 0), mul_eq_left index_size index_size aleph0_pos.ne',
    add_eq_left index_size le_rfl]

namespace Data

variable {B : Type} (d : Data B)

include d in
/-- There are enough indices to list all the patterns. -/
theorem patterns_le : #(Finset (Coord × B)) ≤ #CellIndex := by
  have : Nonempty B := ⟨d.zero⟩
  have : Infinite Coord := infinite_iff.mpr (coord_size.symm ▸ index_size)
  rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, coord_size]
  exact (mul_eq_left index_size (d.small.trans continuum_lt_index.le)
    (mk_ne_zero_iff.mpr inferInstance)).le

/-- Enumeration of finite partial assignments, allowing inconsistent entries. -/
def patterns : CellIndex → Finset (Coord × B) :=
  invFun (Classical.choice d.patterns_le : Finset (Coord × B) ↪ CellIndex)

private theorem patterns_surjective : Surjective d.patterns :=
  invFun_surjective (Embedding.injective _)

/-- The default marker on a row. -/
def marker (a : CellIndex) (i : Coord) : B :=
  open Classical in
  if ∃ n, i = Sum.inl (a, n) then d.one else d.zero

/-- Extend the prescribed finite assignment, using the row of `a` beyond it. -/
def centre (a : CellIndex) (i : Coord) : B :=
  open Classical in
  if h : ∃ b, (i, b) ∈ d.patterns a then h.choose else d.marker a i

/-- Every open set meets the centres if it is nonempty. -/
theorem dense_centres [TopologicalSpace B] : Dense (range d.centre) := by
  classical
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  have hn := ho.mem_nhds hx
  rw [nhds_pi] at hn
  obtain ⟨s, t, ht, hs⟩ := Filter.mem_pi'.mp hn
  obtain ⟨a, ha⟩ := d.patterns_surjective (s.image fun i ↦ (i, x i))
  refine ⟨d.centre a, hs ?_, a, rfl⟩
  intro i hi
  have hex : ∃ b, (i, b) ∈ d.patterns a :=
    ⟨x i, ha.symm ▸ Finset.mem_image.mpr ⟨i, hi, rfl⟩⟩
  generalize hval : hex.choose = b
  have he : (i, b) ∈ d.patterns a := hval ▸ hex.choose_spec
  simp only [ha] at he
  obtain ⟨j, _, hj⟩ := Finset.mem_image.mp he
  have hij : j = i := congrArg Prod.fst hj
  have hb : x i = b := (congrArg x hij).symm.trans (congrArg Prod.snd hj)
  rw [centre, dite_eq_left hex, hval, ← hb]
  exact mem_of_mem_nhds (ht i)

private theorem agree_marker (a b : CellIndex)
    (h : ∀ n, d.centre a (.inl (a, n)) = d.centre b (.inl (a, n))) : a = b := by
  classical
  by_contra hab
  let k : ℕ → Coord := fun n ↦ .inl (a, n)
  have hi : Injective k := by intro i j he; simpa [k] using he
  let F := (d.patterns a ∪ d.patterns b).image Prod.fst
  obtain ⟨n, hn⟩ := ((F.finite_toSet).preimage hi.injOn).exists_notMem
  have fa : ¬∃ t, (k n, t) ∈ d.patterns a := by
    rintro ⟨t, ht⟩
    exact hn (Finset.mem_image.mpr ⟨(k n,t), Finset.mem_union_left _ ht, rfl⟩)
  have fb : ¬∃ t, (k n, t) ∈ d.patterns b := by
    rintro ⟨t, ht⟩
    exact hn (Finset.mem_image.mpr ⟨(k n,t), Finset.mem_union_right _ ht, rfl⟩)
  have he : d.centre a (k n) = d.centre b (k n) := h n
  rw [centre, centre, dite_eq_right fa, dite_eq_right fb] at he
  exact d.ne (by simpa [marker, k, hab] using he.symm)

/-- The block over `a` in the second summand. -/
def block (a : CellIndex) : Set Coord := range fun j : Block a ↦ Sum.inr ⟨a,j⟩

/-- A centre and all changes of at most one coordinate in its own block. -/
def cluster (a : CellIndex) : Set (Coord → B) :=
  {x | (∀ i, i ∉ block a → x i = d.centre a i) ∧
    ∀ i j, i ≠ j → x i = d.centre a i ∨ x j = d.centre a j}

/-- The centre belongs to its cluster. -/
theorem centre_mem (a : CellIndex) : d.centre a ∈ d.cluster a :=
  ⟨fun _ _ ↦ rfl, fun _ _ _ ↦ .inl rfl⟩

/-- The clusters are closed in the product topology. -/
theorem closed_cluster [TopologicalSpace B] [T2Space B] (a : CellIndex) :
    IsClosed (d.cluster a) := by
  have eq (i : Coord) : IsClosed {x : Coord → B | x i = d.centre a i} :=
    isClosed_eq (continuous_apply _) continuous_const
  unfold cluster
  simp only [ofPred_and, ofPred_forall, ofPred_or]
  exact (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ eq i).inter
    (isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ (eq i).union (eq j))

/-- Distinct indices have disjoint clusters. -/
theorem cluster_unique {a b : CellIndex} {x : Coord → B}
    (ha : x ∈ d.cluster a) (hb : x ∈ d.cluster b) : a = b := by
  apply d.agree_marker
  intro n
  exact (ha.1 _ (by simp [block])).symm.trans (hb.1 _ (by simp [block]))

private def slot {a : CellIndex} (i : Block a) : Coord := .inr ⟨a, i⟩

private theorem slot_injective {a : CellIndex} : Injective (slot (a := a)) := by
  intro i j h
  simpa [slot] using h

open Classical in
private theorem update_mem {a : CellIndex} (i : Block a) (b : B) :
    update (d.centre a) (slot i) b ∈ d.cluster a := by
  refine ⟨fun j hj ↦ update_of_ne (fun e ↦ hj ⟨i, e.symm⟩) _ _, fun j k hjk ↦ ?_⟩
  by_cases hj : j = slot i
  · exact .inr (update_of_ne (fun he ↦ hjk (hj.trans he.symm)) _ _)
  · exact .inl (update_of_ne hj _ _)

/-- The size of each cluster recovers its index through the cardinal label. -/
theorem cluster_size (a : CellIndex) : #(d.cluster a) = label (0, a) := by
  classical
  have hb : #B ≤ label (0, a) := d.small.trans (continuum_le_label _)
  have hi := aleph0_le_continuum.trans (continuum_le_label (0,a))
  have hB : Nonempty B := ⟨d.zero⟩
  have hA : Nonempty (Block a) := by
    rw [← mk_ne_zero_iff, show #(Block a) = label (0,a) from mk_out _]
    exact (aleph0_pos.trans_le hi).ne'
  have he : #(Block a) = label (0, a) := mk_out _
  apply le_antisymm
  · let u : Block a × B → Coord → B := fun p ↦ update (d.centre a) (slot p.1) p.2
    have hs : d.cluster a ⊆ range u := by
      intro x hx
      by_cases h : x = d.centre a
      · obtain ⟨i⟩ := hA
        exact ⟨(i, d.centre a (slot i)), by simp [u, h]⟩
      obtain ⟨j, hj⟩ := Function.ne_iff.mp h
      obtain ⟨i, rfl⟩ := show j ∈ block a from by_contra fun hn ↦ hj (hx.1 j hn)
      refine ⟨(i, x (slot i)), ?_⟩
      funext k
      change update (d.centre a) (slot i) (x (slot i)) k = x k
      by_cases hk : k = slot i
      · simp [hk]
      · rw [update_of_ne hk]
        exact ((hx.2 _ _ hk).resolve_right hj).symm
    refine (mk_le_mk_of_subset hs).trans (mk_range_le.trans ?_)
    rw [mk_prod, lift_id, lift_id, he, mul_eq_left hi hb (mk_ne_zero_iff.mpr hB)]
  · let val (i : Block a) := if d.centre a (slot i) = d.zero then d.one else d.zero
    let f : Block a → d.cluster a := fun i ↦ ⟨_, d.update_mem i (val i)⟩
    have hf : Injective f := by
      intro i j h
      by_contra hne
      have heq := congrFun (congrArg Subtype.val h) (slot i)
      change update (d.centre a) (slot i) (val i) (slot i) =
        update (d.centre a) (slot j) (val j) (slot i) at heq
      rw [update_self, update_of_ne (slot_injective.ne hne)] at heq
      unfold val at heq
      split at heq
      · exact d.ne (by grind)
      · exact absurd heq.symm (by assumption)
    exact he.ge.trans (mk_le_of_injective hf)

end Data

end TopologyByExample.RigidCubeQuotient

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.RigidCubeQuotient.Quotient
section _Consolidated_003

/-!
# Collapsing the labelled clusters of a cube

Each coordinate varies on at most one cluster, so the identification relation is closed.
An automorphism preserving the sizes of the fibres must fix the images of all centres.
These form a dense subset of the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology Cardinal Filter
open scoped Cardinal

namespace TopologyByExample.RigidCubeQuotient.Data

open RigidCellLabels

variable {B : Type} (d : Data B)

/-- Identify points belonging to the same labelled cluster. -/
def classes : Setoid (Coord → B) where
  r x y := x = y ∨ ∃ a, x ∈ d.cluster a ∧ y ∈ d.cluster a
  iseqv := by
    refine ⟨fun x ↦ .inl rfl, ?_, ?_⟩
    · rintro x y (rfl | ⟨a, hx, hy⟩)
      · exact .inl rfl
      · exact .inr ⟨a, hy, hx⟩
    · rintro x y z (rfl | ⟨a, hx, hy⟩) h
      · exact h
      rcases h with rfl | ⟨b, hy', hz⟩
      · exact .inr ⟨a, hx, hy⟩
      obtain rfl := d.cluster_unique hy hy'
      exact .inr ⟨a, hx, hz⟩

/-- The quotient of the cube. -/
def Space := Quotient d.classes

/-- The canonical map to the quotient. -/
def proj : (Coord → B) → d.Space := Quotient.mk d.classes

/-- Every quotient point is represented by a point in the cube. -/
theorem surjective_proj : Surjective d.proj := Quotient.mk_surjective

private theorem eq_proj {x y : Coord → B} : d.proj x = d.proj y ↔
    x = y ∨ ∃ a, x ∈ d.cluster a ∧ y ∈ d.cluster a := Quotient.eq

private theorem block_of_ne {x y : Coord → B} {i : Coord} (he : d.proj x = d.proj y)
    (hne : x i ≠ y i) :
    ∃ a, i ∈ block a ∧ x ∈ d.cluster a ∧ y ∈ d.cluster a := by
  obtain ⟨a, hx, hy⟩ := (d.eq_proj.mp he).resolve_left (fun h ↦ hne (congrFun h i))
  exact ⟨a, by_contra fun hn ↦ hne ((hx.1 i hn).trans (hy.1 i hn).symm), hx, hy⟩

private theorem unique_block {a b : CellIndex} {i : Coord} (ha : i ∈ block a)
    (hb : i ∈ block b) : a = b := by
  obtain ⟨j, rfl⟩ := ha
  obtain ⟨k, hk⟩ := hb
  exact (congrArg Sigma.fst (Sum.inr.inj hk)).symm

/-- At most one fibre straddles any given coordinate. -/
theorem cut : ∀ x y z w, d.proj x = d.proj y → d.proj z = d.proj w →
    ∀ i : Coord, x i ≠ y i → z i ≠ w i → d.proj x = d.proj z := by
  intro x y z w hxy hzw i hn hm
  obtain ⟨a, hi, hx, _⟩ := d.block_of_ne hxy hn
  obtain ⟨b, hj, hz, _⟩ := d.block_of_ne hzw hm
  obtain rfl := unique_block hi hj
  exact d.eq_proj.mpr (.inr ⟨a,hx,hz⟩)

/-- The coordinates on all the marker rows are preserved. -/
theorem row {x y : Coord → B} (h : d.proj x = d.proj y) (a : CellIndex) (n : ℕ) :
    x (.inl (a,n)) = y (.inl (a,n)) := by
  by_contra hn
  obtain ⟨b, ⟨j,hj⟩, _⟩ := d.block_of_ne h hn
  contradiction

/-- The constant background vector belongs to a singleton class. -/
theorem zero_fiber (x : Coord → B) (h : d.proj x = d.proj (fun _ ↦ d.zero)) :
    x = (fun _ ↦ d.zero) := by
  classical
  apply (d.eq_proj.mp h).resolve_right
  rintro ⟨a, _, ha⟩
  let k : ℕ → Coord := fun n ↦ .inl (a, n)
  have hi : Injective k := by intro i j he; simpa [k] using he
  let F := (d.patterns a).image Prod.fst
  obtain ⟨n, hn⟩ := ((F.finite_toSet).preimage hi.injOn).exists_notMem
  have fa : ¬∃ t, (k n, t) ∈ d.patterns a := by
    rintro ⟨t, ht⟩
    exact hn (Finset.mem_image.mpr ⟨(k n, t), ht, rfl⟩)
  have he : d.zero = d.centre a (k n) := ha.1 _ (by simp [block, k])
  rw [centre, dite_eq_right fa] at he
  exact d.ne (by simpa [marker, k] using he)

/-- An uncountable set of coordinates constant on every fibre. -/
theorem free : ∃ D : Set Coord, ¬ D.Countable ∧
    ∀ x y, d.proj x = d.proj y → ∀ i ∈ D, x i = y i := by
  let f : CellIndex → Coord := fun a ↦ .inl (a,0)
  refine ⟨range f, ?_, ?_⟩
  · intro hc
    have hi : Injective f := by intro a b h; simpa [f] using h
    have h := mk_le_aleph0_iff.mpr hc.to_subtype
    rw [mk_range_eq f hi] at h
    exact continuum_lt_index.not_ge (h.trans aleph0_le_continuum)
  · rintro x y h i ⟨a, rfl⟩
    exact d.row h a 0

variable [TopologicalSpace B]

instance : TopologicalSpace d.Space := inferInstanceAs (TopologicalSpace (Quotient d.classes))

private theorem quotient_proj : IsQuotientMap d.proj :=
  isQuotientMap_quotient_mk'

/-- Projection is continuous for the product topology. -/
theorem continuous_proj : Continuous d.proj := d.quotient_proj.continuous

instance [CompactSpace B] : CompactSpace d.Space :=
  d.surjective_proj.compactSpace d.continuous_proj

variable [T2Space B]

private theorem closed_relation :
    IsClosed {p : (Coord → B) × (Coord → B) | d.proj p.1 = d.proj p.2} := by
  apply isClosed_iff_frequently.mpr
  intro p hp
  apply d.eq_proj.mpr
  by_cases he : p.1 = p.2
  · exact .inl he
  obtain ⟨i, hi⟩ := Function.ne_iff.mp he
  have hn : ∀ᶠ z : (Coord → B) × (Coord → B) in 𝓝 p, z.1 i ≠ z.2 i :=
    (isOpen_ne_fun ((continuous_apply i).comp continuous_fst)
      ((continuous_apply i).comp continuous_snd)).mem_nhds hi
  obtain ⟨z,hz,hzi⟩ := (hp.and_eventually hn).exists
  obtain ⟨a, ha, _⟩ := d.block_of_ne hz hzi
  refine .inr ⟨a, isClosed_iff_frequently.mp
    ((d.closed_cluster a).prod (d.closed_cluster a)) p ?_⟩
  apply (hp.and_eventually hn).mono
  rintro q ⟨hq,hqi⟩
  obtain ⟨b,hb,hx,hy⟩ := d.block_of_ne hq hqi
  obtain rfl := unique_block ha hb
  exact ⟨hx,hy⟩

instance [CompactSpace B] : T2Space d.Space := by
  have proper : IsProperMap d.proj := by
    refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
      ⟨d.continuous_proj, ?_, ?_⟩
    · intro S hs
      apply d.quotient_proj.isCoinducing.isClosed_preimage.mp
      have h := ((hs.preimage continuous_fst).inter d.closed_relation).isCompact
      convert (h.image continuous_snd).isClosed using 1
      ext x
      simp [mem_image]
    · intro z
      obtain ⟨y, rfl⟩ := d.surjective_proj z
      exact (d.closed_relation.preimage
        (continuous_id.prodMk (continuous_const (y := y)))).isCompact
  have prod := proper.prodMap proper
  have hq := prod.isClosedMap.isQuotientMap prod.continuous
    (d.surjective_proj.prodMap d.surjective_proj)
  exact t2_iff_isClosed_diagonal.mpr (hq.isCoinducing.isClosed_preimage.mp d.closed_relation)

omit [TopologicalSpace B] [T2Space B] in
private theorem cluster_fiber (a : CellIndex) :
    d.proj ⁻¹' {d.proj (d.centre a)} = d.cluster a := by
  ext x
  change d.proj x = d.proj (d.centre a) ↔ _
  rw [d.eq_proj]
  constructor
  · rintro (rfl | ⟨b, hx, hc⟩)
    · exact d.centre_mem a
    · obtain rfl := d.cluster_unique hc (d.centre_mem a)
      exact hx
  · exact fun hx ↦ .inr ⟨a,hx,d.centre_mem a⟩

omit [TopologicalSpace B] [T2Space B] in
private theorem unique_size (a : CellIndex) (p : d.Space)
    (he : #(d.proj ⁻¹' {p}) = label (0, a)) : p = d.proj (d.centre a) := by
  obtain ⟨x, rfl⟩ := d.surjective_proj p
  by_cases h : ∃ b, x ∈ d.cluster b
  · obtain ⟨b,hb⟩ := h
    have hq : d.proj x = d.proj (d.centre b) :=
      d.eq_proj.mpr (.inr ⟨b,hb,d.centre_mem b⟩)
    rw [hq, d.cluster_fiber, d.cluster_size] at he
    obtain rfl : b = a := congrArg Prod.snd (label_injective he)
    exact hq
  have hs : d.proj ⁻¹' {d.proj x} ⊆ {x} := by
    intro y hy
    exact (d.eq_proj.mp hy).resolve_right fun ⟨b,_,hx⟩ ↦ h ⟨b,hx⟩
  have hk := mk_le_mk_of_subset hs
  rw [he, mk_singleton] at hk
  exact False.elim ((aleph0_lt_continuum.trans_le (continuum_le_label _)).not_ge
    (hk.trans one_le_aleph0))

/-- Preservation of fibre sizes suffices to prove rigidity. -/
theorem rigid_of_fiber_card [CompactSpace B] (hc : ∀ (h : d.Space ≃ₜ d.Space) (p : d.Space),
    #(d.proj ⁻¹' {p}) = #(d.proj ⁻¹' {h p})) : RigidSpace d.Space := by
  constructor
  intro h
  have dense := d.surjective_proj.denseRange.comp
    (show DenseRange d.centre from d.dense_centres) d.continuous_proj
  have eq : (h : d.Space → d.Space) = id := by
    apply dense.equalizer h.continuous continuous_id
    funext a
    apply d.unique_size a
    rw [Function.comp_apply, Function.comp_apply, ← hc, d.cluster_fiber, d.cluster_size]
  ext p
  exact congrFun eq p

omit [T2Space B] in
/-- The untouched rows give a continuous copy of a large Cantor cube. -/
theorem contains_cube : ∃ f : (CellIndex → Bool) → d.Space, Continuous f ∧ Injective f := by
  let g : (CellIndex → Bool) → Coord → B := fun x i ↦
    match i with
    | .inl (a,_) => if x a then d.one else d.zero
    | .inr _ => d.zero
  refine ⟨d.proj ∘ g, d.continuous_proj.comp (continuous_pi fun i ↦ ?_), ?_⟩
  · rcases i with ⟨a,n⟩ | p
    · exact (continuous_of_discreteTopology
        (f := fun b : Bool ↦ if b then d.one else d.zero)).comp (continuous_apply a)
    · exact continuous_const
  · intro x y h
    funext a
    have he := d.row h a 0
    simp only [g] at he
    cases hx : x a <;> cases hy : y a <;> simp [hx,hy,d.ne,Ne.symm d.ne] at he ⊢

end TopologyByExample.RigidCubeQuotient.Data

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.RigidCubeQuotient.Interval
section _Consolidated_004

/-!
# A large rigid dyadic continuum

Taking the unit interval for the coordinate space makes the cube and its quotient path connected
and locally path connected. Two coordinates that are constant on every fiber leave enough room
for an embedded square, so deleting countably many points still leaves nonconstant paths.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal

namespace TopologyByExample.RigidCubeQuotient

/-- The endpoints mark the coordinates in the interval cube. -/
def endpoints : Data unitInterval := ⟨0, 1, zero_ne_one, mk_unitInterval.le⟩

/-- The interval cube is a continuous image of a Cantor cube by grouping the coordinates. -/
theorem dyadic_interval_cube (J : Type) : DyadicSpace (J → unitInterval) := by
  have h : DyadicSpace unitInterval := CompactHausdorff.compact_metrizable_dyadic
  obtain ⟨_, _, he | ⟨I, f, hf, hs⟩⟩ := h.out
  · exact (he.false 0).elim
  let g (x : J × I → Bool) (j : J) := f fun i ↦ x (j, i)
  refine ⟨inferInstance, inferInstance, .inr ⟨J × I, g, ?_, ?_⟩⟩
  · exact continuous_pi fun j ↦ hf.comp (continuous_pi fun i ↦ continuous_apply (j, i))
  · intro y
    choose v hv using fun j ↦ hs (y j)
    exact ⟨fun p ↦ v p.1 p.2, funext hv⟩

/-- Two free coordinates give a copy of the square. For any countable set choose a vertical
segment missing it, using the value of the first coordinate. -/
private theorem no_countable_dispersion {X I : Type} [TopologicalSpace X]
    {q : (I → unitInterval) → X} (hq : Continuous q)
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i) :
    ¬HasCountableDispersionSet X := by
  classical
  obtain ⟨D, hD, he⟩ := hfree
  obtain ⟨i, hi, j, hj, hij⟩ := (show D.Infinite from fun h ↦ hD h.countable).nontrivial
  let read (z : X) := invFun q z i
  have hread (x : I → unitInterval) : read (q x) = x i := he _ _ (invFun_eq ⟨x, rfl⟩) i hi
  intro h
  obtain ⟨S, hS, htd⟩ := h.exists_set
  have hsub : ¬ Ioo (0 : unitInterval) 1 ⊆ read '' S :=
    fun hs ↦ UnitInterval.not_countable_Ioo zero_lt_one ((hS.image read).mono hs)
  obtain ⟨t, -, ht⟩ := not_subset.mp hsub
  let line (u : unitInterval) := update (fun _ : I ↦ u) i t
  have hline : Continuous line := (continuous_pi fun _ ↦ continuous_id).update i continuous_const
  have havoid : range (q ∘ line) ⊆ Sᶜ := by
    rintro _ ⟨u, rfl⟩ hu
    exact ht ⟨_, hu, (hread (line u)).trans (update_self _ _ _)⟩
  have hone := htd _ havoid (isPreconnected_range (hq.comp hline))
  have hsame : q (line 0) = q (line 1) := hone (mem_range_self _) (mem_range_self _)
  exact zero_ne_one (α := unitInterval) (by simpa [line, hij.symm] using he _ _ hsame j hj)

/-- The interval quotient of the labelled cube. -/
abbrev Continuum := endpoints.Space

namespace Continuum

/-- The quotient is rigid because its label sizes are topological invariants. -/
theorem rigid : RigidSpace Continuum := by
  have : DyadicSpace (Coord → unitInterval) := dyadic_interval_cube _
  exact endpoints.rigid_of_fiber_card
    (fiber_card endpoints.continuous_proj endpoints.surjective_proj endpoints.free endpoints.cut)

/-- Composing the cube presentation with the quotient gives dyadicity. -/
theorem dyadic : DyadicSpace Continuum := by
  obtain ⟨_, _, he | ⟨J, f, hf, hs⟩⟩ := (dyadic_interval_cube Coord).out
  · exact (he.false (fun _ ↦ 0)).elim
  exact ⟨inferInstance, inferInstance, .inr ⟨J, endpoints.proj ∘ f,
    endpoints.continuous_proj.comp hf, endpoints.surjective_proj.comp hs⟩⟩

/-- A large Cantor cube embeds using the reserved coordinates. -/
theorem large : 2 ^ 𝔠 < #Continuum := by
  obtain ⟨f, _, hi⟩ := endpoints.contains_cube
  have h := mk_le_of_injective hi
  rw [mk_arrow, lift_id, lift_id, mk_bool] at h
  exact RigidCellLabels.large_index.trans ((cantor _).trans_le h)

/-- A countable deletion still leaves some nonconstant paths. -/
theorem no_dispersion : ¬HasCountableDispersionSet Continuum :=
  no_countable_dispersion endpoints.continuous_proj endpoints.free

/-- Paths in the cube descend to paths in the quotient. -/
theorem pathConnected : PathConnectedSpace Continuum := by
  have : PathConnectedSpace unitInterval := UnitInterval.pathConnectedSpace
  exact endpoints.surjective_proj.pathConnectedSpace endpoints.continuous_proj

/-- A quotient of a locally path-connected space is locally path connected. -/
theorem locallyPathConnected : LocallyPathConnectedSpace Continuum := by
  have : PathConnectedSpace unitInterval := UnitInterval.pathConnectedSpace
  have : LocallyPathConnectedSpace unitInterval := UnitInterval.locallyPathConnectedSpace
  exact (IsQuotientMap.of_surjective_continuous endpoints.surjective_proj
    endpoints.continuous_proj).locallyPathConnectedSpace

end Continuum

end TopologyByExample.RigidCubeQuotient

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.RigidCubeQuotient.Properties
section _Consolidated_005

/-!
# Further properties of the rigid interval quotient

The labelled interval quotient has cardinality greater than `2 ^ 𝔠`, so its weight exceeds the
continuum. A dyadic compactum of this weight contains an embedded copy of the Stone–Čech
compactification of the natural numbers, and it is not separable. Paths in the quotient can be
replaced by arcs, so it is arc connected and locally arc connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.RigidCubeQuotient.Continuum

open CompactHausdorff

/-- The quotient has cardinality greater than `2 ^ 𝔠`. -/
theorem not_cardinalityAtMostTwoToContinuum : ¬Cardinal.mk Continuum ≤ 2 ^ Cardinal.continuum :=
  large.not_ge

/-- The weight of the quotient exceeds the continuum. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Continuum :=
  fun _ ↦ large.not_ge weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

/-- The quotient is not separable. -/
theorem not_separableSpace : ¬SeparableSpace Continuum :=
  fun _ ↦ not_weightAtMostContinuum separable_regular_weightAtMostContinuum

/-- The quotient is not second countable. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology Continuum :=
  fun _ ↦ not_weightAtMostContinuum secondCountable_weightAtMostContinuum

/-- A dyadic compactum of weight above the continuum contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Continuum :=
  have : DyadicSpace Continuum := dyadic
  dyadic_not_weightAtMostContinuum_containsBetaNat not_weightAtMostContinuum

/-- The quotient is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Continuum :=
  have : PathConnectedSpace Continuum := pathConnected
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- The quotient is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Continuum :=
  have : LocallyPathConnectedSpace Continuum := locallyPathConnected
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

end TopologyByExample.RigidCubeQuotient.Continuum

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.RigidCubeQuotient.Puncture
section _Consolidated_006

/-!
# Removing the origin from the rigid interval quotient

The origin has a singleton fiber. Removing its image leaves a rigid, locally compact,
arc-connected, locally arc-connected space. The images of the unit vectors in the free
coordinates form a closed discrete subspace. Each row has countably many distinguished unit
vectors, and a choice of basic neighborhoods of all of them uses only countably many other rows.
Hajnal's free-set lemma chooses one row per level so that the chosen neighborhoods impose
compatible requirements; this shows that the puncture is neither normal nor countably
metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Topology Set Function Filter TopologicalSpace Cardinal

namespace TopologyByExample.RigidCubeQuotient.Puncture

open RigidCellLabels CompactHausdorff

/-- The point removed from the quotient. -/
def origin : RigidCubeQuotient.Continuum := endpoints.proj (fun _ ↦ 0)

/-- The open complement of the image of the origin. -/
abbrev X := ↥({origin}ᶜ : Set RigidCubeQuotient.Continuum)

/-- The puncture is an open subspace of a compact Hausdorff space. -/
theorem locallyCompactSpace : LocallyCompactSpace X :=
  isClosed_singleton.isOpen_compl.locallyCompactSpace

/-- Every homeomorphism of the puncture extends to the compact quotient. -/
theorem rigidSpace : RigidSpace X := by
  have : RigidSpace RigidCubeQuotient.Continuum := Continuum.rigid
  exact ⟨fun h ↦ Homeomorph.ext fun x ↦
    Subtype.ext ((RigidSpace.puncture_homeomorph h).2 x)⟩

/-- Raising all coordinates to a common lower bound joins any nonzero vector to the top
of the cube through nonzero vectors. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace X := by
  suffices PathConnectedSpace X from injectivelyPathConnectedSpace_of_t2_pathPreconnected
  apply isPathConnected_iff_pathConnectedSpace.mp
  have ht : endpoints.proj (fun _ ↦ 1) ≠ origin := by
    intro h
    exact one_ne_zero (congrFun (endpoints.zero_fiber _ h) (.inl (a₀, 0)))
  refine ⟨_, ht, ?_⟩
  rintro y hy
  obtain ⟨x, rfl⟩ := endpoints.surjective_proj y
  let f (t : unitInterval) (i : Coord) := max (x i) t
  have hc : Continuous f := continuous_pi fun _ ↦ continuous_const.max continuous_id
  have h0 : f 0 = x := funext fun _ ↦ max_eq_left (unitInterval.nonneg _)
  have h1 : f 1 = fun _ ↦ 1 := funext fun _ ↦ max_eq_right (unitInterval.le_one _)
  apply JoinedIn.symm
  refine ⟨⟨⟨endpoints.proj ∘ f, endpoints.continuous_proj.comp hc⟩,
    congrArg endpoints.proj h0, congrArg endpoints.proj h1⟩, ?_⟩
  intro t he
  have hzero := endpoints.zero_fiber (f t) he
  apply hy
  apply congrArg endpoints.proj
  funext i
  exact le_antisymm ((le_max_left _ _).trans_eq (congrFun hzero i)) (unitInterval.nonneg _)

/-- Local arc connectedness survives the puncture. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace X := by
  have : LocallyPathConnectedSpace RigidCubeQuotient.Continuum := Continuum.locallyPathConnected
  have : LocallyPathConnectedSpace X := isClosed_singleton.isOpen_compl.locallyPathConnectedSpace
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- Removing a point still leaves a copy of the Stone–Čech compactification of the naturals. -/
theorem containsBetaNat : ContainsBetaNat X := by
  have : DyadicSpace RigidCubeQuotient.Continuum := Continuum.dyadic
  let e : OnePoint X ≃ₜ RigidCubeQuotient.Continuum :=
    OnePoint.equivOfIsEmbeddingOfRangeEq origin Subtype.val IsEmbedding.subtypeVal Subtype.range_val
  exact onePoint_containsBetaNat_reflects ((Homeomorph.containsBetaNat_iff e).mpr
    (dyadic_not_weightAtMostContinuum_containsBetaNat Continuum.not_weightAtMostContinuum))

/-- A countable dense subset of the puncture would give one in the full space. -/
theorem not_separableSpace : ¬SeparableSpace X := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have : SeparableSpace RigidCubeQuotient.Continuum := by
    refine ⟨insert origin (Subtype.val '' D), (hc.image _).insert _, fun x ↦ ?_⟩
    by_cases he : x = origin
    · exact subset_closure (mem_insert_iff.mpr (.inl he))
    have hm := image_closure_subset_closure_image continuous_subtypeVal
      (mem_image_of_mem Subtype.val (hd (⟨x, he⟩ : X)))
    exact closure_mono (subset_insert _ _) hm
  exact Continuum.not_weightAtMostContinuum separable_regular_weightAtMostContinuum

open Classical in
/-- The unit vector on a marked row. -/
def spike (s : CellIndex × ℕ) : Coord → unitInterval :=
  fun i ↦ if i = .inl s then 1 else 0

/-- Project a unit vector into the puncture. -/
def point (s : CellIndex × ℕ) : X :=
  ⟨endpoints.proj (spike s), fun h ↦ one_ne_zero (α := unitInterval)
    ((show (1 : unitInterval) = spike s (.inl s) by simp [spike]).trans
      (congrFun (endpoints.zero_fiber _ h) (.inl s)))⟩

/-- Unit vectors lie in distinct classes. -/
theorem point_injective : Injective point := by
  intro s t h
  have e := endpoints.row (x := spike s) (y := spike t) (congrArg Subtype.val h) s.1 s.2
  by_contra hn
  simp [spike, hn] at e

/-- Adding the origin closes any set of unit vectors in the cube. -/
private theorem closed_spikes (S : Set (CellIndex × ℕ)) :
    IsClosed (insert (fun _ ↦ 0) (spike '' S)) := by
  apply isClosed_iff_frequently.mpr
  intro x hx
  by_cases he : x = fun _ ↦ 0
  · exact .inl he
  obtain ⟨i, hi⟩ := Function.ne_iff.mp he
  have hn : ∀ᶠ y : Coord → unitInterval in 𝓝 x, y i ≠ 0 :=
    (isOpen_ne_fun (continuous_apply i) continuous_const).mem_nhds hi
  have hz {y : Coord → unitInterval} (hy : y ∈ insert (fun _ ↦ 0) (spike '' S))
      (hyi : y i ≠ 0) : ∃ s ∈ S, y = spike s ∧ i = .inl s := by
    rcases hy with rfl | ⟨s, hs, rfl⟩
    · exact (hyi rfl).elim
    exact ⟨s, hs, rfl, by_contra fun h ↦ hyi (ite_eq_right h)⟩
  obtain ⟨y, hy, hyi⟩ := (hx.and_eventually hn).exists
  obtain ⟨s, hs, -, his⟩ := hz hy hyi
  refine .inr ⟨s, hs, Eq.symm ?_⟩
  apply isClosed_iff_frequently.mp (isClosed_singleton (x := spike s))
  apply (hx.and_eventually hn).mono
  rintro y ⟨hy, hyi⟩
  obtain ⟨t, -, rfl, hit⟩ := hz hy hyi
  exact congrArg spike (Sum.inl.inj (hit.symm.trans his))

/-- Every subfamily of the projected unit vectors is closed in the puncture. -/
theorem closed_points (S : Set (CellIndex × ℕ)) : IsClosed (point '' S) := by
  have he : point '' S = (Subtype.val : X → RigidCubeQuotient.Continuum) ⁻¹'
      (endpoints.proj '' insert (fun _ ↦ 0) (spike '' S)) := by
    ext x
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact ⟨spike s, .inr ⟨s, hs, rfl⟩, rfl⟩
    · rintro ⟨y, rfl | ⟨s, hs, rfl⟩, e⟩
      · exact (x.property e.symm).elim
      exact ⟨s, hs, Subtype.ext e⟩
  rw [he]
  exact (endpoints.continuous_proj.isClosedMap _ (closed_spikes S)).preimage continuous_subtypeVal

/-- The closed discrete set of unit vectors witnesses failure of limit point compactness. -/
theorem not_limitPointCompact : ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  have : Nonempty CellIndex := ⟨a₀⟩
  obtain ⟨x, hx⟩ := h (range point) (infinite_range_of_injective point_injective)
  let S := {s | point s ≠ x}
  have hne : x ∉ point '' S := fun ⟨_, hn, he⟩ ↦ hn he
  obtain ⟨_, ⟨hn, ⟨s, rfl⟩⟩, he⟩ :=
    accPt_iff_nhds.mp hx _ ((closed_points S).isOpen_compl.mem_nhds hne)
  exact hn ⟨s, he, rfl⟩


/-- Choose a sequence of rows so no selected row occurs among the coordinates used at
another selected row. -/
private theorem free_rows (F : CellIndex → ℕ → Finset Coord) :
    ∃ r : ℕ → CellIndex, ∀ n m, n ≠ m → Sum.inl (r m, m) ∉ F (r n) n := by
  let labelOf : Coord → CellIndex := Sum.elim Prod.fst Sigma.fst
  let H (a : CellIndex) := ⋃ n, labelOf '' (F a n : Set Coord)
  have hc (a : CellIndex) : #(H a) ≤ ℵ₀ := mk_le_aleph0_iff.mpr
    (countable_iUnion fun n ↦ (F a n).countable_toSet.image labelOf).to_subtype
  obtain ⟨S, hS, hfree⟩ := Hajnal.regular_free_subset (I := ℝ) H ℵ₀ (Order.succ 𝔠)
    le_rfl (by rw [mk_real]; exact aleph0_lt_continuum)
    (by rw [mk_real]; exact Order.lt_succ _)
    (isRegular_succ aleph0_le_continuum) (Order.succ_le_of_lt continuum_lt_index) hc
  have : Infinite S := infinite_iff.mpr
    (aleph0_le_continuum.trans ((Order.lt_succ _).le.trans_eq hS.symm))
  let f := Infinite.natEmbedding S
  refine ⟨fun n ↦ (f n).val, fun n m hnm hm ↦ ?_⟩
  exact hfree (f n).property (f m).property
    (fun he ↦ hnm (f.injective (Subtype.ext he)))
    (mem_iUnion.mpr ⟨n, ⟨_, hm, rfl⟩⟩)

/-- If the nth open set contains the nth level, these open sets have a common point. -/
private theorem common_point (G : ℕ → Set X) (ho : ∀ n, IsOpen (G n))
    (hg : ∀ a n, point (a, n) ∈ G n) : ∃ x, ∀ n, x ∈ G n := by
  classical
  let U (n : ℕ) := endpoints.proj ⁻¹' (Subtype.val '' G n)
  have hu (n : ℕ) : IsOpen (U n) :=
    (isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal _ (ho n)).preimage
      endpoints.continuous_proj
  have hbas (a : CellIndex) (n : ℕ) :
      ∃ F : Finset Coord, ∀ x : Coord → unitInterval,
        (∀ i ∈ F, x i = spike (a, n) i) → x ∈ U n := by
    obtain ⟨F, V, hv, hsub⟩ := isOpen_pi_iff.mp (hu n) (spike (a, n)) ⟨_, hg a n, rfl⟩
    exact ⟨F, fun x hx ↦ hsub fun i hi ↦ (hx i hi).symm ▸ (hv i hi).2⟩
  choose F hF using hbas
  obtain ⟨r, hr⟩ := free_rows F
  let x (i : Coord) : unitInterval := if ∃ m, i = .inl (r m, m) then 1 else 0
  have hx (n : ℕ) : x ∈ U n := by
    apply hF (r n) n
    intro i hi
    by_cases h : i = .inl (r n, n)
    · simp [x, spike, h]
    · have he : ¬∃ m, i = .inl (r m, m) := by
        rintro ⟨m, rfl⟩
        exact hr n m (fun e ↦ h (e ▸ rfl)) hi
      simp [x, he, spike, h]
  obtain ⟨z, _, hz⟩ := hx 0
  refine ⟨z, fun n ↦ ?_⟩
  obtain ⟨w, hw, he⟩ := hx n
  exact (show w = z from Subtype.ext (he.trans hz.symm)) ▸ hw

/-- The zeroth level cannot be separated from the other levels. -/
theorem not_normalSpace : ¬NormalSpace X := by
  intro h
  let S := {s : CellIndex × ℕ | s.2 = 0}
  have hd : Disjoint (point '' S) (point '' Sᶜ) := by
    apply disjoint_left.mpr
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
    exact hb (point_injective he ▸ ha)
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ :=
    normal_separation (closed_points S) (closed_points Sᶜ) hd
  let G (n : ℕ) := if n = 0 then U else V
  have ho (n : ℕ) : IsOpen (G n) := by unfold G; split <;> assumption
  have hg (a : CellIndex) (n : ℕ) : point (a, n) ∈ G n := by
    unfold G
    split
    · exact hU (mem_image_of_mem point ‹n = 0›)
    · exact hV (mem_image_of_mem point ‹n ≠ 0›)
  obtain ⟨x, hx⟩ := common_point G ho hg
  exact disjoint_left.mp huv (show x ∈ U from hx 0) (show x ∈ V from hx 1)

/-- The tails of the levels form a decreasing sequence of closed sets with empty intersection
for which every choice of open supersets has nonempty intersection. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace X := by
  intro h
  let F (n : ℕ) := point '' {s : CellIndex × ℕ | n ≤ s.2}
  have hm : Antitone F := fun _ _ hnm ↦ image_mono fun _ hs ↦ hnm.trans hs
  have he : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨s, _, rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨t, ht, hts⟩ := mem_iInter.mp hx (s.2 + 1)
    obtain rfl := point_injective hts
    exact Nat.not_succ_le_self _ ht
  obtain ⟨G, ho, hg, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace
    F (fun n ↦ closed_points _) hm he
  obtain ⟨x, hx⟩ := common_point G ho (fun a n ↦ hg n ⟨(a, n), le_refl n, rfl⟩)
  exact eq_empty_iff_forall_notMem.mp hG x (mem_iInter.mpr hx)

end TopologyByExample.RigidCubeQuotient.Puncture

end

end _Consolidated_006
