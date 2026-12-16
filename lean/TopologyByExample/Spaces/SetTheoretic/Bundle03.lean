/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.SetTheoretic.Bundle03`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.RudinPart02
section _Consolidated_001

/-!
# Rudin's Dowker and related spaces (part 2)

Consolidated module combining the following components:
- `RudinCone`: Rudin's downward cone lemma
- `RudinNotCountablyParacompact`: Rudin's space is not countably paracompact
- `RudinRecurrentIndex`: Recurrent cofinal indices
- `RudinLowCofinality`: Simultaneous bounds for the low-cofinality coordinates
- `RudinMixedLimit`: Simultaneous limits of paired coordinate chains
- `RudinPairChain`: Recursion of paired witnesses below an ambient endpoint
- `RudinSeparationCone`: Separation cones below endpoints of uncountable cofinality
- `RudinCellBounds`: Coordinate suprema and clopen coordinate cuts
- `RudinCellRefinement`: Local disjoint refinements for Rudin's space
- `RudinOpenPartitions`: Open partitions and countable common refinements
- `RudinPartitionSequence`: Refinement through the countable ordinals
- `RudinCollectionwiseNormal`: Collectionwise normality and the Dowker property

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Rudin's downward cone lemma -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- An open set containing a strict tail cone at one stratum contains a cone
at the preceding stratum. -/
theorem exists_cone_below {n : ℕ} (hn : 1 ≤ n) {U : Set Space} (hU : IsOpen U)
    {f : Space} (hf : f ∈ stratum (n + 1))
    (hcone : ∀ x ∈ stratum (n + 1), TailLT (n + 1) f.coord x.coord → x ∈ U) :
    ∃ g ∈ stratum n, ∀ x ∈ stratum n, TailLT n g.coord x.coord → x ∈ U := by
  classical
  by_contra! h
  let S : Set Space := stratum n \ U
  have hcofinal : ∀ g ∈ stratum n, ∃ x ∈ S, TailLT n g.coord x.coord := by
    intro g hg
    obtain ⟨x, hx, hgx, hxU⟩ := h g hg
    exact ⟨x, ⟨hx, hxU⟩, hgx⟩
  let lower : Ambient := Function.update f.coord n (zero n)
  have hlower : ∀ k, n ≤ k → lower k < top k := by
    intro k hk
    by_cases hkn : k = n
    · subst k
      simpa only [lower, Function.update_self, zero, top, ← ordinal_lt_ordinal,
        ordinal_coordinate] using Ordinal.omega_pos (n + 1)
    · simpa only [lower, Function.update_of_ne hkn] using hf.2 k (by omega)
  obtain ⟨c, hclower, hcstrict⟩ := exists_strict_tail_chain hn (S := S)
    (fun _ hx ↦ hx.1) hcofinal lower hlower
  obtain ⟨x, hx, hxord, hxcl⟩ := exists_strict_tail_chain_limit
    (fun a ↦ (c a).val) (fun a ↦ (c a).property.1) hcstrict
  have hfx : TailLT (n + 1) f.coord x.coord := by
    intro k hk
    let a : Index n := Classical.choice inferInstance
    have hfl : f.coord k < (c a).val.coord k := by
      simpa only [lower, Function.update_of_ne (show k ≠ n by omega)] using
        hclower a k (by omega)
    apply hfl.trans_le
    apply ordinal_le_ordinal.1
    rw [hxord]
    exact Ordinal.le_iSup (fun a ↦ ordinal ((c a).val.coord k)) a
  have hxU : x ∈ U := hcone x hx hfx
  have hxnotU : x ∈ Uᶜ := (closure_minimal (by
    rintro _ ⟨a, rfl⟩
    exact (c a).property.2) hU.isClosed_compl) hxcl
  exact hxnotU hxU

/-- Finitely many applications of the cone lemma descend to the first stratum. -/
theorem exists_cone_at_one {U : Set Space} (hU : IsOpen U) (m : ℕ)
    (hcone : ∃ f ∈ stratum (m + 1),
      ∀ x ∈ stratum (m + 1), TailLT (m + 1) f.coord x.coord → x ∈ U) :
    ∃ f ∈ stratum 1, ∀ x ∈ stratum 1, TailLT 1 f.coord x.coord → x ∈ U := by
  induction m with
  | zero => exact hcone
  | succ m ih =>
    obtain ⟨f, hf, hfc⟩ := hcone
    exact ih (exists_cone_below (by omega : 1 ≤ m + 1) hU hf hfc)

/-- An open neighbourhood of a closed tail contains a cone in the first stratum. -/
theorem exists_cone_of_closedTail {U : Set Space} (hU : IsOpen U) (n : ℕ)
    (hDU : closedTail n ⊆ U) :
    ∃ f ∈ stratum 1, ∀ x ∈ stratum 1, TailLT 1 f.coord x.coord → x ∈ U := by
  apply exists_cone_at_one hU n
  obtain ⟨f, hf⟩ := stratum_nonempty (by omega : 1 ≤ n + 1)
  exact ⟨f, hf, fun x hx _ ↦ hDU (stratum_succ_subset_closedTail n hx)⟩

end TopologyByExample.RudinDowker
end

/-! ## Rudin's space is not countably paracompact -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Any sequence of open neighbourhoods of Rudin's decreasing closed tails has
nonempty intersection. -/
theorem iInter_open_closedTail_nonempty (U : ℕ → Set Space)
    (hU : ∀ n, IsOpen (U n)) (hDU : ∀ n, closedTail n ⊆ U n) :
    (⋂ n, U n).Nonempty := by
  classical
  choose f hf hcone using fun n ↦ exists_cone_of_closedTail (hU n) n (hDU n)
  obtain ⟨x, hx, hfx⟩ := exists_stratum_above (n := 1) le_rfl
    (ι := ℕ) (by simp) (fun i k ↦ ordinal ((f i).coord k)) (by
      intro i k hk
      simpa only [top, ordinal_coordinate] using ordinal_lt_ordinal.2 ((hf i).2 k hk))
  refine ⟨x, mem_iInter.2 fun n ↦ hcone n x hx (fun k hk ↦ ?_)⟩
  exact ordinal_lt_ordinal.1 (hfx n k hk)

/-- **Rudin's obstruction.** The space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := by
  intro h
  let := h
  obtain ⟨U, hUo, hDU, -, hcl⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
      isClosed_closedTail closedTail_antitone iInter_closedTail
  obtain ⟨x, hx⟩ := iInter_open_closedTail_nonempty U hUo hDU
  have hxcl : x ∈ ⋂ n, closure (U n) := mem_iInter.2 fun n ↦ subset_closure (mem_iInter.1 hx n)
  simp only [hcl, mem_empty_iff_false] at hxcl

end TopologyByExample.RudinDowker
end

/-! ## Recurrent cofinal indices -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- A small enough nonempty type can be listed so that each value occurs
arbitrarily late in the regular ordinal index. -/
theorem exists_recurrent_index_map (n : ℕ) (R : Type) [Nonempty R]
    (hR : Cardinal.mk R ≤ Cardinal.aleph (n + 1)) :
    ∃ r : Index n → R, ∀ a : Index n, ∀ b : R, ∃ c, a < c ∧ r c = b := by
  classical
  have hcard : Cardinal.mk (Index n × R) = Cardinal.mk (Index n) := by
    rw [Cardinal.mk_prod, cardinal_index, Cardinal.lift_id, Cardinal.lift_id]
    exact Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph _) hR (Cardinal.mk_ne_zero R)
  let e : Index n × R ≃ Index n := Classical.choice (Cardinal.eq.1 hcard)
  refine ⟨fun c ↦ (e.symm c).2, ?_⟩
  intro a b
  by_contra! h
  have hle (i : Index n) : e (i, b) ≤ a := by
    by_contra hle
    exact h (e (i, b)) (lt_of_not_ge hle) (by simp)
  let g : Index n → Iio (Order.succ a) := fun i ↦
    ⟨e (i, b), Order.lt_succ_iff.2 (hle i)⟩
  have hg : Function.Injective g := by
    intro i j hij
    exact (Prod.mk.inj (e.injective (congrArg Subtype.val hij))).1
  have hc := Cardinal.mk_le_of_injective hg
  rw [cardinal_index] at hc
  exact (cardinal_initial_lt (Order.succ a)).not_ge hc

/-- A tuple of one cofinal index for each of finitely many successor alephs. -/
abbrev CofinalityTuple (n : ℕ) : Type := ∀ i : Fin (n + 1), Index i.val

/-- There are at most `ℵ_(n+1)` such finite tuples. -/
theorem cardinal_cofinalityTuple_le (n : ℕ) :
    Cardinal.mk (CofinalityTuple n) ≤ Cardinal.aleph (n + 1) := by
  classical
  have embeddings : ∀ i : Fin (n + 1), Nonempty (Index i.val ↪ Index n) := by
    intro i
    apply (Cardinal.le_def _ _).1
    rw [cardinal_index, cardinal_index]
    exact Cardinal.aleph.monotone (by exact_mod_cast (show i.val + 1 ≤ n + 1 by omega))
  let e (i : Fin (n + 1)) : Index i.val ↪ Index n := Classical.choice (embeddings i)
  let f : CofinalityTuple n → (Fin (n + 1) → Index n) := fun r i ↦ e i (r i)
  have hf : Function.Injective f := by
    intro r s hrs
    funext i
    exact (e i).injective (congrFun hrs i)
  apply (Cardinal.mk_le_of_injective hf).trans
  simp only [Cardinal.mk_arrow, cardinal_index, Cardinal.lift_id, Cardinal.mk_fintype,
    Fintype.card_fin, Cardinal.power_natCast]
  exact Cardinal.power_nat_le (Cardinal.aleph0_le_aleph (n + 1))

/-- The finite cofinality tuples admit a recurrent enumeration. -/
theorem exists_recurrent_cofinalityTuple (n : ℕ) :
    ∃ r : Index n → CofinalityTuple n,
      ∀ a : Index n, ∀ b : CofinalityTuple n, ∃ c, a < c ∧ r c = b :=
  exists_recurrent_index_map n (CofinalityTuple n) (cardinal_cofinalityTuple_le n)

end TopologyByExample.RudinDowker
end

/-! ## Simultaneous bounds for the low-cofinality coordinates -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Coordinates whose endpoint cofinality is at most the specified finite aleph. -/
def LowCofinality (n : ℕ) (t : Ambient) (k : ℕ) : Prop :=
  (ordinal (t k)).cof ≤ Cardinal.aleph (n + 1)

/-- Choose the finite cofinality class of a low-cofinality coordinate. -/
def cofinalityClass (n : ℕ) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (k : ℕ)
    (hk : LowCofinality n t k) : Fin (n + 1) :=
  ⟨(exists_finite_aleph_index (ht k) n hk).choose,
    Nat.lt_succ_of_le (exists_finite_aleph_index (ht k) n hk).choose_spec.1⟩

/-- The chosen class has exactly the coordinate's cofinality. -/
theorem cofinalityClass_spec (n : ℕ) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (k : ℕ) (hk : LowCofinality n t k) :
    (ordinal (t k)).cof = Cardinal.aleph ((cofinalityClass n t ht k hk).val + 1) :=
  (exists_finite_aleph_index (ht k) n hk).choose_spec.2

/-- A cofinal coordinate sequence in the indicated class; zero if the class does not match. -/
def coordinateSequence (t : Ambient) (k i : ℕ) : Index i → Ordinal.{0} :=
  if h : (ordinal (t k)).cof = Cardinal.aleph (i + 1) then
    (exists_cofinal_index_map h).choose else fun _ ↦ 0

/-- A matching coordinate sequence stays below its endpoint. -/
theorem coordinateSequence_lt (t : Ambient) (k i : ℕ)
    (h : (ordinal (t k)).cof = Cardinal.aleph (i + 1)) (a : Index i) :
    coordinateSequence t k i a < ordinal (t k) := by
  simpa only [coordinateSequence, dite_eq_left h] using
    (exists_cofinal_index_map h).choose_spec.2.1 a

/-- Matching coordinate sequences are increasing. -/
theorem coordinateSequence_strictMono (t : Ambient) (k i : ℕ)
    (h : (ordinal (t k)).cof = Cardinal.aleph (i + 1)) :
    StrictMono (coordinateSequence t k i) := by
  simpa only [coordinateSequence, dite_eq_left h] using
    (exists_cofinal_index_map h).choose_spec.1

/-- Matching coordinate sequences are strictly cofinal. -/
theorem exists_lt_coordinateSequence (t : Ambient) (k i : ℕ)
    (h : (ordinal (t k)).cof = Cardinal.aleph (i + 1))
    {b : Ordinal.{0}} (hb : b < ordinal (t k)) :
    ∃ a, b < coordinateSequence t k i a := by
  simpa only [coordinateSequence, dite_eq_left h] using
    (exists_cofinal_index_map h).choose_spec.2.2 b hb

/-- One finite tuple of cofinal indices exceeds all the low-coordinate lower bounds. -/
theorem exists_cofinalityTuple_above (n : ℕ) (t lower : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (hlower : ∀ k, lower k < t k) :
    ∃ r : CofinalityTuple n, ∀ k (hk : LowCofinality n t k),
      ordinal (lower k) < coordinateSequence t k
        (cofinalityClass n t ht k hk).val (r (cofinalityClass n t ht k hk)) := by
  classical
  have choice_exists (i : Fin (n + 1)) (k : ℕ) :
      ∃ a : Index i.val,
        (ordinal (t k)).cof = Cardinal.aleph (i.val + 1) →
          ordinal (lower k) < coordinateSequence t k i.val a := by
    by_cases hi : (ordinal (t k)).cof = Cardinal.aleph (i.val + 1)
    · obtain ⟨a, ha⟩ := exists_lt_coordinateSequence t k i.val hi
        (ordinal_lt_ordinal.2 (hlower k))
      exact ⟨a, fun _ ↦ ha⟩
    · exact ⟨Classical.choice inferInstance, fun h ↦ False.elim (hi h)⟩
  choose a ha using choice_exists
  have upper_exists (i : Fin (n + 1)) : ∃ b : Index i.val, ∀ k, a i k < b := by
    exact exists_index_above (by simp) (a i)
  choose r hr using upper_exists
  refine ⟨r, fun k hk ↦ ?_⟩
  let i := cofinalityClass n t ht k hk
  have hi : (ordinal (t k)).cof = Cardinal.aleph (i.val + 1) :=
    cofinalityClass_spec n t ht k hk
  exact (ha i k hi).trans (coordinateSequence_strictMono t k i.val hi (hr i k))

end TopologyByExample.RudinDowker
end

/-! ## Simultaneous limits of paired coordinate chains -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Paired chains with recurrent low-coordinate parameters have a common
adherence point, with both members of one pair in every neighbourhood. -/
theorem exists_mixed_pair_limit (n : ℕ) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof)
    (r : Index n → CofinalityTuple n)
    (hr : ∀ a b, ∃ c, a < c ∧ r c = b)
    (q : Index n → Bool → Space)
    (hbound : ∀ a c k, (q a c).coord k ≤ t k)
    (hcof : ∀ a c k, (ordinal ((q a c).coord k)).cof ≤ Cardinal.aleph (n + 1))
    (hstrict : ∀ a b, a < b → ∀ c d k, ¬LowCofinality n t k →
      (q a c).coord k < (q b d).coord k)
    (hlow : ∀ a c k (hk : LowCofinality n t k),
      coordinateSequence t k (cofinalityClass n t ht k hk).val
        (r a (cofinalityClass n t ht k hk)) < ordinal ((q a c).coord k)) :
    ∃ x : Space, ∀ U : Set Space, IsOpen U → x ∈ U → ∃ a, ∀ c, q a c ∈ U := by
  classical
  let s : ℕ → Ordinal.{0} := fun k ↦ ⨆ a, ordinal ((q a false).coord k)
  have hpoint_lt (a : Index n) (c : Bool) (k : ℕ) (hk : ¬LowCofinality n t k) :
      ordinal ((q a c).coord k) < ordinal (t k) := by
    apply lt_of_le_of_ne (ordinal_le_ordinal.2 (hbound a c k))
    intro he
    exact hk (by simpa only [LowCofinality, he] using hcof a c k)
  have hslt (k : ℕ) (hk : ¬LowCofinality n t k) : s k < ordinal (t k) := by
    apply Ordinal.iSup_lt_of_lt_cof
    · rw [cardinal_index]
      exact lt_of_not_ge hk
    · exact fun a ↦ hpoint_lt a false k hk
  have hscof (k : ℕ) (hk : ¬LowCofinality n t k) :
      (s k).cof = Cardinal.aleph (n + 1) := by
    apply cof_iSup_index
    intro a b hab
    exact ordinal_lt_ordinal.2 (hstrict a b hab false false k hk)
  let f : Ambient := fun k ↦ if hk : LowCofinality n t k then t k
    else coordinate k (s k) ((hslt k hk).le.trans (ordinal_le _))
  have hflow (k : ℕ) (hk : LowCofinality n t k) : f k = t k := by
    simp only [f, dite_eq_left hk]
  have hfhigh (k : ℕ) (hk : ¬LowCofinality n t k) : ordinal (f k) = s k := by
    simp only [f, dite_eq_right hk, ordinal_coordinate]
  have hfc : ∃ i : ℕ, ∀ k, ℵ₀ < (ordinal (f k)).cof ∧
      (ordinal (f k)).cof < Cardinal.aleph i := by
    refine ⟨n + 2, fun k ↦ ?_⟩
    have haleph : Cardinal.aleph (n + 1) < Cardinal.aleph (↑(n + 2)) :=
      Cardinal.aleph.strictMono (by exact_mod_cast (show n + 1 < n + 2 by omega))
    by_cases hk : LowCofinality n t k
    · rw [hflow k hk]
      exact ⟨ht k, hk.trans_lt haleph⟩
    · rw [hfhigh k hk, hscof k hk]
      exact ⟨Cardinal.aleph0_lt_aleph.2 (by positivity), haleph⟩
  let x : Space := ⟨f, hfc⟩
  have hxle (k : ℕ) : x.coord k ≤ t k := by
    by_cases hk : LowCofinality n t k
    · exact (hflow k hk).le
    · apply ordinal_le_ordinal.1
      change ordinal (f k) ≤ _
      rw [hfhigh k hk]
      exact (hslt k hk).le
  have hqx (a : Index n) (c : Bool) (k : ℕ) : (q a c).coord k ≤ x.coord k := by
    by_cases hk : LowCofinality n t k
    · change _ ≤ f k
      rw [hflow k hk]
      exact hbound a c k
    · apply ordinal_le_ordinal.1
      change _ ≤ ordinal (f k)
      rw [hfhigh k hk]
      obtain ⟨b, hab⟩ := exists_gt a
      exact (ordinal_lt_ordinal.2 (hstrict a b hab c false k hk)).le.trans
        (Ordinal.le_iSup (fun a ↦ ordinal ((q a false).coord k)) b)
  refine ⟨x, ?_⟩
  intro U hU hxU
  obtain ⟨lower, hxl, hlU⟩ := exists_box_self_subset hU hxU
  obtain ⟨tuple, htuple⟩ := exists_cofinalityTuple_above n t lower ht
    (fun k ↦ (hxl k).1.trans_le (hxle k))
  have stage_exists (k : ℕ) : ∃ a : Index n,
      ¬LowCofinality n t k → ordinal (lower k) < ordinal ((q a false).coord k) := by
    by_cases hk : LowCofinality n t k
    · exact ⟨Classical.choice inferInstance, fun h ↦ False.elim (h hk)⟩
    · have hl : ordinal (lower k) < s k := by
        rw [← hfhigh k hk]
        exact ordinal_lt_ordinal.2 (hxl k).1
      obtain ⟨a, ha⟩ := Ordinal.lt_iSup_iff.1 hl
      exact ⟨a, fun _ ↦ ha⟩
  choose a ha using stage_exists
  obtain ⟨b, hb⟩ := exists_index_above (by simp) a
  obtain ⟨c, hbc, hrc⟩ := hr b tuple
  refine ⟨c, fun d ↦ hlU (fun k ↦ ⟨?_, hqx c d k⟩)⟩
  by_cases hk : LowCofinality n t k
  · apply ordinal_lt_ordinal.1
    have h := hlow c d k hk
    rw [hrc] at h
    exact (htuple k hk).trans h
  · exact (ordinal_lt_ordinal.1 (ha k hk)).trans
      (hstrict (a k) c ((hb k).trans hbc) false d k hk)

end TopologyByExample.RudinDowker
end

/-! ## Recursion of paired witnesses below an ambient endpoint -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- A pair of points with a common coordinate upper bound and finite cofinality bound. -/
structure BoundedPair (n : ℕ) (t : Ambient) (P : Space → Space → Prop) where
  /-- The two points. -/
  point : Bool → Space
  /-- The property required of the pair. -/
  property : P (point false) (point true)
  /-- Both points lie below the ambient endpoint. -/
  bound : ∀ c k, (point c).coord k ≤ t k
  /-- Every coordinate has cofinality at most the specified finite aleph. -/
  cofinality : ∀ c k, (ordinal ((point c).coord k)).cof ≤ Cardinal.aleph (n + 1)

/-- In a high-cofinality coordinate, a bounded-cofinality point lies strictly below
the ambient endpoint. -/
theorem BoundedPair.coordinate_lt {n : ℕ} {t : Ambient} {P : Space → Space → Prop}
    (p : BoundedPair n t P) (c : Bool) (k : ℕ) (hk : ¬LowCofinality n t k) :
    ordinal ((p.point c).coord k) < ordinal (t k) := by
  apply lt_of_le_of_ne (ordinal_le_ordinal.2 (p.bound c k))
  intro he
  exact hk (by simpa only [LowCofinality, he] using p.cofinality c k)

/-- Construct the paired witnesses with strict increase on high-cofinality
coordinates and specified cofinal bounds on low-cofinality coordinates. -/
theorem exists_bounded_pair_chain (n : ℕ) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (P : Space → Space → Prop)
    (r : Index n → CofinalityTuple n)
    (hpair : ∀ f : Ambient, (∀ k, f k < t k) →
      ∃ p : BoundedPair n t P, ∀ c k, f k < (p.point c).coord k) :
    ∃ q : Index n → BoundedPair n t P,
      (∀ a b, a < b → ∀ c d k, ¬LowCofinality n t k →
        ((q a).point c).coord k < ((q b).point d).coord k) ∧
      (∀ a c k (hk : LowCofinality n t k),
        coordinateSequence t k (cofinalityClass n t ht k hk).val
          (r a (cofinalityClass n t ht k hk)) < ordinal (((q a).point c).coord k)) := by
  classical
  have stage (a : Index n) (prev : ∀ b, b < a → BoundedPair n t P) :
      ∃ p : BoundedPair n t P,
        (∀ c k (hk : LowCofinality n t k),
          coordinateSequence t k (cofinalityClass n t ht k hk).val
            (r a (cofinalityClass n t ht k hk)) < ordinal ((p.point c).coord k)) ∧
        (∀ b (hb : b < a) c d k, ¬LowCofinality n t k →
          ((prev b hb).point c).coord k < (p.point d).coord k) := by
    let bounds : ℕ → Ordinal.{0} := fun k ↦ if hk : LowCofinality n t k then
      coordinateSequence t k (cofinalityClass n t ht k hk).val
        (r a (cofinalityClass n t ht k hk))
      else ⨆ b : Iio a, max (ordinal (((prev b.val b.property).point false).coord k))
        (ordinal (((prev b.val b.property).point true).coord k))
    have hb (k : ℕ) : bounds k < ordinal (t k) := by
      by_cases hk : LowCofinality n t k
      · simp only [bounds, dite_eq_left hk]
        exact coordinateSequence_lt t k _ (cofinalityClass_spec n t ht k hk) _
      · simp only [bounds, dite_eq_right hk]
        apply Ordinal.iSup_lt_of_lt_cof
        · exact (cardinal_initial_lt a).trans (lt_of_not_ge hk)
        · intro b
          exact max_lt ((prev b.val b.property).coordinate_lt false k hk)
            ((prev b.val b.property).coordinate_lt true k hk)
    let f : Ambient := fun k ↦ coordinate k (bounds k) ((hb k).le.trans (ordinal_le _))
    have hft : ∀ k, f k < t k := fun k ↦
      ordinal_lt_ordinal.1 (by simpa only [f, ordinal_coordinate] using hb k)
    obtain ⟨p, hp⟩ := hpair f hft
    refine ⟨p, ?_, ?_⟩
    · intro c k hk
      have h := ordinal_lt_ordinal.2 (hp c k)
      simpa only [f, ordinal_coordinate, bounds, dite_eq_left hk] using h
    · intro b hb c d k hk
      apply ordinal_lt_ordinal.1
      have h := ordinal_lt_ordinal.2 (hp d k)
      simp only [f, ordinal_coordinate, bounds, dite_eq_right hk] at h
      apply lt_of_le_of_lt _ h
      have hle := Ordinal.le_iSup (fun b : Iio a ↦
        max (ordinal (((prev b.val b.property).point false).coord k))
          (ordinal (((prev b.val b.property).point true).coord k))) ⟨b, hb⟩
      cases c with
      | false => exact (le_max_left _ _).trans hle
      | true => exact (le_max_right _ _).trans hle
  let q : Index n → BoundedPair n t P :=
    wellFounded_lt.fix fun a prev ↦ (stage a prev).choose
  have hq (a : Index n) :
      (∀ c k (hk : LowCofinality n t k),
        coordinateSequence t k (cofinalityClass n t ht k hk).val
          (r a (cofinalityClass n t ht k hk)) < ordinal (((q a).point c).coord k)) ∧
      (∀ b, b < a → ∀ c d k, ¬LowCofinality n t k →
        ((q b).point c).coord k < ((q a).point d).coord k) := by
    have he : q a = (stage a (fun b _ ↦ q b)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (stage a (fun b _ ↦ q b)).choose_spec
  exact ⟨q, fun a b hab ↦ (hq b).2 a hab, fun a ↦ (hq a).1⟩

end TopologyByExample.RudinDowker
end

/-! ## Separation cones below endpoints of uncountable cofinality -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- With a fixed finite cofinality bound, a locally avoidable pair relation is
absent from some strict cone below the ambient endpoint. -/
theorem exists_bounded_pair_free_cone (n : ℕ) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (P : Space → Space → Prop)
    (hP : ∀ x : Space, ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, ∀ z ∈ U, ¬P y z) :
    ∃ f : Ambient, (∀ k, f k < t k) ∧
      ∀ p : BoundedPair n t P, ¬(∀ c k, f k < (p.point c).coord k) := by
  classical
  by_contra! h
  obtain ⟨r, hr⟩ := exists_recurrent_cofinalityTuple n
  obtain ⟨q, hstrict, hlow⟩ := exists_bounded_pair_chain n t ht P r h
  obtain ⟨x, hx⟩ := exists_mixed_pair_limit n t ht r hr (fun a ↦ (q a).point)
    (fun a ↦ (q a).bound) (fun a ↦ (q a).cofinality) hstrict hlow
  obtain ⟨U, hU, hxU, hUP⟩ := hP x
  obtain ⟨a, ha⟩ := hx U hU hxU
  exact hUP _ (ha false) _ (ha true) (q a).property

/-- Combine the finite cofinality bounds: below an endpoint with uncountable
coordinate cofinalities, one cone avoids every locally avoidable pair relation. -/
theorem exists_pair_free_cone (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (P : Space → Space → Prop)
    (hP : ∀ x : Space, ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, ∀ z ∈ U, ¬P y z) :
    ∃ f : Ambient, (∀ k, f k < t k) ∧
      ∀ x y : Space, (∀ k, x.coord k ≤ t k) → (∀ k, y.coord k ≤ t k) →
        (∀ k, f k < x.coord k) → (∀ k, f k < y.coord k) → ¬P x y := by
  classical
  choose lower hlower hfree using fun n ↦ exists_bounded_pair_free_cone n t ht P hP
  let s : ℕ → Ordinal.{0} := fun k ↦ ⨆ n, ordinal (lower n k)
  have hs (k : ℕ) : s k < ordinal (t k) :=
    Ordinal.iSup_lt_of_lt_cof (by simpa using ht k)
      (fun n ↦ ordinal_lt_ordinal.2 (hlower n k))
  let f : Ambient := fun k ↦ coordinate k (s k) ((hs k).le.trans (ordinal_le _))
  have hfl (n k : ℕ) : lower n k ≤ f k := by
    apply ordinal_le_ordinal.1
    simpa only [f, ordinal_coordinate] using Ordinal.le_iSup (fun n ↦ ordinal (lower n k)) n
  refine ⟨f, fun k ↦ ordinal_lt_ordinal.1 (by
    simpa only [f, ordinal_coordinate] using hs k), ?_⟩
  intro x y hxt hyt hfx hfy hPxy
  obtain ⟨i, hi⟩ := x.cofinalities
  obtain ⟨j, hj⟩ := y.cofinalities
  let n := max i j
  have hxc (k : ℕ) : (ordinal (x.coord k)).cof ≤ Cardinal.aleph (n + 1) :=
    (hi k).2.le.trans (Cardinal.aleph.monotone (by exact_mod_cast (show i ≤ n + 1 by omega)))
  have hyc (k : ℕ) : (ordinal (y.coord k)).cof ≤ Cardinal.aleph (n + 1) :=
    (hj k).2.le.trans (Cardinal.aleph.monotone (by exact_mod_cast (show j ≤ n + 1 by omega)))
  let p : BoundedPair n t P := {
    point := fun c ↦ if c then y else x
    property := hPxy
    bound := by intro c; cases c <;> assumption
    cofinality := by intro c; cases c <;> assumption }
  apply hfree n p
  intro c k
  cases c with
  | false => exact (hfl n k).trans_lt (hfx k)
  | true => exact (hfl n k).trans_lt (hfy k)

/-- The cone meets at most one member of a discrete family, among points below
the specified ambient endpoint. -/
theorem exists_discrete_family_cone {ι : Type*} (H : ι → Set Space)
    (hH : IsDiscreteFamily H) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) :
    ∃ f : Ambient, (∀ k, f k < t k) ∧
      ∀ i j, ∀ x ∈ H i, ∀ y ∈ H j,
        (∀ k, x.coord k ≤ t k) → (∀ k, y.coord k ≤ t k) →
        (∀ k, f k < x.coord k) → (∀ k, f k < y.coord k) → i = j := by
  let P : Space → Space → Prop := fun x y ↦ ∃ i j, x ∈ H i ∧ y ∈ H j ∧ i ≠ j
  have hP : ∀ x : Space, ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, ∀ z ∈ U, ¬P y z := by
    intro x
    obtain ⟨U, hU, hxU, hUi⟩ := hH x
    refine ⟨U, hU, hxU, ?_⟩
    rintro y hy z hz ⟨i, j, hyi, hzj, hij⟩
    exact hij (hUi i j ⟨y, hy, hyi⟩ ⟨z, hz, hzj⟩)
  obtain ⟨f, hft, hfree⟩ := exists_pair_free_cone t ht P hP
  refine ⟨f, hft, ?_⟩
  intro i j x hx y hy hxt hyt hfx hfy
  by_contra hij
  exact hfree x y hxt hyt hfx hfy ⟨i, j, hx, hy, hij⟩

end TopologyByExample.RudinDowker
end

/-! ## Coordinate suprema and clopen coordinate cuts -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The coordinatewise ordinal supremum of a subset. -/
def upperOrdinal (U : Set Space) (k : ℕ) : Ordinal.{0} := ⨆ x : U, ordinal (x.val.coord k)

/-- The supremum stays below the prescribed coordinate bound. -/
theorem upperOrdinal_le (U : Set Space) (k : ℕ) : upperOrdinal U k ≤ Ordinal.omega (k + 1) :=
  Ordinal.iSup_le fun _ ↦ ordinal_le _

/-- The ambient coordinate function of suprema. -/
def upper (U : Set Space) : Ambient :=
  fun k ↦ coordinate k (upperOrdinal U k) (upperOrdinal_le U k)

@[simp]
theorem ordinal_upper (U : Set Space) (k : ℕ) : ordinal (upper U k) = upperOrdinal U k :=
  ordinal_coordinate k (upperOrdinal U k) (upperOrdinal_le U k)

/-- Every point of a subset lies below its coordinatewise supremum. -/
theorem coord_le_upper {U : Set Space} {x : Space} (hx : x ∈ U) (k : ℕ) :
    x.coord k ≤ upper U k := by
  apply ordinal_le_ordinal.1
  rw [ordinal_upper]
  exact Ordinal.le_iSup (fun x : U ↦ ordinal (x.val.coord k)) ⟨x, hx⟩

/-- Coordinatewise suprema respect inclusion. -/
theorem upper_mono {U V : Set Space} (hUV : U ⊆ V) (k : ℕ) : upper U k ≤ upper V k := by
  apply ordinal_le_ordinal.1
  simp only [ordinal_upper, upperOrdinal]
  apply Ordinal.iSup_le
  intro x
  exact Ordinal.le_iSup (fun y : V ↦ ordinal (y.val.coord k)) ⟨x.val, hUV x.property⟩

/-- Any coordinate bound for every point bounds the coordinate supremum. -/
theorem upper_le_of_forall {U : Set Space} {k : ℕ} {a : Coordinate k}
    (h : ∀ x ∈ U, x.coord k ≤ a) : upper U k ≤ a := by
  apply ordinal_le_ordinal.1
  rw [ordinal_upper]
  exact Ordinal.iSup_le fun x ↦ ordinal_le_ordinal.2 (h x.val x.property)

/-- Every coordinate supremum of a nonempty subset is a limit ordinal. -/
theorem isSuccLimit_upperOrdinal {U : Set Space} (hU : U.Nonempty) (k : ℕ) :
    Order.IsSuccLimit (upperOrdinal U k) := by
  rw [Ordinal.isSuccLimit_iff, Order.isSuccPrelimit_iff_succ_lt]
  constructor
  · obtain ⟨x, hx⟩ := hU
    have hp : 0 < ordinal (x.coord k) := by
      simpa only [zero, ordinal_coordinate] using ordinal_lt_ordinal.2 (zero_lt_coord x k)
    exact (hp.trans_le (Ordinal.le_iSup (fun x : U ↦ ordinal (x.val.coord k)) ⟨x, hx⟩)).ne'
  · intro a ha
    obtain ⟨x, hx⟩ := Ordinal.lt_iSup_iff.1 ha
    have hl : Order.IsSuccLimit (ordinal (x.val.coord k)) :=
      Ordinal.one_lt_cof_iff.1 (Cardinal.one_lt_aleph0.trans (uncountable_cofinality x.val k))
    exact (hl.succ_lt hx).trans_le (Ordinal.le_iSup (fun x : U ↦ ordinal (x.val.coord k)) x)

/-- A coordinate supremum of a nonempty subset has at least countable cofinality. -/
theorem aleph0_le_cof_upper {U : Set Space} (hU : U.Nonempty) (k : ℕ) :
    ℵ₀ ≤ (ordinal (upper U k)).cof := by
  rw [ordinal_upper, Ordinal.aleph0_le_cof_iff, Ordinal.one_lt_cof_iff]
  exact isSuccLimit_upperOrdinal hU k

/-- An ordinal of countable cofinality has a countable cofinal sequence below it. -/
theorem exists_nat_cofinal_of_cof_eq_aleph0 {a : Ordinal.{0}} (ha : a.cof = ℵ₀) :
    ∃ f : ℕ → Ordinal.{0}, (∀ n, f n < a) ∧ ∀ b < a, ∃ n, b ≤ f n := by
  obtain ⟨f, hf⟩ := Ordinal.exists_isFundamentalSeq (o := a) (a := ω)
    (by rw [ha, Cardinal.ord_aleph0])
  let g : ℕ → Ordinal := fun n ↦ (f ⟨n, Ordinal.natCast_lt_omega0 n⟩).val
  refine ⟨g, fun n ↦ (f ⟨n, Ordinal.natCast_lt_omega0 n⟩).property, ?_⟩
  intro b hb
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hf.isCofinal_range ⟨b, hb⟩
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 i.property
  refine ⟨n, ?_⟩
  have he : i = ⟨n, Ordinal.natCast_lt_omega0 n⟩ := Subtype.ext hn
  change b ≤ (f i).val at hi
  rw [he] at hi
  exact hi

/-- Bounding one coordinate defines a clopen subset. -/
theorem isClopen_coordinate_le (k : ℕ) (a : Coordinate k) :
    IsClopen {x : Space | x.coord k ≤ a} := by
  classical
  have he : {x : Space | x.coord k ≤ a} = box zero (Function.update top k a) := by
    ext x
    constructor
    · intro hx j
      change x.coord k ≤ a at hx
      refine ⟨zero_lt_coord x j, ?_⟩
      by_cases hj : j = k
      · subst j
        simpa only [Function.update_self] using hx
      · rw [Function.update_of_ne hj]
        apply ordinal_le_ordinal.1
        simpa only [top, ordinal_coordinate] using ordinal_le (x.coord j)
    · intro hx
      change x.coord k ≤ a
      simpa only [Function.update_self] using (hx k).2
  rw [he]
  exact isClopen_box _ _

/-- Points with the same weak-coordinate-cut pattern as a given point. -/
def coordinatePattern (f : Ambient) (x : Space) : Set Space :=
  {y | ∀ k, y.coord k ≤ f k ↔ x.coord k ≤ f k}

/-- Coordinate-cut pattern cells are open, using the P-space property. -/
theorem isOpen_coordinatePattern (f : Ambient) (x : Space) : IsOpen (coordinatePattern f x) := by
  classical
  have he : coordinatePattern f x = ⋂ k,
      if x.coord k ≤ f k then {y : Space | y.coord k ≤ f k}
        else {y : Space | y.coord k ≤ f k}ᶜ := by
    ext y
    simp only [coordinatePattern, mem_ofPred_eq, mem_iInter]
    apply forall_congr'
    intro k
    by_cases hk : x.coord k ≤ f k <;> simp [hk]
  rw [he]
  apply PSpace.isOpen_iInter
  intro k
  split_ifs
  · exact (isClopen_coordinate_le _ _).isOpen
  · exact (isClopen_coordinate_le _ _).isClosed.isOpen_compl

/-- Each point belongs to its own pattern cell. -/
theorem mem_coordinatePattern (f : Ambient) (x : Space) : x ∈ coordinatePattern f x :=
  fun _ ↦ Iff.rfl

/-- Coordinate pattern cells are equal or disjoint. -/
theorem coordinatePattern_eq_or_disjoint (f : Ambient) (x y : Space) :
    coordinatePattern f x = coordinatePattern f y ∨
      Disjoint (coordinatePattern f x) (coordinatePattern f y) := by
  by_cases h : (coordinatePattern f x ∩ coordinatePattern f y).Nonempty
  · obtain ⟨z, hz, hz'⟩ := h
    left
    ext w
    constructor
    · intro hw k
      exact (hw k).trans ((hz k).symm.trans (hz' k))
    · intro hw k
      exact (hw k).trans ((hz' k).symm.trans (hz k))
  · right
    exact disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 h)

end TopologyByExample.RudinDowker
end

/-! ## Local disjoint refinements for Rudin's space -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

variable {ι : Type*} (H : ι → Set Space)

/-- A set meets at most one member of the indexed family. -/
def GoodCell (U : Set Space) : Prop :=
  ∀ i j, (U ∩ H i).Nonempty → (U ∩ H j).Nonempty → i = j

/-- A disjoint open refinement of one open cell, selected by its points in the
union of the family. Bad pieces have smaller coordinate supremum. -/
structure CellRefinement (U : Set Space) where
  /-- The selected open piece for each point that needs covering. -/
  cell : ↥(U ∩ ⋃ i, H i) → Set Space
  /-- Each selected piece is open. -/
  isOpen : ∀ x, IsOpen (cell x)
  /-- It contains its selecting point. -/
  mem : ∀ x, x.val ∈ cell x
  /-- It refines the original cell. -/
  subset : ∀ x, cell x ⊆ U
  /-- Selected pieces form a partition. -/
  eq_or_disjoint : ∀ x y, cell x = cell y ∨ Disjoint (cell x) (cell y)
  /-- A piece that still meets two members has strictly smaller coordinate supremum. -/
  progress : ∀ x, ¬GoodCell H (cell x) → ∃ k, upper (cell x) k < upper U k

/-- A cell already meeting at most one member needs no refinement. -/
def trivialCellRefinement {U : Set Space} (hU : IsOpen U) (hgood : GoodCell H U) :
    CellRefinement H U where
  cell _ := U
  isOpen _ := hU
  mem x := x.property.1
  subset _ := subset_rfl
  eq_or_disjoint _ _ := Or.inl rfl
  progress _ h := False.elim (h hgood)

/-- Below endpoints of uncountable cofinality, the cone's coordinate-cut patterns
supply the required local refinement. -/
theorem nonempty_cellRefinement_of_uncountable {U : Set Space} (hU : IsOpen U)
    (hH : IsDiscreteFamily H)
    (ht : ∀ k, ℵ₀ < (ordinal (upper U k)).cof) : Nonempty (CellRefinement H U) := by
  classical
  obtain ⟨f, hft, hcone⟩ := exists_discrete_family_cone H hH (upper U) ht
  let V : ↥(U ∩ ⋃ i, H i) → Set Space := fun x ↦ U ∩ coordinatePattern f x.val
  refine ⟨{
    cell := V
    isOpen := fun x ↦ hU.inter (isOpen_coordinatePattern f x.val)
    mem := fun x ↦ ⟨x.property.1, mem_coordinatePattern f x.val⟩
    subset := fun _ ↦ inter_subset_left
    eq_or_disjoint := ?_
    progress := ?_ }⟩
  · intro x y
    rcases coordinatePattern_eq_or_disjoint f x.val y.val with he | hd
    · exact Or.inl (congrArg (U ∩ ·) he)
    · exact Or.inr (hd.mono inter_subset_right inter_subset_right)
  · intro x hbad
    have hsome : ∃ k, x.val.coord k ≤ f k := by
      by_contra! hnone
      apply hbad
      intro i j hi hj
      obtain ⟨y, hy, hyi⟩ := hi
      obtain ⟨z, hz, hzj⟩ := hj
      refine hcone i j y hyi z hzj (coord_le_upper hy.1) (coord_le_upper hz.1) ?_ ?_
      · intro k
        exact lt_of_not_ge (fun h ↦ (hnone k).not_ge ((hy.2 k).1 h))
      · intro k
        exact lt_of_not_ge (fun h ↦ (hnone k).not_ge ((hz.2 k).1 h))
    obtain ⟨k, hk⟩ := hsome
    refine ⟨k, (upper_le_of_forall (fun y hy ↦ (hy.2 k).2 hk)).trans_lt (hft k)⟩

/-- A countable family of clopen coordinate upper cuts produces disjoint open
strips, choosing the first cut that contains a point. -/
theorem nonempty_cellRefinement_of_countable {U : Set Space} (hU : IsOpen U)
    (hne : U.Nonempty) (k : ℕ) (hcof : (ordinal (upper U k)).cof ≤ ℵ₀) :
    Nonempty (CellRefinement H U) := by
  classical
  have heq : (ordinal (upper U k)).cof = ℵ₀ :=
    hcof.antisymm (aleph0_le_cof_upper hne k)
  obtain ⟨a, ha, hcofinal⟩ := exists_nat_cofinal_of_cof_eq_aleph0 heq
  let b : ℕ → Coordinate k := fun n ↦ coordinate k (a n) ((ha n).le.trans (ordinal_le _))
  have hb (n : ℕ) : b n < upper U k := by
    apply ordinal_lt_ordinal.1
    simpa only [b, ordinal_coordinate] using ha n
  have hcover (x : U) : ∃ n, x.val.coord k ≤ b n := by
    have hxlt : ordinal (x.val.coord k) < ordinal (upper U k) := by
      apply lt_of_le_of_ne (ordinal_le_ordinal.2 (coord_le_upper x.property k))
      intro hxeq
      have hc := uncountable_cofinality x.val k
      rw [hxeq, heq] at hc
      exact hc.false
    obtain ⟨n, hn⟩ := hcofinal _ hxlt
    exact ⟨n, ordinal_le_ordinal.1 (by simpa only [b, ordinal_coordinate] using hn)⟩
  let index (x : U) : ℕ := Nat.find (hcover x)
  let strip (n : ℕ) : Set Space :=
    {x | x.coord k ≤ b n} ∩ ⋂ m : {m : ℕ // m < n}, {x | x.coord k ≤ b m.val}ᶜ
  have hstripOpen (n : ℕ) : IsOpen (strip n) :=
    (isClopen_coordinate_le k (b n)).isOpen.inter (PSpace.isOpen_iInter _
      (fun m ↦ (isClopen_coordinate_le k (b m.val)).isClosed.isOpen_compl))
  have hxstrip (x : U) : x.val ∈ strip (index x) := by
    refine ⟨Nat.find_spec (hcover x), mem_iInter.2 ?_⟩
    intro m
    exact Nat.find_min (hcover x) m.property
  have hdisj {n m : ℕ} (hnm : n ≠ m) : Disjoint (strip n) (strip m) := by
    rw [disjoint_left]
    intro x hx hy
    rcases lt_or_gt_of_ne hnm with h | h
    · exact (mem_iInter.1 hy.2 ⟨n, h⟩) hx.1
    · exact (mem_iInter.1 hx.2 ⟨m, h⟩) hy.1
  let V : ↥(U ∩ ⋃ i, H i) → Set Space := fun x ↦ U ∩ strip (index ⟨x.val, x.property.1⟩)
  refine ⟨{
    cell := V
    isOpen := fun x ↦ hU.inter (hstripOpen _)
    mem := fun x ↦ ⟨x.property.1, hxstrip ⟨x.val, x.property.1⟩⟩
    subset := fun _ ↦ inter_subset_left
    eq_or_disjoint := ?_
    progress := ?_ }⟩
  · intro x y
    by_cases he : index ⟨x.val, x.property.1⟩ = index ⟨y.val, y.property.1⟩
    · exact Or.inl (congrArg (fun n ↦ U ∩ strip n) he)
    · exact Or.inr ((hdisj he).mono inter_subset_right inter_subset_right)
  · intro x _
    have hbound : upper (V x) k ≤ b (index ⟨x.val, x.property.1⟩) :=
      upper_le_of_forall (fun _ hy ↦ hy.2.1)
    exact ⟨k, hbound.trans_lt (hb _)⟩

/-- Every open cell admits a disjoint open refinement with strict decrease of
coordinate suprema on the pieces that still meet two family members. -/
theorem nonempty_cellRefinement (hH : IsDiscreteFamily H) {U : Set Space} (hU : IsOpen U) :
    Nonempty (CellRefinement H U) := by
  classical
  by_cases hne : U.Nonempty
  · by_cases hcount : ∃ k, (ordinal (upper U k)).cof ≤ ℵ₀
    · obtain ⟨k, hk⟩ := hcount
      exact nonempty_cellRefinement_of_countable H hU hne k hk
    · push Not at hcount
      exact nonempty_cellRefinement_of_uncountable H hU hH hcount
  · have he : U = ∅ := not_nonempty_iff_eq_empty.1 hne
    refine ⟨trivialCellRefinement H hU ?_⟩
    intro i j hi _
    simp only [he, empty_inter, Set.not_nonempty_empty] at hi

end TopologyByExample.RudinDowker
end

/-! ## Open partitions and countable common refinements -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Open cells partitioning a neighbourhood of a specified subset. -/
structure OpenPartition (K : Set Space) where
  /-- The cell selected by a covered point. -/
  cell : K → Set Space
  /-- Every selected cell is open. -/
  isOpen : ∀ x, IsOpen (cell x)
  /-- Every covered point belongs to its selected cell. -/
  mem : ∀ x, x.val ∈ cell x
  /-- Selected cells are equal or disjoint. -/
  eq_or_disjoint : ∀ x y, cell x = cell y ∨ Disjoint (cell x) (cell y)

/-- Countably many open partitions have an open common refinement in a P-space. -/
def commonPartition {K : Set Space} {κ : Type*} [Countable κ]
    (p : κ → OpenPartition K) : OpenPartition K where
  cell x := ⋂ i, (p i).cell x
  isOpen x := PSpace.isOpen_iInter _ (fun i ↦ (p i).isOpen x)
  mem x := mem_iInter.2 (fun i ↦ (p i).mem x)
  eq_or_disjoint x y := by
    classical
    by_cases h : ∀ i, (p i).cell x = (p i).cell y
    · exact Or.inl (iInter_congr h)
    · push Not at h
      obtain ⟨i, hi⟩ := h
      rcases (p i).eq_or_disjoint x y with he | hd
      · exact False.elim (hi he)
      · exact Or.inr (hd.mono (iInter_subset _ i) (iInter_subset _ i))

/-- The common refinement lies in each selected original cell. -/
theorem commonPartition_subset {K : Set Space} {κ : Type*} [Countable κ]
    (p : κ → OpenPartition K) (x : K) (i : κ) :
    (commonPartition p).cell x ⊆ (p i).cell x := iInter_subset _ i

variable {ι : Type*} (H : ι → Set Space) (hH : IsDiscreteFamily H)

/-- A fixed choice of the local refinement for each open set. -/
def chosenCellRefinement (U : Set Space) (hU : IsOpen U) : CellRefinement H U :=
  Classical.choice (nonempty_cellRefinement H hH hU)

/-- Apply the chosen local refinement to the cell selected by a point. -/
def refinedCell (p : OpenPartition (⋃ i, H i)) (x : ↥(⋃ i, H i)) : Set Space :=
  (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).cell
    ⟨x.val, p.mem x, x.property⟩

/-- Refining each cell by its local disjoint refinement produces an open partition. -/
def refinePartition (p : OpenPartition (⋃ i, H i)) : OpenPartition (⋃ i, H i) where
  cell := refinedCell H hH p
  isOpen x := (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).isOpen _
  mem x := (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).mem _
  eq_or_disjoint x y := by
    rcases p.eq_or_disjoint x y with he | hd
    · have same {U V : Set Space} (hU : IsOpen U) (hV : IsOpen V) (hUV : U = V)
          (u : ↥(U ∩ ⋃ i, H i)) (v : ↥(V ∩ ⋃ i, H i)) :
          (chosenCellRefinement H hH U hU).cell u =
              (chosenCellRefinement H hH V hV).cell v ∨
            Disjoint ((chosenCellRefinement H hH U hU).cell u)
              ((chosenCellRefinement H hH V hV).cell v) := by
        subst V
        exact (chosenCellRefinement H hH U hU).eq_or_disjoint u v
      exact same (p.isOpen x) (p.isOpen y) he
        ⟨x.val, p.mem x, x.property⟩ ⟨y.val, p.mem y, y.property⟩
    · exact Or.inr (hd.mono
        ((chosenCellRefinement H hH (p.cell x) (p.isOpen x)).subset _)
        ((chosenCellRefinement H hH (p.cell y) (p.isOpen y)).subset _))

/-- A locally refined cell stays inside its original cell. -/
theorem refinePartition_subset (p : OpenPartition (⋃ i, H i)) (x : ↥(⋃ i, H i)) :
    (refinePartition H hH p).cell x ⊆ p.cell x :=
  (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).subset _

/-- A bad refined cell has a strictly smaller coordinate supremum. -/
theorem refinePartition_progress (p : OpenPartition (⋃ i, H i)) (x : ↥(⋃ i, H i))
    (hbad : ¬GoodCell H ((refinePartition H hH p).cell x)) :
    ∃ k, upper ((refinePartition H hH p).cell x) k < upper (p.cell x) k :=
  (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).progress _ hbad

end TopologyByExample.RudinDowker
end

/-! ## Refinement through the countable ordinals -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

variable {ι : Type*} (H : ι → Set Space) (hH : IsDiscreteFamily H)

/-- Disjoint open refinements indexed by the countable ordinals. -/
def partitionSequence : Index 0 → OpenPartition (⋃ i, H i) :=
  wellFounded_lt.fix fun a prev ↦ refinePartition H hH
    (commonPartition (fun b : Iio a ↦ prev b.val b.property))

/-- The defining recursion equation for the partitions. -/
theorem partitionSequence_eq (a : Index 0) :
    partitionSequence H hH a = refinePartition H hH
      (commonPartition (fun b : Iio a ↦ partitionSequence H hH b.val)) := by
  rw [partitionSequence, WellFounded.fix_eq]

/-- A later cell lies inside every earlier cell selected by the same point. -/
theorem partitionSequence_subset {a b : Index 0} (hba : b < a) (x : ↥(⋃ i, H i)) :
    (partitionSequence H hH a).cell x ⊆ (partitionSequence H hH b).cell x := by
  rw [partitionSequence_eq H hH a]
  exact (refinePartition_subset H hH
    (commonPartition (fun c : Iio a ↦ partitionSequence H hH c.val)) x).trans
    (commonPartition_subset (fun c : Iio a ↦ partitionSequence H hH c.val) x ⟨b, hba⟩)

/-- If a later cell is bad, some coordinate supremum has strictly decreased
relative to every earlier cell selected by the same point. -/
theorem partitionSequence_progress {a b : Index 0} (hba : b < a) (x : ↥(⋃ i, H i))
    (hbad : ¬GoodCell H ((partitionSequence H hH a).cell x)) :
    ∃ k, upper ((partitionSequence H hH a).cell x) k <
      upper ((partitionSequence H hH b).cell x) k := by
  rw [partitionSequence_eq H hH a] at hbad ⊢
  obtain ⟨k, hk⟩ := refinePartition_progress H hH
    (commonPartition (fun c : Iio a ↦ partitionSequence H hH c.val)) x hbad
  exact ⟨k, hk.trans_le (upper_mono
    (commonPartition_subset (fun c : Iio a ↦ partitionSequence H hH c.val) x ⟨b, hba⟩) k)⟩

/-- Every point eventually belongs to a cell meeting at most one family member. -/
theorem exists_good_partition_cell (x : ↥(⋃ i, H i)) :
    ∃ a : Index 0, GoodCell H ((partitionSequence H hH a).cell x) := by
  classical
  let rank : Index 0 → ℕ → Ordinal.{0} := fun a k ↦
    ordinal (upper ((partitionSequence H hH a).cell x) k)
  have minima (k : ℕ) : ∃ a : Index 0, ∀ b, rank a k ≤ rank b k := by
    obtain ⟨v, ⟨a, rfl⟩, hmin⟩ := wellFounded_lt.has_min
      (range (fun a ↦ rank a k)) (range_nonempty _)
    exact ⟨a, fun b ↦ le_of_not_gt (hmin _ (mem_range_self b))⟩
  choose a ha using minima
  obtain ⟨b, hb⟩ := exists_index_above (n := 0) (by simp) a
  obtain ⟨c, hbc⟩ := exists_gt b
  refine ⟨c, ?_⟩
  by_contra hbad
  obtain ⟨k, hk⟩ := partitionSequence_progress H hH hbc x hbad
  have hba : rank b k ≤ rank (a k) k := ordinal_le_ordinal.2
    (upper_mono (partitionSequence_subset H hH (hb k) x) k)
  have hmin : rank b k ≤ rank c k := hba.trans (ha k c)
  exact (ordinal_lt_ordinal.2 hk).not_ge hmin

/-- A cell at a later stage either lies inside an earlier selected cell or is
disjoint from it, even when selected by different points. -/
theorem partitionSequence_subset_or_disjoint {a b : Index 0} (hab : a ≤ b)
    (x y : ↥(⋃ i, H i)) :
    (partitionSequence H hH b).cell y ⊆ (partitionSequence H hH a).cell x ∨
      Disjoint ((partitionSequence H hH a).cell x) ((partitionSequence H hH b).cell y) := by
  have hsub : (partitionSequence H hH b).cell y ⊆ (partitionSequence H hH a).cell y := by
    rcases lt_or_eq_of_le hab with hlt | rfl
    · exact partitionSequence_subset H hH hlt y
    · exact subset_rfl
  rcases (partitionSequence H hH a).eq_or_disjoint x y with he | hd
  · exact Or.inl (he.symm ▸ hsub)
  · exact Or.inr (hd.mono_right hsub)

end TopologyByExample.RudinDowker
end

/-! ## Collectionwise normality and the Dowker property -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

variable {ι : Type*} (H : ι → Set Space) (hH : IsDiscreteFamily H)

/-- The union of all good partition cells meeting one member of the family. -/
def goodNeighbourhood (i : ι) : Set Space :=
  ⋃ a : Index 0, ⋃ x : ↥(⋃ j, H j),
    ⋃ (_ : GoodCell H ((partitionSequence H hH a).cell x)),
    ⋃ (_ : (((partitionSequence H hH a).cell x) ∩ H i).Nonempty),
      (partitionSequence H hH a).cell x

/-- The expansion of a family member is open. -/
theorem isOpen_goodNeighbourhood (i : ι) : IsOpen (goodNeighbourhood H hH i) :=
  isOpen_iUnion fun a ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
    isOpen_iUnion fun _ ↦ (partitionSequence H hH a).isOpen x

/-- Every member is contained in its expansion. -/
theorem subset_goodNeighbourhood (i : ι) : H i ⊆ goodNeighbourhood H hH i := by
  intro x hx
  let y : ↥(⋃ j, H j) := ⟨x, mem_iUnion.2 ⟨i, hx⟩⟩
  obtain ⟨a, ha⟩ := exists_good_partition_cell H hH y
  have hy := (partitionSequence H hH a).mem y
  exact mem_iUnion.2 ⟨a, mem_iUnion.2 ⟨y, mem_iUnion.2 ⟨ha,
    mem_iUnion.2 ⟨⟨x, hy, hx⟩, hy⟩⟩⟩⟩

/-- Intersecting good cells cannot be assigned to different members. -/
theorem good_cells_same_member {a b : Index 0} (x y : ↥(⋃ j, H j))
    (hxgood : GoodCell H ((partitionSequence H hH a).cell x))
    (hygood : GoodCell H ((partitionSequence H hH b).cell y)) {i j : ι}
    (hxi : (((partitionSequence H hH a).cell x) ∩ H i).Nonempty)
    (hyj : (((partitionSequence H hH b).cell y) ∩ H j).Nonempty)
    (hint : (((partitionSequence H hH a).cell x) ∩
      ((partitionSequence H hH b).cell y)).Nonempty) : i = j := by
  have ordered {a b : Index 0} (hab : a ≤ b) (x y : ↥(⋃ j, H j))
      (hg : GoodCell H ((partitionSequence H hH a).cell x)) {i j : ι}
      (hi : (((partitionSequence H hH a).cell x) ∩ H i).Nonempty)
      (hj : (((partitionSequence H hH b).cell y) ∩ H j).Nonempty)
      (he : (((partitionSequence H hH a).cell x) ∩
        ((partitionSequence H hH b).cell y)).Nonempty) : i = j := by
    rcases partitionSequence_subset_or_disjoint H hH hab x y with hsub | hd
    · exact hg i j hi (hj.mono (inter_subset_inter_left _ hsub))
    · obtain ⟨z, hza, hzb⟩ := he
      exact False.elim (disjoint_left.1 hd hza hzb)
  rcases le_total a b with hab | hba
  · exact ordered hab x y hxgood hxi hyj hint
  · exact (ordered hba y x hygood hyj hxi (by simpa only [inter_comm] using hint)).symm

/-- The expansions of distinct family members are disjoint. -/
theorem pairwiseDisjoint_goodNeighbourhood :
    Pairwise (fun i j ↦ Disjoint (goodNeighbourhood H hH i) (goodNeighbourhood H hH j)) := by
  intro i j hij
  rw [disjoint_left]
  intro z hzi hzj
  obtain ⟨a, hz⟩ := mem_iUnion.1 hzi
  obtain ⟨x, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hxgood, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hxi, hzx⟩ := mem_iUnion.1 hz
  obtain ⟨b, hz⟩ := mem_iUnion.1 hzj
  obtain ⟨y, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hygood, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hyj, hzy⟩ := mem_iUnion.1 hz
  exact hij (good_cells_same_member H hH x y hxgood hygood hxi hyj ⟨z, hzx, hzy⟩)

include hH in
/-- **Rudin's collectionwise-normality theorem.** Every discrete family admits
pairwise disjoint open expansions. In particular this holds for every discrete
family of closed subsets, with no restriction on its index cardinality. -/
theorem collectionwise_normal :
    ∃ U : ι → Set Space, (∀ i, IsOpen (U i)) ∧ (∀ i, H i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) :=
  ⟨goodNeighbourhood H hH, isOpen_goodNeighbourhood H hH,
    subset_goodNeighbourhood H hH, pairwiseDisjoint_goodNeighbourhood H hH⟩

instance : NormalSpace Space where
  normal A B hA hB hAB := by
    let H : Bool → Set Space := fun i ↦ if i then B else A
    have hpair : Pairwise (fun i j ↦ Disjoint (H i) (H j)) := by
      intro i j hij
      cases i <;> cases j
      · exact False.elim (hij rfl)
      · exact hAB
      · exact hAB.symm
      · exact False.elim (hij rfl)
    have hclosed : ∀ J : Set Bool, IsClosed (⋃ i ∈ J, H i) := by
      intro J
      have h : IsClosed (⋃ i : J, H i.val) := isClosed_iUnion_of_finite (fun i ↦ by
        cases i.val <;> assumption)
      simpa only [iUnion_subtype] using h
    have hdisc := isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion hpair hclosed
    obtain ⟨U, hUo, hHU, hUU⟩ := collectionwise_normal H hdisc
    exact ⟨U false, U true, hUo false, hUo true, hHU false, hHU true,
      hUU (by decide : false ≠ true)⟩

/-- The product of Rudin's normal Hausdorff space with the unit interval is not normal. -/
theorem not_normalSpace_prod_unitInterval : ¬NormalSpace (Space × unitInterval) :=
  TopologyByExample.not_normalSpace_prod_unitInterval_of_not_countablyParacompactSpace
    not_countablyParacompactSpace

end TopologyByExample.RudinDowker
end

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.VaughanSpace
section _Consolidated_002

/-!
# Vaughan's space

J. E. Vaughan's example of a first countable, countably compact Hausdorff space that is not
normal, constructed in ZFC (J. E. Vaughan, *A countably compact, first countable, nonnormal
T₂-space*, Proc. Amer. Math. Soc. 75 (1979), 339–342). It is also zero-dimensional, locally
compact and ω-bounded, hence not separable (p. 339).

## The space

Over every countable ordinal `α` there is a column of points `pt α i`, `i : ℕ`. A column over a
non-limit `α` converges to one extra point `tip α`: Vaughan's `h_α` if `α` is a nonzero even
ordinal, his `k_α` if `α` is odd or zero (`TopologyByExample.tipColour`). A column over a limit
`μ` is the limit of the points at the same height in the columns below `μ` (so the columns form a
copy of `ω₁ × ℕ`), and over `μ` there are two extra points, `top μ _ true` (`h_μ`) and
`top μ _ false` (`k_μ`). The set `H` of the `h` points and the set `K` of the `k` points are
closed and disjoint.

Vaughan builds the topology by a recursion on the countable ordinals (p. 340–341): at a limit `μ`
he adds the column over `μ` and then `h_μ` and `k_μ` by a two-point compactification, choosing a
clopen partition `U ⊔ V` of what has been built, with `H` on the side of `U` and `K` on the side of
`V`; neighbourhoods of `h_μ` are `h_μ` together with `U` minus a compact set (his Lemma, p. 340).
We make the choice explicit, so that the topology can be given at once by neighbourhood bases
(`TopologyByExample.VaughanSpace.basic`). We fix a *coherent sequence* of finite-to-one
functions `coherentSeq μ` on the ordinals below `μ`: any two agree except at finitely many points
(`TopologyByExample.OmegaOne.coherentSeq`). At `μ`, a point `pt α i` of a column over an odd or
zero `α` is on the side of `k_μ` exactly when `i ≥ coherentSeq μ α`; the other `k` points are on
the side of `k_μ` and every other point on the side of `h_μ`
(`TopologyByExample.VaughanSpace.colour`). A basic neighbourhood of `h_μ` consists of the points
on its side whose rank lies in an interval `(β, μ]` and that are not at a height below some `n`.
Coherence makes these sides clopen (`TopologyByExample.VaughanSpace.exists_colour_eq`). The
coherent sequence and the other facts about `ω₁` used here are in
`TopologyByExample.Spaces.OmegaOne`.

## Main definitions

* `TopologyByExample.VaughanSpace`: the space, with `rank`, `colour` and the basic
  neighbourhoods `basic`.

## Main statements

* `TopologyByExample.VaughanSpace.hasBasis_nhds`: the neighbourhoods.
* `TopologyByExample.VaughanSpace.isClopen_basic`: the basic neighbourhoods are clopen; so the space
  is zero-dimensional (`instZeroDimensionalSpace`), and, being `T₀` (`instT0Space`), completely
  regular and Hausdorff by Mathlib's instances.
* `instFirstCountableTopology`.
* `TopologyByExample.VaughanSpace.isCompact_setOf_rank_le`: the points of rank at most `α` form a
  compact open set; hence the space is locally compact (`instWeaklyLocallyCompactSpace`),
  ω-bounded (`isCompact_closure_of_countable`), countably compact
  (`instCountablyCompactSpace`) and not separable (`not_separableSpace`).
* `TopologyByExample.VaughanSpace.not_normalSpace`: Vaughan's pigeonhole argument (p. 341–342).
* Consequences: sequentially compact, locally compact, totally separated, Urysohn; not compact,
  Lindelöf, σ-compact, second countable, metrizable, completely normal, perfectly normal,
  connected, path connected, locally connected or locally path connected.

## Tags

Vaughan's space, countably compact, first countable, not normal, ω-bounded, coherent sequence

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Order TopologicalSpace

namespace TopologyByExample

/-! ### The points and the neighbourhoods -/

open OmegaOne

/-- Which kind of extra point a column over a non-limit countable ordinal `α` carries: `true` (an
`h` point) when `α` is even and nonzero, `false` (a `k` point) when `α` is odd or zero. For
`α = λ + m` with `λ` zero or a limit and `m` finite, `α` is even exactly when `m` is, so this is
Vaughan's division of the non-limit ordinals into the even successors `λ + 2n` (`n ≥ 1`) and the
rest. -/
noncomputable def tipColour (α : OmegaOne) : Bool :=
  open Classical in decide (OmegaOne.toOrd α % 2 = 0 ∧ α ≠ ⊥)

/-- **Vaughan's space**: a column of points `pt α i` (`i : ℕ`) over every countable ordinal `α`;
one extra point `tip α` over every non-limit `α`, the limit of its column; and two extra points
`top μ true` and `top μ false` (Vaughan's `h_μ` and `k_μ`) over every limit `μ`. The topology is
given by neighbourhood bases, `TopologyByExample.VaughanSpace.basic`. -/
inductive VaughanSpace : Type
  /-- The point at height `i` in the column over `α`. -/
  | pt (α : OmegaOne) (i : ℕ)
  /-- The limit of the column over a non-limit `α`. -/
  | tip (α : OmegaOne) (hα : ¬IsSuccLimit α)
  /-- The two extra points over a limit `μ`: `h_μ` (`b = true`) and `k_μ` (`b = false`). -/
  | top (μ : OmegaOne) (hμ : IsSuccLimit μ) (b : Bool)

namespace VaughanSpace

/-- The ordinal over which a point lies. -/
def rank : VaughanSpace → OmegaOne
  | pt α _ => α
  | tip α _ => α
  | top μ _ _ => μ

/-- The colour of a point at the limit `l`: the partition of the points of rank at most `l` into
the side of `top l _ true` (`true`) and the side of `top l _ false` (`false`). All points are
coloured `true` except the `k` points (`tip α` with `tipColour α = false`, and `top μ _ false`)
and the points `pt α i` of their columns at heights `i ≥ coherentSeq l α`. -/
noncomputable def colour (l : OmegaOne) : VaughanSpace → Bool
  | pt α i => open Classical in
      !decide (¬IsSuccLimit α ∧ tipColour α = false ∧ coherentSeq l α ≤ i)
  | tip α _ => tipColour α
  | top _ _ b => b

/-- `OffStrip n x`: `x` is not a point `pt α j` of height `j < n`. -/
def OffStrip (n : ℕ) : VaughanSpace → Prop
  | pt _ j => n ≤ j
  | tip _ _ => True
  | top _ _ _ => True

/-- The basic neighbourhoods of a point, indexed by a countable ordinal `β` and `n : ℕ`:
* `pt α i`, `α` not a limit: `{pt α i}`;
* `pt α i`, `α` a limit: `{pt δ i | β < δ ≤ α}`;
* `tip α`: `tip α` and the points `pt α j`, `j ≥ n`;
* `top μ b`: the points `x` with `β < rank x ≤ μ`, of colour `b` at `μ`, off the strip of
  heights below `n`. -/
def basic : VaughanSpace → OmegaOne × ℕ → Set VaughanSpace
  | pt α i, k =>
      {x | ∃ δ, x = pt δ i ∧ (IsSuccLimit α → k.1 < δ ∧ δ ≤ α) ∧ (¬IsSuccLimit α → δ = α)}
  | tip α hα, k => insert (tip α hα) {x | ∃ j, x = pt α j ∧ k.2 ≤ j}
  | top μ _ b, k => {x | k.1 < rank x ∧ rank x ≤ μ ∧ colour μ x = b ∧ OffStrip k.2 x}

/-- The admissible indices `(β, n)` of basic neighbourhoods of `x`: `β = ⊥` or `β < rank x`. -/
def IsIndex (x : VaughanSpace) (k : OmegaOne × ℕ) : Prop :=
  k.1 = ⊥ ∨ k.1 < rank x

theorem IsIndex.lt {x : VaughanSpace} {k : OmegaOne × ℕ} (hk : IsIndex x k)
    (hx : IsSuccLimit (rank x)) : k.1 < rank x :=
  hk.elim (fun h ↦ h ▸ hx.bot_lt) id

theorem isIndex_bot (x : VaughanSpace) (n : ℕ) : IsIndex x (⊥, n) :=
  Or.inl rfl

theorem isIndex_max {x : VaughanSpace} {k k' : OmegaOne × ℕ} (hk : IsIndex x k)
    (hk' : IsIndex x k') : IsIndex x (max k.1 k'.1, max k.2 k'.2) := by
  rcases hk with h | h <;> rcases hk' with h' | h'
  · exact Or.inl (by simp [h, h'])
  · exact Or.inr (by simpa [h] using h')
  · exact Or.inr (by simpa [h'] using h)
  · exact Or.inr (max_lt h h')

theorem colour_pt_eq_false_iff {l α : OmegaOne} {i : ℕ} :
    colour l (pt α i) = false ↔
      ¬IsSuccLimit α ∧ tipColour α = false ∧ coherentSeq l α ≤ i := by
  simp [colour]

theorem colour_pt_of_isSuccLimit {l α : OmegaOne} {i : ℕ} (hα : IsSuccLimit α) :
    colour l (pt α i) = true := by
  simp [colour, hα]

theorem colour_pt_congr {l m α : OmegaOne} {i : ℕ} (h : coherentSeq l α = coherentSeq m α) :
    colour l (pt α i) = colour m (pt α i) := by
  have : colour l (pt α i) = false ↔ colour m (pt α i) = false := by
    rw [colour_pt_eq_false_iff, colour_pt_eq_false_iff, h]
  cases h₁ : colour l (pt α i) <;> cases h₂ : colour m (pt α i) <;> simp_all

theorem OffStrip.mono {n n' : ℕ} {x : VaughanSpace} (h : OffStrip n' x) (hn : n ≤ n') :
    OffStrip n x := by
  cases x with
  | pt α j => exact hn.trans h
  | tip => trivial
  | top => trivial

theorem mem_basic_self {x : VaughanSpace} {k : OmegaOne × ℕ} (hk : IsIndex x k) :
    x ∈ basic x k := by
  cases x with
  | pt α i => exact ⟨α, rfl, fun hα ↦ ⟨hk.lt hα, le_rfl⟩, fun _ ↦ rfl⟩
  | tip α hα => exact mem_insert _ _
  | top μ hμ b => exact ⟨hk.lt hμ, le_rfl, rfl, trivial⟩

theorem basic_anti (x : VaughanSpace) {k k' : OmegaOne × ℕ} (h₁ : k.1 ≤ k'.1) (h₂ : k.2 ≤ k'.2) :
    basic x k' ⊆ basic x k := by
  cases x with
  | pt α i =>
    rintro y ⟨δ, rfl, h, h'⟩
    exact ⟨δ, rfl, fun hα ↦ ⟨h₁.trans_lt (h hα).1, (h hα).2⟩, h'⟩
  | tip α hα => exact insert_subset_insert fun y ⟨j, hy, hj⟩ ↦ ⟨j, hy, h₂.trans hj⟩
  | top μ hμ b =>
    rintro y ⟨hy₁, hy₂, hy₃, hy₄⟩
    exact ⟨h₁.trans_lt hy₁, hy₂, hy₃, hy₄.mono h₂⟩

theorem rank_le_of_mem_basic {x y : VaughanSpace} {k : OmegaOne × ℕ} (hy : y ∈ basic x k) :
    rank y ≤ rank x := by
  cases x with
  | pt α i =>
    obtain ⟨δ, rfl, h, h'⟩ := hy
    by_cases hα : IsSuccLimit α
    · exact (h hα).2
    · exact (h' hα).le
  | tip α hα =>
    rcases hy with rfl | ⟨j, rfl, -⟩ <;> exact le_rfl
  | top μ hμ b => exact hy.2.1

theorem lt_rank_of_mem_basic {x y : VaughanSpace} {k : OmegaOne × ℕ} (hk : k.1 < rank x)
    (hy : y ∈ basic x k) : k.1 < rank y := by
  cases x with
  | pt α i =>
    obtain ⟨δ, rfl, h, h'⟩ := hy
    by_cases hα : IsSuccLimit α
    · exact (h hα).1
    · exact (h' hα) ▸ hk
  | tip α hα =>
    rcases hy with rfl | ⟨j, rfl, -⟩ <;> exact hk
  | top μ hμ b => exact hy.1

theorem offStrip_of_mem_basic {x y : VaughanSpace} {k : OmegaOne × ℕ} (hx : OffStrip k.2 x)
    (hy : y ∈ basic x k) : OffStrip k.2 y := by
  cases x with
  | pt α i =>
    obtain ⟨δ, rfl, -, -⟩ := hy
    exact hx
  | tip α hα =>
    rcases hy with rfl | ⟨j, rfl, hj⟩
    · trivial
    · exact hj
  | top μ hμ b => exact hy.2.2.2

theorem basic_pt_of_not_isSuccLimit {α : OmegaOne} (hα : ¬IsSuccLimit α) (i : ℕ)
    (k : OmegaOne × ℕ) : basic (pt α i) k = {pt α i} := by
  ext y
  constructor
  · rintro ⟨δ, rfl, -, h⟩
    rw [h hα]
    rfl
  · rintro rfl
    exact ⟨α, rfl, fun h ↦ (hα h).elim, fun _ ↦ rfl⟩

theorem exists_pt_of_mem_basic_pt {α : OmegaOne} {i : ℕ} {k : OmegaOne × ℕ} {y : VaughanSpace}
    (hy : y ∈ basic (pt α i) k) : ∃ δ, y = pt δ i :=
  let ⟨δ, h, _⟩ := hy
  ⟨δ, h⟩

/-- **The key lemma**: every point of rank at most `l` has a basic neighbourhood on which the
colour at `l` is constant. For a limit column this uses that `coherentSeq l` is finite-to-one; for
`top μ` with `μ < l` that `coherentSeq l` and `coherentSeq μ` agree on a final segment of `μ`. -/
theorem exists_colour_eq (l : OmegaOne) (x : VaughanSpace) (hx : rank x ≤ l) :
    ∃ k, IsIndex x k ∧ ∀ y ∈ basic x k, colour l y = colour l x := by
  cases x with
  | pt α i =>
    by_cases hα : IsSuccLimit α
    · obtain ⟨β, hβ, hβ'⟩ := exists_lt_forall_lt_coherentSeq hα.bot_lt hx i
      refine ⟨(β, 0), Or.inr hβ, ?_⟩
      rintro y ⟨δ, rfl, h, -⟩
      rw [colour_pt_of_isSuccLimit hα]
      obtain ⟨hβδ, hδα⟩ := h hα
      rcases hδα.lt_or_eq with hlt | rfl
      · rw [← Bool.not_eq_false, colour_pt_eq_false_iff]
        exact fun h ↦ (hβ' δ hβδ hlt).not_ge h.2.2
      · exact colour_pt_of_isSuccLimit hα
    · refine ⟨(⊥, 0), isIndex_bot _ _, ?_⟩
      rw [basic_pt_of_not_isSuccLimit hα]
      rintro y rfl
      rfl
  | tip α hα =>
    refine ⟨(⊥, coherentSeq l α), isIndex_bot _ _, ?_⟩
    rintro y (rfl | ⟨j, rfl, hj⟩)
    · rfl
    · change colour l (pt α j) = tipColour α
      cases h : tipColour α
      · exact colour_pt_eq_false_iff.2 ⟨hα, h, hj⟩
      · rw [← Bool.not_eq_false, colour_pt_eq_false_iff]
        exact fun h' ↦ Bool.false_ne_true (h'.2.1.symm.trans h)
  | top μ hμ b =>
    rcases (show μ ≤ l from hx).lt_or_eq with hlt | rfl
    · obtain ⟨β, hβ, hβ'⟩ := exists_lt_forall_coherentSeq_eq hμ.bot_lt hlt
      refine ⟨(β, 0), Or.inr hβ, ?_⟩
      rintro y ⟨hy₁, hy₂, hy₃, -⟩
      refine Eq.trans ?_ hy₃
      cases y with
      | pt δ j =>
        rcases (show δ ≤ μ from hy₂).lt_or_eq with hδ | rfl
        · exact colour_pt_congr (hβ' δ hy₁ hδ)
        · rw [colour_pt_of_isSuccLimit hμ, colour_pt_of_isSuccLimit hμ]
      | tip => rfl
      | top => rfl
    · exact ⟨(⊥, 0), isIndex_bot _ _, fun y hy ↦ hy.2.2.1⟩

/-- Every point of a basic neighbourhood has a basic neighbourhood inside it. -/
theorem exists_basic_subset {x y : VaughanSpace} {k : OmegaOne × ℕ} (hk : IsIndex x k)
    (hy : y ∈ basic x k) : ∃ k', IsIndex y k' ∧ basic y k' ⊆ basic x k := by
  cases x with
  | pt α i =>
    obtain ⟨δ, rfl, h, h'⟩ := hy
    by_cases hδ : IsSuccLimit δ
    · have hα : IsSuccLimit α := by
        by_contra hα
        exact hα (h' hα ▸ hδ)
      refine ⟨(k.1, 0), Or.inr (h hα).1, ?_⟩
      rintro z ⟨ε, rfl, hz, -⟩
      obtain ⟨hz₁, hz₂⟩ := hz hδ
      exact ⟨ε, rfl, fun _ ↦ ⟨hz₁, hz₂.trans (h hα).2⟩, fun h'' ↦ (h'' hα).elim⟩
    · refine ⟨(⊥, 0), isIndex_bot _ _, ?_⟩
      rw [basic_pt_of_not_isSuccLimit hδ, singleton_subset_iff]
      exact ⟨δ, rfl, h, h'⟩
  | tip α hα =>
    rcases hy with rfl | ⟨j, rfl, hj⟩
    · exact ⟨k, hk, subset_rfl⟩
    · refine ⟨(⊥, 0), isIndex_bot _ _, ?_⟩
      rw [basic_pt_of_not_isSuccLimit hα, singleton_subset_iff]
      exact Or.inr ⟨j, rfl, hj⟩
  | top μ hμ b =>
    obtain ⟨hy₁, hy₂, hy₃, hy₄⟩ := hy
    obtain ⟨k₀, hk₀, hc⟩ := exists_colour_eq μ y hy₂
    refine ⟨(max k.1 k₀.1, max k.2 k₀.2),
      Or.inr (max_lt hy₁ (hk₀.elim (fun h ↦ h ▸ bot_le.trans_lt hy₁) id)), fun z hz ↦ ?_⟩
    have hz₀ := basic_anti y (le_max_right _ _) (le_max_right _ _) hz
    have hz₁ := basic_anti y (k := k) (le_max_left _ _) (le_max_left _ _) hz
    exact ⟨lt_rank_of_mem_basic hy₁ hz₁, (rank_le_of_mem_basic hz).trans hy₂,
      (hc z hz₀).trans hy₃, offStrip_of_mem_basic hy₄ hz₁⟩

/-- The neighbourhood filter of a point, generated by its basic neighbourhoods. -/
def nhdsBasis (x : VaughanSpace) : Filter VaughanSpace :=
  ⨅ (k) (_ : IsIndex x k), 𝓟 (basic x k)

theorem hasBasis_nhdsBasis (x : VaughanSpace) : (nhdsBasis x).HasBasis (IsIndex x) (basic x) :=
  hasBasis_biInf_principal' (fun _ hk _ hk' ↦ ⟨_, isIndex_max hk hk',
    basic_anti x (le_max_left _ _) (le_max_left _ _),
    basic_anti x (le_max_right _ _) (le_max_right _ _)⟩) ⟨_, isIndex_bot x 0⟩

instance : TopologicalSpace VaughanSpace :=
  .mkOfNhds nhdsBasis

theorem nhds_eq (x : VaughanSpace) : 𝓝 x = nhdsBasis x :=
  TopologicalSpace.nhds_mkOfNhds_of_hasBasis hasBasis_nhdsBasis (fun _ _ ↦ mem_basic_self)
    (fun x _ hk ↦ (hasBasis_nhdsBasis x).eventually_iff.2 ⟨_, hk, fun _ hy ↦
      let ⟨_, hk', hs⟩ := exists_basic_subset hk hy
      (hasBasis_nhdsBasis _).mem_of_superset hk' hs⟩) x

/-- The basic neighbourhoods form a base of the neighbourhoods of each point. -/
theorem hasBasis_nhds (x : VaughanSpace) : (𝓝 x).HasBasis (IsIndex x) (basic x) :=
  nhds_eq x ▸ hasBasis_nhdsBasis x

theorem isOpen_basic {x : VaughanSpace} {k : OmegaOne × ℕ} (hk : IsIndex x k) :
    IsOpen (basic x k) :=
  isOpen_iff_mem_nhds.2 fun _ hy ↦
    let ⟨_, hk', hs⟩ := exists_basic_subset hk hy
    (hasBasis_nhds _).mem_of_superset hk' hs

/-! ### Separation: the basic neighbourhoods are clopen -/

theorem isClosed_of_forall {s : Set VaughanSpace}
    (h : ∀ y ∉ s, ∃ k, IsIndex y k ∧ ∀ z ∈ basic y k, z ∉ s) : IsClosed s :=
  isOpen_compl_iff.1 <| isOpen_iff_mem_nhds.2 fun y hy ↦
    let ⟨_, hk, hd⟩ := h y hy
    (hasBasis_nhds y).mem_of_superset hk hd

/-- A point of rank above `β` has a basic neighbourhood of points of rank above `β`. -/
theorem exists_basic_subset_lt_rank {y : VaughanSpace} {β : OmegaOne} (h : β < rank y) :
    ∃ k, IsIndex y k ∧ ∀ z ∈ basic y k, β < rank z :=
  ⟨(β, 0), Or.inr h, fun _ hz ↦ lt_rank_of_mem_basic h hz⟩

/-- A point off the column of height `i` has a basic neighbourhood off that column. -/
theorem exists_basic_subset_ne_pt {y : VaughanSpace} {i : ℕ} (hy : ∀ δ, y ≠ pt δ i) :
    ∃ k, IsIndex y k ∧ ∀ z ∈ basic y k, ∀ δ, z ≠ pt δ i := by
  cases y with
  | pt α j =>
    refine ⟨(⊥, 0), isIndex_bot _ _, fun z hz δ hzδ ↦ ?_⟩
    obtain ⟨ε, rfl⟩ := exists_pt_of_mem_basic_pt hz
    cases hzδ
    exact hy α rfl
  | tip α hα =>
    refine ⟨(⊥, i + 1), isIndex_bot _ _, ?_⟩
    rintro z (rfl | ⟨j, rfl, hj⟩) δ hzδ
    · cases hzδ
    · cases hzδ
      omega
  | top μ hμ b =>
    refine ⟨(⊥, i + 1), isIndex_bot _ _, ?_⟩
    rintro z ⟨-, -, -, hz⟩ δ rfl
    exact Nat.not_succ_le_self i hz

theorem isClosed_basic {x : VaughanSpace} {k : OmegaOne × ℕ} (hk : IsIndex x k) :
    IsClosed (basic x k) := by
  refine isClosed_of_forall fun y hy ↦ ?_
  -- points of rank above that of `x`
  rcases lt_or_ge (rank x) (rank y) with hxy | hyx
  · obtain ⟨k', hk', h⟩ := exists_basic_subset_lt_rank hxy
    exact ⟨k', hk', fun z hz hz' ↦ (h z hz).not_ge (rank_le_of_mem_basic hz')⟩
  cases x with
  | pt α i =>
    by_cases hcol : ∀ δ, y ≠ pt δ i
    · obtain ⟨k', hk', h⟩ := exists_basic_subset_ne_pt hcol
      exact ⟨k', hk', fun z hz hz' ↦
        let ⟨δ, hδ⟩ := exists_pt_of_mem_basic_pt hz'
        h z hz δ hδ⟩
    push Not at hcol
    obtain ⟨δ, rfl⟩ := hcol
    by_cases hα : IsSuccLimit α
    · have hδβ : δ ≤ k.1 := by
        by_contra! h
        exact hy ⟨δ, rfl, fun _ ↦ ⟨h, hyx⟩, fun h' ↦ (h' hα).elim⟩
      refine ⟨(⊥, 0), isIndex_bot _ _, fun z hz hz' ↦ ?_⟩
      exact ((rank_le_of_mem_basic hz).trans hδβ).not_gt
        (lt_rank_of_mem_basic (hk.lt hα) hz')
    · have hδα : δ < α := by
        refine hyx.lt_of_ne fun h ↦ hy ?_
        subst h
        exact mem_basic_self hk
      refine ⟨(⊥, 0), isIndex_bot _ _, fun z hz hz' ↦ ?_⟩
      rw [basic_pt_of_not_isSuccLimit hα] at hz'
      subst hz'
      exact ((rank_le_of_mem_basic hz).trans_lt hδα).ne rfl
  | tip α hα =>
    rcases hyx.lt_or_eq with hlt | heq
    · refine ⟨(⊥, 0), isIndex_bot _ _, fun z hz hz' ↦ ?_⟩
      have : rank z = α := by rcases hz' with rfl | ⟨j, rfl, -⟩ <;> rfl
      exact ((rank_le_of_mem_basic hz).trans_lt hlt).ne this
    · cases y with
      | pt δ j =>
        obtain rfl : δ = α := heq
        refine ⟨(⊥, 0), isIndex_bot _ _, fun z hz hz' ↦ ?_⟩
        rw [basic_pt_of_not_isSuccLimit hα] at hz
        exact hy (hz ▸ hz')
      | tip δ hδ =>
        obtain rfl : δ = α := heq
        exact (hy (mem_insert _ _)).elim
      | top μ hμ b =>
        obtain rfl : μ = α := heq
        exact (hα hμ).elim
  | top μ hμ b =>
    simp only [basic, mem_ofPred_eq, not_and] at hy
    by_cases h₁ : k.1 < rank y
    · by_cases h₃ : colour μ y = b
      · have h₄ := hy h₁ hyx h₃
        cases y with
        | pt δ j =>
          refine ⟨(⊥, 0), isIndex_bot _ _, fun z hz hz' ↦ ?_⟩
          obtain ⟨ε, rfl⟩ := exists_pt_of_mem_basic_pt hz
          exact h₄ hz'.2.2.2
        | tip => exact (h₄ trivial).elim
        | top => exact (h₄ trivial).elim
      · obtain ⟨k', hk', hc⟩ := exists_colour_eq μ y hyx
        exact ⟨k', hk', fun z hz hz' ↦ h₃ ((hc z hz).symm.trans hz'.2.2.1)⟩
    · exact ⟨(⊥, 0), isIndex_bot _ _, fun z hz hz' ↦
        h₁ (hz'.1.trans_le (rank_le_of_mem_basic hz))⟩

theorem isClopen_basic {x : VaughanSpace} {k : OmegaOne × ℕ} (hk : IsIndex x k) :
    IsClopen (basic x k) :=
  ⟨isClosed_basic hk, isOpen_basic hk⟩

/-- The basic neighbourhoods form a base of the topology. -/
theorem isTopologicalBasis_basic :
    TopologicalSpace.IsTopologicalBasis {s | ∃ x k, IsIndex x k ∧ basic x k = s} :=
  TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun _ hs ↦ by obtain ⟨_, _, hk, rfl⟩ := hs; exact isOpen_basic hk) fun x _ hx hu ↦
      let ⟨k, hk, hs⟩ := (hasBasis_nhds x).mem_iff.1 (hu.mem_nhds hx)
      ⟨_, ⟨x, k, hk, rfl⟩, mem_basic_self hk, hs⟩

/-- Vaughan's space is zero-dimensional: its basic neighbourhoods are clopen. -/
instance instZeroDimensionalSpace : ZeroDimensionalSpace VaughanSpace :=
  .of_isTopologicalBasis (fun _ hs ↦ by obtain ⟨_, _, hk, rfl⟩ := hs; exact isClopen_basic hk)
    isTopologicalBasis_basic

instance instT0Space : T0Space VaughanSpace := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_contra hne
  have key : ∀ x y : VaughanSpace, Inseparable x y → ∀ k, IsIndex x k → y ∈ basic x k :=
    fun x y h k hk ↦ mem_of_mem_nhds (h.nhds_eq ▸ (hasBasis_nhds x).mem_of_mem hk)
  rcases lt_trichotomy (rank x) (rank y) with hlt | heq | hlt
  · exact (lt_rank_of_mem_basic hlt (key y x hxy.symm (rank x, 0) (Or.inr hlt))).false
  · cases x with
    | pt α i =>
      obtain ⟨δ, hδ⟩ := exists_pt_of_mem_basic_pt (key _ _ hxy _ (isIndex_bot _ 0))
      subst hδ
      exact hne (congrArg (pt · i) heq)
    | tip α hα =>
      cases y with
      | pt δ j =>
        obtain ⟨ε, hε⟩ := exists_pt_of_mem_basic_pt (key _ _ hxy.symm _ (isIndex_bot _ 0))
        cases hε
      | tip δ hδ =>
        obtain rfl : α = δ := heq
        exact hne rfl
      | top μ hμ b =>
        obtain rfl : α = μ := heq
        exact hα hμ
    | top μ hμ b =>
      cases y with
      | pt δ j =>
        obtain ⟨ε, hε⟩ := exists_pt_of_mem_basic_pt (key _ _ hxy.symm _ (isIndex_bot _ 0))
        cases hε
      | tip δ hδ =>
        obtain rfl : μ = δ := heq
        exact hδ hμ
      | top ν hν c =>
        obtain rfl : μ = ν := heq
        have := (key _ _ hxy _ (isIndex_bot _ 0)).2.2.1
        exact hne (by cases this; rfl)
  · exact (lt_rank_of_mem_basic hlt (key x y hxy (rank y, 0) (Or.inr hlt))).false

/-- Vaughan's space is first countable: a point of rank `α` has a basic neighbourhood for each of
the countably many pairs `(β, n)` with `β ≤ α`. -/
instance instFirstCountableTopology : FirstCountableTopology VaughanSpace :=
  ⟨fun x ↦ HasCountableBasis.isCountablyGenerated ⟨hasBasis_nhds x,
    ((countable_Iic (rank x)).prod countable_univ).mono fun _ hk ↦
      mem_prod.2 ⟨mem_Iic.2 (hk.elim (fun h ↦ h ▸ bot_le) le_of_lt), mem_univ _⟩⟩⟩

/-- `T₃.₅`, by Mathlib's instance for zero-dimensional `T₀` spaces; recorded for reference. -/
example : T35Space VaughanSpace := inferInstance

/-! ### Compactness: the initial parts are compact and open -/

theorem tendsto_pt_tip (α : OmegaOne) (hα : ¬IsSuccLimit α) :
    Tendsto (pt α) atTop (𝓝 (tip α hα)) :=
  (hasBasis_nhds _).tendsto_right_iff.2 fun k _ ↦
    (eventually_ge_atTop k.2).mono fun j hj ↦ Or.inr ⟨j, rfl, hj⟩

theorem isOpen_setOf_rank_le (α : OmegaOne) : IsOpen {x : VaughanSpace | rank x ≤ α} :=
  isOpen_iff_mem_nhds.2 fun x hx ↦ (hasBasis_nhds x).mem_of_superset (isIndex_bot x 0)
    fun _ hy ↦ (rank_le_of_mem_basic hy).trans hx

theorem setOf_rank_eq_of_not_isSuccLimit {α : OmegaOne} (hα : ¬IsSuccLimit α) :
    {x : VaughanSpace | rank x = α} = insert (tip α hα) (range (pt α)) := by
  ext x
  cases x with
  | pt δ j =>
    simp only [mem_ofPred_eq, rank, mem_insert_iff, reduceCtorEq, mem_range, pt.injEq, false_or]
    exact ⟨fun h ↦ ⟨j, h.symm, rfl⟩, fun ⟨_, h, _⟩ ↦ h.symm⟩
  | tip δ hδ =>
    simp only [mem_ofPred_eq, rank, mem_insert_iff, tip.injEq, mem_range, reduceCtorEq,
      exists_false, or_false]
  | top μ hμ b =>
    simp only [mem_ofPred_eq, rank, mem_insert_iff, reduceCtorEq, mem_range, exists_false,
      or_self, iff_false]
    rintro rfl
    exact hα hμ

/-- Every initial part `{x | rank x ≤ α}` of Vaughan's space is compact (Vaughan's `X_{α+1}`).
By induction on `α`, with ultrafilters: an ultrafilter on the part either lives on a smaller
part, or, for non-limit `α`, on the convergent sequence over `α`, or, for limit `α`, it converges
to a point of the column over `α` (if it contains a column) or to `top α _ b` (where `b` is the
colour at `α` of almost all of it). -/
theorem isCompact_setOf_rank_le (α : OmegaOne) : IsCompact {x : VaughanSpace | rank x ≤ α} := by
  induction α using WellFoundedLT.induction with
  | _ α ih =>
  rw [isCompact_iff_ultrafilter_le_nhds]
  intro F hF
  have hF' : {x : VaughanSpace | rank x ≤ α} ∈ F := le_principal_iff.1 hF
  by_cases hlow : ∃ β < α, {x : VaughanSpace | rank x ≤ β} ∈ F
  · obtain ⟨β, hβ, hβF⟩ := hlow
    obtain ⟨x, hx, hFx⟩ := (ih β hβ).ultrafilter_le_nhds F (le_principal_iff.2 hβF)
    exact ⟨x, le_trans hx hβ.le, hFx⟩
  push Not at hlow
  have hhigh : ∀ β < α, {x : VaughanSpace | β < rank x} ∈ F := fun β hβ ↦ by
    filter_upwards [(F.mem_or_compl_mem _).resolve_left (hlow β hβ)] with x hx
    exact not_le.1 hx
  by_cases hα : IsSuccLimit α
  · by_cases hcol : ∃ i, {x : VaughanSpace | ∃ δ, x = pt δ i} ∈ F
    · obtain ⟨i, hi⟩ := hcol
      refine ⟨pt α i, show rank (pt α i) ≤ α from le_rfl, (hasBasis_nhds _).ge_iff.2 fun k hk ↦ ?_⟩
      filter_upwards [hi, hhigh k.1 (hk.lt hα), hF'] with x hx h₁ h₂
      obtain ⟨δ, rfl⟩ := hx
      exact ⟨δ, rfl, fun _ ↦ ⟨h₁, h₂⟩, fun h ↦ (h hα).elim⟩
    push Not at hcol
    have hcol' : ∀ i, {x : VaughanSpace | ∀ δ, x ≠ pt δ i} ∈ F := fun i ↦ by
      filter_upwards [(F.mem_or_compl_mem _).resolve_left (hcol i)] with x hx δ hxδ
      exact hx ⟨δ, hxδ⟩
    obtain ⟨b, hb⟩ : ∃ b, {x : VaughanSpace | colour α x = b} ∈ F := by
      rcases F.mem_or_compl_mem {x : VaughanSpace | colour α x = true} with h | h
      · exact ⟨true, h⟩
      · refine ⟨false, ?_⟩
        filter_upwards [h] with x hx
        simpa using hx
    refine ⟨top α hα b, show rank (top α hα b) ≤ α from le_rfl,
      (hasBasis_nhds _).ge_iff.2 fun k hk ↦ ?_⟩
    have hstrip : {x : VaughanSpace | OffStrip k.2 x} ∈ F := by
      filter_upwards [(biInter_mem (finite_Iio k.2)).2 fun i _ ↦ hcol' i] with x hx
      cases x with
      | pt δ j =>
        by_contra h
        exact mem_iInter₂.1 hx j (not_le.1 h) δ rfl
      | tip => trivial
      | top => trivial
    filter_upwards [hhigh k.1 (hk.lt hα), hF', hb, hstrip] with x h₁ h₂ h₃ h₄
    exact ⟨h₁, h₂, h₃, h₄⟩
  · have hS : {x : VaughanSpace | rank x = α} ∈ F := by
      rcases not_isSuccLimit_iff.1 hα with hmin | hpre
      · filter_upwards [hF'] with x hx
        exact le_antisymm hx (hmin.eq_bot ▸ bot_le)
      · obtain ⟨β, hβ⟩ := not_isSuccPrelimit_iff.1 hpre
        filter_upwards [hF', hhigh β hβ.lt] with x hx hx'
        exact le_antisymm hx (not_lt.1 fun h ↦ (hβ.le_of_lt h).not_gt hx')
    have hK : IsCompact {x : VaughanSpace | rank x = α} := by
      rw [setOf_rank_eq_of_not_isSuccLimit hα]
      exact (tendsto_pt_tip α hα).isCompact_insert_range
    obtain ⟨x, hx, h⟩ := hK.ultrafilter_le_nhds F (le_principal_iff.2 hS)
    exact ⟨x, (show rank x = α from hx).le, h⟩

theorem isClosed_setOf_rank_le (α : OmegaOne) : IsClosed {x : VaughanSpace | rank x ≤ α} :=
  (isCompact_setOf_rank_le α).isClosed

/-- Vaughan's space is locally compact: every point lies in a compact open initial part. -/
instance instWeaklyLocallyCompactSpace : WeaklyLocallyCompactSpace VaughanSpace :=
  ⟨fun x ↦ ⟨_, isCompact_setOf_rank_le (rank x),
    (isOpen_setOf_rank_le _).mem_nhds (show rank x ≤ rank x from le_rfl)⟩⟩

/-- A countable set of points lies in some initial part. -/
theorem exists_subset_setOf_rank_le {s : Set VaughanSpace} (hs : s.Countable) :
    ∃ α, s ⊆ {x | rank x ≤ α} :=
  let ⟨α, hα⟩ := bddAbove_of_countable (hs.image rank)
  ⟨α, fun _ hx ↦ hα (mem_image_of_mem rank hx)⟩

/-- Vaughan's space is ω-bounded: every countable set has compact closure. -/
theorem isCompact_closure_of_countable {s : Set VaughanSpace} (hs : s.Countable) :
    IsCompact (closure s) :=
  let ⟨α, hα⟩ := exists_subset_setOf_rank_le hs
  (isCompact_setOf_rank_le α).of_isClosed_subset isClosed_closure
    (closure_minimal hα (isClosed_setOf_rank_le α))

/-- Vaughan's space is countably compact, being ω-bounded. -/
instance instCountablyCompactSpace : CountablyCompactSpace VaughanSpace :=
  countablyCompactSpace_of_omegaBounded fun _ ↦ isCompact_closure_of_countable

/-- Vaughan's space is not separable: the closure of a countable set lies in an initial part. -/
theorem not_separableSpace : ¬SeparableSpace VaughanSpace := fun _ ↦ by
  obtain ⟨D, hD, hdense⟩ := exists_countable_dense VaughanSpace
  obtain ⟨α, hα⟩ := exists_subset_setOf_rank_le hD
  have := closure_minimal hα (isClosed_setOf_rank_le α)
  rw [hdense.closure_eq] at this
  exact (lt_succ α).not_ge (this (mem_univ (pt (succ α) 0)))

/-! ### Not normal -/

theorem tipColour_eq_true_iff {α : OmegaOne} : tipColour α = true ↔ toOrd α % 2 = 0 ∧ α ≠ ⊥ := by
  simp [tipColour]

/-- Above every countable ordinal there are non-limit ordinals of each colour. -/
theorem exists_gt_tipColour (x : OmegaOne) (c : Bool) :
    ∃ y, x < y ∧ ¬IsSuccLimit y ∧ tipColour y = c := by
  have h₁ : x < succ x := lt_succ x
  have h₂ : x < succ (succ x) := h₁.trans (lt_succ _)
  have hne₁ : succ x ≠ ⊥ := (bot_le.trans_lt h₁).ne'
  have hne₂ : succ (succ x) ≠ ⊥ := (bot_le.trans_lt h₂).ne'
  have hmod := Ordinal.add_one_mod_two (toOrd (succ x))
  rw [← toOrd_succ] at hmod
  have one_mod : (1 : Ordinal) % 2 = 1 := Ordinal.mod_eq_of_lt one_lt_two
  rcases Ordinal.mod_two_eq_zero_or_one (toOrd (succ x)) with h | h
  · rw [h, zero_add, one_mod] at hmod
    cases c
    · exact ⟨_, h₂, not_isSuccLimit_succ _, by simp [tipColour, hmod]⟩
    · exact ⟨_, h₁, not_isSuccLimit_succ _, tipColour_eq_true_iff.2 ⟨h, hne₁⟩⟩
  · rw [h, one_add_one_eq_two, Ordinal.mod_self] at hmod
    cases c
    · exact ⟨_, h₁, not_isSuccLimit_succ _, by simp [tipColour, h]⟩
    · exact ⟨_, h₂, not_isSuccLimit_succ _, tipColour_eq_true_iff.2 ⟨hmod, hne₂⟩⟩

/-- The extra points of colour `c`: for `c = true` Vaughan's set `H` of the points `h_α`, for
`c = false` his set `K` of the points `k_α`. -/
def IsExtra (c : Bool) : VaughanSpace → Prop
  | pt _ _ => False
  | tip α _ => tipColour α = c
  | top _ _ b => b = c

theorem colour_of_isExtra {c : Bool} {l : OmegaOne} {z : VaughanSpace} (h : IsExtra c z) :
    colour l z = c := by
  cases z with
  | pt => exact h.elim
  | tip => exact h
  | top => exact h

/-- The sets `H` and `K` are closed. -/
theorem isClosed_setOf_isExtra (c : Bool) : IsClosed {x | IsExtra c x} := by
  refine isClosed_of_forall fun y hy ↦ ?_
  cases y with
  | pt δ j =>
    refine ⟨(⊥, 0), isIndex_bot _ _, fun z hz hz' ↦ ?_⟩
    obtain ⟨ε, rfl⟩ := exists_pt_of_mem_basic_pt hz
    exact hz'
  | tip α hα =>
    refine ⟨(⊥, 0), isIndex_bot _ _, ?_⟩
    rintro z (rfl | ⟨j, rfl, -⟩) hz'
    · exact hy hz'
    · exact hz'
  | top μ hμ b =>
    exact ⟨(⊥, 0), isIndex_bot _ _, fun z hz hz' ↦
      hy (show b = c from hz.2.2.1.symm.trans (colour_of_isExtra hz'))⟩

theorem disjoint_setOf_isExtra :
    Disjoint {x : VaughanSpace | IsExtra true x} {x | IsExtra false x} := by
  refine disjoint_left.2 fun x h₁ h₂ ↦ ?_
  have := (colour_of_isExtra (l := ⊥) h₁).symm.trans (colour_of_isExtra h₂)
  cases this

/-- If an open set contains the extra points of colour `c`, then by the pigeonhole principle
there is a height `m` such that the columns lying in it from height `m` on form an unbounded set
of countable ordinals. -/
theorem exists_not_bddAbove_of_isOpen (c : Bool) {U : Set VaughanSpace} (hU : IsOpen U)
    (hsub : {x | IsExtra c x} ⊆ U) : ∃ m, ¬BddAbove {α | ∀ i, m ≤ i → pt α i ∈ U} := by
  by_contra! h
  have hc : {α : OmegaOne | ¬IsSuccLimit α ∧ tipColour α = c}.Countable := by
    refine (countable_iUnion (t := fun m ↦ {α | ∀ i, m ≤ i → pt α i ∈ U}) fun m ↦ ?_).mono
      fun α hα ↦ ?_
    · obtain ⟨b, hb⟩ := h m
      exact (countable_Iic b).mono fun _ hx ↦ hb hx
    · obtain ⟨k, -, hk⟩ := (hasBasis_nhds (tip α hα.1)).mem_iff.1
        (hU.mem_nhds (hsub (show IsExtra c (tip α hα.1) from hα.2)))
      exact mem_iUnion.2 ⟨k.2, fun i hi ↦ hk (Or.inr ⟨i, rfl, hi⟩)⟩
  obtain ⟨b, hb⟩ := bddAbove_of_countable hc
  obtain ⟨y, hy, hy'⟩ := exists_gt_tipColour b c
  exact (hb hy').not_gt hy

/-- **Vaughan's space is not normal.** If `U ⊇ H` and `W ⊇ K` are open, there are heights `m₁`,
`m₂` and unbounded sets `A`, `B` of columns lying in `U` (respectively `W`) from those heights on.
Below some limit `μ` the sets `A` and `B` interleave, so `pt μ (max m₁ m₂)` lies in the closures of
both `U` and `W`. -/
theorem not_normalSpace : ¬NormalSpace VaughanSpace := fun _ ↦ by
  obtain ⟨U, hUo, hHU, hUK⟩ := normal_exists_closure_subset (isClosed_setOf_isExtra true)
    (isClosed_setOf_isExtra false).isOpen_compl disjoint_setOf_isExtra.subset_compl_right
  obtain ⟨V, W, hVo, hWo, hUV, hKW, hVW⟩ := normal_separation isClosed_closure
    (isClosed_setOf_isExtra false) (disjoint_left.2 fun _ hx hxK ↦ hUK hx hxK)
  obtain ⟨m₁, hA⟩ := exists_not_bddAbove_of_isOpen true hUo hHU
  obtain ⟨m₂, hB⟩ := exists_not_bddAbove_of_isOpen false hWo hKW
  obtain ⟨μ, hμ, hμ'⟩ := exists_isSuccLimit_of_not_bddAbove hA hB
  have hmem : ∀ (S : Set VaughanSpace) (m : ℕ), m ≤ max m₁ m₂ →
      (∀ β < μ, ∃ a ∈ {α | ∀ i, m ≤ i → pt α i ∈ S}, β < a ∧ a < μ) →
      pt μ (max m₁ m₂) ∈ closure S := fun S m hm h ↦
    (mem_closure_iff_nhds_basis (hasBasis_nhds _)).2 fun k hk ↦ by
      obtain ⟨a, ha, h₁, h₂⟩ := h k.1 (hk.lt hμ)
      exact ⟨pt a (max m₁ m₂), ha _ hm, ⟨a, rfl, fun _ ↦ ⟨h₁, h₂.le⟩, fun h ↦ (h hμ).elim⟩⟩
  have h₁ := hmem U m₁ (le_max_left _ _) fun β hβ ↦ (hμ' β hβ).1
  have h₂ := hmem W m₂ (le_max_right _ _) fun β hβ ↦ (hμ' β hβ).2
  obtain ⟨z, hzV, hzW⟩ := mem_closure_iff_nhds.1 h₂ V (hVo.mem_nhds (hUV h₁))
  exact disjoint_left.1 hVW hzV hzW

/-! ### Consequences

The remaining values follow from the facts above by general theorems; we record them here. -/

/-- Vaughan's space is sequentially compact, being first countable and countably compact. -/
example : SeqCompactSpace VaughanSpace := inferInstance

/-- Vaughan's space is locally compact, being Hausdorff and weakly locally compact. -/
example : LocallyCompactSpace VaughanSpace := inferInstance

/-- Vaughan's space is totally separated, being zero-dimensional and `T₀`. -/
example : TotallySeparatedSpace VaughanSpace := inferInstance

/-- Vaughan's space is Urysohn (`T₂.₅`), being `T₃`. -/
example : T25Space VaughanSpace := inferInstance

instance : Nontrivial VaughanSpace :=
  ⟨⟨pt ⊥ 0, pt ⊥ 1, by simp⟩⟩

/-- Vaughan's space is not compact: a compact Hausdorff space is normal. -/
theorem not_compactSpace : ¬CompactSpace VaughanSpace := fun _ ↦
  not_normalSpace inferInstance

/-- Vaughan's space is not Lindelöf: a regular Lindelöf space is normal. -/
theorem not_lindelofSpace : ¬LindelofSpace VaughanSpace := fun _ ↦
  not_normalSpace inferInstance

/-- Vaughan's space is not σ-compact, since it is not Lindelöf. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace VaughanSpace := fun _ ↦
  not_lindelofSpace inferInstance

/-- Vaughan's space is not second countable, since it is not separable. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology VaughanSpace := fun _ ↦
  not_separableSpace inferInstance

/-- Vaughan's space is not metrizable, since it is not normal. -/
theorem not_metrizableSpace : ¬MetrizableSpace VaughanSpace := fun _ ↦
  letI := metrizableSpaceMetric VaughanSpace
  not_normalSpace inferInstance

/-- Vaughan's space is not completely normal, since it is not normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace VaughanSpace := fun _ ↦
  have : T5Space VaughanSpace := {}
  not_normalSpace inferInstance

/-- Vaughan's space is not perfectly normal, since it is not normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace VaughanSpace := fun h ↦
  not_normalSpace h.toNormalSpace

/-- Vaughan's space is not connected: it is totally disconnected and has two points. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace VaughanSpace := fun _ ↦
  not_subsingleton VaughanSpace ⟨fun x y ↦
    TotallyDisconnectedSpace.isTotallyDisconnected_univ univ subset_rfl isPreconnected_univ
      (mem_univ x) (mem_univ y)⟩

/-- Vaughan's space is not path connected, since it is not connected. -/
theorem not_pathConnectedSpace : ¬PathConnectedSpace VaughanSpace := fun _ ↦
  not_preconnectedSpace inferInstance

/-- Vaughan's space is not locally connected: a locally connected totally disconnected space is
discrete, hence normal. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace VaughanSpace := fun _ ↦ by
  have : DiscreteTopology VaughanSpace := discreteTopology_iff_isOpen_singleton.2 fun x ↦ by
    simpa using isOpen_connectedComponent (x := x)
  exact not_normalSpace ⟨fun s t _ _ hst ↦
    ⟨s, t, isOpen_discrete s, isOpen_discrete t, subset_rfl, subset_rfl, hst⟩⟩

/-- Vaughan's space is not locally path connected, since it is not locally connected. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace VaughanSpace := fun _ ↦
  not_locallyConnectedSpace inferInstance

end VaughanSpace

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Order
open scoped TopologyByExample

/-! ### Vaughan's space -/

namespace VaughanSpace

open OmegaOne

/-- **Vaughan's space does not satisfy the countable chain condition**: the singletons of the
points `pt (succ α) 0`, for countable ordinals `α`, are uncountably many disjoint nonempty open
sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : OmegaOne → Set VaughanSpace := fun α ↦ {pt (succ α) 0}
  have hpt {a b : OmegaOne} (hab : pt (succ a) 0 = pt (succ b) 0) : a = b := by
    simp only [pt.injEq, and_true] at hab
    exact succ_injective hab
  have hf : Function.Injective f := fun a b hab ↦ hpt (singleton_injective hab)
  have hopen (α : OmegaOne) : IsOpen (f α) := by
    change IsOpen {pt (succ α) 0}
    rw [← basic_pt_of_not_isSuccLimit (not_isSuccLimit_succ α) 0 (⊥, 0)]
    exact isOpen_basic (isIndex_bot _ _)
  have hc := h (range f) (by rintro _ ⟨α, rfl⟩; exact ⟨hopen α, singleton_nonempty _⟩) (by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    exact disjoint_singleton.2 fun heq ↦ hne (by rw [hpt heq]))
  exact not_countable_univ (by simpa using hc.preimage hf)

/-- **Vaughan's space is scattered.** In a nonempty set take the least rank `α` of its points. A
point `pt α i` of the set is isolated in it, since its basic neighbourhood `basic (pt α i) (⊥, 0)`
has no other point of rank at most `α`. Otherwise any point of rank `α` of the set is: its basic
neighbourhood `basic x (⊥, 0)` has its points of rank at most `α`, and those of rank `α` other than
`x` are points `pt α j`, or (for `x = top α b`) the other top point, of the other colour. -/
instance instScatteredSpace : ScatteredSpace VaughanSpace := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  obtain ⟨_, ⟨x, hxs, rfl⟩, hmin⟩ := wellFounded_lt.has_min _ (hs.image rank)
  have hrank : ∀ y ∈ s, rank y ≤ rank x → rank y = rank x := fun y hy hle ↦
    le_antisymm hle (not_lt.1 (hmin _ ⟨y, hy, rfl⟩))
  have hbasic (z : VaughanSpace) : basic z (⊥, 0) ∈ 𝓝 z :=
    (hasBasis_nhds z).mem_of_mem (isIndex_bot z 0)
  by_cases hp : ∃ i, pt (rank x) i ∈ s
  · obtain ⟨i, hi⟩ := hp
    refine ⟨_, hi, _, hbasic _, ?_⟩
    rintro y ⟨hyb, hys⟩
    obtain ⟨δ, rfl⟩ := exists_pt_of_mem_basic_pt hyb
    have hδ : δ = rank x := hrank _ hys (rank_le_of_mem_basic (x := pt (rank x) i) hyb)
    rw [hδ]
    rfl
  push Not at hp
  refine ⟨x, hxs, _, hbasic x, ?_⟩
  rintro y ⟨hyb, hys⟩
  have hy : rank y = rank x := hrank y hys (rank_le_of_mem_basic hyb)
  cases x with
  | pt β i => exact absurd hxs (hp i)
  | tip β hβ =>
    rcases hyb with rfl | ⟨j, rfl, -⟩
    · rfl
    · exact absurd hys (hp j)
  | top μ hμ b =>
    obtain ⟨-, -, hcol, -⟩ := hyb
    cases y with
    | pt δ j =>
      change δ = μ at hy
      subst hy
      exact absurd hys (hp j)
    | tip δ hδ =>
      change δ = μ at hy
      subst hy
      exact absurd hμ hδ
    | top ν hν c =>
      change ν = μ at hy
      subst hy
      change c = b at hcol
      subst hcol
      rfl

end VaughanSpace

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.VaughanLocalCountability
section _Consolidated_003

/-!
# Countable compact neighbourhoods in the existing Vaughan space

The source's locally countable, omega-bounded nonnormal example is the
already constructed Vaughan space. Its compact open initial parts are
countable, so no second construction is needed for the local-countability
statement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.VaughanSpace

/-- Every bounded-rank initial part of Vaughan's space is countable. -/
theorem countable_setOf_rank_le (α : OmegaOne) :
    {x : VaughanSpace | rank x ≤ α}.Countable := by
  have hpt : (⋃ β ∈ Iic α, Set.range (pt β)).Countable :=
    (OmegaOne.countable_Iic α).biUnion fun β _ ↦ countable_range (pt β)
  have htip : (⋃ β ∈ Iic α, ⋃ h : ¬Order.IsSuccLimit β, {tip β h}).Countable :=
    (OmegaOne.countable_Iic α).biUnion fun β _ ↦
      countable_iUnion fun _ ↦ countable_singleton _
  have htop : (⋃ β ∈ Iic α, ⋃ h : Order.IsSuccLimit β, Set.range (top β h)).Countable :=
    (OmegaOne.countable_Iic α).biUnion fun β _ ↦
      countable_iUnion fun _ ↦ countable_range _
  apply (hpt.union (htip.union htop)).mono
  intro x hx
  cases x with
  | pt β i => exact Or.inl (mem_iUnion₂.mpr ⟨β, hx, mem_range_self i⟩)
  | tip β h => exact Or.inr (Or.inl (mem_iUnion₂.mpr ⟨β, hx, mem_iUnion.mpr ⟨h, rfl⟩⟩))
  | top β h b =>
    exact Or.inr (Or.inr (mem_iUnion₂.mpr ⟨β, hx, mem_iUnion.mpr ⟨h, mem_range_self b⟩⟩))

/-- Each point has a neighbourhood that is countable, compact and open. -/
theorem exists_countable_compact_open_nhds (x : VaughanSpace) :
    ∃ U : Set VaughanSpace, x ∈ U ∧ IsOpen U ∧ IsCompact U ∧ U.Countable :=
  ⟨_, show rank x ≤ rank x from le_rfl,
    isOpen_setOf_rank_le (rank x), isCompact_setOf_rank_le (rank x),
    countable_setOf_rank_le (rank x)⟩

end TopologyByExample.VaughanSpace

end

end _Consolidated_003
