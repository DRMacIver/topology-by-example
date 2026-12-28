/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Theorems.DescriptiveSetTheory.VidnyanszkyFromL
import all TopologyByExample.OpenProblems.Resolved.ProfileCoanalytic
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Failure of the Definable Ideal Axiom under constructibility

Make the selectors of the coanalytic system converge to zero. This gives a
projective topology. The surjection onto the standard Baire space from
the countable power works for both interpretations of the coding topology.
Each countable family in the bounded-width ideal misses
a selector modulo finite sets. For each countable family outside the ideal,
a single sparse set has positive intersection with every member and its
complement is a neighbourhood of zero.

This gives consistency of the implications in TBE-OP-1562 and TBE-OP-1563
by failure of their common premise. The questions about countable groups
when the Definable Ideal Axiom holds remain open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter TopologicalSpace Topology MeasureTheory
open TopologyByExample.Forcing TopologyByExample.DescriptiveSetTheory

namespace TopologyByExample.OpenProblems.Resolved.ProfileSlalom

open QagtPartQ3

noncomputable section

private abbrev top (S : Set Bits) : TopologicalSpace ℕ where
  IsOpen U := 0 ∈ U → ∀ x ∈ S, ∀ᶠ n in atTop, (pick x n : Set ℕ) ⊆ U
  isOpen_univ := fun _ _ _ ↦ Eventually.of_forall fun _ ↦ subset_univ _
  isOpen_inter _ _ h k h0 x hx :=
    ((h h0.1 x hx).and (k h0.2 x hx)).mono fun _ he ↦ subset_inter he.1 he.2
  isOpen_sUnion s hs h0 x hx := by
    obtain ⟨U, hu, hz⟩ := h0
    exact (hs U hu hz x hx).mono fun _ he ↦ he.trans (subset_sUnion_of_mem hu)

private abbrev Space := ℕ → ℕ

private theorem analytic_union {Y : Type} [TopologicalSpace Y] {s t : Set Y}
    (hs : AnalyticSet s) (ht : AnalyticSet t) : AnalyticSet (s ∪ t) := by
  have he : s ∪ t = ⋃ b : Bool, if b then s else t := by ext; simp [or_comm]
  rw [he]
  exact AnalyticSet.iUnion fun b ↦ by cases b <;> assumption

private abbrev std : TopologicalSpace Space := inferInstance

private def projectiveFor (S : Set Bits) (τ : TopologicalSpace Space) : Prop :=
  ∀ C : Set (Set Space), (∀ F, @IsClosed Space τ F → F ∈ C) →
    (∀ A ∈ C, Aᶜ ∈ C) →
    (∀ D ∈ C, ∀ φ : Space → Space, @Continuous Space Space τ τ φ → φ '' D ∈ C) →
    {f : Space | @IsOpen ℕ (top S) {i | f i = 0}} ∈ C

private theorem chain {X Y Z : Type} {tx : TopologicalSpace X} {ty : TopologicalSpace Y}
    {tz : TopologicalSpace Z} {g : Y → Z} {f : X → Y} (hg : @Continuous Y Z ty tz g)
    (hf : @Continuous X Y tx ty f) : @Continuous X Z tx tz (g ∘ f) := hg.comp hf

private theorem projective_aux {S : Set Bits} (hs : AnalyticSet Sᶜ) {τ : TopologicalSpace Space}
    (hId : @Continuous Space Space std τ id) {r : Space → Space} (hr : Function.Surjective r)
    (hR : @Continuous Space Space τ std r) : projectiveFor S τ := by
  let : TopologicalSpace Space := std
  let : PolishSpace Bits := ⟨⟩
  let : PolishSpace Space := ⟨⟩
  obtain ⟨s, hsc, hss⟩ := PolishSpace.exists_nat_nat_continuous_surjective (Space × Bits)
  let g := s ∘ r
  have hg : Continuous g := hsc.comp (chain hR hId)
  have hg' : Function.Surjective g := hss.comp hr
  have hft : @Continuous Space Space τ τ (fun z ↦ (g z).1) :=
    chain (g := id) (f := (fun y ↦ (s y).1) ∘ r) hId (chain hsc.fst hR)
  let f (z) := (g z).1
  let b (z) := (g z).2
  have hf : Continuous f := hg.fst
  have hb : Continuous b := hg.snd
  let P (z : Space) := f z 0 = 0 ∧
    ¬ ∀ᶠ n in atTop, (pick (b z) n : Set ℕ) ⊆ {i | f z i = 0}
  have hp : BPred P := by
    refine bAnd (bDiscrete ((continuous_apply 0).comp hf) (· = 0)) ?_
    apply bNot
    apply bEventually
    intro n
    change BPred (fun z ↦ ∀ i : ℕ, i ∈ pick (b z) n → f z i = 0)
    refine bAll fun i ↦ bImp ?_ (bDiscrete ((continuous_apply i).comp hf) (· = 0))
    change MeasurableSet {z | i ∈ pick (b z) n}
    simp only [pick, readRow, Finset.mem_filter]
    by_cases hi : i ∈ level n
    · simp only [hi, true_and]
      exact ((isOpen_discrete {true}).preimage ((continuous_apply (3 * i)).comp hb)).measurableSet
    simp [hi]
  let D := {z | P z ∧ b z ∈ S}
  have hd : AnalyticSet Dᶜ := by
    have h : Dᶜ = {z | P z}ᶜ ∪ b ⁻¹' Sᶜ := by ext; simp [D, imp_iff_not_or]
    rw [h]
    exact analytic_union (MeasurableSet.compl hp).analyticSet (hs.preimage hb)
  let A := {f : Space | @IsOpen ℕ (top S) {i | f i = 0}}
  have he : Aᶜ = f '' D := by
    ext u
    constructor
    · intro hu
      change ¬ (u 0 = 0 → ∀ x ∈ S, ∀ᶠ n in atTop, (pick x n : Set ℕ) ⊆ {i | u i = 0}) at hu
      obtain ⟨h0, hn⟩ := not_imp.mp hu
      obtain ⟨x, hx⟩ := not_forall.mp hn
      obtain ⟨hs, hn⟩ := not_imp.mp hx
      obtain ⟨z, hz⟩ := hg' (u, x)
      exact ⟨z, by simpa only [D, P, f, b, mem_ofPred_eq, hz] using And.intro ⟨h0, hn⟩ hs,
        congrArg Prod.fst hz⟩
    rintro ⟨z, ⟨⟨h0, hn⟩, hx⟩, rfl⟩ hu
    exact hn (hu h0 (b z) hx)
  intro C hclosed hcompl himage
  have hc : Dᶜ ∈ C := by
    obtain ⟨Y, t, hY, ψ, hψ, he⟩ := analyticSet_iff_exists_polishSpace_range.mp hd
    rw [← he]
    cases isEmpty_or_nonempty Y with
    | inl hi =>
      rw [range_eq_empty ψ]
      exact hclosed _ (@isClosed_empty _ τ)
    | inr hn =>
      obtain ⟨k, hk, hk'⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
      rw [← (hk'.comp hr).range_comp ψ, ← image_univ]
      exact himage _ (hclosed _ (@isClosed_univ _ τ)) _
        (chain (g := id) hId (chain hψ (chain hk hR)))
  have hd' : D ∈ C := by simpa only [compl_compl] using hcompl _ hc
  have hA : Aᶜ ∈ C := he.symm ▸ himage _ hd' f hft
  simpa only [compl_compl] using hcompl _ hA

private theorem projective {S : Set Bits} (hs : AnalyticSet Sᶜ) :
    IsProjectiveTopNat (top S) := by
  let τ : TopologicalSpace Space := @Pi.topologicalSpace ℕ (fun _ ↦ ℕ) fun _ ↦ top S
  let a (i : ℕ) := if (i - 1).unpair.1 = 0 then (i - 1).unpair.2 else 0
  have ha : @Continuous ℕ ℕ (top S) instTopologicalSpaceNat a := by
    rw [continuous_def]
    intro U _ h0 x _
    filter_upwards [eventually_gt_atTop 0] with n hn
    intro i hi
    have hlevel : i ∈ level n := Finset.filter_subset _ _ hi
    obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hlevel
    change a (Nat.pair n k + 1) ∈ U
    change a 0 ∈ U at h0
    simpa [a, Nat.unpair_pair, hn.ne'] using h0
  let r (z : Space) := fun i ↦ a (z i)
  have hr : Function.Surjective r := by
    intro z
    refine ⟨fun i ↦ Nat.pair 0 (z i) + 1, ?_⟩
    ext i
    simp [a, r]
  refine projective_aux (τ := τ) hs ?_ hr ?_
  · let : TopologicalSpace Space := std
    apply continuous_pi (T := fun _ ↦ top S) (f := id) (X := Space)
    intro i
    have h : @Continuous ℕ ℕ instTopologicalSpaceNat (top S) id := by
      rw [continuous_def]
      exact fun _ _ ↦ isOpen_discrete _
    exact chain (g := id) h (continuous_apply i)
  apply continuous_pi (f := r) (X := Space)
  intro i
  exact chain ha (@continuous_apply ℕ (fun _ ↦ ℕ) (fun _ ↦ top S) i)

private def I : Set (Set ℕ) := {U | Small (readRow (bits U))}

private theorem zero : ∅ ∈ I := by
  refine ⟨0, fun n ↦ ?_⟩
  simp [readRow, bits]

private theorem down (A) (ha : A ∈ I) (B : Set ℕ) (hs : B ⊆ A) : B ∈ I := by
  obtain ⟨k, hk⟩ := ha
  refine ⟨k, fun n ↦ le_trans (Finset.card_le_card ?_) (hk n)⟩
  intro i hi
  rw [mem_read_bits] at hi ⊢
  exact ⟨hi.1, hs hi.2⟩

private theorem add (A) (ha : A ∈ I) (B) (hb : B ∈ I) : A ∪ B ∈ I := by
  obtain ⟨k, hk⟩ := ha
  obtain ⟨m, hm⟩ := hb
  refine ⟨k + m, fun n ↦ le_trans (Finset.card_le_card ?_)
    ((Finset.card_union_le _ _).trans (Nat.add_le_add (hk n) (hm n)))⟩
  intro i hi
  rw [mem_read_bits] at hi
  rw [Finset.mem_union, mem_read_bits, mem_read_bits]
  exact hi.2.elim (fun h ↦ Or.inl ⟨hi.1, h⟩) (fun h ↦ Or.inr ⟨hi.1, h⟩)

private theorem handles_family {S : Set Bits} (hs : System S)
    {C : Set (Set ℕ)} (hc : C.Countable) :
    ∃ x ∈ S, (∀ Y ∈ C, Y ∈ I → Apart (pick x) (readRow (bits Y))) ∧
      ∀ Y ∈ C, Y ∉ I → Y \ (flat (omitRow x))ᶜ ∉ I := by
  obtain ⟨u, hu⟩ := (hc.insert ∅).exists_surjective (insert_nonempty _ _)
  obtain ⟨x, hx, he, ha⟩ := hs.handles (fun n ↦ bits (u n).val)
  refine ⟨x, hx, ?_, ?_⟩
  · intro Y hy
    obtain ⟨i, hi⟩ := hu ⟨Y, Or.inr hy⟩
    simpa only [hi, I, mem_ofPred_eq] using he i
  intro Y hy hn hi
  obtain ⟨i, hi'⟩ := hu ⟨Y, Or.inr hy⟩
  have h := ha i
  rw [hi'] at h
  apply h hn
  obtain ⟨k, hk⟩ := hi
  refine ⟨k, fun n ↦ le_trans (Finset.card_le_card ?_) (hk n)⟩
  intro j hj
  obtain ⟨hl, hr⟩ := Finset.mem_inter.mp hj
  rw [mem_read_bits] at hl ⊢
  exact ⟨hl.1, hl.2, fun h ↦ h (mem_iUnion.mpr ⟨n, hr⟩)⟩

/-- Projectivity with the usual Baire topology on the space of codes. -/
@[expose] public def BaireProjective (t : TopologicalSpace ℕ) : Prop :=
  let : TopologicalSpace ℕ := instTopologicalSpaceNat
  ∀ C : Set (Set (ℕ → ℕ)), (∀ F, IsClosed F → F ∈ C) →
    (∀ A ∈ C, Aᶜ ∈ C) →
    (∀ D ∈ C, ∀ φ : (ℕ → ℕ) → (ℕ → ℕ), Continuous φ → φ '' D ∈ C) →
    {f : ℕ → ℕ | @IsOpen ℕ t {i | f i = 0}} ∈ C

/-- The conclusion of the Definable Ideal Axiom at a single space. -/
@[expose] public def Dichotomy (t : TopologicalSpace ℕ) : Prop :=
  ∀ J : Set (Set ℕ), ∅ ∈ J → (∀ A ∈ J, ∀ B ⊆ A, B ∈ J) →
    (∀ A ∈ J, ∀ B ∈ J, A ∪ B ∈ J) → ∀ x : ℕ,
    (∃ C : Set (Set ℕ), C.Countable ∧ C ⊆ J ∧
      ∀ s : ℕ → ℕ, Function.Injective s → Tendsto s atTop (@nhds ℕ t x) →
        ∃ A ∈ C, (range s ∩ A).Infinite) ∨
    ∃ H : Set (Set ℕ), H.Countable ∧ (∀ A ∈ H, A ∉ J) ∧
      ∀ U : Set ℕ, @IsOpen ℕ t U → x ∈ U → ∃ A ∈ H, A \ U ∈ J

/-- A common counterexample for both interpretations of the coding topology. -/
public theorem counterexample (h : VidnyanszkyCoanalyticInduction) :
    ∃ t : TopologicalSpace ℕ, IsProjectiveTopNat t ∧ BaireProjective t ∧ ¬ Dichotomy t := by
  obtain ⟨S, hs⟩ := exists_system h
  have hb : projectiveFor S std :=
    projective_aux hs.codes continuous_id (Function.surjective_id) continuous_id
  refine ⟨top S, projective hs.codes, hb, fun dia ↦ ?_⟩
  rcases dia I zero down add 0 with
    ⟨C, hc, hi, hall⟩ | ⟨C, hc, hi, hall⟩
  · obtain ⟨x, hx, hE, _⟩ := handles_family hs hc
    choose c h using fun n ↦ Finset.card_eq_one.mp (hs.one x hx n)
    have hm (n) : c n ∈ pick x n := by rw [h]; simp
    have hl (n) : c n ∈ level n := Finset.filter_subset _ _ (hm n)
    have hinj : Function.Injective c := fun i j he ↦
      level_unique (hl i) (show c i ∈ level j from he.symm ▸ hl j)
    have ht : Tendsto c atTop (@nhds ℕ (top S) 0) := by
      let : TopologicalSpace ℕ := top S
      rw [tendsto_nhds]
      intro U hu h0
      exact (hu h0 x hx).mono fun n hn ↦ hn (hm n)
    obtain ⟨Y, hy, hn⟩ := hall c hinj ht
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hE Y hy (hi hy))
    apply hn
    apply ((finite_Iio N).image c).subset
    rintro _ ⟨⟨n, rfl⟩, hc⟩
    exact ⟨n, lt_of_not_ge fun hh ↦ Finset.disjoint_left.mp (hN n hh) (hm n)
      (mem_read_bits.mpr ⟨hl n, hc⟩), rfl⟩
  obtain ⟨x, hx, _, hA⟩ := handles_family hs hc
  have hz : 0 ∈ (flat (omitRow x))ᶜ := by
    intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact level_ne_zero (Finset.filter_subset _ _ hn) rfl
  have ho : @IsOpen ℕ (top S) (flat (omitRow x))ᶜ := by
    intro _ u hu
    filter_upwards [hs.apart u hu x hx] with n hn
    intro i hE hA
    obtain ⟨m, hm⟩ := mem_iUnion.mp hA
    obtain rfl : n = m := level_unique (Finset.filter_subset _ _ hE)
      (Finset.filter_subset _ _ hm)
    exact Finset.disjoint_left.mp hn hE hm
  obtain ⟨Y, hy, hk⟩ := hall _ ho hz
  exact hA Y hy (hi Y hy) hk

/-- Coanalytic induction refutes the stated Definable Ideal Axiom. -/
public theorem not_dia (h : VidnyanszkyCoanalyticInduction) : ¬ DefinableIdealAxiom := by
  obtain ⟨t, ht, _, hfail⟩ := counterexample h
  exact fun hd ↦ hfail (hd t ht)

/-- Constructibility makes the premise of TBE-OP-1562 false. -/
public theorem op1562 (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :
    HrusakShibakovProjectiveRemotelySeqGroupC1OrKOmega :=
  fun h ↦ (not_dia (vidnyanszkyCoanalyticInduction_of_satisfies_axL hL) h).elim

/-- Constructibility also makes the premise of TBE-OP-1563 false. -/
public theorem op1563 (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :
    HrusakShibakovProjectiveStronglyGroomedGroupCoreflection :=
  fun h ↦ (not_dia (vidnyanszkyCoanalyticInduction_of_satisfies_axL hL) h).elim

assert_standard_axioms op1562
assert_standard_axioms op1563

end

end TopologyByExample.OpenProblems.Resolved.ProfileSlalom
