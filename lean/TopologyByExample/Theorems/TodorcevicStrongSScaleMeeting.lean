/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSOrderedTuples
public import TopologyByExample.Theorems.TodorcevicStrongSJointEscape
public import TopologyByExample.Theorems.TodorcevicStrongSBaireTuples

/-!
# The finite-power meeting lemma for the unbounded scale

The source's cofinal meeting property is proved from the actual unbounded
scale and ordinal code. A countable ambient approximation is bounded below
one ordinal. Uniform cofinal refinements fix the coding restrictions and
initial comparisons; simultaneous escape then supplies the actual pair.
Arbitrary prescribed finite prefixes can be retained in the conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.TodorcevicStrongS

/-- The first differing coordinate is identified by an equal prefix and unequal next value. -/
theorem firstDiff_eq_of_prefix {f g : ℕ → ℕ} {m : ℕ}
    (hp : ∀ n < m, f n = g n) (hm : f m ≠ g m) : PiNat.firstDiff f g = m := by
  have hfg : f ≠ g := fun h ↦ hm (congrFun h m)
  apply le_antisymm
  · by_contra! h
    exact hm (PiNat.apply_eq_of_lt_firstDiff h)
  · by_contra! h
    exact PiNat.apply_firstDiff_ne hfg (hp _ h)

/-- Cofinal scale tuples in an ambient closure meet the actual H sets, with prescribed prefixes. -/
theorem exists_meeting_of_cofinal_ambient_closure {ι : Type*} [Finite ι] [Nonempty ι]
    (f : OmegaOne → ℕ → ℕ) (hmono : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : CardinalCharacteristics.IsUnbounded (range f))
    (D F : Set (ι → OmegaOne)) (hDc : D.Countable)
    (hF : CofinalOn (fun x : ι → OmegaOne ↦ x) F)
    (hclosure : tupleCode f '' F ⊆ closure (tupleCode f '' D)) (nreq : ℕ) :
    ∃ d ∈ D, ∃ y ∈ F,
      (∀ i, d i ∈ meetingSet f f (y i)) ∧
      ∀ i n, n < nreq → f (d i) n = f (y i) n := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  obtain ⟨c, hc⟩ := exists_strict_bound_countable_tuples hDc
  let S₀ := {x ∈ F | ∀ i, c < x i}
  have h₀ : CofinalOn (fun x : ι → OmegaOne ↦ x) S₀ := hF.tail c
  obtain ⟨mD, h₁⟩ := h₀.uniform_domination f hinc c (fun _ hx ↦ hx.2)
  let S₁ := {x ∈ S₀ | ∀ i n, mD ≤ n → f c n < f (x i) n}
  change CofinalOn (fun x : ι → OmegaOne ↦ x) S₁ at h₁
  obtain ⟨e, h₂⟩ := h₁.fixed_codes c (fun _ hx i ↦ (hx.1.2 i).le)
  let S₂ := {x ∈ S₁ | ∀ i, codeRestriction c (x i) = e i}
  change CofinalOn (fun x : ι → OmegaOne ↦ x) S₂ at h₂
  obtain ⟨i₀, mL, h₃⟩ := h₂.uniform_minimum f hinc
  let S₃ := {x ∈ S₂ | ∀ i n, mL ≤ n → f (x i₀) n ≤ f (x i) n}
  change CofinalOn (fun x : ι → OmegaOne ↦ x) S₃ at h₃
  let M := max (max mD mL) nreq
  obtain ⟨t₀, h₄⟩ := h₃.fixed_prefixes f M
  let S₄ := {x ∈ S₃ | ∀ i, ∀ k : Fin M, f (x i) k = t₀ i k}
  change CofinalOn (fun x : ι → OmegaOne ↦ x) S₄ at h₄
  have h₄F : S₄ ⊆ F := fun _ hx ↦ hx.1.1.1.1.1
  have hmin : ∀ x ∈ S₄, ∀ i n, M ≤ n → f (x i₀) n ≤ f (x i) n := by
    intro x hx i n hn
    exact hx.1.2 i n ((le_max_right mD mL).trans ((le_max_left _ _).trans hn))
  have hshort : ∀ n < M, BddAbove ((fun x : ι → OmegaOne ↦ f (x i₀) n) '' S₄) := by
    intro n hn
    refine ⟨t₀ i₀ ⟨n, hn⟩, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    exact (hx.2 i₀ ⟨n, hn⟩).le
  obtain ⟨m, t, hw⟩ := exists_joint_escape (fun (x : ι → OmegaOne) i n ↦ f (x i) n)
    S₄ i₀ M hmin hshort (h₄.unbounded_scale_coordinate f hinc hunbounded i₀)
  have hmM (i : ι) : M ≤ m i := by
    by_contra! hi
    obtain ⟨x, hx, _, hlarge⟩ := hw (t₀ i ⟨m i, hi⟩)
    have he := hx.2 i ⟨m i, hi⟩
    exact (not_lt_of_ge he.le) (hlarge i)
  obtain ⟨x, hx, hpx, _⟩ := hw 0
  obtain ⟨d, hd, hpd⟩ := exists_tuple_prefix_of_mem_closure f
    (hclosure (mem_image_of_mem _ (h₄F hx))) m t hpx
  have hed : ∀ᶠ n in atTop, ∀ i, f (d i) n < f c n :=
    eventually_all.2 fun i ↦ hinc (d i) c (hc d hd i)
  obtain ⟨N, hN⟩ := eventually_atTop.1 hed
  let R := max (f c N) (Finset.univ.sup (fun i ↦ e i ⟨d i, hc d hd i⟩))
  obtain ⟨y, hy, hpy, hlarge⟩ := hw R
  have hdiff (i : ι) : f (d i) (m i) < f (y i) (m i) := by
    by_cases hmi : m i < N
    · exact ((hmono (d i)).monotone hmi.le).trans_lt
        ((hN N le_rfl i).trans_le (le_max_left _ _) |>.trans (hlarge i))
    · have hmD : mD ≤ m i :=
        (le_max_left mD mL).trans ((le_max_left _ _).trans (hmM i))
      exact (hN (m i) (le_of_not_gt hmi) i).trans (hy.1.1.1.2 i (m i) hmD)
  have hfirst (i : ι) : PiNat.firstDiff (f (d i)) (f (y i)) = m i :=
    firstDiff_eq_of_prefix (fun n hn ↦ (hpd i ⟨n, hn⟩).trans (hpy i ⟨n, hn⟩).symm)
      (hdiff i).ne
  refine ⟨d, hd, y, h₄F hy, ?_, ?_⟩
  · intro i
    refine ⟨(hc d hd i).trans (hy.1.1.1.1.2 i), ?_⟩
    have he : ordinalCode (y i) (d i) = e i ⟨d i, hc d hd i⟩ :=
      congrFun (hy.1.1.2 i) ⟨d i, hc d hd i⟩
    rw [hfirst i, he]
    exact ((Finset.le_sup (f := fun j ↦ e j ⟨d j, hc d hd j⟩)
      (Finset.mem_univ i)).trans (le_max_right _ _)).trans (hlarge i).le
  · intro i n hn
    have hnm : n < m i := hn.trans_le ((le_max_right _ _).trans (hmM i))
    exact (hpd i ⟨n, hnm⟩).trans (hpy i ⟨n, hnm⟩).symm

/-- A strictly eventually increasing ordinal family is injective. -/
theorem injective_of_eventually_increasing (f : OmegaOne → ℕ → ℕ)
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) : Function.Injective f := by
  intro a b he
  rcases lt_trichotomy a b with hab | hab | hba
  · obtain ⟨n, hn⟩ := (hinc a b hab).exists
    exact False.elim ((ne_of_lt hn) (congrFun he n))
  · exact hab
  · obtain ⟨n, hn⟩ := (hinc b a hba).exists
    exact False.elim ((ne_of_lt hn) (congrFun he.symm n))

/-- The closure meeting conclusion also holds for an arbitrary, possibly uncountable, family. -/
theorem exists_meeting_of_cofinal_closure {ι : Type*} [Finite ι] [Nonempty ι]
    (f : OmegaOne → ℕ → ℕ) (hmono : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : CardinalCharacteristics.IsUnbounded (range f))
    (D F : Set (ι → OmegaOne))
    (hF : CofinalOn (fun x : ι → OmegaOne ↦ x) F)
    (hclosure : tupleCode f '' F ⊆ closure (tupleCode f '' D)) (nreq : ℕ) :
    ∃ d ∈ D, ∃ y ∈ F,
      (∀ i, d i ∈ meetingSet f f (y i)) ∧
      ∀ i n, n < nreq → f (d i) n = f (y i) n := by
  obtain ⟨D₀, hD₀D, hD₀c, hD₀⟩ := exists_countable_ambient_dense_tuples f
    (injective_of_eventually_increasing f hinc) D
  have hclosure₀ : tupleCode f '' F ⊆ closure (tupleCode f '' D₀) :=
    hclosure.trans ((closure_mono hD₀).trans_eq closure_closure)
  obtain ⟨d, hd, y, hy, hm, hp⟩ := exists_meeting_of_cofinal_ambient_closure f hmono hinc
    hunbounded D₀ F hD₀c hF hclosure₀ nreq
  exact ⟨d, hD₀D hd, y, hy, hm, hp⟩

/-- Every cofinal finite-tuple family contains an actual pair satisfying all H incidences. -/
theorem exists_cofinal_meeting_pair {ι : Type*} [Finite ι] [Nonempty ι]
    (f : OmegaOne → ℕ → ℕ) (hmono : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : CardinalCharacteristics.IsUnbounded (range f))
    (F : Set (ι → OmegaOne)) (hF : CofinalOn (fun x : ι → OmegaOne ↦ x) F) :
    ∃ d ∈ F, ∃ y ∈ F, ∀ i, d i ∈ meetingSet f f (y i) := by
  obtain ⟨d, hd, y, hy, hm, _⟩ := exists_meeting_of_cofinal_closure f hmono hinc
    hunbounded F F hF subset_closure 0
  exact ⟨d, hd, y, hy, hm⟩

end TopologyByExample.TodorcevicStrongS
