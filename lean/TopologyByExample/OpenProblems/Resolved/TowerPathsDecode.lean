/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsModel
public import TopologyByExample.OpenProblems.Resolved.TowerPathsTower
public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesCoding

/-!
# Reading the maximal trace and interval assertions on ordinary ordinals

Use the ordinal coding of the NSV bridge, and the natural numbers as in
the RadialTraces certificate.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.MaximalTraces

open Set Forcing Forcing.Dow.IntervalOrder Forcing.UniverseCode


namespace Read

/-- The ordinal of indices in the ambient universe. -/
noncomputable abbrev O := aleph1In (Set.univ : Set ZFSet.{0})

/-- Von Neumann ordinal corresponding to a tower index. -/
noncomputable abbrev ordinalCode (i : OmegaOne) : ZFSet.{0} := (spaceOmegaOneIso i).val

private theorem often (P : ZFSet.{0} → Prop) :
    (∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧ P i) ↔
      {i | P (nat.enc i)}.Infinite := by
  rw [nat.all_iff]
  constructor
  · intro h
    apply infinite_of_forall_exists_gt
    intro k
    obtain ⟨i, hi, hp⟩ := nat.ex_iff.mp (h k)
    exact ⟨i, hp, zfNat_mem_iff.mp hi⟩
  intro h k
  obtain ⟨i, hi, hk⟩ := h.exists_gt k
  exact ⟨_, nat.mem i, zfNat_mem_iff.mpr hk, hi⟩

private theorem small (P : ZFSet.{0} → Prop)
    (h : ∃ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, m ∈ i → ¬ P i) :
    {i | P (nat.enc i)}.Finite := by
  apply not_infinite.mp
  rw [← often]
  obtain ⟨m, hm, h⟩ := h
  intro ho
  obtain ⟨i, hi, hmi, hp⟩ := ho m hm
  exact h i hi hmi hp

variable {T : ZFSet.{0}}

/-- The ordinary tower decoded from a relation on ω₁ × ω. -/
@[expose] noncomputable def levels (T : ZFSet.{0}) (i : OmegaOne) : Set ℕ :=
  {k | ZFSet.pair (ordinalCode i) (nat.enc k) ∈ T}

/-- Strict growth modulo finite sets in the decoded family. -/
theorem increasing (h : Strict ZFSet.omega O T) :
    OrdinalCombinatorics.IsIncreasingOmega1Tower (levels T) := by
  refine ⟨fun i ↦ (often _).mp (h.1 _ (spaceOmegaOneIso i).property), ?_⟩
  intro i j hij
  obtain ⟨⟨b, hb, h⟩, hh⟩ := h.2 _ (spaceOmegaOneIso i).property _ (spaceOmegaOneIso j).property
    (spaceOmegaOneIso_mem_iff.mpr hij)
  refine ⟨?_, (often _).mp hh⟩
  exact small (fun n ↦ ZFSet.pair (ordinalCode i) n ∈ T ∧ ZFSet.pair (ordinalCode j) n ∉ T)
    ⟨b, hb, fun n hn hbn he ↦ he.2 (h n hn hbn he.1)⟩

/-- The maximal trace is a subset of the isolated labels. -/
theorem maximal (h : Escape Set.univ ZFSet.omega O T) : ∃ c, MaximalOn (levels T) c := by
  obtain ⟨C, -, -, hc, ht⟩ := h
  refine ⟨{k | nat.enc k ∈ C}, fun i ↦ (often _).mp (hc _ (spaceOmegaOneIso i).property),
    fun X hx hi ↦ ?_⟩
  let x := ZFSet.range fun n : X ↦ nat.enc n.val
  have he (n : ℕ) : nat.enc n ∈ x ↔ n ∈ X := by
    unfold x
    rw [ZFSet.mem_range]
    exact ⟨fun ⟨m, h⟩ ↦ nat.inj h ▸ m.property, fun h ↦ ⟨⟨n, h⟩, rfl⟩⟩
  have hs : x ⊆ C := by
    intro k hk
    obtain ⟨m, rfl⟩ := ZFSet.mem_range.mp hk
    exact hx m.property
  have he' : {n | nat.enc n ∈ x} = X := Set.ext he
  obtain ⟨i, hi', hhit⟩ := ht x (mem_univ _) hs ((often (· ∈ x)).mpr (he'.symm ▸ hi))
  obtain ⟨α, rfl⟩ := exists_spaceOmegaOneIso_eq hi'
  have inf := (often (fun k ↦ k ∈ x ∧ ZFSet.pair (ordinalCode α) k ∈ T)).mp hhit
  have sub : {n | nat.enc n ∈ x ∧ ZFSet.pair (ordinalCode α) (nat.enc n) ∈ T} ⊆
      X ∩ levels T α := fun n hn ↦ ⟨(he n).mp hn.1, hn.2⟩
  exact ⟨α, Set.Infinite.mono sub inf⟩

private noncomputable abbrev label (i : OmegaOne × OmegaOne) : ZFSet.{0} :=
  ZFSet.pair (ordinalCode i.1) (ordinalCode i.2)

private theorem trace (i : OmegaOne × OmegaOne) (n : ℕ) :
    Trace O T (label i) (nat.enc n) ↔ n ∈ levels T i.2 \ levels T i.1 := by
  constructor
  · rintro ⟨x, -, y, -, h, hn⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact hn
  exact fun hn ↦ ⟨_, (spaceOmegaOneIso i.1).property, _, (spaceOmegaOneIso i.2).property,
    rfl, hn⟩

private theorem valid {C : Set OmegaOne} (i : OmegaOne × OmegaOne)
    (hi : i.1 < i.2 ∧ Disjoint (Ioc i.1 i.2) C) :
    Valid O (codeSpaceClub C) (label i) := by
  refine ⟨_, (spaceOmegaOneIso i.1).property, _, (spaceOmegaOneIso i.2).property, rfl,
    spaceOmegaOneIso_mem_iff.mpr hi.1, fun z hz h ↦ ?_⟩
  obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq (codeSpaceClub_subset_aleph1In C hz)
  exact disjoint_left.mp hi.2 ⟨spaceOmegaOneIso_mem_iff.mp h.1, h.2.elim
    (fun h ↦ (spaceOmegaOneIso_mem_iff.mp h).le)
    (fun h ↦ (spaceOmegaOneIso.injective (Subtype.ext h)).le)⟩
      (spaceOmegaOneIso_mem_codeSpaceClub_iff.mp hz)


/-- The decoded tower separates arbitrary interval lists missing a club whenever
opposite interval traces intersect in finite sets. -/
theorem split (h : Split Set.univ ZFSet.omega O T)
    {C : Set OmegaOne} (hc : IsClub C) {X Y : Set (OmegaOne × OmegaOne)}
    (hx : ∀ i ∈ X, i.1 < i.2 ∧ Disjoint (Ioc i.1 i.2) C)
    (hy : ∀ i ∈ Y, i.1 < i.2 ∧ Disjoint (Ioc i.1 i.2) C)
    (hd : ∀ i ∈ X, ∀ j ∈ Y,
      ((levels T i.2 \ levels T i.1) ∩ (levels T j.2 \ levels T j.1)).Finite) :
    ∃ U : Set ℕ, (∀ i ∈ X, ((levels T i.2 \ levels T i.1) \ U).Finite) ∧
      (∀ j ∈ Y, ((levels T j.2 \ levels T j.1) \ Uᶜ).Finite) := by
  let L (S : Set (OmegaOne × OmegaOne)) := ZFSet.range fun i : S ↦ label i.val
  have lm {S i} (hi : i ∈ S) : label i ∈ L S := ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩
  have ok {S} (hs : ∀ i ∈ S, i.1 < i.2 ∧ Disjoint (Ioc i.1 i.2) C) :
      ∀ z ∈ L S, Valid O (codeSpaceClub C) z := by
    intro z hz
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hz
    exact valid _ (hs _ i.property)
  obtain ⟨U, -, hu, hv⟩ := h _ (mem_univ _) (isClubIn_univ_codeSpaceClub_iff.mpr hc)
    _ (mem_univ _) _ (mem_univ _) (ok hx) (ok hy) fun a ha b hb ↦ by
      obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp ha
      obtain ⟨j, rfl⟩ := ZFSet.mem_range.mp hb
      obtain ⟨m, hm⟩ := (hd _ i.property _ j.property).bddAbove
      refine ⟨_, nat.mem (m + 1), nat.all_iff.mpr fun n hi hj ↦ ?_⟩
      exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm
        ⟨(trace _ _).mp hi, (trace _ _).mp hj⟩))
  refine ⟨{n | nat.enc n ∈ U}, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨b, hb, h⟩ := hu _ (lm hi)
    refine (small (fun n ↦ Trace O T (label i) n ∧ n ∉ U)
      ⟨b, hb, fun n hn hbn h' ↦ h'.2 (h n hn hbn h'.1)⟩).subset fun n hn ↦
        ⟨(trace i n).mpr hn.1, hn.2⟩
  obtain ⟨b, hb, h⟩ := hv _ (lm hi)
  refine (small (fun n ↦ Trace O T (label i) n ∧ n ∈ U)
    ⟨b, hb, fun n hn hbn h' ↦ h n hn hbn h'.1 h'.2⟩).subset fun n hn ↦
      ⟨(trace i n).mpr hn.1, not_not.mp hn.2⟩

end Read

end TopologyByExample.OpenProblems.Resolved.MaximalTraces
