/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.OscillationProduct.Oscillations
public import TopologyByExample.OpenProblems.Resolved.OscillationProduct.ShiftedTails

/-!
# Finite tests on the shifted tails

We separate the tests for a finite tuple of points into two parts at a reflection
ordinal. Lower coordinates of the points are unchanged when we move all cutoffs
down to the ordinal. Tests at upper coordinates give a matrix of trace counts.
The uniform Kronecker theorem then supplies a bound for hitting all those tests
from any set of initial positions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.OscillationProduct

open TopologicalSpace

open Order Solutions.MooreLSpace Solutions.Shani

/-- Basic open sets, allowing an unconstrained coordinate. -/
abbrev Patch := ↥(insert univ (countableBasis Circle))

instance : Countable Patch :=
  ((countable_countableBasis Circle).insert _).to_subtype

theorem open_patch (U : Patch) : IsOpen U.val := by
  rcases U.property with h | h
  · exact h.symm ▸ isOpen_univ
  exact isOpen_of_mem_countableBasis h

variable {n k : ℕ} {d : Circle}

/-- A condition that can be witnessed by finitely many coordinate tests whenever
the ordinal exceeds all their indices. -/
def LocalTest (P : Ω → (Fin n → Side d) → Prop) : Prop :=
  ∀ x : Fin n → Side d, ∃ (S : Finset Ω) (W : Ω → Fin n → Patch),
    (∀ ξ ∈ S, ∀ j, (x j).val ξ ∈ (W ξ j).val) ∧
    ∀ η, (∀ ξ ∈ S, ξ < η) → ∀ y, (∀ ξ ∈ S, ∀ j, (y j).val ξ ∈ (W ξ j).val) → P η y

private def Bound (a : Tup k) (U : Fin k → Fin n → Patch)
    (D : Fin k → Fin n → ℕ) (N : ℕ) : Prop :=
  ∀ t : Fin k → ℕ, ∃ m : Fin (N + 1), ∀ i j,
    (t i + (D i j + 1) + (m : ℕ)) • z (a i) ∈ (U i j).val

private theorem kronecker (a : Tup k) (ha : Injective a) (U : Fin k → Fin n → Patch)
    (D : Fin k → Fin n → ℕ) (h : ∀ i j, d + (D i j + 1) • z (a i) ∈ (U i j).val) :
    ∃ N, Bound a U D N := by
  let W := ⋂ i, ⋂ j, {u : Fin k → Circle | u i + (D i j + 1) • z (a i) ∈ (U i j).val}
  have ho : IsOpen W := isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun j ↦
    (open_patch (U i j)).preimage ((continuous_apply i).add continuous_const)
  have hn : W.Nonempty := ⟨fun _ ↦ d, mem_iInter.mpr fun i ↦ mem_iInter.mpr (h i)⟩
  obtain ⟨N, hN⟩ := uniformKronecker k (z ∘ a) (independent.comp a ha) W ho hn
  refine ⟨N, fun t ↦ ?_⟩
  obtain ⟨m, hm, hw⟩ := hN (fun i ↦ t i • z (a i))
  refine ⟨⟨m, Nat.lt_succ_iff.mpr hm⟩, fun i j ↦ ?_⟩
  have hmem := mem_iInter.mp (mem_iInter.mp hw i) j
  change t i • z (a i) + m • z (a i) + (D i j + 1) • z (a i) ∈ (U i j).val at hmem
  rw [Nat.add_right_comm, add_smul, add_smul]
  exact hmem

private structure Tests (n : ℕ) (r : Ω) where
  root : Finset (↥(Iic r) × (Fin n → Patch))
  size : ℕ
  upper : Fin size → Fin n → Patch
  offsets : Fin size → Fin n → ℕ
  steps : ℕ

private instance (r : Ω) : Countable (Tests n r) := by
  have : Countable ↥(Iic r) := (OmegaOne.countable_Iic r).to_subtype
  let f : Tests n r → Σ k : ℕ, Finset (↥(Iic r) × (Fin n → Patch)) ×
      (Fin k → Fin n → Patch) × (Fin k → Fin n → ℕ) × ℕ :=
    fun p ↦ ⟨p.size, p.root, p.upper, p.offsets, p.steps⟩
  have hf : Injective f := by
    rintro ⟨_, _, _, _, _⟩ ⟨_, _, _, _, _⟩ h
    simp only [f, Sigma.mk.injEq] at h
    obtain ⟨rfl, h⟩ := h
    simp only [heq_eq_eq, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl, rfl, rfl⟩ := h
    rfl
  exact hf.countable

variable {r : Ω}

private def Root (p : Tests n r) (x : Fin n → Side d) : Prop :=
  ∀ q ∈ p.root, ∀ j, (x j).val q.1.val ∈ (q.2 j).val

private def Left (P : Ω → (Fin n → Side d) → Prop) (r : Ω) (p : Tests n r) :
    Set (Tup p.size) :=
  {a | Bound a p.upper p.offsets p.steps ∧ ∀ η, r < η → (∀ i, a i < η) →
    ∀ y, Root p y → (∀ i j, (y j).val (a i) ∈ (p.upper i j).val) → P η y}

private def Right (P : Ω → (Fin n → Side d) → Prop) (r : Ω) (p : Tests n r) :
    Set (Tup (n + 1)) :=
  {b | r < b 0 ∧ ∃ x, ¬P (b 0) x ∧ Root p x ∧ ∀ j, ∃ γ, b 0 ≤ γ ∧
    (x j).val = row d γ (b j.succ)}

private theorem contradiction_of_match {P : Ω → (Fin n → Side d) → Prop} {δ : Ω}
    {p : Tests n r} (hm : Matches e lowerTrace δ (Left P r p) (Right P r p))
    {a : Tup p.size} (ha : a ∈ Left P r p) (haa : Above δ a)
    {b : Tup (n + 1)} (hb : b ∈ Right P r p) (hbb : Above δ b)
    (hd : ∀ i j, p.offsets i j = count e lowerTrace δ a b i j.succ) : False := by
  obtain ⟨a', ⟨hbound, htest⟩, b', hright, hlt, t, hosc⟩ := hm a ha haa b hb hbb p.steps
  obtain ⟨m, hm⟩ := hbound t
  obtain ⟨hr, x, hbad, hroot, hrow⟩ := hright m
  apply hbad
  refine htest _ hr (fun i ↦ hlt i m 0) x hroot fun i j ↦ ?_
  obtain ⟨γ, hγ, he⟩ := hrow j
  rw [he, row, ite_eq_left ((hlt i m 0).trans_le hγ), hosc, ← hd]
  exact hm i j

private theorem reflection {P : Ω → (Fin n → Side d) → Prop} (h : LocalTest P)
    {δ : Ω} (hδ : IsSuccLimit δ)
    (hm : ∀ r < δ, ∀ p, Matches e lowerTrace δ (Left P r p) (Right P r p))
    (x : Fin n → Side d) (hx : ∀ j, High δ (x j)) : P δ x := by
  classical
  by_contra hbad
  choose γ β hγ hβ he using hx
  let b : Tup (n + 1) := Fin.cons δ β
  have hbb : Above δ b := by
    intro j
    cases j using Fin.cases with
    | zero => exact le_rfl
    | succ i => simpa only [b, Fin.cons_succ] using (hγ i).trans (hβ i)
  let y := fun j ↦ pt d δ (β j) hδ.bot_lt ((hγ j).trans (hβ j))
  obtain ⟨S, W, hy, htest⟩ := h y
  let R := S.filter fun ξ ↦ ξ < δ
  let T := S.filter fun ξ ↦ δ ≤ ξ
  obtain ⟨r, hr, hR⟩ := exists_gt_of_finite hδ R.finite_toSet
    (fun ξ hξ ↦ (Finset.mem_filter.mp hξ).2)
  let root : Finset (↥(Iic r) × (Fin n → Patch)) :=
    R.attach.image fun ξ ↦ (⟨ξ.val, (hR _ ξ.property).le⟩, W ξ.val)
  let a : Tup T.card := T.orderEmbOfFin rfl
  have ha : ∀ i, a i ∈ T := fun i ↦ T.orderEmbOfFin_mem rfl i
  have haa : Above δ a := fun i ↦ (Finset.mem_filter.mp (ha i)).2
  let U := W ∘ a
  let D := fun i j ↦ count e lowerTrace δ a b i (Fin.succ j)
  have hu (i) (j : Fin n) : d + (D i j + 1) • z (a i) ∈ (U i j).val := by
    have hmem := hy (a i) (Finset.mem_filter.mp (ha i)).1 j
    simpa only [y, pt, row, ite_eq_right (haa i).not_gt, U, comp_apply, D, count, b,
      Fin.cons_succ] using hmem
  obtain ⟨N, hN⟩ := kronecker a (T.orderEmbOfFin rfl).injective U D hu
  let p : Tests n r := ⟨root, T.card, U, D, N⟩
  refine contradiction_of_match (hm r hr p) (a := a) ⟨hN, ?_⟩ haa (b := b)
    ⟨hr, x, hbad, ?_, ?_⟩ hbb (fun _ _ ↦ rfl)
  · intro η hrη haη w hw hw'
    have ht (ξ) (hξ : ξ ∈ S) : ξ < η ∧ ∀ j, (w j).val ξ ∈ (W ξ j).val := by
      rcases lt_or_ge ξ δ with h | h
      · have hmR : ξ ∈ R := Finset.mem_filter.mpr ⟨hξ, h⟩
        exact ⟨(hR _ hmR).trans hrη,
          hw _ (Finset.mem_image_of_mem _ (R.mem_attach ⟨ξ, hmR⟩))⟩
      have hmT : ξ ∈ T := Finset.mem_filter.mpr ⟨hξ, h⟩
      obtain ⟨i, rfl⟩ : ∃ i, a i = ξ := by
        change ξ ∈ range (T.orderEmbOfFin rfl)
        rwa [Finset.range_orderEmbOfFin]
      exact ⟨haη i, hw' i⟩
    exact htest η (fun ξ hξ ↦ (ht ξ hξ).1) w (fun ξ hξ ↦ (ht ξ hξ).2)
  · intro q hq j
    obtain ⟨ξ, -, rfl⟩ := Finset.mem_image.mp hq
    obtain ⟨hs, hξ⟩ := Finset.mem_filter.mp ξ.property
    change (x j).val ξ.val ∈ (W ξ.val j).val
    rw [he j, row, ite_eq_left (hξ.trans_le (hγ j))]
    simpa only [y, pt, row, ite_eq_left hξ] using hy ξ.val hs j
  · intro j
    exact ⟨γ j, hγ j, by simpa only [b, Fin.cons_succ] using he j⟩

/-- Uniformity for tuples all of whose cutoffs are sufficiently high. -/
theorem high_test {P : Ω → (Fin n → Side d) → Prop} (h : LocalTest P) :
    ∃ δ, ∀ x, (∀ j, High δ (x j)) → P δ x := by
  obtain ⟨δ, hd, hm⟩ := simultaneous coherentFTO_coherentSeq lowerTraceAxioms (Tests n)
    (fun _ p ↦ p.size) (Left P) (Right P)
  exact ⟨δ, reflection h hd hm⟩

private def put (i : Fin (n + 1)) (q : Side d) (x : Fin n → Side d) : Fin (n + 1) → Side d :=
  Fin.insertNth (α := fun _ ↦ Side d) i q x

private theorem local_put {P : Ω → (Fin (n + 1) → Side d) → Prop} (h : LocalTest P)
    (i : Fin (n + 1)) (q : Side d) : LocalTest (fun η x ↦ P η (put i q x)) := by
  intro x
  obtain ⟨S, W, hx, ht⟩ := h (put i q x)
  refine ⟨S, (fun ξ j ↦ W ξ (i.succAbove j)), ?_, fun η hη y hy ↦ ?_⟩
  · intro ξ hξ j
    simpa only [put, Fin.insertNth_apply_succAbove] using hx ξ hξ (i.succAbove j)
  apply ht η hη
  intro ξ hξ
  rw [Fin.forall_iff_succAbove i]
  constructor
  · simpa only [put, Fin.insertNth_apply_same] using hx ξ hξ i
  · simpa only [put, Fin.insertNth_apply_succAbove] using hy ξ hξ

/-- There is a single ordinal witnessing the test for every tuple of points. -/
theorem uniform_test {P : Ω → (Fin n → Side d) → Prop} (h : LocalTest P)
    (hmono : ∀ x, Monotone (fun η ↦ P η x)) : ∃ δ, ∀ x, P δ x := by
  induction n with
  | zero =>
    obtain ⟨δ, hd⟩ := high_test h
    exact ⟨δ, fun x ↦ hd x fun j ↦ Fin.elim0 j⟩
  | succ n ih =>
    obtain ⟨δ, hd⟩ := high_test h
    let L := {q : Side d // ¬ High δ q}
    have : Countable L := (countable_low d δ).to_subtype
    choose η hη using fun (i : Fin (n + 1)) (q : L) ↦
      ih (local_put h i q.val) (fun x ↦ hmono (put i q.val x))
    obtain ⟨τ, ht⟩ := OmegaOne.bddAbove_of_countable
      (countable_iUnion fun i ↦ countable_range (η i))
    refine ⟨max δ τ, fun x ↦ ?_⟩
    by_cases hx : ∀ j, High δ (x j)
    · exact hmono x (le_max_left _ _) (hd x hx)
    obtain ⟨j, hj⟩ := not_forall.mp hx
    let q : L := ⟨x j, hj⟩
    have hle : η j q ≤ τ := ht (mem_iUnion.mpr ⟨j, mem_range_self q⟩)
    apply hmono x (hle.trans (le_max_right _ _))
    have hq := hη j q (Fin.removeNth j x)
    change P (η j q) (Fin.insertNth j (x j) (Fin.removeNth j x)) at hq
    rwa [Fin.insertNth_self_removeNth] at hq

end TopologyByExample.OpenProblems.Resolved.OscillationProduct
