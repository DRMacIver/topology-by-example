/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.OneLifting
import TopologyByExample.Forcing.RandomAutomorphisms.ApproximateHom
import TopologyByExample.Forcing.RandomAutomorphisms.Hitting

/-!
# Liftings given by points

Let `J j` be pairwise disjoint finite sets of natural numbers and `S k` nonempty finite sets. A
finite set `β` of codes of pairs `(k, s)` with `k ∈ J j` and `s ∈ S k` is a family of subsets of
the sets `S k`. Suppose that `b ↦ Z b` respects symmetric differences and intersections, up to
errors which tend to zero, and gives the set `K` if `b` consists of all pairs over `K`. If one
lifting is good for all sequences `b` in the model, then there are random points `θ k ∈ S k` such
that `Z b` agrees with the set of all `k` with `(k, θ k) ∈ b j` on almost all sets `J j`, except on
small sets.

* `EventModel.eventually_all`: a bound for the measures of definable events which holds along each
  sequence of parameters in the model holds uniformly.
* `exists_points_at`: the construction of the points for one of the sets `J j`. It uses the theorem
  that approximate homomorphisms between finite power sets are near point maps.
* `exists_points`: the theorem above. The points form a family of events which belongs to the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller MeasureTheory Filter

variable {N : Set ZFSet.{u}} {Ω : Type v}

/-- The finite set `β` consists of all pairs over `K`, as far as the first member is in `J` and
the second one in the set belonging to the first one. -/
def Over (J : Finset ℕ) (S : ℕ → Finset ℕ) (β K : Finset ℕ) : Prop :=
  ∀ k ∈ J, ∀ s ∈ S k, (Nat.pair k s ∈ β ↔ k ∈ K)

/-! ### Uniform bounds -/

section Definable

variable [TransitiveModel N] {e : ℕ → Set Ω}

/-- The set of the points at which two definable random sets differ. -/
theorem EvTerm.differ {A B : ℕ → (ℕ → ZFSet.{u}) → Set Ω} {K : (ℕ → ZFSet.{u}) → Finset ℕ}
    (hK : Term N K) (hA : EvTerm N e (fun ρ ↦ A (de ℕ (ρ 0)) (fun n ↦ ρ (n + 1))))
    (hB : EvTerm N e (fun ρ ↦ B (de ℕ (ρ 0)) (fun n ↦ ρ (n + 1)))) :
    EvTerm N e (fun ρ ↦ differ (K ρ) (fun k ↦ A k ρ) (fun k ↦ B k ρ)) :=
  EvTerm.exists_mem (A := fun k ρ ↦ {ω | ω ∈ A k ρ ↔ ω ∈ B k ρ}ᶜ) hK (hA.iff hB).compl

/-- A bound for the measures of definable events which holds along each sequence of parameters in
the model holds uniformly. -/
theorem EventModel.eventually_all [MeasurableSpace Ω] {μ : Measure Ω} (E : EventModel N μ)
    (he : e ∈ E.seqs) {β : Type} [Coded β] {A : ℕ → β → Set Ω}
    (hA : EvTerm N e (fun ρ ↦ A (de (ℕ × β) (ρ 0)).1 (de (ℕ × β) (ρ 0)).2)) {q C : ℕ}
    (h : ∀ b : ℕ → β, RealFun N b → ∀ᶠ j in atTop, q * μ.real (A j (b j)) ≤ C) :
    ∀ᶠ j in atTop, ∀ x, q * μ.real (A j x) ≤ C := by
  have hS : Real N {p : ℕ × β | (C : ℝ) < q * μ.real (A p.1 p.2)} :=
    STerm.real (.setOf (E.lt_measure he hA (.const C) (.const q)))
  obtain ⟨b, hb, hbS⟩ := exists_real_choice hS
  filter_upwards [h b hb] with j hj x
  by_contra! hx
  exact (hbS j ⟨x, hx⟩).not_ge hj

end Definable

/-! ### The points for one block -/

section Finite

variable [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ] {e : ℕ → Set Ω}

/-- The weight of a set of traces is the measure of the set of the points with such a trace. -/
private theorem weight_trace (he : ∀ n, MeasurableSet (e n)) (m : ℕ)
    (p : {v // v ∈ (Finset.range m).powerset} → Prop) :
    weight (fun v ↦ μ.real {ω | trace e m ω = v.val}) p =
      μ.real {ω | ∃ h : trace e m ω ∈ (Finset.range m).powerset, p ⟨_, h⟩} := by
  classical
  have hm : ∀ ω, trace e m ω ∈ (Finset.range m).powerset := fun ω ↦
    Finset.mem_powerset.mpr fun i hi ↦ Finset.mem_range.mpr (mem_trace.mp hi).1
  let f : Ω → {v // v ∈ (Finset.range m).powerset} := fun ω ↦ ⟨trace e m ω, hm ω⟩
  have h1 : ∀ v, {ω | trace e m ω = v.val} = f ⁻¹' {v} := fun v ↦ by
    ext ω
    simp [f, Subtype.ext_iff]
  have h2 := sum_measureReal_preimage_singleton (μ := μ) (f := f) (Finset.univ.filter p)
    fun v _ ↦ h1 v ▸ measurableSet_trace_eq he m v.val
  rw [weight, ← Finset.sum_filter]
  simp only [h1]
  convert h2 using 2
  ext ω
  simp only [Set.mem_ofPred_eq, Set.mem_preimage, Finset.coe_filter, Finset.mem_univ, true_and]
  exact ⟨fun ⟨_, h⟩ ↦ h, fun h ↦ ⟨hm ω, h⟩⟩

omit [MeasurableSpace Ω] in
private theorem trace_mem (e : ℕ → Set Ω) (m : ℕ) (ω : Ω) :
    trace e m ω ∈ (Finset.range m).powerset :=
  Finset.mem_powerset.mpr fun _ hi ↦ Finset.mem_range.mpr (mem_trace.mp hi).1

variable {J : Finset ℕ} {S : ℕ → Finset ℕ} {c : Finset ℕ → ℕ → ℕ}

/-- **The points for one block.** An approximate homomorphism is near a point map. The value of the
homomorphism at `β` contains `k` if the event with the number `c β k` occurs. -/
theorem exists_points_at (he : ∀ n, MeasurableSet (e n)) (hS : ∀ k, (S k).Nonempty) {δ : ℝ}
    (hadd : ∀ β β', μ.real (differ J (fun k ↦ e (c (symmDiff β β') k))
      (fun k ↦ {ω | ¬ (ω ∈ e (c β k) ↔ ω ∈ e (c β' k))})) ≤ δ)
    (hmul : ∀ β β', μ.real (differ J (fun k ↦ e (c (β ∩ β') k))
      (fun k ↦ e (c β k) ∩ e (c β' k))) ≤ δ)
    (hover : ∀ β K, Over J S β K →
      μ.real (differ J (fun k ↦ e (c β k)) (fun k ↦ {_ω | k ∈ K})) ≤ δ) :
    ∃ (m : ℕ) (τ : Finset ℕ → ℕ → ℕ), (∀ v k, τ v k ∈ S k) ∧ ∀ β, μ.real (differ J
      (fun k ↦ {ω | Nat.pair k (τ (trace e m ω) k) ∈ β}) (fun k ↦ e (c β k))) ≤ 100 * δ := by
  classical
  choose s₀ hs₀ using hS
  have hδ : 0 ≤ δ := measureReal_nonneg.trans (hadd ∅ ∅)
  rcases J.eq_empty_or_nonempty with rfl | ⟨k₀, hk₀⟩
  · refine ⟨0, fun _ ↦ s₀, fun _ ↦ hs₀, fun β ↦ ?_⟩
    simp only [differ, Finset.notMem_empty, false_and, exists_false, Set.ofPred_false,
      measureReal_empty]
    positivity
  -- the finite set of all pairs
  let X : Finset ℕ := J.biUnion fun k ↦ (S k).image (Nat.pair k)
  have hX : ∀ x, x ∈ X ↔ x.unpair.1 ∈ J ∧ x.unpair.2 ∈ S x.unpair.1 := by
    intro x
    simp only [X, Finset.mem_biUnion, Finset.mem_image]
    constructor
    · rintro ⟨k, hk, s, hs, rfl⟩
      simpa using ⟨hk, hs⟩
    · rintro ⟨h1, h2⟩
      exact ⟨_, h1, _, h2, Nat.pair_unpair x⟩
  let supp (u : {x // x ∈ X} → ZMod 2) : Finset ℕ := X.filter fun x ↦ ∃ h : x ∈ X, u ⟨x, h⟩ = 1
  have hsupp : ∀ u (x : {x // x ∈ X}), x.val ∈ supp u ↔ u x = 1 := fun u x ↦ by
    simp [supp, x.property]
  have hsuppX : ∀ u x, x ∈ supp u → x ∈ X := fun u x h ↦ (Finset.mem_filter.mp h).1
  -- a level which decides all the events
  obtain ⟨m, hm⟩ : ∃ m, ∀ u : {x // x ∈ X} → ZMod 2, ∀ k ∈ J, c (supp u) k < m := by
    refine ⟨(Finset.univ.sup fun u : {x // x ∈ X} → ZMod 2 ↦ J.sup (c (supp u))) + 1,
      fun u k hk ↦ Nat.lt_succ_of_le ?_⟩
    exact (Finset.le_sup (f := c (supp u)) hk).trans
      (Finset.le_sup (f := fun u ↦ J.sup (c (supp u))) (Finset.mem_univ u))
  let Y := {v // v ∈ (Finset.range m).powerset}
  let w : Y → ℝ := fun v ↦ μ.real {ω | trace e m ω = v.val}
  have hw : ∀ y, 0 ≤ w y := fun _ ↦ measureReal_nonneg
  let F : ({x // x ∈ X} → ZMod 2) → Y → {k // k ∈ J} → ZMod 2 :=
    fun u v k ↦ if c (supp u) k.val ∈ v.val then 1 else 0
  have hF : ∀ u ω h k, F u ⟨trace e m ω, h⟩ k = 1 ↔ ω ∈ e (c (supp u) k.val) := by
    intro u ω h k
    simp [F, hm u k.val k.property]
  have hW : ∀ (p : Y → Prop) (A : Set Ω), (∀ ω h, p ⟨trace e m ω, h⟩ → ω ∈ A) →
      weight w p ≤ μ.real A := by
    intro p A h
    rw [weight_trace he]
    exact measureReal_mono fun ω ⟨h1, h2⟩ ↦ h ω h1 h2
  have hW' : ∀ (p : Y → Prop) (A : Set Ω), (∀ ω h, ω ∈ A → p ⟨trace e m ω, h⟩) →
      μ.real A ≤ weight w p := by
    intro p A h
    rw [weight_trace he]
    exact measureReal_mono fun ω hω ↦ ⟨trace_mem e m ω, h ω _ hω⟩
  have hval : ∀ {a b : ZMod 2}, a ≠ b ↔ ¬ (a = 1 ↔ b = 1) := by decide
  have : Nonempty {x // x ∈ X} :=
    ⟨⟨Nat.pair k₀ (s₀ k₀), (hX _).mpr (by simpa using ⟨hk₀, hs₀ k₀⟩)⟩⟩
  have hF1 : ∀ u u', weight w (fun y ↦ F (u + u') y ≠ F u y + F u' y) ≤ δ := by
    intro u u'
    refine (hW _ _ fun ω h hne ↦ ?_).trans (hadd (supp u) (supp u'))
    have hs : supp (u + u') = symmDiff (supp u) (supp u') := by
      ext x
      by_cases hx : x ∈ X
      · have h1 : ∀ a b : ZMod 2, a + b = 1 ↔ (a = 1 ∧ b ≠ 1 ∨ b = 1 ∧ a ≠ 1) := by decide
        rw [Finset.mem_symmDiff, hsupp _ ⟨x, hx⟩, hsupp u ⟨x, hx⟩, hsupp u' ⟨x, hx⟩]
        exact h1 _ _
      · have h1 : ∀ u, x ∉ supp u := fun u h ↦ hx (hsuppX u x h)
        simp [Finset.mem_symmDiff, h1]
    obtain ⟨k, hk⟩ := Function.ne_iff.mp hne
    refine ⟨k.val, k.property, fun h2 ↦ hk ?_⟩
    have h3 : ∀ a b d : ZMod 2, (a = 1 ↔ ¬ (b = 1 ↔ d = 1)) → a = b + d := by decide
    refine h3 _ _ _ ?_
    rw [hF, hF, hF, hs]
    exact h2
  have hF2 : ∀ u u', weight w (fun y ↦ F (u * u') y ≠ F u y * F u' y) ≤ δ := by
    intro u u'
    refine (hW _ _ fun ω h hne ↦ ?_).trans (hmul (supp u) (supp u'))
    have hs : supp (u * u') = supp u ∩ supp u' := by
      ext x
      by_cases hx : x ∈ X
      · have h1 : ∀ a b : ZMod 2, a * b = 1 ↔ (a = 1 ∧ b = 1) := by decide
        rw [Finset.mem_inter, hsupp _ ⟨x, hx⟩, hsupp u ⟨x, hx⟩, hsupp u' ⟨x, hx⟩]
        exact h1 _ _
      · have h1 : ∀ u, x ∉ supp u := fun u h ↦ hx (hsuppX u x h)
        simp [h1]
    obtain ⟨k, hk⟩ := Function.ne_iff.mp hne
    refine ⟨k.val, k.property, fun h2 ↦ hk ?_⟩
    have h3 : ∀ a b d : ZMod 2, (a = 1 ↔ b = 1 ∧ d = 1) → a = b * d := by decide
    refine h3 _ _ _ ?_
    rw [hF, hF, hF, hs]
    exact h2
  have hF3 : weight w (fun y ↦ F 1 y ≠ 1) ≤ δ := by
    have h1 : Over J S (supp 1) J := fun k hk s hs ↦ by
      have hx : Nat.pair k s ∈ X := (hX _).mpr (by simpa using ⟨hk, hs⟩)
      rw [hsupp 1 ⟨_, hx⟩]
      simp [hk]
    refine (hW _ _ fun ω h hne ↦ ?_).trans (hover _ _ h1)
    obtain ⟨k, hk⟩ := Function.ne_iff.mp hne
    refine ⟨k.val, k.property, fun h2 ↦ hk ?_⟩
    exact (hF 1 ω h k).mpr (h2.mpr k.property)
  obtain ⟨θ, hθ⟩ := exists_points_near hw F hF1 hF2 hF3
  -- the first members of the points
  let pr : {x // x ∈ X} → {k // k ∈ J} := fun x ↦ ⟨x.val.unpair.1, ((hX _).mp x.property).1⟩
  obtain ⟨a, ha⟩ := exists_detecting_set hw (fun y k ↦ pr (θ y k)) (fun _ k ↦ k)
  let K : Finset ℕ := J.filter fun k ↦ ∃ h : k ∈ J, a ⟨k, h⟩ = 1
  have hK : ∀ k : {k // k ∈ J}, k.val ∈ K ↔ a k = 1 := fun k ↦ by simp [K, k.property]
  have hoverK : Over J S (supp (a ∘ pr)) K := fun k hk s hs ↦ by
    have hx : Nat.pair k s ∈ X := (hX _).mpr (by simpa using ⟨hk, hs⟩)
    rw [hsupp _ ⟨_, hx⟩, hK ⟨k, hk⟩]
    have : pr ⟨_, hx⟩ = ⟨k, hk⟩ := Subtype.ext (by simp [pr])
    rw [Function.comp_apply, this]
  have h1 : weight w (fun y ↦ ∃ k, a (pr (θ y k)) ≠ a k) ≤ 32 * δ + δ := by
    refine (weight_mono hw (q := fun y ↦ F (a ∘ pr) y ≠ (fun k ↦ (a ∘ pr) (θ y k)) ∨
      ∃ k : {k // k ∈ J}, ¬ (F (a ∘ pr) y k = 1 ↔ k.val ∈ K)) ?_).trans
      ((weight_or_le hw _ _).trans (add_le_add (hθ _) ((hW _ _ ?_).trans (hover _ _ hoverK))))
    · rintro y ⟨k, hk⟩
      by_contra! hc
      obtain ⟨h1, h2⟩ := hc
      refine hval.mp hk ?_
      rw [← hK k, ← h2 k, h1]
      rfl
    · rintro ω h ⟨k, hk⟩
      refine ⟨k.val, k.property, ?_⟩
      rwa [hF] at hk
  let τ : Finset ℕ → ℕ → ℕ := fun v k ↦
    if h : (v ∈ (Finset.range m).powerset ∧ k ∈ J) then
      if (θ ⟨v, h.1⟩ ⟨k, h.2⟩).val.unpair.1 = k then (θ ⟨v, h.1⟩ ⟨k, h.2⟩).val.unpair.2 else s₀ k
    else s₀ k
  refine ⟨m, τ, fun v k ↦ ?_, fun β ↦ ?_⟩
  · dsimp only [τ]
    split_ifs with h h'
    · have := ((hX _).mp (θ ⟨v, h.1⟩ ⟨k, h.2⟩).property).2
      rwa [h'] at this
    · exact hs₀ k
    · exact hs₀ k
  -- the part of `β` which consists of pairs, and the rest
  let u : {x // x ∈ X} → ZMod 2 := fun x ↦ if x.val ∈ β then 1 else 0
  have hu : supp u = β ∩ X := by
    ext x
    by_cases hx : x ∈ X
    · rw [hsupp u ⟨x, hx⟩]
      simp [u, hx]
    · simp only [Finset.mem_inter, hx, and_false, iff_false]
      exact fun h ↦ hx (hsuppX u x h)
  have h2 : symmDiff (supp u) (β \ X) = β := by
    ext x
    rw [hu, Finset.mem_symmDiff, Finset.mem_inter, Finset.mem_sdiff]
    tauto
  have h3 : Over J S (β \ X) ∅ := fun k hk s hs ↦ by
    have hx : Nat.pair k s ∈ X := (hX _).mpr (by simpa using ⟨hk, hs⟩)
    simp [hx]
  have h4 := hadd (supp u) (β \ X)
  rw [h2] at h4
  have h5 := hover _ _ h3
  have h6 := hθ u
  let B1 : Set Ω := {ω | ∃ k : {k // k ∈ J}, ∃ h : trace e m ω ∈ (Finset.range m).powerset,
    F u ⟨_, h⟩ k ≠ u (θ ⟨_, h⟩ k)}
  let B2 : Set Ω := {ω | ∃ k : {k // k ∈ J}, ∃ h : trace e m ω ∈ (Finset.range m).powerset,
    pr (θ ⟨_, h⟩ k) ≠ k}
  have hB1 : μ.real B1 ≤ 32 * δ := (hW' _ _ fun ω h ⟨k, _, hk⟩ ↦
    Function.ne_iff.mpr ⟨k, hk⟩).trans h6
  have hB2 : μ.real B2 ≤ 2 * (32 * δ + δ) := (hW' _ _ fun ω h ⟨k, _, hk⟩ ↦
    ⟨k, hk⟩).trans (ha.trans (by linarith))
  let B3 : Set Ω := differ J (fun k ↦ e (c β k))
    (fun k ↦ {ω | ¬ (ω ∈ e (c (supp u) k) ↔ ω ∈ e (c (β \ X) k))})
  let B4 : Set Ω := differ J (fun k ↦ e (c (β \ X) k)) (fun k ↦ {_ω | k ∈ (∅ : Finset ℕ)})
  have hB : μ.real ((B1 ∪ B2) ∪ (B3 ∪ B4)) ≤ 100 * δ := by
    have h7 := measureReal_union_le (μ := μ) (B1 ∪ B2) (B3 ∪ B4)
    have h8 := measureReal_union_le (μ := μ) B1 B2
    have h9 := measureReal_union_le (μ := μ) B3 B4
    have h10 : μ.real B3 ≤ δ := h4
    have h11 : μ.real B4 ≤ δ := h5
    linarith
  refine (measureReal_mono ?_).trans hB
  rintro ω ⟨k, hk, hne⟩
  by_contra hc
  simp only [Set.mem_union, not_or] at hc
  obtain ⟨⟨hc1, hc2⟩, hc3, hc4⟩ := hc
  have h := trace_mem e m ω
  have e1 : F u ⟨_, h⟩ ⟨k, hk⟩ = u (θ ⟨_, h⟩ ⟨k, hk⟩) := by
    by_contra h'
    exact hc1 ⟨⟨k, hk⟩, h, h'⟩
  have e2 : pr (θ ⟨_, h⟩ ⟨k, hk⟩) = ⟨k, hk⟩ := by
    by_contra h'
    exact hc2 ⟨⟨k, hk⟩, h, h'⟩
  have e3 : ω ∈ e (c β k) ↔ ¬ (ω ∈ e (c (supp u) k) ↔ ω ∈ e (c (β \ X) k)) := by
    by_contra h'
    exact hc3 ⟨k, hk, h'⟩
  have e4 : ¬ ω ∈ e (c (β \ X) k) := by
    intro h'
    exact hc4 ⟨k, hk, fun h7 ↦ by simpa using h7.mp h'⟩
  have e5 : (θ ⟨_, h⟩ ⟨k, hk⟩).val.unpair.1 = k := congrArg Subtype.val e2
  have e6 : Nat.pair k (τ (trace e m ω) k) = (θ ⟨_, h⟩ ⟨k, hk⟩).val := by
    have : τ (trace e m ω) k = (θ ⟨_, h⟩ ⟨k, hk⟩).val.unpair.2 := by
      simp only [τ]
      rw [dite_eq_left ⟨h, hk⟩, ite_eq_left e5]
    rw [this]
    exact (congrArg (Nat.pair · _) e5.symm).trans (Nat.pair_unpair _)
  refine hne ?_
  rw [Set.mem_ofPred_eq, e6, e3, ← hF u ω h ⟨k, hk⟩, e1]
  simp [u, e4]

end Finite

/-! ### The points for all blocks -/

/-- Pairwise disjoint finite sets of natural numbers, and a nonempty finite set for each natural
number, given in the model. -/
structure Blocks (N : Set ZFSet.{u}) (J S : ℕ → Finset ℕ) : Prop where
  realJ : RealFun N J
  realS : RealFun N S
  disjoint : ∀ i j k, k ∈ J i → k ∈ J j → i = j
  nonempty : ∀ k, (S k).Nonempty

/-- The random sets `Z b` respect symmetric differences and intersections, and contain a set in the
model if `b` consists of all pairs over this set. This holds up to errors which tend to zero. -/
structure IsHom [MeasurableSpace Ω] (N : Set ZFSet.{u}) (μ : Measure Ω) (J S : ℕ → Finset ℕ)
    (Z : (ℕ → Finset ℕ) → ℕ → Set Ω) : Prop where
  symmDiff : ∀ b b', RealFun N b → RealFun N b' → ∀ ε > 0, ∀ᶠ j in atTop,
    μ.real (differ (J j) (Z fun j ↦ symmDiff (b j) (b' j))
      (fun k ↦ {ω | ¬ (ω ∈ Z b k ↔ ω ∈ Z b' k)})) ≤ ε
  inter : ∀ b b', RealFun N b → RealFun N b' → ∀ ε > 0, ∀ᶠ j in atTop,
    μ.real (differ (J j) (Z fun j ↦ b j ∩ b' j) (fun k ↦ Z b k ∩ Z b' k)) ≤ ε
  over : ∀ b K, RealFun N b → RealFun N K → ∀ ε > 0, ∀ᶠ j in atTop, Over (J j) S (b j) (K j) →
    μ.real (differ (J j) (Z b) (fun k ↦ {_ω | k ∈ K j})) ≤ ε

/-- The point given by a table `c` for the trace `v` and the number `k`. If the table has no value
in the set `S`, it is the least element of `S`. -/
noncomputable def pick (S c v : Finset ℕ) (k : ℕ) : ℕ :=
  least {s | s ∈ S ∧ (Coded.enc (v, k, s) ∈ c ∨ ¬ ∃ s', s' ∈ S ∧ Coded.enc (v, k, s') ∈ c)}

theorem pick_mem {S : Finset ℕ} (hS : S.Nonempty) (c v : Finset ℕ) (k : ℕ) : pick S c v k ∈ S := by
  refine (least_mem (S := {s | s ∈ S ∧ (Coded.enc (v, k, s) ∈ c ∨
    ¬ ∃ s', s' ∈ S ∧ Coded.enc (v, k, s') ∈ c)}) ?_).1
  by_cases h : ∃ s', s' ∈ S ∧ Coded.enc (v, k, s') ∈ c
  · obtain ⟨s, hs, h⟩ := h
    exact ⟨s, hs, .inl h⟩
  · exact ⟨_, hS.choose_spec, .inr h⟩

/-- The value given by the table of a function. -/
theorem pick_eq {S c v : Finset ℕ} {k s : ℕ} (hs : s ∈ S)
    (h : ∀ s', Coded.enc (v, k, s') ∈ c ↔ s' = s) : pick S c v k = s := by
  have h1 := (least_mem (S := {s | s ∈ S ∧ (Coded.enc (v, k, s) ∈ c ∨
    ¬ ∃ s', s' ∈ S ∧ Coded.enc (v, k, s') ∈ c)}) ⟨s, hs, .inl ((h s).mpr rfl)⟩).2
  rcases h1 with h1 | h1
  · exact (h _).mp h1
  · exact (h1 ⟨s, hs, (h s).mpr rfl⟩).elim

section Main

variable [TransitiveModel N]

theorem Term.pick {S c v : (ℕ → ZFSet.{u}) → Finset ℕ} {k : (ℕ → ZFSet.{u}) → ℕ} (hS : Term N S)
    (hc : Term N c) (hv : Term N v) (hk : Term N k) :
    Term N (fun ρ ↦ pick (S ρ) (c ρ) (v ρ) (k ρ)) := by
  refine Term.least (.setOf ?_)
  have w (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) := .ofDef (.var i)
  refine .and (Term.finMem (w 0) hS.shift) (.or ?_ (.not (ex_coded (.and ?_ ?_))))
  · exact Term.finMem (Term.enc (.prodMk hv.shift (.prodMk hk.shift (w 0)))) hc.shift
  · exact Term.finMem (w 0) hS.shift.shift
  · exact Term.finMem (Term.enc (.prodMk hv.shift.shift (.prodMk hk.shift.shift (w 0))))
      hc.shift.shift

variable [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ] {J S : ℕ → Finset ℕ}
  {Z : (ℕ → Finset ℕ) → ℕ → Set Ω}

omit [MeasurableSpace Ω] in
private theorem differ_congr {s : Finset ℕ} {A A' B B' : ℕ → Set Ω} (h : ∀ k ∈ s, A k = A' k)
    (h' : ∀ k ∈ s, B k = B' k) : differ s A B = differ s A' B' := by
  ext ω
  exact exists_congr fun k ↦ and_congr_right fun hk ↦ by rw [h k hk, h' k hk]

/-- Random sets formed from two pairs of random sets which are close to each other are close. -/
private theorem differ_op_le (s : Finset ℕ) {A A' B B' C C' : ℕ → Set Ω}
    (h : ∀ k ω, (ω ∈ A k ↔ ω ∈ A' k) → (ω ∈ B k ↔ ω ∈ B' k) → (ω ∈ C k ↔ ω ∈ C' k)) :
    μ.real (differ s C C') ≤ μ.real (differ s A A') + μ.real (differ s B B') := by
  refine (measureReal_mono ?_).trans (measureReal_union_le _ _)
  rintro ω ⟨k, hk, hne⟩
  by_cases h1 : ω ∈ A k ↔ ω ∈ A' k
  · exact .inr ⟨k, hk, fun h2 ↦ hne (h k ω h1 h2)⟩
  · exact .inl ⟨k, hk, h1⟩

omit [MeasurableSpace Ω] in
/-- The relation `Over` between definable sets is definable. -/
theorem Term.over {T : (ℕ → ZFSet.{u}) → Finset ℕ} {b K : (ℕ → ZFSet.{u}) → Finset ℕ}
    (hS : RealFun N S) (hT : Term N T) (hb : Term N b) (hK : Term N K) :
    DefinablePred N (fun ρ ↦ Over (T ρ) S (b ρ) (K ρ)) := by
  have w (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) := .ofDef (.var i)
  refine all_coded (.imp (Term.finMem (w 0) hT.shift) (all_coded (.imp
    (Term.finMem (w 0) (Term.app hS (w 1))) (.iff ?_ (Term.finMem (w 1) hK.shift.shift)))))
  exact Term.finMem (Term.enc (α := ℕ × ℕ) (.prodMk (w 1) (w 0))) hb.shift.shift

omit [MeasurableSpace Ω] in
/-- Finitely many values are given by a table. -/
private theorem exists_table_pick (J : Finset ℕ) (m : ℕ) {τ : Finset ℕ → ℕ → ℕ}
    (hτ : ∀ v k, τ v k ∈ S k) : ∃ c : Finset ℕ, ∀ v ∈ (Finset.range m).powerset, ∀ k ∈ J,
      pick (S k) c v k = τ v k := by
  classical
  refine ⟨((Finset.range m).powerset ×ˢ J).image fun a ↦ Coded.enc (a.1, a.2, τ a.1 a.2),
    fun v hv k hk ↦ pick_eq (hτ v k) fun s' ↦ ?_⟩
  rw [Finset.mem_image]
  constructor
  · rintro ⟨⟨v', k'⟩, -, h⟩
    have h1 := congrArg (Coded.dec : ℕ → Finset ℕ × ℕ × ℕ) h
    rw [Coded.dec_enc, Coded.dec_enc] at h1
    obtain ⟨rfl, h2⟩ := Prod.mk.inj h1
    obtain ⟨rfl, h3⟩ := Prod.mk.inj h2
    exact h3.symm
  · rintro rfl
    exact ⟨(v, k), Finset.mem_product.mpr ⟨hv, hk⟩, rfl⟩

omit [IsFiniteMeasure μ] in
private theorem mul_small {q : ℕ} {x : ℝ} (h : x ≤ 1 / (q + 1)) : q * x ≤ 1 := by
  have h5 : (q : ℝ) * (1 / (q + 1)) ≤ 1 := by
    rw [mul_one_div, div_le_one (by positivity)]
    linarith
  exact (mul_le_mul_of_nonneg_left h q.cast_nonneg).trans h5

/-- The error of an operation applied to a lifting. -/
private theorem op_bound {q : ℕ} {s : Finset ℕ} {A A' B B' C C' D D' : ℕ → Set Ω}
    (hA : q * μ.real (differ s A A') ≤ 2) (hB : q * μ.real (differ s B B') ≤ 2)
    (hD : q * μ.real (differ s D D') ≤ 2) (hDC : μ.real (differ s D' C') ≤ 1 / (q + 1))
    (h : ∀ k ω, (ω ∈ A k ↔ ω ∈ A' k) → (ω ∈ B k ↔ ω ∈ B' k) → (ω ∈ C k ↔ ω ∈ C' k)) :
    q * μ.real (differ s D C) ≤ (7 : ℕ) := by
  have g5 := mul_small hDC
  have g6 := differ_op_le (μ := μ) s h
  rw [differ_comm s C C'] at g6
  have g7 := differ_le (μ := μ) s D D' C
  have g8 := differ_le (μ := μ) s D' C' C
  have g9 := mul_le_mul_of_nonneg_left (g7.trans (add_le_add_right (g8.trans
    (add_le_add_right g6 _)) _)) q.cast_nonneg
  simp only [mul_add] at g9
  push_cast
  linarith

omit [MeasurableSpace Ω] in
private theorem RealFun.fst {b : ℕ → Finset ℕ × Finset ℕ} (hb : RealFun N b) :
    RealFun N fun j ↦ (b j).1 :=
  have p : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
  STerm.real (.setOf (Term.eq p.snd (Term.fst (Term.app hb p.fst))))

private theorem RealFun.snd {b : ℕ → Finset ℕ × Finset ℕ} (hb : RealFun N b) :
    RealFun N fun j ↦ (b j).2 :=
  have p : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
  STerm.real (.setOf (Term.eq p.snd (Term.snd (Term.app hb p.fst))))

private theorem Term.symmDiff {f g : (ℕ → ZFSet.{u}) → Finset ℕ} (hf : Term N f) (hg : Term N g) :
    Term N (fun ρ ↦ symmDiff (f ρ) (g ρ)) := (hf.sdiff hg).union (hg.sdiff hf)

private theorem Term.finInter {f g : (ℕ → ZFSet.{u}) → Finset ℕ} (hf : Term N f)
    (hg : Term N g) : Term N (fun ρ ↦ f ρ ∩ g ρ) :=
  .finset (((Term.finMem (.ofDef (.var 0)) hf.shift).and
    (Term.finMem (.ofDef (.var 0)) hg.shift)).of_iff fun _ _ ↦ Finset.mem_inter.symm)

private theorem termN (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) := .ofDef (.var i)

private theorem termP (i : ℕ) :
    Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ × Finset ℕ) (ρ i)) := .ofDef (.var i)

omit [MeasurableSpace Ω] in
private theorem evTerm_differ {e : ℕ → Set Ω} (hJ : RealFun N J)
    {G H : ℕ × Finset ℕ × Finset ℕ → ℕ → Set Ω}
    (hG : EvTerm N e (fun ρ ↦ G (de _ (ρ 1)) (de ℕ (ρ 0))))
    (hH : EvTerm N e (fun ρ ↦ H (de _ (ρ 1)) (de ℕ (ρ 0)))) :
    EvTerm N e (fun ρ ↦ differ (J (de (ℕ × Finset ℕ × Finset ℕ) (ρ 0)).1) (G (de _ (ρ 0)))
      (H (de _ (ρ 0)))) :=
  EvTerm.differ (A := fun k ρ ↦ G (de _ (ρ 0)) k) (B := fun k ρ ↦ H (de _ (ρ 0)) k)
    (Term.app hJ (termP 0).fst) hG hH

variable {E : EventModel N μ} {q : ℕ} {F : ℕ × Finset ℕ × ℕ → Set Ω}

omit [MeasurableSpace Ω] in
private theorem evTerm_value {f : (ℕ → ZFSet.{u}) → Finset ℕ} (hf : Term N f) :
    EvTerm N (fun n ↦ F (Coded.dec n))
      (fun ρ ↦ F ((de (ℕ × Finset ℕ × Finset ℕ) (ρ 1)).1, f ρ, de ℕ (ρ 0))) :=
  EventModel.Fam.evTerm (A := F) (.prodMk (termP 1).fst (.prodMk hf (termN 0)))

/-- A good lifting respects symmetric differences. -/
private theorem bound_symmDiff (hJ : Blocks N J S) (hZ : IsHom N μ J S Z)
    (hF : E.Fam F) (hgood : ∀ b, RealFun N b → ∀ᶠ j in atTop,
      q * μ.real (differ (J j) (fun k ↦ F (j, b j, k)) (Z b)) ≤ 2) :
    ∀ᶠ j in atTop, ∀ x : Finset ℕ × Finset ℕ,
    q * μ.real (differ (J j) (fun k ↦ F (j, symmDiff x.1 x.2, k))
      (fun k ↦ {ω | ¬ (ω ∈ F (j, x.1, k) ↔ ω ∈ F (j, x.2, k))})) ≤ (7 : ℕ) := by
  refine E.eventually_all (e := fun n ↦ F (Coded.dec n)) (β := Finset ℕ × Finset ℕ) (q := q)
    (C := 7) hF (A := fun j x ↦ differ (J j) (fun k ↦ F (j, symmDiff x.1 x.2, k))
    (fun k ↦ {ω | ¬ (ω ∈ F (j, x.1, k) ↔ ω ∈ F (j, x.2, k))})) ?_ fun b hb ↦ ?_
  · refine evTerm_differ (G := fun x k ↦ F (x.1, symmDiff x.2.1 x.2.2, k))
      (H := fun x k ↦ {ω | ¬ (ω ∈ F (x.1, x.2.1, k) ↔ ω ∈ F (x.1, x.2.2, k))}) hJ.realJ
      (evTerm_value (Term.symmDiff (termP 1).snd.fst (termP 1).snd.snd)) ?_
    exact ((evTerm_value (termP 1).snd.fst).iff
      (evTerm_value (termP 1).snd.snd)).compl
  · have hb' : RealFun N fun j ↦ symmDiff (b j).1 (b j).2 := by
      have p' : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
      exact STerm.real (.setOf (Term.eq p'.snd
        (Term.symmDiff (Term.app hb p'.fst).fst (Term.app hb p'.fst).snd)))
    filter_upwards [hgood _ hb.fst, hgood _ hb.snd, hgood _ hb',
      hZ.symmDiff _ _ hb.fst hb.snd (1 / ((q : ℝ) + 1)) (by positivity)] with j g1 g2 g3 g4
    exact op_bound g1 g2 g3 g4 fun k ω a1 a2 ↦ by simp only [Set.mem_ofPred_eq, a1, a2]

/-- A good lifting respects intersections. -/
private theorem bound_inter (hJ : Blocks N J S) (hZ : IsHom N μ J S Z)
    (hF : E.Fam F) (hgood : ∀ b, RealFun N b → ∀ᶠ j in atTop,
      q * μ.real (differ (J j) (fun k ↦ F (j, b j, k)) (Z b)) ≤ 2) :
    ∀ᶠ j in atTop, ∀ x : Finset ℕ × Finset ℕ,
    q * μ.real (differ (J j) (fun k ↦ F (j, x.1 ∩ x.2, k))
      (fun k ↦ F (j, x.1, k) ∩ F (j, x.2, k))) ≤ (7 : ℕ) := by
  refine E.eventually_all (e := fun n ↦ F (Coded.dec n)) (β := Finset ℕ × Finset ℕ) (q := q)
    (C := 7) hF (A := fun j x ↦ differ (J j) (fun k ↦ F (j, x.1 ∩ x.2, k))
    (fun k ↦ F (j, x.1, k) ∩ F (j, x.2, k))) ?_ fun b hb ↦ ?_
  · refine evTerm_differ (G := fun x k ↦ F (x.1, x.2.1 ∩ x.2.2, k))
      (H := fun x k ↦ F (x.1, x.2.1, k) ∩ F (x.1, x.2.2, k)) hJ.realJ
      (evTerm_value (Term.finInter (termP 1).snd.fst (termP 1).snd.snd)) ?_
    exact (evTerm_value (termP 1).snd.fst).inter
      (evTerm_value (termP 1).snd.snd)
  · have hb' : RealFun N fun j ↦ (b j).1 ∩ (b j).2 := by
      have p' : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
      exact STerm.real (.setOf (Term.eq p'.snd
        (Term.finInter (Term.app hb p'.fst).fst (Term.app hb p'.fst).snd)))
    filter_upwards [hgood _ hb.fst, hgood _ hb.snd, hgood _ hb',
      hZ.inter _ _ hb.fst hb.snd (1 / ((q : ℝ) + 1)) (by positivity)] with j g1 g2 g3 g4
    exact op_bound g1 g2 g3 g4 fun k ω a1 a2 ↦ by simp only [Set.mem_inter_iff, a1, a2]

/-- A good lifting gives `K` for the set of all pairs over `K`. -/
private theorem bound_over (hJ : Blocks N J S) (hZ : IsHom N μ J S Z)
    (hF : E.Fam F) (hgood : ∀ b, RealFun N b → ∀ᶠ j in atTop,
      q * μ.real (differ (J j) (fun k ↦ F (j, b j, k)) (Z b)) ≤ 2) :
    ∀ᶠ j in atTop, ∀ x : Finset ℕ × Finset ℕ,
    q * μ.real ({_ω | Over (J j) S x.1 x.2} ∩
      differ (J j) (fun k ↦ F (j, x.1, k)) (fun k ↦ {_ω | k ∈ x.2})) ≤ (7 : ℕ) := by
  refine E.eventually_all (e := fun n ↦ F (Coded.dec n)) (β := Finset ℕ × Finset ℕ) (q := q)
    (C := 7) hF (A := fun j x ↦ {_ω | Over (J j) S x.1 x.2} ∩
    differ (J j) (fun k ↦ F (j, x.1, k)) (fun k ↦ {_ω | k ∈ x.2})) ?_ fun b hb ↦ ?_
  · refine (EvTerm.prop (Term.over hJ.realS (Term.app hJ.realJ (termP 0).fst) (termP 0).snd.fst
      (termP 0).snd.snd)).inter (evTerm_differ (G := fun x k ↦ F (x.1, x.2.1, k))
      (H := fun x k ↦ {_ω | k ∈ x.2.2}) hJ.realJ (evTerm_value (termP 1).snd.fst) ?_)
    exact EvTerm.prop (Term.finMem (termN 0) (termP 1).snd.snd)
  · filter_upwards [hgood _ hb.fst, hZ.over _ _ hb.fst hb.snd (1 / ((q : ℝ) + 1))
      (by positivity)] with j g1 g2
    by_cases hO : Over (J j) S (b j).1 (b j).2
    · have g3 := mul_small (g2 hO)
      have g4 := differ_le (μ := μ) (J j) (fun k ↦ F (j, (b j).1, k)) (Z fun j ↦ (b j).1)
        (fun k ↦ {_ω | k ∈ (b j).2})
      have g5 := mul_le_mul_of_nonneg_left g4 q.cast_nonneg
      rw [mul_add] at g5
      simp only [hO, Set.ofPred_true, Set.univ_inter]
      push_cast
      linarith
    · simp [hO]

/-- The set of the points at which the random points given by a table do not give the value of a
lifting. -/
private def tableError (J S : ℕ → Finset ℕ) (F : ℕ × Finset ℕ × ℕ → Set Ω)
    (e : ℕ → Set Ω) (j : ℕ) (a : ℕ × Finset ℕ) (β : Finset ℕ) : Set Ω :=
  differ (J j) (fun k ↦ {ω | Nat.pair k (pick (S k) a.2 (trace e a.1 ω) k) ∈ β})
    (fun k ↦ F (j, β, k))

private theorem exists_table_bound (hJ : Blocks N J S) (hZ : IsHom N μ J S Z)
    (hF : E.Fam F) (hgood : ∀ b, RealFun N b → ∀ᶠ j in atTop,
      q * μ.real (differ (J j) (fun k ↦ F (j, b j, k)) (Z b)) ≤ 2) :
    ∀ᶠ j in atTop, ∃ a, ∀ β,
      q * μ.real (tableError J S F (fun n ↦ F (Coded.dec n)) j a β) ≤ (700 : ℕ) := by
  let e : ℕ → Set Ω := fun n ↦ F (Coded.dec n)
  filter_upwards [bound_symmDiff hJ hZ hF hgood, bound_inter hJ hZ hF hgood,
    bound_over hJ hZ hF hgood] with j g1 g2 g3
  rcases q.eq_zero_or_pos with rfl | hq0
  · exact ⟨(0, ∅), fun β ↦ by simp⟩
  have hq1 : (0 : ℝ) < q := by exact_mod_cast hq0
  have hle {x : ℝ} (h : q * x ≤ (7 : ℕ)) : x ≤ 7 / q := by
    rw [le_div_iff₀ hq1, mul_comm]
    exact_mod_cast h
  have hdec : ∀ β k, e (Coded.enc (j, β, k)) = F (j, β, k) := fun β k ↦ by
    simp only [e, Coded.dec_enc]
  obtain ⟨m, τ, hτ, hβ⟩ := exists_points_at (μ := μ) (e := e) (J := J j) (S := S)
    (c := fun β k ↦ Coded.enc (j, β, k)) (E.meas e hF) hJ.nonempty (δ := 7 / q)
    (fun β β' ↦ by simpa only [hdec] using hle (g1 (β, β')))
    (fun β β' ↦ by simpa only [hdec] using hle (g2 (β, β')))
    (fun β K hO ↦ by
      have := hle (g3 (β, K))
      simpa only [hdec, hO, Set.ofPred_true, Set.univ_inter] using this)
  obtain ⟨c, hc⟩ := exists_table_pick (J j) m hτ
  refine ⟨(m, c), fun β ↦ ?_⟩
  have hP : tableError J S F e j (m, c) β = differ (J j)
      (fun k ↦ {ω | Nat.pair k (τ (trace e m ω) k) ∈ β}) (fun k ↦ e (Coded.enc (j, β, k))) := by
    refine differ_congr (fun k hk ↦ ?_) fun k _ ↦ (hdec β k).symm
    ext ω
    have := hc (trace e m ω) (trace_mem e m ω) k hk
    simp only [Set.mem_ofPred_eq, this]
  rw [hP]
  have := mul_le_mul_of_nonneg_left (hβ β) q.cast_nonneg
  refine this.trans (le_of_eq ?_)
  push_cast
  field_simp
  norm_num

omit [IsFiniteMeasure μ] in
private theorem real_table_bound (hJ : Blocks N J S) (hF : E.Fam F) :
    Real N {x : ℕ × ℕ × Finset ℕ | ∀ β : Finset ℕ, ¬ ((700 : ℕ) : ℝ) <
      q * μ.real (tableError J S F (fun n ↦ F (Coded.dec n)) x.1 x.2 β)} := by
  have x (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × Finset ℕ) (ρ i)) := .ofDef (.var i)
  have f (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Finset ℕ) (ρ i)) := .ofDef (.var i)
  refine STerm.real (.setOf (all_coded (.not (E.lt_measure hF ?_ (.const 700) (.const q)))))
  refine EvTerm.differ (Term.app hJ.realJ (x 1).fst) ?_
    (EventModel.Fam.evTerm (A := F) (.prodMk (x 2).fst (.prodMk (f 1) (termN 0))))
  refine EvTerm.of_trace (P := fun v ρ ↦ Nat.pair (de ℕ (ρ 0)) (pick (S (de ℕ (ρ 0)))
    (de (ℕ × ℕ × Finset ℕ) (ρ 2)).2.2 v (de ℕ (ρ 0))) ∈ de (Finset ℕ) (ρ 1)) (x 2).snd.fst ?_
  exact Term.finMem (Term.enc (α := ℕ × ℕ) (.prodMk (termN 1)
    (Term.pick (Term.app hJ.realS (termN 1)) (x 3).snd.snd (f 0) (termN 1)))) (f 2)

/-- **Liftings given by points.** If one lifting is good for all sequences in the model, then the
random sets `Z b` are given by random points `θ k ∈ S k`, except on small sets. The error grows by
a constant factor. -/
theorem exists_points (hJ : Blocks N J S) (hZ : IsHom N μ J S Z) (hF : E.Fam F)
    (hgood : ∀ b, RealFun N b → ∀ᶠ j in atTop,
      q * μ.real (differ (J j) (fun k ↦ F (j, b j, k)) (Z b)) ≤ 2) :
    ∃ θ : ℕ → Ω → ℕ, (∀ k ω, θ k ω ∈ S k) ∧ E.Fam (fun a : ℕ × ℕ ↦ {ω | θ a.1 ω = a.2}) ∧
      ∀ b, RealFun N b → ∀ᶠ j in atTop,
        q * μ.real (differ (J j) (fun k ↦ {ω | Nat.pair k (θ k ω) ∈ b j}) (Z b)) ≤ 702 := by
  classical
  let e : ℕ → Set Ω := fun n ↦ F (Coded.dec n)
  have he : e ∈ E.seqs := hF
  have hq : (0 : ℝ) ≤ q := q.cast_nonneg
  have h4 := exists_table_bound hJ hZ hF hgood
  have hR := real_table_bound (q := q) hJ hF
  obtain ⟨a, ha, haR⟩ := exists_real_choice hR
  let bl (k : ℕ) : ℕ := least {j | k ∈ J j}
  have hbl : ∀ {j k}, k ∈ J j → bl k = j := fun {j k} hk ↦
    hJ.disjoint _ _ k (least_mem (S := {j | k ∈ J j}) ⟨j, hk⟩) hk
  refine ⟨fun k ω ↦ pick (S k) (a (bl k)).2 (trace e (a (bl k)).1 ω) k,
    fun k ω ↦ pick_mem (hJ.nonempty k) _ _ _, E.fam he ?_, fun b hb ↦ ?_⟩
  · have x (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ i)) := .ofDef (.var i)
    have hbl' : Term N (fun ρ : ℕ → ZFSet.{u} ↦ bl (de (ℕ × ℕ) (ρ 0)).1) :=
      Term.least (.setOf (Term.finMem (x 1).fst (Term.app hJ.realJ (termN 0))))
    have ha' : Term N (fun ρ : ℕ → ZFSet.{u} ↦ a (bl (de (ℕ × ℕ) (ρ 0)).1)) := Term.app ha hbl'
    refine EvTerm.of_trace (P := fun v ρ ↦ pick (S (de (ℕ × ℕ) (ρ 0)).1)
      (a (bl (de (ℕ × ℕ) (ρ 0)).1)).2 v (de (ℕ × ℕ) (ρ 0)).1 = (de (ℕ × ℕ) (ρ 0)).2) ha'.fst ?_
    exact Term.eq (Term.pick (Term.app hJ.realS (x 1).fst) ha'.shift.snd (.ofDef (.var 0))
      (x 1).fst) (x 1).snd
  · filter_upwards [hgood b hb, h4] with j g1 g2
    have g3 : q * μ.real (differ (J j)
        (fun k ↦ {ω | Nat.pair k (pick (S k) (a j).2 (trace e (a j).1 ω) k) ∈ b j})
        (fun k ↦ F (j, b j, k))) ≤ (700 : ℕ) := by
      obtain ⟨x, hx⟩ := g2
      exact not_lt.mp (haR j ⟨x, fun β ↦ not_lt.mpr (hx β)⟩ (b j))
    have g4 := mul_le_mul_of_nonneg_left (differ_le (μ := μ) (J j)
      (fun k ↦ {ω | Nat.pair k (pick (S k) (a j).2 (trace e (a j).1 ω) k) ∈ b j})
      (fun k ↦ F (j, b j, k)) (Z b)) hq
    rw [differ_congr (A' := fun k ↦
      {ω | Nat.pair k (pick (S k) (a j).2 (trace e (a j).1 ω) k) ∈ b j}) (B' := Z b)
      (fun k hk ↦ by rw [hbl hk]) fun _ _ ↦ rfl]
    rw [mul_add] at g4
    push_cast at g3
    linarith

end Main

end TopologyByExample.RandomAutomorphisms
