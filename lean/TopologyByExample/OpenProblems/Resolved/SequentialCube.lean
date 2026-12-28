/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas

import Mathlib.Order.Filter.AtTopBot.Archimedean
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Sequences

/-!
# Sequentially continuous functions on Cantor cubes

Let `κ` be a set that admits an injection into the real line, and let `Ψ` be a function from the
Cantor cube of weight `κ` to a discrete space. If `Ψ` is sequentially continuous, then it depends
on finitely many coordinates only.

For a point `A` of the cube let `G A` be the set of the coordinates `t` such that the value of `Ψ`
changes when the coordinate `t` of some point `x` that differs from `A` at finitely many places is
changed. If `A k` converges to `A` and `t k` belongs to `G (A k)` for all `k`, then the coordinates
`t k` are not distinct. Hence the sets `G A` are finite, and `G (A k) = G A` for large `k`. A
sequentially continuous function that is not changed by changes of single coordinates is constant.
This is seen by moving along the real line from one point of the cube to another one. So `G A` does
not depend on `A`, and the same argument shows that `Ψ` depends only on the coordinates in this
set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SequentialCube

variable {κ T : Type*}

/-- The function has the value of the limit at almost all members of a convergent sequence. -/
@[expose]
def SeqLocallyConstant (Ψ : (κ → Bool) → T) : Prop :=
  ∀ (u : ℕ → κ → Bool) (a : κ → Bool), Tendsto u atTop (𝓝 a) → ∀ᶠ k in atTop, Ψ (u k) = Ψ a

private theorem tendsto_iff {u : ℕ → κ → Bool} {a : κ → Bool} :
    Tendsto u atTop (𝓝 a) ↔ ∀ t, ∀ᶠ k in atTop, u k t = a t := by
  simp only [tendsto_pi_nhds, nhds_discrete, tendsto_pure]

/-- A sequentially continuous function that does not change when single coordinates outside `G` are
changed depends only on the coordinates in `G`. -/
private theorem eq_of_update [DecidableEq κ] {r : κ → ℝ} (hr : Injective r)
    {Ψ : (κ → Bool) → T} (hΨ : SeqLocallyConstant Ψ) {G : Set κ}
    (hG : ∀ A, ∀ t ∉ G, ∀ b, Ψ (update A t b) = Ψ A) {A B : κ → Bool}
    (hAB : ∀ t ∈ G, A t = B t) : Ψ A = Ψ B := by
  let C (θ : ℝ) (t : κ) : Bool := if r t < θ then A t else B t
  let : TopologicalSpace T := ⊥
  have : DiscreteTopology T := ⟨rfl⟩
  have hcont : Continuous fun θ => Ψ (C θ) := by
    refine continuous_iff_continuousAt.mpr fun θ => ?_
    refine tendsto_nhds_iff_seq_tendsto.mpr fun θ' hθ' => ?_
    rw [nhds_discrete, tendsto_pure]
    by_cases h : ∃ t, r t = θ
    · obtain ⟨t, ht⟩ := h
      have h1 : Tendsto (fun k => update (C (θ' k)) t (C θ t)) atTop (𝓝 (C θ)) := by
        refine tendsto_iff.mpr fun s => ?_
        by_cases hs : s = t
        · subst hs
          exact Eventually.of_forall fun k => by simp
        · have hne : r s ≠ θ := fun h => hs (hr (h.trans ht.symm))
          rcases lt_or_gt_of_ne hne with h2 | h2
          · filter_upwards [hθ'.eventually (lt_mem_nhds h2)] with k hk
            rw [update_of_ne hs]
            simp only [C, ite_eq_left hk, ite_eq_left h2]
          · filter_upwards [hθ'.eventually (gt_mem_nhds h2)] with k hk
            rw [update_of_ne hs]
            simp only [C, ite_eq_right hk.not_gt, ite_eq_right h2.not_gt]
      filter_upwards [hΨ _ _ h1] with k hk
      rw [comp_apply, ← hk]
      by_cases htG : t ∈ G
      · have h2 (η : ℝ) : C η t = B t := by
          by_cases h3 : r t < η
          · simp only [C, ite_eq_left h3, hAB t htG]
          · simp only [C, ite_eq_right h3]
        rw [h2, ← h2 (θ' k), update_eq_self]
      · exact (hG _ t htG _).symm
    · push Not at h
      refine hΨ _ _ (tendsto_iff.mpr fun s => ?_)
      rcases lt_or_gt_of_ne (h s) with h2 | h2
      · filter_upwards [hθ'.eventually (lt_mem_nhds h2)] with k hk
        simp only [C, ite_eq_left hk, ite_eq_left h2]
      · filter_upwards [hθ'.eventually (gt_mem_nhds h2)] with k hk
        simp only [C, ite_eq_right hk.not_gt, ite_eq_right h2.not_gt]
  have hconst (θ η : ℝ) : Ψ (C θ) = Ψ (C η) := hcont.isConst_of_preconnectedSpace θ η
  have h1 : Tendsto (fun k : ℕ => C k) atTop (𝓝 A) := tendsto_iff.mpr fun s => by
    filter_upwards [tendsto_natCast_atTop_atTop.eventually_gt_atTop (r s)] with k hk
    simp only [C, ite_eq_left hk]
  have h2 : Tendsto (fun k : ℕ => C (-k)) atTop (𝓝 B) := tendsto_iff.mpr fun s => by
    filter_upwards [tendsto_natCast_atTop_atTop.eventually_gt_atTop (-r s)] with k hk
    simp only [C, ite_eq_right (not_lt.mpr (neg_lt.mp hk).le)]
  obtain ⟨k, hk, hk'⟩ := ((hΨ _ _ h1).and (hΨ _ _ h2)).exists
  exact hk.symm.trans ((hconst _ _).trans hk')

/-- The coordinates at which the value can change near `A`. -/
private def sens [DecidableEq κ] (Ψ : (κ → Bool) → T) (A : κ → Bool) : Set κ :=
  {t | ∃ x : κ → Bool, {s | x s ≠ A s}.Finite ∧ ∃ b, Ψ (update x t b) ≠ Ψ x}

private theorem finite_update [DecidableEq κ] {x A : κ → Bool} (h : {s | x s ≠ A s}.Finite)
    (t : κ) (b : Bool) : {s | update x t b s ≠ A s}.Finite := by
  refine (h.insert t).subset fun s hs => ?_
  by_cases h1 : s = t
  · exact Or.inl h1
  · exact Or.inr (by simpa [update_of_ne h1] using hs)

private theorem sens_update [DecidableEq κ] (Ψ : (κ → Bool) → T) (A : κ → Bool) (t : κ)
    (b : Bool) : sens Ψ (update A t b) = sens Ψ A := by
  have h (x : κ → Bool) : {s | x s ≠ update A t b s}.Finite ↔ {s | x s ≠ A s}.Finite := by
    constructor <;> intro h1
    · refine (h1.insert t).subset fun s hs => ?_
      by_cases h2 : s = t
      · exact Or.inl h2
      · exact Or.inr (by simpa [update_of_ne h2] using hs)
    · refine (h1.insert t).subset fun s hs => ?_
      by_cases h2 : s = t
      · exact Or.inl h2
      · exact Or.inr (by simpa [update_of_ne h2] using hs)
  ext s
  simp only [sens, h]

/-- There are no infinitely many sensitive coordinates along a convergent sequence. -/
private theorem not_injective_sens [DecidableEq κ] {Ψ : (κ → Bool) → T}
    (hΨ : SeqLocallyConstant Ψ) {u : ℕ → κ → Bool} {a : κ → Bool} (hu : Tendsto u atTop (𝓝 a))
    {t : ℕ → κ} (ht : ∀ k, t k ∈ sens Ψ (u k)) : ¬ Injective t := by
  intro hinj
  choose x hx b hb using ht
  let C : Set κ := ⋃ k, {s | x k s ≠ u k s}
  have hC : C.Countable := countable_iUnion fun k => (hx k).countable
  have : Countable C := hC.to_subtype
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq fun k (s : C) => x k s
  have hy' (s : C) : ∀ᶠ k in atTop, x (φ k) s = y s := by
    have h := tendsto_pi_nhds.mp hy s
    rwa [nhds_discrete, tendsto_pure] at h
  classical
  let z (s : κ) : Bool := if h : s ∈ C then y ⟨s, h⟩ else a s
  have hz : Tendsto (x ∘ φ) atTop (𝓝 z) := tendsto_iff.mpr fun s => by
    by_cases h : s ∈ C
    · filter_upwards [hy' ⟨s, h⟩] with k hk
      simpa [z, h] using hk
    · filter_upwards [hφ.tendsto_atTop.eventually (tendsto_iff.mp hu s)] with k hk
      have h1 : x (φ k) s = u (φ k) s := by
        by_contra h1
        exact h (mem_iUnion.mpr ⟨_, h1⟩)
      simpa [z, h, h1] using hk
  have hz' : Tendsto (fun k => update (x (φ k)) (t (φ k)) (b (φ k))) atTop (𝓝 z) :=
    tendsto_iff.mpr fun s => by
      have h1 : ∀ᶠ k in atTop, t (φ k) ≠ s := by
        by_cases h : ∃ k, t (φ k) = s
        · obtain ⟨k, hk⟩ := h
          filter_upwards [eventually_gt_atTop k] with j hj h2
          exact hj.ne (hφ.injective (hinj (hk.trans h2.symm)))
        · exact Eventually.of_forall fun k hk => h ⟨k, hk⟩
      filter_upwards [tendsto_iff.mp hz s, h1] with k hk h2
      rwa [update_of_ne h2.symm]
  obtain ⟨k, hk, hk'⟩ := ((hΨ _ _ hz).and (hΨ _ _ hz')).exists
  exact hb (φ k) (hk'.trans hk.symm)

private theorem finite_sens [DecidableEq κ] {Ψ : (κ → Bool) → T} (hΨ : SeqLocallyConstant Ψ)
    (A : κ → Bool) : (sens Ψ A).Finite := by
  by_contra h
  let t := Set.Infinite.natEmbedding _ h
  exact not_injective_sens hΨ (tendsto_const_nhds (x := A)) (fun k => (t k).property)
    (Subtype.val_injective.comp t.injective)

/-- The value depends only on the sensitive coordinates. -/
private theorem eq_of_sens [DecidableEq κ] {Ψ : (κ → Bool) → T} {A x y : κ → Bool}
    (hx : {s | x s ≠ A s}.Finite) (hy : {s | y s ≠ A s}.Finite)
    (hxy : ∀ t ∈ sens Ψ A, x t = y t) : Ψ x = Ψ y := by
  have hfin : {s | x s ≠ y s}.Finite := (hx.union hy).subset fun s hs => by
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hs (h.1.trans h.2.symm)
  have key (F : Finset κ) : Ψ (F.piecewise x y) = Ψ y := by
    induction F using Finset.induction_on with
    | empty => simp
    | insert t F _ ih =>
      rw [Finset.piecewise_insert]
      by_cases ht : t ∈ sens Ψ A
      · rw [← ih]
        congr 1
        refine update_eq_self_iff.mpr ?_
        by_cases h : t ∈ F
        · simp [h]
        · simp [h, hxy t ht]
      · by_contra h
        refine ht ⟨F.piecewise x y, (hx.union hy).subset fun s hs => ?_, x t, fun h1 => ?_⟩
        · by_cases h1 : s ∈ F
          · exact Or.inl (by simpa [h1] using hs)
          · exact Or.inr (by simpa [h1] using hs)
        · exact h (h1.trans ih)
  have h1 : hfin.toFinset.piecewise x y = x := by
    ext s
    by_cases h : x s = y s
    · by_cases h1 : s ∈ hfin.toFinset <;> simp [h, Finset.piecewise]
    · simp [Finset.piecewise, h]
  rw [← key hfin.toFinset, h1]

/-- The sensitive coordinates are locally constant along sequences. -/
private theorem seqLocallyConstant_sens [DecidableEq κ] {Ψ : (κ → Bool) → T}
    (hΨ : SeqLocallyConstant Ψ) : SeqLocallyConstant (sens Ψ) := by
  intro u a hu
  have hfin : (⋃ k, sens Ψ (u k)).Finite := by
    by_contra h
    let t := Set.Infinite.natEmbedding _ h
    have ht (j : ℕ) : ∃ k, (t j : κ) ∈ sens Ψ (u k) := mem_iUnion.mp (t j).property
    choose k hk using ht
    have hinj : Injective fun j => (t j : κ) := Subtype.val_injective.comp t.injective
    have hk' : Tendsto k atTop atTop := by
      rw [← Nat.cofinite_eq_atTop]
      refine Tendsto.cofinite_of_finite_preimage_singleton fun i => ?_
      refine ((finite_sens hΨ (u i)).preimage hinj.injOn).subset fun j hj => ?_
      have h1 : k j = i := hj
      exact h1 ▸ hk j
    exact not_injective_sens hΨ (hu.comp hk') hk hinj
  let H : Set κ := sens Ψ a ∪ ⋃ k, sens Ψ (u k)
  have hH : H.Finite := (finite_sens hΨ a).union hfin
  have : Finite H := hH
  have : DecidablePred (· ∈ H) := Classical.decPred _
  let ins (B : κ → Bool) (p : H → Bool) (s : κ) : Bool := if h : s ∈ H then p ⟨s, h⟩ else B s
  have hins (B : κ → Bool) (p : H → Bool) : {s | ins B p s ≠ B s}.Finite :=
    hH.subset fun s hs => by
      by_contra h
      exact hs (by simp [ins, h])
  have key {B : κ → Bool} (hB : sens Ψ B ⊆ H) {t : κ} : t ∈ sens Ψ B ↔
      ∃ h : t ∈ H, ∃ p b, Ψ (ins B (update p ⟨t, h⟩ b)) ≠ Ψ (ins B p) := by
    have hup (h : t ∈ H) (p : H → Bool) (b : Bool) :
        ins B (update p ⟨t, h⟩ b) = update (ins B p) t b := by
      ext s
      by_cases hs : s = t
      · subst hs
        simp [ins, h]
      · by_cases h1 : s ∈ H
        · have h2 : (⟨s, h1⟩ : H) ≠ ⟨t, h⟩ := fun h2 => hs (congrArg Subtype.val h2)
          simp [ins, h1, update_of_ne hs, update_of_ne h2]
        · simp [ins, h1, update_of_ne hs]
    constructor
    · intro ht
      obtain ⟨x, hx, b, hb⟩ := id ht
      refine ⟨hB ht, fun s => x s, b, ?_⟩
      have h1 : Ψ x = Ψ (ins B fun s => x s) :=
        eq_of_sens hx (hins B fun s => x s) fun s hs => by simp [ins, hB hs]
      have h2 : Ψ (update x t b) = Ψ (update (ins B fun s => x s) t b) := by
        refine eq_of_sens (finite_update hx _ _)
          (finite_update (hins B fun s => x s) _ _) fun s hs => ?_
        by_cases h3 : s = t
        · subst h3
          simp
        · simp [update_of_ne h3, ins, hB hs]
      rwa [hup, ← h1, ← h2]
    · rintro ⟨h, p, b, hb⟩
      rw [hup] at hb
      exact ⟨_, hins B p, b, hb⟩
  have hev : ∀ᶠ k in atTop, ∀ p : H → Bool, Ψ (ins (u k) p) = Ψ (ins a p) := by
    refine eventually_all.mpr fun p => hΨ _ _ (tendsto_iff.mpr fun s => ?_)
    by_cases h : s ∈ H
    · exact Eventually.of_forall fun k => by simp [ins, h]
    · filter_upwards [tendsto_iff.mp hu s] with k hk
      simp [ins, h, hk]
  filter_upwards [hev] with k hk
  ext t
  rw [key ((subset_iUnion (fun k => sens Ψ (u k)) k).trans subset_union_right),
    key subset_union_left]
  simp only [hk]

/-- A sequentially continuous function on a Cantor cube of weight at most the continuum with values
in a discrete space depends only on finitely many coordinates. -/
theorem exists_finite_support {r : κ → ℝ} (hr : Injective r) {Ψ : (κ → Bool) → T}
    (hΨ : SeqLocallyConstant Ψ) :
    ∃ G : Set κ, G.Finite ∧ ∀ A B : κ → Bool, (∀ t ∈ G, A t = B t) → Ψ A = Ψ B := by
  classical
  have h (A : κ → Bool) : sens Ψ A = sens Ψ fun _ => false :=
    eq_of_update hr (seqLocallyConstant_sens hΨ) (G := ∅) (fun B t _ b => sens_update Ψ B t b)
      (by simp)
  refine ⟨sens Ψ fun _ => false, finite_sens hΨ _, fun A B hAB =>
    eq_of_update hr hΨ (fun C t ht b => ?_) hAB⟩
  by_contra h1
  exact ht (h C ▸ ⟨C, by simp, b, h1⟩)

end TopologyByExample.OpenProblems.Resolved.SequentialCube
