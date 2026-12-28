/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSplit
public import TopologyByExample.OpenProblems.Resolved.CountableHitting

/-!
# A dichotomy for sequences of Borel sets

Let `c` be a Borel map from a standard Borel space to the Cantor space, regarded as a division of
the space into columns, let `X` be a set of points and `D` a set of fewer than continuum many
columns that contains the columns of `X`. A finite set is allowed if any two of its points in a
common column are related by a fixed relation. Suppose that the union of every finite subset of `X`
with every allowed set outside the columns in `D` is contained in infinitely many members of a
sequence of Borel sets. Then the indices can be divided into two parts such that the same holds for
the members with index in each part, except that countably many further columns have to be avoided.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.SplitPowers

variable {S : Type} (c : S → ℕ → Bool) (R : S → S → Prop) (U : ℕ → Set S)

/-- Distinct points of the set in the same column are related. -/
def Allowed (F : Finset S) : Prop := ∀ x ∈ F, ∀ y ∈ F, x ≠ y → c x = c y → R x y

/-- The indices of the sets that contain a finite set. -/
def trace (t : Finset S) : Set ℕ := {n | (↑t : Set S) ⊆ U n}

/-- A set of indices divides the trace of a finite set into two infinite parts. -/
def Halves (B : Set ℕ) (t : Finset S) : Prop :=
  {n | n ∈ B ∧ n ∈ trace U t}.Infinite ∧ {n | n ∉ B ∧ n ∈ trace U t}.Infinite

variable {c R U}

theorem Allowed.union [DecidableEq S] {F G : Finset S} (hF : Allowed c R F) (hG : Allowed c R G)
    (hd : ∀ x ∈ F, ∀ y ∈ G, c x ≠ c y) : Allowed c R (F ∪ G) := by
  intro x hx y hy hne h
  rcases Finset.mem_union.mp hx with hx | hx <;> rcases Finset.mem_union.mp hy with hy | hy
  · exact hF x hx y hy hne h
  · exact (hd x hx y hy h).elim
  · exact (hd y hy x hx h.symm).elim
  · exact hG x hx y hy hne h

theorem allowed_singleton (x : S) : Allowed c R {x} := by
  intro y hy z hz hne
  exact (hne ((Finset.mem_singleton.mp hy).trans (Finset.mem_singleton.mp hz).symm)).elim

theorem trace_union [DecidableEq S] (s t : Finset S) : trace U (s ∪ t) = trace U s ∩ trace U t := by
  ext n
  simp [trace]

/-- If no division of the indices works, then all finite sets outside the columns in `D`, and not
only the allowed ones, are contained in infinitely many of the sets. -/
theorem infinite_trace [DecidableEq S] {X : Set S} {D : Set (ℕ → Bool)}
    (h : ∀ E F : Finset S, ↑E ⊆ X → Allowed c R F → (∀ x ∈ F, c x ∉ D) →
      (trace U (E ∪ F)).Infinite)
    (hno : ∀ (B : Set ℕ) (H : Set (ℕ → Bool)), H.Countable → ∃ E F : Finset S, ↑E ⊆ X ∧
      Allowed c R F ∧ (∀ x ∈ F, c x ∉ D ∪ H) ∧ ¬Halves U B (E ∪ F))
    {t : Finset S} (ht : ∀ x ∈ t, x ∈ X ∨ c x ∉ D) : (trace U t).Infinite := by
  let Big (B : Set ℕ) : Prop := ∀ H : Set (ℕ → Bool), H.Countable → ∃ E F : Finset S, ↑E ⊆ X ∧
    Allowed c R F ∧ (∀ x ∈ F, c x ∉ D ∪ H) ∧ (trace U (E ∪ F) \ B).Finite
  have ha (B : Set ℕ) : Big B ∨ Big Bᶜ := by
    by_contra! hc
    obtain ⟨h1, h2⟩ := hc
    simp only [Big, not_forall] at h1 h2
    obtain ⟨H, hH, h1⟩ := h1
    obtain ⟨H', hH', h2⟩ := h2
    obtain ⟨E, F, hE, hF, hFD, hB⟩ := hno B (H ∪ H') (hH.union hH')
    rcases not_and_or.mp hB with hB | hB
    · refine h2 ⟨E, F, hE, hF, fun x hx hxD ↦ hFD x hx (hxD.imp_right .inr), ?_⟩
      exact (not_infinite.mp hB).subset fun n hn ↦ ⟨not_not.mp hn.2, hn.1⟩
    · refine h1 ⟨E, F, hE, hF, fun x hx hxD ↦ hFD x hx (hxD.imp_right .inl), ?_⟩
      exact (not_infinite.mp hB).subset fun n hn ↦ ⟨hn.2, hn.1⟩
  have hb {B B' : Set ℕ} (hB : Big B) (hB' : Big B') : Big (B ∩ B') := by
    intro H hH
    obtain ⟨E, F, hE, hF, hFD, hEF⟩ := hB H hH
    obtain ⟨E', F', hE', hF', hFD', hEF'⟩ :=
      hB' (H ∪ c '' F) (hH.union (F.countable_toSet.image c))
    refine ⟨E ∪ E', F ∪ F', by simp [hE, hE'], hF.union hF' fun x hx y hy hxy ↦
      hFD' y hy (.inr (.inr ⟨x, hx, hxy⟩)), fun x hx hxD ↦ ?_, (hEF.union hEF').subset ?_⟩
    · rcases Finset.mem_union.mp hx with hx | hx
      · exact hFD x hx hxD
      · exact hFD' x hx (hxD.imp_right .inl)
    · rintro n ⟨hn, hnB⟩
      simp only [trace_union, mem_inter_iff] at hn hnB ⊢
      by_cases h1 : n ∈ B
      · exact .inr ⟨⟨hn.1.2, hn.2.2⟩, fun h2 ↦ hnB ⟨h1, h2⟩⟩
      · exact .inl ⟨⟨hn.1.1, hn.2.1⟩, h1⟩
  have hb' {B : Set ℕ} (hB : Big B) {E F : Finset S} (hE : ↑E ⊆ X) (hF : Allowed c R F)
      (hFD : ∀ x ∈ F, c x ∉ D) : (trace U (E ∪ F) ∩ B).Infinite := by
    obtain ⟨E', F', hE', hF', hFD', hEF⟩ := hB (c '' F) (F.countable_toSet.image c)
    have h1 := h (E ∪ E') (F ∪ F') (by simp [hE, hE'])
      (hF.union hF' fun x hx y hy hxy ↦ hFD' y hy (.inr ⟨x, hx, hxy⟩)) fun x hx ↦
        (Finset.mem_union.mp hx).elim (hFD x) fun hx hxD ↦ hFD' x hx (.inl hxD)
    refine (h1.sdiff hEF).mono fun n hn ↦ ?_
    simp only [trace_union, mem_sdiff, mem_inter_iff] at hn ⊢
    exact ⟨⟨hn.1.1.1, hn.1.2.1⟩, by_contra fun hc ↦ hn.2 ⟨⟨hn.1.1.2, hn.1.2.2⟩, hc⟩⟩
  have hd (x : S) (hx : x ∈ X ∨ c x ∉ D) : Big (trace U {x}) := by
    refine (ha _).resolve_right fun hc ↦ ?_
    have h1 : (trace U ({x} : Finset S) ∩ (trace U {x})ᶜ).Infinite := by
      rcases hx with hx | hx
      · simpa using hb' hc (E := {x}) (F := ∅) (by simpa using hx) (by simp [Allowed]) (by simp)
      · simpa using hb' hc (E := ∅) (F := {x}) (by simp) (allowed_singleton x) (by simpa using hx)
    simp at h1
  have he : Big (trace U t) := by
    induction t using Finset.induction_on with
    | empty => exact fun H _ ↦ ⟨∅, ∅, by simp, by simp [Allowed], by simp, by simp⟩
    | insert x t _ ih =>
      rw [Finset.insert_eq, trace_union]
      exact hb (hd x (ht x (Finset.mem_insert_self x t)))
        (ih fun y hy ↦ ht y (Finset.mem_insert_of_mem hy))
  simpa [trace] using hb' he (E := ∅) (F := ∅) (by simp) (by simp [Allowed]) (by simp)

/-- If a set has only countably many points in each column, then it has only countably many points
in countably many columns. -/
theorem countable_columns {X : Set S} (hX : ∀ d, {x | x ∈ X ∧ c x = d}.Countable)
    {H : Set (ℕ → Bool)} (hH : H.Countable) : {x | x ∈ X ∧ c x ∈ H}.Countable := by
  have : {x | x ∈ X ∧ c x ∈ H} = ⋃ d ∈ H, {x | x ∈ X ∧ c x = d} := by
    ext x
    simp [and_comm]
  rw [this]
  exact hH.biUnion fun d _ ↦ hX d

/-- The countably many columns can be chosen independently of the finite set, if this is contained
in the columns. -/
theorem exists_closed_columns [DecidableEq S] {X : Set S}
    (hX : ∀ d, {x | x ∈ X ∧ c x = d}.Countable)
    (h : ∀ E : Finset S, ↑E ⊆ X → ∃ H : Set (ℕ → Bool), H.Countable ∧
      ∀ G : Finset S, (∀ x ∈ G, c x ∉ H) → (trace U (E ∪ G)).Infinite) :
    ∃ H : Set (ℕ → Bool), H.Countable ∧ ∀ E G : Finset S, ↑E ⊆ X → (∀ x ∈ E, c x ∈ H) →
      (∀ x ∈ G, c x ∉ H) → (trace U (E ∪ G)).Infinite := by
  choose! K hK hKs using h
  let T (H : Set (ℕ → Bool)) : Set (Finset S) := {E | (↑E : Set S) ⊆ {x | x ∈ X ∧ c x ∈ H}}
  have hT {H : Set (ℕ → Bool)} (hH : H.Countable) : (T H).Countable := by
    have h1 := countable_columns hX hH
    refine ((countable_ofPred_finite_subset h1).preimage (Finset.coe_injective (α := S))).mono ?_
    exact fun E hE ↦ ⟨E.finite_toSet, hE⟩
  let Hs : ℕ → Set (ℕ → Bool) := Nat.rec ∅ fun _ H ↦ H ∪ ⋃ E ∈ T H, K E
  have hHs (n) : Hs (n + 1) = Hs n ∪ ⋃ E ∈ T (Hs n), K E := rfl
  have hHc (n) : (Hs n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union ((hT ih).biUnion fun E hE ↦ hK E fun x hx ↦ (hE hx).1)
  have hm : Monotone Hs := monotone_nat_of_le_succ fun n ↦ subset_union_left
  refine ⟨⋃ n, Hs n, countable_iUnion hHc, fun E G hE hEH hG ↦ hKs E hE G fun x hx hxK ↦ ?_⟩
  have h1 : ∃ n, ∀ x ∈ E, c x ∈ Hs n := by
    choose! n hn using fun x hx ↦ mem_iUnion.mp (hEH x hx)
    exact ⟨E.sup n, fun x hx ↦ hm (Finset.le_sup hx) (hn x hx)⟩
  obtain ⟨n, hn⟩ := h1
  exact hG x hx (mem_iUnion.mpr ⟨n + 1, .inr (mem_iUnion₂.mpr ⟨E, fun y hy ↦
    ⟨hE hy, hn y hy⟩, hxK⟩)⟩)

variable [MeasurableSpace S] [StandardBorelSpace S]

/-- For a given finite set it suffices to avoid countably many columns. -/
theorem exists_countable_columns [DecidableEq S] (hc : Measurable c)
    (hU : ∀ n, MeasurableSet (U n)) {D : Set (ℕ → Bool)} (hD : #D < continuum) (E : Finset S)
    (h : ∀ G : Finset S, (∀ x ∈ G, c x ∉ D) → (trace U (E ∪ G)).Infinite) :
    ∃ H : Set (ℕ → Bool), H.Countable ∧
      ∀ G : Finset S, (∀ x ∈ G, c x ∉ H) → (trace U (E ∪ G)).Infinite := by
  let P (k : ℕ) : Set (Fin k → S) := {x | ∃ M, ∀ n ≥ M, n ∈ trace U E → ∃ i, x i ∉ U n}
  have hP (k) : MeasurableSet (P k) := by
    simp only [P, ofPred_exists, ofPred_forall]
    refine .iUnion fun M ↦ .iInter fun n ↦ .iInter fun _ ↦ .iInter fun _ ↦ .iUnion fun i ↦ ?_
    exact (measurable_pi_apply i (hU n)).compl
  have hPi {k} {x : Fin k → S} (hx : x ∈ P k) : ¬(trace U (E ∪ Finset.univ.image x)).Infinite := by
    obtain ⟨M, hM⟩ := hx
    refine not_infinite.mpr ((finite_Iio M).subset fun n hn ↦ ?_)
    by_contra hnM
    rw [trace_union] at hn
    obtain ⟨i, hi⟩ := hM n (not_lt.mp hnM) hn.1
    exact hi (hn.2 (by simp))
  have hA (k) : AnalyticSet ((fun x : Fin k → S ↦ c ∘ x) '' P k) := by
    have h1 : Measurable fun (x : Fin k → S) i ↦ c (x i) := by fun_prop
    exact (hP k).analyticSet_image h1
  choose H hH hHs using fun k ↦ exists_countable_hitting (hA k) hD (by
    rintro _ ⟨x, hx, rfl⟩
    by_contra! hc
    refine hPi hx (h _ fun y hy ↦ ?_)
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hy
    exact hc i)
  refine ⟨⋃ k, H k, countable_iUnion hH, fun G hG ↦ ?_⟩
  by_contra hf
  let x (i : Fin G.card) : S := G.equivFin.symm i
  have hx : x ∈ P G.card := by
    obtain ⟨M, hM⟩ := (not_infinite.mp hf).bddAbove
    refine ⟨M + 1, fun n hn hnE ↦ ?_⟩
    by_contra! hc
    have h1 : n ∈ trace U (E ∪ G) := by
      rw [trace_union]
      exact ⟨hnE, fun y hy ↦ by simpa [x] using hc (G.equivFin ⟨y, hy⟩)⟩
    exact absurd (hM h1) (by omega)
  obtain ⟨i, hi⟩ := hHs _ _ (mem_image_of_mem _ hx)
  exact hG (x i) (G.equivFin.symm i).property (mem_iUnion.mpr ⟨_, hi⟩)

/-- The dichotomy: if all unions of finite subsets of `X` with allowed sets outside the columns in
`D` lie in infinitely many sets, then some set of indices halves all traces of such unions, except
for countably many further columns. -/
theorem exists_halving (hc : Measurable c) (hU : ∀ n, MeasurableSet (U n)) {X : Set S}
    {D : Set (ℕ → Bool)} (hD : #D < continuum) (hX : ∀ d, {x | x ∈ X ∧ c x = d}.Countable)
    [DecidableEq S]
    (h : ∀ E F : Finset S, ↑E ⊆ X → Allowed c R F → (∀ x ∈ F, c x ∉ D) →
      (trace U (E ∪ F)).Infinite) :
    ∃ (B : Set ℕ) (H : Set (ℕ → Bool)), H.Countable ∧ ∀ E F : Finset S, ↑E ⊆ X →
      Allowed c R F → (∀ x ∈ F, c x ∉ D ∪ H) → Halves U B (E ∪ F) := by
  classical
  by_contra! hno
  obtain ⟨H, hH, hHs⟩ := exists_closed_columns hX fun E hE ↦
    exists_countable_columns hc hU hD E fun G hG ↦ infinite_trace h hno fun x hx ↦
      (Finset.mem_union.mp hx).imp (fun h ↦ hE h) (hG x)
  let P : Set S := {x | c x ∉ H} ∪ {x | x ∈ X ∧ c x ∈ H}
  have hP : MeasurableSet P := by
    exact (hc hH.measurableSet).compl.union (countable_columns hX hH).measurableSet
  have := hP.standardBorel
  obtain ⟨B, hB⟩ := AnalyticSplitting.exists_split_of_borel (X := P)
    (U := fun n ↦ Subtype.val ⁻¹' U n) (fun n ↦ measurable_subtypeVal (hU n)) fun t ↦ by
      have h1 := hHs ((t.image Subtype.val).filter fun x ↦ c x ∈ H)
        ((t.image Subtype.val).filter fun x ↦ c x ∉ H) (fun x hx ↦ by
          obtain ⟨hx, hxH⟩ := Finset.mem_filter.mp hx
          obtain ⟨y, -, rfl⟩ := Finset.mem_image.mp hx
          exact (y.property.resolve_left (not_not.mpr hxH)).1)
        (fun x hx ↦ (Finset.mem_filter.mp hx).2) fun x hx ↦ (Finset.mem_filter.mp hx).2
      rw [Finset.filter_union_filter_not_eq] at h1
      exact h1.mono fun n (hn : n ∈ trace U (t.image Subtype.val)) x hx ↦
        hn (Finset.mem_coe.mpr (Finset.mem_image_of_mem _ hx))
  obtain ⟨E, F, hE, hF, hFD, hEF⟩ := hno B H hH
  have hsub : ∀ x ∈ E ∪ F, x ∈ P := by
    intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · by_cases h1 : c x ∈ H
      · exact .inr ⟨hE hx, h1⟩
      · exact .inl h1
    · exact .inl fun h1 ↦ hFD x hx (.inr h1)
  have h1 (n) : (↑((E ∪ F).subtype (· ∈ P)) : Set P) ⊆ Subtype.val ⁻¹' U n ↔
      n ∈ trace U (E ∪ F) := by
    constructor
    · exact fun h x hx ↦ h (show (⟨x, hsub x hx⟩ : P) ∈ _ from by simpa using hx)
    · exact fun h x hx ↦ h (by simpa using hx)
  have h2 := hB ((E ∪ F).subtype (· ∈ P))
  simp only [h1] at h2
  exact hEF h2

end TopologyByExample.OpenProblems.Resolved.SplitPowers
