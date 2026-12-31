/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Statement
public import TopologyByExample.Theorems.SequentialB.LabelledCrossing
import TopologyByExample.Forcing.Principles.Coding

/-!
# Interpreting labelled crossing

Every family of labelled disjoint pairs is represented by a set of functions. Passing between
indices and functions preserves the uncountable witnesses in both halves of the principle,
since those witnesses use distinct labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Cardinal

namespace TopologyByExample.Forcing

namespace LabelledPairs

open UniverseCode

private abbrev U := (Set.univ : Set ZFSet.{0})
private abbrev Code := nat.maps nat

private theorem eval (f : ℕ → ℕ) (n : ℕ) :
    apply (Code.enc f) (nat.enc n) = zfNat (f n) :=
  nat.apply_graph nat f n

private def label (f : ℕ → ℕ) := {n | Bit (Code.enc f) (nat.enc n)}
private def first (f : ℕ → ℕ) := {n | Left (Code.enc f) (nat.enc n)}
private def second (f : ℕ → ℕ) := {n | Right (Code.enc f) (nat.enc n)}

private theorem disjoint (f : ℕ → ℕ) : Disjoint (first f) (second f) := by
  apply disjoint_left.mpr
  simp only [first, second, mem_ofPred_eq, Left, Right, eval, zfNat_injective.eq_iff]
  omega

private theorem different_iff {f g : ℕ → ℕ} :
    Different (Code.enc f) (Code.enc g) ↔ label f ≠ label g := by
  rw [Different, nat.ex_iff, Ne, Set.ext_iff, not_forall]
  rfl

private theorem cross_iff {f g : ℕ → ℕ} : Cross (Code.enc f) (Code.enc g) ↔
    ((first f ∩ second g) ∪ (first g ∩ second f)).Nonempty := by
  rw [Cross, nat.ex_iff]
  rfl

private theorem separates_iff {w : Set ℕ} {f : ℕ → ℕ} :
    Separates (nat.pow.enc w) (Code.enc f) ↔ first f ⊆ w ∧ Disjoint (second f) w := by
  rw [Separates, nat.all_iff, forall_and, disjoint_left]
  simp only [show nat.pow.enc w = nat.subsetCode w from rfl, nat.enc_mem]
  rfl

open Classical in
private noncomputable def pack (p a b : Set ℕ) (n : ℕ) : ℕ :=
  if n ∈ a then (if n ∈ p then 4 else 1)
  else if n ∈ b then (if n ∈ p then 5 else 2)
  else if n ∈ p then 3 else 0

private theorem decode {p a b : Set ℕ} (h : Disjoint a b) :
    label (pack p a b) = p ∧ first (pack p a b) = a ∧ second (pack p a b) = b := by
  simp only [Set.ext_iff, label, first, second, mem_ofPred_eq, Bit, Left, Right, eval,
    zfNat_injective.eq_iff]
  rw [← forall_and, ← forall_and]
  intro n
  by_cases ha : n ∈ a
  · have hb := disjoint_left.mp h ha
    by_cases hp : n ∈ p <;> simp [pack, ha, hb, hp]
  · by_cases hb : n ∈ b <;> by_cases hp : n ∈ p <;> simp [pack, ha, hb, hp]

variable {I : Type} (f : I → ℕ → ℕ)

/-- Transfer an uncountable witness through an arbitrary, possibly noninjective, indexing. -/
private theorem witness_iff (R : ZFSet.{0} → ZFSet.{0} → Prop) (P : ZFSet.{0} → Prop)
    (hir : ∀ x, ¬ R x x) :
    (∃ T ∈ U, T ⊆ Code.subsetCode (range f) ∧ ¬ IsCountableIn U T ∧
      (∀ x ∈ T, ∀ y ∈ T, x ≠ y → R x y) ∧ ∀ x ∈ T, P x) ↔
    ∃ T : Set I, ¬ T.Countable ∧
      (∀ i ∈ T, ∀ j ∈ T, i ≠ j → R (Code.enc (f i)) (Code.enc (f j))) ∧
      ∀ i ∈ T, P (Code.enc (f i)) := by
  constructor
  · rintro ⟨T, -, ht, hu, hr, hp⟩
    have hsub : T ⊆ TransitiveModel.funsIn U ZFSet.omega ZFSet.omega :=
      fun x hx ↦ Code.subsetCode_subset _ (ht hx)
    obtain ⟨S, rfl⟩ := (Code.pow.mem_iff T).mp (mem_powersetIn_univ.mpr hsub)
    have hs : S ⊆ range f := Code.subsetCode_subset_iff.mp ht
    choose r h using fun x : S ↦ hs x.property
    have hunc : ¬ S.Countable := fun hc ↦ hu (Code.countable_iff.mpr hc)
    have hsr : S ⊆ f '' range r := fun x hx ↦
      ⟨r ⟨x, hx⟩, mem_range_self (f := r) _, h ⟨x, hx⟩⟩
    refine ⟨range r, fun hc ↦ hunc ((hc.image f).mono hsr), ?_, ?_⟩
    · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
      rw [h, h]
      exact hr _ (Code.enc_mem.mpr x.property) _ (Code.enc_mem.mpr y.property)
        fun he ↦ hne (congrArg r (Subtype.ext (Code.inj he)))
    · rintro _ ⟨x, rfl⟩
      rw [h]
      exact hp _ (Code.enc_mem.mpr x.property)
  · rintro ⟨S, hu, hr, hp⟩
    have hi : InjOn f S := by
      intro i hi j hj he
      by_contra hn
      exact hir _ (he ▸ hr i hi j hj hn)
    refine ⟨Code.subsetCode (f '' S), mem_univ _, Code.subsetCode_subset_iff.mpr
      (image_subset_range _ _), fun hc ↦ hu (countable_of_injective_of_countable_image hi
        (Code.countable_iff.mp hc)), ?_, ?_⟩
    · intro x hx y hy hne
      obtain ⟨_, ⟨i, hi, rfl⟩, rfl⟩ := Code.mem_subsetCode.mp hx
      obtain ⟨_, ⟨j, hj, rfl⟩, rfl⟩ := Code.mem_subsetCode.mp hy
      exact hr i hi j hj fun he ↦ hne (he ▸ rfl)
    · intro x hx
      obtain ⟨_, ⟨i, hi, rfl⟩, rfl⟩ := Code.mem_subsetCode.mp hx
      exact hp i hi

private theorem irreflexive (x : ZFSet.{0}) : ¬ Different x x :=
  fun ⟨_, _, h⟩ ↦ h Iff.rfl

private theorem rich_iff :
    Rich U (Code.subsetCode (range f)) ↔
    (∀ W : Set (Set ℕ), #W ≤ ℵ₁ → ∃ T : Set I, ¬ T.Countable ∧ InjOn (label ∘ f) T ∧
      ∀ i ∈ T, ∀ w ∈ W, ¬ (first (f i) ⊆ w ∧ Disjoint (second (f i)) w)) := by
  unfold Rich Avoids
  rw [nat.pow.all_sub_iff]
  refine forall_congr' fun W ↦ ?_
  rw [nat.pow.small_iff, witness_iff f Different (fun x ↦ ∀ w ∈ nat.pow.subsetCode W,
    ¬ Separates w x) irreflexive]
  simp only [different_iff, nat.pow.all_subset_iff, separates_iff]
  refine imp_congr_right fun _ ↦ exists_congr fun T ↦ and_congr_right fun _ ↦
    and_congr_left' ⟨fun h i hi j hj he ↦ ?_, fun h i hi j hj hn he ↦ hn (h hi hj he)⟩
  exact of_not_not fun hn ↦ h i hi j hj hn he

private theorem clique_iff :
    HasClique U (Code.subsetCode (range f)) ↔
    ∃ H : Set I, ¬ H.Countable ∧ ∀ i ∈ H, ∀ j ∈ H, i ≠ j →
      label (f i) ≠ label (f j) ∧ ((first (f i) ∩ second (f j)) ∪
        (first (f j) ∩ second (f i))).Nonempty := by
  simpa only [HasClique, Edge, different_iff, cross_iff, forall_const, implies_true, and_true]
    using witness_iff f Edge (fun _ ↦ True) (fun x h ↦ irreflexive x h.1)

end LabelledPairs

open LabelledPairs

/-- In the universe the internal statement is precisely the labelled crossing principle. -/
theorem labelledCrossingIn_univ_iff :
    LabelledCrossingIn (Set.univ : Set ZFSet.{0}) ↔ LabelledCrossing := by
  have he : omegaFunsIn U = TransitiveModel.funsIn U ZFSet.omega ZFSet.omega := by
    ext f
    rw [mem_omegaFunsIn, TransitiveModel.mem_funsIn (mem_univ _) (mem_univ _)]
  constructor
  · intro h I p a b hd hr
    let f i := pack (p i) (a i) (b i)
    have h1 : label ∘ f = p := funext fun i ↦ (decode (p := p i) (hd i)).1
    have h2 (i) : first (f i) = a i := (decode (hd i)).2.1
    have h3 (i) : second (f i) = b i := (decode (hd i)).2.2
    have h4 (i) : label (f i) = p i := congrFun h1 i
    have hu := h (Code.subsetCode (range f)) (mem_univ _) (he.symm ▸ Code.subsetCode_subset _)
    rw [rich_iff, clique_iff] at hu
    simpa only [h1, h2, h3, h4] using hu (by simpa only [h1, h2, h3] using hr)
  · intro h X _ hX hr
    rw [he] at hX
    obtain ⟨S, rfl⟩ := (Code.pow.mem_iff X).mp (mem_powersetIn_univ.mpr hX)
    have eq : Code.pow.enc S = Code.subsetCode (range (Subtype.val : S → ℕ → ℕ)) := by
      rw [Subtype.range_val]
      rfl
    rw [eq, rich_iff] at hr
    rw [eq, clique_iff]
    exact h _ _ _ (fun i ↦ disjoint i.val) hr

end TopologyByExample.Forcing
