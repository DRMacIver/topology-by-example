/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ScottCompactAntichains
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.SetTheory.Ordinal.FixedPoint
import Mathlib.Data.Nat.Pairing

/-!
# Comparing points of two compact antichains

Use a countable family of open sets to cut compact pieces out of the
first antichain. The minimal points of the union of a large piece and
the second antichain form another large compact antichain. Tests there
detect comparisons across the two layers. The exceptional points are
covered by countably many compact pieces of size below continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SecondScott

namespace TopologyByExample.OpenProblems.Scott6120.Antichains

variable {X : Type} [TopologicalSpace X]

/-- Countably many opens separate all ordered pairs of distinct points. -/
@[expose] def Tests (A : Set X) : Prop :=
  ∃ b : ℕ → Set X, (∀ i, IsOpen (b i)) ∧
    ∀ x ∈ A, ∀ y ∈ A, (∀ i, x ∈ b i → y ∈ b i) → x = y

/-- A large compact antichain below `x` with no such family. -/
@[expose] def Obstruction (V : Set X) (x : X) : Prop :=
  ∃ A : Set X, IsCompact A ∧ A ⊆ V ∩ closure {x} ∧ IsAntichain SpecLE A ∧
    continuum ≤ #A ∧ ¬ Tests A

/-- A countable base in the relative topology supplies tests. -/
theorem tests_of_secondCountable {A : Set X} (ha : IsAntichain SpecLE A)
    [SecondCountableTopology A] : Tests A := by
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis A
  obtain ⟨u, hu⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hopen (i) : IsOpen (u i) := by
    have hi : u i ∈ insert ∅ B := hu.symm ▸ mem_range_self i
    rcases hi with hi | hi
    · rw [hi]
      exact isOpen_empty
    exact hb.isOpen hi
  choose b ho he using fun i ↦ isOpen_induced_iff.mp (hopen i)
  refine ⟨b, ho, fun x hx y hy h ↦ ?_⟩
  by_contra hn
  apply ha hx hy hn
  refine specLE_iff_forall_isOpen.mpr fun U hU hxU ↦ ?_
  obtain ⟨S, hs, hin, hsub⟩ := hb.exists_subset_of_mem_open
    (show (⟨x,hx⟩ : A) ∈ Subtype.val ⁻¹' U from hxU) (hU.preimage continuous_subtypeVal)
  obtain ⟨i, rfl⟩ := hu.subset (mem_insert_of_mem ∅ hs)
  rw [← he] at hin hsub
  exact hsub (show (⟨y,hy⟩ : A) ∈ Subtype.val ⁻¹' b i from h i hin)

omit [TopologicalSpace X] in
theorem small_union {ι : Type} [Countable ι] (A : ι → Set X) (hs : ∀ i, #(A i) < continuum) :
    #(⋃ i, A i) < continuum := by
  have hc : ℵ₀ < (𝔠 : Cardinal.{0}).ord.cof := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.lt_cof_ord_power le_rfl (by simp only [Nat.one_lt_ofNat])
  have hi : #ι ≤ ℵ₀ := mk_le_aleph0
  exact (mk_iUnion_le A).trans_lt (mul_lt_of_lt aleph0_le_continuum
    (hi.trans_lt aleph0_lt_continuum) (iSup_lt_of_lt_cof_ord (hi.trans_lt hc) hs))

/-- Flatten a countable family of lists of open tests. -/
theorem flatten {ι : Type} [Countable ι] [Nonempty ι] (b : ι → ℕ → Set X)
    (ho : ∀ i j, IsOpen (b i j)) :
    ∃ B : ℕ → Set X, (∀ k, IsOpen (B k)) ∧ ∀ i j, ∃ k, B k = b i j := by
  obtain ⟨f, hf⟩ := exists_surjective_nat (ι × ℕ)
  refine ⟨Function.uncurry b ∘ f, fun _ ↦ ho _ _, fun i j ↦ ?_⟩
  obtain ⟨k, hk⟩ := hf (i,j)
  exact ⟨k, by rw [Function.comp_apply, hk]; rfl⟩

variable {V P Q : Set X} {z : X}

/-- Keep the first antichain and just the points of the second not
already above it. Compactness is preserved even when the latter set
is not closed. -/
private theorem merge (hp : IsCompact P) (hq : IsCompact Q)
    (ha : IsAntichain SpecLE P) (hb : IsAntichain SpecLE Q)
    (h : ∀ x ∈ P, ∀ y ∈ Q, SpecLE y x → y = x) :
    IsCompact (P ∪ (Q \ saturation P)) ∧ IsAntichain SpecLE (P ∪ (Q \ saturation P)) := by
  constructor
  · apply isCompact_of_finite_subcover
    intro ι U ho hc
    have sub : P ∪ Q ⊆ ⋃ i, U i := by
      rintro y (hy | hy)
      · exact hc (Or.inl hy)
      by_cases hm : y ∈ saturation P
      · exact hm _ ⟨isOpen_iUnion ho, fun _ hx ↦ hc (Or.inl hx)⟩
      exact hc (Or.inr ⟨hy, hm⟩)
    obtain ⟨t, ht⟩ := (hp.union hq).elim_finite_subcover U ho sub
    exact ⟨t, (union_subset_union_right _ sdiff_subset).trans ht⟩
  rintro x (hx | hx) y (hy | hy) hne hxy
  · exact ha hx hy hne hxy
  · exact hy.2 (mem_saturation_iff.mpr ⟨x,hx,hxy⟩)
  · exact hne (h y hy x hx.1 hxy)
  · exact hb hx.1 hy.1 hne hxy

/-- All exceptions are on the source side of the comparison. -/
theorem pair (hz : ¬ Obstruction V z)
    (hp : IsCompact P) (hq : IsCompact Q)
    (ha : IsAntichain SpecLE P) (hb : IsAntichain SpecLE Q)
    (hs : P ⊆ V ∩ closure {z}) (ht : Q ⊆ V ∩ closure {z})
    (h : ∀ x ∈ P, ∀ y ∈ Q, SpecLE y x → y = x) :
    ∃ b u : ℕ → Set X, (∀ i, IsOpen (b i)) ∧ (∀ i, IsOpen (u i)) ∧
      #↥(P \ ⋂ i, u i) < continuum ∧
      (∀ x ∈ P, (∀ i, x ∈ u i) → Tests P) ∧
      ∀ x ∈ P, (∀ i, x ∈ u i) → ∀ y ∈ Q, (∀ i, x ∈ b i → y ∈ b i) → SpecLE x y := by
  classical
  by_cases hl : continuum ≤ #P
  case neg =>
    have hn (x : X) (h : ∀ _ : ℕ, x ∈ (∅ : Set X)) : False := h 0
    exact ⟨fun _ ↦ ∅, fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ ↦ isOpen_empty,
      (mk_le_mk_of_subset sdiff_subset).trans_lt (lt_of_not_ge hl),
      fun x _ hu ↦ (hn x hu).elim, fun x _ hu ↦ (hn x hu).elim⟩
  have test : Tests P := by
    by_contra hn
    exact hz ⟨P,hp,hs,ha,hl,hn⟩
  obtain ⟨a, ho, he⟩ := test
  let O (s : Finset ℕ) := ⋃ i ∈ s, a i
  have hop (s) : IsOpen (O s) := isOpen_biUnion fun i _ ↦ ho i
  let C (s : Finset ℕ) := P \ O s
  let U (s : Finset ℕ) := if #(C s) < continuum then O s else univ
  have small (s) : #↥(P \ U s) < continuum := by
    unfold U
    split
    · assumption
    simpa using (show (0 : Cardinal) < 𝔠 from lt_trans aleph0_pos aleph0_lt_continuum)
  have get (s) : ∃ b : ℕ → Set X, (∀ i, IsOpen (b i)) ∧
      ∀ x ∈ C s, x ∈ U s → ∀ y ∈ Q, y ∉ saturation (C s) → ∃ i, x ∈ b i ∧ y ∉ b i := by
    by_cases hn : #(C s) < continuum
    · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ hx hu ↦
        (hx.2 (by simpa [U, hn] using hu)).elim⟩
    have sub : C s ⊆ P := sdiff_subset
    have hac : IsAntichain SpecLE (C s) := fun _ hx _ hy ↦ ha (sub hx) (sub hy)
    obtain ⟨hk, hant⟩ := merge (hp.diff (hop s)) hq hac hb (fun x hx ↦ h x hx.1)
    have t : Tests (C s ∪ (Q \ saturation (C s))) := by
      by_contra no
      exact hz ⟨_, hk, union_subset (sub.trans hs) (sdiff_subset.trans ht), hant,
        (le_of_not_gt hn).trans (mk_le_mk_of_subset subset_union_left), no⟩
    obtain ⟨b, hbo, hbe⟩ := t
    refine ⟨b, hbo, fun x hx _ y hy hy' ↦ ?_⟩
    by_contra! hbad
    rw [← hbe x (Or.inl hx) y (Or.inr ⟨hy, hy'⟩) hbad] at hy'
    exact hy' (subset_saturation _ hx)
  choose b hbo hbe using get
  obtain ⟨B, hB, hh⟩ := flatten b hbo
  obtain ⟨f, hf⟩ := exists_surjective_nat (Finset ℕ)
  refine ⟨B, U ∘ f, hB, fun i ↦ ?_, ?_, fun _ _ _ ↦ ⟨a, ho, he⟩, ?_⟩
  · simp only [Function.comp_apply, U]
    split
    · exact hop _
    exact isOpen_univ
  · refine (mk_le_mk_of_subset ?_).trans_lt (small_union (fun i ↦ P \ U (f i)) fun i ↦ small _)
    intro x hx
    obtain ⟨i, hi⟩ := not_forall.mp (fun h ↦ hx.2 (mem_iInter.mpr h))
    exact mem_iUnion.mpr ⟨i,hx.1,hi⟩
  intro x hx hu y hy hxy
  by_contra no
  have cover : P ∩ closure {y} ⊆ ⋃ i ∈ {i | x ∉ a i}, a i := by
    rintro w ⟨hw, hw'⟩
    by_contra hn
    have eq := he w hw x hx fun i hi ↦ by
      by_contra hn'
      exact hn (mem_iUnion₂.mpr ⟨i, hn', hi⟩)
    exact no (eq ▸ hw')
  obtain ⟨s, hsub, hfin, hcov⟩ := (hp.inter_right isClosed_closure).elim_finite_subcover_image
    (fun _ _ ↦ ho _) cover
  generalize htdef : hfin.toFinset = t
  have ht : x ∈ C t := ⟨hx, fun h ↦ by
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp h
    exact hsub (hfin.mem_toFinset.mp (htdef.symm ▸ hi)) hi'⟩
  have miss : y ∉ saturation (C t) := by
    intro h
    obtain ⟨w, hw, hwy⟩ := mem_saturation_iff.mp h
    exact hw.2 (by simpa only [O, ← htdef, Set.Finite.mem_toFinset] using hcov ⟨hw.1,hwy⟩)
  obtain ⟨k, rfl⟩ := hf t
  obtain ⟨j, hj, hj'⟩ := hbe _ _ ht (hu k) y hy miss
  obtain ⟨l, hl⟩ := hh (f k) j
  exact hj' (hl ▸ hxy l (hl.symm ▸ hj))

end TopologyByExample.OpenProblems.Scott6120.Antichains
