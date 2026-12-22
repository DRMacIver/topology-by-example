/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondLadders
import TopologyByExample.Theorems.DeLaVega.Traces

/-!
# Rows of a Cantor cube under the continuum hypothesis

A column is a subset of the first uncountable ordinal. A requirement prescribes
a bit on all columns with a common initial segment. Under CH we can realize all
consistent finite conditions, while ensuring that each countable family of
conditions is decided on all but countably many rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal
open scoped Ordinal

namespace TopologyByExample.WideLindelof

open OrdinalCombinatorics

/-- The countable ordinals. -/
abbrev I := OmegaOne

/-- The columns of the cube. -/
abbrev Column := Set I

/-- A point of the cube. -/
abbrev Row := Column → Bool

/-- A requirement gives the bit on a specified cone of columns. -/
structure Rule where
  /-- Height of the cone. -/
  ht : I
  /-- A countable initial segment. -/
  stem : {s : Set I // s.Countable}
  /-- The bit prescribed. -/
  bit : Bool

/-- The cone to which a requirement applies. -/
def Rule.cone (r : Rule) : Set Column := {z | z ∩ Iio r.ht = r.stem.val}

/-- The requirement prescribing a bit on the cone around a given column. -/
def rule (a : I) (x : Column) (b : Bool) : Rule :=
  ⟨a, ⟨x ∩ Iio a, (to_countable (Iio a)).mono inter_subset_right⟩, b⟩

/-- A finite list of requirements. -/
abbrev Condition := Finset Rule

/-- The row obeys each of the given requirements. -/
def Realizes (y : Row) (p : Condition) : Prop :=
  ∀ r ∈ p, ∀ z ∈ r.cone, y z = r.bit

/-- A row either realizes one of the conditions or obeys requirements
incompatible with all of them. -/
def Decides (y : Row) (Q : Set Condition) : Prop :=
  (∃ q ∈ Q, Realizes y q) ∨
    ∃ p, Realizes y p ∧ ∀ q ∈ Q, ∀ z, Realizes z p → ¬Realizes z q

/-- A countable family of finite conditions. -/
abbrev Request := {Q : Set Condition // Q.Countable}

/-- A consistent finite condition. -/
abbrev Seed := {p : Condition // ∃ y, Realizes y p}

private theorem decide_one (p : Seed) (Q : Set Condition) :
    ∃ q : Seed, p.val ⊆ q.val ∧ ∀ y, Realizes y q.val → Decides y Q := by
  classical
  by_cases h : ∃ t ∈ Q, ∃ y, Realizes y p.val ∧ Realizes y t
  · obtain ⟨t, ht, y, hp, hy⟩ := h
    have hr : Realizes y (p.val ∪ t) := by
      intro r h
      exact (Finset.mem_union.mp h).elim (hp r) (hy r)
    exact ⟨⟨_, y, hr⟩, Finset.subset_union_left, fun _ hz ↦
      Or.inl ⟨t, ht, fun r h ↦ hz r (Finset.mem_union_right _ h)⟩⟩
  exact ⟨p, Finset.Subset.refl _, fun y hy ↦ Or.inr
    ⟨p.val, hy, fun q hq z hz h' ↦ h ⟨q, hq, z, hz, h'⟩⟩⟩

private theorem realize_chain {p : ℕ → Seed} (hp : ∀ m n, m ≤ n → (p m).val ⊆ (p n).val) :
    ∃ y, ∀ n, Realizes y (p n).val := by
  classical
  let y : Row := fun z ↦ decide (∃ n, ∃ r ∈ (p n).val, z ∈ r.cone ∧ r.bit = true)
  refine ⟨y, fun n r hr z hz ↦ ?_⟩
  apply Bool.eq_iff_iff.mpr
  simp only [y, decide_eq_true_eq]
  constructor
  · rintro ⟨m, s, hs, hz', he⟩
    obtain ⟨w, hw⟩ := (p (max n m)).property
    exact ((hw r (hp n _ (le_max_left _ _) hr) z hz).symm.trans
      (hw s (hp m _ (le_max_right _ _) hs) z hz')).trans he
  exact fun he ↦ ⟨n, r, hr, hz, he⟩

private theorem decide_many (p : Seed) {T : Set Request} (ht : T.Countable) :
    ∃ y, Realizes y p.val ∧ ∀ Q ∈ T, Decides y Q.val := by
  classical
  let _ : Nonempty Request := ⟨⟨∅, countable_empty⟩⟩
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp ht
  choose step hs hd using fun n q ↦ decide_one q (e n).val
  let f : ℕ → Seed := Nat.rec (motive := fun _ ↦ Seed) p step
  have hm : Monotone fun n ↦ (f n).val :=
    monotone_nat_of_le_succ fun n ↦ hs n (f n)
  obtain ⟨y, hy⟩ := realize_chain (p := f) (fun _ _ h ↦ hm h)
  refine ⟨y, hy 0, fun Q hQ ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he hQ
  exact hd n (f n) y (hy (n + 1))

open OpenProblems.Solutions.TbeOp0080 in
private theorem countable_sets {α : Type} (h : #α ≤ 𝔠) :
    #{s : Set α // s.Countable} ≤ 𝔠 := by
  have hc := mk_countable_subsets_le (D := (Set.univ : Set α)) (by rwa [mk_univ])
  refine le_trans ?_ hc
  refine mk_le_of_injective (f := fun s ↦ ⟨s.val, subset_univ _, s.property⟩) ?_
  exact fun _ _ he ↦ Subtype.ext
    (congrArg (fun z : {s : Set α // s ⊆ Set.univ ∧ s.Countable} ↦ z.val) he)

/-- The cardinality of the index set. -/
theorem mk_index : #I = ℵ₁ := by
  simpa only [I, OmegaOne, Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0

open OpenProblems.Solutions.TbeOp0080 in
private theorem mk_conditions : #Condition ≤ 𝔠 := by
  apply mk_finset_le_continuum
  let f (r : Rule) := (r.ht, r.stem, r.bit)
  have hf : Function.Injective f := by
    rintro ⟨_, _, _⟩ ⟨_, _, _⟩ he
    simpa [f] using he
  apply (mk_le_of_injective hf).trans
  rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id]
  have hi : #I ≤ 𝔠 := mk_index.le.trans (aleph_one_le_iff.mpr aleph0_lt_continuum)
  have hb : #Bool ≤ 𝔠 := (mk_le_aleph0 (α := Bool)).trans aleph0_le_continuum
  exact (mul_le_mul' hi ((mul_le_mul' (countable_sets hi) hb).trans_eq
    continuum_mul_self)).trans_eq continuum_mul_self

/-- Rows realizing every consistent finite condition, with countably many exceptions
to each request. -/
structure Matrix where
  /-- A row for each countable ordinal. -/
  row : I → Row
  /-- Every consistent finite condition occurs. -/
  seed : ∀ p : Seed, ∃ i, Realizes (row i) p.val
  /-- Every countable request is decided at all sufficiently late rows. -/
  decides : ∀ Q : Request, ∃ a : I, ∀ i > a, Decides (row i) Q.val

/-- The continuum hypothesis permits all the requirements to be listed by the rows. -/
theorem exists_matrix (ch : continuum.{0} = ℵ₁) : Nonempty Matrix := by
  classical
  have hc : #Condition ≤ #I := mk_conditions.trans_eq (ch.trans mk_index.symm)
  have hq : #Request ≤ #I := (countable_sets mk_conditions).trans_eq (ch.trans mk_index.symm)
  have hp : #Seed ≤ #I := (mk_le_of_injective (Subtype.val_injective (p :=
    fun p : Condition ↦ ∃ y, Realizes y p))).trans hc
  obtain ⟨s⟩ := hp
  obtain ⟨q⟩ := hq
  let _ : Nonempty Seed := ⟨⟨∅, fun _ ↦ false, by simp [Realizes]⟩⟩
  let base := Function.invFun s
  have hb : Function.Surjective base := Function.invFun_surjective s.injective
  choose y hy hd using fun i : I ↦ decide_many (base i)
    ((to_countable (Iio i)).preimage q.injective)
  refine ⟨y, ?_, fun Q ↦ ⟨q Q, fun i hi ↦ hd i Q hi⟩⟩
  intro p
  obtain ⟨i, rfl⟩ := hb p
  exact ⟨i, hy i⟩

end TopologyByExample.WideLindelof
