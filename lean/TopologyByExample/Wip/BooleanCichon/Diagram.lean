/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanCichon.Maximum

/-!
# Nested realizations of many prescribed diagrams

Here we keep all real names from earlier choices. A well-founded system
of requests can be met inside the same forcing, provided that the
continua do not decrease and each point has at most its requested
continuum many predecessors. There is no monotonicity hypothesis on the
other eight values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- Testing inclusion of subalgebras on names alone suffices. -/
theorem le_iff_names (A D : CompleteSubalgebra B) :
    A ≤ D ↔ Set.range (mapReal A.incl) ⊆ Set.range (mapReal D.incl) := by
  constructor
  · intro h x hx
    exact (in_range D x).mpr fun n k => h ((in_range A x).mp hx n k)
  · intro h b hb
    exact (in_range D _).mp (h (Set.mem_range_self (f := mapReal A.incl)
      (code (⟨b, hb⟩ : A)))) 0 0

variable {κ : Cardinal.{u}} {I : Type v} [PartialOrder I]

/-- Realize the next request above one already realized. -/
theorem Universal.extend (h : Universal B κ) {p q : Targets.{u} 4}
    {A : CompleteSubalgebra B} (hp : Realization A p) (hpq : p.c ≤ q.c) (hq : q.c ≤ κ) :
    ∃ D : CompleteSubalgebra B, A ≤ D ∧ Realization D q := by
  obtain ⟨D, hd, hv⟩ :=
    h q hq _ (mk_range_le (f := mapReal A.incl) |>.trans (hp.size.trans hpq))
  exact ⟨D, (le_iff_names A D).mpr hd, hv⟩

/-- Realize many requests coherently, retaining prescribed names and all
names from the predecessors. -/
theorem Universal.diagram [WellFoundedLT I] (h : Universal B κ) (p : I → Targets.{u} 4)
    (hc : ∀ i, (p i).c ≤ κ) (hm : Monotone fun i => (p i).c)
    (hi : ∀ i, Cardinal.lift.{u} #(Set.Iio i) ≤ Cardinal.lift.{v} (p i).c)
    (s : I → Set (RealName B)) (hs : ∀ i, #(s i) ≤ (p i).c) :
    ∃ F : I → CompleteSubalgebra B, Monotone F ∧
      ∀ i, Realization (F i) (p i) ∧ s i ⊆ Set.range (mapReal (F i).incl) := by
  let T (i : I) := {A : CompleteSubalgebra B //
    Realization A (p i) ∧ s i ⊆ Set.range (mapReal A.incl)}
  have step (i : I) (f : ∀ j, j < i → T j) : ∃ a : T i, ∀ j hj, (f j hj).val ≤ a.val := by
    let t (j : Set.Iio i) := Set.range (mapReal (f j.val j.property).val.incl)
    have hω := (p i).c_uncountable.le
    have ht (j : Set.Iio i) : #(t j) ≤ (p i).c :=
      mk_range_le.trans ((f j.val j.property).property.1.size.trans (hm (le_of_lt j.property)))
    have hu : #(⋃ j, t j) ≤ (p i).c := by
      refine Cardinal.lift_le.{v}.mp ((mk_iUnion_le_lift t).trans (mul_le_of_le ?_ (hi i)
        (ciSup_le' fun j => Cardinal.lift_le.mpr (ht j))))
      simpa only [Cardinal.lift_aleph0] using Cardinal.lift_le.{v}.mpr hω
    obtain ⟨A, hA, hv⟩ := h (p i) (hc i) _
      (Size.union hω (hs i) hu)
    refine ⟨⟨A, hv, Set.Subset.trans Set.subset_union_left hA⟩, fun j hj =>
      (le_iff_names _ _).mpr ?_⟩
    exact fun _ hx => hA (Or.inr (Set.mem_iUnion.mpr ⟨⟨j, hj⟩, hx⟩))
  let f : ∀ i, T i := wellFounded_lt.fix fun i g => (step i g).choose
  refine ⟨fun i => (f i).val, ?_, fun i => (f i).property⟩
  intro i j hij
  rcases hij.eq_or_lt with rfl | hlt
  · exact le_rfl
  have e : f j = (step j (fun k _ => f k)).choose :=
    WellFounded.fix_eq wellFounded_lt _ j
  change (f i).val ≤ (f j).val
  rw [e]
  exact (step j (fun k _ => f k)).choose_spec i hlt

/-- Turning on some additional strict gaps can only increase the requested
value at any given position. -/
theorem pattern_mono {n : ℕ} {e f : Pattern n} (h : e ≤ f) (k : ℕ) :
    Pattern.value.{u} e k ≤ Pattern.value.{u} f k := by
  induction k with
  | zero => exact le_rfl
  | succ k ih =>
    rw [Pattern.value, Pattern.value]
    by_cases hk : k < 2 * n + 1
    · rw [dite_eq_left hk, dite_eq_left hk]
      split
      next he =>
        have hf : f ⟨k, hk⟩ = true := top_unique (he.ge.trans (h _))
        rw [ite_eq_left hf]
        exact Order.succ_le_succ ih
      split
      · exact ih.trans (Order.le_succ _)
      · exact ih
    · rwa [dite_eq_right hk, dite_eq_right hk]

/-- A family of 512 different complete subalgebras of a single ccc algebra.
Requiring any additional gaps to be strict enlarges the subalgebra. -/
theorem pattern_diagram (gch : GCH.{u}) :
    ∃ (B : Type u) (_ : CompleteBooleanAlgebra B),
      Nontrivial B ∧ BooleanCCC B ∧ ∃ F : Pattern 4 ↪ CompleteSubalgebra B,
        StrictMono F ∧ ∀ e, Realization (F e) (Pattern.targets e gch) := by
  let p (e : Pattern 4) := Pattern.targets e gch
  have hm : Monotone (fun e => (p e).c) := fun _ _ h => pattern_mono h _
  obtain ⟨B, _, hB, hc, hu⟩ := universal gch (p ⊤).c
  obtain ⟨F, hF, h⟩ := hu.diagram p (fun _ => hm le_top) hm
    (fun i => by
      rw [Cardinal.lift_uzero]
      exact (lift_lt_aleph0.mpr (lt_aleph0_of_finite _)).le.trans (p i).c_uncountable.le)
    (fun _ => ∅) (by simp)
  have hi : Function.Injective F := by
    intro i j hij
    have hv := (h i).1
    rw [hij] at hv
    exact (Pattern.embedding gch).injective (hv.values.unique (h j).1.values)
  exact ⟨B, inferInstance, hB, hc, ⟨F, hi⟩, hF.strictMono_of_injective hi, fun i => (h i).1⟩

end Cichon

end TopologyByExample.Forcing
