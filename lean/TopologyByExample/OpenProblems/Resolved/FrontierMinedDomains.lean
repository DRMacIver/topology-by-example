/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer013
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Spaces.ChenDcpo
public import TopologyByExample.Spaces.TinyBundle010
import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.ManyChainsTop.Basic
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.SparseTwin056
public import TopologyByExample.Theorems.Consolidated.CoSober
public import TopologyByExample.Theorems.Consolidated.GeneralLayer011
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.SparseTwin051
public import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.NoetherianCountability
public import TopologyByExample.Theorems.SparseTwin056
import TopologyByExample.Spaces.ChenScott

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedDomains`

Consolidated from 35 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ChenSolutions.lean
section _Consolidated_001

/-!
# The Scott-space separations TBE-OP-4889 and TBE-OP-5123

Both witnesses use the variant of Yuxu Chen's *A non-sober core-compact
meet-continuous dcpo* formalized in the accompanying space construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/


public section

namespace TopologyByExample.OpenProblems.Solutions.ChenSolutions

open FrontierMined

/-- TBE-OP-4889: a core-compact Scott space need not be locally compact. -/
theorem op4889 : NonHausdorffFrontierScottCoreCompactNotLocallyCompact :=
  ⟨ChenDcpo, inferInstance, inferInstance, ChenDcpo.not_locallyCompactSpace,
    inferInstance, inferInstance⟩

/-- TBE-OP-5123: a core-compact Scott dcpo need not be well-filtered. -/
theorem op5123 : NonHausdorffDomainTheoryRowMUA4x004DSpaceAndNotWellFilteredAndScottAndCorH1F63BF :=
  ⟨ChenDcpo, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    ChenDcpo.not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.ChenSolutions

end
end _Consolidated_001

-- Source: RationalPowerdomain.lean
section _Consolidated_002

/-!
# The upper Vietoris hyperspace of the rationals as a Scott space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.RationalPowerdomain

open FrontierMined SmythPowerdomain

/-- Resolution of TBE-OP-5127. -/
theorem op5127 : NonHausdorffDomainTheoryRowMUA4x008ScottAndNotLocallyCompactAndNotCountabHDB031C :=
  ⟨SmythPowerdomain ℚ, inferInstance, not_countable, firstCountableTopology,
    not_locallyCompactSpace, scottTopologySpace_metric, t0Space⟩

/-- Resolution of TBE-OP-5129. -/
theorem op5129 : NonHausdorffDomainTheoryRowMUA4x010WellFilteredAndScottAndNotCoreCompactAHAA8FCF :=
  ⟨SmythPowerdomain ℚ, inferInstance, not_coreCompactSpace, not_countable,
    scottTopologySpace_metric, t0Space, wellFilteredSpace inferInstance inferInstance⟩

/-- Resolution of TBE-OP-5136. -/
theorem op5136 : NonHausdorffDomainTheoryRowMUA4x018WellFilteredAndScottAndNotLocallyCompaH8EBF62 :=
  ⟨SmythPowerdomain ℚ, inferInstance, coherentSpace, not_locallyCompactSpace,
    scottTopologySpace_metric, t0Space, wellFilteredSpace inferInstance inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.RationalPowerdomain

end
end _Consolidated_002

-- Source: TbeOp4885.lean
section _Consolidated_003

/-!
# TBE-OP-4885: a countable core-compact space without local compactness

The countable space of rational heights is T₁. Lowering the cutoff of a basic
open set gives a way-below neighbourhood, while every compact set has empty
interior. The latter follows by assigning a closed branch to each potential
compact neighbourhood and examining its trace on that branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4885

open CountableCoreExample

/-- A countable core-compact T₀ space need not be locally compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierCountableCoreCompactNotLocallyCompact :=
  ⟨Point, inferInstance, inferInstance, inferInstance, inferInstance, not_locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4885

end
end _Consolidated_003

-- Source: TbeOp4888.lean
section _Consolidated_004

/-!
# TBE-OP-4888: a core-compact T₁ space that is not locally compact

We prove `proved : NonHausdorffFrontierT1CoreCompactNotLocallyCompact`: there is a core-compact
T₁ space that is not locally compact (every neighbourhood of a point contains a compact
neighbourhood).

The witness replaces each point of the Hofmann–Lawson space `HofmannLawsonSpace` (core-compact,
not locally compact; already in the library) by countably many copies. On `X × ℕ` the basic open
sets are `π⁻¹' U \ F` for `U` open in `X` and `F` finite, where `π` is the first projection.

* Removing a single point from the whole space is a basic open set, so the space is T₁.
* Since fibres are infinite, `π (π⁻¹' U \ F) = U`; hence `π` is an open quotient map, and local
  compactness would descend along it to `X`.
* If `V ≪ U` in `X`, then `π⁻¹' V \ F ≪ π⁻¹' U \ F`: for an open cover of `π⁻¹' U \ F`, the open
  sets `A` of `X` such that some member of the cover contains all but finitely many points of
  `π⁻¹' A` cover `U`; finitely many of them cover `V`, and the finitely many points of
  `π⁻¹' V \ F` that the chosen members miss are covered one at a time.

Since every T₁ space is a monotone convergence space and a T_D space, the same witness settles
TBE-OP-4882 and TBE-OP-4884.

The construction and its formal proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked
by Claude agents and by Lean.
The agents know of no published source recording this example; it is not claimed to be
new (it may well be known).

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4888

/-- There is a core-compact T₁ space that is not locally compact: countably many copies of each
point of the Hofmann–Lawson space, with basic open sets the preimages of open sets minus finite
sets. -/
public theorem proved : FrontierMined.NonHausdorffFrontierT1CoreCompactNotLocallyCompact :=
  ⟨Copies HofmannLawsonSpace, inferInstance, inferInstance,
    not_locallyCompactSpace_copies_hofmannLawson,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4888

end _Consolidated_004

-- Source: TbeOp5122.lean
section _Consolidated_005

/-!
# TBE-OP-5122: an uncountable core-compact $d$-space that is not locally compact

We prove `proved :`
`NonHausdorffDomainTheoryRowMUA4x003DSpaceAndCoreCompactAndNotLocallyCompaHA10CBC`.
The $T_1$ core-compact non-locally-compact space `Copies HofmannLawsonSpace` from
`TopologyByExample.Spaces.T1CoreCompactCopies` is a witness: every $T_1$ space is a $d$-space
(`dSpace_of_t1Space`), and `Copies HofmannLawsonSpace` surjects onto the uncountable space
`HofmannLawsonSpace`, hence is uncountable.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5122

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- There is an uncountable core-compact $T_0$ $d$-space that is not locally compact:
`Copies HofmannLawsonSpace`. -/
public theorem proved :
    NonHausdorffDomainTheoryRowMUA4x003DSpaceAndCoreCompactAndNotLocallyCompaHA10CBC := by
  refine ⟨TbeOp4888.Copies HofmannLawsonSpace, inferInstance, inferInstance, ?_,
    dSpace_of_t1Space, TbeOp4888.not_locallyCompactSpace_copies_hofmannLawson, inferInstance⟩
  intro hcnt
  have hsurj : Function.Surjective
      (TbeOp4888.Copies.base : TbeOp4888.Copies HofmannLawsonSpace → HofmannLawsonSpace) :=
    fun x ↦ ⟨⟨x, 0⟩, rfl⟩
  exact HofmannLawsonSpace.not_countable hsurj.countable

end TopologyByExample.OpenProblems.Solutions.TbeOp5122

end _Consolidated_005

-- Source: TbeOp5125.lean
section _Consolidated_006

/-!
# TBE-OP-5125: an uncountable core-compact $T_D$ space that is not locally compact

We prove `proved :`
`NonHausdorffDomainTheoryRowMUA4x006TDAndCoreCompactAndNotLocallyCompactAnH3333A7`.
The $T_1$ core-compact non-locally-compact space `Copies HofmannLawsonSpace` from
`TopologyByExample.Spaces.T1CoreCompactCopies` is a witness: every $T_1$ space is $T_D$
(`tdSpace_of_t1Space`), and `Copies HofmannLawsonSpace` surjects onto the uncountable space
`HofmannLawsonSpace`, hence is uncountable.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5125

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- There is an uncountable core-compact $T_D$ space that is not locally compact:
`Copies HofmannLawsonSpace`. -/
public theorem proved :
    NonHausdorffDomainTheoryRowMUA4x006TDAndCoreCompactAndNotLocallyCompactAnH3333A7 := by
  refine ⟨TbeOp4888.Copies HofmannLawsonSpace, inferInstance, inferInstance, ?_,
    TbeOp4888.not_locallyCompactSpace_copies_hofmannLawson, tdSpace_of_t1Space, inferInstance⟩
  intro hcnt
  have hsurj : Function.Surjective
      (TbeOp4888.Copies.base : TbeOp4888.Copies HofmannLawsonSpace → HofmannLawsonSpace) :=
    fun x ↦ ⟨⟨x, 0⟩, rfl⟩
  exact HofmannLawsonSpace.not_countable hsurj.countable

end TopologyByExample.OpenProblems.Solutions.TbeOp5125

end _Consolidated_006

-- Source: TbeOp5126.lean
section _Consolidated_007

/-!
# TBE-OP-5126: a first-countable Scott space that is neither core-compact nor well-filtered

We prove `proved :`
`NonHausdorffDomainTheoryRowMUA4x007NotWellFilteredAndScottAndNotCoreCompaHECCBE8`.

The witness is `IntSeqUpper := ℕ → IntUpper`, the countable product of `IntUpper` (`ℤ` with its
upper-set / Alexandrov topology):
* `IntUpper` is $T_0$ and second countable (its upper rays `Ici k` form a countable basis), so the
  countable product `IntSeqUpper` is $T_0$ and second countable (hence first countable).
* Its specialisation order is the pointwise order on `ℕ → ℤ`, and its product topology coincides
  with the Scott topology of the pointwise order:
  - Every basic product-open set `{g | ∀ i ∈ F, f i ≤ g i}` is Scott-open.
  - Conversely, if a Scott-open set $U$ contains $f$ yet contains no `{g | ∀ i < k, f i ≤ g i}`,
    picking witnesses $g_k \notin U$ with $f(i) \le g_k(i)$ for $i < k$ and setting
    $h_k(n) = f(n)$ for $n < k$ and $h_k(n) = \min(f(n), \min_{j \le n} g_j(n))$ for $n \ge k$
    produces an increasing chain with least upper bound $f \in U$ and $h_k \le g_k \notin U$, a
    contradiction.
* It is not core-compact: no nonempty open set $V$ is way-below `univ`, because $V$ contains a
  cylinder constraining only finitely many coordinates, leaving some coordinate $m$ unconstrained;
  the open cover `{g | k ≤ g m}` ($k \in \mathbb{Z}$) of `univ` admits no finite subcover of $V$.
* It is not well-filtered: the principal upper sets `saturation {c m}` of the points
  `c m = (m, 0, 0, ...)` form a descending chain of compact saturated sets with empty intersection,
  yet none of them is empty.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5126

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- `ℤ` equipped with the upper-set (Alexandrov) topology. -/
@[ext]
public structure IntUpper : Type where
  /-- The underlying integer. -/
  val : ℤ

namespace IntUpper

public instance : TopologicalSpace IntUpper where
  IsOpen U := ∀ x ∈ U, ∀ y : IntUpper, x.val ≤ y.val → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hs ht x hx y hxy := ⟨hs x hx.1 y hxy, ht x hx.2 y hxy⟩
  isOpen_sUnion _ hS x hx y hxy := by
    obtain ⟨U, hUS, hxU⟩ := hx
    exact ⟨U, hUS, hS U hUS x hxU y hxy⟩

private theorem isOpen_Ici (k : ℤ) : IsOpen {x : IntUpper | k ≤ x.val} :=
  fun _ hx _ hxy ↦ le_trans hx hxy

public instance : T0Space IntUpper :=
  (t0Space_iff_inseparable IntUpper).2 fun x y hxy ↦ by
    have h1 : x.val ≤ y.val :=
      specLE_iff_forall_isOpen.1 (specLE_iff_specializes.2 hxy.symm.specializes)
        {z : IntUpper | x.val ≤ z.val} (isOpen_Ici x.val) (show x.val ≤ x.val from le_rfl)
    have h2 : y.val ≤ x.val :=
      specLE_iff_forall_isOpen.1 (specLE_iff_specializes.2 hxy.specializes)
        {z : IntUpper | y.val ≤ z.val} (isOpen_Ici y.val) (show y.val ≤ y.val from le_rfl)
    exact IntUpper.ext (le_antisymm h1 h2)

public instance : SecondCountableTopology IntUpper := by
  let ℬ : Set (Set IntUpper) := range fun k : ℤ ↦ {x : IntUpper | k ≤ x.val}
  have hbasis : IsTopologicalBasis ℬ :=
    isTopologicalBasis_of_isOpen_of_nhds
      (by rintro _ ⟨k, rfl⟩; exact isOpen_Ici k)
      (fun x U hxU hU ↦
        ⟨{y | x.val ≤ y.val}, ⟨x.val, rfl⟩, show x.val ≤ x.val from le_rfl,
          fun y hy ↦ hU x hxU y hy⟩)
  exact ⟨⟨ℬ, countable_range _, hbasis.eq_generateFrom⟩⟩

private theorem specLE_iff {x y : IntUpper} : SpecLE x y ↔ x.val ≤ y.val := by
  rw [specLE_iff_forall_isOpen]
  exact ⟨fun h ↦ h {z | x.val ≤ z.val} (isOpen_Ici x.val) (show x.val ≤ x.val from le_rfl),
    fun hxy U hU hxU ↦ hU x hxU y hxy⟩

end IntUpper

/-- The countable product `ℕ → IntUpper` with the product topology. -/
public abbrev IntSeqUpper : Type := ℕ → IntUpper

namespace IntSeqUpper

private theorem specLE_iff {f g : IntSeqUpper} : SpecLE f g ↔ ∀ n, (f n).val ≤ (g n).val := by
  rw [specLE_iff_specializes, specializes_pi]
  exact forall_congr' fun n ↦ (specLE_iff_specializes.symm).trans IntUpper.specLE_iff

private theorem isOpen_cyl (f : IntSeqUpper) (N : ℕ) :
    IsOpen {g : IntSeqUpper | ∀ i < N, (f i).val ≤ (g i).val} := by
  have hEq : {g : IntSeqUpper | ∀ i < N, (f i).val ≤ (g i).val} =
      ⋂ i ∈ Finset.range N,
        (fun g : IntSeqUpper ↦ g i) ⁻¹' {x : IntUpper | (f i).val ≤ x.val} := by
    ext g
    simp [Finset.mem_range]
  rw [hEq]
  exact isOpen_biInter_finset fun i _ ↦
    (IntUpper.isOpen_Ici (f i).val).preimage (continuous_apply i)

private theorem isOpen_coord_ge (m : ℕ) (k : ℤ) :
    IsOpen {g : IntSeqUpper | k ≤ (g m).val} := by
  have hcont : Continuous (fun g : IntSeqUpper ↦ g m) := continuous_apply m
  exact (IntUpper.isOpen_Ici k).preimage hcont

private theorem exists_cyl_of_isOpen {U : Set IntSeqUpper} (hU : IsOpen U) {f : IntSeqUpper}
    (hfU : f ∈ U) : ∃ N : ℕ, {g : IntSeqUpper | ∀ i < N, (f i).val ≤ (g i).val} ⊆ U := by
  rw [isOpen_pi_iff] at hU
  obtain ⟨I, V, hV, hIV⟩ := hU f hfU
  let N : ℕ := I.sup (fun i ↦ i + 1)
  refine ⟨N, fun g hg ↦ hIV fun i hi ↦ ?_⟩
  have hiN : i < N :=
    Nat.lt_of_lt_of_le (Nat.lt_succ_self i) (Finset.le_sup (f := fun j ↦ j + 1) hi)
  exact (hV i hi).1 (f i) (hV i hi).2 (g i) (hg i hiN)

private theorem exists_cyl_of_isScottOpenSpec {U : Set IntSeqUpper} (hU : IsScottOpenSpec U)
    {f : IntSeqUpper} (hfU : f ∈ U) :
    ∃ N : ℕ, {g : IntSeqUpper | ∀ i < N, (f i).val ≤ (g i).val} ⊆ U := by
  by_contra hno
  push Not at hno
  have hpick : ∀ k : ℕ, ∃ g : IntSeqUpper, (∀ i < k, (f i).val ≤ (g i).val) ∧ g ∉ U := fun k ↦ by
    obtain ⟨g, hg, hgU⟩ := not_subset.mp (hno k)
    exact ⟨g, hg, hgU⟩
  choose g hg_cyl hgU using hpick
  let minPrefix (n : ℕ) : ℤ :=
    (Finset.range (n + 1)).fold min (f n).val (fun j ↦ (g j n).val)
  have hmin_le_f : ∀ n : ℕ, minPrefix n ≤ (f n).val := by
    intro n
    dsimp [minPrefix]
    induction (Finset.range (n + 1)) using Finset.induction_on with
    | empty => exact le_rfl
    | @insert a s _ ih =>
      rw [Finset.fold_insert_idem]
      exact (min_le_right _ _).trans ih
  have hmin_le_g : ∀ {j n : ℕ}, j ≤ n → minPrefix n ≤ (g j n).val := by
    intro j n hjn
    have hmem : j ∈ Finset.range (n + 1) := Finset.mem_range.2 (Nat.lt_succ_of_le hjn)
    dsimp [minPrefix]
    revert hmem
    induction (Finset.range (n + 1)) using Finset.induction_on with
    | empty => intro h; exact (Finset.notMem_empty j h).elim
    | @insert a s _ ih =>
      intro hmem
      rw [Finset.fold_insert_idem]
      rcases Finset.mem_insert.1 hmem with rfl | hs
      · exact min_le_left _ _
      · exact (min_le_right _ _).trans (ih hs)
  let h : ℕ → IntSeqUpper := fun k n ↦ ⟨if n < k then (f n).val else minPrefix n⟩
  have hh_mono : ∀ {k₁ k₂ : ℕ}, k₁ ≤ k₂ → SpecLE (h k₁) (h k₂) := by
    intro k₁ k₂ hk
    rw [specLE_iff]
    intro n
    dsimp [h]
    split_ifs with h1 h2 h2
    · exact le_rfl
    · exact (h2 (lt_of_lt_of_le h1 hk)).elim
    · exact hmin_le_f n
    · exact le_rfl
  have hh_le_f : ∀ k : ℕ, SpecLE (h k) f := by
    intro k
    rw [specLE_iff]
    intro n
    dsimp [h]
    split_ifs
    · exact le_rfl
    · exact hmin_le_f n
  have hh_le_g : ∀ k : ℕ, SpecLE (h k) (g k) := by
    intro k
    rw [specLE_iff]
    intro n
    dsimp [h]
    split_ifs with hnk
    · exact hg_cyl k n hnk
    · exact hmin_le_g (Nat.le_of_not_lt hnk)
  have hf_lub : IsSpecLUB (range h) f := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨k, rfl⟩; exact hh_le_f k
    · intro u hu
      rw [specLE_iff]
      intro n
      have hle := specLE_iff.1 (hu (h (n + 1)) ⟨n + 1, rfl⟩) n
      simpa [h] using hle
  have hdir : DirectedOn SpecLE (range h) := by
    rintro _ ⟨k₁, rfl⟩ _ ⟨k₂, rfl⟩
    exact ⟨h (max k₁ k₂), ⟨max k₁ k₂, rfl⟩, hh_mono (le_max_left k₁ k₂),
      hh_mono (le_max_right k₁ k₂)⟩
  obtain ⟨_, ⟨k, rfl⟩, hkU⟩ := hU.2 (range h) ⟨h 0, 0, rfl⟩ hdir f hf_lub hfU
  exact hgU k (isSaturated_iff_forall_specLE.1 hU.1 (h k) hkU (g k) (hh_le_g k))

/-- `IntSeqUpper` carries the Scott topology of its specialisation order. -/
public instance instScottTopologySpace : ScottTopologySpace IntSeqUpper where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro hU
      refine ⟨hU.isSaturated, fun D hDne hDdir s hs hsU ↦ ?_⟩
      obtain ⟨N, hN⟩ := exists_cyl_of_isOpen hU hsU
      have hcoord : ∀ i < N, ∃ d ∈ D, (s i).val ≤ (d i).val := by
        intro i _
        by_contra hlt
        push Not at hlt
        let u : IntSeqUpper := fun j ↦ if j = i then ⟨(s i).val - 1⟩ else s j
        have hu_ub : ∀ d ∈ D, SpecLE d u := by
          intro d hd
          rw [specLE_iff]
          intro j
          by_cases hji : j = i
          · subst hji
            have hds : (d j).val < (s j).val := hlt d hd
            simp only [u, ↓reduceIte]
            omega
          · simpa [u, hji] using specLE_iff.1 (hs.1 d hd) j
        have hs_le_u := specLE_iff.1 (hs.2 u hu_ub) i
        simp [u] at hs_le_u
      have hfin : ∀ k : ℕ, k ≤ N → ∃ d ∈ D, ∀ i < k, (s i).val ≤ (d i).val := by
        intro k
        induction k with
        | zero =>
          intro _
          obtain ⟨d₀, hd₀⟩ := hDne
          exact ⟨d₀, hd₀, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
        | succ k ih =>
          intro hk
          obtain ⟨d₁, hd₁, h1⟩ := ih (Nat.le_of_succ_le hk)
          obtain ⟨d₂, hd₂, h2⟩ := hcoord k hk
          obtain ⟨d, hd, h1d, h2d⟩ := hDdir d₁ hd₁ d₂ hd₂
          refine ⟨d, hd, fun i hi ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hlt | rfl
          · exact le_trans (h1 i hlt) (specLE_iff.1 h1d i)
          · exact le_trans h2 (specLE_iff.1 h2d i)
      obtain ⟨d, hd, hds⟩ := hfin N le_rfl
      exact ⟨d, hd, hN hds⟩
    · intro hU
      rw [isOpen_iff_forall_mem_open]
      intro f hfU
      obtain ⟨N, hN⟩ := exists_cyl_of_isScottOpenSpec hU hfU
      exact ⟨{g : IntSeqUpper | ∀ i < N, (f i).val ≤ (g i).val}, hN, isOpen_cyl f N,
        fun _ _ ↦ le_rfl⟩

/-- `IntSeqUpper` is not core-compact. -/
public theorem not_coreCompactSpace : ¬CoreCompactSpace IntSeqUpper := fun hcc ↦ by
  let f₀ : IntSeqUpper := fun _ ↦ ⟨0⟩
  obtain ⟨V, hVopen, hf₀V, _, hVwb⟩ := hcc.exists_wayBelowOpen univ isOpen_univ f₀ trivial
  obtain ⟨N, hNV⟩ := exists_cyl_of_isOpen hVopen hf₀V
  let 𝒰 : Set (Set IntSeqUpper) := range fun k : ℤ ↦ {g : IntSeqUpper | k ≤ (g N).val}
  have h𝒰open : ∀ W ∈ 𝒰, IsOpen W := by
    rintro _ ⟨k, rfl⟩
    exact isOpen_coord_ge N k
  have hcov : (univ : Set IntSeqUpper) ⊆ ⋃₀ 𝒰 := fun g _ ↦
    mem_sUnion.2 ⟨{h | (g N).val ≤ (h N).val}, ⟨(g N).val, rfl⟩,
      show (g N).val ≤ (g N).val from le_rfl⟩
  obtain ⟨ℱ, hℱsub, hℱfin, hVcov⟩ := hVwb 𝒰 h𝒰open hcov
  classical
  have hpick : ∀ W : ℱ, ∃ k : ℤ, {g : IntSeqUpper | k ≤ (g N).val} = W.val := fun W ↦
    hℱsub W.property
  choose idx hidx using hpick
  let K : Finset ℤ := hℱfin.toFinset.attach.image
    fun W ↦ idx ⟨W.val, hℱfin.mem_toFinset.1 W.property⟩
  let m : ℤ := if hK : K.Nonempty then K.min' hK - 1 else 0
  let g : IntSeqUpper := fun i ↦ if i = N then ⟨m⟩ else f₀ i
  have hgV : g ∈ V := hNV fun i hi ↦ by
    have hne : i ≠ N := ne_of_lt hi
    simp [g, hne]
  obtain ⟨W, hWℱ, hgW⟩ := mem_sUnion.1 (hVcov hgV)
  have hmemK : idx ⟨W, hWℱ⟩ ∈ K :=
    Finset.mem_image.2 ⟨⟨W, hℱfin.mem_toFinset.2 hWℱ⟩, Finset.mem_attach _ _, rfl⟩
  have hKne : K.Nonempty := ⟨idx ⟨W, hWℱ⟩, hmemK⟩
  have hle : idx ⟨W, hWℱ⟩ ≤ (g N).val := by
    have : g ∈ {h : IntSeqUpper | idx ⟨W, hWℱ⟩ ≤ (h N).val} := by
      rwa [hidx ⟨W, hWℱ⟩]
    exact this
  have hm_eq : (g N).val = K.min' hKne - 1 := by simp [g, m, hKne]
  have hmin_le : K.min' hKne ≤ idx ⟨W, hWℱ⟩ := Finset.min'_le K _ hmemK
  omega

/-- `IntSeqUpper` is not well-filtered. -/
public theorem not_wellFilteredSpace : ¬WellFilteredSpace IntSeqUpper := fun hwf ↦ by
  let c : ℕ → IntSeqUpper := fun m i ↦ if i = 0 then ⟨(m : ℤ)⟩ else ⟨0⟩
  let K : ℕ → Set IntSeqUpper := fun m ↦ saturation ({c m} : Set IntSeqUpper)
  let 𝒦 : Set (Set IntSeqUpper) := range K
  have hKanti : Antitone K := fun m n hmn g hg ↦ by
    dsimp only [K] at hg ⊢
    rw [saturation_singleton_eq] at hg ⊢
    refine (specLE_iff.2 fun i ↦ ?_).trans hg
    by_cases hi : i = 0
    · subst hi; simpa [c] using Int.ofNat_le.2 hmn
    · simp [c, hi]
  have hdir : DirectedOn (· ⊇ ·) 𝒦 := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨K (max m n), ⟨max m n, rfl⟩, hKanti (le_max_left m n), hKanti (le_max_right m n)⟩
  have hprop : ∀ C ∈ 𝒦, IsCompact C ∧ IsSaturated C := by
    rintro _ ⟨m, rfl⟩
    exact ⟨isCompact_saturation_singleton (c m), isSaturated_saturation {c m}⟩
  have hinter : ⋂₀ 𝒦 ⊆ ∅ := by
    intro g hg
    have hall : ∀ m : ℕ, (m : ℤ) ≤ (g 0).val := fun m ↦ by
      have hgm : g ∈ K m := hg (K m) ⟨m, rfl⟩
      dsimp only [K] at hgm
      rw [saturation_singleton_eq] at hgm
      simpa [c] using specLE_iff.1 hgm 0
    have h1 := hall ((g 0).val.toNat + 1)
    omega
  obtain ⟨_, ⟨m, rfl⟩, hmEmpty⟩ :=
    hwf.exists_subset_of_sInter_subset 𝒦 ⟨K 0, 0, rfl⟩ hdir hprop ∅ isOpen_empty hinter
  exact hmEmpty (mem_saturation_singleton (c m))

end IntSeqUpper

/-- TBE-OP-5126: there is a first-countable $T_0$ Scott space that is neither core-compact nor
well-filtered. -/
public theorem proved :
    NonHausdorffDomainTheoryRowMUA4x007NotWellFilteredAndScottAndNotCoreCompaHECCBE8 :=
  ⟨IntSeqUpper, inferInstance, IntSeqUpper.not_coreCompactSpace, inferInstance, inferInstance,
    inferInstance, IntSeqUpper.not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5126

end _Consolidated_007

-- Source: TbeOp5131.lean
section _Consolidated_008

/-!
# TBE-OP-5131: a countable well-filtered Scott $T_0$ space that is not core-compact

The statement asks for a countable well-filtered $T_0$ space carrying the Scott topology of its
specialisation order that is not core-compact. The answer is yes: take the poset
`ManyChainsTop := Option (ℕ × ℕ)` consisting of countably many disjoint ascending chains
`{m} × ℕ` below a common top element `top`, equipped with its Scott topology (upward-closed sets
that, when containing `top`, meet every chain). Every compact set meets only finitely many chains,
so for any open neighbourhood `U` of `top` and compact `K₀`, `K₀ \ U` is finite, yielding
well-filteredness; yet no open neighbourhood `V` of `top` is way-below `univ`, refuting
core-compactness. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5131

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5131: `ManyChainsTop` is a countable well-filtered Scott $T_0$ space that is not
core-compact. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x013WellFilteredAndScottAndNotCoreCompactAH99D4CB :=
  ⟨ManyChainsTop, inferInstance,
    ManyChainsTop.not_coreCompactSpace,
    inferInstance,
    ManyChainsTop.scottTopologySpace,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5131

end
end _Consolidated_008

-- Source: TbeOp5132.lean
section _Consolidated_009

/-!
# TBE-OP-5132: a core-compact $d$-space that is neither locally compact nor $T_D$

We prove `proved :`
`NonHausdorffDomainTheoryRowMUA4x014NotTDAndDSpaceAndCoreCompactAndNotLocaHF31EFB`.
The disjoint sum `Copies HofmannLawsonSpace ⊕ NatTopScottSpace` is a witness:
* Both summands are core-compact $T_0$ $d$-spaces, and these properties transfer across sums.
* `Copies HofmannLawsonSpace` fails to be locally compact, so the sum is not locally compact.
* `NatTopScottSpace` fails to be $T_D$, so the sum is not $T_D$.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5132

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- There is a core-compact $T_0$ $d$-space that is neither locally compact nor $T_D$:
`Copies HofmannLawsonSpace ⊕ NatTopScottSpace`. -/
public theorem proved :
    NonHausdorffDomainTheoryRowMUA4x014NotTDAndDSpaceAndCoreCompactAndNotLocaHF31EFB := by
  refine ⟨TbeOp4888.Copies HofmannLawsonSpace ⊕ NatTopScottSpace, inferInstance, ?_, ?_, ?_, ?_,
    inferInstance⟩
  · exact coreCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  · exact dSpace_sum_iff.2 ⟨dSpace_of_t1Space, inferInstance⟩
  · exact fun h ↦ TbeOp4888.not_locallyCompactSpace_copies_hofmannLawson
      (locallyCompactSpace_sum_iff.1 h).1
  · exact fun h ↦ NatTopScottSpace.not_tdSpace (tdSpace_sum_iff.1 h).2

end TopologyByExample.OpenProblems.Solutions.TbeOp5132

end _Consolidated_009

-- Source: TbeOp5133.lean
section _Consolidated_010

/-!
# TBE-OP-5133: a core-compact $T_D$ space that is neither locally compact nor $T_1$

We prove `proved :`
`NonHausdorffDomainTheoryRowMUA4x015TDAndNotT1AndCoreCompactAndNotLocallyCompact`.
The disjoint sum `Copies HofmannLawsonSpace ⊕ NatUpperSpace` is a witness:
* Both summands are core-compact $T_D$ $T_0$ spaces, and these properties transfer across sums.
* `Copies HofmannLawsonSpace` fails to be locally compact, so the sum is not locally compact.
* `NatUpperSpace` fails to be $T_1$ and embeds into the sum, so the sum is not $T_1$.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5133

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- There is a core-compact $T_D$ $T_0$ space that is neither locally compact nor $T_1$:
`Copies HofmannLawsonSpace ⊕ NatUpperSpace`. -/
public theorem proved :
    NonHausdorffDomainTheoryRowMUA4x015TDAndNotT1AndCoreCompactAndNotLocallyCompact := by
  refine ⟨TbeOp4888.Copies HofmannLawsonSpace ⊕ NatUpperSpace, inferInstance, ?_, ?_, ?_,
    inferInstance, ?_⟩
  · exact coreCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  · exact fun h ↦ TbeOp4888.not_locallyCompactSpace_copies_hofmannLawson
      (locallyCompactSpace_sum_iff.1 h).1
  · exact tdSpace_sum_iff.2 ⟨tdSpace_of_t1Space, inferInstance⟩
  · intro h
    have hinr : Topology.IsEmbedding
        (Sum.inr : NatUpperSpace → TbeOp4888.Copies HofmannLawsonSpace ⊕ NatUpperSpace) :=
      Topology.IsOpenEmbedding.inr.isEmbedding
    exact NatUpperSpace.not_t1Space hinr.t1Space

end TopologyByExample.OpenProblems.Solutions.TbeOp5133

end _Consolidated_010

-- Source: TbeOp5137.lean
section _Consolidated_011

/-!
# The uncountable Johnstone dcpo witnesses TBE-OP-5137

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5137

open FrontierMined OpenProblemFrontierSpaces
open OpenProblemFrontierSpaces.UncountableJohnstoneDcpo

/-- Resolution of TBE-OP-5137. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x019WellFilteredAndScottAndNotLocallyCompaH5762F4 := by
  have := t0Space
  have := wellFilteredSpace
  exact ⟨UncountableJohnstoneDcpo, inferInstance, not_coherentSpace,
    fun _ ↦ not_soberSpace soberSpace_of_wellFiltered_of_locallyCompact,
    scottTopologySpace, t0Space, wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5137

end
end _Consolidated_011

-- Source: TbeOp5139.lean
section _Consolidated_012

/-!
# TBE-OP-5139: every countable core-compact Scott space is second countable (hence first countable)

We prove `disproved :`
`¬NonHausdorffDomainTheoryRowMUA4x021ScottAndCoreCompactAndCountableAndNotFHB176F0`
by showing `secondCountableTopology_of_countable_of_coreCompact_of_scott`: every countable
core-compact space carrying the Scott topology of its specialisation preorder has a countable basis
of sets `interior (saturation (F : Set X))` indexed by finite subsets `F : Finset X` (hence is
second countable, first countable, and locally compact).

The key lemma `exists_finset_saturation_of_wayBelowOpen` proves that whenever `V ≪ U` are open
sets in a countable Scott space, there is a finite subset `F ⊆ U` with `V ⊆ saturation F`:
1. If not, enumerate the countable nonempty open set `U = {u₀, u₁, …}` and pick
   `yₙ ∈ V \ saturation {u₀, …, uₙ}` for each `n`.
2. Let `Eₙ = {z | ∃ k ≥ n, SpecLE z yₖ}` and `Wₙ = U \ Eₙ`.
3. Each `Wₙ` is Scott-open: it is clearly saturated, and if a nonempty directed set `D` has
   specialisation least upper bound `s ∈ Wₙ` while missing `Wₙ`, then `D` meets `U` at some `uⱼ`,
   every `d ∈ D` above `uⱼ` lies in `Eₙ` and can only lie below `yₖ` with `n ≤ k < j`, so
   directedness gives a single `k₀ ∈ [n, j)` with `y_{k₀}` an upper bound of `D`, forcing
   `s ≤ y_{k₀}` and `s ∈ Eₙ`, contradiction.
4. The increasing Scott-open sets `Wₙ` cover `U` (since `uₘ ∉ E_{m+1}`), so `V ≪ U` gives `V ⊆ Wₙ`
   for some `N`, contradicting `y_N ∈ V ∩ E_N`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5139

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5139: no countable core-compact Scott space fails to be first countable. -/
public theorem disproved :
    ¬NonHausdorffDomainTheoryRowMUA4x021ScottAndCoreCompactAndCountableAndNotFHB176F0 := by
  rintro ⟨X, t, hcc, hcnt, hnotfc, hscott, _⟩
  have : SecondCountableTopology X := secondCountableTopology_of_countable_of_coreCompact_of_scott
  exact hnotfc inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5139

end _Consolidated_012

-- Source: TbeOp5145.lean
section _Consolidated_013

/-!
# TBE-OP-5145: no first-countable well-filtered coherent $T_1$ space fails to be KC

The statement asks for a first-countable $T_1$ space that is well-filtered and coherent but not a
KC-space. No such space exists. If a compact set $K$ were not closed, first countability would give
a sequence $u_n$ in $K$ converging to a point $x$ outside $K$; by $T_1$ each point other than $x$
occurs only finitely often in the sequence. Each tail $\{u_n : n \ge N\}$ is the intersection of $K$
with the compact set formed by the tail and its limit, hence compact by coherence (all sets are
saturated in a $T_1$ space). These tails form a filtered family of compact saturated sets with empty
intersection, so well-filteredness would make one of them empty, which is absurd. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5145

open TopologyByExample TopologyByExample.OpenProblems
open Set Filter Topology

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5145: every first-countable well-filtered coherent $T_1$ space is a KC-space, so the row
is empty. -/
theorem disproved :
    ¬NonHausdorffDomainTheoryRowMUA5x027T1AndNotKcSpaceAndWellFilteredAndCoherHE40CF9 :=
  fun ⟨_, _, _, _, hkc, _, _, _⟩ ↦ hkc kcSpace_of_t1_wellFiltered_coherent_firstCountable

end TopologyByExample.OpenProblems.Solutions.TbeOp5145

end
end _Consolidated_013

-- Source: TbeOp5147.lean
section _Consolidated_014

/-!
# TBE-OP-5147: every Noetherian first-countable $d$-space is countable

We prove `disproved :`
`¬NonHausdorffDomainTheoryRowMUA4x030DSpaceAndNoetherianAndNotCountableAndFH1AA3FF`
by showing `countable_of_noetherian_of_dSpace_of_firstCountable`: every Noetherian first-countable
$d$-space is countable.

Suppose for contradiction that $X$ is an uncountable Noetherian first-countable $d$-space.
1. Since $X$ is Noetherian, the closed subsets of $X$ satisfy the descending chain condition, so
   there is a minimal uncountable closed subset $F \subseteq X$.
2. For any countable subset $C \subseteq F$, each $x \in C$ has a countable open neighbourhood
   basis `(U_{x,n})` ($n \in \mathbb{N}$). Each $F \setminus U_{x,n}$ is a proper closed subset of
   $F$, hence countable by minimality of $F$. Thus
   $C \cup \bigcup_{x \in C, n} (F \setminus U_{x,n})$ is countable, so there exists $y \in F$
   strictly above every $x \in C$ in the specialisation order.
3. By well-founded recursion along `OmegaOne`, we obtain a strictly increasing $\omega_1$-chain
   $f : \omega_1 \to F$ under the specialisation order.
4. Its range $D$ is nonempty and directed, so since $X$ is a $d$-space, $D$ has a specialisation
   least upper bound $s \in \overline{D}$.
5. By first countability at $s$, take a countable open neighbourhood basis `(V_n)`
   ($n \in \mathbb{N}$) of $s$. Each $V_n$ meets $D$ at some $f(\alpha_n)$. Since `OmegaOne`
   has uncountable cofinality, pick $\alpha$ bounding all $\alpha_n$ above, and pick
   $\gamma > \alpha$. Then $f(\alpha) \in V_n$ for every $n$, whence `SpecLE s (f α)`,
   contradicting `SpecLE (f α) (f γ)` with `f α ≠ f γ` and `SpecLE (f γ) s`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5147

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5147: no uncountable Noetherian first-countable $T_0$ $d$-space exists. -/
public theorem disproved :
    ¬NonHausdorffDomainTheoryRowMUA4x030DSpaceAndNoetherianAndNotCountableAndFH1AA3FF :=
  fun ⟨_, _, hunc, _, _, _, _⟩ ↦ hunc countable_of_noetherian_of_dSpace_of_firstCountable

end TopologyByExample.OpenProblems.Solutions.TbeOp5147

end _Consolidated_014

-- Source: TbeOp4893.lean
section _Consolidated_015

/-!
# TBE-OP-4893: a compact KC space that is not sober

We prove `proved : NonHausdorffFrontierCompactKCNotSober`. The witness is van Douwen's countably
infinite compact `T₁` space `TopologyByExample.VanDouwen.Space`, in which any two nonempty open
sets meet; it is KC by `CoSober.VanDouwen.kcSpace`. The whole space is then a nonempty irreducible
closed set, and since singletons are closed and the space is infinite, it is not the closure of any
point, so the space is not sober.

The proof, applied to the library's van Douwen space, was written by OpenAI's Codex (GPT-6.2
Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4893

open Set

/-- Van Douwen's compact KC space realizes the non-sober profile of TBE-OP-4893. -/
theorem proved : FrontierMined.NonHausdorffFrontierCompactKCNotSober := by
  let d := MADSlicing.labelledFamily
  let X := TopologyByExample.VanDouwen.Space d
  refine ⟨X, inferInstance, inferInstance, CoSober.VanDouwen.kcSpace d, ?_, inferInstance⟩
  intro hs
  let : SoberSpace X := hs
  let : IrreducibleSpace X := { toNonempty := inferInstance }
  exact singleton_ne_univ (genericPoint X) (by simpa using genericPoint_closure X)

end TopologyByExample.OpenProblems.Solutions.TbeOp4893

end
end _Consolidated_015

-- Source: TbeOp5128.lean
section _Consolidated_016

/-!
# TBE-OP-5128: a first-countable Baire $T_1$ space that is not well-filtered

The statement asks for a first-countable Baire $T_1$ space that is not well-filtered. The answer is
yes: `DenseIsolatedCofinite`: two copies of the natural numbers, where a set is open when it lies in
the first copy or has finite complement. It is countable, $T_1$ and second countable; the first copy
is a dense set of isolated points, so every dense open set contains it and the space is Baire; and
the tails of the second copy are compact (each contains a point whose open neighbourhoods are
cofinite), form a filtered family and have empty intersection, so the space is not well-filtered. A
short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5128

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5128: there is a first-countable Baire $T_1$ space that is not well-filtered. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x009T1AndNotWellFilteredAndFirstCountableAndBaire :=
  ⟨DenseIsolatedCofinite, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    DenseIsolatedCofinite.not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5128

end
end _Consolidated_016

-- Source: TbeOp5134.lean
section _Consolidated_017

/-!
# TBE-OP-5134: a compact first-countable $T_1$ space that is not core-compact

The statement asks for a compact first-countable $T_1$ space that is not core-compact. The answer is
yes: `RatCofinitePoint` is the rationals with one extra point whose open neighbourhoods are the
cofinite sets containing it. It is $T_1$, compact (an open set containing the extra point has finite
complement) and second countable. The rationals form an open subspace whose open sets are open in
the whole space, so core-compactness of the whole space would make the rationals core-compact, hence
locally compact since they are Hausdorff, which they are not. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5134

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5134: there is a compact first-countable $T_1$ space that is not core-compact. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x016T1AndNotCoreCompactAndCompactAndFirstCH27F3F3 :=
  ⟨RatCofinitePoint, inferInstance, inferInstance, RatCofinitePoint.not_coreCompactSpace,
    inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5134

end
end _Consolidated_017

-- Source: TbeOp5135.lean
section _Consolidated_018

/-!
# TBE-OP-5135: a compact first-countable $T_1$ space that is not locally compact

The statement asks for a compact first-countable $T_1$ space that is not locally compact. The answer
is yes: `RatCofinitePoint` is the rationals with one extra point whose open neighbourhoods are the
cofinite sets containing it. It is $T_1$, compact (an open set containing the extra point has finite
complement) and second countable. It is not even core-compact: core-compactness would pass to the
open subspace of rationals, which would then be locally compact since it is Hausdorff. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5135

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5135: there is a compact first-countable $T_1$ space that is not locally compact. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x017T1AndCompactAndNotLocallyCompactAndFirHDAE1EB :=
  ⟨RatCofinitePoint, inferInstance, inferInstance, inferInstance,
    RatCofinitePoint.not_locallyCompactSpace, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5135

end
end _Consolidated_018

-- Source: TbeOp5138.lean
section _Consolidated_019

/-!
# TBE-OP-5138: a countable Baire $T_1$ space that is not sober

The statement asks for a countable Baire $T_1$ space that is not sober. The answer is yes:
`DenseIsolatedCofinite`: two copies of the natural numbers, where a set is open when it lies in the
first copy or has finite complement. It is countable, $T_1$ and second countable; the first copy is
a dense set of isolated points, so every dense open set contains it and the space is Baire; and the
tails of the second copy are compact (each contains a point whose open neighbourhoods are cofinite),
form a filtered family and have empty intersection, so the space is not well-filtered; since sober
spaces are well-filtered, it is not sober. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5138

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-- TBE-OP-5138: there is a countable Baire $T_1$ space that is not sober. -/
theorem proved :
    FrontierMined.NonHausdorffDomainTheoryRowMUA4x020T1AndNotSoberAndCountableAndBaire :=
  ⟨DenseIsolatedCofinite, inferInstance, inferInstance, inferInstance,
    DenseIsolatedCofinite.not_soberSpace, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5138

end
end _Consolidated_019

-- Source: TbeOp5142.lean
section _Consolidated_020

/-!
# TBE-OP-5142: a compact well-filtered $T_1$ space that is not sober

The statement asks for a compact well-filtered $T_1$ space that is not sober. The answer is yes:
`RealCocountableCofinitePoint` is the reals with the co-countable topology together with one extra
point whose open neighbourhoods are the cofinite sets containing it. It is $T_1$ and compact. A
compact set missing the extra point is finite, so every filtered family of compact sets contains a
member $K_0$ with $K_0 \setminus U$ finite for any open $U$ containing the intersection (either some
member misses the extra point, or the extra point lies in $U$, whose complement is then finite);
removing the finitely many points of $K_0 \setminus U$ one at a time using directedness gives a
member inside $U$, so the space is well-filtered. Any two nonempty open sets meet the reals in
co-countable sets and so intersect, so the space is irreducible, but by $T_1$ it is not the closure
of a point; hence it is not sober. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5142

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-- TBE-OP-5142: there is a compact well-filtered $T_1$ space that is not sober. -/
theorem proved :
    FrontierMined.NonHausdorffDomainTheoryRowMUA4x024T1AndWellFilteredAndNotSoberAndCompact :=
  ⟨RealCocountableCofinitePoint, inferInstance, inferInstance,
    RealCocountableCofinitePoint.not_soberSpace, inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5142

end
end _Consolidated_020

-- Source: TbeOp5144.lean
section _Consolidated_021

/-!
# TBE-OP-5144: a countable Baire $T_1$ space that is not well-filtered

The statement asks for a countable Baire $T_1$ space that is not well-filtered. The answer is yes:
`DenseIsolatedCofinite`: two copies of the natural numbers, where a set is open when it lies in the
first copy or has finite complement. It is countable, $T_1$ and second countable; the first copy is
a dense set of isolated points, so every dense open set contains it and the space is Baire; and the
tails of the second copy are compact (each contains a point whose open neighbourhoods are cofinite),
form a filtered family and have empty intersection, so the space is not well-filtered. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5144

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-- TBE-OP-5144: there is a countable Baire $T_1$ space that is not well-filtered. -/
theorem proved :
    FrontierMined.NonHausdorffDomainTheoryRowMUA4x026T1AndNotWellFilteredAndCountableAndBaire :=
  ⟨DenseIsolatedCofinite, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    DenseIsolatedCofinite.not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5144

end
end _Consolidated_021

-- Source: TbeOp5150.lean
section _Consolidated_022

/-!
# TBE-OP-5150: a countable Baire KC-space that is not sober

The statement asks for a countable Baire $T_0$ space in which every compact set is closed but which
is not sober. The answer is yes: `UltraDenseIsolated` is two copies of the natural numbers, where a
set meeting the second copy is open exactly when its traces on both copies belong to a fixed free
ultrafilter. It is countable and $T_1$; the first copy is a dense set of isolated points, so the
space is Baire; a compact set has finite traces on both copies (an infinite trace contains an
infinite set outside the ultrafilter, and removing all but one of its points gives an open cover
with no finite subcover), so compact sets are finite and hence closed; and the second copy is closed
and irreducible (any two open sets meeting it have traces in the ultrafilter) but, by $T_1$, is not
the closure of a point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5150

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-- TBE-OP-5150: there is a countable Baire KC-space that is not sober. -/
theorem proved :
    FrontierMined.NonHausdorffDomainTheoryRowMUA4x034KcSpaceAndNotSoberAndCountableAndBaire :=
  ⟨UltraDenseIsolated, inferInstance, inferInstance, inferInstance, inferInstance,
    UltraDenseIsolated.not_soberSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5150

end
end _Consolidated_022

-- Source: TbeOp5120.lean
section _Consolidated_023

/-!
# TBE-OP-5120: a countable core-compact $T_0$ space that is neither a $C$-space nor prespectral

The statement asks for a countable $T_0$ core-compact space that is not a $C$-space and does not
have a basis of compact open sets. The answer is yes: take the product of the rationals with the
upper topology `Topology.WithUpper ℚ` and the one-point compactification `OnePoint ℕ`. Both factors
are countable, $T_0$, and locally compact, so the product is countable, $T_0$, locally compact, and
hence core-compact; `Topology.WithUpper ℚ` has no nonempty compact open set, so the product is not
prespectral; and `OnePoint ℕ` is not a $C$-space (its point at infinity is not isolated), so
neither is the product. A short argument from the library's product transfers; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5120

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5120: `Topology.WithUpper ℚ × OnePoint ℕ` is a countable core-compact $T_0$ space that
is neither a $C$-space nor prespectral. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x001NotCSpaceAndCoreCompactAndNotCompactOpHB310F8 :=
  haveI : LocallyCompactSpace UpperRat := UpperRat.locallyCompactSpace
  haveI : LocallyCompactSpace (UpperRat × OnePoint ℕ) :=
    locallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  haveI : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  ⟨UpperRat × OnePoint ℕ, inferInstance,
    fun h ↦ onePointNat_not_cSpace (cSpace_prod_iff.1 h).2,
    fun h ↦ UpperRat.not_prespectralSpace (prespectralSpace_prod_iff.1 h).1,
    coreCompactSpace_of_locallyCompactSpace,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5120

end
end _Consolidated_023

-- Source: TbeOp5121.lean
section _Consolidated_024

/-!
# TBE-OP-5121: a countable locally compact $T_0$ space that is neither a $C$-space nor prespectral

The statement asks for a countable $T_0$ locally compact space that is not a $C$-space and does
not have a basis of compact open sets. The answer is yes: take the product of the rationals with
the upper topology `Topology.WithUpper ℚ` and `OnePoint ℕ`. Both factors are countable, $T_0$, and
locally compact; `Topology.WithUpper ℚ` is not prespectral and `OnePoint ℕ` is not a $C$-space,
and both properties reflect to factors. A short argument from the library's product transfers; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5121

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5121: `Topology.WithUpper ℚ × OnePoint ℕ` is a countable locally compact $T_0$ space
that is neither a $C$-space nor prespectral. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x002NotCSpaceAndLocallyCompactAndNotCompacHA6B520 :=
  haveI : LocallyCompactSpace UpperRat := UpperRat.locallyCompactSpace
  haveI : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  ⟨UpperRat × OnePoint ℕ, inferInstance,
    fun h ↦ onePointNat_not_cSpace (cSpace_prod_iff.1 h).2,
    fun h ↦ UpperRat.not_prespectralSpace (prespectralSpace_prod_iff.1 h).1,
    inferInstance,
    locallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5121

end
end _Consolidated_024

-- Source: TbeOp5130.lean
section _Consolidated_025

/-!
# TBE-OP-5130: a countable first-countable Scott $T_0$ space that is not prespectral

The statement asks for a countable first-countable $T_0$ space carrying the Scott topology of its
specialisation order that does not have a basis of compact open sets. The answer is yes: the
rationals with the upper topology `Topology.WithUpper ℚ` are countable, $T_0$, first countable,
and carry the Scott topology of `≤`, while no nonempty open set is compact because every open set
is covered by its strictly smaller open rays with no finite subcover. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5130

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5130: `Topology.WithUpper ℚ` is a countable first-countable Scott $T_0$ space that is
not prespectral. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x012ScottAndNotCompactOpenBasisAndCountablHEE2630 :=
  ⟨UpperRat, inferInstance,
    UpperRat.not_prespectralSpace,
    inferInstance,
    UpperRat.firstCountableTopology,
    UpperRat.scottTopologySpace,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5130

end
end _Consolidated_025

-- Source: TbeOp5141.lean
section _Consolidated_026

/-!
# TBE-OP-5141: a countable core-compact $T_0$ space that is neither Scott nor prespectral

The statement asks for a countable core-compact $T_0$ space that neither carries the Scott
topology of its specialisation order nor has a basis of compact open sets. The answer is yes: take
`Topology.WithUpper ℚ × OnePoint ℕ`. Both factors are countable, $T_0$, and locally compact, so
the product is core-compact; `Topology.WithUpper ℚ` is not prespectral and `OnePoint ℕ` is not
Scott (its point at infinity is Scott-open but not open), and both properties reflect to factors.
A short argument from the library's product transfers; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5141

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5141: `Topology.WithUpper ℚ × OnePoint ℕ` is a countable core-compact $T_0$ space that
is neither Scott nor prespectral. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x023NotScottAndCoreCompactAndNotCompactOpeHF5C9BF :=
  haveI : LocallyCompactSpace UpperRat := UpperRat.locallyCompactSpace
  haveI : LocallyCompactSpace (UpperRat × OnePoint ℕ) :=
    locallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  haveI : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  ⟨UpperRat × OnePoint ℕ, inferInstance,
    fun h ↦ UpperRat.not_prespectralSpace (prespectralSpace_prod_iff.1 h).1,
    coreCompactSpace_of_locallyCompactSpace,
    inferInstance,
    fun _ ↦ onePointNat_not_scottTopologySpace
      (scottTopologySpace_of_prod_right (X := UpperRat) (Y := OnePoint ℕ)),
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5141

end
end _Consolidated_026

-- Source: TbeOp5143.lean
section _Consolidated_027

/-!
# TBE-OP-5143: a countable non-compact $C$-space ($T_0$) that is not a $B$-space

The statement asks for a countable non-compact $T_0$ $C$-space that is not a $B$-space. The answer
is yes: the rationals with the upper topology `Topology.WithUpper ℚ` are countable and $T_0$, form
a $C$-space (every `x` in an open set lies in `Ioi y ⊆ Ici y` for some smaller `y` in the set),
are not a $B$-space (no principal upper set `Ici y` is open), and are not compact (the open rays
`Ioi q` have no finite subcover). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5143

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5143: `Topology.WithUpper ℚ` is a countable non-compact $T_0$ $C$-space that is not a
$B$-space. -/
theorem proved :
  FrontierMined.NonHausdorffDomainTheoryRowMUA4x025NotBSpaceAndCSpaceAndNotCompactAndCountable :=
  ⟨UpperRat, inferInstance,
    UpperRat.not_bSpace,
    UpperRat.cSpace,
    UpperRat.not_compactSpace,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5143

end
end _Consolidated_027

-- Source: TbeOp5146.lean
section _Consolidated_028

/-!
# TBE-OP-5146: a countable non-coherent $T_0$ $C$-space that is not a $B$-space

The statement asks for a countable $T_0$ $C$-space that is neither a $B$-space nor coherent. The
answer is yes: take the product of `Topology.WithUpper ℚ` and `NonCoherentAlexandrovSpace`. Both
factors are countable $T_0$ $C$-spaces, so their product is a countable $T_0$ $C$-space; the first
factor is not a $B$-space and the second factor is not coherent, and both properties reflect to
factors. A short argument from the library's product transfers; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5146

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5146: `Topology.WithUpper ℚ × NonCoherentAlexandrovSpace` is a countable non-coherent
$T_0$ $C$-space that is not a $B$-space. -/
theorem proved :
  FrontierMined.NonHausdorffDomainTheoryRowMUA4x029NotBSpaceAndCSpaceAndNotCoherentAndCountable :=
  haveI : CSpace UpperRat := UpperRat.cSpace
  ⟨UpperRat × NonCoherentAlexandrovSpace, inferInstance,
    fun h ↦ UpperRat.not_bSpace (bSpace_prod_iff.1 h).1,
    cSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ NonCoherentAlexandrovSpace.not_coherentSpace
      (coherentSpace_of_prod_right (X := UpperRat) (Y := NonCoherentAlexandrovSpace)),
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5146

end
end _Consolidated_028

-- Source: TbeOp5148.lean
section _Consolidated_029

/-!
# TBE-OP-5148: a countable non-Baire $T_0$ $C$-space that is not a $B$-space

The statement asks for a countable non-Baire $T_0$ $C$-space that is not a $B$-space. The answer
is yes: the rationals with the upper topology `Topology.WithUpper ℚ` are countable and $T_0$, form
a $C$-space that is not a $B$-space, and fail the Baire property because the dense open rays
`Ioi (n : ℚ)` have empty intersection. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5148

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5148: `Topology.WithUpper ℚ` is a countable non-Baire $T_0$ $C$-space that is not a
$B$-space. -/
theorem proved :
  FrontierMined.NonHausdorffDomainTheoryRowMUA4x031NotBSpaceAndCSpaceAndCountableAndNotBaire :=
  ⟨UpperRat, inferInstance,
    UpperRat.not_bSpace,
    UpperRat.not_baireSpace,
    UpperRat.cSpace,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5148

end
end _Consolidated_029

-- Source: TbeOp5149.lean
section _Consolidated_030

/-!
# TBE-OP-5149: a countable Baire $T_0$ $C$-space that is not a $B$-space

The statement asks for a countable Baire $T_0$ $C$-space that is not a $B$-space. The answer is
yes: take the closed extension `ClosedExtension (Topology.WithUpper ℚ)`, which adjoins a top
point lying in every nonempty open set. By the library's closed-extension transfer theorems it is
Baire, countable, $T_0$, and a $C$-space, while remaining not a $B$-space. A short argument from
the library's closed-extension transfers; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5149

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5149: `ClosedExtension (Topology.WithUpper ℚ)` is a countable Baire $T_0$ $C$-space
that is not a $B$-space. -/
theorem proved :
  FrontierMined.NonHausdorffDomainTheoryRowMUA4x032NotBSpaceAndCSpaceAndCountableAndBaire :=
  haveI : CSpace UpperRat := UpperRat.cSpace
  ⟨ClosedExtension UpperRat, inferInstance,
    fun h ↦ UpperRat.not_bSpace (ClosedExtension.bSpace_iff.1 h),
    ClosedExtension.baireSpace,
    ClosedExtension.cSpace_iff.2 inferInstance,
    ClosedExtension.countable_iff.2 inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5149

end
end _Consolidated_030

-- Source: TbeOp4882.lean
section _Consolidated_031

/-!
# TBE-OP-4882: a core-compact d-space that is not locally compact

We prove `proved : NonHausdorffFrontierDSpaceCoreCompactNotLocallyCompact`. The core-compact T₁
space that is not locally compact from TBE-OP-4888 (`TbeOp4888.proved`) is a witness: in a T₁
space the specialisation order is equality, so every nonempty directed set is a singleton and
the space is a monotone convergence space (`dSpace_of_t1Space`).

The construction and proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4882

/-- There is a core-compact monotone convergence space that is not locally compact: the T₁
witness of `TbeOp4888.proved`. -/
public theorem proved : FrontierMined.NonHausdorffFrontierDSpaceCoreCompactNotLocallyCompact := by
  obtain ⟨X, t, hCore, hLoc, h₀, h₁⟩ := TbeOp4888.proved
  exact ⟨X, t, h₀, dSpace_of_t1Space, hCore, hLoc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4882

end _Consolidated_031

-- Source: TbeOp4884.lean
section _Consolidated_032

/-!
# TBE-OP-4884: a core-compact T_D space that is not locally compact

We prove `proved : NonHausdorffFrontierTDSpaceCoreCompactNotLocallyCompact`. The core-compact T₁
space that is not locally compact from TBE-OP-4888 (`TbeOp4888.proved`) is a witness, since in a
T₁ space every singleton is closed, hence locally closed (`tdSpace_of_t1Space`).

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4884

/-- There is a core-compact T_D space that is not locally compact: the T₁ witness of
`TbeOp4888.proved`. -/
public theorem proved : FrontierMined.NonHausdorffFrontierTDSpaceCoreCompactNotLocallyCompact := by
  obtain ⟨X, t, hCore, hLoc, h₀, h₁⟩ := TbeOp4888.proved
  exact ⟨X, t, h₀, tdSpace_of_t1Space, hCore, hLoc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4884

end _Consolidated_032

-- Source: TbeOp4890.lean
section _Consolidated_033

/-!
# TBE-OP-4890: a first-countable well-filtered $T_0$ space is sober

The question asks whether there is a first-countable, well-filtered $T_0$ space that is not sober.
There is none: every first-countable well-filtered space is quasi-sober
(`TopologyByExample.OpenProblems.Solutions.TbeOp4890.quasiSober_of_firstCountable_of_wellFiltered`),
so with $T_0$ it is sober.

This is Theorem 4.2 ((2) ⇒ (1)) of Xu, Shen, Xi and Zhao, *First countability, ω-well-filtered
spaces and reflections*, Topology Appl. 279 (2020) 107255 (arXiv:1911.13201), whose Theorem 4.1
gives the directedness of irreducible closed sets; the arXiv version (v1, 2019) was read, the
published version was not. The first step of the proof follows the proof of its Theorem 4.1; the
second step, a second application of well-filteredness in place of the paper's argument through
$d$-spaces, is the agents' own variant. The reference
and argument outline were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help
on this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4890


/-- **TBE-OP-4890 is disproved.** Every first-countable well-filtered $T_0$ space is sober. -/
theorem disproved : ¬ FrontierMined.NonHausdorffFrontierWellFilteredNonSoberFirstCountable := by
  rintro ⟨X, _, _, hns, _, _⟩
  have : QuasiSober X := quasiSober_of_firstCountable_of_wellFiltered
  exact hns {}

end TopologyByExample.OpenProblems.Solutions.TbeOp4890

end
end _Consolidated_033

-- Source: TbeOp5140.lean
section _Consolidated_034

/-!
# TBE-OP-5140: every countable locally compact Scott space is second countable

We prove `disproved :`
`¬NonHausdorffDomainTheoryRowMUA4x022ScottAndLocallyCompactAndCountableAndNHCBE7AB`.
Every locally compact space is core-compact (`coreCompactSpace_of_locallyCompactSpace`), and every
countable core-compact Scott space is second countable
(`TbeOp5139.secondCountableTopology_of_countable_of_coreCompact_of_scott`).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5140

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5140: no countable locally compact Scott space fails to be second countable. -/
public theorem disproved :
    ¬NonHausdorffDomainTheoryRowMUA4x022ScottAndLocallyCompactAndCountableAndNHCBE7AB := by
  rintro ⟨X, t, hcnt, hlc, hscott, hnotsc, _⟩
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  exact hnotsc TbeOp5139.secondCountableTopology_of_countable_of_coreCompact_of_scott

end TopologyByExample.OpenProblems.Solutions.TbeOp5140

end _Consolidated_034

-- Source: TbeOp4891.lean
section _Consolidated_035

/-!
# TBE-OP-4891: a second-countable well-filtered $T_0$ space is sober

The question asks whether there is a second-countable, well-filtered $T_0$ space that is not
sober. There is none: a second-countable space is first-countable, and every first-countable
well-filtered $T_0$ space is sober (`TopologyByExample.OpenProblems.Solutions.TbeOp4890`).

The underlying result is Theorem 4.2 ((2) ⇒ (1)) of Xu, Shen, Xi and Zhao, *First countability,
ω-well-filtered spaces and reflections*, Topology Appl. 279 (2020) 107255 (arXiv:1911.13201;
the arXiv version was read); see `TopologyByExample.OpenProblems.Solutions.TbeOp4890.Sober` for
how the formal proof relates to it. The reference and argument outline were proposed by an AI
model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents
and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4891

/-- **TBE-OP-4891 is disproved.** Every second-countable well-filtered $T_0$ space is sober. -/
theorem disproved : ¬ FrontierMined.NonHausdorffFrontierWellFilteredNonSoberSecondCountable := by
  rintro ⟨X, _, _, hns, h0, hwf⟩
  exact TbeOp4890.disproved ⟨X, inferInstance, inferInstance, hns, h0, hwf⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4891

end
end _Consolidated_035
