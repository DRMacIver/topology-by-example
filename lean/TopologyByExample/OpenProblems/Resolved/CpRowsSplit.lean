/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.TodorcevicPart02
public import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Two simultaneous refinements under the continuum hypothesis

We use Todorčević's recursive compact neighbourhoods, splitting the allowed
first differences between two copies. Each copy must meet tuples coded at
earlier levels, subject to finitely many restrictions from those levels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitCp

open TodorcevicStrongS Cardinal

/-- Each first difference is assigned to one of two copies, with an integer bound. -/
abbrev ChoiceFn := ℕ → Bool × ℕ

/-- A countable enumeration of each family of tuples. -/
abbrev Book := OmegaOne → ℕ → ℕ → OmegaOne

/-- Under CH there is room for all the countable lists. -/
theorem book (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ D : Book, Surjective D := by
  have he : #OmegaOne = 𝔠 := OrdinalCardinalities.omegaOne.trans ch.symm
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ (ℕ → ℕ → OmegaOne)) := by
    rw [← Cardinal.eq]
    simp only [mk_arrow, mk_nat, lift_id, he, continuum_power_aleph0]
  exact ⟨e, e.surjective⟩

/-- The size bound for meeting a point in copy j. -/
def quota (p : ChoiceFn) (j : Bool) (n : ℕ) : ℕ :=
  if (p n).1 = j then (p n).2 else 0

private abbrev Patch := Finset (ℕ × ℕ)

private def CanMeet (A : Set Patch) := ∀ N : ℕ, ∃ F ∈ A, ∀ z ∈ F, N < z.1

private def Meets (p : ChoiceFn) (j : Bool) (A : Set Patch) :=
  ∃ F ∈ A, ∀ z ∈ F, z.2 ≤ quota p j z.1

private theorem simultaneous {ι : Type} [Countable ι] (A : ι → Set Patch) :
    ∃ p : ChoiceFn, ∀ i j, CanMeet (A i) → Meets p j (A i) := by
  classical
  let U (i : ι × Bool) := {p : ChoiceFn | CanMeet (A i.1) → Meets p i.2 (A i.1)}
  have ho (i : ι × Bool) : IsOpen (U i) := by
    by_cases hi : CanMeet (A i.1)
    · have he : U i = ⋃ F ∈ A i.1, ⋂ z ∈ F, {p | z.2 ≤ quota p i.2 z.1} := by
        ext p
        simp [U, Meets, hi]
      rw [he]
      refine isOpen_iUnion fun F ↦ isOpen_iUnion fun _ ↦ isOpen_biInter_finset fun z _ ↦ ?_
      exact (isOpen_discrete {v : Bool × ℕ | z.2 ≤ if v.1 = i.2 then v.2 else 0}).preimage
        (show Continuous (fun p : ChoiceFn ↦ p z.1) from continuous_apply _)
    · simp [U, hi]
  have hd (i : ι × Bool) : Dense (U i) := by
    apply dense_iff_inter_open.mpr
    rintro W hw ⟨p, hp⟩
    by_cases hi : CanMeet (A i.1)
    · obtain ⟨I, V, hv, hv'⟩ := isOpen_pi_iff.mp hw _ hp
      obtain ⟨F, hF, hn⟩ := hi (I.sup id)
      let q : ChoiceFn := fun n ↦ if n ∈ I then p n else (i.2, F.sup Prod.snd)
      refine ⟨q, hv' fun n h ↦ ?_, fun _ ↦ ⟨F, hF, fun z h ↦ ?_⟩⟩
      · simpa [q, show n ∈ I from h] using (hv n h).2
      · have hz : z.1 ∉ I := fun h' ↦ (hn z h).not_ge (Finset.le_sup (f := id) h')
        simpa [quota, q, hz] using (Finset.le_sup (f := Prod.snd) h)
    · exact ⟨p, hp, fun h ↦ (hi h).elim⟩
  obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact ⟨p, fun i j ↦ mem_iInter.mp hp (i, j)⟩

/-- All choices on previous levels. -/
abbrev History (b : OmegaOne) := ∀ a : OmegaOne, a < b → ChoiceFn

/-- The condition on a tuple coming from earlier levels and ambient prefixes. -/
def Accept (u : OmegaOne → ℕ → ℕ) {b : OmegaOne} (p : History b)
    {n m : ℕ} (j : Bool) (a : Fin n → Option (Iio b)) (v : Fin n → Fin m → ℕ)
    (x : ℕ → OmegaOne) : Prop :=
  (∀ i : Fin n, ∀ k : Fin m, u (x i) k = v i k) ∧
    ∀ i : Fin n, ∀ r : Iio b, a i = some r → x i < r.val ∧
      ordinalCode r.val (x i) ≤ quota (p r.val r.prop) j (PiNat.firstDiff (u (x i)) (u r.val))

/-- Each request specifies a tuple list, earlier targets, and coordinates aiming at b. -/
def Good (u : OmegaOne → ℕ → ℕ) (D : Book) (b : OmegaOne) (p : History b) (q : ChoiceFn) :=
  ∀ (n m : ℕ) (j : Bool) (r : Iio b) (a : Fin n → Option (Iio b))
    (v : Fin n → Fin m → ℕ) (J : Finset (Fin n)),
    (∀ N, ∃ k, Accept u p j a v (D r.val k) ∧ ∀ i ∈ J, D r.val k i < b ∧
      N < PiNat.firstDiff (u (D r.val k i)) (u b)) →
    ∃ k, Accept u p j a v (D r.val k) ∧ ∀ i ∈ J, D r.val k i < b ∧
      ordinalCode b (D r.val k i) ≤ quota q j (PiNat.firstDiff (u (D r.val k i)) (u b))

private theorem one_step (u : OmegaOne → ℕ → ℕ) (D : Book) (b : OmegaOne) (p : History b) :
    ∃ q, Good u D b p q := by
  classical
  have : Countable (Iio b) := (OmegaOne.countable_Iio b).to_subtype
  let I := Σ n : ℕ, Σ m : ℕ, Bool × Iio b × (Fin n → Option (Iio b)) ×
    (Fin n → Fin m → ℕ) × Finset (Fin n)
  let f (x : ℕ → OmegaOne) (i : ℕ) :=
    (PiNat.firstDiff (u (x i)) (u b), ordinalCode b (x i))
  let A : I → Set Patch := fun ⟨n, _, j, r, a, v, J⟩ ↦
    {F | ∃ k, Accept u p j a v (D r.val k) ∧ (∀ i ∈ J, D r.val k i < b) ∧
      F = J.image (fun i : Fin n ↦ f (D r.val k) i)}
  obtain ⟨q, hq⟩ := simultaneous A
  refine ⟨q, fun n m j r a v J h ↦ ?_⟩
  let i : I := ⟨n, m, j, r, a, v, J⟩
  have hi : CanMeet (A i) := by
    intro N
    obtain ⟨k, hk, he⟩ := h N
    refine ⟨_, ⟨k, hk, fun t ht ↦ (he t ht).1, rfl⟩, fun z hz ↦ ?_⟩
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hz
    exact (he t ht).2
  obtain ⟨F, ⟨k, hk, hb, rfl⟩, hf⟩ := hq i j hi
  exact ⟨k, hk, fun t ht ↦ ⟨hb t ht, hf (f (D r.val k) t) (Finset.mem_image_of_mem
    (fun t : Fin n ↦ f (D r.val k) t) ht)⟩⟩

/-- Simultaneous choices along the first uncountable ordinal. -/
theorem build (u : OmegaOne → ℕ → ℕ) (D : Book) :
    ∃ p : OmegaOne → ChoiceFn, ∀ b, Good u D b (fun a _ ↦ p a) (p b) := by
  let step (b : OmegaOne) (p : History b) := (one_step u D b p).choose
  let g := wellFounded_lt.fix step
  refine ⟨g, fun b ↦ ?_⟩
  have he : g b = step b (fun a _ ↦ g a) := WellFounded.fix_eq _ _ _
  rw [he]
  exact (one_step u D b _).choose_spec

end TopologyByExample.OpenProblems.Resolved.SplitCp
