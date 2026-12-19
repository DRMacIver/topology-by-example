/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues, David R. MacIver
-/
module

public import Mathlib.Data.Nat.Find
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Basic.Denumerable
public import Mathlib.Logic.Equiv.Set
public import Mathlib.Order.Hom.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Tactic.Push
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Sets.Closeds

/-!
# The Katowice problem for discrete spaces

Separate pairs on the grid, transfer fibres modulo finite sets, and diagonalise.
The clopen algebra then recovers the cardinality of any infinite discrete space
from its Stone–Čech remainder.

Vinicius de Oliveira Rodrigues obtained the original proof by prompting Astra 6.3.
This port was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

section
open scoped Cardinal

namespace PaperOmegaStar

universe u

private theorem initialSegment_lt {κ : Cardinal.{u}} (i : κ.ord.ToType) :
    #(Set.Iio i) < κ := by
  have h := Cardinal.mk_Iio_lt i (by rw [Cardinal.mk_ord_toType, Ordinal.type_toType])
  rwa [Cardinal.mk_ord_toType] at h

/-- The order type of the first uncountable ordinal. The concrete instance
lives in universe zero, along with the natural numbers. -/
abbrev OmegaOne : Type := (Cardinal.aleph 1).ord.ToType

theorem omegaOne_iio_countable (δ : OmegaOne) : (Set.Iio δ).Countable :=
  Cardinal.mk_le_aleph0_iff.mp (Cardinal.lt_aleph_one_iff.mp (initialSegment_lt δ))

theorem omegaOne_iic_countable (δ : OmegaOne) : (Set.Iic δ).Countable := by
  refine ((omegaOne_iio_countable δ).union (Set.countable_singleton δ)).mono ?_
  intro x hx
  rcases lt_or_eq_of_le (Set.mem_Iic.mp hx) with h | h
  · exact Or.inl (Set.mem_Iio.mpr h)
  · exact Or.inr (Set.mem_singleton_iff.mpr h)

theorem omegaOne_uncountable : ¬ Countable OmegaOne := by
  intro h
  let : Countable OmegaOne := h
  have hc : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_ord_toType (Cardinal.aleph 1)] at hc
  exact (not_le_of_gt Cardinal.aleph0_lt_aleph_one) hc

/-- Every countable subset of `ω₁` has a strict upper bound. -/
theorem omegaOne_countable_bdd (s : Set OmegaOne) (hs : s.Countable) :
    ∃ δ, s ⊆ Set.Iio δ := by
  let : Countable s := hs
  let S : Set OmegaOne := ⋃ x : s, Set.Iic x.val
  have hS : S.Countable := Set.countable_iUnion (fun x : s => omegaOne_iic_countable x.val)
  have he : S ≠ Set.univ := by
    intro he
    exact omegaOne_uncountable (Set.countable_univ_iff.mp (he ▸ hS))
  obtain ⟨δ, hδ⟩ : ∃ δ, δ ∉ S := by
    by_contra hn
    exact he (Set.eq_univ_of_forall (fun δ => Classical.byContradiction
      (fun hδ => hn ⟨δ, hδ⟩)))
  refine ⟨δ, ?_⟩
  intro x hx
  change x < δ
  exact lt_of_not_ge (fun h => hδ (Set.mem_iUnion.mpr ⟨⟨x, hx⟩, Set.mem_Iic.mpr h⟩))

/-- Countable subsets of `ℕ × ω₁` lie below a common ordinal in their
second coordinate. -/
theorem omegaOne_countable_prod_bdd (s : Set (ℕ × OmegaOne)) (hs : s.Countable) :
    ∃ δ, s ⊆ {x | x.2 < δ} := by
  obtain ⟨δ, hδ⟩ := omegaOne_countable_bdd (Prod.snd '' s) (hs.image Prod.snd)
  exact ⟨δ, fun x hx => hδ ⟨x, hx, rfl⟩⟩

/-- The row--column model has exactly the cardinality of `ω₁`. -/
noncomputable def omegaOneProdEquiv : (ℕ × OmegaOne) ≃ OmegaOne := by
  have hcard : (#OmegaOne : Cardinal) = Cardinal.aleph 1 :=
    Cardinal.mk_ord_toType _
  have h : #(ℕ × OmegaOne) = #OmegaOne := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat, hcard]
    rw [Cardinal.mul_eq_max le_rfl Cardinal.aleph0_lt_aleph_one.le,
      max_eq_right Cardinal.aleph0_lt_aleph_one.le]
  exact Classical.choice (Quotient.exact h)

end PaperOmegaStar
end

section
namespace PaperOmegaStar

universe u v

/-- Almost inclusion: the points of `s` outside `t` form a finite set. -/
def Almost {X : Type u} (s t : Set X) : Prop := (s \ t).Finite

theorem Almost.refl {X : Type u} (s : Set X) : Almost s s := by
  simp [Almost]

theorem Almost.trans {X : Type u} {a b c : Set X} (h : Almost a b)
    (k : Almost b c) : Almost a c := by
  classical
  exact (h.union k).subset (by
    intro x hx
    by_cases hb : x ∈ b
    · exact Or.inr ⟨hb, hx.2⟩
    · exact Or.inl ⟨hx.1, hb⟩)

/-- The powerset modulo the ideal of finite subsets, presented as an ordered quotient. -/
def modFinSetoid (X : Type u) : Setoid (Set X) where
  r a b := Almost a b ∧ Almost b a
  iseqv := ⟨fun a => ⟨Almost.refl a, Almost.refl a⟩,
    fun h => ⟨h.2, h.1⟩,
    fun h k => ⟨h.1.trans k.1, k.2.trans h.2⟩⟩

/-- Subsets identified up to finite symmetric difference. -/
def ModFin (X : Type u) := Quotient (modFinSetoid X)

/-- Send a set to its equivalence class modulo finite differences. -/
def modFinMk {X : Type u} (s : Set X) : ModFin X := Quotient.mk _ s

theorem modFinMk_eq_iff {X : Type u} (s t : Set X) :
    modFinMk s = modFinMk t ↔ Almost s t ∧ Almost t s :=
  ⟨fun h => Quotient.exact h, fun h => @Quotient.sound _ (modFinSetoid X) s t h⟩

instance {X : Type u} : LE (ModFin X) where
  le := Quotient.lift₂ Almost (by
    intro a b a' b' h₁ h₂
    exact propext ⟨fun h => h₁.2.trans (h.trans h₂.1), fun h => h₁.1.trans (h.trans h₂.2)⟩)

theorem modFinMk_le_iff {X : Type u} (s t : Set X) :
    modFinMk s ≤ modFinMk t ↔ Almost s t := Iff.rfl

theorem modFinMk_surjective {X : Type u} : Function.Surjective (@modFinMk X) :=
  fun q => Quotient.inductionOn q (fun s => ⟨s, rfl⟩)

/-- The Boolean-algebra formulation of the core Katowice problem:
the underlying orders of the two quotients are not isomorphic. -/
def Katowice : Prop := ¬ Nonempty (ModFin OmegaOne ≃o ModFin ℕ)

/-- Grid version used in the paper. -/
def KatowiceGrid : Prop := ¬ Nonempty (ModFin (ℕ × OmegaOne) ≃o ModFin ℕ)

end PaperOmegaStar
end

section
namespace PaperOmegaStar

universe u v
open Set

/-- An order isomorphism modulo finite sets, expressed on representatives. -/
structure RepIso (X : Type u) (Y : Type v) where
  /-- The chosen image of each representative. -/
  toFun : Set X → Set Y
  order : ∀ s t, Almost (toFun s) (toFun t) ↔ Almost s t
  onto : ∀ t, ∃ s, Almost (toFun s) t ∧ Almost t (toFun s)

instance {X : Type u} {Y : Type v} : CoeFun (RepIso X Y) (fun _ => Set X → Set Y) :=
  ⟨RepIso.toFun⟩

/-- Choose representatives of the images under a quotient order isomorphism. -/
noncomputable def RepIso.ofOrderIso {X : Type u} {Y : Type v}
    (e : ModFin X ≃o ModFin Y) : RepIso X Y where
  toFun s := Classical.choose (modFinMk_surjective (e (modFinMk s)))
  order s t := by
    rw [← modFinMk_le_iff, Classical.choose_spec (modFinMk_surjective (e (modFinMk s))),
      Classical.choose_spec (modFinMk_surjective (e (modFinMk t))), e.map_rel_iff,
      modFinMk_le_iff]
  onto t := by
    obtain ⟨s, hs⟩ := modFinMk_surjective (e.symm (modFinMk t))
    refine ⟨s, (modFinMk_eq_iff _ _).mp ?_⟩
    rw [Classical.choose_spec (modFinMk_surjective (e (modFinMk s))), hs, e.apply_symm_apply]

theorem almost_of_subset {X : Type*} {a b : Set X} (h : a ⊆ b) : Almost a b := by
  rw [Almost, sdiff_eq_empty.mpr h]
  exact finite_empty

theorem almost_inter {X : Type*} {a b c : Set X} (h : Almost a b) (k : Almost a c) :
    Almost a (b ∩ c) := by
  classical
  exact (h.union k).subset (by
    intro x hx
    by_cases hb : x ∈ b
    · exact Or.inr ⟨hx.1, fun hc => hx.2 ⟨hb, hc⟩⟩
    · exact Or.inl ⟨hx.1, hb⟩)

theorem finite_of_almost {X : Type*} {a b : Set X} (h : Almost a b) (hb : b.Finite) :
    a.Finite :=
  (h.union hb).subset (by
    intro x hx
    by_cases hxb : x ∈ b
    · exact Or.inr hxb
    · exact Or.inl ⟨hx, hxb⟩)

theorem almost_of_finite {X : Type*} {a : Set X} (h : a.Finite) (b : Set X) : Almost a b :=
  h.subset sdiff_subset

theorem RepIso.finite_iff {X : Type*} {Y : Type*} (e : RepIso X Y) (a : Set X) :
    (e a).Finite ↔ a.Finite := by
  obtain ⟨z, hz, _⟩ := e.onto ∅
  have hez : (e z).Finite := finite_of_almost hz finite_empty
  have h0 : (e ∅).Finite :=
    finite_of_almost ((e.order ∅ z).mpr (almost_of_subset (empty_subset _))) hez
  constructor
  · intro h
    exact finite_of_almost ((e.order a ∅).mp (almost_of_finite h _)) finite_empty
  · intro h
    exact finite_of_almost ((e.order a ∅).mpr (almost_of_finite h _)) h0

theorem RepIso.inter {X : Type*} {Y : Type*} (e : RepIso X Y) (a b : Set X) :
    Almost (e (a ∩ b)) (e a ∩ e b) ∧ Almost (e a ∩ e b) (e (a ∩ b)) := by
  constructor
  · exact almost_inter ((e.order _ _).mpr (almost_of_subset inter_subset_left))
      ((e.order _ _).mpr (almost_of_subset inter_subset_right))
  · obtain ⟨c, hc, hc'⟩ := e.onto (e a ∩ e b)
    have hca : Almost c a :=
      (e.order _ _).mp (hc.trans (almost_of_subset inter_subset_left))
    have hcb : Almost c b :=
      (e.order _ _).mp (hc.trans (almost_of_subset inter_subset_right))
    exact hc'.trans ((e.order _ _).mpr (almost_inter hca hcb))

theorem almost_inter_congr {X : Type*} {a b c d : Set X}
    (h : Almost a c) (k : Almost b d) : Almost (a ∩ b) (c ∩ d) :=
  almost_inter ((almost_of_subset inter_subset_left).trans h)
    ((almost_of_subset inter_subset_right).trans k)

theorem RepIso.finite_inter_iff {X : Type*} {Y : Type*} (e : RepIso X Y)
    {a b : Set X} {s t : Set Y}
    (has : Almost (e a) s) (hsa : Almost s (e a))
    (hbt : Almost (e b) t) (htb : Almost t (e b)) :
    (s ∩ t).Finite ↔ (a ∩ b).Finite := by
  constructor
  · intro h
    exact (e.finite_iff _).mp
      (finite_of_almost ((e.inter a b).1.trans (almost_inter_congr has hbt)) h)
  · intro h
    exact finite_of_almost ((almost_inter_congr hsa htb).trans (e.inter a b).2)
      ((e.finite_iff _).mpr h)

end PaperOmegaStar
end

section
namespace PaperOmegaStar

/-- Countably many almost disjoint subsets of a subset of the naturals can be
made into a partition of that subset by changing each by a finite set.
Empty parts are permitted. -/
theorem partitionIn (S : Set ℕ) (A : ℕ → Set ℕ)
    (hS : ∀ n, A n ⊆ S)
    (hA : ∀ i j, i ≠ j → (A i ∩ A j).Finite) :
    ∃ P : ℕ → Set ℕ,
      (∀ n, P n ⊆ S) ∧
        (∀ x ∈ S, ∃! n, x ∈ P n) ∧
        (∀ n, (P n \ A n).Finite ∧ (A n \ P n).Finite) := by
  classical
  let P : ℕ → Set ℕ := fun n =>
    {x | x ∈ A n ∧ ∀ i < n, x ∉ A i} ∪
      {x | x ∈ S ∧ x = n ∧ ∀ i, x ∉ A i}
  have hP (n x : ℕ) :
      x ∈ P n ↔ (x ∈ A n ∧ ∀ i < n, x ∉ A i) ∨
        (x ∈ S ∧ x = n ∧ ∀ i, x ∉ A i) := Iff.rfl
  refine ⟨P, ?_, ?_, ?_⟩
  · intro n x hx
    rcases (hP n x).mp hx with ⟨ha, _⟩ | ⟨hs, _, _⟩
    · exact hS n ha
    · exact hs
  · intro x hx
    by_cases h : ∃ n, x ∈ A n
    · let n := Nat.find h
      have hn : x ∈ A n := Nat.find_spec h
      have hmin : ∀ i < n, x ∉ A i := fun i hi => Nat.find_min h hi
      refine ⟨n, (hP n x).mpr (.inl ⟨hn, hmin⟩), ?_⟩
      intro i hi
      rcases (hP i x).mp hi with ⟨hai, hmi⟩ | ⟨_, _, ha⟩
      · exact le_antisymm (le_of_not_gt (fun hni => hmi n hni hn))
          (le_of_not_gt (fun hin => hmin i hin hai))
      · exact (ha n hn).elim
    · have hnone : ∀ i, x ∉ A i := fun i hi => h ⟨i, hi⟩
      refine ⟨x, (hP x x).mpr (.inr ⟨hx, rfl, hnone⟩), ?_⟩
      intro i hi
      rcases (hP i x).mp hi with ⟨hai, _⟩ | ⟨_, he, _⟩
      · exact (hnone i hai).elim
      · exact he.symm
  · intro n
    constructor
    · refine (Set.finite_singleton n).subset ?_
      intro x hx
      rcases (hP n x).mp hx.1 with ⟨ha, _⟩ | ⟨_, he, _⟩
      · exact (hx.2 ha).elim
      · exact he
    · have hfinite : (⋃ i ∈ Set.Iio n, A n ∩ A i).Finite :=
        (Set.finite_Iio n).biUnion fun i hi => hA n i (ne_of_gt hi)
      refine hfinite.subset ?_
      intro x hx
      by_contra hb
      have hn : ∀ i < n, x ∉ A i := by
        intro i hi hai
        exact hb (Set.mem_iUnion₂.mpr ⟨i, hi, hx.1, hai⟩)
      exact hx.2 ((hP n x).mpr (.inl ⟨hx.1, hn⟩))

/-- The full partition form of `partitionIn`. -/
theorem partitionNat (A : ℕ → Set ℕ)
    (hA : ∀ i j, i ≠ j → (A i ∩ A j).Finite) :
    ∃ P : ℕ → Set ℕ, (∀ x, ∃! n, x ∈ P n) ∧
      (∀ n, (P n \ A n).Finite ∧ (A n \ P n).Finite) := by
  obtain ⟨P, _, hpart, hfin⟩ := partitionIn Set.univ A (fun _ => Set.subset_univ _) hA
  exact ⟨P, fun x => hpart x trivial, hfin⟩

/-- Assign labels in `S` to points of `S` so that the fiber over each label is
a finite modification of the given candidate subset of `S`. -/
theorem partitionFibers (S : Set ℕ) (e : ℕ ≃ S) (A : S → Set ℕ)
    (hS : ∀ t, A t ⊆ S)
    (hA : ∀ t u, t ≠ u → (A t ∩ A u).Finite) :
    ∃ p : S → S, ∀ t : S,
      ({x : ℕ | ∃ hx : x ∈ S, p ⟨x, hx⟩ = t} \ A t).Finite ∧
        (A t \ {x : ℕ | ∃ hx : x ∈ S, p ⟨x, hx⟩ = t}).Finite := by
  classical
  obtain ⟨P, hPS, hpart, hfin⟩ :=
    partitionIn S (fun n => A (e n)) (fun n => hS (e n))
      (fun i j hij => hA (e i) (e j) (fun he => hij (e.injective he)))
  let p : S → S := fun x => e (Classical.choose (hpart x.val x.property))
  refine ⟨p, fun t => ?_⟩
  have heq : {x : ℕ | ∃ hx : x ∈ S, p ⟨x, hx⟩ = t} = P (e.symm t) := by
    ext x
    change (∃ hx : x ∈ S, p ⟨x, hx⟩ = t) ↔ x ∈ P (e.symm t)
    constructor
    · rintro ⟨hx, he⟩
      have hh : e (Classical.choose (hpart x hx)) = e (e.symm t) :=
        he.trans (e.apply_symm_apply t).symm
      rw [← e.injective hh]
      exact (Classical.choose_spec (hpart x hx)).1
    · intro hx
      have hh := hPS (e.symm t) hx
      refine ⟨hh, ?_⟩
      change e (Classical.choose (hpart x hh)) = t
      have hf := (Classical.choose_spec (hpart x hh)).2 (e.symm t) hx
      rw [← hf, e.apply_symm_apply]
  rw [heq]
  simpa only [e.apply_symm_apply] using hfin (e.symm t)

/-- The fiber construction for an infinite set of row labels. -/
theorem partitionFibersOfInfinite (S : Set ℕ) (hInf : S.Infinite) (A : S → Set ℕ)
    (hS : ∀ t, A t ⊆ S)
    (hA : ∀ t u, t ≠ u → (A t ∩ A u).Finite) :
    ∃ p : S → S, ∀ t : S,
      ({x : ℕ | ∃ hx : x ∈ S, p ⟨x, hx⟩ = t} \ A t).Finite ∧
        (A t \ {x : ℕ | ∃ hx : x ∈ S, p ⟨x, hx⟩ = t}).Finite := by
  classical
  let : Infinite S := hInf.to_subtype
  let := Nat.Subtype.denumerable S
  exact partitionFibers S (Denumerable.eqv S).symm A hS hA

/-- Realize an almost disjoint collection of fibers inside the respective
rows by a single function taking each row to itself. -/
theorem liftPartitionFibers (E : ℕ → Set ℕ)
    (hpart : ∀ x : ℕ, ∃! n, x ∈ E n) (hE : ∀ n, (E n).Infinite)
    (A : ℕ → Set ℕ) (hAS : ∀ n t, t ∈ E n → A t ⊆ E n)
    (hAD : ∀ t u, t ≠ u → (A t ∩ A u).Finite) :
    ∃ p : ℕ → ℕ, (∀ n x, x ∈ E n → p x ∈ E n) ∧
      ∀ t, ((p ⁻¹' {t}) \ A t).Finite ∧ (A t \ (p ⁻¹' {t})).Finite := by
  classical
  have hex (n : ℕ) :=
    partitionFibersOfInfinite (E n) (hE n) (fun t => A t.val)
      (fun t => hAS n t.val t.property)
      (fun t u htu => hAD t.val u.val (fun he => htu (Subtype.ext he)))
  let f (n : ℕ) : E n → E n := Classical.choose (hex n)
  have hf (n : ℕ) := Classical.choose_spec (hex n)
  let r (x : ℕ) : ℕ := Classical.choose (hpart x)
  have hr (x : ℕ) : x ∈ E (r x) := (Classical.choose_spec (hpart x)).1
  have hrow (x n : ℕ) (hx : x ∈ E n) : n = r x :=
    (Classical.choose_spec (hpart x)).2 n hx
  let p (x : ℕ) : ℕ := (f (r x) ⟨x, hr x⟩).val
  have hpEval (n x : ℕ) (hx : x ∈ E n) : p x = (f n ⟨x, hx⟩).val := by
    have he := hrow x n hx
    subst n
    rfl
  have hp (n x : ℕ) (hx : x ∈ E n) : p x ∈ E n := by
    rw [hpEval n x hx]
    exact (f n ⟨x, hx⟩).property
  refine ⟨p, hp, fun t => ?_⟩
  let t' : E (r t) := ⟨t, hr t⟩
  have heq : p ⁻¹' {t} = {x : ℕ | ∃ hx : x ∈ E (r t), f (r t) ⟨x, hx⟩ = t'} := by
    ext x
    change p x = t ↔ (∃ hx : x ∈ E (r t), f (r t) ⟨x, hx⟩ = t')
    constructor
    · intro he
      have ht : t ∈ E (r x) := he ▸ hp (r x) x (hr x)
      have hh : x ∈ E (r t) := by
        simpa only [hrow t (r x) ht] using hr x
      exact ⟨hh, Subtype.ext ((hpEval (r t) x hh).symm.trans he)⟩
    · rintro ⟨hx, he⟩
      exact (hpEval (r t) x hx).trans (congrArg Subtype.val he)
  rw [heq]
  exact hf (r t) t'

end PaperOmegaStar
end

section
open Set

namespace PaperOmegaStar

/-- The separation step of the Katowice argument. Taking a maximal disjoint family
of trimmed blocks avoids explicit transfinite recursion. -/
theorem tailSeparation {ι : Type*} [LinearOrder ι]
    (A : ι → Set (ℕ × ι))
    (hBound : ∀ s : Set (ℕ × ι), s.Countable → ∃ δ, s ⊆ A δ)
    (hIio : ∀ δ : ι, (Set.Iio δ).Countable)
    (U V : ι → Set (ℕ × ι))
    (hU : ∀ α, (U α).Countable) (hV : ∀ α, (V α).Countable)
    (hAvoid : ∀ δ, ∃ β, ∀ α ≥ β, (U α ∩ A δ).Finite)
    (hTransfer : ∀ W, ∃ β, ∀ α ≥ β, (U α \ W).Finite → (V α \ W).Finite) :
    ∃ β, ∀ α ≥ β, (V α \ U α).Finite := by
  classical
  by_contra hgoal
  push Not at hgoal
  let C : ι → Set (ℕ × ι) := fun a => U a ∪ V a
  let Good : Set (ι × Set (ℕ × ι)) := {p |
    ¬ (V p.1 \ U p.1).Finite ∧ p.2 ⊆ C p.1 ∧ (C p.1 \ p.2).Finite}
  let Families : Set (Set (ι × Set (ℕ × ι))) := {s |
    s ⊆ Good ∧ s.Pairwise (fun p q => Disjoint p.2 q.2)}
  have existsMax : ∃ s, Maximal (· ∈ Families) s := by
    apply zorn_subset
    intro chain hc hchain
    refine ⟨⋃₀ chain, ?_, ?_⟩
    · change (⋃₀ chain) ⊆ Good ∧
        (⋃₀ chain).Pairwise (fun p q : ι × Set (ℕ × ι) => Disjoint p.2 q.2)
      constructor
      · intro p hp
        obtain ⟨s, hs, hp⟩ := Set.mem_sUnion.mp hp
        exact (hc hs).1 hp
      · intro p hp q hq hpq
        obtain ⟨s, hs, hps⟩ := Set.mem_sUnion.mp hp
        obtain ⟨t, ht, hqt⟩ := Set.mem_sUnion.mp hq
        rcases hchain.total hs ht with hst | hts
        · exact (hc ht).2 (hst hps) hqt hpq
        · exact (hc hs).2 hps (hts hqt) hpq
    · intro s hs p hp
      exact Set.mem_sUnion.mpr ⟨s, hs, hp⟩
  obtain ⟨s, hs⟩ := existsMax
  have hsGood : s ⊆ Good := hs.1.1
  have hsDisj : s.Pairwise (fun p q : ι × Set (ℕ × ι) => Disjoint p.2 q.2) :=
    hs.1.2
  have htrim : ∀ δ, ∃ β, ∀ α ≥ β, (C α ∩ A δ).Finite := by
    intro δ
    obtain ⟨b, hb⟩ := hAvoid δ
    obtain ⟨c, hc⟩ := hTransfer (A δ)ᶜ
    refine ⟨max b c, fun α ha => ?_⟩
    have hu := hb α ((le_max_left b c).trans ha)
    have hv := hc α ((le_max_right b c).trans ha)
    have idiff (S : Set (ℕ × ι)) : S \ (A δ)ᶜ = S ∩ A δ := by
      ext x
      simp
    rw [idiff (U α), idiff (V α)] at hv
    refine (hu.union (hv hu)).subset ?_
    intro x hx
    change x ∈ (U α ∪ V α) ∩ A δ at hx
    rcases hx.1 with h | h
    · exact Or.inl ⟨h, hx.2⟩
    · exact Or.inr ⟨h, hx.2⟩
  have hnonempty {p : ι × Set (ℕ × ι)} (hp : p ∈ Good) : p.2.Nonempty := by
    by_contra hn
    apply hp.1
    refine hp.2.2.subset ?_
    intro x hx
    exact ⟨Or.inr hx.1, fun h => hn ⟨x, h⟩⟩
  have hUncount : ¬ s.Countable := by
    intro cnt
    let : Countable s := cnt.to_subtype
    have hcnt : (⋃ p : s, (p : ι × Set (ℕ × ι)).2).Countable :=
      Set.countable_iUnion (fun p => ((hU p.val.1).union (hV p.val.1)).mono
        ((hsGood p.property).2.1))
    obtain ⟨δ, hδ⟩ := hBound _ hcnt
    obtain ⟨β, hβ⟩ := htrim δ
    obtain ⟨α, ha, hbad⟩ := hgoal β
    let p : ι × Set (ℕ × ι) := (α, C α \ A δ)
    have hp : p ∈ Good := by
      refine ⟨hbad, fun _ hx => hx.1, (hβ α ha).subset ?_⟩
      intro x hx
      exact ⟨hx.1, by_contra (fun hn => hx.2 ⟨hx.1, hn⟩)⟩
    have hD (q : ι × Set (ℕ × ι)) (hq : q ∈ s) : Disjoint p.2 q.2 := by
      rw [Set.disjoint_left]
      intro x hx hy
      exact hx.2 (hδ (Set.mem_iUnion.mpr ⟨⟨q, hq⟩, hy⟩))
    have hnotin : p ∉ s := by
      intro h
      obtain ⟨x, hx⟩ := hnonempty hp
      exact Set.disjoint_left.mp (hD p h) hx hx
    have hins : insert p s ∈ Families := by
      constructor
      · intro q hq
        rcases Set.mem_insert_iff.mp hq with rfl | hq
        · exact hp
        · exact hsGood hq
      · intro q hq r hr hqr
        rcases Set.mem_insert_iff.mp hq with rfl | hq <;>
          rcases Set.mem_insert_iff.mp hr with rfl | hr
        · exact (hqr rfl).elim
        · exact hD r hr
        · exact (hD q hq).symm
        · exact hsDisj hq hr hqr
    exact hnotin (hs.2 hins (Set.subset_insert p s) (Set.mem_insert p s))
  have hInj : Set.InjOn Prod.fst s := by
    intro p hp q hq hsame
    by_contra hne
    have hdis := Set.disjoint_left.mp (hsDisj hp hq hne)
    have hf := (hsGood hp).2.2.union (hsGood hq).2.2
    apply (hsGood hp).1
    refine hf.subset ?_
    intro x hx
    have hxC : x ∈ C p.1 := Or.inr hx.1
    by_cases hxp : x ∈ p.2
    · have hqC : x ∈ C q.1 := by rw [← hsame]; exact hxC
      exact Or.inr ⟨hqC, fun hxq => hdis hxp hxq⟩
    · exact Or.inl ⟨hxC, hxp⟩
  let W : Set (ℕ × ι) := ⋃ p : s, U p.val.1 ∩ p.val.2
  obtain ⟨β, hb⟩ := hTransfer W
  have habove : ∃ p ∈ s, β ≤ p.1 := by
    by_contra hn
    push Not at hn
    apply hUncount
    have hi : Set.MapsTo Prod.fst s (Set.Iio β) := by
      intro p hp
      exact hn p hp
    exact hi.countable_of_injOn hInj (hIio β)
  obtain ⟨p, hp, hab⟩ := habove
  have hUp : (U p.1 \ W).Finite :=
    (hsGood hp).2.2.subset (fun x hx =>
      ⟨Or.inl hx.1, fun hxp => hx.2 (Set.mem_iUnion.mpr ⟨⟨p, hp⟩, hx.1, hxp⟩)⟩)
  have hVp := hb p.1 hab hUp
  apply (hsGood hp).1
  refine (hVp.union (hsGood hp).2.2).subset ?_
  intro x hx
  by_cases hxp : x ∈ p.2
  · left
    refine ⟨hx.1, ?_⟩
    intro hxW
    obtain ⟨q, hq⟩ := Set.mem_iUnion.mp hxW
    by_cases he : (q : ι × Set (ℕ × ι)) = p
    · exact hx.2 (by simpa only [he] using hq.1)
    · exact Set.disjoint_left.mp (hsDisj q.property hp he) hq.2 hxp
  · exact Or.inr ⟨Or.inr hx.1, hxp⟩

end PaperOmegaStar
end

section
namespace PaperOmegaStar

open Set

/-- Comparing one fixed set (S) in the two ways of taking fiber ranges. The
tail is allowed to depend on (S). Only the half of the symmetric-difference
argument that sends (q^{-1}(S)) into the chosen representative is needed. -/
theorem fiberTransfer {ι : Type*} [LinearOrder ι]
    (e : RepIso (ℕ × ι) ℕ) (p : ℕ → ℕ) (q : ℕ → ι → ℕ) (Y : ι → Set ℕ)
    (hBound : ∀ s : Set (ℕ × ι), s.Countable → ∃ δ, s ⊆ {x | x.2 < δ})
    (hInj : ∀ α, Function.Injective (fun n => q n α))
    (hY : ∀ α, Almost (e {x | x.2 = α}) (Y α) ∧ Almost (Y α) (e {x | x.2 = α}))
    (hFiber : ∀ t, Almost (e {x | q x.1 x.2 = t}) {x | p x = t} ∧
      Almost {x | p x = t} (e {x | q x.1 x.2 = t})) :
    ∀ S : Set ℕ, ∃ η, ∀ α ≥ η,
      Almost (range (fun n => q n α)) S → Almost (p '' Y α) S := by
  classical
  intro S
  obtain ⟨W, hW, hW'⟩ := e.onto (p ⁻¹' S)
  let D : ℕ → Set (ℕ × ι) :=
    fun t => if t ∈ S then {x | q x.1 x.2 = t} \ W else ∅
  have hD (t : ℕ) : (D t).Finite := by
    by_cases ht : t ∈ S
    · have hp : {x : ℕ | p x = t} ⊆ p ⁻¹' S := by
        intro x hx
        change p x = t at hx
        change p x ∈ S
        exact hx.symm ▸ ht
      have hh := (e.order {x | q x.1 x.2 = t} W).mp
        ((hFiber t).1.trans ((almost_of_subset hp).trans hW'))
      simpa only [Almost, D, ite_eq_left ht] using hh
    · simp [D, ht]
  obtain ⟨η, hη⟩ := hBound (⋃ t, D t) (countable_iUnion (fun t => (hD t).countable))
  refine ⟨η, ?_⟩
  intro α hα hQ
  let H : Set (ℕ × ι) := {x | x.2 = α}
  let q' : ℕ × ι → ℕ := fun x => q x.1 x.2
  have hHW : Almost H W := by
    have hm : MapsTo q' (H \ W) (range (fun n => q n α) \ S) := by
      intro x hx
      have hxα : x.2 = α := hx.1
      refine ⟨⟨x.1, ?_⟩, ?_⟩
      · change q x.1 α = q x.1 x.2
        rw [hxα]
      · intro hxS
        have hxD : x ∈ D (q' x) := by
          simp only [D, ite_eq_left hxS]
          exact ⟨rfl, hx.2⟩
        have hh : x.2 < η := hη (mem_iUnion.mpr ⟨q' x, hxD⟩)
        rw [hxα] at hh
        exact (not_lt_of_ge hα) hh
    have hi : InjOn q' (H \ W) := by
      intro x hx y hy hxy
      have hxα : x.2 = α := hx.1
      have hyα : y.2 = α := hy.1
      apply Prod.ext _ (hxα.trans hyα.symm)
      apply hInj α
      change q x.1 x.2 = q y.1 y.2 at hxy
      simpa only [hxα, hyα] using hxy
    exact Finite.of_injOn hm hi hQ
  have hy : Almost (Y α) (p ⁻¹' S) :=
    (hY α).2.trans (((e.order H W).mpr hHW).trans hW)
  exact (Finite.image p hy).subset (by
    rintro z ⟨⟨x, hx, rfl⟩, hz⟩
    exact ⟨x, ⟨hx, hz⟩, rfl⟩)

end PaperOmegaStar
end

section
namespace PaperOmegaStar

/-- The diagonal step, separated from the construction of the row-finite bound and
the fiber comparison. The index order is used only to intersect two tails. -/
theorem diagonalContradiction {ι : Type*} [LinearOrder ι]
    (E : ℕ → Set ℕ) (B Y : ι → Set ℕ)
    (hpartition : ∀ x : ℕ, ∃! n : ℕ, x ∈ E n)
    (hinfinite : ∀ n α, (E n \ B α).Infinite)
    (hYfinite : ∀ n α, (Y α ∩ E n).Finite)
    (hYinfinite : ∀ α, (Y α).Infinite)
    (hbound : ∀ D : Set ℕ, (∀ n, (D ∩ E n).Finite) →
      ∃ δ, ∀ α ≥ δ, (D \ B α).Finite)
    (hcompare : ∀ q : ℕ → ι → ℕ, (∀ n α, q n α ∈ E n \ B α) →
      ∃ p : ℕ → ℕ, (∀ n x, x ∈ E n → p x ∈ E n) ∧
        ∃ δ, ∀ α ≥ δ, ((p '' Y α) \ Set.range (fun n => q n α)).Finite) :
    False := by
  classical
  have heq {x n m : ℕ} (hn : x ∈ E n) (hm : x ∈ E m) : n = m :=
    (hpartition x).unique hn hm
  let row : ℕ → ℕ := fun x => (hpartition x).exists.choose
  have hrow (x : ℕ) : x ∈ E (row x) := (hpartition x).exists.choose_spec
  -- u α takes the least point of each row outside B α.
  have hex (α : ι) (n : ℕ) : ∃ x : ℕ, x ∈ E n \ B α :=
    (hinfinite n α).nonempty
  let u (α : ι) (n : ℕ) : ℕ := Nat.find (hex α n)
  have hu (α : ι) (n : ℕ) : u α n ∈ E n \ B α := Nat.find_spec (hex α n)
  -- The bounded initial portion of each row produces a single row-finite set.
  have dominate (g : ℕ → ℕ) : ∃ δ, ∀ α ≥ δ, {j | u α j ≤ g j}.Finite := by
    let D : Set ℕ := {x | ∃ j, x ∈ E j ∧ x ≤ g j}
    have hD (n : ℕ) : (D ∩ E n).Finite := by
      refine (Set.finite_Iic (g n)).subset ?_
      intro x hx
      rcases hx.1 with ⟨j, hxj, hg⟩
      simpa only [Set.mem_Iic, heq hxj hx.2] using hg
    obtain ⟨δ, hδ⟩ := hbound D hD
    refine ⟨δ, fun α hα => Set.Finite.of_finite_image (f := u α) ((hδ α hα).subset ?_) ?_⟩
    · rintro _ ⟨j, hj, rfl⟩
      exact ⟨⟨j, (hu α j).1, hj⟩, (hu α j).2⟩
    · intro j _ k _ e
      exact heq (hu α j).1 (e.symm ▸ (hu α k).1)
  -- There are only finitely many inequalities to enforce in any row and column.
  have hchoose (n : ℕ) (α : ι) :
      ∃ t ∈ E n \ B α, ∀ x ∈ Y α ∩ E n, u α x < t := by
    obtain ⟨b, hb⟩ := ((hYfinite n α).image (u α)).bddAbove
    have hgt : ∃ t ∈ E n \ B α, b < t := by
      by_contra h
      apply hinfinite n α
      refine (Set.finite_Iic b).subset ?_
      intro t ht
      exact le_of_not_gt (fun hbt => h ⟨t, ht, hbt⟩)
    obtain ⟨t, ht, hbt⟩ := hgt
    exact ⟨t, ht, fun x hx => lt_of_le_of_lt (hb ⟨x, hx, rfl⟩) hbt⟩
  let q (n : ℕ) (α : ι) : ℕ := (hchoose n α).choose
  have hq (n : ℕ) (α : ι) : q n α ∈ E n \ B α :=
    (hchoose n α).choose_spec.1
  obtain ⟨p, hp, δ₁, hpcomp⟩ := hcompare q hq
  obtain ⟨δ₂, hucomp⟩ := dominate p
  let α : ι := max δ₁ δ₂
  have hbad : {x | u α x ≤ p x}.Finite := hucomp α (le_max_right _ _)
  have hmissing : ((p '' Y α) \ Set.range (fun n => q n α)).Finite :=
    hpcomp α (le_max_left _ _)
  have himage : (p '' Y α).Finite := by
    refine (hmissing.union (hbad.image p)).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    by_cases h : p x ∈ Set.range (fun n => q n α)
    · right
      obtain ⟨n, hn⟩ := h
      change q n α = p x at hn
      have hpx : p x ∈ E n := hn ▸ (hq n α).1
      have hxn : x ∈ E n := heq (hp _ _ (hrow x)) hpx ▸ hrow x
      have hlt : u α x < q n α := (hchoose n α).choose_spec.2 x ⟨hx, hxn⟩
      exact ⟨x, le_of_lt (hn ▸ hlt), rfl⟩
    · exact Or.inl ⟨⟨x, hx, rfl⟩, h⟩
  -- The range meets infinitely many rows, since the original column does.
  apply hYinfinite α
  have hrows : (row '' (p '' Y α)).Finite := himage.image row
  refine (hrows.biUnion (t := fun n => Y α ∩ E n) (fun n _ => hYfinite n α)).subset ?_
  intro x hx
  have hrowp : row (p x) = row x :=
    heq (hrow (p x)) (hp _ _ (hrow x))
  exact Set.mem_biUnion (x := row (p x)) ⟨p x, ⟨x, hx, rfl⟩, rfl⟩
    ⟨hx, hrowp.symm ▸ hrow x⟩

end PaperOmegaStar
end

section
namespace PaperOmegaStar
open Set

variable {ι : Type*}

/-- The horizontal fibre at a natural number. -/
def row (n : ℕ) : Set (ℕ × ι) := {x | x.1 = n}
/-- The vertical fibre at an index. -/
def col (a : ι) : Set (ℕ × ι) := {x | x.2 = a}
/-- All columns strictly before the given index. -/
def initial [LT ι] (a : ι) : Set (ℕ × ι) := {x | x.2 < a}

private theorem finite_row_inter {n m : ℕ} (h : n ≠ m) :
    ((row n : Set (ℕ × ι)) ∩ row m).Finite := by
  apply finite_empty.subset
  rintro x ⟨hn, hm⟩
  exact (h (hn.symm.trans hm)).elim

private theorem finite_col_row (a : ι) (n : ℕ) : (col a ∩ row n).Finite := by
  apply (finite_singleton (n,a)).subset
  rintro ⟨i,j⟩ ⟨h₁,h₂⟩
  exact Set.mem_singleton_iff.mpr (Prod.ext h₂ h₁)

private theorem infinite_col (a : ι) : (col a).Infinite := by
  have he : Function.Injective (fun n : ℕ => (n,a)) := fun _ _ h => congrArg Prod.fst h
  apply (Set.infinite_range_of_injective he).mono
  rintro x ⟨n, rfl⟩
  rfl

variable [LinearOrder ι]
variable (e : RepIso (ℕ × ι) ℕ) (E : ℕ → Set ℕ)

omit [LinearOrder ι] in
private theorem countable_of_row_finite (T : Set (ℕ × ι))
    (h : ∀ n : ℕ, (T ∩ row n).Finite) : T.Countable := by
  apply (Set.countable_iUnion (fun n => (h n).countable)).mono
  intro x hx
  exact mem_iUnion.mpr ⟨x.1, hx, rfl⟩

private theorem finite_range_in_row
    (hpart : ∀ x : ℕ, ∃! n, x ∈ E n)
    (f : ℕ → ℕ) (hf : ∀ n, f n ∈ E n) (n : ℕ) :
    (range f ∩ E n).Finite := by
  apply (finite_singleton (f n)).subset
  rintro x ⟨⟨m, rfl⟩, hxn⟩
  obtain ⟨i, _, hi⟩ := hpart (f m)
  have he : m = n := (hi m (hf m)).trans (hi n hxn).symm
  subst m
  exact mem_singleton _

private theorem finite_image_in_row (hpart : ∀ x : ℕ, ∃! n, x ∈ E n)
    (p : ℕ → ℕ) (hp : ∀ n x, x ∈ E n → p x ∈ E n)
    (Y : Set ℕ) (hy : ∀ n, (Y ∩ E n).Finite) (n : ℕ) :
    (p '' Y ∩ E n).Finite := by
  apply ((hy n).image p).subset
  rintro y ⟨⟨x, hx, rfl⟩, hyn⟩
  obtain ⟨i, hxi, _⟩ := hpart x
  obtain ⟨j, _, hj⟩ := hpart (p x)
  have h : i = n := (hj i (hp i x hxi)).trans (hj n hyn).symm
  subst i
  exact ⟨x, ⟨hx, hxi⟩, rfl⟩

theorem gridComparison
    (hpart : ∀ x : ℕ, ∃! n, x ∈ E n)
    (hE : ∀ n, (E n).Infinite)
    (hER : ∀ n, Almost (e (row n)) (E n) ∧ Almost (E n) (e (row n)))
    (hBound : ∀ s : Set (ℕ × ι), s.Countable → ∃ δ, s ⊆ initial δ)
    (hIio : ∀ δ : ι, (Iio δ).Countable)
    (q : ℕ → ι → ℕ)
    (hq : ∀ n α, q n α ∈ E n \ e (initial α)) :
    ∃ p : ℕ → ℕ, (∀ n x, x ∈ E n → p x ∈ E n) ∧
      ∃ δ, ∀ α ≥ δ, Almost (p '' e (col α)) (range (fun n => q n α)) := by
  classical
  let F : ℕ → Set (ℕ × ι) := fun t => {x | q x.1 x.2 = t}
  let idx : ℕ → ℕ := fun t => Classical.choose (hpart t)
  have htidx (t : ℕ) : t ∈ E (idx t) := (Classical.choose_spec (hpart t)).1
  have uniq (t n : ℕ) (ht : t ∈ E n) : n = idx t :=
    (Classical.choose_spec (hpart t)).2 n ht
  have hF (t : ℕ) : F t ⊆ row (idx t) := by
    intro x hx
    have hu : q x.1 x.2 = t := hx
    exact uniq t x.1 (hu ▸ (hq x.1 x.2).1)
  let A : ℕ → Set ℕ := fun t => e (F t) ∩ E (idx t)
  have heA (t : ℕ) : Almost (e (F t)) (A t) ∧ Almost (A t) (e (F t)) := by
    exact ⟨almost_inter (Almost.refl _) (((e.order _ _).mpr
      (almost_of_subset (hF t))).trans (hER (idx t)).1),
      almost_of_subset inter_subset_left⟩
  have hAD (t u : ℕ) (h : t ≠ u) : (A t ∩ A u).Finite := by
    apply (e.finite_inter_iff (heA t).1 (heA t).2 (heA u).1 (heA u).2).2
    apply finite_empty.subset
    rintro x ⟨ht, hu⟩
    exact (h (ht.symm.trans hu)).elim
  obtain ⟨p,hp,hpf⟩ := liftPartitionFibers E hpart hE A
    (fun n t h => (uniq t n h).symm ▸ (inter_subset_right : A t ⊆ E (idx t))) hAD
  let Q : ι → Set ℕ := fun α => range (fun n => q n α)
  let R : ι → Set ℕ := fun α => p '' e (col α)
  have hinj (α : ι) : Function.Injective (fun n => q n α) := by
    intro n m h
    change q n α = q m α at h
    exact (uniq _ n (hq n α).1).trans (uniq _ m (by rw [h]; exact (hq m α).1)).symm
  have hQ (α : ι) (n : ℕ) : (Q α ∩ E n).Finite :=
    finite_range_in_row E hpart _ (fun m => (hq m α).1) n
  have hY (α : ι) (n : ℕ) : (e (col α) ∩ E n).Finite :=
    (e.finite_inter_iff (Almost.refl _) (Almost.refl _) (hER n).1 (hER n).2).mpr
      (finite_col_row α n)
  have hR (α : ι) (n : ℕ) : (R α ∩ E n).Finite :=
    finite_image_in_row E hpart p hp _ (hY α) n
  choose U hU using fun α => e.onto (Q α)
  choose V hV using fun α => e.onto (R α)
  have getCountable (T : Set (ℕ × ι)) (D : Set ℕ)
      (hT : Almost (e T) D ∧ Almost D (e T)) (hD : ∀ n, (D ∩ E n).Finite) :
      T.Countable :=
    countable_of_row_finite T (fun n =>
      (e.finite_inter_iff hT.1 hT.2 (hER n).1 (hER n).2).mp (hD n))
  have hAvoid (δ : ι) : ∃ β, ∀ α ≥ β, (U α ∩ initial δ).Finite := by
    refine ⟨δ, fun α hα => (e.finite_inter_iff (hU α).1 (hU α).2
      (Almost.refl _) (Almost.refl _)).mp ?_⟩
    have hf : Almost (e (initial δ)) (e (initial α)) :=
      (e.order _ _).mpr (almost_of_subset (fun x hx => lt_of_lt_of_le hx hα))
    apply hf.subset
    rintro x ⟨⟨n, rfl⟩, hx⟩
    exact ⟨hx, (hq n α).2⟩
  have hTransfer : ∀ W, ∃ β, ∀ α ≥ β, Almost (U α) W → Almost (V α) W := by
    intro W
    obtain ⟨β, hβ⟩ := fiberTransfer e p q (fun α => e (col α)) hBound hinj
      (fun _ => ⟨Almost.refl _, Almost.refl _⟩)
      (fun t => ⟨(heA t).1.trans (hpf t).2, Almost.trans (hpf t).1 (heA t).2⟩) (e W)
    refine ⟨β, fun α ha hu => (e.order _ _).mp ?_⟩
    exact (hV α).1.trans (hβ α ha ((hU α).2.trans ((e.order _ _).mpr hu)))
  obtain ⟨δ, hδ⟩ := tailSeparation initial hBound hIio U V
    (fun α => getCountable _ _ (hU α) (hQ α))
    (fun α => getCountable _ _ (hV α) (hR α)) hAvoid hTransfer
  exact ⟨p, hp, δ, fun α ha =>
    (hV α).2.trans (((e.order _ _).mpr (hδ α ha)).trans (hU α).1)⟩

theorem noGridRepIso
    (hBound : ∀ s : Set (ℕ × ι), s.Countable → ∃ δ, s ⊆ initial δ)
    (hIio : ∀ δ : ι, (Iio δ).Countable)
    (hTail : ∀ δ : ι, (Ici δ).Infinite) (e : RepIso (ℕ × ι) ℕ) : False := by
  classical
  have hfinite (n m : ℕ) (hnm : n ≠ m) : (e (row n) ∩ e (row m)).Finite :=
    (e.finite_inter_iff (Almost.refl _) (Almost.refl _) (Almost.refl _) (Almost.refl _)).2
      (finite_row_inter hnm)
  obtain ⟨E, hpart, hER'⟩ := partitionNat (fun n => e (row n)) hfinite
  have hER (n : ℕ) : Almost (e (row n)) (E n) ∧ Almost (E n) (e (row n)) :=
    ⟨(hER' n).2, (hER' n).1⟩
  have hinf (n : ℕ) (α : ι) : (E n \ e (initial α)).Infinite := by
    intro h
    have h' : Almost (row n) (initial α) := (e.order _ _).mp ((hER n).1.trans h)
    have hInj : Function.Injective (fun t : ι => (n,t)) := fun _ _ eq => congrArg Prod.snd eq
    apply hTail α
    apply Set.Finite.of_finite_image ?_ hInj.injOn
    apply h'.subset
    rintro x ⟨t, ht, rfl⟩
    exact ⟨rfl, not_lt_of_ge ht⟩
  have hbound (D : Set ℕ) (hD : ∀ n, (D ∩ E n).Finite) :
      ∃ δ, ∀ α ≥ δ, Almost D (e (initial α)) := by
    obtain ⟨T, hTD, hDT⟩ := e.onto D
    have ht : T.Countable := countable_of_row_finite T (fun n =>
      (e.finite_inter_iff hTD hDT (hER n).1 (hER n).2).mp (hD n))
    obtain ⟨δ, hδ⟩ := hBound T ht
    exact ⟨δ, fun α ha => hDT.trans ((e.order _ _).mpr
      (almost_of_subset (fun x hx => lt_of_lt_of_le (hδ hx) ha)))⟩
  obtain ⟨δ, _⟩ := hBound ∅ countable_empty
  exact diagonalContradiction E (fun α => e (initial α)) (fun α => e (col α)) hpart hinf
    (fun n α => (e.finite_inter_iff (Almost.refl _) (Almost.refl _) (hER n).1 (hER n).2).mpr
      (finite_col_row α n))
    (fun α h => infinite_col α ((e.finite_iff _).mp h)) hbound
    (gridComparison e E hpart (fun n => (hinf n δ).mono sdiff_subset) hER hBound hIio)

end PaperOmegaStar
end

section
namespace PaperOmegaStar

open Set
open scoped Cardinal

universe u v w z

theorem image_almost_iff {X : Type u} {Y : Type v} {f : X → Y}
    (hf : Function.Injective f) {s t : Set X} :
    Almost (f '' s) (f '' t) ↔ Almost s t := by
  rw [Almost, Almost, ← image_sdiff hf]
  exact finite_image_iff hf.injOn

/-- Transport the representative map along bijections of its underlying sets. -/
noncomputable def RepIso.reindex {X : Type u} {Y : Type v} {X' : Type w} {Y' : Type z}
    (e : RepIso X Y) (f : X' ≃ X) (g : Y ≃ Y') : RepIso X' Y' where
  toFun s := g '' e (f '' s)
  order s t := by
    rw [image_almost_iff g.injective, e.order, image_almost_iff f.injective]
  onto t := by
    obtain ⟨s, hs, ht⟩ := e.onto (g.symm '' t)
    refine ⟨f.symm '' s, ?_⟩
    rw [f.image_symm_image, ← g.image_symm_image t]
    exact ⟨(image_almost_iff g.injective).mpr hs, (image_almost_iff g.injective).mpr ht⟩

theorem outer_clip {X : Type u} (a s : Set X) :
    Subtype.val '' ((Subtype.val : a → X) ⁻¹' s) = s ∩ a := by
  rw [image_preimage_eq_inter_range, Subtype.range_coe]

theorem clip_equiv {X : Type u} {a s : Set X} (h : Almost s a) :
    Almost (Subtype.val '' ((Subtype.val : a → X) ⁻¹' s)) s ∧
      Almost s (Subtype.val '' ((Subtype.val : a → X) ⁻¹' s)) := by
  rw [outer_clip]
  exact ⟨almost_of_subset inter_subset_left, almost_inter (Almost.refl _) h⟩

theorem almost_equiv_congr {X : Type u} {a b s t : Set X}
    (ha : Almost a s ∧ Almost s a) (hb : Almost b t ∧ Almost t b) :
    Almost a b ↔ Almost s t :=
  ⟨fun h => ha.2.trans (h.trans hb.1), fun h => ha.1.trans (h.trans hb.2)⟩

/-- The order-isomorphism of lower intervals, described on representatives. -/
noncomputable def RepIso.restrict {X : Type u} {Y : Type v}
    (e : RepIso X Y) (a : Set X) (b : Set Y)
    (hab : Almost (e a) b) (hba : Almost b (e a)) : RepIso a b := by
  let f : Set a → Set b := fun s => (Subtype.val : b → Y) ⁻¹' e (Subtype.val '' s)
  have hc (s : Set a) :
      Almost (Subtype.val '' f s) (e (Subtype.val '' s)) ∧
        Almost (e (Subtype.val '' s)) (Subtype.val '' f s) := by
    apply clip_equiv
    exact
      ((e.order _ a).mpr (almost_of_subset (by rintro _ ⟨x, _, rfl⟩; exact x.property))).trans hab
  refine ⟨f, ?_, ?_⟩
  · intro s t
    rw [← image_almost_iff (f := (Subtype.val : b → Y)) Subtype.val_injective,
      almost_equiv_congr (hc s) (hc t), e.order, image_almost_iff Subtype.val_injective]
  · intro t
    obtain ⟨w, hw, htw⟩ := e.onto (Subtype.val '' t)
    have hwa : Almost w a := (e.order w a).mp
      (hw.trans ((almost_of_subset (by rintro _ ⟨x, _, rfl⟩; exact x.property)).trans hba))
    let s : Set a := (Subtype.val : a → X) ⁻¹' w
    have hs := clip_equiv hwa
    have hfst : Almost (Subtype.val '' f s) (Subtype.val '' t) :=
      (hc s).1.trans (((e.order _ _).mpr hs.1).trans hw)
    have htsf : Almost (Subtype.val '' t) (Subtype.val '' f s) :=
      htw.trans (((e.order _ _).mpr hs.2).trans (hc s).2)
    exact ⟨s, (image_almost_iff Subtype.val_injective).mp hfst,
      (image_almost_iff Subtype.val_injective).mp htsf⟩


/-- Choose preimages to reverse a representative isomorphism. -/
noncomputable def RepIso.symm {X : Type u} {Y : Type v} (e : RepIso X Y) : RepIso Y X where
  toFun t := (e.onto t).choose
  order s t := by
    rw [← e.order]
    exact almost_equiv_congr (e.onto s).choose_spec (e.onto t).choose_spec
  onto s := by
    refine ⟨e s, (e.order _ _).mp (e.onto (e s)).choose_spec.1,
      (e.order _ _).mp (e.onto (e s)).choose_spec.2⟩

private abbrev WellOrderOf (κ : Cardinal.{u}) := κ.ord.ToType

private noncomputable def wellOrderEquiv {κ : Cardinal.{u}} {X : Type u} (h : κ = #X) :
    WellOrderOf κ ≃ X :=
  Classical.choice (Cardinal.eq.mp ((Cardinal.mk_ord_toType κ).trans h))

/-- The reduction of all infinite cardinal pairs to the first two infinite
cardinals. This uses the order of the quotient, not its Boolean operations. -/
theorem noSmallerRepIso_of_core (core : ¬ Nonempty (RepIso OmegaOne ℕ))
    {X Y : Type u} [Infinite X] (hXY : #X < #Y) (e : RepIso X Y) : False := by
  classical
  let Bad : Set Cardinal.{u} := {κ | ℵ₀ ≤ κ ∧ ∃ κ₂, κ < κ₂ ∧
    Nonempty (RepIso (WellOrderOf κ) (WellOrderOf κ₂))}
  have hXbad : #X ∈ Bad :=
    ⟨Cardinal.aleph0_le_mk X, #Y, hXY,
      ⟨e.reindex (wellOrderEquiv rfl) (wellOrderEquiv rfl).symm⟩⟩
  obtain ⟨κ, hκ, hmin⟩ := wellFounded_lt.has_min Bad ⟨_, hXbad⟩
  obtain ⟨hκ0, κ₂, hκκ₂, ⟨Ψ⟩⟩ := hκ
  let α := WellOrderOf κ
  let β := WellOrderOf κ₂
  change RepIso α β at Ψ
  have ha : #α = κ := Cardinal.mk_ord_toType κ
  have hb : #β = κ₂ := Cardinal.mk_ord_toType κ₂
  let : Infinite α := Cardinal.aleph0_le_mk_iff.mp (ha.symm ▸ hκ0)
  let : Infinite β := Cardinal.aleph0_le_mk_iff.mp (hb.symm ▸ hκ0.trans hκκ₂.le)
  let Ls (i : α) : Set β := Ψ (Iio i)
  have hLs (i : α) : #(Ls i) < κ := by
    by_cases h : (Iio i).Finite
    · have hLfin : (Ls i).Finite := (Ψ.finite_iff _).mpr h
      let : Finite (Ls i) := hLfin
      exact Cardinal.mk_lt_aleph0.trans_le hκ0
    · have hInf : Infinite (Iio i) := infinite_coe_iff.mpr h
      by_contra hn
      have hIio : #(Iio i) < κ := initialSegment_lt i
      let ri := Ψ.restrict (Iio i) (Ls i) (Almost.refl _) (Almost.refl _)
      have hiBad : #(Iio i) ∈ Bad :=
        ⟨Cardinal.aleph0_le_mk _, #(Ls i), hIio.trans_le (le_of_not_gt hn),
          ⟨ri.reindex (wellOrderEquiv rfl) (wellOrderEquiv rfl).symm⟩⟩
      exact hmin _ hiBad hIio
  let L : Set β := (⋃ i, Ls i)ᶜ
  have hUnion : #(⋃ i, Ls i) ≤ κ := by
    calc
      #(⋃ i, Ls i) ≤ #α * (⨆ i, #(Ls i)) := Cardinal.mk_iUnion_le _
      _ ≤ κ * κ := mul_le_mul' ha.le (ciSup_le fun i => (hLs i).le)
      _ = κ := Cardinal.mul_eq_self hκ0
  have hLcard : #L = κ₂ :=
    (Cardinal.mk_compl_of_infinite _ (hb.symm ▸ hUnion.trans_lt hκκ₂)).trans hb
  have hLinf : L.Infinite := infinite_coe_iff.mp
    (Cardinal.aleph0_le_mk_iff.mp (hLcard.symm ▸ hκ0.trans hκκ₂.le))
  obtain ⟨K, hKL, hLK⟩ := Ψ.onto L
  have hKinf : K.Infinite := fun h =>
    hLinf (finite_of_almost hLK ((Ψ.finite_iff _).mpr h))
  have hKsegment (i : α) : (K ∩ Iio i).Finite := by
    apply (Ψ.finite_inter_iff hKL hLK (Almost.refl _) (Almost.refl _)).mp
    refine finite_empty.subset ?_
    intro x hx
    exact hx.1 (mem_iUnion.mpr ⟨i, hx.2⟩)
  let rank (x : K) := (K ∩ Iio x.val).ncard
  have hrank : StrictMono rank := by
    intro x y hxy
    refine ncard_lt_ncard (ssubset_of_subset_of_ne ?_ ?_) (hKsegment y.val)
    · exact inter_subset_inter_right _ (Iio_subset_Iio hxy.le)
    · intro heq
      have hmem : x.val ∈ K ∩ Iio y.val := ⟨x.property, hxy⟩
      exact (lt_irrefl x.val) (show x.val ∈ K ∩ Iio x.val from heq ▸ hmem).2
  let : Countable K := hrank.injective.countable
  let ri := Ψ.restrict K L hKL hLK
  have hω : #(ULift.{u} OmegaOne) ≤ #L := by
    rw [Cardinal.mk_uLift, Cardinal.mk_ord_toType, Cardinal.lift_aleph, Ordinal.lift_one,
      hLcard, ← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt (hκ0.trans_lt hκκ₂)
  let emb : ULift.{u} OmegaOne ↪ L := Classical.choice ((Cardinal.le_def _ _).mp hω)
  let A := range emb
  let : Infinite OmegaOne := Cardinal.aleph0_le_mk_iff.mp (by
    rw [Cardinal.mk_ord_toType]; exact Cardinal.aleph0_lt_aleph_one.le)
  obtain ⟨M, hMA, hAM⟩ := ri.onto A
  have hAinf : A.Infinite := infinite_range_of_injective emb.injective
  have hMinf : M.Infinite := fun h =>
    hAinf (finite_of_almost hAM ((ri.finite_iff _).mpr h))
  have hMcard : #M = #(ULift.{u} ℕ) := by
    rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
    exact le_antisymm (Cardinal.mk_le_aleph0_iff.mpr inferInstance)
      (Cardinal.aleph0_le_mk_iff.mpr (infinite_coe_iff.mpr hMinf))
  let p : RepIso M A := ri.restrict M A hMA hAM
  let f : OmegaOne ≃ A := Equiv.ulift.symm.trans (Equiv.ofInjective _ emb.injective)
  let g : M ≃ ℕ := (Classical.choice (Cardinal.eq.mp hMcard)).trans Equiv.ulift
  exact core ⟨p.symm.reindex f g⟩

theorem cardinal_eq_of_repIso_of_core (core : ¬ Nonempty (RepIso OmegaOne ℕ))
    {X Y : Type u} [Infinite X] [Infinite Y] (e : RepIso X Y) : #X = #Y := by
  by_contra h
  rcases lt_or_gt_of_ne h with h | h
  · exact noSmallerRepIso_of_core core h e
  · exact noSmallerRepIso_of_core core h e.symm

/-- Cross-universe version of the cardinality reduction. -/
theorem lift_cardinal_eq_of_repIso_of_core (core : ¬ Nonempty (RepIso OmegaOne ℕ))
    {X : Type u} {Y : Type v} [Infinite X] [Infinite Y] (e : RepIso X Y) :
    Cardinal.lift.{v} #X = Cardinal.lift.{u} #Y := by
  simpa only [Cardinal.mk_uLift] using cardinal_eq_of_repIso_of_core core
    (e.reindex (Equiv.ulift : ULift.{v} X ≃ X) (Equiv.ulift.symm : Y ≃ ULift.{u} Y))

end PaperOmegaStar
end

section
open Set Filter TopologicalSpace

namespace PaperOmegaStar

/-- The nonprincipal ultrafilters with their usual subspace topology. -/
def freeUltrafilterSet (X : Type*) : Set (Ultrafilter X) :=
  {u | (u : Filter X) ≤ cofinite}

/-- The subspace of ultrafilters extending the cofinite filter. -/
abbrev FreeUltrafilters (X : Type*) := ↥(freeUltrafilterSet X)

theorem mem_freeUltrafilterSet_iff {X : Type*} (u : Ultrafilter X) :
    u ∈ freeUltrafilterSet X ↔ u ∉ range (pure : X → Ultrafilter X) := by
  constructor
  · intro hu
    rintro ⟨x, rfl⟩
    have hm := (le_cofinite_iff_compl_singleton_mem.mp hu x)
    change ({x} : Set X)ᶜ ∈ (pure x : Ultrafilter X) at hm
    simp at hm
  · intro hu
    rcases u.le_cofinite_or_eq_pure with h | ⟨x, h⟩
    · exact h
    · exact (hu ⟨x, h.symm⟩).elim

instance freeUltrafiltersCompact (X : Type*) : CompactSpace (FreeUltrafilters X) := by
  have hc : IsClosed (freeUltrafilterSet X) := by
    have he : freeUltrafilterSet X =
        ⋂ x : X, {u : Ultrafilter X | ({x} : Set X)ᶜ ∈ u} := by
      ext u
      rw [mem_iInter]
      exact le_cofinite_iff_compl_singleton_mem
    rw [he]
    exact isClosed_iInter (fun x => ultrafilter_isClosed_basic _)
  exact isCompact_iff_compactSpace.mp hc.isCompact

/-- The basic clopen of free ultrafilters containing a set. -/
def clopenOfSet {X : Type*} (s : Set X) : Clopens (FreeUltrafilters X) :=
  ⟨{u | s ∈ u.val},
    (show IsClopen {u : Ultrafilter X | s ∈ u} from
      ⟨ultrafilter_isClosed_basic s, ultrafilter_isOpen_basic s⟩).preimage
      continuous_subtypeVal⟩

theorem clopenOfSet_le_iff {X : Type*} (s t : Set X) :
    clopenOfSet s ≤ clopenOfSet t ↔ Almost s t := by
  classical
  constructor
  · intro h
    by_contra hn
    have hi : (s \ t).Infinite := hn
    let : (cofinite ⊓ 𝓟 (s \ t)).NeBot := hi.cofinite_inf_principal_neBot
    obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite ⊓ 𝓟 (s \ t))
    have hdiff : s \ t ∈ u := le_principal_iff.mp (hu.trans inf_le_right)
    let v : FreeUltrafilters X := ⟨u, hu.trans inf_le_left⟩
    have hs : v ∈ clopenOfSet s := Filter.mem_of_superset hdiff sdiff_subset
    have ht : t ∈ u := h hs
    have hnt : t ∉ u := Ultrafilter.compl_mem_iff_notMem.mp
      (Filter.mem_of_superset hdiff (fun _ hx => hx.2))
    exact hnt ht
  · intro h u hu
    by_contra hn
    have hnt : tᶜ ∈ u.val := Ultrafilter.compl_mem_iff_notMem.mpr hn
    have hmem : s \ t ∈ u.val := inter_mem hu hnt
    have hcompl : (s \ t)ᶜ ∈ u.val := u.property h.compl_mem_cofinite
    exact (Ultrafilter.compl_mem_iff_notMem.mp hcompl) hmem

theorem clopenOfSet_surjective (X : Type*) :
    Function.Surjective (@clopenOfSet X) := by
  classical
  intro C
  have hC : IsOpen (C : Set (FreeUltrafilters X)) := C.isOpen
  obtain ⟨O, hO, hOC⟩ := isOpen_induced_iff.mp hC
  have loc (v : (C : Set (FreeUltrafilters X))) :
      ∃ s : Set X, s ∈ v.val.val ∧ ∀ u : FreeUltrafilters X,
        s ∈ u.val → u ∈ C := by
    have hv : v.val.val ∈ O := by
      change v.val ∈ Subtype.val ⁻¹' O
      simpa only [hOC] using v.property
    obtain ⟨_, ⟨s, rfl⟩, hvs, hsub⟩ :=
      ultrafilterBasis_is_basis.mem_nhds_iff.mp (hO.mem_nhds hv)
    refine ⟨s, hvs, ?_⟩
    intro u hu
    change u ∈ (C : Set _)
    rw [← hOC]
    exact hsub hu
  choose B hB hBC using loc
  have hcompact : IsCompact (C : Set (FreeUltrafilters X)) := C.isClosed.isCompact
  obtain ⟨F, hF⟩ := hcompact.elim_finite_subcover
    (fun v => (clopenOfSet (B v) : Set (FreeUltrafilters X)))
    (fun v => (clopenOfSet (B v)).isOpen)
    (fun v hv => mem_iUnion.mpr ⟨⟨v, hv⟩, hB ⟨v, hv⟩⟩)
  refine ⟨⋃ v ∈ (↑F : Set (C : Set (FreeUltrafilters X))), B v, ?_⟩
  apply Clopens.ext
  ext u
  change (⋃ v ∈ (↑F : Set (C : Set (FreeUltrafilters X))), B v) ∈ u.val ↔ u ∈ C
  rw [Ultrafilter.finite_biUnion_mem_iff F.finite_toSet]
  constructor
  · rintro ⟨v, _, h⟩
    exact hBC v u h
  · intro hu
    obtain ⟨v, hv, hu'⟩ := mem_iUnion₂.mp (hF hu)
    exact ⟨v, Finset.mem_coe.mpr hv, hu'⟩

/-- The basic clopen associated to a class modulo finite differences. -/
def clopenOfModFin (X : Type*) : ModFin X → Clopens (FreeUltrafilters X) :=
  Quotient.lift clopenOfSet fun _ _ h =>
    le_antisymm ((clopenOfSet_le_iff _ _).mpr h.1) ((clopenOfSet_le_iff _ _).mpr h.2)

theorem clopenOfModFin_le_iff {X : Type*} (s t : ModFin X) :
    clopenOfModFin X s ≤ clopenOfModFin X t ↔ s ≤ t := by
  obtain ⟨a, rfl⟩ := modFinMk_surjective s
  obtain ⟨b, rfl⟩ := modFinMk_surjective t
  exact clopenOfSet_le_iff _ _

/-- The powerset modulo finite sets is order-isomorphic to the clopen algebra
of the ultrafilter model of the discrete Stone–Čech remainder. -/
noncomputable def modFinClopens (X : Type*) : ModFin X ≃o Clopens (FreeUltrafilters X) where
  toEquiv := Equiv.ofBijective (clopenOfModFin X) ⟨by
    intro s t h
    obtain ⟨a, rfl⟩ := modFinMk_surjective s
    obtain ⟨b, rfl⟩ := modFinMk_surjective t
    exact (modFinMk_eq_iff _ _).mpr
      ⟨(clopenOfSet_le_iff _ _).mp h.le, (clopenOfSet_le_iff _ _).mp h.ge⟩,
    fun C => by
      obtain ⟨s, hs⟩ := clopenOfSet_surjective X C
      exact ⟨modFinMk s, hs⟩⟩
  map_rel_iff' := clopenOfModFin_le_iff _ _

/-- A homeomorphism induces an order isomorphism by pullback. -/
def clopensPullback {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : Clopens Y ≃o Clopens X where
  toFun := fun C => ⟨e ⁻¹' (C : Set Y), C.isClopen.preimage e.continuous⟩
  invFun := fun C => ⟨e.symm ⁻¹' (C : Set X), C.isClopen.preimage e.symm.continuous⟩
  left_inv := fun C => Clopens.ext (by ext y; simp)
  right_inv := fun C => Clopens.ext (by ext x; simp)
  map_rel_iff' := by
    intro s t
    constructor
    · intro h y hy
      have hy' : e.symm y ∈ (e ⁻¹' (s : Set Y)) := by simpa using hy
      have ht' : e.symm y ∈ (e ⁻¹' (t : Set Y)) := h hy'
      simpa using ht'
    · intro h x hx
      exact h hx

theorem not_homeomorphic_freeUltrafilters (h : Katowice) :
    ¬ Nonempty (FreeUltrafilters OmegaOne ≃ₜ FreeUltrafilters ℕ) := by
  rintro ⟨e⟩
  exact h ⟨(modFinClopens OmegaOne).trans
    ((clopensPullback e.symm).trans (modFinClopens ℕ).symm)⟩

/-- For a discrete space the ultrafilter compactification is the Stone–Čech
compactification, with principal ultrafilters corresponding to its unit. -/
noncomputable def ultrafilterStoneCech (X : Type*) [TopologicalSpace X] [DiscreteTopology X] :
    Ultrafilter X ≃ₜ StoneCech X := by
  let f := Ultrafilter.extend (stoneCechUnit : X → StoneCech X)
  let hp : Continuous (pure : X → Ultrafilter X) := continuous_of_discreteTopology
  let g := stoneCechExtend hp
  have hf : Continuous f := continuous_ultrafilter_extend _
  have hg : Continuous g := continuous_stoneCechExtend hp
  have hleft : g ∘ f = id := by
    apply (hg.comp hf).ext_on (denseRange_pure : DenseRange (pure : X → Ultrafilter X))
      continuous_id
    rintro _ ⟨x, rfl⟩
    simp [f, g]
  have hright : f ∘ g = id := by
    apply stoneCech_hom_ext (hf.comp hg) continuous_id
    funext x
    simp [f, g]
  exact ⟨⟨f, g, congr_fun hleft, congr_fun hright⟩, hf, hg⟩

@[simp] theorem ultrafilterStoneCech_pure (X : Type*) [TopologicalSpace X] [DiscreteTopology X]
    (x : X) : ultrafilterStoneCech X (pure x) = stoneCechUnit x :=
  ultrafilter_extend_pure _ _

/-- The subspace left after removing the canonical image of `X`. -/
abbrev StoneCechRemainder (X : Type*) [TopologicalSpace X] :=
  ↥((range (stoneCechUnit : X → StoneCech X))ᶜ)

/-- The ultrafilter model and the usual discrete Stone–Čech remainder agree. -/
noncomputable def freeUltrafilterRemainder (X : Type*) [TopologicalSpace X] [DiscreteTopology X] :
    FreeUltrafilters X ≃ₜ StoneCechRemainder X :=
  (ultrafilterStoneCech X).subtype fun u => by
    rw [mem_freeUltrafilterSet_iff]
    change u ∉ range (pure : X → Ultrafilter X) ↔
      ultrafilterStoneCech X u ∉ range (stoneCechUnit : X → StoneCech X)
    apply not_congr
    constructor
    · rintro ⟨x, rfl⟩
      exact ⟨x, (ultrafilterStoneCech_pure X x).symm⟩
    · rintro ⟨x, h⟩
      exact ⟨x, (ultrafilterStoneCech X).injective ((ultrafilterStoneCech_pure X x).trans h)⟩

theorem not_homeomorphic_stoneCechRemainder
    {t : TopologicalSpace OmegaOne} [DiscreteTopology OmegaOne]
    (h : Katowice) :
    ¬ Nonempty (StoneCechRemainder OmegaOne ≃ₜ StoneCechRemainder ℕ) := by
  rintro ⟨e⟩
  exact not_homeomorphic_freeUltrafilters h ⟨(freeUltrafilterRemainder OmegaOne).trans
    (e.trans (freeUltrafilterRemainder ℕ).symm)⟩

end PaperOmegaStar
end

section
namespace PaperOmegaStar

open Set
open scoped Cardinal

private theorem omegaOne_tail_infinite (δ : OmegaOne) : (Ici δ).Infinite := by
  intro h
  have hc : (Set.univ : Set OmegaOne).Countable := by
    apply ((omegaOne_iio_countable δ).union h.countable).mono
    intro x _
    exact (lt_or_ge x δ)
  exact omegaOne_uncountable (Set.countable_univ_iff.mp hc)

theorem katowice_grid : KatowiceGrid := by
  rintro ⟨e⟩
  exact noGridRepIso omegaOne_countable_prod_bdd omegaOne_iio_countable
    omegaOne_tail_infinite (RepIso.ofOrderIso e)

theorem no_repIso_omegaOne : ¬ Nonempty (RepIso OmegaOne ℕ) := by
  rintro ⟨e⟩
  exact noGridRepIso omegaOne_countable_prod_bdd omegaOne_iio_countable
    omegaOne_tail_infinite (e.reindex omegaOneProdEquiv (Equiv.refl ℕ))

theorem katowice : Katowice := by
  rintro ⟨e⟩
  exact no_repIso_omegaOne ⟨RepIso.ofOrderIso e⟩

theorem katowice_cardinal {X Y : Type} [Infinite X] [Infinite Y]
    (e : ModFin X ≃o ModFin Y) : #X = #Y :=
  cardinal_eq_of_repIso_of_core no_repIso_omegaOne (RepIso.ofOrderIso e)

theorem katowice_remainders
    {t : TopologicalSpace OmegaOne} [DiscreteTopology OmegaOne]
    :
    ¬ Nonempty (StoneCechRemainder OmegaOne ≃ₜ StoneCechRemainder ℕ) :=
  not_homeomorphic_stoneCechRemainder katowice

/-- Bijections of discrete spaces extend to their remainders. -/
noncomputable def remainderEquiv {X : Type*} {Y : Type*}
    [TopologicalSpace X] [DiscreteTopology X]
    [TopologicalSpace Y] [DiscreteTopology Y] (e : X ≃ Y) :
    StoneCechRemainder X ≃ₜ StoneCechRemainder Y := by
  let hf : Continuous (fun x : X => (stoneCechUnit (e x) : StoneCech Y)) :=
    continuous_of_discreteTopology
  let hg : Continuous (fun y : Y => (stoneCechUnit (e.symm y) : StoneCech X)) :=
    continuous_of_discreteTopology
  let f := stoneCechExtend hf
  let g := stoneCechExtend hg
  have hfc : Continuous f := continuous_stoneCechExtend hf
  have hgc : Continuous g := continuous_stoneCechExtend hg
  have hfg : g ∘ f = id := by
    apply stoneCech_hom_ext (hgc.comp hfc)
      continuous_id
    funext x
    simp [f, g]
  have hgf : f ∘ g = id := by
    apply stoneCech_hom_ext (hfc.comp hgc)
      continuous_id
    funext y
    simp [f, g]
  let H : StoneCech X ≃ₜ StoneCech Y :=
    ⟨⟨f, g, congr_fun hfg, congr_fun hgf⟩,
      hfc, hgc⟩
  apply H.subtype
  intro u
  change u ∉ range (stoneCechUnit : X → StoneCech X) ↔
    H u ∉ range (stoneCechUnit : Y → StoneCech Y)
  apply not_congr
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨e x, (stoneCechExtend_stoneCechUnit hf x).symm⟩
  · rintro ⟨y, hy⟩
    refine ⟨e.symm y, H.injective ?_⟩
    change f (stoneCechUnit (e.symm y)) = H u
    simpa [f] using hy

universe u v

/-- The manuscript's corollary, for infinite discrete types in any universes. -/
theorem katowice_general {X : Type u} {Y : Type v} [Infinite X] [Infinite Y]
    [TopologicalSpace X] [DiscreteTopology X]
    [TopologicalSpace Y] [DiscreteTopology Y] :
    Nonempty (StoneCechRemainder X ≃ₜ StoneCechRemainder Y) ↔
      Cardinal.lift.{v} #X = Cardinal.lift.{u} #Y := by
  constructor
  · rintro ⟨e⟩
    let h := (freeUltrafilterRemainder X).trans (e.trans (freeUltrafilterRemainder Y).symm)
    exact lift_cardinal_eq_of_repIso_of_core no_repIso_omegaOne
      (RepIso.ofOrderIso ((modFinClopens X).trans
        ((clopensPullback h.symm).trans (modFinClopens Y).symm)))
  · intro h
    obtain ⟨e⟩ := Cardinal.lift_mk_eq'.mp h
    exact ⟨remainderEquiv e⟩

/-- info: 'PaperOmegaStar.katowice' depends on axioms:
[propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms katowice

/-- info: 'PaperOmegaStar.katowice_cardinal' depends on axioms:
[propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms katowice_cardinal
/-- info: 'PaperOmegaStar.katowice_remainders' depends on axioms:
[propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms katowice_remainders
/-- info: 'PaperOmegaStar.katowice_general' depends on axioms:
[propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms katowice_general

end PaperOmegaStar
end
