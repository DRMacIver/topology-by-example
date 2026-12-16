/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Clopen
import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Instances.RatLemmas
import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Spaces.General.Bundle03
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
import TopologyByExample.Theorems.Paracompactness

/-!
# `TopologyByExample.Spaces.RealAndMetric.Bundle09`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.DoubledDiscreteReals
section _Consolidated_001

/-!
# The doubled discrete real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.DoubledDiscreteReals

/-- Continuum many disjoint indiscrete pairs. -/
abbrev Space := WithDiscreteTopology ℝ × WithTopology Bool ⊤

/-- Every continuous interval image lies in a single two-point block. -/
theorem countable_path_range (f : unitInterval → Space) (hf : Continuous f) :
    (Set.range f).Countable := by
  have hs : Set.range f ⊆ ({(f 0).1} ×ˢ (Set.univ : Set (WithTopology Bool ⊤))) := by
    rintro _ ⟨t, rfl⟩
    exact ⟨TotallyDisconnectedSpace.eq_of_continuous (fun s ↦ (f s).1) hf.fst t 0, trivial⟩
  exact ((Set.finite_singleton _).prod (Set.toFinite _)).countable.mono hs

/-- A two-point block prevents the doubled space from being discrete. -/
theorem not_discreteTopology : ¬ DiscreteTopology Space := by
  intro h
  exact IndiscretePair.not_t0Space
    (isEmbedding_prodMkRight (WithTopology.toTopology ⊥ (0 : ℝ))).t0Space

/-- The doubled discrete real line is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬ LocallyInjectivelyPathConnectedSpace Space :=
  (not_injectivelyPathConnected_and_not_locally_of_countable_ranges
    countable_path_range not_discreteTopology).2

end TopologyByExample.DoubledDiscreteReals

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.LayeredMoore
section _Consolidated_002

/-!
# A Moore space with two functionally inseparable ends

Every pair of vertices on successive levels with distinct labels has a
common incident edge. Agreement of the labels on long initial segments
forces this edge into prescribed neighbourhoods. This gives countable
local bases while preventing separation of entire adjacent levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LayeredMoore

/-- Labels of the vertices on each level. -/
abbrev Label := ℕ → Bool

/-- The first k bits of a label. -/
def bits (k : ℕ) (x : Label) : Fin k → Bool := fun i ↦ x i

private theorem bits_mono {k l : ℕ} {x y : Label} (h : k ≤ l) (e : bits l x = bits l y) :
    bits k x = bits k y :=
  funext fun i ↦ congrFun e ⟨i, lt_of_lt_of_le i.isLt h⟩

private theorem bits_sep (x y : Label) : ∃ k, x ≠ y → bits k x ≠ bits k y := by
  by_cases e : x = y
  · exact ⟨0, fun h ↦ (h e).elim⟩
  obtain ⟨i, hi⟩ := Function.ne_iff.mp e
  exact ⟨i + 1, fun _ h ↦ hi (congrFun h ⟨i, i.lt_succ_self⟩)⟩

/-- Vertices, isolated edge points, and ends. -/
inductive Space
  | vertex (n : ℤ) (x : Label)
  | edge (n : ℤ) (x y : Label)
  | pole (e : Bool)

open Space

instance : Nontrivial Space := ⟨pole true, pole false, by simp⟩

/-- Signed height in the direction of an end. -/
def ht (e : Bool) (n : ℤ) : ℤ := if e then n else -n

/-- A tail with separate cutoffs for vertices and edges. -/
def tail (e : Bool) (a b : ℤ) : Set Space :=
  {z | match z with
  | vertex n _ => a ≤ ht e n
  | edge n _ _ => b ≤ ht e n
  | pole d => d = e}

/-- Neighbourhoods indexed by the length of the common initial segment. -/
def U (k : ℕ) : Space → Set Space
  | pole e => tail e (k + 1) k
  | edge n x y => {edge n x y}
  | vertex n x => {z | match z with
    | pole _ => False
    | vertex m y => m = n ∧ y = x
    | edge m y z => y ≠ z ∧ bits k y = bits k z ∧
      ((m = n ∧ y = x) ∨ (m + 1 = n ∧ z = x))}

private theorem self (z : Space) (k : ℕ) : z ∈ U k z := by
  cases z <;> simp [U, tail]

private theorem mono {k l : ℕ} (h : k ≤ l) (x : Space) : U l x ⊆ U k x := by
  match x with
  | edge _ _ _ => exact Subset.rfl
  | vertex _ _ =>
    rintro (_ | _ | _) hv
    · exact hv
    · exact ⟨hv.1, bits_mono h hv.2.1, hv.2.2⟩
    exact hv
  | pole _ =>
    rintro (_ | _ | _) hv <;> simp [U, tail] at * <;> omega

instance : TopologicalSpace Space where
  IsOpen S := ∀ z ∈ S, ∃ k, U k z ⊆ S
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter S T hs ht := by
    intro z hz
    obtain ⟨k, hk⟩ := hs z hz.1
    obtain ⟨l, hl⟩ := ht z hz.2
    exact ⟨max k l, subset_inter ((mono (le_max_left k l) _).trans hk)
      ((mono (le_max_right k l) _).trans hl)⟩
  isOpen_sUnion S hs := by
    intro z hz
    obtain ⟨s, hs', hz⟩ := mem_sUnion.mp hz
    obtain ⟨k, hk⟩ := hs s hs' z hz
    exact ⟨k, hk.trans (subset_sUnion_of_mem hs')⟩

private theorem op {S : Set Space} : IsOpen S ↔ ∀ z ∈ S, ∃ k, U k z ⊆ S := Iff.rfl

private theorem tail_open (e : Bool) (k : ℤ) : IsOpen (tail e (k + 1) k) := by
  apply op.mpr
  rintro (⟨n, x⟩ | ⟨n, x, y⟩ | ⟨d⟩) hz
  · refine ⟨0, ?_⟩
    rintro (_ | _ | _) h
    · simpa [tail, h.1] using hz
    · rcases h.2.2 with ⟨h, _⟩ | ⟨h, _⟩ <;> cases e <;> simp [ht, tail] at * <;> omega
    exact False.elim h
  · exact ⟨0, singleton_subset_iff.mpr hz⟩
  rw [show d = e from hz]
  refine ⟨k.toNat, ?_⟩
  rintro (_ | _ | _) h <;> simp [U, tail] at * <;> omega

private theorem basic_open (k) (z) : IsOpen (U k z) := by
  match z with
  | pole _ => exact tail_open _ _
  | edge _ _ _ =>
    apply op.mpr
    rintro _ rfl
    exact ⟨k, Subset.rfl⟩
  | vertex n x =>
    apply op.mpr
    rintro (⟨m, y⟩ | _ | _) h
    · rw [show m = n from h.1, show y = x from h.2]
      exact ⟨k, Subset.rfl⟩
    · exact ⟨0, singleton_subset_iff.mpr h⟩
    exact False.elim h

private theorem basis {S : Set Space} {x} (hs : S ∈ 𝓝 x) : ∃ k, U k x ⊆ S := by
  obtain ⟨V, hv, hv', hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨k, hk⟩ := op.mp hv' x hx
  exact ⟨k, hk.trans hv⟩

private theorem unique_centre (z : Space) : ∃ k, ∀ w, z ∈ U k w → w = z := by
  match z with
  | pole e =>
    refine ⟨0, ?_⟩
    rintro (_ | _ | _) h <;> simp [U, tail] at h
    exact congrArg pole h.symm
  | vertex n x =>
    refine ⟨n.natAbs + 1, ?_⟩
    rintro (_ | _ | e) h
    · exact (show vertex n x = _ from congrArg₂ vertex h.1 h.2).symm
    · simp [U] at h
    have := le_abs_self n
    have := neg_le_abs n
    cases e <;> simp [U, ht, tail] at h <;> omega
  | edge n x y =>
    obtain ⟨k, hk⟩ := bits_sep x y
    refine ⟨max k (n.natAbs + 1), ?_⟩
    rintro (_ | _ | e) h
    · exact (hk h.1 (bits_mono (le_max_left _ _) h.2.1)).elim
    · exact (mem_singleton_iff.mp h).symm
    have := le_abs_self n
    have := neg_le_abs n
    cases e <;> simp [U, ht, tail] at h <;> omega

instance : T1Space Space := by
  refine t1Space_iff_exists_open.mpr ?_
  intro x y h
  obtain ⟨k, hk⟩ := unique_centre y
  exact ⟨U k x, basic_open _ _, self _ _, fun e ↦ h (hk x e)⟩

instance : Develop.Developable Space := by
  refine ⟨U, fun k z ↦ ⟨basic_open _ _, self _ _⟩, ?_⟩
  intro z S hs
  obtain ⟨k, hk⟩ := unique_centre z
  obtain ⟨l, hl⟩ := basis hs
  refine ⟨max k l, fun w hw ↦ ?_⟩
  rw [hk w (mono (le_max_left _ _) w hw)]
  exact (mono (le_max_right _ _) z).trans hl

private theorem tail_closed (e : Bool) (k : ℤ) : IsClosed (tail e k (k + 1)) := by
  apply isOpen_compl_iff.mp
  have h : (tail e k (k + 1))ᶜ = tail (!e) (-k + 1) (-k) := by
    ext z
    cases z <;> cases e <;> simp [tail, ht] <;> omega
  rw [h]
  exact tail_open _ _

private theorem patch_closed (k : ℕ) (n : ℤ) (x : Label) : IsClosed (U k (vertex n x)) := by
  apply isOpen_compl_iff.mp
  apply op.mpr
  rintro (⟨m, y⟩ | _ | e) hz
  · obtain ⟨l, hl⟩ := bits_sep x y
    refine ⟨l, ?_⟩
    rintro (⟨i, z⟩ | ⟨i, a, b⟩ | _) hv hp
    · exact hz ⟨hv.1.symm.trans hp.1, hv.2.symm.trans hp.2⟩
    · obtain ⟨hne, hbits, h⟩ := hv
      rcases h with ⟨h, rfl⟩ | ⟨h, rfl⟩ <;>
        rcases hp.2.2 with ⟨h', rfl⟩ | ⟨h', rfl⟩
      · exact hz ⟨h.symm.trans h', rfl⟩
      · exact hl hne.symm hbits.symm
      · exact hl hne hbits
      exact hz ⟨h.symm.trans h', rfl⟩
    exact False.elim hv
  · exact ⟨0, singleton_subset_iff.mpr hz⟩
  have := le_abs_self n
  have := neg_le_abs n
  refine ⟨n.natAbs + 2, ?_⟩
  rintro (_ | _ | _) hv hp
  · cases e <;> simp [U, tail, ht] at hv hp <;> omega
  · rcases hp.2.2 with ⟨h', _⟩ | ⟨h', _⟩ <;> cases e <;> simp [U, tail, ht] at hv <;> omega
  exact False.elim hp

instance : RegularSpace Space := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro z S hs
  obtain ⟨k, hk⟩ := basis hs
  match z with
  | vertex _ _ =>
    exact ⟨_, (basic_open k _).mem_nhds (self _ _), patch_closed _ _ _, hk⟩
  | edge _ _ _ =>
    exact ⟨_, (basic_open k _).mem_nhds (self _ _), isClosed_singleton, hk⟩
  | pole e =>
    refine ⟨_, mem_of_superset ((basic_open (k + 2) _).mem_nhds (self _ _)) ?_,
      tail_closed e (k + 1), Subset.trans ?_ hk⟩ <;>
      rintro (_ | _ | _) h <;> simp [U, tail] at * <;> omega

instance : Develop.Moore Space := ⟨⟨inferInstance, inferInstance⟩, inferInstance⟩

/-- Only countably many labels can be separated across a given adjacent pair of levels
by the same two disjoint open sets. -/
theorem countable_labels (n : ℤ) {A B : Set Space} (ha : IsOpen A) (hb : IsOpen B)
    (hd : Disjoint A B) :
    {x | vertex n x ∈ A ∧ vertex (n + 1) x ∈ B}.Countable := by
  let W (k : ℕ) := {x | U k (vertex n x) ⊆ A ∧ U k (vertex (n + 1) x) ⊆ B}
  have hw (k) : (W k).Finite := by
    refine Set.Finite.of_injOn (f := bits k) (mapsTo_univ _ _) ?_ (finite_univ)
    intro x hx y hy he
    by_contra hn
    have ha : edge n x y ∈ A := hx.1 ⟨hn, he, Or.inl ⟨rfl, rfl⟩⟩
    have hb : edge n x y ∈ B := hy.2 ⟨hn, he, Or.inr ⟨rfl, rfl⟩⟩
    exact disjoint_left.mp hd ha hb
  apply (countable_iUnion fun k ↦ (hw k).countable).mono
  intro x hx
  obtain ⟨k, hk⟩ := op.mp ha _ hx.1
  obtain ⟨l, hl⟩ := op.mp hb _ hx.2
  exact mem_iUnion.mpr ⟨max k l, (mono (le_max_left k l) _).trans hk,
    (mono (le_max_right k l) _).trans hl⟩

private theorem labels_large : ¬ (univ : Set Label).Countable := by
  have : Uncountable Label := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    simpa [Label, Cardinal.mk_arrow] using Cardinal.aleph0_lt_continuum
  exact not_countable_univ

/-- Every continuous real function takes equal values at the two ends. -/
theorem equal_poles (f : C(Space, ℝ)) : f (pole true) = f (pole false) := by
  let bad (n : ℤ) := {x | f (vertex n x) ≠ f (vertex (n + 1) x)}
  have hc (n) : (bad n).Countable := by
    let A (q : ℚ) := f ⁻¹' Iio (q : ℝ)
    let B (q : ℚ) := f ⁻¹' Ioi (q : ℝ)
    have ha q : IsOpen (A q) := isOpen_Iio.preimage f.continuous
    have hb q : IsOpen (B q) := isOpen_Ioi.preimage f.continuous
    have hd q : Disjoint (A q) (B q) :=
      disjoint_left.mpr fun _ h h' ↦ lt_asymm (show f _ < _ from h) h'
    refine (countable_iUnion fun q ↦ (countable_labels n (ha q) (hb q) (hd q)).union
      (countable_labels n (hb q) (ha q) (hd q).symm)).mono ?_
    intro x hx
    rcases lt_or_gt_of_ne (show f (vertex n x) ≠ _ from hx) with h | h
    · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
      exact mem_iUnion.mpr ⟨q, Or.inl ⟨hq, hq'⟩⟩
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    exact mem_iUnion.mpr ⟨q, Or.inr ⟨hq', hq⟩⟩
  obtain ⟨x, _, hx⟩ := not_subset.mp
    (show ¬ univ ⊆ ⋃ n, bad n from fun h ↦ labels_large ((countable_iUnion hc).mono h))
  have step (n : ℤ) : f (vertex n x) = f (vertex (n + 1) x) :=
    Classical.byContradiction fun h ↦ hx (mem_iUnion.mpr ⟨n, h⟩)
  have eq (n : ℤ) : f (vertex n x) = f (vertex 0 x) := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ n ih => exact (step _).symm.trans ih
    | pred n ih => exact (step _).trans (by simpa using ih)
  have ends (e : Bool) : f (pole e) = f (vertex 0 x) := by
    by_contra h
    obtain ⟨k, hk⟩ := op.mp ((isClosed_singleton (x := f (vertex 0 x))).isOpen_compl.preimage
      f.continuous) (pole e) h
    exact hk (show vertex (ht e (k + 1)) x ∈ U k (pole e) by cases e <;> simp [U, tail, ht])
      (eq _)
  exact (ends true).trans (ends false).symm

/-- The two ends cannot be separated by a continuous real function. -/
theorem not_functionallyHausdorff : ¬ FunctionallyHausdorffSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h (pole true) (pole false) (by simp)
  exact hf (equal_poles f)

private theorem level_closed (n : ℤ) : IsClosed (range (vertex n)) := by
  apply isOpen_compl_iff.mp
  apply op.mpr
  rintro (⟨m, x⟩ | _ | e) h
  · refine ⟨0, ?_⟩
    rintro _ h' ⟨y, rfl⟩
    exact h ⟨y, congrArg₂ vertex h'.1 h'.2⟩
  · exact ⟨0, singleton_subset_iff.mpr h⟩
  refine ⟨(ht e n).toNat, ?_⟩
  rintro _ h' ⟨x, rfl⟩
  change ((ht e n).toNat : ℤ) + 1 ≤ ht e n at h'
  omega

/-- Every neighbourhood of the positive end contains an open nonnormal tail. -/
theorem not_locallyMetrizable : ¬ LocallyMetrizableSpace Space := by
  intro h
  obtain ⟨S, hs, hmet⟩ := h.out (pole true)
  obtain ⟨k, hk⟩ := basis hs
  let T := U k (pole true)
  have ht : IsOpen T := basic_open _ _
  have : MetrizableSpace T := (IsEmbedding.inclusion hk).metrizableSpace
  let n : ℤ := k + 1
  have ha (x) : vertex n x ∈ T := show n ≤ n from le_rfl
  have hb (x) : vertex (n + 1) x ∈ T := show n ≤ n + 1 from le_add_of_nonneg_right zero_le_one
  have hd : Disjoint (range (vertex n)) (range (vertex (n + 1))) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, he⟩
    have := (vertex.inj he).1
    omega
  obtain ⟨A, B, hA, hB, hA', hB', hD⟩ := normal_separation
    ((level_closed n).preimage (continuous_subtypeVal (p := (· ∈ T))))
    ((level_closed (n + 1)).preimage continuous_subtypeVal) (hd.preimage _)
  apply labels_large
  refine (countable_labels n (ht.isOpenMap_subtypeVal _ hA) (ht.isOpenMap_subtypeVal _ hB)
    (disjoint_image_of_injective Subtype.val_injective hD)).mono ?_
  intro x _
  exact ⟨⟨⟨_, ha x⟩, hA' (mem_range_self x), rfl⟩, ⟨⟨_, hb x⟩, hB' (mem_range_self x), rfl⟩⟩

end TopologyByExample.LayeredMoore

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.MooreWords
section _Consolidated_003

/-!
# A Moore space without cozero complementation

Use the layered Moore space as the block for a space of words with an
isolated sequence converging to the empty word.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.MooreWords

open LayeredMoore LayeredMoore.Space

/-- Take successively smaller tails in the layered Moore space. -/
def block : BlockWords.Block LayeredMoore.Space where
  pole := pole
  tail e n := U (2 * n + 1) (pole e)
  op _ _ := by exact basic_open _ _
  mem _ _ := by exact self _ _
  shrink e n := by
    refine (closure_minimal ?_ (tail_closed e (2 * n + 2))).trans ?_ <;>
      rintro (_ | _ | _) h <;> simp [U, tail] at * <;> omega
  dis := by
    apply disjoint_left.mpr
    rintro (_ | _ | _) h h' <;> simp [U, tail, ht] at * <;> grind
  basis e V hv he := by
    obtain ⟨n, hn⟩ := LayeredMoore.op.mp hv _ he
    exact ⟨n, (LayeredMoore.mono (show n ≤ 2 * n + 1 by omega) _).trans hn⟩
  patch a ha V hv hx := by
    obtain ⟨n, hn⟩ := LayeredMoore.op.mp hv _ hx
    refine ⟨_, ⟨?_, basic_open n a⟩, self _ _, hn, ?_⟩
    · match a with
      | vertex i x => exact patch_closed n i x
      | edge _ _ _ => exact isClosed_singleton
      | pole e => exact (ha e rfl).elim
    intro e
    match a with
    | vertex _ _ => exact fun h ↦ h
    | edge _ _ _ => simp [U]
    | pole d => exact (ha d rfl).elim
  agree := equal_poles

/-- The neighbourhoods inherited from the development of the block. -/
def covers : block.Assignment where
  W n a := U n a.val
  op _ _ := by exact basic_open _ _
  mem _ _ := by exact self _ _
  mono a _ _ h := by exact LayeredMoore.mono h a.val
  basis a _ h := by exact LayeredMoore.op.mp h a.val
  unique a := by
    obtain ⟨n, hn⟩ := unique_centre a.val
    exact ⟨n, fun b h ↦ Subtype.ext (hn b.val h)⟩

/-- The finite words with their additional isolated sequence. -/
abbrev Words := block.Space

instance : Nonempty block.Letter :=
  ⟨⟨vertex 0 (fun _ ↦ false), fun _ ↦ by simp [block]⟩⟩

/-- The inherited covers give a Moore space. -/
theorem moore : Develop.Moore Words := block.moore covers

/-- The levels with unique centres give a σ-locally finite network. -/
theorem network : SigmaLocallyFiniteNetwork Words := block.sigma covers

/-- No cozero complement exists for the isolated sequence. -/
theorem not_cozero : ¬ CozeroComplementedSpace Words := block.not_cozero

end TopologyByExample.MooreWords

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.OpcRationals
section _Consolidated_004

/-!
# The one-point compactification of the rationals

The one-point compactification `OnePoint ℚ` of the rationals is compact and T₁ but not Hausdorff,
since `ℚ` is not weakly locally compact. Its distinctive feature is that every neighbourhood of the
point at infinity is dense, because every compact subset of `ℚ` has empty interior. From this:

* every continuous map from `OnePoint ℚ` to a Hausdorff space is constant, so the space is
  strongly connected (`TopologyByExample.OpcRationals.apply_eq_apply`,
  `TopologyByExample.OpcRationals.stronglyConnectedSpace`);
* the only regular open set containing the point at infinity is the whole space, so the space is
  not semiregular (`TopologyByExample.OpcRationals.not_semiregularSpace`);
* the point at infinity is a dispersion point: the space is connected, and removing that point
  leaves the totally disconnected space `ℚ` (`TopologyByExample.OpcRationals.dispersion_point`).

The space is not first countable (Mathlib's `Rat.not_firstCountableTopology_opc`), but it is
sequentially compact, as is the one-point compactification of every first countable space.

The general statements used here (dense neighbourhoods, connectedness and sequential compactness
of one-point compactifications) are in `TopologyByExample/Theorems/OnePointCompactification.lean`.

## Tags

one-point compactification, rational numbers, strongly connected, dispersion point, semiregular

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

/-! ### The one-point compactification of the rationals -/

namespace OpcRationals

/-- Every neighbourhood of the point at infinity of `OnePoint ℚ` is dense, since every compact
subset of `ℚ` has empty interior. -/
theorem dense_of_mem_nhds_infty {s : Set (OnePoint ℚ)} (hs : s ∈ 𝓝 (∞ : OnePoint ℚ)) :
    Dense s :=
  forall_mem_nhds_infty_dense_iff.2 (fun _ _ hK ↦ Rat.interior_compact_eq_empty hK) s hs

/-- Every continuous map from `OnePoint ℚ` to a Hausdorff space is constant. -/
theorem apply_eq_apply {Y : Type*} [TopologicalSpace Y] [T2Space Y] {f : OnePoint ℚ → Y}
    (hf : Continuous f) (x y : OnePoint ℚ) : f x = f y :=
  (apply_eq_of_forall_mem_nhds_dense (fun _ ↦ dense_of_mem_nhds_infty) hf x).trans
    (apply_eq_of_forall_mem_nhds_dense (fun _ ↦ dense_of_mem_nhds_infty) hf y).symm

/-- `OnePoint ℚ` is strongly connected: every continuous real function on it is constant. -/
instance stronglyConnectedSpace : StronglyConnectedSpace (OnePoint ℚ) :=
  ⟨fun f x y ↦ apply_eq_apply f.continuous x y⟩

/-- `OnePoint ℚ` is not semiregular: the only regular open set containing the point at infinity is
the whole space, which does not lie in the neighbourhood that omits `0`. -/
theorem not_semiregularSpace : ¬SemiregularSpace (OnePoint ℚ) :=
  not_semiregularSpace_of_forall_mem_nhds_dense (x := ∞) (fun _ ↦ dense_of_mem_nhds_infty)
    (isOpen_compl_singleton.mem_nhds (infty_ne_coe (0 : ℚ)))
    (compl_ne_univ.2 (singleton_nonempty _))

/-- `OnePoint ℚ` is not first countable (Mathlib's `Rat.not_firstCountableTopology_opc`). -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (OnePoint ℚ) :=
  Rat.not_firstCountableTopology_opc

/-- `OnePoint ℚ` is sequentially compact, as the one-point compactification of a first countable
space. -/
instance seqCompactSpace : SeqCompactSpace (OnePoint ℚ) :=
  seqCompactSpace_onePoint_of_firstCountableTopology

/-- `OnePoint ℚ` has at least two points. -/
instance nontrivial : Nontrivial (OnePoint ℚ) :=
  inferInstanceAs (Nontrivial (Option ℚ))

/-- `OnePoint ℚ` is countable. -/
instance countable : Countable (OnePoint ℚ) :=
  inferInstanceAs (Countable (Option ℚ))

/-- `OnePoint ℚ` has no isolated point: a rational is not isolated in `ℚ`, and the point at
infinity is not isolated since its neighbourhoods are dense. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint (OnePoint ℚ) := by
  rintro ⟨x, hx⟩
  cases x with
  | infty =>
    obtain ⟨z, ⟨q, rfl⟩, hz⟩ := (dense_of_mem_nhds_infty (hx.mem_nhds rfl)).inter_open_nonempty
      (range ((↑) : ℚ → OnePoint ℚ)) isOpen_range_coe ⟨_, 0, rfl⟩
    exact coe_ne_infty q hz
  | coe q =>
    refine Rationals.not_hasIsolatedPoint ⟨q, isOpen_image_coe.1 ?_⟩
    rwa [image_singleton]

/-- The point at infinity is a dispersion point of `OnePoint ℚ`: the space is connected, and every
connected subset that does not contain the point at infinity has at most one point. -/
theorem dispersion_point : PreconnectedSpace (OnePoint ℚ) ∧
    ∀ s : Set (OnePoint ℚ), ∞ ∉ s → IsPreconnected s → s.Subsingleton := by
  refine ⟨preconnectedSpace_onePoint_iff.2 fun K hK hKc ↦ ?_, fun s hs hpre ↦ ?_⟩
  · rw [← hK.isOpen.interior_eq]
    exact Rat.interior_compact_eq_empty hKc
  · have hrange : s ⊆ range ((↑) : ℚ → OnePoint ℚ) := fun z hz ↦ by
      cases z with
      | infty => exact absurd hz hs
      | coe q => exact ⟨q, rfl⟩
    rw [← image_preimage_eq_of_subset hrange] at hpre ⊢
    exact ((isOpenEmbedding_coe.isInducing.isPreconnected_image.1 hpre).subsingleton).image _

end OpcRationals

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.OpcRationalsSquare
section _Consolidated_005

/-!
# The square of the one-point compactification of the rationals

The square `OnePoint ℚ × OnePoint ℚ` of the one-point compactification of `ℚ` is not semiregular:
every neighbourhood of `(∞, ∞)` contains a product of two neighbourhoods of `∞`, each of them
dense, so it is dense; and the complement of the closed point `(0, 0)` is a neighbourhood of
`(∞, ∞)` other than the whole space.

## Main statements

* `TopologyByExample.OpcRationalsSquare.dense_of_mem_nhds_infty`: every neighbourhood of
  `(∞, ∞)` is dense.
* `TopologyByExample.OpcRationalsSquare.not_semiregularSpace`.

## Tags

one-point compactification, rationals, product, semiregular

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

namespace OpcRationalsSquare

open _root_.OnePoint

/-- Every neighbourhood of `(∞, ∞)` in the square of `OnePoint ℚ` is dense: it contains a product
of two neighbourhoods of `∞`, each of them dense. -/
theorem dense_of_mem_nhds_infty {s : Set (OnePoint ℚ × OnePoint ℚ)} (hs : s ∈ 𝓝 (∞, ∞)) :
    Dense s := by
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hs
  exact ((OpcRationals.dense_of_mem_nhds_infty hu).prod
    (OpcRationals.dense_of_mem_nhds_infty hv)).mono huv

/-- The square of `OnePoint ℚ` is not semiregular: every neighbourhood of `(∞, ∞)` is dense, and
the complement of the closed point `(0, 0)` is a neighbourhood of `(∞, ∞)` other than the whole
space. -/
theorem not_semiregularSpace : ¬SemiregularSpace (OnePoint ℚ × OnePoint ℚ) :=
  not_semiregularSpace_of_forall_mem_nhds_dense (x := (∞, ∞)) (fun _ ↦ dense_of_mem_nhds_infty)
    (isOpen_compl_singleton.mem_nhds (show ((∞ : OnePoint ℚ), (∞ : OnePoint ℚ)) ≠
      (((0 : ℚ) : OnePoint ℚ), ((0 : ℚ) : OnePoint ℚ)) by simp [Prod.ext_iff]))
    (compl_ne_univ.2 (singleton_nonempty _))

end OpcRationalsSquare

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.PolLocalMetric
section _Consolidated_006

/-!
# Metrizable initial segments of Pol's space

On the sequences bounded by a fixed countable ordinal, countably many clopen sets
suffice to generate the refinement of the product topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Pol

noncomputable section

/-- The coordinate ordinals carry the discrete topology in the product. -/
local instance levelTopologyForCode : TopologicalSpace Level := ⊥
local instance discreteLevelForCode : DiscreteTopology Level := ⟨rfl⟩

private theorem continuous_coord : Continuous Space.coord :=
  continuous_inf_dom_left (t₂ := generateFrom (Set.range initial))
    (continuous_induced_dom (f := Space.coord) (t := inferInstance))

/-- Bounding all the coordinates by one ordinal gives a clopen set. -/
theorem isClopen_initial (a : Level) : IsClopen (initial a) := by
  refine ⟨?_, isOpen_initial a⟩
  have he : initial a = ⋂ n : ℕ, {x : Space | x.coord n < a} := by
    ext x
    simp [initial]
  rw [he]
  exact isClosed_iInter fun n ↦ (isClosed_discrete (Iio a)).preimage
    ((continuous_apply n).comp continuous_coord)

/-- Every sequence of countable ordinals has a strict countable upper bound. -/
theorem exists_mem_initial (x : Space) : ∃ a : Level, x ∈ initial a := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range x.coord)
  obtain ⟨a, ha⟩ := exists_gt b
  exact ⟨a, fun n ↦ (hb (mem_range_self n)).trans_lt ha⟩

private def code (a : Level) (x : initial a) : (ℕ → Level) × (Iio a → Bool) :=
  (x.val.coord, fun b ↦ (initial b.val).boolIndicator x.val)

private theorem continuous_code (a : Level) : Continuous (code a) := by
  refine (continuous_coord.comp continuous_subtypeVal).prodMk (continuous_pi fun b ↦ ?_)
  exact ((continuous_boolIndicator_iff_isClopen _).mpr
    (isClopen_initial b.val)).comp continuous_subtypeVal

private theorem continuous_of_code {Z : Type*} [TopologicalSpace Z] {a : Level}
    {f : Z → initial a} (h : Continuous (code a ∘ f)) :
    Continuous (Subtype.val ∘ f : Z → Space) := by
  refine continuous_inf_rng.mpr ⟨continuous_induced_rng.mpr ?_, continuous_generateFrom_iff.mpr ?_⟩
  · exact h.fst
  rintro _ ⟨b, rfl⟩
  by_cases hb : b < a
  · rw [← preimage_boolIndicator_true (initial b), ← preimage_comp]
    exact (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply (⟨b, hb⟩ : Iio a)).comp h.snd)
  · have he : (Subtype.val ∘ f) ⁻¹' initial b = univ :=
      eq_univ_of_forall fun z n ↦ ((f z).property n).trans_le (le_of_not_gt hb)
    rw [he]
    exact isOpen_univ

private theorem isEmbedding_code (a : Level) : IsEmbedding (code a) := by
  refine ⟨⟨le_antisymm (continuous_iff_le_induced.mp (continuous_code a)) ?_⟩, ?_⟩
  · let : TopologicalSpace (initial a) := induced (code a) inferInstance
    have hc : Continuous (code a ∘ id) := continuous_induced_dom
    exact continuous_iff_le_induced.mp (continuous_of_code hc)
  · intro x y h
    apply Subtype.ext
    have hh := congrArg Prod.fst h
    exact congrArg Space.mk (show x.val.coord = y.val.coord from hh)

/-- Each initial segment embeds in a product of countably many discrete spaces. -/
theorem metrizable_initial (a : Level) : MetrizableSpace (initial a) := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact (isEmbedding_code a).metrizableSpace

/-- The initial segments are metrizable open neighbourhoods covering Pol's space. -/
theorem locallyMetrizable : LocallyMetrizableSpace Space := by
  constructor
  intro x
  obtain ⟨a, ha⟩ := exists_mem_initial x
  exact ⟨initial a, (isOpen_initial a).mem_nhds ha, metrizable_initial a⟩

end
end TopologyByExample.Pol

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.RealsCocountablePoint
section _Consolidated_007

/-!
# The real line with a cocountable point

The space `ℝ ∪ {∞}` in which `ℝ` is an open subspace with its usual topology and the open sets
containing the extra point `∞` are the sets `U ∪ {∞}` with `U` open in `ℝ` and cocountable. Every
neighbourhood of `∞` is dense, so the space is strongly connected (every continuous real function
is constant) but not Hausdorff. No sequence of reals converges to `∞`, so `ℝ` is an open
sequentially closed set that is not closed: the space is not sequential, and no path leaves `ℝ`, so
it is not path connected.

## Main definitions

* `TopologyByExample.RealsCocountablePoint`: the space, a type synonym for `Option ℝ`.
* `TopologyByExample.RealsCocountablePoint.ofReal`, `TopologyByExample.RealsCocountablePoint.infty`:
  the real points and the extra point.

## Main statements

* `TopologyByExample.RealsCocountablePoint.isOpenEmbedding_ofReal`: `ℝ` is an open subspace with
  its usual topology.
* `TopologyByExample.RealsCocountablePoint.dense_of_mem_nhds_infty`: every neighbourhood of `∞` is
  dense.
* `TopologyByExample.RealsCocountablePoint.not_tendsto_ofReal_infty`: no sequence of reals
  converges to `∞`.
* The values of the grid: `t1Space`, `not_t2Space`, `stronglyConnectedSpace`, `separableSpace`,
  `sigmaCompactSpace`, `locallyConnectedSpace`, `baireSpace`, `not_pathPreconnectedSpace`,
  `not_preirreducibleSpace`, `not_totallyPathDisconnectedSpace`, `not_semiregularSpace`,
  `not_weaklyLocallyCompactSpace`, `not_sequentialSpace`, `not_countablyParacompactSpace`.

## Tags

cocountable, strongly connected, not path connected, not sequential, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

/-- The real line with a cocountable point: `ℝ ∪ {∞}`, where `ℝ` is open with its usual topology
and the open sets containing `∞` are the sets `U ∪ {∞}` with `U` open in `ℝ` and cocountable. -/
def RealsCocountablePoint : Type := Option ℝ

namespace RealsCocountablePoint

/-- The real point `x` of the space. -/
def ofReal : ℝ → RealsCocountablePoint := Option.some

/-- The extra point `∞` of the space. -/
def infty : RealsCocountablePoint := Option.none

/-- The space is nonempty. -/
instance : Nonempty RealsCocountablePoint := ⟨infty⟩

theorem ofReal_injective : Function.Injective ofReal := Option.some_injective ℝ

theorem ofReal_ne_infty (x : ℝ) : ofReal x ≠ infty := Option.some_ne_none x

/-- Every point is `∞` or real. -/
theorem eq_infty_or_exists (p : RealsCocountablePoint) : p = infty ∨ ∃ x, p = ofReal x := by
  cases p with
  | none => exact .inl rfl
  | some x => exact .inr ⟨x, rfl⟩

theorem infty_notMem_range : infty ∉ range ofReal := fun ⟨x, hx⟩ ↦ ofReal_ne_infty x hx

/-- The topology: a set is open if its real points form an open set of `ℝ` and, if it contains
`∞`, a cocountable one. -/
instance : TopologicalSpace RealsCocountablePoint where
  IsOpen s := IsOpen (ofReal ⁻¹' s) ∧ (infty ∈ s → (ofReal ⁻¹' s)ᶜ.Countable)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter s t hs ht := ⟨hs.1.inter ht.1, fun h ↦ by
    rw [preimage_inter, compl_inter]
    exact (hs.2 h.1).union (ht.2 h.2)⟩
  isOpen_sUnion S hS := ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ (hS s hs).1,
    fun ⟨s, hs, h⟩ ↦ ((hS s hs).2 h).mono
      (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hs)))⟩

theorem isOpen_iff {s : Set RealsCocountablePoint} :
    IsOpen s ↔ IsOpen (ofReal ⁻¹' s) ∧ (infty ∈ s → (ofReal ⁻¹' s)ᶜ.Countable) := Iff.rfl

theorem continuous_ofReal : Continuous ofReal := ⟨fun _ hs ↦ hs.1⟩

/-- The image of a set of reals contains no `∞`, and its real points are the set itself. -/
theorem preimage_image_ofReal (s : Set ℝ) : ofReal ⁻¹' (ofReal '' s) = s :=
  ofReal_injective.preimage_image s

theorem infty_notMem_image (s : Set ℝ) : infty ∉ ofReal '' s :=
  fun ⟨x, _, hx⟩ ↦ ofReal_ne_infty x hx

/-- `ℝ` is an open subspace of the space, with its usual topology. -/
theorem isOpenEmbedding_ofReal : IsOpenEmbedding ofReal :=
  .of_continuous_injective_isOpenMap continuous_ofReal ofReal_injective fun U hU ↦
    ⟨by rwa [preimage_image_ofReal], fun h ↦ absurd h (infty_notMem_image U)⟩

theorem isOpen_range_ofReal : IsOpen (range ofReal) := isOpenEmbedding_ofReal.isOpen_range

/-- The image of a closed countable set of reals is closed. -/
theorem isClosed_image_of_countable {C : Set ℝ} (hC : IsClosed C) (hCc : C.Countable) :
    IsClosed (ofReal '' C) := by
  refine ⟨⟨?_, fun _ ↦ ?_⟩⟩ <;> rw [preimage_compl, preimage_image_ofReal]
  · exact hC.isOpen_compl
  · rwa [compl_compl]

/-- **Every neighbourhood of `∞` meets every nonempty open set.** -/
theorem nonempty_inter_of_mem_nhds_infty {s t : Set RealsCocountablePoint} (hs : s ∈ 𝓝 infty)
    (ht : IsOpen t) (htne : t.Nonempty) : (t ∩ s).Nonempty := by
  obtain ⟨u, hus, huo, hu⟩ := mem_nhds_iff.1 hs
  obtain ⟨p, hp⟩ := htne
  rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
  · exact ⟨infty, hp, hus hu⟩
  · obtain ⟨y, hyt, hyu⟩ := ((huo.2 hu).dense_compl ℝ).inter_open_nonempty _ ht.1 ⟨x, hp⟩
    rw [compl_compl] at hyu
    exact ⟨ofReal y, hyt, hus hyu⟩

/-- **Every neighbourhood of `∞` is dense.** -/
theorem dense_of_mem_nhds_infty {s : Set RealsCocountablePoint} (hs : s ∈ 𝓝 infty) : Dense s :=
  dense_iff_inter_open.2 fun _ ht htne ↦ nonempty_inter_of_mem_nhds_infty hs ht htne

/-- `ℝ` is dense in the space. -/
theorem dense_range_ofReal : DenseRange ofReal := by
  refine dense_iff_inter_open.2 fun t ht ⟨p, hp⟩ ↦ ?_
  rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
  · obtain ⟨q, hq, hqt⟩ := nonempty_inter_of_mem_nhds_infty (ht.mem_nhds hp) isOpen_range_ofReal
      ⟨ofReal 0, mem_range_self 0⟩
    exact ⟨q, hqt, hq⟩
  · exact ⟨ofReal x, hp, mem_range_self x⟩

/-- An open set containing `∞` is connected. -/
theorem isPreconnected_of_isOpen_of_infty_mem {s : Set RealsCocountablePoint} (hs : IsOpen s)
    (h : infty ∈ s) : IsPreconnected s := by
  intro u v hu hv hsuv hsu hsv
  rcases hsuv h with hiu | hiv
  · obtain ⟨p, ⟨hps, hpv⟩, hpsu⟩ := nonempty_inter_of_mem_nhds_infty
      ((hs.inter hu).mem_nhds ⟨h, hiu⟩) (hs.inter hv) hsv
    exact ⟨p, hps, hpsu.2, hpv⟩
  · obtain ⟨p, ⟨hps, hpu⟩, hpsv⟩ := nonempty_inter_of_mem_nhds_infty
      ((hs.inter hv).mem_nhds ⟨h, hiv⟩) (hs.inter hu) hsu
    exact ⟨p, hps, hpu, hpsv.2⟩

/-- **No sequence of reals converges to `∞`.** After passing to a subsequence along which
`arctan xₙ` converges, the terms of the subsequence lie in a closed countable set of reals `C`,
and the complement of `C` is a neighbourhood of `∞`. -/
theorem not_tendsto_ofReal_infty (x : ℕ → ℝ) : ¬Tendsto (ofReal ∘ x) atTop (𝓝 infty) := by
  intro hx
  obtain ⟨L, -, φ, hφ, hL⟩ :=
    (isCompact_Icc (a := -(Real.pi / 2)) (b := Real.pi / 2)).tendsto_subseq
      (x := Real.arctan ∘ x) fun n ↦ Ioo_subset_Icc_self (Real.arctan_mem_Ioo (x n))
  set C : Set ℝ := Real.arctan ⁻¹' insert L (range (Real.arctan ∘ x ∘ φ))
  have hCc : IsClosed C := hL.isCompact_insert_range.isClosed.preimage Real.continuous_arctan
  have hCn : C.Countable := ((countable_range _).insert L).preimage Real.arctan_injective
  have hmem : (ofReal '' C)ᶜ ∈ 𝓝 infty :=
    (isClosed_image_of_countable hCc hCn).isOpen_compl.mem_nhds (infty_notMem_image C)
  obtain ⟨k, hk⟩ := ((hx.comp hφ.tendsto_atTop).eventually hmem).exists
  exact hk ⟨x (φ k), .inr ⟨k, rfl⟩, rfl⟩

/-- `ℝ` is sequentially closed in the space. -/
theorem isSeqClosed_range_ofReal : IsSeqClosed (range ofReal) := by
  intro u p hu hup
  choose x hx using hu
  rcases eq_infty_or_exists p with rfl | ⟨y, rfl⟩
  · refine absurd ?_ (not_tendsto_ofReal_infty x)
    simpa [Function.comp_def, hx] using hup
  · exact mem_range_self y

/-! ### Values -/

/-- The space is T₁. -/
instance t1Space : T1Space RealsCocountablePoint where
  t1 p := by
    rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
    · rw [← isOpen_compl_iff]
      convert isOpen_range_ofReal
      ext q
      rcases eq_infty_or_exists q with rfl | ⟨y, rfl⟩
      · simp [ofReal_ne_infty]
      · simp [ofReal_ne_infty]
    · rw [← image_singleton]
      exact isClosed_image_of_countable isClosed_singleton (countable_singleton x)

/-- The space is not Hausdorff: every neighbourhood of `∞` is dense, so a continuous map from the
space to a Hausdorff space is constant, and the identity is not. -/
theorem not_t2Space : ¬T2Space RealsCocountablePoint := fun _ ↦
  ofReal_ne_infty 0 (apply_eq_of_forall_mem_nhds_dense (fun _ ↦ dense_of_mem_nhds_infty)
    continuous_id (ofReal 0))

/-- The space is strongly connected: every continuous real function is constant, since every
neighbourhood of `∞` is dense. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace RealsCocountablePoint :=
  ⟨fun f p q ↦ (apply_eq_of_forall_mem_nhds_dense (fun _ ↦ dense_of_mem_nhds_infty)
    f.continuous p).trans (apply_eq_of_forall_mem_nhds_dense
      (fun _ ↦ dense_of_mem_nhds_infty) f.continuous q).symm⟩

/-- The space is separable: `ℝ` is dense in it. -/
theorem separableSpace : SeparableSpace RealsCocountablePoint :=
  dense_range_ofReal.separableSpace continuous_ofReal

/-- The space is σ-compact: it is the union of `{∞}` and the images of the intervals
`[-n, n]`. -/
theorem sigmaCompactSpace : SigmaCompactSpace RealsCocountablePoint := by
  refine .of_countable (insert {infty} (range fun n : ℕ ↦ ofReal '' Icc (-(n : ℝ)) n))
    ((countable_range _).insert _) ?_ ?_
  · simp only [forall_mem_insert, isCompact_singleton, forall_mem_range, true_and]
    exact fun n ↦ isCompact_Icc.image continuous_ofReal
  · refine eq_univ_of_forall fun p ↦ ?_
    rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
    · exact mem_sUnion_of_mem rfl (mem_insert _ _)
    · obtain ⟨n, hn⟩ := exists_nat_ge |x|
      exact mem_sUnion.2 ⟨_, mem_insert_of_mem _ ⟨n, rfl⟩, x, abs_le.1 hn, rfl⟩

/-- The space is locally connected: the real points have the usual interval neighbourhoods, and
every open set containing `∞` is connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace RealsCocountablePoint := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun p U hU ↦ ?_
  rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
  · exact ⟨interior U, interior_subset, isOpen_interior, mem_interior_iff_mem_nhds.2 hU,
      ⟨_, mem_interior_iff_mem_nhds.2 hU⟩,
      isPreconnected_of_isOpen_of_infty_mem isOpen_interior (mem_interior_iff_mem_nhds.2 hU)⟩
  · obtain ⟨ε, hε, hεU⟩ := Metric.mem_nhds_iff.1 (continuous_ofReal.continuousAt hU)
    rw [Real.ball_eq_Ioo] at hεU
    refine ⟨ofReal '' Ioo (x - ε) (x + ε), image_subset_iff.2 hεU,
      isOpenEmbedding_ofReal.isOpenMap _ isOpen_Ioo, ⟨x, ⟨by linarith, by linarith⟩, rfl⟩, ?_⟩
    exact (isConnected_Ioo (by linarith)).image _ continuous_ofReal.continuousOn

/-- The real line, as the open subspace of the space, is a Baire space. -/
theorem baireSpace_range_ofReal : BaireSpace (range ofReal) := by
  let e := isOpenEmbedding_ofReal.toIsEmbedding.toHomeomorph
  refine baireSpace_of_continuous_of_surjective e.symm.continuous e.symm.surjective
    fun U hU hUne ↦ ⟨e.symm '' U, e.symm.isOpenMap U hU, hUne.image _, ?_⟩
  rw [e.symm.preimage_image]

/-- The space is a Baire space: it has the dense open Baire subspace `ℝ`. -/
theorem baireSpace : BaireSpace RealsCocountablePoint :=
  haveI := baireSpace_range_ofReal
  baireSpace_of_isOpen_of_dense isOpen_range_ofReal dense_range_ofReal

/-- The space is not path connected: no path joins a real point to `∞`, since `ℝ` is open and
sequentially closed. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace RealsCocountablePoint := fun h ↦
  infty_notMem_range <| TopologyByExample.Joined.mem_of_isOpen_of_isSeqClosed
    isOpen_range_ofReal isSeqClosed_range_ofReal (h.joined (ofReal 0) infty) (mem_range_self 0)

/-- The space is not hyperconnected: `(-∞, 0)` and `(0, ∞)` are disjoint nonempty open sets. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace RealsCocountablePoint := fun h ↦ by
  obtain ⟨p, -, hp₁, hp₂⟩ := h.isPreirreducible_univ (ofReal '' Iio 0) (ofReal '' Ioi 0)
    (isOpenEmbedding_ofReal.isOpenMap _ isOpen_Iio) (isOpenEmbedding_ofReal.isOpenMap _ isOpen_Ioi)
    ⟨ofReal (-1), trivial, -1, show (-1 : ℝ) < 0 by norm_num, rfl⟩
    ⟨ofReal 1, trivial, 1, show (0 : ℝ) < 1 by norm_num, rfl⟩
  obtain ⟨x, hx₁, rfl⟩ := hp₁
  obtain ⟨y, hy₂, hxy⟩ := hp₂
  rw [ofReal_injective hxy] at hy₂
  exact lt_asymm (show x < 0 from hx₁) hy₂

/-- The space is not totally path disconnected: the real points `0` and `1` are joined by a
path in `ℝ`. -/
theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace RealsCocountablePoint := fun ⟨h⟩ ↦ by
  have := h _ _ ((PathConnectedSpace.joined (0 : ℝ) 1).map continuous_ofReal)
  exact zero_ne_one (ofReal_injective this)

/-- The space is not semiregular: every neighbourhood of `∞` is dense, and `{0}ᶜ` is a
neighbourhood of `∞` other than the whole space. -/
theorem not_semiregularSpace : ¬SemiregularSpace RealsCocountablePoint :=
  not_semiregularSpace_of_forall_mem_nhds_dense (fun _ ↦ dense_of_mem_nhds_infty)
    (isOpen_compl_singleton.mem_nhds (ofReal_ne_infty 0).symm)
    (fun h ↦ (h ▸ mem_univ (ofReal 0) : ofReal 0 ∈ ({ofReal 0}ᶜ : Set _)) rfl)

/-- The space is not weakly locally compact: `∞` has no compact neighbourhood. A neighbourhood
of `∞` contains the reals `n + t`, `n ∈ ℕ`, for some `t ∈ (0, 1)`, and these form a closed set
of the space that is not compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace RealsCocountablePoint :=
  fun _ ↦ by
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds infty
  obtain ⟨s, hsK, hso, hs⟩ := mem_nhds_iff.1 hKn
  have hA : (ofReal ⁻¹' s)ᶜ.Countable := hso.2 hs
  obtain ⟨t, ht, htS⟩ := ((hA.image Int.fract).dense_compl ℝ).inter_open_nonempty (Ioo 0 1)
    isOpen_Ioo (nonempty_Ioo.2 one_pos)
  have hmem (n : ℕ) : (n : ℝ) + t ∈ ofReal ⁻¹' s := by
    by_contra hn
    refine htS ⟨_, hn, ?_⟩
    rw [add_comm, Int.fract_add_natCast, Int.fract_eq_self]
    exact ⟨ht.1.le, ht.2⟩
  set D : Set ℝ := range fun n : ℕ ↦ (n : ℝ) + t
  have hDc : IsClosed D := by
    have : D = (Homeomorph.addRight t) '' range ((↑) : ℕ → ℝ) := by
      ext; simp [D, eq_add_neg_iff_add_eq]
    rw [this]
    exact (Homeomorph.addRight t).isClosedMap _ Nat.isClosedEmbedding_coe_real.isClosed_range
  have hcpt : IsCompact (ofReal '' D) :=
    hK.of_isClosed_subset (isClosed_image_of_countable hDc (countable_range _))
      (image_subset_iff.2 fun _ ⟨n, hn⟩ ↦ hsK (hn ▸ hmem n))
  obtain ⟨b, hb⟩ := (isOpenEmbedding_ofReal.isInducing.isCompact_iff.2 hcpt).isBounded.bddAbove
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have := hb ⟨n, rfl⟩
  linarith [ht.1]

/-- The space is not sequential: `ℝ` is sequentially closed but not closed. -/
theorem not_sequentialSpace : ¬SequentialSpace RealsCocountablePoint := fun _ ↦ by
  have h := isSeqClosed_range_ofReal.isClosed.closure_eq
  rw [dense_range_ofReal.closure_range] at h
  exact infty_notMem_range (h ▸ mem_univ infty)

/-- The space is not countably paracompact. The sets `Fₙ` of natural numbers `≥ n` are closed,
decrease and have empty intersection, but `∞` lies in the closure of every nonempty open set, so
of every open set containing `Fₙ`. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace RealsCocountablePoint :=
  fun _ ↦ by
  set F : ℕ → Set RealsCocountablePoint :=
    fun n ↦ ofReal '' range fun k : ℕ ↦ ((k + n : ℕ) : ℝ)
  have hFc (n : ℕ) : IsClosed (F n) := by
    refine isClosed_image_of_countable ?_ (countable_range _)
    rw [show (range fun k : ℕ ↦ ((k + n : ℕ) : ℝ)) =
      (↑) '' range fun k : ℕ ↦ k + n from range_comp _ _]
    exact Nat.isClosedEmbedding_coe_real.isClosedMap _ (isClosed_discrete _)
  have hFa : Antitone F := fun m n hmn ↦ image_mono fun _ ⟨k, hk⟩ ↦
    ⟨k + (n - m), by dsimp only at hk ⊢; rw [← hk, show k + (n - m) + m = k + n by omega]⟩
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun p hp ↦ ?_
    obtain ⟨_, ⟨k, rfl⟩, rfl⟩ := mem_iInter.1 hp 0
    obtain ⟨_, ⟨j, rfl⟩, hjk⟩ := mem_iInter.1 hp (k + 1)
    have := ofReal_injective hjk
    dsimp only at this
    norm_cast at this
    omega
  obtain ⟨G, hGo, hFG, -, hG⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hFc hFa hF
  have : infty ∈ ⋂ n, closure (G n) := mem_iInter.2 fun n ↦ mem_closure_iff_nhds.2 fun t ht ↦ by
    obtain ⟨q, hqG, hqt⟩ := nonempty_inter_of_mem_nhds_infty ht (hGo n)
      ⟨_, hFG n ⟨_, ⟨0, rfl⟩, rfl⟩⟩
    exact ⟨q, hqt, hqG⟩
  rw [hG] at this
  exact this

end RealsCocountablePoint

end TopologyByExample

end

end _Consolidated_007
