/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InductiveCompactaLinkedSteps
public import TopologyByExample.Theorems.Consolidated.GeneralLayer016

/-!
# A family of incomparable OK ultrafilters indexed by all binary sequences of length continuum

The recursion has `𝔠` stages. At each stage the new sets are chosen from the family of the sets
chosen before, and do not depend on the ultrafilter which is being built; since the steps of
`exists_map_step` and `exists_sequence_step` serve all filters based on that family at once, every
function `x` from the stages to `Bool` gives a chain of based filters. A stage which belongs to a
map `h` and an index `e` puts `V (x e)` in the filter of `x`, and either the complement of
`h ⁻¹' V (!x e)` or a fibre of `h`. So the ultrafilters of `x` and `y` are incomparable in the
Rudin–Keisler order if `x ≠ y`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.IncomparablePoints

open TopologyByExample.LinkedFilters
open TopologyByExample.OpenProblems.Solutions.TbeOp0276 (selfMaps_cardinal_le)

variable {ι α κ : Type} {A : ι → ι → ℕ → Set α}

/-- The requirements: a map together with an index, or a sequence of sets. -/
abbrev Req (α : Type) : Type := (Stage × (α → α)) ⊕ (ℕ → Set α)

/-- A requirement is met for the function `x`. -/
@[expose] def Handled (κ : Type) (x : Stage → Bool) : Req α → (Bool → Set α) → Filter α → Prop
  | Sum.inl (e, h), V, F => MapHandled h V (x e) F
  | Sum.inr U, _, F => SequenceHandled κ F (decreasingSequence U)

theorem Handled.mono {x : Stage → Bool} {r : Req α} {V : Bool → Set α} {F G : Filter α}
    (h : Handled κ x r V F) (hG : G ≤ F) : Handled κ x r V G := by
  rcases r with ⟨e, f⟩ | U
  · exact ⟨hG h.1, h.2.imp (fun h ↦ hG h) fun ⟨a, ha⟩ ↦ ⟨a, hG ha⟩⟩
  · exact SequenceHandled.mono h hG

theorem exists_schedule [Countable α] : ∃ e : Stage → Req α, Function.Surjective e := by
  have h : #(Req α) ≤ #Stage := by
    rw [BernsteinRecursion.cardinal_index, mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id,
      BernsteinRecursion.cardinal_index]
    refine (add_le_add (mul_le_mul' le_rfl selfMaps_cardinal_le) sequences_cardinal_le).trans ?_
    simp
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- One stage, for all based filters. -/
theorem exists_step (hι : #ι = 𝔠) (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite) [Countable α]
    (j : κ ↪ ι) (D : Set (Set α)) (r : Req α) :
    ∃ q : Set (Set α) × (Bool → Set α), #q.1 ≤ max ℵ₀ #κ ∧ (#D < 𝔠 →
      ∀ x F, Based A D F → ∃ F' ≤ F, Based A (D ∪ q.1) F' ∧ Handled κ x r q.2 F') := by
  by_cases hD : #D < 𝔠
  swap
  · exact ⟨(∅, fun _ ↦ ∅), by simp, fun h ↦ (hD h).elim⟩
  rcases r with ⟨e, h⟩ | U
  · obtain ⟨D', V, hD', hV⟩ := exists_map_step hι hfinite hD h
    exact ⟨(D', V), hD'.le_aleph0.trans (le_max_left _ _), fun _ x F hF ↦ hV F hF (x e)⟩
  · obtain ⟨V, hV⟩ := exists_sequence_step hι hmono hfinite j hD (decreasingSequence_antitone U)
    refine ⟨(range V ∪ range fun n ↦ (decreasingSequence U n)ᶜ, fun _ ↦ ∅), ?_,
      fun _ x F hF ↦ hV F hF⟩
    refine (mk_union_le _ _).trans (add_le_of_le (le_max_left _ _) ?_ ?_)
    · exact mk_range_le.trans (le_max_right _ _)
    · exact (countable_range _).le_aleph0.trans (le_max_left _ _)

/-- An initially independent matrix with `𝔠` rows and columns gives incomparable OK ultrafilters
for all functions from the stages to `Bool`. The index type `κ` of the OK property has fewer than
`𝔠` elements. -/
theorem exists_incomparable_family [Countable α] (hι : #ι = 𝔠) (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    (hA : ∀ p : Pattern ι, (p.realization A).Infinite) (hκ : #κ < 𝔠) :
    ∃ u : (Stage → Bool) → Ultrafilter α, (∀ x, (u x : Filter α) ≤ cofinite) ∧
      (∀ x, IsOKUltrafilter κ (u x)) ∧ ∀ x y, x ≠ y → ∀ f : α → α, (u x).map f ≠ u y := by
  classical
  obtain ⟨j⟩ : Nonempty (κ ↪ ι) := by
    rw [← Cardinal.le_def, hι]
    exact hκ.le
  obtain ⟨t, ht⟩ := exists_schedule (α := α)
  choose q hq hqs using exists_step (A := A) hι hmono hfinite j
  -- the sets chosen at each stage
  let data : Stage → Set (Set α) × (Bool → Set α) :=
    wellFounded_lt.fix fun a old ↦ q (⋃ b : Iio a, (old b.val b.property).1) (t a)
  let D (a : Stage) : Set (Set α) := ⋃ b : Iio a, (data b.val).1
  have hdata (a : Stage) : data a = q (D a) (t a) := wellFounded_lt.fix_eq _ a
  have hmax : max ℵ₀ #κ < 𝔠 := max_lt aleph0_lt_continuum hκ
  have hD (a : Stage) : #(D a) < 𝔠 := by
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum
      (BernsteinRecursion.cardinal_initial a) ((ciSup_le' fun b ↦ ?_).trans_lt hmax))
    rw [hdata]
    exact hq _ _
  have hstep (a : Stage) (x : Stage → Bool) (F : Filter α) : ∃ F' ≤ F, Based A (D a) F →
      Based A (D a ∪ (data a).1) F' ∧ Handled κ x (t a) (data a).2 F' := by
    by_cases hF : Based A (D a) F
    · obtain ⟨F', h1, h2⟩ := hqs (D a) (t a) (hD a) x F hF
      rw [← hdata] at h2
      exact ⟨F', h1, fun _ ↦ h2⟩
    · exact ⟨F, le_rfl, fun h ↦ (hF h).elim⟩
  choose ext hext hexts using hstep
  -- the filters for `x`
  let G (x : Stage → Bool) : Stage → Filter α := wellFounded_lt.fix fun a old ↦
    ext a x (⨅ b : Option (Iio a), b.elim (posFilter A) fun b ↦ old b.val b.property)
  let P (x : Stage → Bool) (a : Stage) : Filter α :=
    ⨅ b : Option (Iio a), b.elim (posFilter A) fun b ↦ G x b.val
  have hG (x : Stage → Bool) (a : Stage) : G x a = ext a x (P x a) := wellFounded_lt.fix_eq _ a
  have hGP (x : Stage → Bool) (a : Stage) : G x a ≤ P x a := (hG x a).le.trans (hext a x _)
  have hG0 (x : Stage → Bool) (a : Stage) : G x a ≤ posFilter A :=
    (hGP x a).trans (iInf_le _ none)
  have hanti (x : Stage → Bool) : Antitone (G x) := by
    intro b a hba
    rcases hba.eq_or_lt with rfl | h
    · exact le_rfl
    · exact (hGP x a).trans (iInf_le (fun b : Option (Iio a) ↦
        b.elim (posFilter A) fun b ↦ G x b.val) (some ⟨b, h⟩))
  have hdir (x : Stage → Bool) {τ : Type} [LinearOrder τ] (g : τ → Stage) (hg : Monotone g) :
      Directed (· ≥ ·) fun b : Option τ ↦ b.elim (posFilter A) fun b ↦ G x (g b) := by
    rintro (_ | b) (_ | c)
    · exact ⟨none, le_rfl, le_rfl⟩
    · exact ⟨some c, hG0 x _, le_rfl⟩
    · exact ⟨some b, le_rfl, hG0 x _⟩
    · exact ⟨some (max b c), hanti x (hg (le_max_left _ _)), hanti x (hg (le_max_right _ _))⟩
  have hP (x : Stage → Bool) (a : Stage) : Based A (D a) (P x a) := by
    refine wellFounded_lt.induction (C := fun a ↦ Based A (D a) (P x a)) a fun a ih ↦ ?_
    have h1 (b : Option (Iio a)) : Based A
        (b.elim ∅ fun b ↦ D b.val ∪ (data b.val).1) (b.elim (posFilter A) fun b ↦ G x b.val) := by
      cases b with
      | none => exact based_posFilter hA _
      | some b =>
        change Based A _ (G x b.val)
        rw [hG]
        exact (hexts b.val x _ (ih b.val b.property)).1
    refine (Based.iInf h1 (hdir x Subtype.val fun _ _ h ↦ h)).mono (iUnion_subset ?_)
    rintro (_ | b)
    · exact empty_subset _
    · refine union_subset (iUnion_subset fun c ↦ ?_) ?_
      · exact subset_iUnion (fun b : Iio a ↦ (data b.val).1)
          ⟨c.val, mem_Iio.2 (lt_trans (mem_Iio.1 c.property) (mem_Iio.1 b.property))⟩
      · exact subset_iUnion (fun b : Iio a ↦ (data b.val).1) b
  have hhand (x : Stage → Bool) (a : Stage) : Handled κ x (t a) (data a).2 (G x a) := by
    rw [hG]
    exact (hexts a x _ (hP x a)).2
  let L (x : Stage → Bool) : Filter α :=
    ⨅ b : Option Stage, b.elim (posFilter A) fun b ↦ G x b
  have hL (x : Stage → Bool) : (L x).NeBot := by
    refine iInf_neBot_of_directed' (hdir x id monotone_id) ?_
    rintro (_ | a)
    · exact posFilter_neBot hA
    · change (G x a).NeBot
      rw [hG]
      exact (hexts a x _ (hP x a)).1.neBot
  let u (x : Stage → Bool) : Ultrafilter α := Ultrafilter.of (L x)
  have huL (x : Stage → Bool) : (u x : Filter α) ≤ L x := Ultrafilter.of_le _
  have hu (x : Stage → Bool) (a : Stage) : Handled κ x (t a) (data a).2 (u x) :=
    (hhand x a).mono ((huL x).trans (iInf_le _ (some a)))
  have hfree (x : Stage → Bool) : (u x : Filter α) ≤ cofinite :=
    ((huL x).trans (iInf_le _ none)).trans posFilter_le_cofinite
  refine ⟨u, hfree, fun x U hU ↦ ?_, fun x y hxy f hf ↦ ?_⟩
  · obtain ⟨a, ha⟩ := ht (Sum.inr U)
    have h1 : SequenceHandled κ (u x : Filter α) (decreasingSequence U) := by
      simpa only [ha, Handled] using hu x a
    rcases h1 with ⟨n, hn⟩ | ⟨V, hV, hVU⟩
    · exact (compl_notMem (decreasingSequence_mem hU n) hn).elim
    · refine ⟨V, hV, fun E hE ↦ (hVU E hE).subset ?_⟩
      exact sdiff_subset_sdiff_right (decreasingSequence_subset U E.card)
  · obtain ⟨e, he⟩ := Function.ne_iff.1 hxy
    obtain ⟨a, ha⟩ := ht (Sum.inl (e, f))
    have hx : MapHandled f (data a).2 (x e) (u x) := by simpa only [ha, Handled] using hu x a
    have hy : MapHandled f (data a).2 (y e) (u y) := by simpa only [ha, Handled] using hu y a
    have hye : y e = !x e := by
      cases h1 : x e <;> cases h2 : y e <;> simp_all
    rw [hye] at hy
    have h1 : f ⁻¹' (data a).2 (!x e) ∈ u x := by
      rw [← Ultrafilter.mem_map, hf]
      exact hy.1
    rcases hx.2 with h2 | ⟨c, hc⟩
    · exact compl_notMem h1 h2
    · have h2 : {c} ∈ u y := by
        rw [← hf]
        exact Ultrafilter.mem_map.2 hc
      exact compl_notMem h2 (hfree y (finite_singleton c).compl_mem_cofinite)

end TopologyByExample.OpenProblems.Resolved.IncomparablePoints

end
