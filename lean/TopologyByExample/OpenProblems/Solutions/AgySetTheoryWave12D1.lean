/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.OmegaOne

/-!
# Wave 12D1: Parovičenko's Theorem under CH and Three Flagship `ℕ*` Image Problems

This module proves Parovičenko's theorem under the Continuum Hypothesis (`𝔠 = ℵ₁`) — every
nonempty compact zero-dimensional Hausdorff space with at most `𝔠` clopen sets is a continuous
image of `ℕ*` — and uses it to resolve three A-tier open problems (270 pts):

1. `TBE-OP-0561` (`BellRectangleAlgebraStoneSpaceImageBetaNatRemainder`, A-tier, CH `consistent`):
   The rectangle Boolean algebra on `ℕ^ℕ` has cardinality at most `𝔠`, so its Stone space is
   compact, Hausdorff, zero-dimensional, and of weight at most `𝔠`, hence a continuous image of
   `ℕ*` under CH.
2. `TBE-OP-0760` (`BellExtremallyDisconnectedImageZeroSetNotImageBetaNatRemainder`, A-tier, CH
   `consistent_not`):
   Any nonempty compact Hausdorff extremally disconnected continuous image `K` of a zero-set
   `Z ⊆ ℕ*` is zero-dimensional and has at most `𝔠` clopen sets (via pullback to the compact
   subspace `Z`), hence is a continuous image of `ℕ*` under CH.
3. `TBE-OP-0130` (`DowExtremallyDisconnectedImageBetaNat`, A-tier, CH `consistent_not`):
   The Stone space of the Lebesgue measure algebra on `[0, 1]` is nonempty, compact, Hausdorff,
   extremally disconnected, non-separable, and has at most `𝔠` clopen sets, hence under CH is a
   non-separable extremally disconnected Hausdorff continuous image of `ℕ*`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Function MeasureTheory TopologicalSpace
open scoped Cardinal ENNReal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12D1

/-! ### Cardinality and `ω₁` helpers -/

private theorem mk_omegaOne : #TopologyByExample.OmegaOne = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #TopologyByExample.OmegaOne =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

private theorem infinite_of_mem_free {u : BetaNatRemainder} {A : Set ℕ} (hA : A ∈ u.val) :
    A.Infinite := fun hfin => by
  have hcf : Aᶜ ∈ Filter.cofinite := by rw [Filter.mem_cofinite, compl_compl]; exact hfin
  exact Ultrafilter.compl_mem_iff_notMem.mp (u.property hcf) hA

private theorem mem_free_of_sdiff_finite {u : BetaNatRemainder} {A B : Set ℕ}
    (hA : A ∈ u.val) (hAB : (A \ B).Finite) : B ∈ u.val := by
  have hcof : (A \ B)ᶜ ∈ u.val := u.property (by rw [Filter.mem_cofinite, compl_compl]; exact hAB)
  exact Filter.mem_of_superset (Filter.inter_mem hA hcof) fun x ⟨hxA, hxC⟩ => by
    by_contra hxB; exact hxC ⟨hxA, hxB⟩

/-! ### Section 1: Almost-inclusion and DuBois-Reymond countable separation -/

private def AlmostSub (A B : Set ℕ) : Prop := (A \ B).Finite

private def AlmostEq (A B : Set ℕ) : Prop := AlmostSub A B ∧ AlmostSub B A

private theorem almostSub_refl (A : Set ℕ) : AlmostSub A A := by
  simp [AlmostSub]

private theorem almostSub_of_subset {A B : Set ℕ} (h : A ⊆ B) : AlmostSub A B := by
  simp [AlmostSub, Set.sdiff_eq_empty.mpr h]

private theorem almostSub_trans {A B C : Set ℕ} (h1 : AlmostSub A B) (h2 : AlmostSub B C) :
    AlmostSub A C :=
  (h1.union h2).subset fun n ⟨hnA, hnC⟩ => by
    by_cases hnB : n ∈ B
    · exact Or.inr ⟨hnB, hnC⟩
    · exact Or.inl ⟨hnA, hnB⟩

private theorem almostSub_compl {A B : Set ℕ} (h : AlmostSub A B) : AlmostSub Bᶜ Aᶜ :=
  h.subset fun n ⟨hnB, hnA⟩ => ⟨by by_contra h'; exact hnA h', hnB⟩

private theorem almostSub_inter {A₁ A₂ B₁ B₂ : Set ℕ}
    (h1 : AlmostSub A₁ B₁) (h2 : AlmostSub A₂ B₂) : AlmostSub (A₁ ∩ A₂) (B₁ ∩ B₂) :=
  (h1.union h2).subset fun n ⟨⟨h1n, h2n⟩, hnot⟩ => by
    by_cases hb1 : n ∈ B₁
    · exact Or.inr ⟨h2n, fun hb2 => hnot ⟨hb1, hb2⟩⟩
    · exact Or.inl ⟨h1n, hb1⟩

private theorem almostSub_union {A₁ A₂ B₁ B₂ : Set ℕ}
    (h1 : AlmostSub A₁ B₁) (h2 : AlmostSub A₂ B₂) : AlmostSub (A₁ ∪ A₂) (B₁ ∪ B₂) :=
  (h1.union h2).subset fun n ⟨hn, hnot⟩ => by
    rcases hn with h | h
    · exact Or.inl ⟨h, fun hb => hnot (Or.inl hb)⟩
    · exact Or.inr ⟨h, fun hb => hnot (Or.inr hb)⟩

private theorem almostEq_refl (A : Set ℕ) : AlmostEq A A :=
  ⟨almostSub_refl A, almostSub_refl A⟩

private theorem almostEq_symm {A B : Set ℕ} (h : AlmostEq A B) : AlmostEq B A :=
  ⟨h.2, h.1⟩

private theorem almostEq_trans {A B C : Set ℕ} (h1 : AlmostEq A B) (h2 : AlmostEq B C) :
    AlmostEq A C :=
  ⟨almostSub_trans h1.1 h2.1, almostSub_trans h2.2 h1.2⟩

private theorem almostEq_compl {A B : Set ℕ} (h : AlmostEq A B) : AlmostEq Aᶜ Bᶜ :=
  ⟨almostSub_compl h.2, almostSub_compl h.1⟩

private theorem almostEq_inter {A₁ A₂ B₁ B₂ : Set ℕ}
    (h1 : AlmostEq A₁ B₁) (h2 : AlmostEq A₂ B₂) : AlmostEq (A₁ ∩ A₂) (B₁ ∩ B₂) :=
  ⟨almostSub_inter h1.1 h2.1, almostSub_inter h1.2 h2.2⟩

private theorem almostEq_union {A₁ A₂ B₁ B₂ : Set ℕ}
    (h1 : AlmostEq A₁ B₁) (h2 : AlmostEq A₂ B₂) : AlmostEq (A₁ ∪ A₂) (B₁ ∪ B₂) :=
  ⟨almostSub_union h1.1 h2.1, almostSub_union h1.2 h2.2⟩

private theorem infinite_of_almostSub {A B : Set ℕ} (hA : A.Infinite) (hAB : AlmostSub A B) :
    B.Infinite :=
  (hA.sdiff hAB).mono fun _ hn => by by_contra hB; exact hn.2 ⟨hn.1, hB⟩

/-- DuBois-Reymond countable separation in `𝒫(ℕ)/Fin`: any two countable sequences `A_i ⊆* B_j`
admit an interpolating set `C ⊆ ℕ` with `A_i ⊆* C ⊆* B_j` for all `i, j`. -/
private theorem dubois_reymond_sep (A B : ℕ → Set ℕ)
    (hAB : ∀ i j, AlmostSub (A i) (B j)) :
    ∃ C : Set ℕ, (∀ i, AlmostSub (A i) C) ∧ (∀ j, AlmostSub C (B j)) := by
  refine ⟨⋃ k : ℕ, A k ∩ ⋂ j ∈ Finset.range (k + 1), B j, ?_, ?_⟩
  · intro i
    have hsub : A i \ ⋃ k : ℕ, A k ∩ ⋂ j ∈ Finset.range (k + 1), B j ⊆
        ⋃ j ∈ Finset.range (i + 1), A i \ B j := by
      intro n ⟨hnA, hnC⟩
      simp only [mem_iUnion, mem_inter_iff, mem_iInter] at hnC
      push Not at hnC
      obtain ⟨j, hj, hnj⟩ := hnC i hnA
      exact mem_iUnion₂.mpr ⟨j, hj, hnA, hnj⟩
    exact ((Finset.range (i + 1)).finite_toSet.biUnion fun j _ => hAB i j).subset hsub
  · intro j
    have hsub : (⋃ k : ℕ, A k ∩ ⋂ l ∈ Finset.range (k + 1), B l) \ B j ⊆
        ⋃ k ∈ Finset.range j, A k \ B j := by
      intro n ⟨hnC, hnBj⟩
      simp only [mem_iUnion, mem_inter_iff, mem_iInter] at hnC
      obtain ⟨k, hnAk, hkB⟩ := hnC
      by_cases hkj : k < j
      · exact mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr hkj, hnAk, hnBj⟩
      · exfalso
        exact hnBj (hkB j (Finset.mem_range.mpr (by omega)))
    exact ((Finset.range j).finite_toSet.biUnion fun k _ => hAB k j).subset hsub

/-! ### Section 2: Parovičenko embedding of Boolean algebras of size `≤ ℵ₁` into `𝒫(ℕ)/Fin` -/

private structure IsSubalgModFin {B : Type} [BooleanAlgebra B]
    (S : Set B) (f : S → Set ℕ) : Prop where
  bot_mem : (⊥ : B) ∈ S
  compl_mem : ∀ {a}, a ∈ S → aᶜ ∈ S
  inf_mem : ∀ {a b}, a ∈ S → b ∈ S → a ⊓ b ∈ S
  map_bot : (f ⟨⊥, bot_mem⟩).Finite
  map_compl : ∀ a : S, AlmostEq (f ⟨a.valᶜ, compl_mem a.property⟩) (f a)ᶜ
  map_inf : ∀ a b : S, AlmostEq (f ⟨a.val ⊓ b.val, inf_mem a.property b.property⟩) (f a ∩ f b)
  map_inf_of_ne_bot : ∀ a : S, a.val ≠ ⊥ → (f a).Infinite

namespace IsSubalgModFin

variable {B : Type} [BooleanAlgebra B] {S : Set B} {f : S → Set ℕ}

private theorem top_mem (h : IsSubalgModFin S f) : (⊤ : B) ∈ S := by
  rw [← compl_bot]; exact h.compl_mem h.bot_mem

private theorem sup_mem (h : IsSubalgModFin S f) {a b : B} (ha : a ∈ S) (hb : b ∈ S) :
    a ⊔ b ∈ S := by
  have heq : a ⊔ b = (aᶜ ⊓ bᶜ)ᶜ := by simp [compl_inf]
  rw [heq]; exact h.compl_mem (h.inf_mem (h.compl_mem ha) (h.compl_mem hb))

private theorem map_sup (h : IsSubalgModFin S f) (a b : S) :
    AlmostEq (f ⟨a.val ⊔ b.val, h.sup_mem a.property b.property⟩) (f a ∪ f b) := by
  have heq : (⟨a.val ⊔ b.val, h.sup_mem a.property b.property⟩ : S) =
      ⟨(a.valᶜ ⊓ b.valᶜ)ᶜ, h.compl_mem (h.inf_mem (h.compl_mem a.property)
        (h.compl_mem b.property))⟩ := by
    ext; simp [compl_inf]
  rw [heq]
  have h1 := h.map_compl ⟨a.valᶜ ⊓ b.valᶜ, h.inf_mem (h.compl_mem a.property)
    (h.compl_mem b.property)⟩
  have h2 := almostEq_compl (h.map_inf ⟨a.valᶜ, h.compl_mem a.property⟩
    ⟨b.valᶜ, h.compl_mem b.property⟩)
  have h3 := almostEq_compl (almostEq_inter (h.map_compl a) (h.map_compl b))
  refine almostEq_trans h1 (almostEq_trans h2 (almostEq_trans h3 ?_))
  rw [compl_inter, compl_compl, compl_compl]
  exact almostEq_refl _

private theorem map_mono (h : IsSubalgModFin S f) {a b : S} (hle : a.val ≤ b.val) :
    AlmostSub (f a) (f b) := by
  have heq : (⟨a.val ⊓ b.val, h.inf_mem a.property b.property⟩ : S) = a := by
    ext; exact inf_eq_left.mpr hle
  have hinf := h.map_inf a b
  rw [heq] at hinf
  exact almostSub_trans hinf.1 (almostSub_of_subset inter_subset_right)

private theorem map_sdiff_infinite (h : IsSubalgModFin S f) {a b : S} (hne : a.val ⊓ b.valᶜ ≠ ⊥) :
    (f a \ f b).Infinite := by
  have h1 : (f ⟨a.val ⊓ b.valᶜ, h.inf_mem a.property (h.compl_mem b.property)⟩).Infinite :=
    h.map_inf_of_ne_bot _ hne
  have h2 := almostSub_trans (h.map_inf a ⟨b.valᶜ, h.compl_mem b.property⟩).1
    (almostSub_inter (almostSub_refl (f a)) (h.map_compl b).1)
  exact infinite_of_almostSub h1 h2

end IsSubalgModFin

private theorem split_upper_inter_infinite {B : Type} [BooleanAlgebra B]
    {S : Set B} {f : S → Set ℕ} (hf : IsSubalgModFin S f) (x : B)
    (eU : ℕ → {b : S | x ≤ b.val}) (p : S) (hp : p.val ⊓ x ≠ ⊥) (k : ℕ) :
    (f p ∩ ⋂ j ∈ Finset.range (k + 1), f (eU j).val).Infinite := by
  have hmeet : ∀ F : Finset ℕ, ∃ b : S, x ≤ b.val ∧
      AlmostSub (f b) (⋂ j ∈ F, f (eU j).val) := by
    intro F
    induction F using Finset.cons_induction with
    | empty => exact ⟨⟨⊤, hf.top_mem⟩, le_top, by simp [AlmostSub]⟩
    | cons j s hjs ih =>
      obtain ⟨b₀, hb₀, hsub₀⟩ := ih
      refine ⟨⟨(eU j).val.val ⊓ b₀.val, hf.inf_mem (eU j).val.property b₀.property⟩,
        le_inf (eU j).property hb₀, ?_⟩
      refine almostSub_trans (hf.map_inf (eU j).val b₀).1 ?_
      have h1 := almostSub_inter (almostSub_refl (f (eU j).val)) hsub₀
      exact almostSub_trans h1 (almostSub_of_subset (by
        intro n ⟨hnj, hns⟩; simp only [Finset.mem_cons, iInter_iInter_eq_or_left]
        exact ⟨hnj, hns⟩))
  obtain ⟨b, hb, hsub⟩ := hmeet (Finset.range (k + 1))
  have hne : p.val ⊓ b.val ≠ ⊥ := by
    intro hbot
    exact hp (le_bot_iff.mp ((inf_le_inf_left p.val hb).trans hbot.le))
  have hinf := hf.map_inf_of_ne_bot ⟨p.val ⊓ b.val, hf.inf_mem p.property b.property⟩ hne
  exact infinite_of_almostSub hinf
    (almostSub_trans (hf.map_inf p b).1 (almostSub_inter (almostSub_refl (f p)) hsub))

private theorem split_lower_sdiff_infinite {B : Type} [BooleanAlgebra B]
    {S : Set B} {f : S → Set ℕ} (hf : IsSubalgModFin S f) (x : B)
    (eL : ℕ → {a : S | a.val ≤ x}) (q : S) (hq : q.val ⊓ xᶜ ≠ ⊥) (k : ℕ) :
    (f q \ ⋃ i ∈ Finset.range (k + 1), f (eL i).val).Infinite := by
  have hjoin : ∀ F : Finset ℕ, ∃ a : S, a.val ≤ x ∧
      AlmostSub (⋃ i ∈ F, f (eL i).val) (f a) := by
    intro F
    induction F using Finset.cons_induction with
    | empty => exact ⟨⟨⊥, hf.bot_mem⟩, bot_le, by simp [AlmostSub]⟩
    | cons i s his ih =>
      obtain ⟨a₀, ha₀, hsub₀⟩ := ih
      refine ⟨⟨(eL i).val.val ⊔ a₀.val, hf.sup_mem (eL i).val.property a₀.property⟩,
        sup_le (eL i).property ha₀, ?_⟩
      refine almostSub_trans ?_ (hf.map_sup (eL i).val a₀).2
      have h1 := almostSub_union (almostSub_refl (f (eL i).val)) hsub₀
      exact almostSub_trans (almostSub_of_subset (by
        intro n hn; simp only [Finset.mem_cons, iUnion_iUnion_eq_or_left] at hn; exact hn)) h1
  obtain ⟨a, ha, hsub⟩ := hjoin (Finset.range (k + 1))
  have hne : q.val ⊓ a.valᶜ ≠ ⊥ := by
    intro hbot
    exact hq (le_bot_iff.mp ((inf_le_inf_left q.val (compl_le_compl ha)).trans hbot.le))
  have hinf := hf.map_sdiff_infinite hne
  exact infinite_of_almostSub hinf (hsub.subset fun n ⟨⟨hnq, hna⟩, hnot⟩ => by
    have hmem : n ∈ ⋃ i ∈ Finset.range (k + 1), f (eL i).val := by
      by_contra h'; exact hnot ⟨hnq, h'⟩
    exact ⟨hmem, hna⟩)

/-- Key one-step interpolation lemma for Parovičenko's embedding. -/
private theorem exists_split_element {B : Type} [BooleanAlgebra B]
    {S : Set B} (hScnt : S.Countable) {f : S → Set ℕ} (hf : IsSubalgModFin S f) (x : B) :
    ∃ C : Set ℕ,
      (∀ a : S, a.val ≤ x → AlmostSub (f a) C) ∧
      (∀ b : S, x ≤ b.val → AlmostSub C (f b)) ∧
      (∀ p : S, p.val ⊓ x ≠ ⊥ → (f p ∩ C).Infinite) ∧
      (∀ q : S, q.val ⊓ xᶜ ≠ ⊥ → (f q \ C).Infinite) := by
  classical
  have : Countable S := hScnt.to_subtype
  let L : Set S := {a : S | a.val ≤ x}
  let U : Set S := {b : S | x ≤ b.val}
  have hLne : L.Nonempty := ⟨⟨⊥, hf.bot_mem⟩, bot_le⟩
  have hUne : U.Nonempty := ⟨⟨⊤, hf.top_mem⟩, le_top⟩
  have : Nonempty L := hLne.to_subtype
  have : Nonempty U := hUne.to_subtype
  obtain ⟨eL, heL⟩ := exists_surjective_nat L
  obtain ⟨eU, heU⟩ := exists_surjective_nat U
  obtain ⟨C₀, hC₀L, hC₀U⟩ := dubois_reymond_sep (fun i => f (eL i).val) (fun j => f (eU j).val)
    fun i j => hf.map_mono ((eL i).property.trans (eU j).property)
  let P' : Set S := {p : S | p.val ⊓ x ≠ ⊥ ∧ ∀ a : S, a.val ≤ x → p.val ⊓ a.val = ⊥}
  let Q' : Set S := {q : S | q.val ⊓ xᶜ ≠ ⊥ ∧ ∀ b : S, x ≤ b.val → q.val ≤ b.val}
  let eP : ℕ → Option P' := fun n =>
    if h : P'.Nonempty then
      have : Nonempty P' := h.to_subtype
      some ((Classical.choose (exists_surjective_nat P')) (Nat.unpair n).1)
    else none
  let eQ : ℕ → Option Q' := fun n =>
    if h : Q'.Nonempty then
      have : Nonempty Q' := h.to_subtype
      some ((Classical.choose (exists_surjective_nat Q')) (Nat.unpair n).1)
    else none
  have hpickP : ∀ (k m : ℕ), ∃ u : ℕ, m ≤ u ∧
      ∀ p : P', eP k = some p → u ∈ f p.val ∩ ⋂ j ∈ Finset.range (k + 1), f (eU j).val := by
    intro k m
    cases h : eP k with
    | none => exact ⟨m, le_rfl, fun _ hp => by simp at hp⟩
    | some p =>
      obtain ⟨u, hu, hum⟩ := (split_upper_inter_infinite hf x eU p.val p.property.1 k).exists_gt m
      exact ⟨u, hum.le, fun p' hp => by cases hp; exact hu⟩
  have hpickQ : ∀ (k m : ℕ), ∃ v : ℕ, m ≤ v ∧
      ∀ q : Q', eQ k = some q → v ∈ f q.val \ ⋃ i ∈ Finset.range (k + 1), f (eL i).val := by
    intro k m
    cases h : eQ k with
    | none => exact ⟨m, le_rfl, fun _ hq => by simp at hq⟩
    | some q =>
      obtain ⟨v, hv, hvm⟩ := (split_lower_sdiff_infinite hf x eL q.val q.property.1 k).exists_gt m
      exact ⟨v, hvm.le, fun q' hq => by cases hq; exact hv⟩
  let uv : ℕ → ℕ × ℕ := Nat.rec
    (let u0 := Classical.choose (hpickP 0 0)
     let v0 := Classical.choose (hpickQ 0 (u0 + 1))
     (u0, v0))
    (fun k prev =>
     let uk := Classical.choose (hpickP (k + 1) (prev.2 + 1))
     let vk := Classical.choose (hpickQ (k + 1) (uk + 1))
     (uk, vk))
  have huv_lt : ∀ k : ℕ, (uv k).1 < (uv k).2 := by
    intro k
    cases k with
    | zero => exact Nat.succ_le_iff.mp (Classical.choose_spec (hpickQ 0 _)).1
    | succ k => exact Nat.succ_le_iff.mp (Classical.choose_spec (hpickQ (k + 1) _)).1
  have huv_step : ∀ k : ℕ, (uv k).2 < (uv (k + 1)).1 := fun k =>
    Nat.succ_le_iff.mp (Classical.choose_spec (hpickP (k + 1) ((uv k).2 + 1))).1
  have huv_mono2 : StrictMono (fun k => (uv k).2) :=
    strictMono_nat_of_lt_succ fun k => (huv_step k).trans (huv_lt (k + 1))
  have huv_mono1 : StrictMono (fun k => (uv k).1) :=
    strictMono_nat_of_lt_succ fun k => (huv_lt k).trans (huv_step k)
  have huv_disj : ∀ j k : ℕ, (uv j).1 ≠ (uv k).2 := by
    intro j k heq
    rcases le_or_gt j k with hjk | hkj
    · have := (huv_mono1.monotone hjk).trans_lt (huv_lt k); omega
    · have := (huv_mono2.monotone (Nat.le_pred_of_lt hkj)).trans_lt
        (by simpa [Nat.sub_add_cancel (Nat.zero_lt_of_lt hkj)] using huv_step (j - 1))
      omega
  have hu_spec : ∀ (k : ℕ) (p : P'), eP k = some p →
      (uv k).1 ∈ f p.val ∩ ⋂ j ∈ Finset.range (k + 1), f (eU j).val := by
    intro k p hp
    cases k with
    | zero => exact (Classical.choose_spec (hpickP 0 0)).2 p hp
    | succ k => exact (Classical.choose_spec (hpickP (k + 1) ((uv k).2 + 1))).2 p hp
  have hv_spec : ∀ (k : ℕ) (q : Q'), eQ k = some q →
      (uv k).2 ∈ f q.val \ ⋃ i ∈ Finset.range (k + 1), f (eL i).val := by
    intro k q hq
    cases k with
    | zero => exact (Classical.choose_spec (hpickQ 0 _)).2 q hq
    | succ k => exact (Classical.choose_spec (hpickQ (k + 1) _)).2 q hq
  let E₁ : Set ℕ := {n | ∃ k, (eP k).isSome ∧ n = (uv k).1}
  let E₂ : Set ℕ := {n | ∃ k, (eQ k).isSome ∧ n = (uv k).2}
  let C : Set ℕ := (C₀ ∪ E₁) \ E₂
  have hCL : ∀ a : S, a.val ≤ x → AlmostSub (f a) C := by
    intro a ha
    obtain ⟨i, hi⟩ := heL ⟨a, ha⟩
    have hE₂ : (f a ∩ E₂).Finite := by
      have hsub : f a ∩ E₂ ⊆ (Finset.range i).image (fun k => (uv k).2) := by
        rintro n ⟨hna, k, hk, rfl⟩
        rcases Option.isSome_iff_exists.mp hk with ⟨q, hq⟩
        by_contra hnot
        have hki : i ≤ k := by
          by_contra hlt
          exact hnot (Finset.mem_coe.mpr
            (Finset.mem_image_of_mem _ (Finset.mem_range.mpr (by omega))))
        exact (hv_spec k q hq).2 (mem_iUnion₂.mpr
          ⟨i, Finset.mem_range.mpr (by omega), by simpa [hi] using hna⟩)
      exact ((Finset.range i).image (fun k => (uv k).2)).finite_toSet.subset hsub
    have hL₀ : AlmostSub (f a) C₀ := by simpa [hi] using hC₀L i
    exact (hL₀.union hE₂).subset fun n ⟨hna, hnC⟩ => by
      by_cases hn2 : n ∈ E₂
      · exact Or.inr ⟨hna, hn2⟩
      · exact Or.inl ⟨hna, fun h0 => hnC ⟨Or.inl h0, hn2⟩⟩
  have hCU : ∀ b : S, x ≤ b.val → AlmostSub C (f b) := by
    intro b hb
    obtain ⟨j, hj⟩ := heU ⟨b, hb⟩
    have hE₁ : (E₁ \ f b).Finite := by
      have hsub : E₁ \ f b ⊆ (Finset.range j).image (fun k => (uv k).1) := by
        rintro n ⟨⟨k, hk, rfl⟩, hnb⟩
        rcases Option.isSome_iff_exists.mp hk with ⟨p, hp⟩
        by_contra hnot
        have hkj : j ≤ k := by
          by_contra hlt
          exact hnot (Finset.mem_coe.mpr
            (Finset.mem_image_of_mem _ (Finset.mem_range.mpr (by omega))))
        have hbj := mem_iInter₂.mp (hu_spec k p hp).2 j (Finset.mem_range.mpr (by omega))
        rw [hj] at hbj
        exact hnb hbj
      exact ((Finset.range j).image (fun k => (uv k).1)).finite_toSet.subset hsub
    have hU₀ : AlmostSub C₀ (f b) := by simpa [hj] using hC₀U j
    exact (hU₀.union hE₁).subset fun n ⟨⟨hn01, _⟩, hnb⟩ => by
      rcases hn01 with h0 | h1
      · exact Or.inl ⟨h0, hnb⟩
      · exact Or.inr ⟨h1, hnb⟩
  refine ⟨C, hCL, hCU, ?_, ?_⟩
  · intro p hp
    by_cases hex : ∃ a : S, a.val ≤ x ∧ p.val ⊓ a.val ≠ ⊥
    · obtain ⟨a, hax, hpa⟩ := hex
      have hinf := hf.map_inf_of_ne_bot ⟨p.val ⊓ a.val, hf.inf_mem p.property a.property⟩ hpa
      exact infinite_of_almostSub hinf
        (almostSub_trans (hf.map_inf p a).1 (almostSub_inter (almostSub_refl (f p)) (hCL a hax)))
    · push Not at hex
      have hpP : p ∈ P' := ⟨hp, hex⟩
      have hPne : P'.Nonempty := ⟨p, hpP⟩
      have : Nonempty P' := hPne.to_subtype
      obtain ⟨m, hm⟩ := Classical.choose_spec (exists_surjective_nat P') ⟨p, hpP⟩
      have hinj : Injective (fun t : ℕ => (uv (Nat.pair m t)).1) :=
        huv_mono1.injective.comp fun t₁ t₂ ht => by
          have := congrArg Nat.unpair ht
          simp only [Nat.unpair_pair, Prod.mk.injEq] at this
          exact this.2
      refine (Set.infinite_range_of_injective hinj).mono ?_
      rintro _ ⟨t, rfl⟩
      have hePt : eP (Nat.pair m t) = some ⟨p, hpP⟩ := by
        simp only [eP, hPne, ↓reduceDIte, Nat.unpair_pair, hm]
      refine ⟨(hu_spec (Nat.pair m t) ⟨p, hpP⟩ hePt).1,
        Or.inr ⟨Nat.pair m t, by simp [hePt], rfl⟩, ?_⟩
      rintro ⟨k, _, heq⟩
      exact huv_disj (Nat.pair m t) k heq
  · intro q hq
    by_cases hex : ∃ b : S, x ≤ b.val ∧ q.val ⊓ b.valᶜ ≠ ⊥
    · obtain ⟨b, hxb, hqb⟩ := hex
      have hinf := hf.map_sdiff_infinite hqb
      exact infinite_of_almostSub hinf
        (almostSub_inter (almostSub_refl (f q)) (almostSub_compl (hCU b hxb)))
    · push Not at hex
      have hqQ : q ∈ Q' := ⟨hq, fun b hxb => by
        have h0 := hex b hxb
        rwa [← _root_.sdiff_eq, sdiff_eq_bot_iff] at h0⟩
      have hQne : Q'.Nonempty := ⟨q, hqQ⟩
      have : Nonempty Q' := hQne.to_subtype
      obtain ⟨m, hm⟩ := Classical.choose_spec (exists_surjective_nat Q') ⟨q, hqQ⟩
      have hinj : Injective (fun t : ℕ => (uv (Nat.pair m t)).2) :=
        huv_mono2.injective.comp fun t₁ t₂ ht => by
          have := congrArg Nat.unpair ht
          simp only [Nat.unpair_pair, Prod.mk.injEq] at this
          exact this.2
      refine (Set.infinite_range_of_injective hinj).mono ?_
      rintro _ ⟨t, rfl⟩
      have heQt : eQ (Nat.pair m t) = some ⟨q, hqQ⟩ := by
        simp only [eQ, hQne, ↓reduceDIte, Nat.unpair_pair, hm]
      exact ⟨(hv_spec (Nat.pair m t) ⟨q, hqQ⟩ heQt).1,
        fun hC => hC.2 ⟨Nat.pair m t, by simp [heQt], rfl⟩⟩

/-- Extend a mod-Fin embedding of a countable subalgebra `S ⊆ B` literally to the subalgebra
generated by `S ∪ {x}`. -/
private theorem extend_subalg_one {B : Type} [BooleanAlgebra B]
    {S : Set B} (hScnt : S.Countable) {f : S → Set ℕ} (hf : IsSubalgModFin S f) (x : B) :
    ∃ (S' : Set B) (f' : S' → Set ℕ) (hsub : S ⊆ S'),
      x ∈ S' ∧ S'.Countable ∧ IsSubalgModFin S' f' ∧
      ∀ (a : B) (ha : a ∈ S), f' ⟨a, hsub ha⟩ = f ⟨a, ha⟩ := by
  classical
  obtain ⟨C, hCL, hCU, hCP, hCQ⟩ := exists_split_element hScnt hf x
  let S' : Set B := {y : B | ∃ a b : S, y = (a.val ⊓ x) ⊔ (b.val ⊓ xᶜ)}
  have hsub : S ⊆ S' := fun a ha => ⟨⟨a, ha⟩, ⟨a, ha⟩, by
    rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]⟩
  have hxS' : x ∈ S' := ⟨⟨⊤, hf.top_mem⟩, ⟨⊥, hf.bot_mem⟩, by simp⟩
  have hS'cnt : S'.Countable := by
    have hprod : (Set.range fun p : S × S => (p.1.val ⊓ x) ⊔ (p.2.val ⊓ xᶜ)).Countable := by
      have : Countable S := hScnt.to_subtype
      exact Set.countable_range _
    exact hprod.mono fun y hy => by rcases hy with ⟨a, b, rfl⟩; exact ⟨(a, b), rfl⟩
  have hwell : ∀ a₁ b₁ a₂ b₂ : S,
      (a₁.val ⊓ x) ⊔ (b₁.val ⊓ xᶜ) = (a₂.val ⊓ x) ⊔ (b₂.val ⊓ xᶜ) →
      AlmostEq ((f a₁ ∩ C) ∪ (f b₁ \ C)) ((f a₂ ∩ C) ∪ (f b₂ \ C)) := by
    intro a₁ b₁ a₂ b₂ heq
    have hax : a₁.val ⊓ x = a₂.val ⊓ x := by
      have := congrArg (· ⊓ x) heq
      simp only [inf_sup_right, inf_assoc, inf_idem, compl_inf_self, inf_bot_eq, sup_bot_eq] at this
      exact this
    have hbx : b₁.val ⊓ xᶜ = b₂.val ⊓ xᶜ := by
      have := congrArg (· ⊓ xᶜ) heq
      simp only [inf_sup_right, inf_assoc, inf_idem, inf_compl_self, inf_bot_eq, bot_sup_eq] at this
      exact this
    have hsub1 : ∀ u v : S, u.val ⊓ x = v.val ⊓ x → AlmostSub (f u ∩ C) (f v ∩ C) := by
      intro u v huv
      have hle : x ≤ (u.val ⊓ v.valᶜ)ᶜ := by
        rw [le_compl_iff_disjoint_left, disjoint_iff]
        calc (u.val ⊓ v.valᶜ) ⊓ x = (u.val ⊓ x) ⊓ v.valᶜ := by ac_rfl
          _ = (v.val ⊓ x) ⊓ v.valᶜ := by rw [huv]
          _ = (v.val ⊓ v.valᶜ) ⊓ x := by ac_rfl
          _ = ⊥ := by simp
      have hCU' := hCU ⟨(u.val ⊓ v.valᶜ)ᶜ, hf.compl_mem (hf.inf_mem u.property
        (hf.compl_mem v.property))⟩ hle
      have hfeq := almostEq_trans (hf.map_compl ⟨u.val ⊓ v.valᶜ,
        hf.inf_mem u.property (hf.compl_mem v.property)⟩)
        (almostEq_compl (almostEq_trans (hf.map_inf u ⟨v.valᶜ, hf.compl_mem v.property⟩)
          (almostEq_inter (almostEq_refl (f u)) (hf.map_compl v))))
      have hCuv : AlmostSub C (f u ∩ (f v)ᶜ)ᶜ := almostSub_trans hCU' hfeq.1
      exact hCuv.subset fun n ⟨⟨hnu, hnC⟩, hnot⟩ =>
        ⟨hnC, fun h => h ⟨hnu, fun hnv => hnot ⟨hnv, hnC⟩⟩⟩
    have hsub2 : ∀ u v : S, u.val ⊓ xᶜ = v.val ⊓ xᶜ → AlmostSub (f u \ C) (f v \ C) := by
      intro u v huv
      have hle : u.val ⊓ v.valᶜ ≤ x := by
        rw [← sdiff_eq_bot_iff, _root_.sdiff_eq]
        calc (u.val ⊓ v.valᶜ) ⊓ xᶜ = (u.val ⊓ xᶜ) ⊓ v.valᶜ := by ac_rfl
          _ = (v.val ⊓ xᶜ) ⊓ v.valᶜ := by rw [huv]
          _ = (v.val ⊓ v.valᶜ) ⊓ xᶜ := by ac_rfl
          _ = ⊥ := by simp
      have hCL' := hCL ⟨u.val ⊓ v.valᶜ, hf.inf_mem u.property (hf.compl_mem v.property)⟩ hle
      have hfeq := almostEq_trans (hf.map_inf u ⟨v.valᶜ, hf.compl_mem v.property⟩)
        (almostEq_inter (almostEq_refl (f u)) (hf.map_compl v))
      have huvC : AlmostSub (f u ∩ (f v)ᶜ) C := almostSub_trans hfeq.2 hCL'
      exact huvC.subset fun n ⟨⟨hnu, hnC⟩, hnot⟩ =>
        ⟨⟨hnu, fun hnv => hnot ⟨hnv, hnC⟩⟩, hnC⟩
    exact ⟨almostSub_union (hsub1 a₁ a₂ hax) (hsub2 b₁ b₂ hbx),
      almostSub_union (hsub1 a₂ a₁ hax.symm) (hsub2 b₂ b₁ hbx.symm)⟩
  let f' : S' → Set ℕ := fun y =>
    if hy : y.val ∈ S then f ⟨y.val, hy⟩
    else
      let a := Classical.choose y.property
      let b := Classical.choose (Classical.choose_spec y.property)
      (f a ∩ C) ∪ (f b \ C)
  have hf'_eq : ∀ (y : S') (a b : S), y.val = (a.val ⊓ x) ⊔ (b.val ⊓ xᶜ) →
      AlmostEq (f' y) ((f a ∩ C) ∪ (f b \ C)) := by
    intro y a b hy
    dsimp only [f']
    split_ifs with hmem
    · have h1 := hwell ⟨y.val, hmem⟩ ⟨y.val, hmem⟩ a b (by
        rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]; exact hy)
      have hset : (f ⟨y.val, hmem⟩ ∩ C) ∪ (f ⟨y.val, hmem⟩ \ C) = f ⟨y.val, hmem⟩ := by
        ext n; by_cases h : n ∈ C <;> simp
      rwa [hset] at h1
    · let a₀ := Classical.choose y.property
      let b₀ := Classical.choose (Classical.choose_spec y.property)
      have hy₀ : y.val = (a₀.val ⊓ x) ⊔ (b₀.val ⊓ xᶜ) :=
        Classical.choose_spec (Classical.choose_spec y.property)
      exact hwell a₀ b₀ a b (hy₀.symm.trans hy)
  have hS'_bot : (⊥ : B) ∈ S' := hsub hf.bot_mem
  have hcompl_id : ∀ u v : B, ((u ⊓ x) ⊔ (v ⊓ xᶜ))ᶜ = (uᶜ ⊓ x) ⊔ (vᶜ ⊓ xᶜ) := by
    intro u v
    rw [compl_sup, compl_inf, compl_inf, compl_compl]
    apply le_antisymm
    · calc (uᶜ ⊔ xᶜ) ⊓ (vᶜ ⊔ x)
          = ((uᶜ ⊔ xᶜ) ⊓ vᶜ) ⊔ ((uᶜ ⊔ xᶜ) ⊓ x) := inf_sup_left _ _ _
        _ = ((uᶜ ⊓ vᶜ) ⊔ (xᶜ ⊓ vᶜ)) ⊔ ((uᶜ ⊓ x) ⊔ (xᶜ ⊓ x)) := by
            rw [inf_sup_right, inf_sup_right]
        _ = ((uᶜ ⊓ vᶜ) ⊔ (vᶜ ⊓ xᶜ)) ⊔ (uᶜ ⊓ x) := by simp [inf_comm xᶜ vᶜ]
        _ ≤ (uᶜ ⊓ x) ⊔ (vᶜ ⊓ xᶜ) := by
            refine sup_le (sup_le ?_ le_sup_right) le_sup_left
            calc uᶜ ⊓ vᶜ = (uᶜ ⊓ vᶜ) ⊓ (x ⊔ xᶜ) := by simp
              _ = ((uᶜ ⊓ vᶜ) ⊓ x) ⊔ ((uᶜ ⊓ vᶜ) ⊓ xᶜ) := inf_sup_left _ _ _
              _ ≤ (uᶜ ⊓ x) ⊔ (vᶜ ⊓ xᶜ) :=
                sup_le_sup (inf_le_inf_right x inf_le_left) (inf_le_inf_right xᶜ inf_le_right)
    · refine sup_le ?_ ?_
      · exact le_inf (inf_le_left.trans le_sup_left) (inf_le_right.trans le_sup_right)
      · exact le_inf (inf_le_right.trans le_sup_right) (inf_le_left.trans le_sup_left)
  have hinf_id : ∀ u₁ v₁ u₂ v₂ : B,
      ((u₁ ⊓ x) ⊔ (v₁ ⊓ xᶜ)) ⊓ ((u₂ ⊓ x) ⊔ (v₂ ⊓ xᶜ)) =
      ((u₁ ⊓ u₂) ⊓ x) ⊔ ((v₁ ⊓ v₂) ⊓ xᶜ) := by
    intro u₁ v₁ u₂ v₂
    rw [inf_sup_left, inf_sup_right, inf_sup_right]
    have h1 : (u₁ ⊓ x) ⊓ (u₂ ⊓ x) = (u₁ ⊓ u₂) ⊓ x := by ac_rfl
    have h2 : (v₁ ⊓ xᶜ) ⊓ (u₂ ⊓ x) = ⊥ := by
      calc (v₁ ⊓ xᶜ) ⊓ (u₂ ⊓ x) = (v₁ ⊓ u₂) ⊓ (xᶜ ⊓ x) := by ac_rfl
        _ = ⊥ := by simp
    have h3 : (u₁ ⊓ x) ⊓ (v₂ ⊓ xᶜ) = ⊥ := by
      calc (u₁ ⊓ x) ⊓ (v₂ ⊓ xᶜ) = (u₁ ⊓ v₂) ⊓ (x ⊓ xᶜ) := by ac_rfl
        _ = ⊥ := by simp
    have h4 : (v₁ ⊓ xᶜ) ⊓ (v₂ ⊓ xᶜ) = (v₁ ⊓ v₂) ⊓ xᶜ := by ac_rfl
    rw [h1, h2, h3, h4, sup_bot_eq, bot_sup_eq]
  have hS'_compl : ∀ {y}, y ∈ S' → yᶜ ∈ S' := by
    rintro y ⟨a, b, rfl⟩
    exact ⟨⟨a.valᶜ, hf.compl_mem a.property⟩, ⟨b.valᶜ, hf.compl_mem b.property⟩,
      hcompl_id a.val b.val⟩
  have hS'_inf : ∀ {y z}, y ∈ S' → z ∈ S' → y ⊓ z ∈ S' := by
    rintro y z ⟨a₁, b₁, rfl⟩ ⟨a₂, b₂, rfl⟩
    exact ⟨⟨a₁.val ⊓ a₂.val, hf.inf_mem a₁.property a₂.property⟩,
      ⟨b₁.val ⊓ b₂.val, hf.inf_mem b₁.property b₂.property⟩, hinf_id a₁.val b₁.val a₂.val b₂.val⟩
  have hf'_ok : IsSubalgModFin S' f' :=
    { bot_mem := hS'_bot
      compl_mem := hS'_compl
      inf_mem := hS'_inf
      map_bot := by simp only [f', hf.bot_mem, ↓reduceDIte]; exact hf.map_bot
      map_compl := fun y => by
        rcases y.property with ⟨a, b, hy⟩
        have hc : y.valᶜ = (a.valᶜ ⊓ x) ⊔ (b.valᶜ ⊓ xᶜ) := by rw [hy]; exact hcompl_id a.val b.val
        have h1 := hf'_eq ⟨y.valᶜ, hS'_compl y.property⟩ ⟨a.valᶜ, hf.compl_mem a.property⟩
          ⟨b.valᶜ, hf.compl_mem b.property⟩ hc
        have h2 := almostEq_union (almostEq_inter (hf.map_compl a) (almostEq_refl C))
          (almostEq_inter (hf.map_compl b) (almostEq_refl Cᶜ))
        have h3 := almostEq_compl (hf'_eq y a b hy)
        refine almostEq_trans h1 (almostEq_trans h2 (almostEq_trans ?_ (almostEq_symm h3)))
        have hset : ((f a)ᶜ ∩ C) ∪ ((f b)ᶜ ∩ Cᶜ) = ((f a ∩ C) ∪ (f b \ C))ᶜ := by
          ext n; by_cases hn : n ∈ C <;> simp [hn]
        rw [hset]; exact almostEq_refl _
      map_inf := fun y z => by
        rcases y.property with ⟨a₁, b₁, hy⟩
        rcases z.property with ⟨a₂, b₂, hz⟩
        have hinf_eq : y.val ⊓ z.val = ((a₁.val ⊓ a₂.val) ⊓ x) ⊔ ((b₁.val ⊓ b₂.val) ⊓ xᶜ) := by
          rw [hy, hz]; exact hinf_id a₁.val b₁.val a₂.val b₂.val
        have h1 := hf'_eq ⟨y.val ⊓ z.val, hS'_inf y.property z.property⟩
          ⟨a₁.val ⊓ a₂.val, hf.inf_mem a₁.property a₂.property⟩
          ⟨b₁.val ⊓ b₂.val, hf.inf_mem b₁.property b₂.property⟩ hinf_eq
        have h2 := almostEq_union (almostEq_inter (hf.map_inf a₁ a₂) (almostEq_refl C))
          (almostEq_inter (hf.map_inf b₁ b₂) (almostEq_refl Cᶜ))
        have h3 := almostEq_inter (hf'_eq y a₁ b₁ hy) (hf'_eq z a₂ b₂ hz)
        refine almostEq_trans h1 (almostEq_trans h2 (almostEq_trans ?_ (almostEq_symm h3)))
        have hset : ((f a₁ ∩ f a₂) ∩ C) ∪ ((f b₁ ∩ f b₂) ∩ Cᶜ) =
            ((f a₁ ∩ C) ∪ (f b₁ \ C)) ∩ ((f a₂ ∩ C) ∪ (f b₂ \ C)) := by
          ext n; by_cases hn : n ∈ C <;> simp [hn]
        rw [hset]; exact almostEq_refl _
      map_inf_of_ne_bot := fun y hne => by
        rcases y.property with ⟨a, b, hy⟩
        have heq := hf'_eq y a b hy
        have hcase : a.val ⊓ x ≠ ⊥ ∨ b.val ⊓ xᶜ ≠ ⊥ := by
          by_contra h; push Not at h; exact hne (by rw [hy, h.1, h.2, bot_sup_eq])
        rcases hcase with ha | hb
        · exact infinite_of_almostSub ((hCP a ha).mono subset_union_left) heq.2
        · exact infinite_of_almostSub ((hCQ b hb).mono subset_union_right) heq.2 }
  exact ⟨S', f', hsub, hxS', hS'cnt, hf'_ok, fun a ha => by simp only [f', ha, ↓reduceDIte]⟩

private abbrev SubalgStage (B : Type) [BooleanAlgebra B] : Type :=
  {p : Set B × (B → Set ℕ) // p.1.Countable ∧ IsSubalgModFin p.1 (fun a => p.2 a.val)}

open Classical in
private noncomputable def baseSubalgStage (B : Type) [BooleanAlgebra B] [Nontrivial B] :
    SubalgStage B :=
  ⟨({⊥, ⊤}, fun a => if a = ⊥ then ∅ else univ),
    ((Set.finite_singleton (⊤ : B)).insert ⊥).countable,
    { bot_mem := Or.inl rfl
      compl_mem := by
        rintro a (rfl | rfl)
        · exact Or.inr compl_bot
        · exact Or.inl compl_top
      inf_mem := by
        rintro a b (rfl | rfl) (rfl | rfl) <;> simp
      map_bot := by simp
      map_compl := fun ⟨a, ha⟩ => by
        dsimp only
        rcases ha with rfl | rfl
        · simp only [compl_bot, top_ne_bot, ↓reduceIte, compl_empty]
          exact almostEq_refl _
        · simp only [compl_top, top_ne_bot, ↓reduceIte, compl_univ]
          exact almostEq_refl _
      map_inf := fun ⟨a, ha⟩ ⟨b, hb⟩ => by
        dsimp only
        rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
        · simp [almostEq_refl]
        · simp [almostEq_refl]
        · simp [almostEq_refl]
        · simp [top_ne_bot, almostEq_refl]
      map_inf_of_ne_bot := fun a hne => by
        simp only [hne, ↓reduceIte]; exact Set.infinite_univ }⟩

private theorem extend_coherent_stage {B : Type} [BooleanAlgebra B] [Nontrivial B]
    (α : TopologyByExample.OmegaOne) (x : B)
    (prev : ∀ β < α, SubalgStage B)
    (hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
      (prev β₁ h₁).val.1 ⊆ (prev β₂ h₂).val.1 ∧
      ∀ a ∈ (prev β₁ h₁).val.1, (prev β₂ h₂).val.2 a = (prev β₁ h₁).val.2 a) :
    ∃ st : SubalgStage B,
      x ∈ st.val.1 ∧
      (∀ β (hβ : β < α), (prev β hβ).val.1 ⊆ st.val.1) ∧
      (∀ β (hβ : β < α), ∀ a ∈ (prev β hβ).val.1, st.val.2 a = (prev β hβ).val.2 a) := by
  classical
  let base := baseSubalgStage B
  let S_prev : Set B := base.val.1 ∪ ⋃ β : Set.Iio α, (prev β.val β.property).val.1
  have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
  have hS_cnt : S_prev.Countable :=
    base.property.1.union (Set.countable_iUnion fun β => (prev β.val β.property).property.1)
  let f_prev : S_prev → Set ℕ := fun a =>
    if h : ∃ β : Set.Iio α, a.val ∈ (prev β.val β.property).val.1 then
      (prev (Classical.choose h).val (Classical.choose h).property).val.2 a.val
    else base.val.2 a.val
  have hf_agree : ∀ (β : TopologyByExample.OmegaOne) (hβ : β < α) (a : B)
      (ha : a ∈ (prev β hβ).val.1),
      f_prev ⟨a, Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, ha⟩)⟩ = (prev β hβ).val.2 a := by
    intro β hβ a ha
    have hex : ∃ γ : Set.Iio α, a ∈ (prev γ.val γ.property).val.1 := ⟨⟨β, hβ⟩, ha⟩
    simp only [f_prev, hex, ↓reduceDIte]
    set γ := Classical.choose hex
    have hγ : a ∈ (prev γ.val γ.property).val.1 := Classical.choose_spec hex
    rcases le_total γ.val β with hle | hle
    · exact ((hcoh γ.val γ.property β hβ hle).2 a hγ).symm
    · exact (hcoh β hβ γ.val γ.property hle).2 a ha
  have hS_bot : (⊥ : B) ∈ S_prev := Or.inl base.property.2.bot_mem
  have hS_compl : ∀ {a}, a ∈ S_prev → aᶜ ∈ S_prev := by
    rintro a (ha | ha)
    · exact Or.inl (base.property.2.compl_mem ha)
    · obtain ⟨β, hβ⟩ := Set.mem_iUnion.mp ha
      exact Or.inr (Set.mem_iUnion.mpr ⟨β, (prev β.val β.property).property.2.compl_mem hβ⟩)
  have hS_inf : ∀ {a b}, a ∈ S_prev → b ∈ S_prev → a ⊓ b ∈ S_prev := by
    rintro a b ha hb
    by_cases h1 : ∃ β : Set.Iio α, a ∈ (prev β.val β.property).val.1
    · obtain ⟨β₁, hβ₁⟩ := h1
      by_cases h2 : ∃ β : Set.Iio α, b ∈ (prev β.val β.property).val.1
      · obtain ⟨β₂, hβ₂⟩ := h2
        rcases le_total β₁.val β₂.val with hle | hle
        · exact Or.inr (Set.mem_iUnion.mpr ⟨β₂,
            (prev β₂.val β₂.property).property.2.inf_mem
              ((hcoh β₁.val β₁.property β₂.val β₂.property hle).1 hβ₁) hβ₂⟩)
        · exact Or.inr (Set.mem_iUnion.mpr ⟨β₁,
            (prev β₁.val β₁.property).property.2.inf_mem hβ₁
              ((hcoh β₂.val β₂.property β₁.val β₁.property hle).1 hβ₂)⟩)
      · rcases hb with hb | hb
        · rcases hb with rfl | rfl
          · exact Or.inl (by simp [base, baseSubalgStage])
          · exact Or.inr (Set.mem_iUnion.mpr ⟨β₁, by simpa using hβ₁⟩)
        · exact (h2 (Set.mem_iUnion.mp hb)).elim
    · rcases ha with ha | ha
      · rcases ha with rfl | rfl
        · exact Or.inl (by simp [base, baseSubalgStage])
        · simpa using hb
      · exact (h1 (Set.mem_iUnion.mp ha)).elim
  have hprev_ok : IsSubalgModFin S_prev f_prev :=
    { bot_mem := hS_bot
      compl_mem := hS_compl
      inf_mem := hS_inf
      map_bot := by
        by_cases hex : ∃ β : Set.Iio α, (⊥ : B) ∈ (prev β.val β.property).val.1
        · obtain ⟨β, hβ⟩ := hex
          rw [hf_agree β.val β.property ⊥ hβ]
          exact (prev β.val β.property).property.2.map_bot
        · simp only [f_prev, hex, ↓reduceDIte]; exact base.property.2.map_bot
      map_compl := fun a => by
        by_cases hex : ∃ β : Set.Iio α, a.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β, hβ⟩ := hex
          have hc : a.valᶜ ∈ (prev β.val β.property).val.1 :=
            (prev β.val β.property).property.2.compl_mem hβ
          rw [hf_agree β.val β.property a.val hβ, hf_agree β.val β.property a.valᶜ hc]
          exact (prev β.val β.property).property.2.map_compl ⟨a.val, hβ⟩
        · have ha0 : a.val ∈ base.val.1 :=
            a.property.resolve_right fun h => hex (Set.mem_iUnion.mp h)
          have hexc : ¬ ∃ β : Set.Iio α, a.valᶜ ∈ (prev β.val β.property).val.1 := by
            rintro ⟨β, hβ⟩
            exact hex ⟨β, by simpa using (prev β.val β.property).property.2.compl_mem hβ⟩
          simp only [f_prev, hex, hexc, ↓reduceDIte]
          exact base.property.2.map_compl ⟨a.val, ha0⟩
      map_inf := fun a b => by
        by_cases h1 : ∃ β : Set.Iio α, a.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β₁, hβ₁⟩ := h1
          by_cases h2 : ∃ β : Set.Iio α, b.val ∈ (prev β.val β.property).val.1
          · obtain ⟨β₂, hβ₂⟩ := h2
            rcases le_total β₁.val β₂.val with hle | hle
            · have ha₂ := (hcoh β₁.val β₁.property β₂.val β₂.property hle).1 hβ₁
              have hab := (prev β₂.val β₂.property).property.2.inf_mem ha₂ hβ₂
              rw [hf_agree β₂.val β₂.property a.val ha₂, hf_agree β₂.val β₂.property b.val hβ₂,
                hf_agree β₂.val β₂.property (a.val ⊓ b.val) hab]
              exact (prev β₂.val β₂.property).property.2.map_inf ⟨a.val, ha₂⟩ ⟨b.val, hβ₂⟩
            · have hb₁ := (hcoh β₂.val β₂.property β₁.val β₁.property hle).1 hβ₂
              have hab := (prev β₁.val β₁.property).property.2.inf_mem hβ₁ hb₁
              rw [hf_agree β₁.val β₁.property a.val hβ₁, hf_agree β₁.val β₁.property b.val hb₁,
                hf_agree β₁.val β₁.property (a.val ⊓ b.val) hab]
              exact (prev β₁.val β₁.property).property.2.map_inf ⟨a.val, hβ₁⟩ ⟨b.val, hb₁⟩
          · have hb0 : b.val ∈ base.val.1 :=
              b.property.resolve_right fun h => h2 (Set.mem_iUnion.mp h)
            rcases hb0 with hb0 | hb0
            · exact (h2 ⟨β₁, hb0 ▸ (prev β₁.val β₁.property).property.2.bot_mem⟩).elim
            · exact (h2 ⟨β₁, hb0 ▸ (prev β₁.val β₁.property).property.2.top_mem⟩).elim
        · have ha0 : a.val ∈ base.val.1 :=
            a.property.resolve_right fun h => h1 (Set.mem_iUnion.mp h)
          by_cases h2 : ∃ β : Set.Iio α, b.val ∈ (prev β.val β.property).val.1
          · obtain ⟨β₂, _⟩ := h2
            rcases ha0 with ha0 | ha0
            · exact (h1 ⟨β₂, ha0 ▸ (prev β₂.val β₂.property).property.2.bot_mem⟩).elim
            · exact (h1 ⟨β₂, ha0 ▸ (prev β₂.val β₂.property).property.2.top_mem⟩).elim
          · have hb0 : b.val ∈ base.val.1 :=
              b.property.resolve_right fun h => h2 (Set.mem_iUnion.mp h)
            have h12 : ¬ ∃ β : Set.Iio α, a.val ⊓ b.val ∈ (prev β.val β.property).val.1 := by
              rintro ⟨β, _⟩
              rcases ha0 with ha0 | ha0
              · exact h1 ⟨β, ha0 ▸ (prev β.val β.property).property.2.bot_mem⟩
              · exact h1 ⟨β, ha0 ▸ (prev β.val β.property).property.2.top_mem⟩
            simp only [f_prev, h1, h2, h12, ↓reduceDIte]
            exact base.property.2.map_inf ⟨a.val, ha0⟩ ⟨b.val, hb0⟩
      map_inf_of_ne_bot := fun a hne => by
        by_cases hex : ∃ β : Set.Iio α, a.val ∈ (prev β.val β.property).val.1
        · obtain ⟨β, hβ⟩ := hex
          rw [hf_agree β.val β.property a.val hβ]
          exact (prev β.val β.property).property.2.map_inf_of_ne_bot ⟨a.val, hβ⟩ hne
        · have ha0 : a.val ∈ base.val.1 :=
            a.property.resolve_right fun h => hex (Set.mem_iUnion.mp h)
          simp only [f_prev, hex, ↓reduceDIte]
          exact base.property.2.map_inf_of_ne_bot ⟨a.val, ha0⟩ hne }
  obtain ⟨S', f', hsub, hx', hS'cnt, hf'ok, hf'ag⟩ := extend_subalg_one hS_cnt hprev_ok x
  let g' : B → Set ℕ := fun a => if ha : a ∈ S' then f' ⟨a, ha⟩ else ∅
  have hg'ok : IsSubalgModFin S' (fun a => g' a.val) := by
    convert hf'ok using 1; ext a; simp [g', a.property]
  refine ⟨⟨(S', g'), hS'cnt, hg'ok⟩, hx', ?_, ?_⟩
  · intro β hβ a ha
    exact hsub (Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, ha⟩))
  · intro β hβ a ha
    have hmem : a ∈ S_prev := Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hβ⟩, ha⟩)
    simp only [g', hsub hmem, ↓reduceDIte]
    rw [hf'ag a hmem, hf_agree β hβ a ha]

/-- Parovičenko's Boolean algebra embedding theorem: any Boolean algebra of cardinality at most
`ℵ₁` embeds into `𝒫(ℕ)/Fin`. -/
private theorem parovicenko_ba_embed_of_aleph1 {B : Type} [BooleanAlgebra B] [Nontrivial B]
    (hB : #B ≤ ℵ₁) :
    ∃ φ : B → Set ℕ,
      (φ ⊥).Finite ∧
      (∀ a, AlmostEq (φ aᶜ) (φ a)ᶜ) ∧
      (∀ a b, AlmostEq (φ (a ⊓ b)) (φ a ∩ φ b)) ∧
      (∀ a, a ≠ ⊥ → (φ a).Infinite) := by
  classical
  have hle : #B ≤ #TopologyByExample.OmegaOne := by rwa [mk_omegaOne]
  obtain ⟨emb⟩ := (Cardinal.le_def B TopologyByExample.OmegaOne).mp hle
  let e : TopologyByExample.OmegaOne → B := Function.invFun emb
  have he : Surjective e := Function.invFun_surjective emb.injective
  let recStep (α : TopologyByExample.OmegaOne)
      (prev : ∀ β < α, SubalgStage B) : SubalgStage B :=
    if hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
        (prev β₁ h₁).val.1 ⊆ (prev β₂ h₂).val.1 ∧
        ∀ a ∈ (prev β₁ h₁).val.1, (prev β₂ h₂).val.2 a = (prev β₁ h₁).val.2 a then
      Classical.choose (extend_coherent_stage α (e α) prev hcoh)
    else baseSubalgStage B
  let stages : TopologyByExample.OmegaOne → SubalgStage B := WellFoundedLT.fix recStep
  have hchain : ∀ α : TopologyByExample.OmegaOne,
      e α ∈ (stages α).val.1 ∧
      ∀ β ≤ α, (stages β).val.1 ⊆ (stages α).val.1 ∧
        ∀ a ∈ (stages β).val.1, (stages α).val.2 a = (stages β).val.2 a := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hcoh : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ ≤ β₂ →
          (stages β₁).val.1 ⊆ (stages β₂).val.1 ∧
          ∀ a ∈ (stages β₁).val.1, (stages β₂).val.2 a = (stages β₁).val.2 a :=
        fun β₁ _ β₂ h₂ hle => (ih β₂ h₂).2 β₁ hle
      have hfix : stages α = Classical.choose
          (extend_coherent_stage α (e α) (fun β _ => stages β) hcoh) := by
        change WellFoundedLT.fix recStep α = _
        rw [WellFoundedLT.fix_eq]
        dsimp only [recStep]
        split_ifs with h
        · rfl
        · exact (h hcoh).elim
      have hspec := Classical.choose_spec
        (extend_coherent_stage α (e α) (fun β _ => stages β) hcoh)
      rw [← hfix] at hspec
      refine ⟨hspec.1, fun β hle => ?_⟩
      rcases eq_or_lt_of_le hle with rfl | hlt
      · exact ⟨Subset.rfl, fun _ _ => rfl⟩
      · exact ⟨hspec.2.1 β hlt, hspec.2.2 β hlt⟩
  have hcover : ∀ a : B, ∃ α : TopologyByExample.OmegaOne, a ∈ (stages α).val.1 := fun a => by
    obtain ⟨α, rfl⟩ := he a
    exact ⟨α, (hchain α).1⟩
  let φ : B → Set ℕ := fun a => (stages (Classical.choose (hcover a))).val.2 a
  have hφ_eq : ∀ (α : TopologyByExample.OmegaOne) (a : B),
      a ∈ (stages α).val.1 → φ a = (stages α).val.2 a := by
    intro α a ha
    dsimp only [φ]
    set γ := Classical.choose (hcover a)
    have hγ : a ∈ (stages γ).val.1 := Classical.choose_spec (hcover a)
    rcases le_total γ α with hle | hle
    · exact ((hchain α).2 γ hle).2 a hγ |>.symm
    · exact ((hchain γ).2 α hle).2 a ha
  refine ⟨φ, ?_, ?_, ?_, ?_⟩
  · obtain ⟨α, hα⟩ := hcover ⊥
    rw [hφ_eq α ⊥ hα]
    exact (stages α).property.2.map_bot
  · intro a
    obtain ⟨α, hα⟩ := hcover a
    have hc : aᶜ ∈ (stages α).val.1 := (stages α).property.2.compl_mem hα
    rw [hφ_eq α a hα, hφ_eq α aᶜ hc]
    exact (stages α).property.2.map_compl ⟨a, hα⟩
  · intro a b
    obtain ⟨α₁, hα₁⟩ := hcover a
    obtain ⟨α₂, hα₂⟩ := hcover b
    let α := max α₁ α₂
    have ha : a ∈ (stages α).val.1 := ((hchain α).2 α₁ (le_max_left _ _)).1 hα₁
    have hb : b ∈ (stages α).val.1 := ((hchain α).2 α₂ (le_max_right _ _)).1 hα₂
    have hab : a ⊓ b ∈ (stages α).val.1 := (stages α).property.2.inf_mem ha hb
    rw [hφ_eq α a ha, hφ_eq α b hb, hφ_eq α (a ⊓ b) hab]
    exact (stages α).property.2.map_inf ⟨a, ha⟩ ⟨b, hb⟩
  · intro a hne
    obtain ⟨α, hα⟩ := hcover a
    rw [hφ_eq α a hα]
    exact (stages α).property.2.map_inf_of_ne_bot ⟨a, hα⟩ hne

/-! ### Section 3: Parovičenko's continuous surjection theorem under CH -/

private theorem mk_finset_le_max (α : Type) : #(Finset α) ≤ max #α ℵ₀ := by
  classical
  have hsurj : Surjective (fun l : List α => l.toFinset) := fun s =>
    ⟨s.toList, by ext x; simp⟩
  calc #(Finset α) ≤ #(List α) := Cardinal.mk_le_of_surjective hsurj
    _ ≤ max #α ℵ₀ := (Cardinal.mk_list_le_max α).trans_eq (max_comm _ _)

/-- In a compact space with a topological basis `ℬ` of size at most `κ` (`ℵ₀ ≤ κ`), there are at
most `κ` clopen sets (since every clopen set is a finite union of basic open sets). -/
private theorem mk_clopens_le_of_basis {X : Type} [TopologicalSpace X] [CompactSpace X]
    {ℬ : Set (Set X)} (hℬ : IsTopologicalBasis ℬ) {κ : Cardinal.{0}}
    (hκ0 : ℵ₀ ≤ κ) (hℬcard : #ℬ ≤ κ) :
    #(TopologicalSpace.Clopens X) ≤ κ := by
  classical
  have hex : ∀ C : TopologicalSpace.Clopens X,
      ∃ F : Finset ℬ, (C : Set X) = ⋃ U ∈ F, (U.val : Set X) := by
    intro C
    have hcomp : IsCompact (C : Set X) := C.isClopen'.isClosed.isCompact
    have hcov : ∀ x ∈ (C : Set X), ∃ U : ℬ, x ∈ U.val ∧ U.val ⊆ (C : Set X) := by
      intro x hx
      obtain ⟨U, hUℬ, hxU, hUC⟩ := hℬ.exists_subset_of_mem_open hx C.isClopen'.isOpen
      exact ⟨⟨U, hUℬ⟩, hxU, hUC⟩
    choose f hf using hcov
    have hopen : ∀ x : (C : Set X), IsOpen (f x.val x.property).val :=
      fun x => hℬ.isOpen (f x.val x.property).property
    have hsub : (C : Set X) ⊆ ⋃ x : (C : Set X), (f x.val x.property).val := fun x hx =>
      mem_iUnion.mpr ⟨⟨x, hx⟩, (hf x hx).1⟩
    obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover
      (fun x : (C : Set X) => (f x.val x.property).val) hopen hsub
    refine ⟨t.image (fun x => f x.val x.property), Subset.antisymm ?_ ?_⟩
    · intro y hy
      have hy' := ht hy
      simp only [mem_iUnion, exists_prop] at hy'
      obtain ⟨x, hxt, hyx⟩ := hy'
      exact mem_iUnion₂.mpr ⟨f x.val x.property, Finset.mem_image_of_mem _ hxt, hyx⟩
    · intro y hy
      simp only [mem_iUnion, exists_prop] at hy
      obtain ⟨U, hUF, hyU⟩ := hy
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hUF
      exact (hf x.val x.property).2 hyU
  choose g hg using hex
  have hinj : Injective g := by
    intro C₁ C₂ h
    ext x
    have := congrArg (fun F : Finset ℬ => x ∈ ⋃ U ∈ F, (U.val : Set X)) h
    simpa [← hg C₁, ← hg C₂] using this
  calc #(TopologicalSpace.Clopens X)
      ≤ #(Finset ℬ) := Cardinal.mk_le_of_injective hinj
    _ ≤ max #ℬ ℵ₀ := mk_finset_le_max ℬ
    _ ≤ κ := max_le hℬcard hκ0

/-- **Parovičenko's Theorem under CH**: every nonempty compact zero-dimensional Hausdorff space
with at most `𝔠` clopen sets is a continuous image of `ℕ*`. -/
private theorem parovicenko_surjection_of_clopens_le (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (X : Type) [TopologicalSpace X] [Nonempty X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X] (hcard : #(TopologicalSpace.Clopens X) ≤ 𝔠) :
    ∃ f : BetaNatRemainder → X, Continuous f ∧ Surjective f := by
  classical
  have : Nontrivial (TopologicalSpace.Clopens X) :=
    ⟨⊥, ⊤, fun h => by
      have := congrArg (fun C : TopologicalSpace.Clopens X => Classical.arbitrary X ∈ (C : Set X)) h
      simp at this⟩
  rw [hch] at hcard
  obtain ⟨φ, hφ_bot, hφ_compl, hφ_inf, hφ_ne⟩ := parovicenko_ba_embed_of_aleph1 hcard
  have hclop_sep : ∀ x y : X, x ≠ y → ∃ C : TopologicalSpace.Clopens X, x ∈ C ∧ y ∉ C := by
    intro x y hxy
    have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).mp inferInstance
    obtain ⟨U, hUcl, hxU, hUy⟩ := hbas.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set X) from hxy)
      isClosed_singleton.isOpen_compl
    exact ⟨⟨U, hUcl⟩, hxU, fun hyU => hUy hyU rfl⟩
  have hφ_fin_inter : ∀ (u : BetaNatRemainder) (F : Finset (TopologicalSpace.Clopens X)),
      (∀ C ∈ F, φ C ∈ u.val) → φ (F.inf id) ∈ u.val := by
    intro u F
    induction F using Finset.cons_induction with
    | empty =>
      intro _
      have htop : AlmostEq (φ (⊤ : TopologicalSpace.Clopens X)) univ := by
        have h1 : (⊤ : TopologicalSpace.Clopens X) = (⊥ : TopologicalSpace.Clopens X)ᶜ :=
          compl_bot.symm
        rw [h1]
        refine almostEq_trans (hφ_compl ⊥) ⟨almostSub_of_subset (subset_univ _), ?_⟩
        exact hφ_bot.subset fun n ⟨_, hn⟩ => by simpa using hn
      have huniv : (univ : Set ℕ) ∈ u.val := Filter.univ_mem
      simpa using mem_free_of_sdiff_finite huniv htop.2
    | cons C s hCs ih =>
      intro hmem
      have hC : φ C ∈ u.val := hmem C (Finset.mem_cons_self C s)
      have hs : φ (s.inf id) ∈ u.val := ih fun D hD => hmem D (Finset.mem_cons_of_mem hD)
      rw [Finset.inf_cons]
      exact mem_free_of_sdiff_finite (Filter.inter_mem hC hs) (hφ_inf C (s.inf id)).2
  have hex_pt : ∀ u : BetaNatRemainder,
      ∃ x : X, ∀ C : TopologicalSpace.Clopens X, φ C ∈ u.val → x ∈ (C : Set X) := by
    intro u
    let I := {C : TopologicalSpace.Clopens X // φ C ∈ u.val}
    have hclosed : ∀ i : I, IsClosed (i.val : Set X) := fun i => i.val.isClopen'.isClosed
    have hfip : ∀ t : Finset I, (univ ∩ ⋂ i ∈ t, (i.val : Set X)).Nonempty := by
      intro t
      let F : Finset (TopologicalSpace.Clopens X) := t.image Subtype.val
      have hF : ∀ C ∈ F, φ C ∈ u.val := by
        intro C hC
        obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hC
        exact i.property
      have hinf_mem : φ (F.inf id) ∈ u.val := hφ_fin_inter u F hF
      have hne_bot : F.inf id ≠ ⊥ := by
        intro hbot
        rw [hbot] at hinf_mem
        exact infinite_of_mem_free hinf_mem hφ_bot
      have hne_set : ((F.inf id : TopologicalSpace.Clopens X) : Set X).Nonempty := by
        by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        exact hne_bot (SetLike.ext' hempty)
      obtain ⟨x, hx⟩ := hne_set
      refine ⟨x, mem_univ x, mem_iInter₂.mpr fun i hit => ?_⟩
      have hle : F.inf id ≤ i.val :=
        Finset.inf_le (f := id) (Finset.mem_image_of_mem Subtype.val hit)
      exact hle hx
    have hnonempty : (univ ∩ ⋂ i : I, (i.val : Set X)).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty] at hempty
      obtain ⟨t, ht⟩ := (isCompact_iff_finite_subfamily_closed.mp isCompact_univ)
        (fun i : I => (i.val : Set X)) hclosed (Set.disjoint_iff_inter_eq_empty.mpr hempty)
      exact (hfip t).ne_empty (Set.disjoint_iff_inter_eq_empty.mp ht)
    obtain ⟨x, _, hx⟩ := hnonempty
    exact ⟨x, fun C hC => (mem_iInter.mp hx) ⟨C, hC⟩⟩
  let f : BetaNatRemainder → X := fun u => Classical.choose (hex_pt u)
  have hf_iff : ∀ (u : BetaNatRemainder) (C : TopologicalSpace.Clopens X),
      f u ∈ (C : Set X) ↔ φ C ∈ u.val := by
    intro u C
    constructor
    · intro hmem
      by_contra hnot
      have hc1 : (φ C)ᶜ ∈ u.val := Ultrafilter.compl_mem_iff_notMem.mpr hnot
      have hc2 : φ Cᶜ ∈ u.val := mem_free_of_sdiff_finite hc1 (hφ_compl C).2
      exact Classical.choose_spec (hex_pt u) Cᶜ hc2 hmem
    · exact Classical.choose_spec (hex_pt u) C
  refine ⟨f, ?_, ?_⟩
  · have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).mp inferInstance
    rw [hbas.continuous_iff]
    intro U hUcl
    have hpre : f ⁻¹' U = {u : BetaNatRemainder | φ ⟨U, hUcl⟩ ∈ u.val} := by
      ext u; exact hf_iff u ⟨U, hUcl⟩
    rw [hpre]
    exact (ultrafilter_isOpen_basic (φ ⟨U, hUcl⟩)).preimage continuous_subtypeVal
  · intro x
    let ℬx : Set (Set ℕ) := {S | ∃ C : TopologicalSpace.Clopens X, x ∈ (C : Set X) ∧ S = φ C}
    let F : Filter ℕ := cofinite ⊓ Filter.generate ℬx
    have hF_ne : NeBot F := by
      have hgen_inf : ∀ S ∈ Filter.generate ℬx, S.Infinite := by
        intro S hS
        rw [Filter.mem_generate_iff] at hS
        obtain ⟨t, htℬ, htfin, htS⟩ := hS
        have hch : ∀ A : t, ∃ C : TopologicalSpace.Clopens X, x ∈ (C : Set X) ∧ A.val = φ C :=
          fun A => htℬ A.property
        choose c hc using hch
        let Fcl : Finset (TopologicalSpace.Clopens X) := htfin.toFinset.attach.image
          (fun A => c ⟨A.val, htfin.mem_toFinset.mp A.property⟩)
        have hxF : x ∈ ((Fcl.inf id : TopologicalSpace.Clopens X) : Set X) := by
          have hall : ∀ D ∈ Fcl, x ∈ (D : Set X) := by
            intro D hD
            obtain ⟨A, _, rfl⟩ := Finset.mem_image.mp hD
            exact (hc ⟨A.val, htfin.mem_toFinset.mp A.property⟩).1
          revert hall
          induction Fcl using Finset.cons_induction with
          | empty => intro _; exact mem_univ x
          | cons D s hDs ih =>
            intro hall
            rw [Finset.inf_cons]
            exact ⟨hall D (Finset.mem_cons_self D s),
              ih fun E hE => hall E (Finset.mem_cons_of_mem hE)⟩
        have hne_bot : Fcl.inf id ≠ ⊥ := by
          intro hbot
          have : x ∈ (⊥ : TopologicalSpace.Clopens X) := hbot ▸ hxF
          exact this
        have hinf : (φ (Fcl.inf id)).Infinite := hφ_ne _ hne_bot
        have hsub : AlmostSub (φ (Fcl.inf id)) (⋂₀ t) := by
          have hfin_sub : ∀ A ∈ t, AlmostSub (φ (Fcl.inf id)) A := by
            intro A hAt
            have hmem : c ⟨A, hAt⟩ ∈ Fcl :=
              Finset.mem_image.mpr ⟨⟨A, htfin.mem_toFinset.mpr hAt⟩, Finset.mem_attach _ _, rfl⟩
            have hle : Fcl.inf id ≤ c ⟨A, hAt⟩ := Finset.inf_le (f := id) hmem
            have hinf_eq : (Fcl.inf id) ⊓ c ⟨A, hAt⟩ = Fcl.inf id := inf_eq_left.mpr hle
            have h1 := hφ_inf (Fcl.inf id) (c ⟨A, hAt⟩)
            rw [hinf_eq] at h1
            have hAeq : A = φ (c ⟨A, hAt⟩) := (hc ⟨A, hAt⟩).2
            rw [hAeq]
            exact almostSub_trans h1.1 (almostSub_of_subset inter_subset_right)
          have hsub' : φ (Fcl.inf id) \ ⋂₀ t ⊆ ⋃ A ∈ t, φ (Fcl.inf id) \ A := by
            intro n ⟨hn1, hn2⟩
            simp only [mem_sInter] at hn2
            push Not at hn2
            obtain ⟨A, hAt, hnA⟩ := hn2
            exact mem_iUnion₂.mpr ⟨A, hAt, hn1, hnA⟩
          exact (htfin.biUnion fun A hAt => hfin_sub A hAt).subset hsub'
        exact (infinite_of_almostSub hinf hsub).mono htS
      rw [Filter.inf_neBot_iff]
      intro U hU V hV
      have hUfin : Uᶜ.Finite := Filter.mem_cofinite.mp hU
      obtain ⟨n, hn⟩ := ((hgen_inf V hV).sdiff hUfin).nonempty
      exact ⟨n, by by_contra h; exact hn.2 h, hn.1⟩
    let u0 : Ultrafilter ℕ := Ultrafilter.of F
    have hu0_le : (u0 : Filter ℕ) ≤ F := Ultrafilter.of_le F
    have hfree : (u0 : Filter ℕ) ≤ cofinite := hu0_le.trans inf_le_left
    refine ⟨⟨u0, hfree⟩, ?_⟩
    by_contra hne
    obtain ⟨C, hxC, hfuC⟩ := hclop_sep x (f ⟨u0, hfree⟩) (Ne.symm hne)
    have hmem : φ C ∈ u0 :=
      hu0_le (Filter.mem_inf_of_right (Filter.GenerateSets.basic ⟨C, hxC, rfl⟩))
    exact hfuC ((hf_iff ⟨u0, hfree⟩ C).mpr hmem)

/-! ### Section 4: `TBE-OP-0561` (`BellRectangleAlgebraStoneSpaceImageBetaNatRemainder`) -/

private theorem mk_rectangleAlgebra_le_continuum :
    #{S : Set (ℕ → ℕ) // Opit2Ch01To17.InRectangleAlgebra S} ≤ (𝔠 : Cardinal.{0}) := by
  classical
  let G : Set (Set (ℕ → ℕ)) := Set.range (fun A : ℕ → Set ℕ => Set.pi univ A)
  have hG : #G ≤ (𝔠 : Cardinal.{0}) := by
    calc #G ≤ #(ℕ → Set ℕ) := Cardinal.mk_range_le
      _ = (𝔠 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) := by
          simp [Cardinal.prod_const, Cardinal.mk_set, Cardinal.two_power_aleph0]
      _ = 𝔠 := by
          rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  let step : Set (Set (ℕ → ℕ)) → Set (Set (ℕ → ℕ)) := fun 𝒜 =>
    𝒜 ∪ (Set.compl '' 𝒜) ∪ (Set.range fun p : 𝒜 × 𝒜 => p.1.val ∩ p.2.val)
  let seq : ℕ → Set (Set (ℕ → ℕ)) := Nat.rec G (fun _ 𝒜 => step 𝒜)
  have hseq_card : ∀ n : ℕ, #↥(seq n) ≤ (𝔠 : Cardinal.{0}) := by
    intro n
    induction n with
    | zero => exact hG
    | succ n ih =>
      have hc0 : ℵ₀ ≤ (𝔠 : Cardinal.{0}) := Cardinal.aleph0_le_continuum
      have h1 : #(Set.compl '' seq n) ≤ 𝔠 := (Cardinal.mk_image_le).trans ih
      have h2 : #(Set.range fun p : ↥(seq n) × ↥(seq n) => p.1.val ∩ p.2.val) ≤ 𝔠 := by
        calc _ ≤ #(↥(seq n) × ↥(seq n)) := Cardinal.mk_range_le
          _ = #↥(seq n) * #↥(seq n) := by simp [Cardinal.mk_prod]
          _ ≤ 𝔠 * 𝔠 := mul_le_mul' ih ih
          _ = 𝔠 := Cardinal.mul_eq_self hc0
      calc #↥(step (seq n))
          ≤ #↥(seq n ∪ Set.compl '' seq n) +
              #(Set.range fun p : ↥(seq n) × ↥(seq n) => p.1.val ∩ p.2.val) :=
            Cardinal.mk_union_le _ _
        _ ≤ (#↥(seq n) + #(Set.compl '' seq n)) + 𝔠 :=
            add_le_add (Cardinal.mk_union_le _ _) h2
        _ ≤ (𝔠 + 𝔠) + 𝔠 := add_le_add (add_le_add ih h1) le_rfl
        _ = 𝔠 := by
            rw [Cardinal.add_eq_self hc0, Cardinal.add_eq_self hc0]
  let 𝒜 : Set (Set (ℕ → ℕ)) := ⋃ n : ℕ, seq n
  have hmono : Monotone seq := monotone_nat_of_le_succ fun n =>
    subset_union_left.trans subset_union_left
  have hsub : {S : Set (ℕ → ℕ) | Opit2Ch01To17.InRectangleAlgebra S} ⊆ 𝒜 := by
    intro S hS
    refine hS 𝒜 (fun A => mem_iUnion.mpr ⟨0, ⟨A, rfl⟩⟩) ?_ ?_
    · intro U hU
      obtain ⟨n, hn⟩ := mem_iUnion.mp hU
      exact mem_iUnion.mpr ⟨n + 1, Or.inl (Or.inr ⟨U, hn, rfl⟩)⟩
    · intro U hU V hV
      obtain ⟨n₁, hn₁⟩ := mem_iUnion.mp hU
      obtain ⟨n₂, hn₂⟩ := mem_iUnion.mp hV
      let n := max n₁ n₂
      exact mem_iUnion.mpr ⟨n + 1, Or.inr ⟨(⟨U, hmono (le_max_left _ _) hn₁⟩,
        ⟨V, hmono (le_max_right _ _) hn₂⟩), rfl⟩⟩
  calc #{S : Set (ℕ → ℕ) // Opit2Ch01To17.InRectangleAlgebra S}
      ≤ #𝒜 := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ #ℕ * ⨆ n : ℕ, #↥(seq n) := Cardinal.mk_iUnion_le seq
    _ ≤ ℵ₀ * 𝔠 := by
        rw [Cardinal.mk_nat]
        exact mul_le_mul' le_rfl (ciSup_le hseq_card)
    _ = 𝔠 := Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
        Cardinal.aleph0_ne_zero

/-- Helper: any closed subtype of `ι → Bool` (`#ι ≤ 𝔠`) is compact, `T₂`, zero-dimensional, and
has at most `𝔠` clopen sets. -/
private theorem stone_subspace_props {ι : Type} (hι : #ι ≤ (𝔠 : Cardinal.{0}))
    (P : Set (ι → Bool)) (hP : IsClosed P) :
    CompactSpace P ∧ T2Space P ∧ ZeroDimensionalSpace P ∧
    #(TopologicalSpace.Clopens P) ≤ (𝔠 : Cardinal.{0}) := by
  classical
  have : CompactSpace P := isCompact_iff_compactSpace.mp hP.isCompact
  have : T2Space P := inferInstance
  let cyl : Finset (ι × Bool) → Set (ι → Bool) := fun F => {u | ∀ p ∈ F, u p.1 = p.2}
  have hcyl_clop : ∀ F, IsClopen (cyl F) := by
    intro F
    have heq : cyl F = ⋂ p ∈ F, (fun u : ι → Bool => u p.1) ⁻¹' {p.2} := by
      ext u; simp [cyl]
    rw [heq]
    exact isClopen_biInter_finset fun p _ =>
      (isClopen_discrete {p.2}).preimage (continuous_apply p.1)
  have hbas_pi : IsTopologicalBasis (Set.range cyl) := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ⟨F, hF⟩ => hF ▸ (hcyl_clop F).isOpen) ?_
    intro u U hu hUo
    rw [isOpen_pi_iff] at hUo
    obtain ⟨I, V, hV, hIU⟩ := hUo u hu
    let F : Finset (ι × Bool) := I.image fun i => (i, u i)
    refine ⟨cyl F, ⟨F, rfl⟩, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
      rfl
    · intro v hv
      refine hIU fun i hi => ?_
      have hvi : v i = u i := hv (i, u i) (Finset.mem_image_of_mem _ hi)
      rw [hvi]
      exact (hV i hi).2
  let ℬ : Set (Set P) := (fun S : Set (ι → Bool) => ((↑) : P → (ι → Bool)) ⁻¹' S) '' (Set.range cyl)
  have hℬ : IsTopologicalBasis ℬ := hbas_pi.induced ((↑) : P → (ι → Bool))
  have hℬ_clop : ∀ U ∈ ℬ, IsClopen U := by
    rintro _ ⟨_, ⟨F, rfl⟩, rfl⟩
    exact (hcyl_clop F).preimage continuous_subtypeVal
  have : ZeroDimensionalSpace P := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    exact isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) fun x U hx hUo => by
      obtain ⟨V, hVℬ, hxV, hVU⟩ := hℬ.exists_subset_of_mem_open hx hUo
      exact ⟨V, hℬ_clop V hVℬ, hxV, hVU⟩
  have hℬcard : #ℬ ≤ (𝔠 : Cardinal.{0}) := by
    have hprod : #(ι × Bool) ≤ (𝔠 : Cardinal.{0}) := by
      calc #(ι × Bool) = #ι * 2 := by simp [Cardinal.mk_prod]
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' hι (le_trans (by norm_num) Cardinal.aleph0_le_continuum)
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    calc #ℬ ≤ #(Set.range cyl) := Cardinal.mk_image_le
      _ ≤ #(Finset (ι × Bool)) := Cardinal.mk_range_le
      _ ≤ max #(ι × Bool) ℵ₀ := mk_finset_le_max _
      _ ≤ 𝔠 := max_le hprod Cardinal.aleph0_le_continuum
  exact ⟨inferInstance, inferInstance, inferInstance,
    mk_clopens_le_of_basis hℬ Cardinal.aleph0_le_continuum hℬcard⟩

/-- Under CH (`𝔠 = ℵ₁`), the Stone space of the rectangle Boolean algebra on `ℕ^ℕ` is a continuous
image of `ℕ*` (`TBE-OP-0561`). -/
theorem bellRectangleAlgebraStoneSpaceImageBetaNatRemainder_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Opit2Ch01To17.BellRectangleAlgebraStoneSpaceImageBetaNatRemainder := by
  classical
  let ι := {S : Set (ℕ → ℕ) // Opit2Ch01To17.InRectangleAlgebra S}
  let P : Set (ι → Bool) := {u |
    (∀ S : ι, S.val = ∅ → u S = false) ∧
    (∀ S : ι, S.val = univ → u S = true) ∧
    (∀ S T : ι, T.val = S.valᶜ → u T = !u S) ∧
    (∀ S T W : ι, W.val = S.val ∩ T.val → u W = (u S && u T))}
  have hPclosed : IsClosed P := by
    have h1 : IsClosed {u : ι → Bool | ∀ S : ι, S.val = ∅ → u S = false} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun S => isClosed_iInter fun _ =>
        isClosed_eq (continuous_apply S) continuous_const
    have h2 : IsClosed {u : ι → Bool | ∀ S : ι, S.val = univ → u S = true} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun S => isClosed_iInter fun _ =>
        isClosed_eq (continuous_apply S) continuous_const
    have h3 : IsClosed {u : ι → Bool | ∀ S T : ι, T.val = S.valᶜ → u T = !u S} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun S => isClosed_iInter fun T => isClosed_iInter fun _ =>
        isClosed_eq (continuous_apply T)
          ((continuous_of_discreteTopology (f := fun b : Bool => !b)).comp (continuous_apply S))
    have h4 : IsClosed {u : ι → Bool | ∀ S T W : ι, W.val = S.val ∩ T.val →
        u W = (u S && u T)} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun S => isClosed_iInter fun T => isClosed_iInter fun W =>
        isClosed_iInter fun _ =>
          isClosed_eq (continuous_apply W)
            (show Continuous (fun u : ι → Bool => (fun p : Bool × Bool => p.1 && p.2) (u S, u T))
              from (continuous_of_discreteTopology (f := fun p : Bool × Bool => p.1 && p.2)).comp
                ((continuous_apply S).prodMk (continuous_apply T)))
    exact h1.inter (h2.inter (h3.inter h4))
  have : Nonempty Opit2Ch01To17.RectangleStoneSpace := by
    let x₀ : ℕ → ℕ := fun _ => 0
    refine ⟨⟨fun S => decide (x₀ ∈ S.val), ?_, ?_, ?_, ?_⟩⟩
    · intro S hS; simp [hS]
    · intro S hS; simp [hS]
    · intro S T hT; by_cases hx : x₀ ∈ S.val <;> simp [hT, hx]
    · intro S T W hW; by_cases h1 : x₀ ∈ S.val <;> by_cases h2 : x₀ ∈ T.val <;> simp [hW, h1, h2]
  obtain ⟨hcomp, ht2, hzd, hclop⟩ :=
    stone_subspace_props mk_rectangleAlgebra_le_continuum P hPclosed
  exact parovicenko_surjection_of_clopens_le hch Opit2Ch01To17.RectangleStoneSpace hclop

/-! ### Section 5: `TBE-OP-0760` (`BellExtremallyDisconnectedImageZeroSet...`) -/

/-- Any compact Hausdorff extremally disconnected space is zero-dimensional. -/
private theorem zeroDimensional_of_compact_t2_ed (K : Type) [TopologicalSpace K]
    [CompactSpace K] [T2Space K] [ExtremallyDisconnected K] : ZeroDimensionalSpace K := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) ?_
  intro x U hx hUo
  obtain ⟨V, ⟨hVnhds, hVclosed⟩, hVU⟩ := (closed_nhds_basis x).mem_iff.mp (hUo.mem_nhds hx)
  let W := closure (interior V)
  have hWopen : IsOpen W := ExtremallyDisconnected.open_closure (interior V) isOpen_interior
  have hWclop : IsClopen W := ⟨isClosed_closure, hWopen⟩
  exact ⟨W, hWclop, subset_closure (mem_interior_iff_mem_nhds.mpr hVnhds),
    (hVclosed.closure_subset_iff.mpr interior_subset).trans hVU⟩

/-- `BetaNatRemainder` has a topological basis of cardinality at most `𝔠`. -/
private theorem betaNatRemainder_basis_card :
    ∃ ℬ : Set (Set BetaNatRemainder), IsTopologicalBasis ℬ ∧ #ℬ ≤ (𝔠 : Cardinal.{0}) := by
  let clop : Set ℕ → Set BetaNatRemainder := fun A => {u | A ∈ u.val}
  refine ⟨Set.range clop, ?_, ?_⟩
  · convert (ultrafilterBasis_is_basis (α := ℕ)).induced
      ((↑) : BetaNatRemainder → Ultrafilter ℕ) using 1
    ext S
    simp only [Set.mem_range, Set.mem_image, ultrafilterBasis]
    constructor
    · rintro ⟨A, rfl⟩; exact ⟨{u : Ultrafilter ℕ | A ∈ u}, ⟨A, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨A, rfl⟩, rfl⟩; exact ⟨A, rfl⟩
  · calc #(Set.range clop) ≤ #(Set ℕ) := Cardinal.mk_range_le
      _ = 𝔠 := by simp [Cardinal.mk_set, Cardinal.two_power_aleph0]

/-- Under CH (`𝔠 = ℵ₁`), every nonempty compact Hausdorff extremally disconnected continuous
image of a zero-set in `ℕ*` is a continuous image of `ℕ*` (`TBE-OP-0760`). -/
theorem bellExtremallyDisconnectedImageZeroSetNotImageBetaNatRemainder_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ Opit2Ch01To17.BellExtremallyDisconnectedImageZeroSetNotImageBetaNatRemainder := by
  rintro ⟨K, hTK, hne, hcomp, ht2, hed, ⟨Z, g, hZzero, hgcont, hgsurj⟩, hnot⟩
  let : TopologicalSpace K := hTK
  have : Nonempty K := hne
  have : CompactSpace K := hcomp
  have : T2Space K := ht2
  have : ExtremallyDisconnected K := hed
  have : ZeroDimensionalSpace K := zeroDimensional_of_compact_t2_ed K
  obtain ⟨fZ, hfZeq⟩ := hZzero
  have hZclosed : IsClosed Z := by
    rw [hfZeq]; exact isClosed_eq fZ.continuous continuous_const
  have : CompactSpace BetaNatRemainder := by
    have hcl : IsClosed {u : Ultrafilter ℕ | (u : Filter ℕ) ≤ cofinite} := by
      rw [← isOpen_compl_iff]
      have hcompl : ({u : Ultrafilter ℕ | (u : Filter ℕ) ≤ cofinite})ᶜ =
          ⋃ n : ℕ, {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
        ext u
        simp only [mem_compl_iff, mem_ofPred_eq, mem_iUnion]
        constructor
        · intro hnot
          rw [Filter.le_def] at hnot
          push Not at hnot
          obtain ⟨s, hs, hsu⟩ := hnot
          have hfin : sᶜ.Finite := Filter.mem_cofinite.mp hs
          have hcmem : sᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.mpr hsu
          have hbi : (⋃ n ∈ sᶜ, ({n} : Set ℕ)) ∈ u := by
            convert hcmem using 1; ext x; simp
          obtain ⟨n, _, hsn⟩ := (Ultrafilter.finite_biUnion_mem_iff hfin).mp hbi
          exact ⟨n, hsn⟩
        · rintro ⟨n, hsn⟩ hle
          have hcof : ({n}ᶜ : Set ℕ) ∈ cofinite := by simp
          exact Ultrafilter.compl_mem_iff_notMem.mp (hle hcof) hsn
      rw [hcompl]
      exact isOpen_iUnion fun n => ultrafilter_isOpen_basic {n}
    exact isCompact_iff_compactSpace.mp hcl.isCompact
  have : CompactSpace Z := isCompact_iff_compactSpace.mp hZclosed.isCompact
  obtain ⟨ℬ, hℬ, hℬcard⟩ := betaNatRemainder_basis_card
  let ℬZ : Set (Set Z) := (fun S : Set BetaNatRemainder => ((↑) : Z → BetaNatRemainder) ⁻¹' S) '' ℬ
  have hℬZ : IsTopologicalBasis ℬZ := hℬ.induced ((↑) : Z → BetaNatRemainder)
  have hℬZcard : #ℬZ ≤ (𝔠 : Cardinal.{0}) := (Cardinal.mk_image_le).trans hℬcard
  have hZclop : #(TopologicalSpace.Clopens Z) ≤ (𝔠 : Cardinal.{0}) :=
    mk_clopens_le_of_basis hℬZ Cardinal.aleph0_le_continuum hℬZcard
  let pull : TopologicalSpace.Clopens K → TopologicalSpace.Clopens Z :=
    fun C => ⟨g ⁻¹' (C : Set K), C.isClopen'.preimage hgcont⟩
  have hpull_inj : Injective pull := by
    intro C₁ C₂ h
    ext x
    obtain ⟨z, rfl⟩ := hgsurj x
    have := congrArg (fun D : TopologicalSpace.Clopens Z => z ∈ (D : Set Z)) h
    exact iff_of_eq this
  have hKclop : #(TopologicalSpace.Clopens K) ≤ (𝔠 : Cardinal.{0}) :=
    (Cardinal.mk_le_of_injective hpull_inj).trans hZclop
  exact hnot (parovicenko_surjection_of_clopens_le hch K hKclop)

/-! ### Section 6: `TBE-OP-0130` (`DowExtremallyDisconnectedImageBetaNat`) -/

private noncomputable def unitMeas : Measure ℝ := volume.restrict (Icc (0 : ℝ) 1)

private theorem unitMeas_univ : unitMeas univ = 1 := by
  simp [unitMeas, Real.volume_Icc]

private theorem unitMeas_lt_top (A : Set ℝ) : unitMeas A < ∞ := by
  calc unitMeas A ≤ unitMeas univ := measure_mono (subset_univ A)
    _ = 1 := unitMeas_univ
    _ < ∞ := by norm_num

private abbrev MeasSet : Type := {A : Set ℝ // MeasurableSet A}

private def measRel (A B : MeasSet) : Prop := unitMeas (symmDiff A.val B.val) = 0

private def measSetoid : Setoid MeasSet where
  r := measRel
  iseqv :=
    { refl := fun A => by simp [measRel]
      symm := fun {A B} h => by simpa [measRel, symmDiff_comm] using h
      trans := fun {A B C} h1 h2 => by
        have hsub : symmDiff A.val C.val ⊆ symmDiff A.val B.val ∪ symmDiff B.val C.val :=
          symmDiff_triangle A.val B.val C.val
        have hle : unitMeas (symmDiff A.val C.val) ≤
            unitMeas (symmDiff A.val B.val) + unitMeas (symmDiff B.val C.val) :=
          (measure_mono hsub).trans (measure_union_le _ _)
        rw [h1, h2, add_zero] at hle
        exact le_antisymm hle zero_le }

private abbrev MeasAlg : Type := Quotient measSetoid

private theorem measRel_iff_sdiff (A B : MeasSet) :
    measRel A B ↔ unitMeas (A.val \ B.val) = 0 ∧ unitMeas (B.val \ A.val) = 0 := by
  constructor
  · intro h
    exact ⟨le_antisymm ((measure_mono subset_union_left).trans h.le) zero_le,
      le_antisymm ((measure_mono subset_union_right).trans h.le) zero_le⟩
  · rintro ⟨h1, h2⟩
    have hle : unitMeas (symmDiff A.val B.val) ≤
        unitMeas (A.val \ B.val) + unitMeas (B.val \ A.val) :=
      measure_union_le _ _
    rw [h1, h2, add_zero] at hle
    exact le_antisymm hle zero_le

private theorem meas_eq_of_rel {A B : MeasSet} (h : measRel A B) :
    unitMeas A.val = unitMeas B.val := by
  classical
  obtain ⟨h1, h2⟩ := (measRel_iff_sdiff A B).mp h
  have hle : ∀ X Y : MeasSet, unitMeas (X.val \ Y.val) = 0 → unitMeas X.val ≤ unitMeas Y.val := by
    intro X Y hXY
    have hsub : X.val ⊆ Y.val ∪ (X.val \ Y.val) := fun x hx =>
      if hy : x ∈ Y.val then Or.inl hy else Or.inr ⟨hx, hy⟩
    calc unitMeas X.val ≤ unitMeas Y.val + unitMeas (X.val \ Y.val) :=
          (measure_mono hsub).trans (measure_union_le _ _)
      _ = unitMeas Y.val := by rw [hXY, add_zero]
  exact le_antisymm (hle A B h1) (hle B A h2)

private noncomputable def measAlgVal : MeasAlg → ℝ≥0∞ :=
  Quotient.lift (fun A : MeasSet => unitMeas A.val) (fun _ _ h => meas_eq_of_rel h)

private def measAlgLe : MeasAlg → MeasAlg → Prop :=
  Quotient.lift₂ (fun A B : MeasSet => unitMeas (A.val \ B.val) = 0) fun A₁ B₁ A₂ B₂ hA hB => by
    apply propext
    obtain ⟨hA1, hA2⟩ := (measRel_iff_sdiff A₁ A₂).mp hA
    obtain ⟨hB1, hB2⟩ := (measRel_iff_sdiff B₁ B₂).mp hB
    have hstep : ∀ X₁ Y₁ X₂ Y₂ : MeasSet,
        unitMeas (X₂.val \ X₁.val) = 0 → unitMeas (Y₁.val \ Y₂.val) = 0 →
        unitMeas (X₁.val \ Y₁.val) = 0 → unitMeas (X₂.val \ Y₂.val) = 0 := by
      intro X₁ Y₁ X₂ Y₂ hX hY hXY
      have hsub : X₂.val \ Y₂.val ⊆ (X₂.val \ X₁.val) ∪ (X₁.val \ Y₁.val) ∪ (Y₁.val \ Y₂.val) := by
        intro x ⟨hx2, hy2⟩
        by_cases hx1 : x ∈ X₁.val
        · by_cases hy1 : x ∈ Y₁.val
          · exact Or.inr ⟨hy1, hy2⟩
          · exact Or.inl (Or.inr ⟨hx1, hy1⟩)
        · exact Or.inl (Or.inl ⟨hx2, hx1⟩)
      have hle : unitMeas (X₂.val \ Y₂.val) ≤
          (unitMeas (X₂.val \ X₁.val) + unitMeas (X₁.val \ Y₁.val)) + unitMeas (Y₁.val \ Y₂.val) :=
        (measure_mono hsub).trans ((measure_union_le _ _).trans
          (add_le_add_left (measure_union_le _ _) _))
      rw [hX, hXY, hY, add_zero, add_zero] at hle
      exact le_antisymm hle zero_le
    exact ⟨hstep A₁ B₁ A₂ B₂ hA2 hB1, hstep A₂ B₂ A₁ B₁ hA1 hB2⟩

private def measAlgInf : MeasAlg → MeasAlg → MeasAlg :=
  Quotient.lift₂ (fun A B : MeasSet => ⟦⟨A.val ∩ B.val, A.property.inter B.property⟩⟧)
    fun A₁ B₁ A₂ B₂ hA hB => by
    apply Quotient.sound
    change unitMeas (symmDiff (A₁.val ∩ B₁.val) (A₂.val ∩ B₂.val)) = 0
    have hsub : symmDiff (A₁.val ∩ B₁.val) (A₂.val ∩ B₂.val) ⊆
        symmDiff A₁.val A₂.val ∪ symmDiff B₁.val B₂.val := by
      intro x hx
      rcases hx with ⟨⟨h1, h2⟩, hnot⟩ | ⟨⟨h1, h2⟩, hnot⟩
      · by_cases hA2 : x ∈ A₂.val
        · exact Or.inr (Or.inl ⟨h2, fun hB2 => hnot ⟨hA2, hB2⟩⟩)
        · exact Or.inl (Or.inl ⟨h1, hA2⟩)
      · by_cases hA1 : x ∈ A₁.val
        · exact Or.inr (Or.inr ⟨h2, fun hB1 => hnot ⟨hA1, hB1⟩⟩)
        · exact Or.inl (Or.inr ⟨h1, hA1⟩)
    have hle : unitMeas (symmDiff (A₁.val ∩ B₁.val) (A₂.val ∩ B₂.val)) ≤
        unitMeas (symmDiff A₁.val A₂.val) + unitMeas (symmDiff B₁.val B₂.val) :=
      (measure_mono hsub).trans (measure_union_le _ _)
    rw [show unitMeas (symmDiff A₁.val A₂.val) = 0 from hA,
      show unitMeas (symmDiff B₁.val B₂.val) = 0 from hB, add_zero] at hle
    exact le_antisymm hle zero_le

private def measAlgSup : MeasAlg → MeasAlg → MeasAlg :=
  Quotient.lift₂ (fun A B : MeasSet => ⟦⟨A.val ∪ B.val, A.property.union B.property⟩⟧)
    fun A₁ B₁ A₂ B₂ hA hB => by
    apply Quotient.sound
    change unitMeas (symmDiff (A₁.val ∪ B₁.val) (A₂.val ∪ B₂.val)) = 0
    have hsub : symmDiff (A₁.val ∪ B₁.val) (A₂.val ∪ B₂.val) ⊆
        symmDiff A₁.val A₂.val ∪ symmDiff B₁.val B₂.val := by
      intro x hx
      rcases hx with ⟨h12, hnot⟩ | ⟨h12, hnot⟩
      · rcases h12 with h1 | h2
        · exact Or.inl (Or.inl ⟨h1, fun h => hnot (Or.inl h)⟩)
        · exact Or.inr (Or.inl ⟨h2, fun h => hnot (Or.inr h)⟩)
      · rcases h12 with h1 | h2
        · exact Or.inl (Or.inr ⟨h1, fun h => hnot (Or.inl h)⟩)
        · exact Or.inr (Or.inr ⟨h2, fun h => hnot (Or.inr h)⟩)
    have hle : unitMeas (symmDiff (A₁.val ∪ B₁.val) (A₂.val ∪ B₂.val)) ≤
        unitMeas (symmDiff A₁.val A₂.val) + unitMeas (symmDiff B₁.val B₂.val) :=
      (measure_mono hsub).trans (measure_union_le _ _)
    rw [show unitMeas (symmDiff A₁.val A₂.val) = 0 from hA,
      show unitMeas (symmDiff B₁.val B₂.val) = 0 from hB, add_zero] at hle
    exact le_antisymm hle zero_le

private def measAlgCompl : MeasAlg → MeasAlg :=
  Quotient.lift (fun A : MeasSet => ⟦⟨A.valᶜ, A.property.compl⟩⟧) fun A₁ A₂ hA => by
    apply Quotient.sound
    change unitMeas (symmDiff A₁.valᶜ A₂.valᶜ) = 0
    have heq : symmDiff A₁.valᶜ A₂.valᶜ = symmDiff A₁.val A₂.val := by
      ext x; simp [symmDiff]; tauto
    rw [heq]; exact hA

private def measAlgSdiff : MeasAlg → MeasAlg → MeasAlg :=
  fun x y => measAlgInf x (measAlgCompl y)

private def measAlgHimp : MeasAlg → MeasAlg → MeasAlg :=
  fun x y => measAlgSup y (measAlgCompl x)

private instance : BooleanAlgebra MeasAlg where
  le := measAlgLe
  le_refl := fun x => Quotient.inductionOn x fun A => by simp [measAlgLe]
  le_trans := fun x y z => Quotient.inductionOn₃ x y z fun A B C hAB hBC => by
    classical
    change unitMeas (A.val \ C.val) = 0
    have hsub : A.val \ C.val ⊆ (A.val \ B.val) ∪ (B.val \ C.val) := fun t ⟨htA, htC⟩ =>
      if htB : t ∈ B.val then Or.inr ⟨htB, htC⟩ else Or.inl ⟨htA, htB⟩
    have hle : unitMeas (A.val \ C.val) ≤ unitMeas (A.val \ B.val) + unitMeas (B.val \ C.val) :=
      (measure_mono hsub).trans (measure_union_le _ _)
    rw [show unitMeas (A.val \ B.val) = 0 from hAB, show unitMeas (B.val \ C.val) = 0 from hBC,
      add_zero] at hle
    exact le_antisymm hle zero_le
  le_antisymm := fun x y => Quotient.inductionOn₂ x y fun A B hAB hBA =>
    Quotient.sound ((measRel_iff_sdiff A B).mpr ⟨hAB, hBA⟩)
  inf := measAlgInf
  inf_le_left := fun x y => Quotient.inductionOn₂ x y fun A B => by
    change unitMeas ((A.val ∩ B.val) \ A.val) = 0
    rw [Set.sdiff_eq_empty.mpr inter_subset_left, measure_empty]
  inf_le_right := fun x y => Quotient.inductionOn₂ x y fun A B => by
    change unitMeas ((A.val ∩ B.val) \ B.val) = 0
    rw [Set.sdiff_eq_empty.mpr inter_subset_right, measure_empty]
  le_inf := fun x y z => Quotient.inductionOn₃ x y z fun A B C hAB hAC => by
    change unitMeas (A.val \ (B.val ∩ C.val)) = 0
    have hsub : A.val \ (B.val ∩ C.val) ⊆ (A.val \ B.val) ∪ (A.val \ C.val) := by
      intro t ⟨htA, hnot⟩
      by_cases htB : t ∈ B.val
      · exact Or.inr ⟨htA, fun htC => hnot ⟨htB, htC⟩⟩
      · exact Or.inl ⟨htA, htB⟩
    have hle : unitMeas (A.val \ (B.val ∩ C.val)) ≤
        unitMeas (A.val \ B.val) + unitMeas (A.val \ C.val) :=
      (measure_mono hsub).trans (measure_union_le _ _)
    rw [show unitMeas (A.val \ B.val) = 0 from hAB, show unitMeas (A.val \ C.val) = 0 from hAC,
      add_zero] at hle
    exact le_antisymm hle zero_le
  sup := measAlgSup
  le_sup_left := fun x y => Quotient.inductionOn₂ x y fun A B => by
    change unitMeas (A.val \ (A.val ∪ B.val)) = 0
    rw [Set.sdiff_eq_empty.mpr subset_union_left, measure_empty]
  le_sup_right := fun x y => Quotient.inductionOn₂ x y fun A B => by
    change unitMeas (B.val \ (A.val ∪ B.val)) = 0
    rw [Set.sdiff_eq_empty.mpr subset_union_right, measure_empty]
  sup_le := fun x y z => Quotient.inductionOn₃ x y z fun A B C hAC hBC => by
    change unitMeas ((A.val ∪ B.val) \ C.val) = 0
    have hsub : (A.val ∪ B.val) \ C.val ⊆ (A.val \ C.val) ∪ (B.val \ C.val) := by
      intro t ⟨hAB, htC⟩; rcases hAB with h | h
      · exact Or.inl ⟨h, htC⟩
      · exact Or.inr ⟨h, htC⟩
    have hle : unitMeas ((A.val ∪ B.val) \ C.val) ≤
        unitMeas (A.val \ C.val) + unitMeas (B.val \ C.val) :=
      (measure_mono hsub).trans (measure_union_le _ _)
    rw [show unitMeas (A.val \ C.val) = 0 from hAC, show unitMeas (B.val \ C.val) = 0 from hBC,
      add_zero] at hle
    exact le_antisymm hle zero_le
  le_sup_inf := fun x y z => Quotient.inductionOn₃ x y z fun A B C => by
    change unitMeas (((A.val ∪ B.val) ∩ (A.val ∪ C.val)) \ (A.val ∪ (B.val ∩ C.val))) = 0
    rw [← Set.union_inter_distrib_left, Set.sdiff_self, measure_empty]
  bot := ⟦⟨∅, MeasurableSet.empty⟩⟧
  bot_le := fun x => Quotient.inductionOn x fun A => by
    change unitMeas (∅ \ A.val) = 0; simp
  top := ⟦⟨univ, MeasurableSet.univ⟩⟧
  le_top := fun x => Quotient.inductionOn x fun A => by
    change unitMeas (A.val \ univ) = 0; simp
  compl := measAlgCompl
  sdiff := measAlgSdiff
  sdiff_eq := fun _ _ => rfl
  himp := measAlgHimp
  himp_eq := fun _ _ => rfl
  inf_compl_le_bot := fun x => Quotient.inductionOn x fun A => by
    change unitMeas ((A.val ∩ A.valᶜ) \ ∅) = 0; simp
  top_le_sup_compl := fun x => Quotient.inductionOn x fun A => by
    change unitMeas (univ \ (A.val ∪ A.valᶜ)) = 0; simp

/-- Every subset `S ⊆ MeasAlg` has a least upper bound `b ∈ MeasAlg` (completeness). -/
private theorem measAlg_exists_sSup (S : Set MeasAlg) :
    ∃ b : MeasAlg, (∀ x ∈ S, x ≤ b) ∧ (∀ y : MeasAlg, (∀ x ∈ S, x ≤ y) → b ≤ y) := by
  classical
  let rep : MeasAlg → MeasSet := fun x => Quotient.out x
  have hrep : ∀ x : MeasAlg, (⟦rep x⟧ : MeasAlg) = x := Quotient.out_eq
  let Ufin : Finset S → Set ℝ := fun F => ⋃ x ∈ F, (rep x.val).val
  have hUfin_m : ∀ F : Finset S, MeasurableSet (Ufin F) := fun F =>
    F.measurableSet_biUnion fun x _ => (rep x.val).property
  let s : ℝ≥0∞ := ⨆ F : Finset S, unitMeas (Ufin F)
  have hs_le : s ≤ 1 := iSup_le fun F => by
    calc unitMeas (Ufin F) ≤ unitMeas univ := measure_mono (subset_univ _)
      _ = 1 := unitMeas_univ
  have hs_ne_top : s ≠ ∞ := (hs_le.trans_lt (by norm_num : (1 : ℝ≥0∞) < ∞)).ne
  have hpick : ∀ n : ℕ, ∃ F : Finset S, s ≤ unitMeas (Ufin F) + (1 / ((n : ℝ≥0∞) + 1)) := by
    intro n
    by_cases hs0 : s = 0
    · exact ⟨∅, by simp [hs0]⟩
    · have hpos : (0 : ℝ≥0∞) < 1 / ((n : ℝ≥0∞) + 1) := by
        rw [one_div]
        exact ENNReal.inv_pos.mpr
          (ENNReal.add_ne_top.mpr ⟨ENNReal.natCast_ne_top n, by norm_num⟩)
      have hlt : s - (1 / ((n : ℝ≥0∞) + 1)) < s := ENNReal.sub_lt_self hs_ne_top hs0 hpos.ne'
      obtain ⟨F, hF⟩ := lt_iSup_iff.mp hlt
      exact ⟨F, tsub_le_iff_right.mp hF.le⟩
  choose seqF hseqF using hpick
  let U : Set ℝ := ⋃ n : ℕ, Ufin (seqF n)
  have hUm : MeasurableSet U := MeasurableSet.iUnion fun n => hUfin_m (seqF n)
  let b : MeasAlg := ⟦⟨U, hUm⟩⟧
  refine ⟨b, ?_, ?_⟩
  · intro x hx
    rw [← hrep x]
    change unitMeas ((rep x).val \ U) = 0
    by_contra hne0
    have hlt_top : unitMeas ((rep x).val \ U) ≠ ∞ := (unitMeas_lt_top _).ne
    obtain ⟨n, hn⟩ : ∃ n : ℕ, (1 / ((n : ℝ≥0∞) + 1)) < unitMeas ((rep x).val \ U) := by
      obtain ⟨N, hN⟩ := exists_nat_gt ((unitMeas ((rep x).val \ U)).toReal⁻¹)
      refine ⟨N, ?_⟩
      have htr_pos : 0 < (unitMeas ((rep x).val \ U)).toReal := ENNReal.toReal_pos hne0 hlt_top
      have hinv_lt : (1 : ℝ) / ((N : ℝ) + 1) < (unitMeas ((rep x).val \ U)).toReal := by
        rw [div_lt_iff₀ (by positivity)]
        have h1 : (unitMeas ((rep x).val \ U)).toReal⁻¹ < (N : ℝ) + 1 := by linarith
        have := mul_lt_mul_of_pos_left h1 htr_pos
        rwa [mul_inv_cancel₀ htr_pos.ne'] at this
      have hcast : (1 / ((N : ℝ≥0∞) + 1)) = ENNReal.ofReal (1 / ((N : ℝ) + 1)) := by
        rw [ENNReal.ofReal_div_of_pos (by positivity), ENNReal.ofReal_one,
          ENNReal.ofReal_add (Nat.cast_nonneg N) zero_le_one,
          ENNReal.ofReal_natCast, ENNReal.ofReal_one]
      rw [hcast, ← ENNReal.ofReal_toReal hlt_top]
      exact (ENNReal.ofReal_lt_ofReal_iff htr_pos).mpr hinv_lt
    let F' : Finset S := insert ⟨x, hx⟩ (seqF n)
    have hdisj : Disjoint (Ufin (seqF n)) ((rep x).val \ U) :=
      Set.disjoint_left.mpr fun t ht1 ht2 => ht2.2 (mem_iUnion.mpr ⟨n, ht1⟩)
    have hsub : Ufin (seqF n) ∪ ((rep x).val \ U) ⊆ Ufin F' := by
      intro t ht
      rcases ht with ht | ht
      · simp only [Ufin, mem_iUnion] at ht ⊢
        obtain ⟨y, hy, hty⟩ := ht
        exact ⟨y, Finset.mem_insert_of_mem hy, hty⟩
      · exact mem_iUnion₂.mpr ⟨⟨x, hx⟩, Finset.mem_insert_self _ _, ht.1⟩
    have hsum_le : unitMeas (Ufin (seqF n)) + unitMeas ((rep x).val \ U) ≤ s := by
      calc unitMeas (Ufin (seqF n)) + unitMeas ((rep x).val \ U)
          = unitMeas (Ufin (seqF n) ∪ ((rep x).val \ U)) :=
            (measure_union hdisj ((rep x).property.diff hUm)).symm
        _ ≤ unitMeas (Ufin F') := measure_mono hsub
        _ ≤ s := le_iSup (fun F : Finset S => unitMeas (Ufin F)) F'
    have hstrict : s < unitMeas (Ufin (seqF n)) + unitMeas ((rep x).val \ U) :=
      (hseqF n).trans_lt (ENNReal.add_lt_add_left (unitMeas_lt_top _).ne hn)
    exact (hsum_le.trans_lt hstrict).false
  · intro y hy
    rw [← hrep y]
    change unitMeas (U \ (rep y).val) = 0
    have hsub : U \ (rep y).val ⊆ ⋃ n : ℕ, ⋃ x ∈ seqF n, (rep x.val).val \ (rep y).val := by
      intro t ⟨htU, hty⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp htU
      obtain ⟨x, hxF, htx⟩ := mem_iUnion₂.mp hn
      exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨x, hxF, htx, hty⟩⟩
    refine le_antisymm ((measure_mono hsub).trans ?_) zero_le
    refine (measure_iUnion_le _).trans ?_
    have hzero : ∀ n : ℕ, unitMeas (⋃ x ∈ seqF n, (rep x.val).val \ (rep y).val) = 0 := fun n => by
      refine le_antisymm ((measure_biUnion_finset_le _ _).trans ?_) zero_le
      exact le_of_eq (Finset.sum_eq_zero fun x _ => by
        have hle : x.val ≤ y := hy x.val x.property
        rw [← hrep x.val, ← hrep y] at hle
        exact hle)
    rw [show (fun n => unitMeas (⋃ x ∈ seqF n, (rep x.val).val \ (rep y).val)) = fun _ => 0 from
      funext hzero]
    simp

/-- The Lebesgue measure algebra on `[0, 1]` has cardinality at most `𝔠` (every measurable set is
equal mod null to a `G_δ` set). -/
private theorem mk_measAlg_le_continuum : #MeasAlg ≤ (𝔠 : Cardinal.{0}) := by
  classical
  have hGδ : ∀ x : MeasAlg, ∃ U : ℕ → {V : Set ℝ // IsOpen V},
      x = ⟦⟨⋂ n, (U n).val, MeasurableSet.iInter fun n => (U n).property.measurableSet⟩⟧ := by
    intro x
    obtain ⟨A, rfl⟩ := Quotient.exists_rep x
    let A0 : Set ℝ := A.val ∩ Icc (0 : ℝ) 1
    have hA0m : MeasurableSet A0 := A.property.inter measurableSet_Icc
    have hA0lt : volume A0 ≠ ∞ := by
      have hle : volume A0 ≤ volume (Icc (0 : ℝ) 1) := measure_mono inter_subset_right
      rw [Real.volume_Icc] at hle
      exact (hle.trans_lt (by norm_num)).ne
    have hpick : ∀ n : ℕ, ∃ V : {V : Set ℝ // IsOpen V},
        A0 ⊆ V.val ∧ volume (V.val \ A0) < 1 / ((n : ℝ≥0∞) + 1) := by
      intro n
      have hpos : (1 / ((n : ℝ≥0∞) + 1)) ≠ 0 := by
        rw [one_div]; exact (ENNReal.inv_pos.mpr
          (ENNReal.add_ne_top.mpr ⟨ENNReal.natCast_ne_top n, by norm_num⟩)).ne'
      obtain ⟨V, hAV, hVo, _, hlt⟩ := hA0m.exists_isOpen_sdiff_lt hA0lt hpos
      exact ⟨⟨V, hVo⟩, hAV, hlt⟩
    choose U hU using hpick
    refine ⟨U, Quotient.sound ((measRel_iff_sdiff _ _).mpr ⟨?_, ?_⟩)⟩
    · change unitMeas (A.val \ ⋂ n, (U n).val) = 0
      rw [unitMeas, Measure.restrict_apply (A.property.diff
        (MeasurableSet.iInter fun n => (U n).property.measurableSet))]
      have hempty : (A.val \ ⋂ n, (U n).val) ∩ Icc (0 : ℝ) 1 = ∅ := by
        ext t; simp only [mem_inter_iff, Set.mem_sdiff, mem_empty_iff_false, iff_false]
        rintro ⟨⟨htA, hnot⟩, htI⟩
        exact hnot (mem_iInter.mpr fun n => (hU n).1 ⟨htA, htI⟩)
      rw [hempty, measure_empty]
    · change unitMeas ((⋂ n, (U n).val) \ A.val) = 0
      refine le_antisymm ?_ zero_le
      by_contra hpos
      push Not at hpos
      have hne0 : unitMeas ((⋂ n, (U n).val) \ A.val) ≠ 0 := hpos.ne'
      have hlt_top : unitMeas ((⋂ n, (U n).val) \ A.val) ≠ ∞ := (unitMeas_lt_top _).ne
      obtain ⟨N, hN⟩ := exists_nat_gt ((unitMeas ((⋂ n, (U n).val) \ A.val)).toReal⁻¹)
      have htr_pos : 0 < (unitMeas ((⋂ n, (U n).val) \ A.val)).toReal :=
        ENNReal.toReal_pos hne0 hlt_top
      have hinv_lt : (1 : ℝ) / ((N : ℝ) + 1) < (unitMeas ((⋂ n, (U n).val) \ A.val)).toReal := by
        rw [div_lt_iff₀ (by positivity)]
        have h1 : (unitMeas ((⋂ n, (U n).val) \ A.val)).toReal⁻¹ < (N : ℝ) + 1 := by linarith
        have := mul_lt_mul_of_pos_left h1 htr_pos
        rwa [mul_inv_cancel₀ htr_pos.ne'] at this
      have hcast : (1 / ((N : ℝ≥0∞) + 1)) = ENNReal.ofReal (1 / ((N : ℝ) + 1)) := by
        rw [ENNReal.ofReal_div_of_pos (by positivity), ENNReal.ofReal_one,
          ENNReal.ofReal_add (Nat.cast_nonneg N) zero_le_one,
          ENNReal.ofReal_natCast, ENNReal.ofReal_one]
      have hltN : 1 / ((N : ℝ≥0∞) + 1) < unitMeas ((⋂ n, (U n).val) \ A.val) := by
        rw [hcast, ← ENNReal.ofReal_toReal hlt_top]
        exact (ENNReal.ofReal_lt_ofReal_iff htr_pos).mpr hinv_lt
      have hleN : unitMeas ((⋂ n, (U n).val) \ A.val) ≤ volume ((U N).val \ A0) := by
        rw [unitMeas, Measure.restrict_apply
          ((MeasurableSet.iInter fun n => (U n).property.measurableSet).diff A.property)]
        refine measure_mono fun t ⟨⟨htU, htA⟩, htI⟩ =>
          ⟨mem_iInter.mp htU N, fun h => htA h.1⟩
      exact (hltN.trans (hleN.trans_lt (hU N).2)).false
  choose f hf using hGδ
  have hinj : Injective f := fun x y h => by rw [hf x, hf y, h]
  have hopen_card : #{V : Set ℝ // IsOpen V} ≤ (𝔠 : Cardinal.{0}) := by
    obtain ⟨ℬ, hℬcnt, _, hℬ⟩ := TopologicalSpace.exists_countable_basis ℝ
    have hsurj : ∀ V : {V : Set ℝ // IsOpen V}, ∃ S : Set ℬ, V.val = ⋃ B ∈ S, B.val := by
      intro V
      refine ⟨{B : ℬ | B.val ⊆ V.val}, Subset.antisymm ?_ ?_⟩
      · intro x hx
        obtain ⟨B, hBℬ, hxB, hBV⟩ := hℬ.exists_subset_of_mem_open hx V.property
        exact mem_iUnion₂.mpr ⟨⟨B, hBℬ⟩, hBV, hxB⟩
      · intro x hx
        obtain ⟨B, hBV, hxB⟩ := mem_iUnion₂.mp hx
        exact hBV hxB
    choose g hg using hsurj
    have hginj : Injective g := fun V₁ V₂ h => by
      ext x; have := congrArg (fun S : Set ℬ => x ∈ ⋃ B ∈ S, B.val) h
      simpa [← hg V₁, ← hg V₂] using this
    have hℬle : #ℬ ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hℬcnt
    calc #{V : Set ℝ // IsOpen V} ≤ #(Set ℬ) := Cardinal.mk_le_of_injective hginj
      _ = 2 ^ #ℬ := Cardinal.mk_set
      _ ≤ 2 ^ (ℵ₀ : Cardinal.{0}) := Cardinal.power_le_power_left (by norm_num) hℬle
      _ = 𝔠 := Cardinal.two_power_aleph0
  calc #MeasAlg ≤ #(ℕ → {V : Set ℝ // IsOpen V}) := Cardinal.mk_le_of_injective hinj
    _ = (#{V : Set ℝ // IsOpen V}) ^ (ℵ₀ : Cardinal.{0}) := by
        simp [Cardinal.prod_const]
    _ ≤ (𝔠 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) := Cardinal.power_le_power_right hopen_card
    _ = 𝔠 := by
        rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]

/-- The Stone space of the Lebesgue measure algebra on `[0, 1]`. -/
private abbrev MeasStoneSpace : Type :=
  {u : MeasAlg → Bool //
    u ⊥ = false ∧ u ⊤ = true ∧
    (∀ a, u aᶜ = !u a) ∧ (∀ a b, u (a ⊓ b) = (u a && u b))}

private theorem exists_measStone_mem {a : MeasAlg} (ha : a ≠ ⊥) :
    ∃ u : MeasStoneSpace, u.val a = true := by
  classical
  let 𝒞 : Set (Set MeasAlg) := {ℱ |
    a ∈ ℱ ∧ (⊥ : MeasAlg) ∉ ℱ ∧
    (∀ x y, x ∈ ℱ → y ∈ ℱ → x ⊓ y ∈ ℱ) ∧
    (∀ x y, x ∈ ℱ → x ≤ y → y ∈ ℱ)}
  have hup_mem : {b : MeasAlg | a ≤ b} ∈ 𝒞 := by
    refine ⟨Set.mem_ofPred_eq.mpr le_rfl,
      fun h => ha (le_bot_iff.mp (Set.mem_ofPred_eq.mp h)),
      fun _ _ hx hy =>
        Set.mem_ofPred_eq.mpr (le_inf (Set.mem_ofPred_eq.mp hx) (Set.mem_ofPred_eq.mp hy)),
      fun _ _ hx hxy => Set.mem_ofPred_eq.mpr (le_trans (Set.mem_ofPred_eq.mp hx) hxy)⟩
  have hzorn : ∃ M ∈ 𝒞, ∀ ℱ ∈ 𝒞, M ⊆ ℱ → ℱ = M := by
    obtain ⟨M, hMmax⟩ := zorn_subset 𝒞 fun c hc hchain => by
      by_cases hce : c.Nonempty
      · refine ⟨⋃₀ c, ⟨?_, ?_, ?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
        · obtain ⟨s, hs⟩ := hce; exact mem_sUnion.mpr ⟨s, hs, (hc hs).1⟩
        · rintro ⟨s, hs, hbot⟩; exact (hc hs).2.1 hbot
        · rintro x y ⟨s₁, hs₁, hx⟩ ⟨s₂, hs₂, hy⟩
          rcases hchain.total hs₁ hs₂ with h12 | h21
          · exact mem_sUnion.mpr ⟨s₂, hs₂, (hc hs₂).2.2.1 x y (h12 hx) hy⟩
          · exact mem_sUnion.mpr ⟨s₁, hs₁, (hc hs₁).2.2.1 x y hx (h21 hy)⟩
        · rintro x y ⟨s, hs, hx⟩ hxy
          exact mem_sUnion.mpr ⟨s, hs, (hc hs).2.2.2 x y hx hxy⟩
      · refine ⟨{b | a ≤ b}, hup_mem, fun s hs => (hce ⟨s, hs⟩).elim⟩
    exact ⟨M, hMmax.prop, fun ℱ hℱ hsub => (hMmax.eq_of_subset hℱ hsub).symm⟩
  obtain ⟨M, hM, hMmax⟩ := hzorn
  have hMtop : (⊤ : MeasAlg) ∈ M := hM.2.2.2 a ⊤ hM.1 le_top
  have hMcompl : ∀ x : MeasAlg, x ∈ M ∨ xᶜ ∈ M := by
    intro x
    by_cases hx : x ∈ M
    · exact Or.inl hx
    · right
      by_contra hxc
      have hbad : ∃ m ∈ M, m ⊓ x = ⊥ := by
        by_contra hno; push Not at hno
        let M' : Set MeasAlg := {y | ∃ m ∈ M, m ⊓ x ≤ y}
        have hsub : M ⊆ M' := fun m hm => ⟨m, hm, inf_le_left⟩
        have hM' : M' ∈ 𝒞 :=
          ⟨hsub hM.1, fun ⟨m, hm, hle⟩ => hno m hm (le_bot_iff.mp hle),
            fun y₁ y₂ ⟨m₁, hm₁, h1⟩ ⟨m₂, hm₂, h2⟩ =>
              ⟨m₁ ⊓ m₂, hM.2.2.1 m₁ m₂ hm₁ hm₂,
                le_inf ((inf_le_inf_right x inf_le_left).trans h1)
                  ((inf_le_inf_right x inf_le_right).trans h2)⟩,
            fun y₁ y₂ ⟨m, hm, h1⟩ h12 => ⟨m, hm, h1.trans h12⟩⟩
        have heq := hMmax M' hM' hsub
        exact hx (heq ▸ ⟨⊤, hMtop, inf_le_right⟩)
      obtain ⟨m, hm, hmx⟩ := hbad
      have hle : m ≤ xᶜ := le_compl_iff_disjoint_right.mpr (disjoint_iff.mpr hmx)
      exact hxc (hM.2.2.2 m xᶜ hm hle)
  have hMnotboth : ∀ x : MeasAlg, ¬ (x ∈ M ∧ xᶜ ∈ M) := fun x ⟨h1, h2⟩ =>
    hM.2.1 (by simpa [inf_compl_eq_bot] using hM.2.2.1 x xᶜ h1 h2)
  refine ⟨⟨fun x => decide (x ∈ M), ?_, ?_, ?_, ?_⟩, by simp [hM.1]⟩
  · simp [hM.2.1]
  · simp [hMtop]
  · intro x
    rcases hMcompl x with hx | hxc
    · have : xᶜ ∉ M := fun h => hMnotboth x ⟨hx, h⟩
      simp [hx, this]
    · have : x ∉ M := fun h => hMnotboth x ⟨h, hxc⟩
      simp [hxc, this]
  · intro x y
    by_cases hx : x ∈ M <;> by_cases hy : y ∈ M
    · simp [hx, hy, hM.2.2.1 x y hx hy]
    · have : x ⊓ y ∉ M := fun h => hy (hM.2.2.2 _ _ h inf_le_right)
      simp [hx, hy, this]
    · have : x ⊓ y ∉ M := fun h => hx (hM.2.2.2 _ _ h inf_le_left)
      simp [hx, hy, this]
    · have : x ⊓ y ∉ M := fun h => hx (hM.2.2.2 _ _ h inf_le_left)
      simp [hx, hy, this]

private theorem measStone_mono (u : MeasStoneSpace) {a b : MeasAlg} (hle : a ≤ b)
    (ha : u.val a = true) : u.val b = true := by
  have hinf : a ⊓ b = a := inf_eq_left.mpr hle
  have h := u.property.2.2.2 a b
  rw [hinf, ha] at h
  simpa using h.symm

private theorem measStone_sup (u : MeasStoneSpace) (a b : MeasAlg) :
    u.val (a ⊔ b) = (u.val a || u.val b) := by
  have heq : a ⊔ b = (aᶜ ⊓ bᶜ)ᶜ := by simp [compl_inf]
  rw [heq, u.property.2.2.1, u.property.2.2.2, u.property.2.2.1, u.property.2.2.1]
  cases u.val a <;> cases u.val b <;> rfl

private theorem measStone_extremallyDisconnected : ExtremallyDisconnected MeasStoneSpace := by
  classical
  constructor
  intro U hUo
  let basic : MeasAlg → Set MeasStoneSpace := fun a => {u | u.val a = true}
  have hbasic_clop : ∀ a : MeasAlg, IsClopen (basic a) := fun a =>
    (isClopen_discrete {true}).preimage ((continuous_apply a).comp continuous_subtypeVal)
  have hbasic_nhds : ∀ (u : MeasStoneSpace) {V : Set MeasStoneSpace},
      IsOpen V → u ∈ V → ∃ a : MeasAlg, u ∈ basic a ∧ basic a ⊆ V := by
    intro u V hVo huV
    rw [isOpen_induced_iff] at hVo
    obtain ⟨W, hWo, rfl⟩ := hVo
    rw [isOpen_pi_iff] at hWo
    obtain ⟨I, T, hT, hIT⟩ := hWo u.val huV
    let a : MeasAlg := I.inf fun i => if u.val i then i else iᶜ
    have hua : u.val a = true := by
      change u.val (I.inf fun i => if u.val i then i else iᶜ) = true
      clear hIT hT
      induction I using Finset.cons_induction with
      | empty => exact u.property.2.1
      | cons i s his ih =>
        rw [Finset.inf_cons, u.property.2.2.2, ih, Bool.and_true]
        cases h : u.val i <;> simp [u.property.2.2.1, h]
    refine ⟨a, hua, fun v hv => hIT fun i hi => ?_⟩
    have hle : a ≤ (if u.val i then i else iᶜ) := Finset.inf_le hi
    have hvi := measStone_mono v hle hv
    have heq : v.val i = u.val i := by
      cases h : u.val i
      · simp only [h, Bool.false_eq_true, ↓reduceIte] at hvi
        rw [v.property.2.2.1, Bool.not_eq_true'] at hvi
        exact hvi
      · simpa [h] using hvi
    rw [heq]; exact (hT i hi).2
  let S : Set MeasAlg := {a | basic a ⊆ U}
  obtain ⟨b, hb_ub, hb_lub⟩ := measAlg_exists_sSup S
  have hcl_eq : closure U = basic b := by
    refine Subset.antisymm ?_ ?_
    · refine (hbasic_clop b).isClosed.closure_subset_iff.mpr fun u hu => ?_
      obtain ⟨a, hua, haU⟩ := hbasic_nhds u hUo hu
      exact measStone_mono u (hb_ub a haU) hua
    · intro u hub
      rw [mem_closure_iff]
      intro V hVo huV
      obtain ⟨c, huc, hcV⟩ := hbasic_nhds u hVo huV
      have hbc_ne : b ⊓ c ≠ ⊥ := by
        intro hbot
        have h1 : u.val (b ⊓ c) = true := by rw [u.property.2.2.2, hub, huc]; rfl
        rw [hbot, u.property.1] at h1
        exact Bool.false_ne_true h1
      have hex_a : ∃ a ∈ S, a ⊓ c ≠ ⊥ := by
        by_contra hall; push Not at hall
        have hle_cc : b ≤ cᶜ := hb_lub cᶜ fun a ha =>
          le_compl_iff_disjoint_right.mpr (disjoint_iff.mpr (hall a ha))
        exact hbc_ne (disjoint_iff.mp (le_compl_iff_disjoint_right.mp hle_cc))
      obtain ⟨a, haS, hac⟩ := hex_a
      obtain ⟨v, hvac⟩ := exists_measStone_mem hac
      have hva : v.val a = true := measStone_mono v inf_le_left hvac
      have hvc : v.val c = true := measStone_mono v inf_le_right hvac
      exact ⟨v, hcV hvc, haS hva⟩
  rw [hcl_eq]
  exact (hbasic_clop b).isOpen

private theorem measStone_not_separable : ¬ SeparableSpace MeasStoneSpace := by
  classical
  rintro ⟨⟨D, hDcnt, hDdense⟩⟩
  have htop_ne : (⊤ : MeasAlg) ≠ ⊥ := by
    intro h
    have h1 : measAlgVal (⊤ : MeasAlg) = measAlgVal (⊥ : MeasAlg) := congrArg measAlgVal h
    change unitMeas univ = unitMeas ∅ at h1
    rw [unitMeas_univ, measure_empty] at h1
    exact one_ne_zero h1
  have hne : Nonempty MeasStoneSpace := by
    obtain ⟨u, _⟩ := exists_measStone_mem htop_ne
    exact ⟨u⟩
  have hDne : D.Nonempty := hDdense.nonempty
  have : Countable D := hDcnt.to_subtype
  have : Nonempty D := hDne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat D
  let J (n : ℕ) (k : ℕ) : Set ℝ :=
    Icc ((k : ℝ) / (2 : ℝ) ^ (n + 2)) (((k : ℝ) + 1) / (2 : ℝ) ^ (n + 2))
  have hJm : ∀ n k, MeasurableSet (J n k) := fun _ _ => measurableSet_Icc
  have hcov : ∀ n : ℕ, (⊤ : MeasAlg) ≤ (Finset.range (2 ^ (n + 2))).sup
      fun k => (⟦⟨J n k, hJm n k⟩⟧ : MeasAlg) := by
    intro n
    have hsup_eq : ∀ m : ℕ, ((Finset.range m).sup fun k => (⟦⟨J n k, hJm n k⟩⟧ : MeasAlg)) =
        ⟦⟨⋃ k ∈ Finset.range m, J n k,
          (Finset.range m).measurableSet_biUnion fun k _ => hJm n k⟩⟧ := by
      intro m
      induction m with
      | zero => exact Quotient.sound (by simp)
      | succ m ih =>
        rw [Finset.range_add_one, Finset.sup_insert, ih]
        apply Quotient.sound
        change unitMeas (symmDiff (J n m ∪ ⋃ k ∈ Finset.range m, J n k)
          (⋃ k ∈ insert m (Finset.range m), J n k)) = 0
        have hset : J n m ∪ (⋃ k ∈ Finset.range m, J n k) =
            ⋃ k ∈ insert m (Finset.range m), J n k := by
          ext x; simp
        rw [hset, symmDiff_self]; simp
    rw [hsup_eq]
    change unitMeas (univ \ ⋃ k ∈ Finset.range (2 ^ (n + 2)), J n k) = 0
    have hsub : Icc (0 : ℝ) 1 ⊆ ⋃ k ∈ Finset.range (2 ^ (n + 2)), J n k := by
      intro x ⟨hx0, hx1⟩
      let N : ℕ := 2 ^ (n + 2)
      have hNpos : (0 : ℝ) < (N : ℝ) := by positivity
      by_cases hx1eq : x = 1
      · refine mem_iUnion₂.mpr ⟨N - 1, Finset.mem_range.mpr
            (Nat.sub_lt (by positivity) (by norm_num)), ?_⟩
        have hN1 : ((N - 1 : ℕ) : ℝ) + 1 = (N : ℝ) := by
          have : 1 ≤ N := Nat.one_le_pow _ _ (by norm_num)
          exact_mod_cast Nat.sub_add_cancel this
        simp only [J, hx1eq, mem_Icc]
        have hNcast : ((2 : ℝ) ^ (n + 2)) = (N : ℝ) := by simp [N]
        rw [hNcast, hN1, div_self hNpos.ne']
        exact ⟨div_le_one_of_le₀ (by linarith) hNpos.le, le_rfl⟩
      · have hxlt : x < 1 := lt_of_le_of_ne hx1 hx1eq
        let k := Nat.floor (x * (N : ℝ))
        have hklt : k < N := by
          rw [Nat.floor_lt (mul_nonneg hx0 hNpos.le)]
          nlinarith
        refine mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr hklt, ?_⟩
        have hNcast : ((2 : ℝ) ^ (n + 2)) = (N : ℝ) := by simp [N]
        simp only [J, mem_Icc, hNcast]
        refine ⟨(div_le_iff₀ hNpos).mpr (Nat.floor_le (mul_nonneg hx0 hNpos.le)),
          (le_div_iff₀ hNpos).mpr (Nat.lt_floor_add_one (x * (N : ℝ))).le⟩
    rw [unitMeas, Measure.restrict_apply (MeasurableSet.univ.diff
      ((Finset.range (2 ^ (n + 2))).measurableSet_biUnion fun k _ => hJm n k))]
    have hempty : (univ \ ⋃ k ∈ Finset.range (2 ^ (n + 2)), J n k) ∩ Icc (0 : ℝ) 1 = ∅ := by
      ext x; simp only [mem_inter_iff, Set.mem_sdiff, mem_univ, true_and, mem_empty_iff_false,
        iff_false]
      rintro ⟨hnot, hxI⟩; exact hnot (hsub hxI)
    rw [hempty, measure_empty]
  have hpick_k : ∀ n : ℕ, ∃ k : ℕ, k < 2 ^ (n + 2) ∧
      (e n).val.val ⟦⟨J n k, hJm n k⟩⟧ = true := by
    intro n
    have htop := measStone_mono (e n).val (hcov n) (e n).val.property.2.1
    have hsup_true : ∀ (F : Finset ℕ) (f : ℕ → MeasAlg),
        (e n).val.val (F.sup f) = true → ∃ k ∈ F, (e n).val.val (f k) = true := by
      intro F f
      induction F using Finset.cons_induction with
      | empty => simp [(e n).val.property.1]
      | cons k s hks ih =>
        rw [Finset.sup_cons, measStone_sup]
        intro h
        rcases Bool.or_eq_true_iff.mp h with hk | hs
        · exact ⟨k, Finset.mem_cons_self k s, hk⟩
        · obtain ⟨j, hj, hjt⟩ := ih hs
          exact ⟨j, Finset.mem_cons_of_mem hj, hjt⟩
    obtain ⟨k, hk, hkt⟩ := hsup_true (Finset.range (2 ^ (n + 2))) _ htop
    exact ⟨k, Finset.mem_range.mp hk, hkt⟩
  choose kn hkn using hpick_k
  let U : Set ℝ := ⋃ n : ℕ, J n (kn n)
  have hUm : MeasurableSet U := MeasurableSet.iUnion fun n => hJm n (kn n)
  have hU_meas : unitMeas U ≤ (1 / 2 : ℝ≥0∞) := by
    have hterm : ∀ n : ℕ, unitMeas (J n (kn n)) ≤ ((1 / 2 : ℝ≥0∞)) ^ (n + 2) := fun n => by
      have hle : unitMeas (J n (kn n)) ≤ volume (J n (kn n)) := Measure.restrict_le_self _
      refine hle.trans ?_
      rw [Real.volume_Icc]
      have hsub : (((kn n : ℝ) + 1) / (2 : ℝ) ^ (n + 2)) - ((kn n : ℝ) / (2 : ℝ) ^ (n + 2)) =
          (1 / 2 : ℝ) ^ (n + 2) := by
        rw [← sub_div, add_sub_cancel_left, one_div, ← inv_pow, ← one_div]
      rw [hsub, ENNReal.ofReal_pow (by norm_num)]
      have hhalf : ENNReal.ofReal (1 / 2 : ℝ) = (1 / 2 : ℝ≥0∞) := by
        rw [ENNReal.ofReal_div_of_pos (by norm_num), ENNReal.ofReal_one, ENNReal.ofReal_ofNat]
      rw [hhalf]
    calc unitMeas U ≤ ∑' n : ℕ, unitMeas (J n (kn n)) := measure_iUnion_le _
      _ ≤ ∑' n : ℕ, ((1 / 2 : ℝ≥0∞)) ^ (n + 2) := tsum_le_tsum hterm
      _ = ((1 / 2 : ℝ≥0∞)) ^ 2 * ∑' n : ℕ, ((1 / 2 : ℝ≥0∞)) ^ n := by
          rw [← ENNReal.tsum_mul_left]; congr 1; ext n; rw [pow_add, mul_comm]
      _ = ((1 / 2 : ℝ≥0∞)) ^ 2 * (1 - (1 / 2 : ℝ≥0∞))⁻¹ := by rw [ENNReal.tsum_geometric]
      _ ≤ 1 / 2 := by
          have h12 : (1 : ℝ≥0∞) - 1 / 2 = 1 / 2 := by
            rw [ENNReal.sub_eq_of_eq_add (by norm_num)]
            simpa using (ENNReal.add_halves (1 : ℝ≥0∞)).symm
          rw [h12, sq, mul_assoc, ENNReal.mul_inv_cancel (by norm_num) (by norm_num), mul_one]
  let V : MeasAlg := ⟦⟨Uᶜ, hUm.compl⟩⟧
  have hV_ne : V ≠ ⊥ := by
    intro hbot
    have hV0 : unitMeas Uᶜ = 0 := by
      have h1 := congrArg measAlgVal hbot
      change unitMeas Uᶜ = unitMeas ∅ at h1
      simpa using h1
    have h1 : (1 : ℝ≥0∞) ≤ 1 / 2 := by
      calc (1 : ℝ≥0∞) = unitMeas univ := unitMeas_univ.symm
        _ = unitMeas (U ∪ Uᶜ) := by rw [union_compl_self]
        _ ≤ unitMeas U + unitMeas Uᶜ := measure_union_le _ _
        _ ≤ 1 / 2 + 0 := add_le_add hU_meas hV0.le
        _ = 1 / 2 := add_zero _
    have hlt : (1 / 2 : ℝ≥0∞) < 1 := ENNReal.half_lt_self one_ne_zero ENNReal.one_ne_top
    exact (h1.trans_lt hlt).false
  obtain ⟨u₀, hu₀⟩ := exists_measStone_mem hV_ne
  let O : Set MeasStoneSpace := {u | u.val V = true}
  have hOo : IsOpen O := by
    change IsOpen (((fun u : MeasAlg → Bool => u V) ∘ Subtype.val) ⁻¹' {true})
    exact (isOpen_discrete {true}).preimage ((continuous_apply V).comp continuous_subtypeVal)
  obtain ⟨d, hdO, hdD⟩ := (mem_closure_iff.mp (hDdense u₀)) O hOo hu₀
  obtain ⟨n, hn⟩ := he ⟨d, hdD⟩
  have hdn : (e n).val = d := congrArg Subtype.val hn
  have hle_U : (⟦⟨J n (kn n), hJm n (kn n)⟩⟧ : MeasAlg) ≤ Vᶜ := by
    change unitMeas (J n (kn n) \ Uᶜᶜ) = 0
    rw [compl_compl]
    have hsub : J n (kn n) ⊆ U := subset_iUnion (fun m => J m (kn m)) n
    simp [Set.sdiff_eq_empty.mpr hsub]
  have hVc : d.val Vᶜ = true := by
    rw [← hdn]; exact measStone_mono (e n).val hle_U (hkn n).2
  rw [d.property.2.2.1] at hVc
  have hVd : d.val V = true := hdO
  rw [hVd] at hVc
  exact Bool.false_ne_true hVc

/-- Under CH (`𝔠 = ℵ₁`), there exists a non-separable extremally disconnected compact Hausdorff
continuous image of `ℕ*` (refuting `DowExtremallyDisconnectedImageBetaNat`, `TBE-OP-0130`). -/
theorem dowExtremallyDisconnectedImageBetaNat_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SetTheoreticFlagship.DowExtremallyDisconnectedImageBetaNat := by
  intro hDow
  let P : Set (MeasAlg → Bool) := {u |
    u ⊥ = false ∧ u ⊤ = true ∧
    (∀ a, u aᶜ = !u a) ∧ (∀ a b, u (a ⊓ b) = (u a && u b))}
  have hPclosed : IsClosed P := by
    have h1 : IsClosed {u : MeasAlg → Bool | u ⊥ = false} :=
      isClosed_eq (continuous_apply ⊥) continuous_const
    have h2 : IsClosed {u : MeasAlg → Bool | u ⊤ = true} :=
      isClosed_eq (continuous_apply ⊤) continuous_const
    have h3 : IsClosed {u : MeasAlg → Bool | ∀ a : MeasAlg, u aᶜ = !u a} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun a =>
        isClosed_eq (continuous_apply aᶜ)
          ((continuous_of_discreteTopology (f := fun b : Bool => !b)).comp (continuous_apply a))
    have h4 : IsClosed {u : MeasAlg → Bool | ∀ a b : MeasAlg, u (a ⊓ b) = (u a && u b)} := by
      simp_rw [Set.ofPred_forall]
      exact isClosed_iInter fun a => isClosed_iInter fun b =>
        isClosed_eq (continuous_apply (a ⊓ b))
          (show Continuous (fun u : MeasAlg → Bool =>
            (fun p : Bool × Bool => p.1 && p.2) (u a, u b))
            from (continuous_of_discreteTopology (f := fun p : Bool × Bool => p.1 && p.2)).comp
              ((continuous_apply a).prodMk (continuous_apply b)))
    exact h1.inter (h2.inter (h3.inter h4))
  have : Nonempty MeasStoneSpace := by
    have htop_ne : (⊤ : MeasAlg) ≠ ⊥ := by
      intro h
      have h1 : measAlgVal (⊤ : MeasAlg) = measAlgVal (⊥ : MeasAlg) := congrArg measAlgVal h
      change unitMeas univ = unitMeas ∅ at h1
      rw [unitMeas_univ, measure_empty] at h1
      exact one_ne_zero h1
    obtain ⟨u, _⟩ := exists_measStone_mem htop_ne
    exact ⟨u⟩
  obtain ⟨hcomp, ht2, hzd, hclop⟩ := stone_subspace_props mk_measAlg_le_continuum P hPclosed
  have : ExtremallyDisconnected MeasStoneSpace := measStone_extremallyDisconnected
  have hsurj := parovicenko_surjection_of_clopens_le hch MeasStoneSpace hclop
  exact measStone_not_separable (hDow MeasStoneSpace inferInstance inferInstance hsurj)

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12D1
