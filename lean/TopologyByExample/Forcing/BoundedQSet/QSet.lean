/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Fusion
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionForcing.Nodes
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Definability.Choice

/-!
# A `Q`-set from an almost disjoint family

Let `A` be a sequence of `ω₁` sets of natural numbers. A set `P` codes a set `Z` of indices if it
almost contains exactly those rows of `A` whose index belongs to `Z`. If the rows are different
and every set of indices is coded, then the characteristic functions of the rows form an uncountable
`Q`-set (`existsQSetIn_of_rows`). Infinite almost disjoint rows are different, and a set which
almost contains the rows with index in `Z` and is almost disjoint from the others codes `Z`
(`IsAlmostDisjoint.codes`).

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y : ZFSet.{u}}

/-- The point `x` is the characteristic function of the row `i` of `A`. -/
def IsRow (A x i : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (zfNat 1) ∈ x ↔ ZFSet.pair i k ∈ A

/-- A point is determined by the places where it has the value one. -/
theorem IsRow.unique {x y i : ZFSet.{u}} (hx : IsPoint x) (hy : IsPoint y) (h : IsRow A x i)
    (h' : IsRow A y i) : x = y := by
  have key {x y : ZFSet.{u}} (hx : IsPoint x) (hy : IsPoint y) (h : IsRow A x i)
      (h' : IsRow A y i) : x ⊆ y := by
    intro z hz
    obtain ⟨k, hk, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hz)
    obtain ⟨c, hc, -⟩ := hy.2 k hk
    have hc2 := (ZFSet.pair_mem_prod.mp (hy.1 hc)).2
    rcases mem_zfNat_two_iff.mp hb with rfl | rfl
    · rcases mem_zfNat_two_iff.mp hc2 with rfl | rfl
      · exact hc
      · have := (h k hk).mpr ((h' k hk).mp hc)
        exact (zfNat_one_ne_empty ((isFunction_of_isFunc hx).2 _ _ _ this hz)).elim
    · exact (h' k hk).mpr ((h k hk).mp hz)
  exact ZFSet.ext fun _ ↦ ⟨fun hz ↦ key hx hy h h' hz, fun hz ↦ key hy hx h' h hz⟩

/-- The characteristic functions of the rows of `A`. -/
theorem exists_row_point {i : ZFSet.{u}} (hA : A ∈ V) (hiV : i ∈ V) :
    ∃ x ∈ cantorRealsIn V, IsRow A x i := by
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h0 : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  let P (k b : ZFSet.{u}) := (ZFSet.pair i k ∈ A ∧ b = zfNat 1) ∨ (ZFSet.pair i k ∉ A ∧ b = ∅)
  have hP {k b} : ZFSet.pair k b ∈ ZFSet.pairSep P ZFSet.omega (zfNat 2) ↔
      k ∈ ZFSet.omega ∧ b ∈ zfNat.{u} 2 ∧ P k b := by
    constructor
    · intro h
      obtain ⟨_, hi, _, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, ht, h⟩
    · exact fun ⟨hi, ht, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hi, _, ht, rfl, h⟩
  refine ⟨ZFSet.pairSep P ZFSet.omega (zfNat 2), mem_cantorRealsIn.mpr
    ⟨pairSep_mem (by unfold P; zfdef) omega_mem h2, fun z hz ↦ ?_, fun k hk ↦ ?_⟩, fun k hk ↦ ?_⟩
  · obtain ⟨k, hk, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hk, hb⟩
  · by_cases h : ZFSet.pair i k ∈ A
    · exact ⟨_, hP.mpr ⟨hk, zfNat_one_mem_two, .inl ⟨h, rfl⟩⟩, fun b hb ↦
        ((hP.mp hb).2.2.resolve_right fun h' ↦ h'.1 h).2⟩
    · exact ⟨_, hP.mpr ⟨hk, empty_mem_zfNat_two, .inr ⟨h, rfl⟩⟩, fun b hb ↦
        ((hP.mp hb).2.2.resolve_left fun h' ↦ h h'.1).2⟩
  · refine ⟨fun h ↦ ?_, fun h ↦ hP.mpr ⟨hk, zfNat_one_mem_two, .inl ⟨h, rfl⟩⟩⟩
    rcases (hP.mp h).2.2 with h | h
    · exact h.1
    · exact (zfNat_one_ne_empty h.2).elim

/-- The set `P` almost contains exactly those rows with index in `I` whose index belongs to `Y`. -/
def Codes (I A Y P : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, i ∈ Y ↔ ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ A → zfNat k ∈ P

/-- The set `P` almost contains the rows with index in `Y` and is almost disjoint from the other
rows with index in `I`. -/
def Separates (I A Y P : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ A → (zfNat k ∈ P ↔ i ∈ Y)

/-- **A `Q`-set from codes of rows.** If the rows of `A` are different from each other and all sets
of indices are coded, then their characteristic functions form an uncountable `Q`-set. -/
theorem existsQSetIn_of_rows (hA : A ∈ V)
    (hindex : ∀ x, ∀ i ∈ aleph1In V, ∀ j ∈ aleph1In V, IsRow A x i → IsRow A x j → i = j)
    (hsep : ∀ Z ∈ V, Z ⊆ aleph1In V → ∃ P ∈ V, Codes (aleph1In V) A Z P) : ExistsQSetIn V := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hR := cantorRealsIn_mem (M := V)
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have hrow : Definable2 V (IsRow A) := by unfold IsRow; zfdef
  let X := ZFSet.sep (fun x ↦ ∃ i ∈ aleph1In V, IsRow A x i) (cantorRealsIn V)
  have hX : X ∈ V := sep_mem_of_definable (by zfdef [hrow]) hR
  have hXp {x} (hx : x ∈ X) : IsPoint x := (mem_cantorRealsIn.mp (ZFSet.mem_sep.mp hx).1).2
  refine ⟨X, hX, fun hc ↦ ?_, ZFSet.sep_subset, fun Z hZ hZX ↦ ?_⟩
  · obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (P := fun i x ↦ IsRow A x i) h1 hX
      (by zfdef [hrow]) fun i hi ↦ by
        obtain ⟨x, hx, h⟩ := exists_row_point hA (trans h1 hi)
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, i, hi, h⟩, h⟩
    refine not_isCountableIn_aleph1In (hasInjectionIn_trans h1 hX hω
      ⟨g, hg, hgf, fun i hi j hj x _ hix hjx ↦ ?_⟩ hc)
    have h₁ := hgs i hi
    have h₂ := hgs j hj
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hix] at h₁
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hjx] at h₂
    exact hindex _ i hi j hj h₁ h₂
  let I := ZFSet.sep (fun i ↦ ∃ x ∈ Z, IsRow A x i) (aleph1In V)
  have hI : I ∈ V := sep_mem_of_definable (by zfdef [hrow]) h1
  obtain ⟨P, hP, hPs⟩ := hsep I hI ZFSet.sep_subset
  have hB := rndBinSeqs_mem (M := V)
  have hPB := powersetIn_mem hB
  -- The branches of the `m`-th tree have their ones beyond `m` in `P`.
  let In (m s : ZFSet.{u}) := ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → ZFSet.pair k (zfNat 1) ∈ s → k ∈ P
  have hIn : Definable2 V In := by unfold In; zfdef
  let Eq (m T : ZFSet.{u}) := ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ In m s
  have hEq : Definable2 V Eq := by unfold Eq; zfdef [hIn]
  have hex : ∀ m ∈ ZFSet.omega.{u}, ∃ T ∈ powersetIn V rndBinSeqs.{u}, Eq m T := fun m hm ↦ by
    have hmV := trans hω hm
    exact ⟨ZFSet.sep (In m) rndBinSeqs, (mem_powersetIn hB).mpr
      ⟨sep_mem_of_definable (by zfdef [hIn]) hB, ZFSet.sep_subset⟩,
      fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hω hPB hEq hex
  have hgm {m} (hm : m ∈ ZFSet.omega) : ZFSet.pair m (apply g m) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hm)
  refine ⟨ran g, ran_mem hg, isCountableIn_of_hasSurjectionIn (ran_mem hg) hω
    ⟨g, hg, ⟨fun z hz ↦ ?_, hgf.2⟩, fun T hT ↦ ?_⟩ isCountableIn_omega, fun x hx ↦ ?_⟩
  · obtain ⟨m, hm, T, hT, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hm, mem_ran.mpr ⟨m, hz⟩⟩
  · obtain ⟨m, hm⟩ := mem_ran.mp hT
    exact ⟨m, (ZFSet.pair_mem_prod.mp (hgf.1 hm)).1, hm⟩
  obtain ⟨i, hi, hxi⟩ := (ZFSet.mem_sep.mp hx).2
  constructor
  · intro hxZ
    obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp
      ((hPs i hi).mp (ZFSet.mem_sep.mpr ⟨hi, x, hxZ, hxi⟩))
    refine ⟨_, mem_ran.mpr ⟨_, hgm (zfNat_mem_omega a)⟩, fun s hs hsx ↦ ?_⟩
    refine (hgs _ (zfNat_mem_omega a) s hs).mpr fun k hk hak hks ↦ ?_
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ha k (zfNat_subset_iff.mp hak) ((hxi _ hk).mp (hsx hks))
  · rintro ⟨T, hT, hxT⟩
    obtain ⟨m, hm⟩ := mem_ran.mp hT
    have hmω := (ZFSet.pair_mem_prod.mp (hgf.1 hm)).1
    have hT' := hgs m hmω
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hm] at hT'
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmω
    have hiI : i ∈ I := (hPs i hi).mpr (Filter.eventually_atTop.mpr ⟨m, fun k hmk hkA ↦ by
      have hk := zfNat_mem_omega.{u} k
      have hkx := (hxi _ hk).mpr hkA
      obtain ⟨s, hs, hsx, hks, -⟩ := exists_node_above (hXp hx) empty_mem_rndBinSeqs (k + 1)
      obtain ⟨c, hc⟩ := mem_dom.mp (hks (zfNat_mem_iff.mpr (Nat.lt_succ_self k)))
      obtain rfl := (isFunction_of_isFunc (hXp hx)).2 _ _ _ (hsx hc) hkx
      exact (hT' s hs).mp (hxT s hs hsx) _ hk (zfNat_subset_iff.mpr hmk) hc⟩)
    obtain ⟨-, y, hy, hyi⟩ := ZFSet.mem_sep.mp hiI
    exact hxi.unique (hXp hx) (hXp (hZX hy)) hyi ▸ hy

/-- The sections of `A` with index in `ω₁` are infinite and almost disjoint. -/
structure IsAlmostDisjoint (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) : Prop where
  mem : A ∈ V
  inf : ∀ i ∈ aleph1In V, ∀ n : ℕ, ∃ k, n ≤ k ∧ ZFSet.pair i (zfNat k) ∈ A
  disjoint : ∀ i ∈ aleph1In V, ∀ j ∈ aleph1In V, i ≠ j → ∀ᶠ k : ℕ in Filter.atTop,
    ZFSet.pair i (zfNat k) ∈ A → ZFSet.pair j (zfNat k) ∉ A

namespace IsAlmostDisjoint

variable (S : IsAlmostDisjoint V A)

include S

/-- **A `Q`-set from an almost disjoint family.** If all sets of indices are coded, then there is an
uncountable `Q`-set. -/
theorem existsQSetIn_of_codes
    (hsep : ∀ Z ∈ V, Z ⊆ aleph1In V → ∃ P ∈ V, Codes (aleph1In V) A Z P) : ExistsQSetIn V := by
  refine existsQSetIn_of_rows S.mem (fun x i hi j hj h h' ↦ ?_) hsep
  by_contra hne
  obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp (S.disjoint i hi j hj hne)
  obtain ⟨k, hak, hkA⟩ := S.inf i hi a
  have hk := zfNat_mem_omega.{u} k
  exact ha k hak hkA ((h' _ hk).mp ((h _ hk).mpr hkA))

/-- A set which separates `Y` from its complement codes `Y`, since the rows are infinite. -/
theorem codes {P : ZFSet.{u}} (h : Separates (aleph1In V) A Y P) : Codes (aleph1In V) A Y P := by
  refine fun i hi ↦ ⟨fun hiY ↦ (h i hi).mono fun k hk hkA ↦ (hk hkA).mpr hiY, fun h' ↦ ?_⟩
  obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp ((h i hi).and h')
  obtain ⟨k, hk, hkA⟩ := S.inf i hi a
  exact ((ha k hk).1 hkA).mp ((ha k hk).2 hkA)

end IsAlmostDisjoint

/-- The rows of the almost disjoint family below a tower are infinite and almost disjoint. -/
theorem Setting.isAlmostDisjoint {mode : GapDemand} (S : Setting V B A e Y mode) :
    IsAlmostDisjoint V A := by
  refine ⟨S.memA, fun i hi n ↦ ?_, fun i hi j hj ↦ S.coding.disjoint hi hj⟩
  obtain ⟨k, hk, hnk, hkA⟩ := S.tower.2.2.2.1 i hi _ (zfNat_mem_omega n)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact ⟨k, zfNat_subset_iff.mp hnk, hkA⟩

end TopologyByExample.Forcing.BoundedQSet
