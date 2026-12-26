/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedScottSupports
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Operators.Sum
import Mathlib.Topology.Sequences

/-!
# General properties of the marked Scott sums

Unions provide common lower bounds in the tower. A countable support at
the start of a directed family allows its supremum to be detected using
a sequence. Marked singleton supports are isolated, and when every
branch is marked the tower consists of finite supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology PiNat TopologicalSpace

namespace TopologyByExample.MarkedScottSum

open ScottTower (C centre term blank make endCode)

variable {A : Set C}

private theorem lift_shape {m n : ℕ} (hm : m ≤ n) (x : C) :
    ∃ y, support n y = support m x := by
  induction hm with
  | refl => exact ⟨x, rfl⟩
  | @step n _ ih =>
    obtain ⟨y, hy⟩ := ih
    refine ⟨endCode y, ?_⟩
    rw [← hy]
    ext a
    constructor
    · rintro ⟨_, rfl | ⟨i, rfl⟩, ha⟩
      · simpa [endCode] using ha
      have he : term i (endCode y) = y := by funext j; simp [term, endCode, blank]
      rwa [he] at ha
    exact fun ha ↦ ⟨y, .inl (by simp [endCode]), ha⟩

private theorem union_shape (n : ℕ) (x y : C) :
    ∃ z, support (n + 1) z = support n x ∪ support n y := by
  let w : ℕ → C := fun i ↦ if i = 0 then (fun j ↦ Nat.casesOn j true y) else blank
  let z := make x w
  have hc : centre z = x := by simp [z]
  have hy : term 0 z = y := by funext j; simp [term, z, w]
  have hx (i : ℕ) : term (i + 1) z = x := by funext j; simp [term, z, w, blank]
  refine ⟨z, ?_⟩
  ext a
  constructor
  · rintro ⟨_, rfl | ⟨i, rfl⟩, ha⟩
    · exact .inl (hc ▸ ha)
    cases i with
    | zero => exact .inr (hy ▸ ha)
    | succ i => exact .inl (hx i ▸ ha)
  rintro (ha | ha)
  · exact ⟨x, .inl hc.symm, ha⟩
  exact ⟨y, .inr ⟨0, hy.symm⟩, ha⟩

/-- Any two allowed supports have a common lower bound. -/
theorem common_lower (p q : Tower A) : ∃ r, r ≤ p ∧ r ≤ q := by
  obtain ⟨m, x, hx⟩ := p.shape
  obtain ⟨n, y, hy⟩ := q.shape
  obtain ⟨u, hu⟩ := lift_shape (le_max_left m n) x
  obtain ⟨v, hv⟩ := lift_shape (le_max_right m n) y
  obtain ⟨z, hz⟩ := union_shape (max m n) u v
  rw [hu, hv, hx, hy] at hz
  refine ⟨⟨p.val ∪ q.val, ⟨_, z, hz⟩, ?_⟩, le_iff.mpr subset_union_left,
    le_iff.mpr subset_union_right⟩
  intro a ha
  obtain ⟨i, hi⟩ := p.isolates a ha
  obtain ⟨j, hj⟩ := q.isolates a ha
  refine ⟨max i j, ?_⟩
  rintro b (hb | hb) hc
  · exact hi b hb (cylinder_anti _ (le_max_left _ _) hc)
  exact hj b hb (cylinder_anti _ (le_max_right _ _) hc)

private theorem atom_injective : Function.Injective (atom A) := by
  intro x y h
  have he : ({x} : Set C) = {y} := congrArg Tower.val h
  exact singleton_injective he

/-- The branches of the binary tree are uncountable. -/
theorem uncountable_branches : ¬ (univ : Set C).Countable := by
  intro h
  have : Countable C := countable_univ_iff.mp h
  obtain ⟨f, hf⟩ := exists_surjective_nat C
  obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
  have := congrFun hn n
  simp at this

/-- Every branch occurs as a singleton support. -/
theorem not_countable : ¬ Countable (Space A) := by
  intro h
  exact uncountable_branches (countable_univ_iff.mpr
    ((Sum.inl_injective.comp (atom_injective (A := A)) :
      Function.Injective (fun x ↦ (Sum.inl (atom A x) : Space A))).countable))

/-- Both summands have antisymmetric specialisation order. -/
theorem t0 : T0Space (Space A) := by
  have := SmythPowerdomain.t0Space (X := A)
  infer_instance

/-- Two distinct singleton supports have a common lower bound. -/
theorem not_t1 : ¬ T1Space (Space A) := by
  intro h
  let x : C := blank
  let y : C := fun _ ↦ true
  obtain ⟨r, hr, hr'⟩ := common_lower (atom A x) (atom A y)
  have eq {p : Tower A} (hp : r ≤ p) : r = p := by
    have hle : (Sum.inl r : Space A) ∈ closure {Sum.inl p} :=
      (spec.mpr hp).map continuous_inl
    rw [closure_singleton] at hle
    exact Sum.inl_injective hle
  exact Bool.false_ne_true (congrFun (atom_injective ((eq hr).symm.trans (eq hr'))) 0)

/-- Compactness would force a common lower bound for all singleton supports. -/
theorem not_compact : ¬ CompactSpace (Space A) := by
  intro h
  have hc : IsCompact (univ : Set (Tower A)) :=
    IsClosedEmbedding.inl.isCompact_preimage (isCompact_univ (X := Space A))
  have hd : Directed (· ⊇ ·) (Iic : Tower A → Set (Tower A)) := by
    intro p q
    obtain ⟨r, hp, hq⟩ := common_lower p q
    exact ⟨r, Iic_subset_Iic.mpr hp, Iic_subset_Iic.mpr hq⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    _ hd (fun q ↦ ⟨q, mem_Iic.mpr le_rfl⟩)
      (fun _ ↦ hc.of_isClosed_subset isClosed_Iic (subset_univ _))
      (fun _ ↦ isClosed_Iic)
  obtain ⟨n, x, hx⟩ := p.shape
  refine uncountable_branches ((countable_range fun i ↦ leaf n i x).mono fun a _ ↦ ?_)
  have ha : a ∈ p.val := le_iff.mp (mem_iInter.mp hp (atom A a)) (mem_singleton a)
  rw [← hx] at ha
  exact mem_support.mp ha

/-- With at least one mark both summands are nonempty. -/
theorem not_connected (hA : A.Nonempty) : ¬ PreconnectedSpace (Space A) := by
  obtain ⟨a, ha⟩ := hA
  have : Nonempty (SmythPowerdomain A) := ⟨singleton ⟨a, ha⟩⟩
  exact not_preconnectedSpace_sum

private theorem directed_sequence {D : Set (Tower A)} (hne : D.Nonempty)
    (hd : DirectedOn (· ≤ ·) D) {s : Tower A} (hs : IsLUB D s) :
    ∃ u : ℕ → Tower A, (∀ i, u i ∈ D) ∧ Monotone u ∧ IsLUB (range u) s := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨n, x, hx⟩ := p.shape
  have move (i : ℕ) (q : D) : ∃ r : D, q.val ≤ r.val ∧
      (leaf n i x ∉ s.val → leaf n i x ∉ r.val.val) := by
    by_cases h : leaf n i x ∈ s.val
    · exact ⟨q, le_rfl, fun hn ↦ (hn h).elim⟩
    have h' : ∃ t ∈ D, leaf n i x ∉ t.val := by
      by_contra! hh
      have hub : atom A (leaf n i x) ∈ upperBounds D :=
        fun t ht ↦ le_iff.mpr (singleton_subset_iff.mpr (hh t ht))
      exact h (le_iff.mp (hs.2 hub) (mem_singleton _))
    obtain ⟨t, ht, hmiss⟩ := h'
    obtain ⟨r, hr, hq, htr⟩ := hd _ q.property t ht
    exact ⟨⟨r, hr⟩, hq, fun _ hmem ↦ hmiss (le_iff.mp htr hmem)⟩
  choose f hf he using move
  let v : ℕ → D := Nat.rec ⟨p, hp⟩ f
  let u (i : ℕ) := (v i).val
  refine ⟨u, fun i ↦ (v i).property, monotone_nat_of_le_succ (fun i ↦ hf i (v i)), ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact hs.1 (v i).property
  intro q hq
  rw [le_iff]
  intro b hb
  have h0 : b ∈ p.val := le_iff.mp (hq (mem_range_self 0)) hb
  rw [← hx] at h0
  obtain ⟨i, rfl⟩ := mem_support.mp h0
  exact Classical.byContradiction fun h ↦ he i (v i) h (le_iff.mp (hq (mem_range_self (i + 1))) hb)

/-- Every directed supremum can be tested on a sequence from the directed set. -/
theorem sequential_tower : SequentialSpace (Tower A) := by
  refine ⟨fun S hS ↦ Topology.IsScott.isClosed_iff_isLowerSet_and_dirSupClosed.mpr ⟨?_, ?_⟩⟩
  · intro p q hp hq
    exact hS (x := fun _ ↦ p) (fun _ ↦ hq)
      (tendsto_const_nhds.mono_right (specLE_iff_specializes.mp (spec.mpr hp)).nhds_le_nhds)
  intro D hD hne hd s hs
  obtain ⟨u, hu, hm, hl⟩ := directed_sequence hne hd hs
  refine hS (fun i ↦ hD (hu i)) (tendsto_atTop_nhds.mpr ?_)
  intro U hsu ho
  obtain ⟨hup, hdir⟩ :=
    (Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)).mp ho
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ :=
    hdir trivial (range_nonempty _) hm.directed_le.directedOn_range hl hsu
  exact ⟨k, fun _ hi ↦ hup (hm hi) hk⟩

/-- The Smyth summand is first countable and the tower sequential. -/
theorem sequential : SequentialSpace (Space A) := by
  have := sequential_tower (A := A)
  have := SmythPowerdomain.firstCountableTopology (Y := A)
  infer_instance

/-- Marked singleton supports are open in the tower. -/
theorem open_atom {a : C} (ha : a ∈ A) : IsOpen ({atom A a} : Set (Tower A)) := by
  have he : ({atom A a} : Set (Tower A)) =
      {p : Tower A | ∀ b ∈ p.val, b ∈ cylinder a 0 → b = a} := by
    ext p
    constructor
    · rintro rfl b hb _
      exact hb
    intro h
    refine Tower.ext (Subset.antisymm (fun b hb ↦ h b hb (by simp)) ?_)
    obtain ⟨n, x, hx⟩ := p.shape
    have hb : leaf n 0 x ∈ p.val := hx ▸ mem_support.mpr ⟨0, rfl⟩
    exact singleton_subset_iff.mpr (h _ hb (by simp) ▸ hb)
  rw [he]
  exact isOpen_isolate ha 0

/-- Uncountably many marks give uncountably many disjoint open singletons. -/
theorem not_ccc (hA : ¬ A.Countable) :
    ¬ (∀ S : Set (Set (Space A)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  let U (a : C) : Set (Space A) := {Sum.inl (atom A a)}
  have hi : Function.Injective U := fun _ _ he ↦
    atom_injective (Sum.inl_injective (singleton_injective he))
  intro h
  apply hA
  apply countable_of_injective_of_countable_image hi.injOn
  refine h (U '' A) ?_ ?_
  · rintro _ ⟨a, ha, rfl⟩
    exact ⟨by simpa only [U, image_singleton] using
      (isOpenMap_inl (Y := SmythPowerdomain A) _ (open_atom ha)), singleton_nonempty _⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hne
  exact disjoint_left.mpr fun z hza hzb ↦ hne (by
    have h : (Sum.inl (atom A a) : Space A) = Sum.inl (atom A b) := Eq.trans (Eq.symm hza) hzb
    exact congrArg (fun t : Space A ↦ ({t} : Set (Space A))) h)

private theorem all_finite (p : Tower univ) : p.val.Finite := by
  choose k hk using fun a ↦ p.isolates a (mem_univ _)
  obtain ⟨t, ht⟩ := p.isClosed.isCompact.elim_finite_subcover
    (fun a ↦ cylinder a (k a)) (fun a ↦ isOpen_cylinder _ _ _)
    (fun a _ ↦ mem_iUnion.mpr ⟨a, self_mem_cylinder _ _⟩)
  refine t.finite_toSet.subset fun b hb ↦ ?_
  obtain ⟨a, ha, hba⟩ := mem_iUnion₂.mp (ht hb)
  exact (hk a b hb hba).symm ▸ ha

/-- With all branches marked, the finite principal upper sets obstruct Lindelöfness. -/
theorem not_lindelof_all (hA : A = univ) : ¬ LindelofSpace (Space A) := by
  subst A
  intro h
  have : LindelofSpace (Tower univ) :=
    (IsClosedEmbedding.inl (Y := SmythPowerdomain (univ : Set C))).LindelofSpace
  let U (p : Tower univ) := {q : Tower univ | Disjoint q.val p.valᶜ}
  have ho (p) : IsOpen (U p) :=
    isOpen_disjoint fun q ↦ ((all_finite q).inter_of_left _).isCompact
  obtain ⟨t, ht, hcov⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun p _ ↦ mem_iUnion.mpr ⟨p, disjoint_compl_right⟩)
  apply uncountable_branches
  refine (ht.biUnion fun p _ ↦ (all_finite p).countable).mono fun a _ ↦ ?_
  obtain ⟨p, hp, ha⟩ := mem_iUnion₂.mp (hcov (mem_univ (atom univ a)))
  exact mem_iUnion₂.mpr ⟨p, hp, notMem_compl_iff.mp fun hn ↦
    disjoint_left.mp ha (mem_singleton a) hn⟩

/-- Only the tower remains when there are no marks. -/
theorem ultraconnected_empty (hA : A = ∅) : UltraconnectedSpace (Space A) := by
  subst A
  have he (q : SmythPowerdomain (∅ : Set C)) : False := by
    obtain ⟨a, _⟩ := q.nonempty
    exact a.property
  constructor
  rintro (p | p) (q | q)
  · obtain ⟨r, hr, hr'⟩ := common_lower p q
    exact ⟨Sum.inl r, (spec.mpr hr).map continuous_inl, (spec.mpr hr').map continuous_inl⟩
  · exact (he q).elim
  · exact (he p).elim
  exact (he p).elim

end TopologyByExample.MarkedScottSum
