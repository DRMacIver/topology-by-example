/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# A space with monotonically retractable off-diagonal square is cosmic

We prove that if `X` is a Tychonoff space whose off-diagonal square
`Y = (X × X) \ Δ` is monotonically retractable, then `X` has a countable network.

Source question: V. V. Tkachuk, "Sixteen years of `C_p`-theory", *Questions and Answers in General
Topology* 35 (2017), Problem 48, p. 28 (statement read; the problem is attributed there to
R. Rojas-Hernández).

The argument: build an increasing sequence of countable sets `A n ⊆ Y` which, for every pair of
members `M, L` of the network `N (A n)` such that `M ×ˢ L` meets the relation
`R = {(u, v) | u.1 = v.2}`, contains a witness pair. With `A = ⋃ n, A n` and `r = r A`, the points
of `A` are fixed by `r`, the relation `R` is invariant under `r`, so `r` acts coordinatewise by an
injective map `g : X → X`; idempotence gives `g = id`, hence `r = id`, so `N A` is a countable
network of `Y` and its image under the first projection is a countable network of `X`.
Continuity of `r` is not used. No published source recording the answer was found. The argument
was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by Lean.
Not claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4145

variable {X : Type*}

/-- Coordinate lemma: a self-map `r` of the off-diagonal square of a set with at least two points
which preserves the relation `u.1 = v.2` and is idempotent is the identity. -/
theorem eq_id_of_rel_invariant [Nontrivial X] (r : {p : X × X // p.1 ≠ p.2} →
    {p : X × X // p.1 ≠ p.2}) (hidem : ∀ u, r (r u) = r u)
    (hR : ∀ u v, u.val.1 = v.val.2 → (r u).val.1 = (r v).val.2) (u : {p : X × X // p.1 ≠ p.2}) :
    r u = u := by
  -- a point with prescribed first (resp. second) coordinate
  let fst' : X → {p : X × X // p.1 ≠ p.2} := fun x ↦ ⟨(x, (exists_ne x).choose),
    (exists_ne x).choose_spec.symm⟩
  let snd' : X → {p : X × X // p.1 ≠ p.2} := fun x ↦ ⟨((exists_ne x).choose, x),
    (exists_ne x).choose_spec⟩
  let g : X → X := fun x ↦ (r (snd' x)).val.2
  have h1 : ∀ w, (r w).val.1 = g w.val.1 := fun w ↦ hR w (snd' w.val.1) rfl
  have h2 : ∀ w, (r w).val.2 = g w.val.2 := fun w ↦ by
    rw [← hR (fst' w.val.2) w rfl, h1]
  have hg : ∀ x, g (g x) = g x := fun x ↦ by
    have := congrArg (fun w ↦ w.val.1) (hidem (fst' x))
    simp only [h1] at this
    exact this
  have hinj : ∀ x y, g x = g y → x = y := fun x y hxy ↦ by
    by_contra hne
    exact (r ⟨(x, y), hne⟩).property (by rw [h1, h2]; exact hxy)
  apply Subtype.ext
  refine Prod.ext ?_ ?_
  · rw [h1]; exact hinj _ _ (hg _)
  · rw [h2]; exact hinj _ _ (hg _)

open QagtPartQ2

/-- If the off-diagonal square of a Tychonoff space `X` is monotonically retractable, then `X`
has a countable network. -/
theorem proved : TkachukOffDiagonalMonotonicallyRetractableCosmic := by
  intro X _ hX hmr
  rcases subsingleton_or_nontrivial X with hsub | hnt
  · refine ⟨{univ}, countable_singleton _, fun U _ x hx ↦ ⟨univ, rfl, mem_univ _, ?_⟩⟩
    intro y _
    rwa [Subsingleton.elim y x]
  obtain ⟨_, r, N, ha, hb, hc⟩ := hmr
  let Y := ({p : X × X | p.1 ≠ p.2} : Set (X × X))
  let R : Set (Y × Y) := {q | q.1.val.1 = q.2.val.2}
  -- one step of the construction
  let step : Set Y → Set Y := fun B ↦ B ∪ ⋃ M ∈ N B, ⋃ L ∈ N B,
    ⋃ h : (M ×ˢ L ∩ R).Nonempty, {h.some.1, h.some.2}
  have hstep : ∀ B : Set Y, B.Countable → (step B).Countable := fun B hB ↦ by
    refine hB.union ?_
    refine (ha B hB).2.2.2.1.biUnion fun M _ ↦ (ha B hB).2.2.2.1.biUnion fun L _ ↦ ?_
    exact countable_iUnion fun _ ↦ (countable_singleton _).insert _
  let A : ℕ → Set Y := fun n ↦ Nat.rec ∅ (fun _ B ↦ step B) n
  have hAc : ∀ n, (A n).Countable := fun n ↦ by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact hstep _ ih
  have hAm : Monotone A := monotone_nat_of_le_succ fun n ↦ subset_union_left
  let A' := ⋃ n, A n
  have hA'c : A'.Countable := countable_iUnion hAc
  obtain ⟨-, hidem, hrange, -, hnet⟩ := ha A' hA'c
  have hfix : ∀ a ∈ A', r A' a = a := fun a haA ↦ by
    obtain ⟨b, rfl⟩ := hrange haA
    exact hidem b
  have hNA : N A' = ⋃ n, N (A n) := hc A hAm hAc
  -- the relation `R` is invariant under `r A'`
  have hR : ∀ u v : Y, u.val.1 = v.val.2 → (r A' u).val.1 = (r A' v).val.2 := fun u v huv ↦ by
    by_contra hne
    obtain ⟨U₁, U₂, hU₁, hU₂, h1, h2, hdisj⟩ := t2_separation hne
    have hW₁ : IsOpen {y : Y | y.val.1 ∈ U₁} :=
      hU₁.preimage (continuous_fst.comp continuous_subtypeVal)
    have hW₂ : IsOpen {y : Y | y.val.2 ∈ U₂} :=
      hU₂.preimage (continuous_snd.comp continuous_subtypeVal)
    obtain ⟨M, hM, huM, hMW⟩ := hnet u _ hW₁ h1
    obtain ⟨L, hL, hvL, hLW⟩ := hnet v _ hW₂ h2
    rw [hNA, mem_iUnion] at hM hL
    obtain ⟨i, hi⟩ := hM
    obtain ⟨j, hj⟩ := hL
    have hMk : M ∈ N (A (max i j)) :=
      hb _ _ (hAc i) (hAc _) (hAm (le_max_left i j)) hi
    have hLk : L ∈ N (A (max i j)) :=
      hb _ _ (hAc j) (hAc _) (hAm (le_max_right i j)) hj
    have hne' : (M ×ˢ L ∩ R).Nonempty := ⟨(u, v), ⟨huM, hvL⟩, huv⟩
    have hsub : {hne'.some.1, hne'.some.2} ⊆ A' := by
      refine Subset.trans ?_ (subset_iUnion A (max i j + 1))
      refine Subset.trans ?_ subset_union_right
      exact subset_iUnion_of_subset M (subset_iUnion_of_subset hMk
        (subset_iUnion_of_subset L (subset_iUnion_of_subset hLk
          (subset_iUnion_of_subset hne' Subset.rfl))))
    have hs := hne'.some_mem
    have hx₁ : hne'.some.1 ∈ {y : Y | y.val.1 ∈ U₁} := by
      rw [← hfix _ (hsub (mem_insert _ _))]
      exact hMW (mem_image_of_mem _ hs.1.1)
    have hx₂ : hne'.some.2 ∈ {y : Y | y.val.2 ∈ U₂} := by
      rw [← hfix _ (hsub (mem_insert_of_mem _ rfl))]
      exact hLW (mem_image_of_mem _ hs.1.2)
    have hx₂' : hne'.some.1.val.1 ∈ U₂ := by
      have : hne'.some.1.val.1 = hne'.some.2.val.2 := hs.2
      rw [this]; exact hx₂
    exact disjoint_left.mp hdisj hx₁ hx₂'
  have hid : ∀ u, r A' u = u := eq_id_of_rel_invariant (r A') hidem hR
  -- the image of `N A'` under the first projection is a countable network of `X`
  refine ⟨(fun M : Set Y ↦ (fun y : Y ↦ y.val.1) '' M) '' N A', (ha A' hA'c).2.2.2.1.image _, ?_⟩
  intro U hU x hx
  obtain ⟨y, hy⟩ := exists_ne x
  have hW : IsOpen {w : Y | w.val.1 ∈ U} :=
    hU.preimage (continuous_fst.comp continuous_subtypeVal)
  let u : Y := ⟨(x, y), hy.symm⟩
  obtain ⟨M, hM, huM, hMW⟩ := hnet u _ hW (by rw [hid]; exact hx)
  refine ⟨_, mem_image_of_mem _ hM, ⟨u, huM, rfl⟩, ?_⟩
  rintro _ ⟨w, hw, rfl⟩
  have := hMW (mem_image_of_mem _ hw)
  rwa [hid] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp4145
