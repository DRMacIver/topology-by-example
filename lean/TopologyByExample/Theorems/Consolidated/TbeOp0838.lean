/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

import Mathlib.Analysis.Real.Cardinality
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Finset.Union
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.UnitInterval
import TopologyByExample.Theorems.Morita.Bundle01

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0838`

Consolidated from 9 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0838/Ordinals.lean
section _Consolidated_001

/-!
# Successors of uncountable regular cardinals

We use three successive cardinals above the continuum. This file adapts the
ordinal and cofinality arguments of `Theorems.DowkerAlephTwo.Ordinals`
to the two upper levels of this construction.

The source was written by Claude (Anthropic's AI model) under the direction of Lucas Wiman.
This file was adapted by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section
open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

/-- The initial ordinal of a cardinal as a well-ordered type. -/
abbrev Ix (κ : Cardinal.{0}) := κ.ord.ToType

/-- The first cardinal above the continuum. -/
abbrev K : Cardinal.{0} := succ 𝔠

/-- The second cardinal above the continuum. -/
abbrev M : Cardinal.{0} := succ K

/-- The third cardinal above the continuum. -/
abbrev L : Cardinal.{0} := succ M

/-- The indices for the rows and columns of the cube. -/
abbrev Index := Ix L

variable {κ : Cardinal.{0}}

theorem mk_ix (κ : Cardinal.{0}) : #(Ix κ) = κ := by simp [Ix]

theorem cof_ix (h : κ.IsRegular) : cof (Ix κ) = κ :=
  (Ordinal.cof_toType _).trans h.cof_ord

theorem large_K : ℵ₀ < K := aleph0_lt_continuum.trans (lt_succ _)
theorem large_M : ℵ₀ < M := large_K.trans (lt_succ _)
theorem large_L : ℵ₀ < L := large_M.trans (lt_succ _)

theorem regular_K : K.IsRegular := isRegular_succ aleph0_lt_continuum.le
theorem regular_M : M.IsRegular := isRegular_succ large_K.le
theorem regular_L : L.IsRegular := isRegular_succ large_M.le

/-- An uncountable regular cardinal. -/
class Large (κ : Cardinal.{0}) : Prop where
  regular : κ.IsRegular
  uncountable : ℵ₀ < κ

instance : Large K := ⟨regular_K, large_K⟩
instance (κ : Cardinal.{0}) [Large κ] : Large (succ κ) :=
  ⟨isRegular_succ (Large.uncountable (κ := κ)).le, (Large.uncountable (κ := κ)).trans (lt_succ _)⟩

variable [Large κ]

/-- The ordinal of a large cardinal is nonempty. -/
instance nonemptyIx : Nonempty (Ix κ) :=
  Cardinal.nonempty_ord_toType (Large.regular (κ := κ)).ne_zero

/-- Regularity of the index order follows from regularity of its cardinal. -/
instance regularIx : IsRegularCardinalOrder (Ix κ) where
  type_lt_le_ord_cof := by rw [cof_ix Large.regular, Ordinal.type_toType]

theorem high_cof : ℵ₀ < cof (Ix κ) := by
  rw [cof_ix Large.regular]
  exact Large.uncountable

/-- The index order of a large cardinal has no last element. -/
instance noMaxIx : NoMaxOrder (Ix κ) where
  exists_gt x := by
    by_contra! h
    have he : cof (Ix κ) = 1 := cof_eq_one_iff.mpr ⟨x, h⟩
    exact (high_cof (κ := κ)).not_ge (he.trans_le one_le_aleph0)

omit [Large κ] in
theorem mk_Iio_ix_lt (x : Ix κ) : #(Iio x) < κ := by
  exact (Cardinal.mk_Iio_lt x (by rw [mk_ix, Ordinal.type_toType])).trans_eq (mk_ix κ)

omit [Large κ] in
theorem mk_Iio_succ_le (x : Ix (succ κ)) : #(Iio x) ≤ κ :=
  lt_succ_iff.mp (mk_Iio_ix_lt x)

/-- Small sets have a strict upper bound. -/
theorem gt_small {S : Set (Ix κ)} (hc : #S < κ) : ∃ b, ∀ x ∈ S, x < b := by
  by_contra! h
  have he : IsCofinal S := h
  exact hc.not_ge ((cof_ix (κ := κ) Large.regular).symm.trans_le (cof_le he))

theorem gt_countable {S : Set (Ix κ)} (hc : S.Countable) : ∃ b, ∀ x ∈ S, x < b :=
  gt_small ((le_aleph0_iff_set_countable.mpr hc).trans_lt Large.uncountable)

/-- Points of maximum possible cofinality below a successor cardinal. -/
def E (κ : Cardinal.{0}) : Set (Ix (succ κ)) := {x | cof (Iio x) = κ}

omit [Large κ] in
/-- A strict bound in an initial segment of prescribed cofinality. -/
theorem bound_E {δ : Ix (succ κ)} (hd : δ ∈ E κ) {S : Set (Ix (succ κ))}
    (hc : #S < κ) (hle : ∀ x ∈ S, x < δ) :
    ∃ b < δ, ∀ x ∈ S, x < b := by
  by_contra! h
  let T : Set (Iio δ) := Subtype.val ⁻¹' S
  have ht : IsCofinal T := by
    intro x
    obtain ⟨y, hy, hxy⟩ := h x.val x.property
    exact ⟨⟨y, hle _ hy⟩, hy, hxy⟩
  have hl : #T ≤ #S := mk_preimage_of_injective _ _ Subtype.val_injective
  exact hc.not_ge ((show cof (Iio δ) = κ from hd).symm.trans_le ((cof_le ht).trans hl))

theorem countable_bound_E {δ : Ix (succ κ)} (hd : δ ∈ E κ) {S : Set (Ix (succ κ))}
    (hc : S.Countable) (hle : ∀ x ∈ S, x < δ) : ∃ b < δ, ∀ x ∈ S, x < b :=
  bound_E hd ((le_aleph0_iff_set_countable.mpr hc).trans_lt Large.uncountable) hle

open Ordinal in
/-- Points of cofinality κ meet every club below κ⁺. -/
theorem stationary_E : IsStationary (E κ) := by
  classical
  intro C hC
  have ht : κ.ord < typeLT (Ix (succ κ)) := by
    rw [Ordinal.type_toType]
    exact ord_strictMono (lt_succ _)
  let x : Ix (succ κ) := Ordinal.enum (α := Ix (succ κ)) (· < ·) ⟨κ.ord, ht⟩
  have hx : Order.cof (Iio x) = κ := by
    rw [Order.cof_Iio, Ordinal.typein_enum, (Large.regular (κ := κ)).cof_ord]
  let f := Subtype.val ∘ Order.enum C hC.isCofinal
  have hf := hC.isNormal_enum
  have hn : Nonempty (Iio x) := by
    by_contra! he
    have : IsEmpty (Iio x) := he
    have hzero : Order.cof (Iio x) = 0 := by simp
    exact (Large.regular (κ := κ)).ne_zero (by rw [← hx, hzero])
  have hsup : IsLUB (Iio x) x := by
    refine ⟨fun a ha ↦ ha.le, fun a ha ↦ le_of_not_gt fun hax ↦ ?_⟩
    have top : IsTop (⟨a, hax⟩ : Iio x) := fun z ↦ ha z.property
    have hc : Order.cof (Iio x) = 1 := Order.cof_eq_one_iff.mpr ⟨_, top⟩
    exact (one_lt_aleph0.trans (Large.uncountable (κ := κ))).ne' (by rw [← hx, hc])
  let g : Iio x → Iio (f x) := fun z ↦ ⟨f z, hf.strictMono z.property⟩
  have hg : StrictMono g := fun _ _ h ↦ hf.strictMono h
  have hcof : IsCofinal (range g) := by
    intro z
    obtain ⟨_, ⟨a, ha, rfl⟩, hz, _⟩ :=
      (hf.leftOrdContinuous (Set.nonempty_coe_sort.mp hn) hsup).exists_between z.property
    exact ⟨g ⟨a, ha⟩, mem_range_self _, hz.le⟩
  exact ⟨f x, (Order.cof_congr_of_strictMono hg hcof).symm.trans hx,
    (Order.enum C hC.isCofinal x).property⟩

/-- The closure points of a function form a club. -/
theorem closed_under (f : Ix κ → Ix κ) :
    IsClub {δ | ∀ ξ < δ, f ξ < δ} :=
  IsClub.diag (f := fun ξ ↦ Ioi (f ξ)) high_cof.ne' (fun _ ↦ isClub_Ioi _)

theorem restrict_club {S C : Set (Ix κ)} (hs : IsStationary S) (hc : IsClub C) :
    IsStationary (S ∩ C) := by
  intro U hu
  obtain ⟨x, hx, hxc, hxu⟩ := hs (IsClub.inter high_cof.ne' hc hu)
  exact ⟨x, ⟨hx, hxc⟩, hxu⟩

theorem stationary_fiber {S : Set (Ix κ)} (hs : IsStationary S)
    {D : Type} (hD : #D < κ) (f : Ix κ → D) :
    ∃ i, IsStationary (S ∩ f ⁻¹' {i}) := by
  apply (isStationary_iUnion_iff high_cof.ne' (ι := D)
    (by rw [lift_id, lift_id, cof_ix Large.regular]; exact hD)).mp
  exact hs.mono fun x hx ↦ mem_iUnion.mpr ⟨f x, hx, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end
end
end _Consolidated_001

-- Source: TbeOp0838/Interface.lean
section _Consolidated_002

/-!
# Countable patterns in the matrix of a subspace of the cube

A single matrix must work for every family of countable supports.
After fixing a root and enumerating the remaining entries, every
subfamily of full size realizes any prescribed cross matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

/-- Realization of every countable pattern between two separated tuples in a large family. -/
def Patterns (c : Index → Index → unitInterval) : Prop :=
  ∀ U : Index → Set Index, (∀ i, (U i).Countable) → (∀ i, i ∈ U i) →
    ∃ (T R : Set Index) (P : Type) (_ : Countable P) (a : Index → P → Index),
      #T = L ∧ R.Countable ∧ (∀ i ∈ T, ∀ r ∈ R, r < i) ∧
      (∀ i ∈ T, U i = R ∪ range (a i) ∧ Function.Injective (a i) ∧ ∀ s, i ≤ a i s) ∧
      (∀ S ⊆ T, #S = L → ∀ m : P → P → unitInterval, ∃ i ∈ S, ∃ j ∈ S, i < j ∧
        ∀ s t, a i s < a j t ∧ c (a i s) (a j t) = m s t)

/-- Thinning for fewer than L colors. -/
theorem thin {S : Set Index} (hs : #S = L) {D : Type} (f : Index → D) (hd : #D < L) :
    ∃ d, #↥(S ∩ f ⁻¹' {d}) = L := by
  obtain ⟨d, he⟩ := Morita.exists_fiber_card_le regular_L hs.ge f hd
  exact ⟨d, le_antisymm ((mk_subtype_le _).trans_eq (mk_ix L)) he⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end
end _Consolidated_002

-- Source: TbeOp0838/Power.lean
section _Consolidated_003

/-!
# Counting countable sequences and subsets

A countable sequence in a successor of an infinite cardinal is bounded.
Coding its values below this bound shows that each successor above the
continuum used here is equal to its own countable power.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

private theorem successor_power {κ : Cardinal.{0}} (hl : ℵ₀ ≤ κ) (hp : κ ^ ℵ₀ = κ) :
    (succ κ) ^ ℵ₀ = succ κ := by
  have : Large (succ κ) := ⟨isRegular_succ hl, hl.trans_lt (lt_succ _)⟩
  let D := Σ x : Ix (succ κ), ℕ → Iio x
  let f (q : D) (n : ℕ) := (q.2 n).val
  have hsur : Function.Surjective f := by
    intro a
    obtain ⟨x, hx⟩ := gt_countable (countable_range a)
    exact ⟨⟨x, fun n ↦ ⟨a n, hx _ (mem_range_self _)⟩⟩, rfl⟩
  have h := Cardinal.mk_le_of_surjective hsur
  rw [mk_arrow, lift_id, lift_id, mk_ix, mk_nat] at h
  refine le_antisymm (h.trans ?_) (self_le_power _ one_le_aleph0)
  unfold D
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le (hl.trans (le_succ _)) (mk_ix _).le ?_)
  refine ciSup_le' fun x ↦ ?_
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right (mk_Iio_succ_le x)).trans (hp.le.trans (le_succ _))

/-- Countable sequences at the first successor. -/
public theorem countable_power_K : K ^ ℵ₀ = K :=
  successor_power aleph0_lt_continuum.le continuum_power_aleph0

/-- Countable sequences at the second successor. -/
public theorem countable_power_M : M ^ ℵ₀ = M := successor_power large_K.le countable_power_K

/-- Countable sequences of indices. -/
public theorem countable_power_L : L ^ ℵ₀ = L := successor_power large_M.le countable_power_M

/-- Bound the cardinality of the family of countable subsets of a fixed set
by enumerating each nonempty subset. -/
public theorem countable_subsets {X : Type} {κ : Cardinal.{0}} (hl : ℵ₀ ≤ κ)
    (hp : κ ^ ℵ₀ = κ) {S : Set X} (hs : #S ≤ κ) :
    #{T : Set X // T ⊆ S ∧ T.Countable} ≤ κ := by
  classical
  let f (q : Option (ℕ → S)) : {T : Set X // T ⊆ S ∧ T.Countable} := match q with
    | none => ⟨∅, empty_subset _, countable_empty⟩
    | some a => ⟨range (Subtype.val ∘ a), by
        rintro _ ⟨n, rfl⟩
        exact (a n).property, countable_range _⟩
  have h : Function.Surjective f := by
    rintro ⟨T, hT, hc⟩
    rcases T.eq_empty_or_nonempty with rfl | hn
    · exact ⟨none, rfl⟩
    obtain ⟨a, ha⟩ := hc.exists_eq_range hn
    exact ⟨some (fun n ↦ ⟨a n, hT (ha.symm ▸ mem_range_self n)⟩), Subtype.ext ha.symm⟩
  refine (mk_le_of_surjective h).trans ?_
  rw [mk_option, mk_arrow, lift_id, lift_id, mk_nat]
  exact (add_le_add_left ((power_le_power_right hs).trans hp.le) _).trans
    (add_eq_left hl (one_le_aleph0.trans hl)).le

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end _Consolidated_003

-- Source: TbeOp0838/Partition.lean
section _Consolidated_004

/-!
# Stationary labels and countable roots

In the Ulam matrix at a successor κ⁺ each column enumerates an initial
segment using κ codes. For each element one code occurs stationarily often,
and a common code works for κ⁺ many elements. This yields the labels used
on both levels of the walk construction.

The definition of `code` generalizes the one in `Theorems.DowkerAlephTwo.Ordinals`,
written by Claude (Anthropic's AI model) under the direction of Lucas Wiman.
This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section
open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

variable {κ : Cardinal.{0}} [Large κ]

/-- An injective enumeration of an initial segment by elements of κ. -/
def code (y : Ix (succ κ)) : Iio y ↪ Ix κ :=
  ((Cardinal.le_def _ _).mp ((mk_Iio_succ_le y).trans_eq (mk_ix κ).symm)).some

/-- A stationary subset of a regular cardinal has full size. -/
theorem full_size {S : Set (Ix κ)} (hs : IsStationary S) : #S = κ :=
  le_antisymm ((mk_subtype_le _).trans_eq (mk_ix κ))
    ((cof_ix Large.regular).symm.trans_le (cof_le hs.isCofinal))

/-- Every label in a prescribed set of size at most κ⁺ occurs stationarily
often among the points of cofinality κ below κ⁺. -/
theorem stationary_labels {D : Type} [Nonempty D] (hD : #D ≤ succ κ) :
    ∃ h : Ix (succ κ) → D, ∀ i, IsStationary (E κ ∩ h ⁻¹' {i}) := by
  classical
  let f (x y : Ix (succ κ)) := if h : x < y then code y ⟨x, h⟩ else Classical.arbitrary (Ix κ)
  have lt : #(Ix κ) < succ κ := (mk_ix κ).trans_lt (lt_succ _)
  choose g hg using fun x ↦
    stationary_fiber (restrict_club stationary_E (isClub_Ioi x)) lt (f x)
  obtain ⟨k, hk⟩ := stationary_fiber stationary_E lt g
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hD.trans_eq (full_size hk).symm)
  let b (i : D) := (e i).val
  let C (i) := (E κ ∩ Ioi (b i)) ∩ f (b i) ⁻¹' {k}
  have hu {y} {i j : D} (hi : y ∈ C i) (hj : y ∈ C j) : i = j := by
    have he : f (b i) y = f (b j) y :=
      (show f (b i) y = k from hi.2).trans (show f (b j) y = k from hj.2).symm
    have hi' : b i < y := hi.1.2
    have hj' : b j < y := hj.1.2
    simp only [f, dite_eq_left hi', dite_eq_left hj'] at he
    have hb := congrArg Subtype.val ((code y).injective he)
    exact e.injective (Subtype.ext hb)
  let label (y) := if h : ∃ i, y ∈ C i then h.choose else Classical.arbitrary D
  refine ⟨label, fun i ↦ ?_⟩
  have hi : IsStationary (C i) := by
    have hk' : g (b i) = k := (e i).property.2
    simpa only [hk', C] using hg (b i)
  apply hi.mono
  intro y hy
  have h : ∃ i, y ∈ C i := ⟨i, hy⟩
  refine ⟨hy.1.1, ?_⟩
  change label y = i
  rw [show label y = h.choose from dite_eq_left h]
  exact hu h.choose_spec hy

/-- On a stationary subfamily, all initial sections coincide. -/
theorem stationary_root (hp : κ ^ ℵ₀ = κ)
    (F : Ix (succ κ) → Set (Ix (succ κ))) (hf : ∀ i, (F i).Countable)
    {S : Set (Ix (succ κ))} (hs : IsStationary S) (he : S ⊆ E κ) :
    ∃ T ⊆ S, IsStationary T ∧ ∃ R, R.Countable ∧ ∀ i ∈ T, F i ∩ Iio i = R := by
  classical
  choose! f hlt hle using fun i (hi : i ∈ S) ↦ countable_bound_E (he hi)
    ((hf i).mono (inter_subset_left (t := Iio i))) (fun _ hx ↦ hx.2)
  obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton high_cof.ne' hs hlt
  let D := {R : Set (Ix (succ κ)) // R ⊆ Iio b ∧ R.Countable}
  have hd : #D < succ κ := (countable_subsets Large.uncountable.le hp
    (mk_Iio_succ_le b)).trans_lt (lt_succ _)
  let g (i : Ix (succ κ)) : D :=
    ⟨F i ∩ Iio i ∩ Iio b, inter_subset_right,
      (hf i).mono (inter_subset_left.trans inter_subset_left)⟩
  obtain ⟨r, hr⟩ := stationary_fiber hb hd g
  refine ⟨_, inter_subset_left.trans inter_subset_left, hr, r.val, r.property.2, ?_⟩
  rintro i ⟨⟨hi, hbi⟩, hgi⟩
  have h : F i ∩ Iio i ⊆ Iio b := fun x hx ↦
    (hle i hi x hx).trans_eq (show f i = b from hbi)
  exact (inter_eq_left.mpr h).symm.trans (congrArg Subtype.val (show g i = r from hgi))

/-- There is a member of a stationary set which is a limit of members of the
same set and is closed under the preceding supports. -/
theorem closed_member {S : Set (Ix κ)} (hs : IsStationary S)
    (F : Ix κ → Set (Ix κ)) (hf : ∀ i, (F i).Countable) :
    ∃ j ∈ S, (∀ i < j, ∀ x ∈ F i, x < j) ∧ ∀ x < j, ∃ i ∈ S, x < i ∧ i < j := by
  choose f h using fun i ↦ gt_countable (hf i)
  have aux (x : Ix κ) : ∃ i ∈ S, x < i := by
    obtain ⟨x', hx⟩ := exists_gt x
    obtain ⟨i, hi, hi'⟩ := hs.isCofinal x'
    exact ⟨i, hi, hx.trans_le hi'⟩
  choose g hg hgt using aux
  obtain ⟨j, hj, hf', hg'⟩ := hs
    (IsClub.inter high_cof.ne' (closed_under f) (closed_under g))
  exact ⟨j, hj, fun i hi x hx ↦ (h i x hx).trans (hf' i hi),
    fun x hx ↦ ⟨g x, hg x, hgt x, hg' x hx⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end
end
end _Consolidated_004

-- Source: TbeOp0838/Rank.lean
section _Consolidated_005

/-!
# Coloring finite subsets between countable supports

This is the maximum-rank argument from §4, Claim 4.1 of Shelah, *Colouring
and non-productivity of ℵ₂-c.c.* For an upper endpoint of cofinality κ, rank
a pair by the first index in a cofinal enumeration which reaches the lower
endpoint. The enumeration itself need not be increasing. In a suitable pair
of countable supports, only pairs ending at the second distinguished point
can have rank above the common bound on ranks within each support.

## Reference

Saharon Shelah, *Colouring and non-productivity of ℵ₂-c.c.*, Ann. Pure Appl. Logic
84 (1997), 153–174. Section numbers refer to the author's preprint Sh:572
(https://shelah.logic.at/files/198837/572.pdf).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

private theorem exists_rank :
    ∃ r : Ix M → Ix M → Ix K,
      (∀ x z y, x ≤ z → z < y → r x y ≤ r z y) ∧
      (∀ x y, y ≤ x → r x y = r y y) ∧
      ∀ j ∈ E K, ∀ ε, ∃ b < j, ∀ i, b < i → i < j → ε < r i j := by
  classical
  have aux (j : Ix M) (hj : j ∈ E K) :
      ∃ f : Ix K → Ix M, (∀ t, f t < j) ∧ ∀ i < j, ∃ t, i ≤ f t := by
    obtain ⟨s, hs, he⟩ := exists_cof_eq (Iio j)
    obtain ⟨e⟩ := Cardinal.eq.mp ((mk_ix K).trans
      (he.trans (show cof (Iio j) = K from hj)).symm)
    refine ⟨fun t ↦ (e t).val.val, fun t ↦ (e t).val.property, fun i hi ↦ ?_⟩
    obtain ⟨y, hy, hy'⟩ := hs ⟨i, hi⟩
    refine ⟨e.symm ⟨y, hy⟩, ?_⟩
    dsimp only
    rw [e.apply_symm_apply]
    exact hy'
  choose! f hf hcof using aux
  let A (x y : Ix M) := {t | x ≤ f y t}
  let r (x y : Ix M) := if h : y ∈ E K ∧ x < y then
    wellFounded_lt.min (A x y) (hcof y h.1 x h.2) else Classical.arbitrary (Ix K)
  have eq (x y) (hy : y ∈ E K) (hx : x < y) :
      r x y = wellFounded_lt.min (A x y) (hcof y hy x hx) := dite_eq_left ⟨hy, hx⟩
  refine ⟨r, ?_, ?_, ?_⟩
  · intro x z y hx hz
    by_cases hy : y ∈ E K
    · rw [eq _ _ hy (hx.trans_lt hz)]
      apply WellFoundedLT.min_le
      change x ≤ f y (r z y)
      rw [eq _ _ hy hz]
      exact hx.trans (wellFounded_lt.min_mem (A z y) _)
    simp [r, hy]
  · intro x y h
    simp [r, h.not_gt]
  intro j hj ε
  obtain ⟨t, ht⟩ := exists_gt ε
  obtain ⟨b, hb, hb'⟩ := bound_E hj
    (mk_image_le.trans_lt (mk_Iio_ix_lt t) : #↥(f j '' Iio t) < K)
    (by rintro _ ⟨i, -, rfl⟩; exact hf j hj i)
  refine ⟨b, hb, fun i hi hij ↦ ?_⟩
  by_contra! h
  have hx : i ≤ f j (r i j) := by
    rw [eq _ _ hj hij]
    exact wellFounded_lt.min_mem (A i j) _
  exact hi.not_ge (hx.trans (hb' _ ⟨_, h.trans_lt ht, rfl⟩).le)

private theorem exists_winner (r : Ix M → Ix M → Ix K) :
    ∃ p : Finset (Ix M) → Ix M × Ix M, ∀ t, t.Nonempty →
      (p t).1 ∈ t ∧ (p t).2 ∈ t ∧ ∀ x ∈ t, ∀ y ∈ t, r x y ≤ r (p t).1 (p t).2 := by
  classical
  have aux (t : Finset (Ix M)) : ∃ q : Ix M × Ix M, t.Nonempty →
      q.1 ∈ t ∧ q.2 ∈ t ∧ ∀ x ∈ t, ∀ y ∈ t, r x y ≤ r q.1 q.2 := by
    by_cases ht : t.Nonempty
    · obtain ⟨p, hp, hmax⟩ := Finset.exists_max_image (t ×ˢ t) (Function.uncurry r) (ht.product ht)
      exact ⟨p, fun _ ↦ ⟨(Finset.mem_product.mp hp).1, (Finset.mem_product.mp hp).2,
        fun x hx y hy ↦ hmax (x, y) (Finset.mem_product.mpr ⟨hx, hy⟩)⟩⟩
    exact ⟨Classical.arbitrary _, fun h ↦ (ht h).elim⟩
  choose p hp using aux
  exact ⟨p, hp⟩

/-- A common color for every finite subset of the union of two supports
containing both of their distinguished elements. -/
public theorem exists_finite_color :
    ∃ c : Finset (Ix M) → Ix M, ∀ F : Ix M → Set (Ix M),
      (∀ i, (F i).Countable) → (∀ i, i ∈ F i) → ∀ γ,
      ∃ i j, i < j ∧ ∀ t : Finset (Ix M), (t : Set (Ix M)) ⊆ F i ∪ F j →
        i ∈ t → j ∈ t → c t = γ := by
  classical
  obtain ⟨r, mono, rev, unb⟩ := exists_rank
  obtain ⟨p, hp⟩ := exists_winner r
  obtain ⟨h, hs⟩ := stationary_labels (κ := K) (mk_ix M).le
  refine ⟨fun t ↦ h (p t).2, ?_⟩
  intro F hf hi γ
  obtain ⟨S, hS, hs', R, -, hr⟩ :=
    stationary_root countable_power_K F hf (hs γ) inter_subset_left
  have aux (i : Ix M) : ∃ ε, ∀ x ∈ F i, ∀ y ∈ F i, r x y < ε := by
    obtain ⟨ε, he⟩ := gt_countable (((hf i).prod (hf i)).image (Function.uncurry r))
    exact ⟨ε, fun x hx y hy ↦ he _ ⟨(x, y), ⟨hx, hy⟩, rfl⟩⟩
  choose e he using aux
  obtain ⟨ε, ht⟩ := stationary_fiber hs' ((mk_ix K).trans_lt (lt_succ _)) e
  obtain ⟨j, hj, hsep, hlim⟩ := closed_member ht F hf
  obtain ⟨b, hb, hb'⟩ := unb j (hS hj.1).1 ε
  obtain ⟨i, hi', hbi, hij⟩ := hlim b hb
  have int (x) (hx : x ∈ F j) (hxj : x < j) : x ∈ F i := by
    have h : x ∈ F j ∩ Iio j := ⟨hx, hxj⟩
    rw [hr _ hj.1, ← hr _ hi'.1] at h
    exact h.1
  have rank (x y) (hx : x ∈ F i ∪ F j) (hy : y ∈ F i ∪ F j) (hlt : ε < r x y) :
      y = j := by
    have he' (x) (hx : x ∈ F i) (y) (hy : y ∈ F i) : r x y < ε :=
      (he _ x hx y hy).trans_eq (show e i = ε from hi'.2)
    have he'' (x) (hx : x ∈ F j) (y) (hy : y ∈ F j) : r x y < ε :=
      (he _ x hx y hy).trans_eq (show e j = ε from hj.2)
    have hxy : x < y := by
      by_contra! hle
      rw [rev _ _ hle] at hlt
      exact hlt.asymm (hy.elim (fun h ↦ he' _ h _ h) fun h ↦ he'' _ h _ h)
    rcases lt_trichotomy y j with hyj | hyj | hjy
    · exact (hlt.asymm (he' _ (hx.elim id fun h ↦ int _ h (hxy.trans hyj)) _
        (hy.elim id fun h ↦ int _ h hyj))).elim
    · exact hyj
    have hy' := hy.resolve_left fun h ↦ hjy.asymm (hsep i hij y h)
    rcases hx with hx | hx
    · exact (hlt.not_ge ((mono x j y (hsep i hij _ hx).le hjy).trans
        (he'' _ (hi j) _ hy').le)).elim
    · exact (hlt.asymm (he'' _ hx _ hy')).elim
  refine ⟨i, j, hij, fun t hsub hit hjt ↦ ?_⟩
  obtain ⟨hx, hy, hmax⟩ := hp t ⟨i, hit⟩
  have hwin := rank _ _ (hsub hx) (hsub hy) ((hb' _ hbi hij).trans_le (hmax i hit j hjt))
  exact (congrArg h hwin).trans (show h j = γ from (hS hj.1).2)

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end _Consolidated_005

-- Source: TbeOp0838/Walks.lean
section _Consolidated_006

/-!
# Minimal walks between countable sets of indices

The next step and its stability proof are adapted from
`Theorems.DowkerAlephTwo.Ordinals`. The codes now range over the second
successor of the continuum. The labels of the points visited by each walk
form a finite set even when the blocks of endpoints are countable.

The source was written by Claude (Anthropic's AI model) under the direction of Lucas Wiman.
This file was adapted by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838
noncomputable section

/-- The next step of the walk from `η` towards `ξ < η`: the point of `[ξ, η)` with least code.
(Defined to be `η` when `η ≤ ξ`.) -/
def nxt (ξ η : Index) : Index :=
  if h : ξ < η then
    (Function.argminOn (code η) {y : Iio η | ξ ≤ y.val} ⟨⟨ξ, h⟩, show ξ ≤ ξ from le_rfl⟩ :
      Iio η).val
  else η

theorem nxt_spec {ξ η : Index} (h : ξ < η) :
    ∃ hy : nxt ξ η < η, ξ ≤ nxt ξ η ∧
      ∀ y (hy' : y < η), ξ ≤ y → code η ⟨nxt ξ η, hy⟩ ≤ code η ⟨y, hy'⟩ := by
  have hne : ({y : Iio η | ξ ≤ y.val} : Set (Iio η)).Nonempty := ⟨⟨ξ, h⟩, show ξ ≤ ξ from le_rfl⟩
  set m := Function.argminOn (code η) {y : Iio η | ξ ≤ y.val} hne with hm
  have hval : nxt ξ η = m.val := by simp only [nxt, h, ↓reduceDIte, hm]
  have hmem : ξ ≤ m.val := Function.argminOn_mem (code η) _ hne
  refine ⟨hval ▸ m.property, hval ▸ hmem, fun y hy' hξy ↦ ?_⟩
  have hc : code η ⟨nxt ξ η, hval ▸ m.property⟩ = code η m := by
    congr 1
    exact Subtype.ext hval
  rw [hc]
  exact not_lt.mp (Function.not_lt_argminOn (code η) {y : Iio η | ξ ≤ y.val}
    (a := ⟨y, hy'⟩) hξy)

theorem nxt_lt {ξ η : Index} (h : ξ < η) : nxt ξ η < η := (nxt_spec h).1

theorem le_nxt {ξ η : Index} (h : ξ < η) : ξ ≤ nxt ξ η := (nxt_spec h).2.1

/-- A point of `[ξ, η)` whose code is least is `nxt ξ η`. -/
theorem nxt_eq_of {ξ η y₀ : Index} (h : ξ < η) (hy₀ : y₀ < η) (hξy₀ : ξ ≤ y₀)
    (hmin : ∀ y (hy : y < η), ξ ≤ y → code η ⟨y₀, hy₀⟩ ≤ code η ⟨y, hy⟩) :
    nxt ξ η = y₀ := by
  obtain ⟨hy, hξ, hmin'⟩ := nxt_spec h
  have h1 := hmin' y₀ hy₀ hξy₀
  have h2 := hmin (nxt ξ η) hy hξ
  have := (code η).injective (le_antisymm h1 h2)
  exact congrArg Subtype.val this

/-- At a point `δ` of cofinality `M` below `η`, the first step of the walk from `η` is the same
for all `ξ` in a left neighbourhood of `δ`. -/
theorem nxt_stable {δ η : Index} (hδ : δ ∈ E M) (hδη : δ < η) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ ≤ δ → nxt ξ η = nxt δ η := by
  obtain ⟨hy0, hδy0, hmin⟩ := nxt_spec hδη
  set y₀ := nxt δ η with hy₀def
  let S : Set Index := {y | ∃ hy : y < η, code η ⟨y, hy⟩ < code η ⟨y₀, hy0⟩}
  have hSc : #S < M := by
    have hsub : S ⊆ Subtype.val '' (code η ⁻¹' Iio (code η ⟨y₀, hy0⟩)) := by
      rintro y ⟨hy, hc⟩
      exact ⟨⟨y, hy⟩, hc, rfl⟩
    exact (mk_le_mk_of_subset hsub).trans_lt (mk_image_le.trans_lt
      ((mk_preimage_of_injective _ _ (code η).injective).trans_lt (mk_Iio_ix_lt _)))
  have hSδ : ∀ s ∈ S, s < δ := by
    rintro s ⟨hs, hc⟩
    by_contra hle
    push Not at hle
    exact absurd (hmin s hs hle) (not_le.mpr hc)
  obtain ⟨γ, hγδ, hγ⟩ := bound_E hδ hSc hSδ
  refine ⟨γ, hγδ, fun ξ hγξ hξδ ↦ ?_⟩
  refine nxt_eq_of (hξδ.trans_lt hδη) hy0 (hξδ.trans hδy0) fun y hy hξy ↦ ?_
  by_contra hlt
  push Not at hlt
  exact absurd ((hγ y ⟨hy, hlt⟩).trans hγξ) (not_lt.mpr hξy)

/-- The finite collection of labels on the walk from the second argument down
to the first, excluding the endpoint. -/
def labels (h : Index → Ix M) (x : Index) : Index → Finset (Ix M) :=
  wellFounded_lt.fix fun y rec ↦
    if lt : x < y then insert (h y) (rec (nxt x y) (nxt_lt lt)) else ∅

variable (h : Index → Ix M)

private theorem labels_step {x y : Index} (lt : x < y) :
    labels h x y = insert (h y) (labels h x (nxt x y)) := by
  rw [labels, WellFounded.fix_eq, dite_eq_left lt]

/-- Every nontrivial walk records its initial label. -/
theorem label_start {x y : Index} (lt : x < y) : h y ∈ labels h x y := by
  rw [labels_step h lt]
  exact Finset.mem_insert_self _ _

private theorem labels_factor {δ : Index} (hδ : δ ∈ E M) (y : Index) (hy : δ ≤ y) :
    ∃ γ < δ, ∀ x, γ < x → x < δ →
      labels h x y = labels h x δ ∪ labels h δ y := by
  induction y using WellFoundedLT.induction with
  | _ y ih =>
  rcases hy.eq_or_lt with rfl | lt
  · obtain ⟨γ, hγ⟩ := show ∃ γ, γ < δ from by
      obtain ⟨γ, hγ, -⟩ := countable_bound_E hδ countable_empty (by simp)
      exact ⟨γ, hγ⟩
    have he : labels h δ δ = ∅ := by
      rw [labels, WellFounded.fix_eq, dite_eq_right (lt_irrefl _)]
    exact ⟨γ, hγ, fun x _ _ ↦ by rw [he, Finset.union_empty]⟩
  obtain ⟨s, hs, hs'⟩ := nxt_stable hδ lt
  obtain ⟨t, ht, ht'⟩ := ih _ (nxt_lt lt) (le_nxt lt)
  refine ⟨max s t, max_lt hs ht, fun x hx hx' ↦ ?_⟩
  rw [labels_step h (hx'.trans lt), labels_step h lt,
    hs' x ((le_max_left _ _).trans_lt hx) hx'.le, ht' x ((le_max_right _ _).trans_lt hx) hx']
  ext
  simp

/-- Split every walk from a countable block at a common point of uncountable
cofinality, for all endpoints sufficiently close to it from below. -/
theorem labels_cutoff {δ : Index} (hδ : δ ∈ E M) (B : Set Index) (hc : B.Countable)
    (hb : ∀ y ∈ B, δ < y) :
    ∃ θ < δ, ∀ x, θ < x → x < δ → ∀ y ∈ B,
      labels h x y = labels h x δ ∪ labels h δ y := by
  have := hc.to_subtype
  choose f hf hf' using fun y : B ↦ labels_factor h hδ y.val (hb _ y.property).le
  obtain ⟨θ, ht, ht'⟩ := countable_bound_E hδ (countable_range f)
    (by rintro _ ⟨y, rfl⟩; exact hf y)
  refine ⟨θ, ht, fun x hx hx' y hy ↦ ?_⟩
  exact hf' ⟨y, hy⟩ x ((ht' _ (mem_range_self (⟨y, hy⟩ : B))).trans hx) hx'

/-- All labels on all walks between two blocks. -/
def blockLabels (A B : Set Index) : Set (Ix M) :=
  ⋃ x ∈ A, ⋃ y ∈ B, (labels h x y : Set (Ix M))

theorem countable_labels {A B : Set Index} (ha : A.Countable) (hb : B.Countable) :
    (blockLabels h A B).Countable :=
  ha.biUnion fun _ _ ↦ hb.biUnion fun _ _ ↦ (Finset.finite_toSet _).countable

theorem labels_sub {A B : Set Index} {x y} (hx : x ∈ A) (hy : y ∈ B) :
    (labels h x y : Set (Ix M)) ⊆ blockLabels h A B :=
  fun _ hz ↦ mem_biUnion hx (mem_biUnion hy hz)

end
end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end
end _Consolidated_006

-- Source: TbeOp0838/Blocks.lean
section _Consolidated_007

/-!
# Constant colors on pairs of countable blocks

Following the walk argument of §1 of Shelah's *Colouring and non-productivity
of ℵ₂-c.c.*, split walks at a common point δ of cofinality M. Each label i
occurs on all upper walks for one block above δ and all lower walks for one
block below δ. Lower blocks are chosen sufficiently close to δ to allow
factoring from every earlier upper block. The finite-set coloring on countable supports then applies
to all pairs of endpoints between two selected blocks simultaneously.

## Reference

Saharon Shelah, *Colouring and non-productivity of ℵ₂-c.c.*, Ann. Pure Appl. Logic
84 (1997), 153–174. Section numbers refer to the author's preprint Sh:572
(https://shelah.logic.at/files/198837/572.pdf).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

variable {R : Set Index → Prop} {h : Index → Ix M}

private def Rich (R : Set Index → Prop) (δ : Index) : Prop :=
  ∀ ξ < δ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y ∧ y < δ

private theorem club_rich (small : ∀ B, R B → B.Countable)
    (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y) :
    ∃ C, IsClub C ∧ ∀ δ ∈ C, Rich R δ := by
  choose B hb hlt using high
  choose f hf using fun ξ ↦ gt_countable (small _ (hb ξ))
  refine ⟨_, closed_under f, ?_⟩
  intro δ hδ ξ hξ
  exact ⟨B ξ, hb ξ, fun y hy ↦ ⟨hlt ξ y hy, (hf ξ y hy).trans (hδ ξ hξ)⟩⟩

/-- At the points of a stationary set one can choose blocks that have a
common lower cutoff for seeing the distinguished label. -/
private theorem good_points (small : ∀ B, R B → B.Countable)
    (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y)
    (i : Ix M) (hs : IsStationary (E M ∩ h ⁻¹' {i})) :
    ∃ θ, ∀ ξ, ∃ η, ξ < η ∧ η ∈ E M ∧ h η = i ∧ Rich R η ∧
      ∃ B, R B ∧ ∀ y ∈ B, η < y ∧ ∀ x, θ < x → x < η → i ∈ labels h x y := by
  classical
  obtain ⟨C, hc, hr⟩ := club_rich small high
  let S := (E M ∩ h ⁻¹' {i}) ∩ C
  have hs' : IsStationary S := restrict_club hs hc
  choose B hb hlt using high
  choose! f hf hf' using fun η (hη : η ∈ S) ↦ labels_cutoff h hη.1.1 (B η) (small _ (hb η)) (hlt η)
  obtain ⟨θ, ht⟩ := exists_isStationary_preimage_singleton high_cof.ne' hs' hf
  refine ⟨θ, fun ξ ↦ ?_⟩
  obtain ⟨ξ', hξ'⟩ := exists_gt ξ
  obtain ⟨η, ⟨hη, he⟩, hle⟩ := ht.isCofinal ξ'
  have hi : h η = i := hη.1.2
  refine ⟨η, hξ'.trans_le hle, hη.1.1, hi, hr η hη.2, B η, hb η,
    fun y hy ↦ ⟨hlt η y hy, fun x hx hx' ↦ ?_⟩⟩
  rw [hf' η hη x ((show f η = θ from he).trans_lt hx) hx' y hy]
  exact Finset.mem_union_left _ (hi ▸ label_start h hx')

/-- Directions for the walks on either side of a fixed splitting point. -/
private theorem split_point (small : ∀ B, R B → B.Countable)
    (high : ∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y)
    (hs : ∀ i, IsStationary (E M ∩ h ⁻¹' {i})) :
    ∃ δ ∈ E M, (∀ i : Ix M, ∃ B, R B ∧ ∀ y ∈ B, δ < y ∧ i ∈ labels h δ y) ∧
      ∀ (j : Ix M) ξ, ξ < δ → ∃ A, R A ∧ ∀ x ∈ A, ξ < x ∧ x < δ ∧ j ∈ labels h x δ := by
  choose θ g hg he hi hr hh using fun i ↦ good_points small high i (hs i)
  obtain ⟨b, hb⟩ := gt_small (S := range θ)
    (mk_range_le.trans_lt ((mk_ix M).trans_lt (lt_succ _)))
  have hc : IsClub (⋂ i, {δ | ∀ ξ < δ, g i ξ < δ}) := by
    refine IsClub.iInter high_cof.ne' ?_ (fun _ ↦ closed_under _)
    rw [lift_id, lift_id, mk_ix, cof_ix Large.regular]
    exact lt_succ _
  obtain ⟨δ, hδ, hcl, hδb⟩ := stationary_E (hc.inter_Ioi b)
  refine ⟨δ, hδ, fun i ↦ ?_, fun j ξ hξ ↦ ?_⟩
  · obtain ⟨B, hB, hB'⟩ := hh i δ
    exact ⟨B, hB, fun y hy ↦ ⟨(hg i δ).trans (hB' y hy).1,
      (hB' y hy).2 δ ((hb _ (mem_range_self i)).trans hδb) (hg i δ)⟩⟩
  · have hζ : g j ξ < δ := mem_iInter.mp hcl j ξ hξ
    obtain ⟨s, hs', hcut⟩ := labels_cutoff h (he j ξ) {δ} (countable_singleton _) (by simpa)
    obtain ⟨A, hA, ha⟩ := hr j ξ (max ξ s) (max_lt (hg j ξ) hs')
    refine ⟨A, hA, fun x hx ↦ ?_⟩
    obtain ⟨hl, hu⟩ := ha x hx
    refine ⟨(le_max_left _ _).trans_lt hl, hu.trans hζ, ?_⟩
    rw [hcut x ((le_max_right _ _).trans_lt hl) hu δ (mem_singleton _)]
    have hz := label_start h hu
    rw [hi j ξ] at hz
    exact Finset.mem_union_left _ hz

/-- A coloring with M colors realizing any requested constant between two
ordered blocks. The family of blocks need only be arbitrarily high. -/
public theorem exists_block_color :
    ∃ c : Index → Index → Ix M, ∀ R : Set Index → Prop,
      (∀ B, R B → B.Countable) →
      (∀ ξ, ∃ B, R B ∧ ∀ y ∈ B, ξ < y) → ∀ γ, ∃ A B, R A ∧ R B ∧
        ∀ x ∈ A, ∀ y ∈ B, x < y ∧ c x y = γ := by
  classical
  obtain ⟨h, hs⟩ := stationary_labels (κ := M) ((mk_ix M).trans_le (le_succ _))
  obtain ⟨c, hc⟩ := exists_finite_color
  refine ⟨fun x y ↦ c (labels h x y), ?_⟩
  intro R small high γ
  obtain ⟨δ, hδ, up, down⟩ := split_point small high hs
  choose B hb hy using up
  choose μ hμ hcut using fun i ↦ labels_cutoff h hδ (B i) (small _ (hb i)) (fun y h ↦ (hy i y h).1)
  have low (j : Ix M) : ∃ A, R A ∧ ∀ x ∈ A, x < δ ∧ j ∈ labels h x δ ∧
      ∀ i < j, μ i < x := by
    obtain ⟨ξ, hξ, he⟩ := bound_E hδ
      (mk_image_le.trans_lt (mk_Iio_ix_lt j) : #↥(μ '' Iio j) < M)
      (by rintro _ ⟨i, -, rfl⟩; exact hμ i)
    obtain ⟨A, ha, hx⟩ := down j ξ hξ
    exact ⟨A, ha, fun x h ↦ ⟨(hx x h).2.1, (hx x h).2.2,
      fun i hi ↦ (he _ ⟨i, hi, rfl⟩).trans (hx x h).1⟩⟩
  choose A ha hx using low
  let F (i : Ix M) := insert i (blockLabels h (A i) {δ} ∪ blockLabels h {δ} (B i))
  have hf (i) : (F i).Countable :=
    ((countable_labels h (small _ (ha i)) (countable_singleton δ)).union
      (countable_labels h (countable_singleton δ) (small _ (hb i)))).insert _
  obtain ⟨i, j, hij, hp⟩ := hc F hf (fun _ ↦ mem_insert _ _) γ
  refine ⟨A j, B i, ha j, hb i, ?_⟩
  intro x hax y hby
  obtain ⟨hl, hj, hμx⟩ := hx j x hax
  obtain ⟨hu, hi⟩ := hy i y hby
  refine ⟨hl.trans hu, hp _ ?_ ?_ ?_⟩ <;> rw [hcut i x (hμx i hij) hl y hby]
  · intro a hm
    rcases Finset.mem_union.mp (show a ∈ labels h x δ ∪ labels h δ y from hm) with hz | hz
    · exact Or.inr (mem_insert_of_mem _ (Or.inl (labels_sub h hax (mem_singleton δ) hz)))
    · exact Or.inl (mem_insert_of_mem _ (Or.inr (labels_sub h (mem_singleton δ) hby hz)))
  · exact Finset.mem_union_right _ hi
  · exact Finset.mem_union_left _ hj

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end _Consolidated_007

-- Source: TbeOp0838/Matrix.lean
section _Consolidated_008

/-!
# Realizing a countable matrix of interval values

For each countable tuple, choose countably many binary coordinates which
distinguish its entries. List the corresponding strings with repetitions,
using the same enumeration of positions for every tuple. After thinning,
the coordinates and the list are fixed. A table of outputs indexed by
pairs of list positions now decodes the required matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

private abbrev Bits := ℕ × ℕ → Bool
private abbrev Scheme := (ℕ × ℕ → Ix M) × (ℕ → Bits)
private abbrev Table := Scheme × (ℕ → ℕ → unitInterval)

private theorem fun_small {D E : Type} [Countable D] (h : #E ≤ M) : #(D → E) ≤ M := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right h).trans ((power_le_power_left regular_M.ne_zero
    mk_le_aleph0).trans countable_power_M.le)

private theorem scheme_small : #Scheme ≤ M := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le large_M.le (fun_small (mk_ix M).le)
    (fun_small (fun_small (mk_le_aleph0.trans large_M.le)))

private theorem table_small : #Table ≤ M := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le large_M.le scheme_small
    (fun_small (fun_small (mk_unitInterval.le.trans ((le_succ 𝔠).trans (le_succ K)))))

/-- Read a countable list of bits from the binary code of an index. -/
private def bits (z : Index ↪ (Ix M → Bool)) (u : ℕ × ℕ → Ix M) (x : Index) : Bits :=
  z x ∘ u

private theorem distinguish (z : Index ↪ (Ix M → Bool)) {P : Type}
    (p : ℕ → P) (hp : Function.Surjective p) (a : P → Index) (ha : Function.Injective a) :
    ∃ q : Scheme, Function.Injective (bits z q.1 ∘ a) ∧ ∀ n, q.2 n = bits z q.1 (a (p n)) := by
  classical
  have aux (d : ℕ × ℕ) :
      ∃ x, p d.1 ≠ p d.2 → z (a (p d.1)) x ≠ z (a (p d.2)) x := by
    by_cases h : p d.1 = p d.2
    · exact ⟨Classical.arbitrary _, fun h' ↦ (h' h).elim⟩
    obtain ⟨x, hx⟩ := Function.ne_iff.mp (z.injective.ne (ha.ne h))
    exact ⟨x, fun _ ↦ hx⟩
  choose u hu using aux
  refine ⟨⟨u, bits z u ∘ a ∘ p⟩, ?_, fun _ ↦ rfl⟩
  intro i j hij
  obtain ⟨m, rfl⟩ := hp i
  obtain ⟨n, rfl⟩ := hp j
  exact by_contra fun h ↦ hu (m, n) h (congrFun hij (m, n))

/-- Choose a position representing the index when its bits occur in the scheme. -/
private noncomputable def decode (z : Index ↪ (Ix M → Bool)) (q : Scheme) (x : Index) :=
  Function.invFun q.2 (bits z q.1 x)

private theorem decode_spec (z : Index ↪ (Ix M → Bool)) {P : Type} {p : ℕ → P}
    (hp : Function.Surjective p) {a : P → Index} {q : Scheme}
    (hinj : Function.Injective (bits z q.1 ∘ a)) (hq : ∀ n, q.2 n = bits z q.1 (a (p n)))
    (i : P) : p (decode z q (a i)) = i := by
  apply hinj
  change bits z q.1 (a (p (decode z q (a i)))) = bits z q.1 (a i)
  rw [← hq]
  apply Function.invFun_eq
  obtain ⟨n, rfl⟩ := hp i
  exact ⟨n, hq n⟩

/-- Every prescribed matrix is realized between two countable tuples whose
coordinates are bounded below by their indices in a family of full size. -/
public theorem exists_matrix :
    ∃ c : Index → Index → unitInterval, ∀ (P : Type) [Countable P] [Nonempty P]
      (a : Index → P → Index) (S : Set Index), #S = L →
      (∀ i ∈ S, Function.Injective (a i) ∧ ∀ s, i ≤ a i s) →
      ∀ m : P → P → unitInterval, ∃ i ∈ S, ∃ j ∈ S, i < j ∧
        ∀ s t, a i s < a j t ∧ c (a i s) (a j t) = m s t := by
  classical
  obtain ⟨z⟩ : Nonempty (Index ↪ (Ix M → Bool)) := by
    apply (Cardinal.le_def _ _).mp
    rw [mk_ix, ← Cardinal.power_def, mk_bool, mk_ix]
    exact succ_le_of_lt (cantor _)
  obtain ⟨e⟩ : Nonempty (Table ↪ Ix M) :=
    (Cardinal.le_def _ _).mp (table_small.trans_eq (mk_ix M).symm)
  obtain ⟨g, hg⟩ := exists_block_color
  let val (t : Table) (x y : Index) := t.2 (decode z t.1 x) (decode z t.1 y)
  refine ⟨fun x y ↦ val (Function.invFun e (g x y)) x y, ?_⟩
  intro P _ _ a S hs ha m
  obtain ⟨p, hp⟩ := exists_surjective_nat P
  choose! q hq hv using fun i (hi : i ∈ S) ↦ distinguish z p hp (a i) (ha i hi).1
  obtain ⟨r, hr⟩ := thin hs q (scheme_small.trans_lt (lt_succ _))
  let T := S ∩ q ⁻¹' {r}
  have hd (i) (hi : i ∈ T) (s) : p (decode z r (a i s)) = s := by
    rw [← show q i = r from hi.2]
    exact decode_spec z hp (hq i hi.1) (hv i hi.1) s
  let t : Table := (r, fun i j ↦ m (p i) (p j))
  let R (B : Set Index) := ∃ i ∈ T, B = insert i (range (a i))
  have small (B) (h : R B) : B.Countable := by
    obtain ⟨i, -, rfl⟩ := h
    exact (countable_range _).insert _
  have high (ξ : Index) : ∃ B, R B ∧ ∀ y ∈ B, ξ < y := by
    obtain ⟨η, hη⟩ := exists_gt ξ
    have h : ¬ T ⊆ Iio η := fun h ↦
      (mk_Iio_ix_lt η).not_ge (hr.ge.trans (mk_le_mk_of_subset h))
    obtain ⟨i, hi, hle⟩ := not_subset.mp h
    have hlt := hη.trans_le (not_lt.mp hle)
    refine ⟨_, ⟨i, hi, rfl⟩, ?_⟩
    rintro y (rfl | ⟨x, rfl⟩)
    · exact hlt
    exact hlt.trans_le ((ha _ hi.1).2 x)
  obtain ⟨_, _, ⟨i, hi, rfl⟩, ⟨j, hj, rfl⟩, hG⟩ := hg R small high (e t)
  refine ⟨i, hi.1, j, hj.1, (hG _ (mem_insert _ _) _ (mem_insert _ _)).1, fun u v ↦ ?_⟩
  obtain ⟨hlt, he⟩ := hG (a i u) (mem_insert_of_mem _ (mem_range_self _))
    (a j v) (mem_insert_of_mem _ (mem_range_self _))
  refine ⟨hlt, ?_⟩
  change val (Function.invFun e (g (a i u) (a j v))) (a i u) (a j v) = m u v
  rw [he, Function.leftInverse_invFun e.injective t]
  change m (p (decode z r (a i u))) (p (decode z r (a j v))) = m u v
  rw [hd i hi, hd j hj]

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end _Consolidated_008

-- Source: TbeOp0838/Patterns.lean
section _Consolidated_009

/-!
# A single matrix for all countable supports

On a stationary set the part of each support below its own index is a
fixed countable root. The remaining positions can all be indexed by the
same subset of the natural numbers. A subfamily of full size therefore
gives arbitrarily high tuples of the form required by the matrix theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

private theorem enumerate_family (F : Index → Set Index) (hc : ∀ i, (F i).Countable)
    {S : Set Index} (hs : #S = L) : ∃ T ⊆ S, #T = L ∧
      ∃ (P : Type) (_ : Countable P) (a : Index → P → Index),
      ∀ i ∈ T, range (a i) = F i ∧ Function.Injective (a i) := by
  classical
  have aux (i : Index) : ∃ R : Set ℕ, Nonempty (↥R ≃ ↥(F i)) := by
    obtain ⟨e⟩ := (le_def _ ℕ).mp
      ((le_aleph0_iff_set_countable.mpr (hc i)).trans_eq mk_nat.symm)
    exact ⟨range e, ⟨(Equiv.ofInjective e e.injective).symm⟩⟩
  choose g hg using aux
  have hcard : #(Set ℕ) < L := by
    rw [mk_set, mk_nat, two_power_aleph0]
    exact (lt_succ 𝔠).trans ((lt_succ K).trans (lt_succ M))
  obtain ⟨R, hr⟩ := thin hs g hcard
  let T := S ∩ g ⁻¹' {R}
  have he (i) (hi : i ∈ T) : ∃ a : R → Index, range a = F i ∧ Function.Injective a := by
    have h := hg i
    rw [show g i = R from hi.2] at h
    obtain ⟨e⟩ := h
    exact ⟨Subtype.val ∘ e, by rw [range_comp, e.surjective.range_eq, image_univ,
      Subtype.range_coe], Subtype.val_injective.comp e.injective⟩
  choose! a ha using he
  exact ⟨T, inter_subset_left, hr, R, inferInstance, a, ha⟩

/-- At the third successor of the continuum there is an interval-valued matrix
realizing all prescribed countable patterns between the petals of large families. -/
public theorem exists_patterns : ∃ c, Patterns c := by
  classical
  obtain ⟨c, hc⟩ := exists_matrix
  refine ⟨c, fun U hu hi ↦ ?_⟩
  obtain ⟨S, -, hs, R, hr, hR⟩ := stationary_root countable_power_M U hu
    stationary_E (Subset.refl _)
  let F (i : Index) := U i \ Iio i
  obtain ⟨T, ht, ht', P, hp, a, ha⟩ :=
    enumerate_family F (fun i ↦ (hu i).mono sdiff_subset) (full_size hs)
  have hn : Nonempty P := by
    have hne : T.Nonempty :=
      nonempty_coe_sort.mp (mk_ne_zero_iff.mp (ht'.trans_ne regular_L.ne_zero))
    obtain ⟨i, hiT⟩ := hne
    have h : i ∈ F i := ⟨hi i, lt_irrefl i⟩
    rw [← (ha i hiT).1] at h
    obtain ⟨p, -⟩ := h
    exact ⟨p⟩
  have hlt (i) (hti : i ∈ T) (s : P) : i ≤ a i s := by
    have h : a i s ∈ F i := (ha _ hti).1 ▸ mem_range_self s
    exact not_lt.mp h.2
  refine ⟨T, R, P, hp, a, ht', hr, ?_, ?_, ?_⟩
  · intro i hti r hri
    rw [← hR _ (ht hti)] at hri
    exact hri.2
  · intro i hti
    refine ⟨?_, (ha i hti).2, hlt i hti⟩
    rw [(ha i hti).1, ← hR _ (ht hti)]
    exact (inter_union_sdiff (U i) (Iio i)).symm
  · intro B hb hB m
    exact hc P a B hB (fun i hi ↦ ⟨(ha i (hb hi)).2, hlt i (hb hi)⟩) m

end TopologyByExample.OpenProblems.Solutions.TbeOp0838

end _Consolidated_009
