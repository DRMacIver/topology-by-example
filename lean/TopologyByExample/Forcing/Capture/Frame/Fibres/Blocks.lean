/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Last
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Positive sections in a block of variables

Keep the first `m` of `n` coordinates as parameters. The parameters may repeat.
The remaining coordinates are required to avoid the parameters, one another and
an arbitrary countable set. Eliminating the final coordinate gives a Borel test
on the shorter tuple, with one uniform countable set of exceptions. Iterating
this computes the Borel test for the whole block, including the empty block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X m n t u x A D E H : ZFSet.{u}}

/-- The slots outside the prefix avoid `D` and differ from every other slot. -/
def FreshBlock (m n t D : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, i ∉ m → apply t i ∉ D ∧ ∀ j ∈ n, apply t i = apply t j → i = j

/-- Positive section of a set of `n`-tuples over the prefix given by `x`. -/
def LargeBlock (V : Set ZFSet.{u}) [TransitiveModel V] (X m n A x : ZFSet.{u}) : Prop :=
  ∀ D ∈ cntSubsetsIn V X, ∃ t ∈ A, Same m x t ∧ FreshBlock m n t D

/-- Agreement passes to shorter prefixes. -/
theorem Same.shorten (h : Same n t u) (hs : m ⊆ n) : Same m t u :=
  fun _ hi ↦ h _ (hs hi)

/-- Block positivity depends only on the prefix. -/
theorem LargeBlock.of_same (h : LargeBlock V X m n A u) (he : Same m t u) :
    LargeBlock V X m n A t := by
  intro D hD
  obtain ⟨v, hv, huv, hf⟩ := h D hD
  exact ⟨_, hv, he.trans huv, hf⟩

namespace FreshBlock

/-- There is no restriction when all slots are parameters. -/
theorem empty : FreshBlock m m t D := fun _ hi h ↦ (h hi).elim

/-- It suffices to avoid a larger set. -/
theorem mono (h : FreshBlock m n t D) (hs : E ⊆ D) : FreshBlock m n t E :=
  fun i hi hi' ↦ ⟨fun he ↦ (h i hi hi').1 (hs he), (h i hi hi').2⟩

/-- Transfer freshness to an agreeing tuple. -/
theorem of_same (h : FreshBlock m n t D) (he : Same n t u) : FreshBlock m n u D := by
  intro i hi hi'
  rw [← he _ hi]
  exact ⟨(h i hi hi').1, fun j hj e ↦ (h i hi hi').2 j hj (e.trans (he _ hj).symm)⟩

/-- Forget the final slot. -/
theorem init (h : FreshBlock m (more n) t D) : FreshBlock m n t D :=
  fun _ hi hi' ↦ ⟨(h _ (old_index _ hi) hi').1,
    fun _ hj ↦ (h _ (old_index _ hi) hi').2 _ (old_index _ hj)⟩

/-- The final slot avoids the excluded set and all previous entries. -/
theorem last (h : FreshBlock m (more n) t D) (hle : m ⊆ n) :
    apply t n ∉ D ∧ ∀ i ∈ n, apply t n ≠ apply t i := by
  have hn := h n (ZFSet.mem_insert _ _) (fun hn ↦ ZFSet.mem_irrefl _ (hle hn))
  exact ⟨hn.1, fun i hi he ↦ ZFSet.mem_irrefl _ ((hn.2 i (old_index _ hi) he).symm ▸ hi)⟩

/-- Extend the fresh block by a final entry. -/
theorem snoc (h : FreshBlock m n t D) (hd : apply t n ∉ D)
    (hne : ∀ i ∈ n, apply t n ≠ apply t i) : FreshBlock m (more n) t D := by
  intro i hi hi'
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · refine ⟨hd, fun j hj he ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
    · rfl
    exact (hne _ hj he).elim
  refine ⟨(h _ hi hi').1, fun j hj he ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
  · exact (hne _ hi he.symm).elim
  exact (h _ hi hi').2 _ hj he

/-- A fresh whole tuple is fresh in each suffix. -/
theorem of_distinct (hd : Distinct n t) (ha : CaptureVertices.Avoids n t D) :
    FreshBlock m n t D :=
  fun _ hi _ ↦ ⟨ha _ hi, hd _ hi⟩

/-- A fresh prefix and a fresh suffix make a fresh whole tuple. -/
theorem whole (h : FreshBlock m n t D) (hd : Distinct m t) (ha : CaptureVertices.Avoids m t D) :
    Distinct n t ∧ CaptureVertices.Avoids n t D := by
  constructor
  · intro i hi j hj he
    by_cases hi' : i ∈ m
    · by_cases hj' : j ∈ m
      · exact hd i hi' j hj' he
      exact ((h j hj hj').2 _ hi he.symm).symm
    exact (h i hi hi').2 _ hj he
  intro i hi
  by_cases hi' : i ∈ m
  · exact ha _ hi'
  exact (h _ hi hi').1

end FreshBlock

/-- Project a fresh witness to a shorter witness in the large-section test. -/
private theorem drop_last (hx : X ∈ V) (hn : n ∈ ZFSet.omega) (hle : m ⊆ n)
    (ha : A ∈ borel V X (more n)) (hh : SupportsLast V X n A H)
    (ht : t ∈ A) (hf : FreshBlock m (more n) t (D ∪ H)) :
    ∃ u ∈ ZFSet.sep (LargeLast V X n A) (tuples V X n), Same m t u ∧ FreshBlock m n u D := by
  have htf := (mem_tuples hx (ZFSet.omega_succ hn)).mp
    (borel_sub hx (trans omega_mem (ZFSet.omega_succ hn)) ha ht)
  have he : Same n t (restrict t n) := fun _ hi ↦ (read_restrict htf (old_index _) hi).symm
  obtain ⟨hout, hne⟩ := hf.last hle
  have hl := hh t ht (fun h ↦ hout (ZFSet.mem_union.mpr (.inr h))) hne
  exact ⟨_, ZFSet.mem_sep.mpr ⟨(mem_tuples hx hn).mpr (isFunc_restrict_of_subset htf (old_index _)),
    hl.of_same he.symm⟩, he.shorten hle,
    (hf.init.of_same he).mono fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩

/-- Eliminating one last entry commutes with positivity of the remaining block. -/
theorem largeBlock_succ (hx : X ∈ V) (hn : n ∈ ZFSet.omega) (hle : m ⊆ n)
    (ha : A ∈ borel V X (more n)) (hH : H ∈ cntSubsetsIn V X) (hh : SupportsLast V X n A H) :
    LargeBlock V X m (more n) A x ↔
      LargeBlock V X m n (ZFSet.sep (LargeLast V X n A) (tuples V X n)) x := by
  constructor
  · intro h D hd
    obtain ⟨t, ht, he, hf⟩ := h _ (union_exclusions hx hd hH)
    obtain ⟨u, hu, htu, hu'⟩ := drop_last hx hn hle ha hh ht hf
    exact ⟨u, hu, he.trans htu, hu'⟩
  intro h D hd
  obtain ⟨u, hu, he, hf⟩ := h _ hd
  obtain ⟨hu, hl⟩ := ZFSet.mem_sep.mp hu
  obtain ⟨t, ht, hut, hout⟩ := hl _ (union_exclusions hx hd (tuple_exclusions hx hn hu))
  refine ⟨_, ht, he.trans (hut.shorten hle), (hf.of_same hut).snoc
    (fun h ↦ hout (ZFSet.mem_union.mpr (.inl h))) ?_⟩
  intro i hi e
  apply hout
  rw [e, ← hut _ hi]
  exact ZFSet.mem_union.mpr
    (.inr (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc ((mem_tuples hx hn).mp hu) hi⟩))

/-- Positivity is jointly Borel in the parameters. A single countable support
works in all the sections, even at parameter tuples with repetitions. -/
theorem block_sections (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hle : m ⊆ n) (ha : A ∈ borel V X n) :
    Test V X m (LargeBlock V X m n A) ∧
      ∃ D ∈ cntSubsetsIn V X, ∀ t ∈ A, FreshBlock m n t D → LargeBlock V X m n A t := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  have hkl := zfNat_subset_iff.mp hle
  clear hn hle
  induction hkl generalizing A with
  | refl =>
    have he := (mem_cntSubsetsIn hx).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩
    have h (t) (ht : t ∈ A) : LargeBlock V X (zfNat k) (zfNat k) A t :=
      fun _ _ ↦ ⟨t, ht, fun _ _ ↦ rfl, .empty⟩
    have hv := trans (omega_mem (M := V)) hm
    refine ⟨(Test.of_borel hx hv ha).of_iff fun t ht ↦ ⟨h _, fun hl ↦ ?_⟩,
      _, he, fun _ ht _ ↦ h _ ht⟩
    obtain ⟨u, hu, htu, -⟩ := hl _ he
    have e := eq_of_apply_eq ((mem_tuples hx hm).mp ht)
      ((mem_tuples hx hm).mp (borel_sub hx hv ha hu)) htu
    exact e.symm ▸ hu
  | @step l hkl ih =>
    have hn := zfNat_mem_omega.{u} l
    have hle := zfNat_subset_iff.{u}.mpr hkl
    obtain ⟨H, hh, hsub, hc, hsupp⟩ := hf _ hn _ ha
    have hH := (mem_cntSubsetsIn hx).mpr ⟨hh, hsub, hc⟩
    obtain ⟨hb, D, hd, hD⟩ := ih (test_largeLast hx hr hs hf hn ha)
    refine ⟨hb.of_iff fun _ _ ↦ (largeBlock_succ hx hn hle ha hH hsupp).symm,
      _, union_exclusions hx hd hH, fun _ ht h ↦ ?_⟩
    obtain ⟨u, hu, he, hu'⟩ := drop_last hx hn hle ha hsupp ht h
    exact (largeBlock_succ hx hn hle ha hH hsupp).mpr ((hD _ hu hu').of_same he)

/-- Joint positivity is positivity of the set of prefixes having positive fibres. -/
theorem positive_iff_largeBlock (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hle : m ⊆ n) (ha : A ∈ borel V X n) :
    Positive V X n A ↔
      Positive V X m (ZFSet.sep (LargeBlock V X m n A) (tuples V X m)) := by
  obtain ⟨-, H, hH, hh⟩ := block_sections hx hr hs hf hm hn hle ha
  constructor
  · intro hp D hd hs hc
    obtain ⟨hE, hsub, hcnt⟩ := (mem_cntSubsetsIn hx).mp
      (union_exclusions hx ((mem_cntSubsetsIn hx).mpr ⟨hd, hs, hc⟩) hH)
    obtain ⟨t, ht, hdt, hat, hm'⟩ := hp _ hE hsub hcnt
    have htf := (mem_tuples hx hn).mp ht
    have hu := (mem_tuples hx hm).mpr (isFunc_restrict_of_subset htf hle)
    have he : Same m t (restrict t m) := fun _ hi ↦ (read_restrict htf hle hi).symm
    have hb := hh _ hm' ((FreshBlock.of_distinct hdt hat).mono
      fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
    exact ⟨_, hu, he.distinct (fun _ hi _ hj ↦ hdt _ (hle hi) _ (hle hj)),
      he.avoids (fun _ hi h ↦ hat _ (hle hi) (ZFSet.mem_union.mpr (.inl h))),
      ZFSet.mem_sep.mpr ⟨hu, hb.of_same he.symm⟩⟩
  intro hp D hd hs hc
  obtain ⟨x, -, hdx, hax, hl⟩ := hp _ hd hs hc
  obtain ⟨t, ht, he, hb⟩ := (ZFSet.mem_sep.mp hl).2 _ ((mem_cntSubsetsIn hx).mpr ⟨hd, hs, hc⟩)
  obtain ⟨hdt, hat⟩ := hb.whole (he.distinct hdx) (he.avoids hax)
  exact ⟨_, borel_sub hx (trans omega_mem hn) ha ht, hdt, hat, ht⟩

end TopologyByExample.Forcing.CaptureTraces
