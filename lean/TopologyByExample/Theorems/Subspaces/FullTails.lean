/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.PureTails
public import TopologyByExample.Theorems.SparseTwin044
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Order.Preorder.Finite

/-!
# Full tails on an uncountable discrete space

In the countable power of a one-point compactification, consider any
subspace containing all pure tails and omitting the constant point at
infinity. If the discrete space is uncountable then the subspace fails
both normality and countable metacompactness.

For each length, an open expansion of the corresponding closed level
imposes only finitely many exclusions on the preceding coordinates of
a constant tail. We discard countably many labels to make all expansions
dense on the remaining product of discrete spaces. Baire's theorem then
gives a point in every expansion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped OnePoint

namespace TopologyByExample.Subspaces.PureTails

/-- All sequences with a finite initial string of points at infinity
followed entirely by labels from `A`. -/
def full (A : Type*) : Set (ℕ → OnePoint A) :=
  {x | ∃ (j : ℕ) (p : ℕ → A), x = point j p}

variable {A : Type*}

private theorem mem_full (j : ℕ) (p : ℕ → A) : point j p ∈ full A :=
  ⟨j, p, rfl⟩

private theorem full_omits : (fun _ ↦ ∞) ∉ full A := by
  rintro ⟨j, p, h⟩
  have he := congrFun h j
  rw [point, ite_eq_right (lt_irrefl j)] at he
  exact OnePoint.infty_ne_coe _ he

-- First fix a finite size on an uncountable set. Choose a largest
-- common finite subset R still attained uncountably often. Each extra
-- label then occurs in only countably many of the retained sets.
private theorem common_subset [Uncountable A] (L : A → Finset A) :
    ∃ R : Finset A, ∀ H C : Set A, H.Countable → C.Countable →
      (∀ c ∈ C, c ∉ R) → ∃ a ∉ H, ∀ c ∈ C, c ∉ L a := by
  classical
  have ex : ∃ n : ℕ, ¬{a | (L a).card = n}.Countable := by
    by_contra! h
    exact not_countable_univ ((countable_iUnion h).mono fun a _ ↦
      mem_iUnion.mpr ⟨(L a).card, rfl⟩)
  obtain ⟨n, hn⟩ := ex
  let S (R : Finset A) := {a | (L a).card = n ∧ R ⊆ L a}
  let T := {R | ¬(S R).Countable}
  have hT : T.Nonempty := by
    refine ⟨∅, ?_⟩
    intro h
    apply hn
    refine Set.Countable.mono ?_ (show (S ∅).Countable from h)
    intro a ha
    exact ⟨ha, Finset.empty_subset _⟩
  have hfin : (Finset.card '' T).Finite := by
    refine (finite_Iic n).subset ?_
    rintro _ ⟨R, hr, rfl⟩
    have hne : (S R).Nonempty := by
      by_contra h
      exact hr ((not_nonempty_iff_eq_empty.mp h).symm ▸ countable_empty)
    obtain ⟨a, ha, hR⟩ := hne
    exact (Finset.card_le_card hR).trans ha.le
  obtain ⟨R, hr, hmax⟩ := hfin.exists_maximalFor' Finset.card T hT
  refine ⟨R, fun H C hH hC hCR ↦ ?_⟩
  have he (c) (hc : c ∈ C) : (S (insert c R)).Countable := by
    by_contra hbad
    have hlt : R.card < (insert c R).card := by
      rw [Finset.card_insert_of_notMem (hCR _ hc)]
      exact Nat.lt_succ_self _
    exact hlt.not_ge (hmax hbad hlt.le)
  have hsmall := hH.union (hC.biUnion he)
  obtain ⟨a, ha, hmiss⟩ := not_subset.mp (show ¬S R ⊆ H ∪ ⋃ c ∈ C, S (insert c R) from
    fun h ↦ hr (hsmall.mono h))
  refine ⟨a, fun h ↦ hmiss (.inl h), fun c hc hca ↦ ?_⟩
  exact hmiss (.inr (mem_iUnion₂.mpr ⟨c, hc, ha.1, Finset.insert_subset hca ha.2⟩))

variable [TopologicalSpace A] [DiscreteTopology A]

-- Only the finitely many blank coordinates constrain the labels chosen
-- before the start of this constant tail.
private theorem exclusions {n : ℕ} {a : A} {U : Set (ℕ → OnePoint A)} (hu : IsOpen U)
    (ha : point n (fun _ ↦ a) ∈ U) :
    ∃ L : Finset A, ∀ p : ℕ → A, (∀ i < n, p i ∉ L) →
      (fun i ↦ if i < n then (p i : OnePoint A) else (a : OnePoint A)) ∈ U := by
  classical
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp hu _ ha
  let E (i) := ((↑) ⁻¹' V i : Set A)ᶜ
  have he (i) (hi : i ∈ (I : Set ℕ) ∩ Iio n) : (E i).Finite := by
    obtain ⟨ho, h⟩ := hv i hi.1
    rw [point, ite_eq_left (show i < n from hi.2)] at h
    exact ((OnePoint.isOpen_iff_of_mem h).mp ho).2.finite_of_discrete
  have hf := (I.finite_toSet.inter_of_left (Iio n)).biUnion he
  refine ⟨hf.toFinset, fun p hp ↦ hsub fun i hi ↦ ?_⟩
  by_cases hin : i < n
  · rw [ite_eq_left hin]
    exact of_not_not fun h ↦ hp i hin (hf.mem_toFinset.mpr (mem_iUnion₂.mpr
      ⟨i, ⟨hi, hin⟩, h⟩))
  · rw [ite_eq_right hin]
    simpa only [point, ite_eq_right hin] using (hv i hi).2

-- All constant tails of height n belong to U. After discarding the
-- exceptional labels one can prescribe the initial n entries and
-- complete the point in U by a single remaining label.
private theorem extend_labels [Uncountable A] {U : Set (ℕ → OnePoint A)} {n : ℕ}
    (hu : IsOpen U) (ht : ∀ a, point n (fun _ ↦ a) ∈ U) :
    ∃ R : Finset A, ∀ H : Set A, H.Countable → (R : Set A) ⊆ H →
      ∀ p : ℕ → ↥Hᶜ, ∃ q : ℕ → ↥Hᶜ, (∀ i < n, q i = p i) ∧
        (fun i ↦ (q i).val : ℕ → OnePoint A) ∈ U := by
  choose L hL using fun a ↦ exclusions hu (ht a)
  obtain ⟨R, hR⟩ := common_subset L
  refine ⟨R, fun H hH hsub p ↦ ?_⟩
  let f (i) := (p i).val
  have hdisj : ∀ c ∈ range f, c ∉ R := by
    rintro _ ⟨i, rfl⟩ h
    exact (p i).property (hsub h)
  obtain ⟨a, ha, hf⟩ := hR H _ hH (countable_range f) hdisj
  let q (i) : ↥Hᶜ := if i < n then p i else ⟨a, ha⟩
  refine ⟨q, fun i hi ↦ ite_eq_left hi, ?_⟩
  have he : (fun i ↦ (q i).val : ℕ → OnePoint A) =
      fun i ↦ if i < n then (f i : OnePoint A) else (a : OnePoint A) := by
    funext i
    by_cases hi : i < n
    · rw [show q i = p i from ite_eq_left hi, ite_eq_left hi]
    · rw [show q i = ⟨a, ha⟩ from ite_eq_right hi, ite_eq_right hi]
  rw [he]
  exact hL a f (fun i _ ↦ hf _ (mem_range_self i))

omit [TopologicalSpace A] [DiscreteTopology A] in
private theorem outside [Uncountable A] {H : Set A} (hH : H.Countable) : ∃ a, a ∉ H :=
  not_forall.mp fun h ↦ not_countable_univ (hH.mono fun a _ ↦ h a)

private theorem common [Uncountable A] {G : ℕ → Set (ℕ → OnePoint A)}
    (ho : ∀ n, IsOpen (G n))
    (hg : ∀ n a m, m ≤ n → point n (fun _ ↦ a) ∈ G m) :
    ∃ p : ℕ → A, ∀ n, point 0 p ∈ G n := by
  let U (n) := ⋂ m ∈ Iic n, G m
  have hu (n) : IsOpen (U n) := (finite_Iic n).isOpen_biInter fun m _ ↦ ho m
  have ht (n a) : point n (fun _ ↦ a) ∈ U n := mem_iInter₂.mpr (hg n a)
  choose R hR using fun n ↦ extend_labels (hu n) (ht n)
  let H := ⋃ n, (R n : Set A)
  have hH : H.Countable := countable_iUnion fun n ↦ (R n).countable_toSet
  obtain ⟨a, ha⟩ := outside hH
  have : Nonempty ↥Hᶜ := ⟨a, ha⟩
  let e (p : ℕ → ↥Hᶜ) (i : ℕ) : OnePoint A := ↑(p i).val
  have hc : Continuous e := continuous_pi fun i ↦
    OnePoint.continuous_coe.comp (continuous_subtypeVal.comp (continuous_apply i))
  have hd (n) : Dense (e ⁻¹' G n) := by
    intro p
    refine mem_closure_iff.mpr fun V hv hp ↦ ?_
    obtain ⟨I, v, hv', hsub⟩ := isOpen_pi_iff.mp hv _ hp
    let m := max n (I.sup id + 1)
    obtain ⟨q, hq, hqu⟩ := hR m H hH (subset_iUnion (fun j ↦ (R j : Set A)) m) p
    refine ⟨q, hsub fun i hi ↦ ?_, mem_iInter₂.mp hqu n (show n ≤ m from le_max_left _ _)⟩
    have him : i < m := (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)).trans_le
      (le_max_right _ _)
    rw [hq i him]
    exact (hv' i hi).2
  obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen_nat (fun n ↦ (ho n).preimage hc) hd).nonempty
  refine ⟨fun i ↦ (p i).val, fun n ↦ ?_⟩
  have he : point 0 (fun i ↦ (p i).val) = e p :=
    funext fun i ↦ ite_eq_right (Nat.not_lt_zero i)
  rw [he]
  exact mem_iInter.mp hp n

/-- In the punctured countable power of the one-point compactification
of an uncountable discrete space, every subspace containing all pure
tails fails countable metacompactness. -/
theorem not_countablyMetacompactSpace_of_full_subset [Uncountable A]
    {Y : Set (ℕ → OnePoint A)} (hY : full A ⊆ Y) (hmiss : (fun _ ↦ ∞) ∉ Y) :
    ¬CountablyMetacompactSpace ↥Y := by
  intro h
  let F (n : ℕ) := {x : Y | ∀ i ∈ Iio n, x.val i = ∞}
  have hc (n) : IsClosed (F n) := by
    simp only [F, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have ha : Antitone F := fun _ _ h _ hx i hi ↦ hx i (lt_of_lt_of_le hi h)
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have eq : x.val = fun _ ↦ ∞ :=
      funext fun i ↦ mem_iInter.mp hx (i + 1) i (Nat.lt_succ_self _)
    exact hmiss (eq ▸ x.property)
  obtain ⟨V, hv, hV, hempty⟩ := exists_open_supersets_of_countablyMetacompactSpace F hc ha he
  choose G ho hG using fun n ↦ IsEmbedding.subtypeVal.isOpen_iff.mp (hv n)
  have hg (n a m) (hm : m ≤ n) : point n (fun _ ↦ a) ∈ G m := by
    let x : Y := ⟨_, hY (mem_full n (fun _ ↦ a))⟩
    have hx : x ∈ F m := fun i hi ↦ ite_eq_left (lt_of_lt_of_le hi hm)
    exact (hG m).symm.subset (hV m hx)
  obtain ⟨p, hp⟩ := common ho hg
  let x : Y := ⟨_, hY (mem_full 0 p)⟩
  exact notMem_empty x (hempty.subset (mem_iInter.mpr fun n ↦ (hG n).subset (hp n)))

/-- Full tails on uncountably many discrete labels are not countably metacompact. -/
theorem not_countablyMetacompactSpace_full (A : Type*) [TopologicalSpace A]
    [DiscreteTopology A] [Uncountable A] : ¬CountablyMetacompactSpace ↥(full A) :=
  not_countablyMetacompactSpace_of_full_subset (Subset.refl _) full_omits

/-- In the punctured product even allowing arbitrary extra points
besides the pure tails cannot restore normality. -/
theorem not_normalSpace_of_full_subset [Uncountable A]
    {Y : Set (ℕ → OnePoint A)} (hY : full A ⊆ Y) (hmiss : (fun _ ↦ ∞) ∉ Y) :
    ¬NormalSpace ↥Y := by
  refine not_normalSpace_of_prefixes (X := fun _ ↦ A) (B := fun _ ↦ univ)
    hmiss ?_ ?_ ?_
  · exact fun p _ _ ↦ ⟨p, hY (mem_full _ _), fun _ _ ↦ rfl⟩
  · intro S hS
    choose p hp using fun i ↦ outside (hS i)
    exact ⟨p, hY (mem_full _ _), fun i ↦ ⟨mem_univ _, hp i⟩⟩
  · obtain ⟨a⟩ := (inferInstance : Nonempty A)
    exact fun k ↦ ⟨k, le_rfl, fun _ ↦ a, hY (mem_full _ _), fun _ _ ↦ mem_univ _⟩

/-- The full space of pure tails on an uncountable discrete space is nonnormal. -/
theorem not_normalSpace_full (A : Type*) [TopologicalSpace A] [DiscreteTopology A]
    [Uncountable A] : ¬NormalSpace ↥(full A) :=
  not_normalSpace_of_full_subset (Subset.refl _) full_omits

omit [TopologicalSpace A] [DiscreteTopology A] in
private theorem full_subset : full A ⊆ ({fun _ ↦ ∞}ᶜ : Set (ℕ → OnePoint A)) := by
  rintro x hx he
  exact full_omits ((show x = fun _ ↦ ∞ from he) ▸ hx)

/-- Deleting the constant point at infinity from the countable power
of the one-point compactification of an uncountable discrete space
destroys countable metacompactness. -/
theorem not_countablyMetacompactSpace_punctured (A : Type*) [TopologicalSpace A]
    [DiscreteTopology A] [Uncountable A] :
    ¬CountablyMetacompactSpace ({fun _ ↦ ∞}ᶜ : Set (ℕ → OnePoint A)) :=
  not_countablyMetacompactSpace_of_full_subset full_subset (fun h ↦ h rfl)

/-- The punctured countable power is nonnormal for any uncountable
discrete space of labels. -/
theorem not_normalSpace_punctured (A : Type*) [TopologicalSpace A] [DiscreteTopology A]
    [Uncountable A] : ¬NormalSpace ({fun _ ↦ ∞}ᶜ : Set (ℕ → OnePoint A)) :=
  not_normalSpace_of_full_subset full_subset (fun h ↦ h rfl)

end TopologyByExample.Subspaces.PureTails
