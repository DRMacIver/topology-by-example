/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Perfect
import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Mycielski's theorem for closed nowhere dense relations

A countable family of finite-arity relations on a perfect completely metrizable space
can simultaneously be avoided on distinct tuples from a set of size continuum.
At each level of a binary tree, choose all centres together in a finite product, then
shrink their neighbourhoods so that every choice in them avoids the first finitely
many relations. Completeness gives a point along each branch.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Function Filter Metric

namespace TopologyByExample.BiconnectedGroups

namespace Mycielski

variable {X ι σ : Type} {A : ι → Type}

section Tuples

variable [TopologicalSpace X]

/-- Finite conjunctions of open dense conditions are open dense. -/
private theorem finite_conditions [BaireSpace X] [Finite σ] (P : σ → X → Prop)
    (h : ∀ i, IsOpen {x | P i x} ∧ Dense {x | P i x}) :
    IsOpen {x | ∀ i, P i x} ∧ Dense {x | ∀ i, P i x} := by
  rw [ofPred_forall]
  exact ⟨isOpen_iInter_of_finite fun i ↦ (h i).1,
    dense_iInter_of_isOpen (fun i ↦ (h i).1) fun i ↦ (h i).2⟩

/-- Restricting a tuple to distinct positions pulls dense subsets back to dense subsets. -/
private theorem dense_precomp [Finite σ] {τ : Type} [Finite τ] (e : τ ↪ σ)
    {S : Set (τ → X)} (h : Dense S) : Dense {z : σ → X | z ∘ e ∈ S} := by
  classical
  refine dense_iff_inter_open.mpr ?_
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hV, hVU⟩ := isOpen_pi_iff'.mp ho x hx
  have hvo : IsOpen (univ.pi fun a ↦ V (e a)) :=
    isOpen_set_pi finite_univ fun a _ ↦ (hV (e a)).1
  obtain ⟨w, hw, hwS⟩ := h.inter_open_nonempty _ hvo ⟨x ∘ e, fun a _ ↦ (hV (e a)).2⟩
  refine ⟨extend e w x, hVU ?_, ?_⟩
  · intro i _
    by_cases hi : ∃ a, e a = i
    · obtain ⟨a, rfl⟩ := hi
      rw [e.injective.extend_apply]
      exact hw a trivial
    rw [extend_apply' _ _ _ hi]
    exact (hV i).2
  change extend e w x ∘ e ∈ S
  rwa [extend_comp e.injective]

/-- In a perfect space one can force two different positions to take different values. -/
private theorem dense_unequal [PerfectSpace X] [Finite σ] (i j : σ) (hij : i ≠ j) :
    Dense {z : σ → X | z i ≠ z j} := by
  classical
  refine dense_iff_inter_open.mpr ?_
  rintro U ho ⟨x, hx⟩
  by_cases he : x i = x j
  · obtain ⟨V, hV, hVU⟩ := isOpen_pi_iff'.mp ho x hx
    obtain ⟨y, hy, hne⟩ := (preperfect_iff_nhds.mp (PerfectSpace.univ_preperfect (α := X)))
      (x i) trivial _ ((hV i).1.mem_nhds (hV i).2)
    refine ⟨update x i y, hVU ?_, ?_⟩
    · intro k _
      by_cases hk : k = i
      · subst k; simpa using hy.1
      simpa [update_of_ne hk] using (hV k).2
    change update x i y i ≠ update x i y j
    rw [update_self, update_of_ne hij.symm, ← he]
    exact hne
  exact ⟨x, hx, he⟩

variable (R : ∀ i, Set (A i → X))

/-- The assignments of centres separating every pair and avoiding all specified relations. -/
private def Good (z : σ → X) : Prop :=
  Injective z ∧ ∀ i (e : A i ↪ σ), z ∘ e ∉ R i

private theorem good_open_dense [T2Space X] [PerfectSpace X] [Finite ι] [∀ i, Finite (A i)]
    [Finite σ] [BaireSpace (σ → X)] (hc : ∀ i, IsClosed (R i))
    (hn : ∀ i, IsNowhereDense (R i)) :
    IsOpen {z : σ → X | Good R z} ∧ Dense {z : σ → X | Good R z} := by
  have hinj : IsOpen {z : σ → X | Injective z} ∧ Dense {z : σ → X | Injective z} := by
    have he : {z : σ → X | Injective z} =
        {z : σ → X | ∀ i : σ, ∀ j : {j : σ // i ≠ j}, z i ≠ z j} := by
      ext z
      exact ⟨fun h i j ↦ (show Injective z from h).ne j.property,
        fun h i j hij ↦ by_contra fun hne ↦ h i ⟨j, hne⟩ hij⟩
    rw [he]
    refine finite_conditions _ fun i ↦ finite_conditions _ fun j ↦ ?_
    exact ⟨isOpen_ne_fun (continuous_apply i) (continuous_apply j.val),
      dense_unequal _ _ j.property⟩
  have hr : IsOpen {z : σ → X | ∀ i (e : A i ↪ σ), z ∘ e ∉ R i} ∧
      Dense {z : σ → X | ∀ i (e : A i ↪ σ), z ∘ e ∉ R i} := by
    refine finite_conditions _ fun i ↦ finite_conditions _ fun e ↦ ?_
    have h := isClosed_isNowhereDense_iff_compl.mp ⟨hc i, hn i⟩
    exact ⟨h.1.preimage (show Continuous (fun z : σ → X ↦ z ∘ e) from
      continuous_pi fun a ↦ continuous_apply (e a)), dense_precomp e h.2⟩
  exact ⟨hinj.1.inter hr.1, hinj.2.inter_of_isOpen_left hr.2 hinj.1⟩

end Tuples

private abbrev Word (n : ℕ) := Fin n → Bool

private def parent {n : ℕ} (s : Word (n + 1)) : Word n := s ∘ Fin.castSucc

private def initial (a : ℕ → Bool) (n : ℕ) : Word n := fun i ↦ a i

private abbrev Level (X : Type) [TopologicalSpace X] (n : ℕ) :=
  Word n → {U : Set X // IsOpen U ∧ U.Nonempty}

section Construction

variable [MetricSpace X] (R : ∀ i, Set (A i → X)) (c : ι → ℕ)

private def Step (n : ℕ) (p : Level X n) (q : Level X (n + 1)) : Prop :=
  (∀ s, closure (q s).val ⊆ (p (parent s)).val) ∧
  (∀ s, ∀ x ∈ (q s).val, ∀ y ∈ (q s).val, dist x y < 1 / ((n : ℝ) + 1)) ∧
  ∀ z : Word (n + 1) → X, (∀ s, z s ∈ (q s).val) →
    Injective z ∧ ∀ i, c i ≤ n → ∀ e : A i ↪ Word (n + 1), z ∘ e ∉ R i

variable [CompleteSpace X] [PerfectSpace X] [∀ i, Finite (A i)]

private theorem step_exists (hc : ∀ i, IsClosed (R i)) (hn : ∀ i, IsNowhereDense (R i))
    (hi : Injective c) (n : ℕ) (p : Level X n) :
    ∃ q : Level X (n + 1), Step R c n p q := by
  classical
  let I := {i : ι // c i ≤ n}
  have : Finite I := Finite.of_injective (fun i : I ↦ (⟨c i.val, Nat.lt_succ_of_le i.property⟩ :
    Fin (n + 1))) fun _ _ he ↦ Subtype.ext (hi (congrArg Fin.val he))
  let T (i : I) := R i.val
  obtain ⟨ho, hd⟩ := good_open_dense (σ := Word (n + 1)) T (fun i ↦ hc i.val)
    (fun i ↦ hn i.val)
  let P (s : Word (n + 1)) := (p (parent s)).val
  have hpo (s) : IsOpen (P s) := (p (parent s)).property.1
  have hne : (univ.pi P).Nonempty :=
    ⟨fun s ↦ (p (parent s)).property.2.some, fun s _ ↦ (p (parent s)).property.2.some_mem⟩
  obtain ⟨x, hx, hg⟩ := hd.inter_open_nonempty _ (isOpen_set_pi finite_univ fun s _ ↦ hpo s) hne
  obtain ⟨W, hW, hw⟩ := isOpen_pi_iff'.mp ho x hg
  choose r hr hrsub using fun s ↦ Metric.isOpen_iff.mp ((hW s).1.inter (hpo s)) (x s)
    ⟨(hW s).2, hx s trivial⟩
  let δ (s : Word (n + 1)) := min (r s / 2) (1 / ((n : ℝ) + 1) / 2)
  have hδ (s) : 0 < δ s := lt_min (half_pos (hr s)) (by positivity)
  let q : Level X (n + 1) := fun s ↦ ⟨ball (x s) (δ s), isOpen_ball, x s, mem_ball_self (hδ s)⟩
  have hsub (s) : closure (q s).val ⊆ W s ∩ P s := by
    refine closure_ball_subset_closedBall.trans ((closedBall_subset_ball ?_).trans (hrsub s))
    exact (min_le_left _ _).trans_lt (half_lt_self (hr s))
  refine ⟨q, fun s ↦ (hsub s).trans inter_subset_right, ?_, ?_⟩
  · intro s a ha b hb
    have h := dist_triangle a (x s) b
    have h₁ : dist a (x s) < 1 / ((n : ℝ) + 1) / 2 :=
      (mem_ball.mp ha).trans_le (min_le_right _ _)
    have h₂ : dist b (x s) < 1 / ((n : ℝ) + 1) / 2 :=
      (mem_ball.mp hb).trans_le (min_le_right _ _)
    rw [dist_comm b] at h₂
    linarith
  intro z hz
  have hg' : Good T z := hw fun s _ ↦ (hsub s (subset_closure (hz s))).1
  exact ⟨hg'.1, fun i h ↦ hg'.2 ⟨i, h⟩⟩

private theorem levels_exist (hc : ∀ i, IsClosed (R i)) (hn : ∀ i, IsNowhereDense (R i))
    (hi : Injective c) (p : Level X 0) :
    ∃ L : ∀ n, Level X n, L 0 = p ∧ ∀ n, Step R c n (L n) (L (n + 1)) := by
  choose next hnext using step_exists R c hc hn hi
  exact ⟨Nat.rec (motive := Level X) p next, rfl, fun n ↦ hnext n _⟩

omit [PerfectSpace X] [∀ i, Finite (A i)] in
private theorem branch_point (L : ∀ n, Level X n)
    (hs : ∀ n, Step R c n (L n) (L (n + 1))) (a : ℕ → Bool) :
    ∃ x, ∀ n, x ∈ (L n (initial a n)).val := by
  let V (n : ℕ) := (L n (initial a n)).val
  have hsub (n : ℕ) : closure (V (n + 1)) ⊆ V n := (hs n).1 _
  have hv : Antitone V := antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hsub n)
  choose u hu using fun n ↦ (L n (initial a n)).property.2
  have hm (n m : ℕ) (h : n ≤ m) : u m ∈ V n := hv h (hu m)
  have hcu : CauchySeq u := by
    refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
      |>.eventually (gt_mem_nhds hε)).exists
    refine ⟨n + 1, fun k hk l hl ↦ ?_⟩
    exact ((hs n).2.1 (initial a (n + 1)) _ (hm _ _ hk) _ (hm _ _ hl)).trans hn
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hcu
  exact ⟨x, fun n ↦ hsub n (mem_closure_of_tendsto hx (eventually_atTop.mpr ⟨n + 1, hm _⟩))⟩

end Construction

private theorem separated {τ : Type} [Finite τ] {t : τ → ℕ → Bool}
    (ht : Injective t) (k : ℕ) :
    ∃ n ≥ k, Injective (fun a ↦ initial (t a) (n + 1)) := by
  have h (a b : τ) : ∀ᶠ n : ℕ in atTop, initial (t a) (n + 1) = initial (t b) (n + 1) →
      a = b := by
    by_cases he : a = b
    · exact Eventually.of_forall fun _ _ ↦ he
    obtain ⟨m, hm⟩ := Function.ne_iff.mp (ht.ne he)
    filter_upwards [eventually_ge_atTop m] with n hn hab
    exact (hm (congrFun hab ⟨m, Nat.lt_succ_of_le hn⟩)).elim
  have hall := eventually_all.mpr fun a ↦ eventually_all.mpr (h a)
  obtain ⟨n, hn, h'⟩ := ((eventually_ge_atTop k).and hall).exists
  exact ⟨n, hn, fun {a b} ↦ h' a b⟩

variable [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [PerfectSpace X]
    [Countable ι] [∀ i, Finite (A i)]

/-- Mycielski's conclusion in a prescribed nonempty open set. -/
private theorem select {U : Set X} (ho : IsOpen U) (hne : U.Nonempty)
    (R : ∀ i, Set (A i → X)) (hc : ∀ i, IsClosed (R i))
    (hn : ∀ i, IsNowhereDense (R i)) :
    ∃ f : (ℕ → Bool) → X, range f ⊆ U ∧ Injective f ∧
      ∀ i (t : A i → ℕ → Bool), Injective t → f ∘ t ∉ R i := by
  classical
  let := upgradeIsCompletelyMetrizable X
  obtain ⟨c, hi⟩ := Countable.exists_injective_nat ι
  obtain ⟨L, hL, hs⟩ := levels_exist R c hc hn hi (fun _ ↦ ⟨U, ho, hne⟩)
  choose f hf using branch_point R c L hs
  have sample {τ : Type} [Finite τ] (t : τ → ℕ → Bool) (ht : Injective t) (k : ℕ) :
      Injective (f ∘ t) ∧
      ∀ i, c i ≤ k → ∀ e : A i ↪ τ, (f ∘ t) ∘ e ∉ R i := by
    obtain ⟨n, hnk, he⟩ := separated ht k
    let g : τ ↪ Word (n + 1) := ⟨_, he⟩
    let u (s) := (L (n + 1) s).property.2.some
    let z := extend g (f ∘ t) u
    have hz (s) : z s ∈ (L (n + 1) s).val := by
      by_cases h : ∃ a, g a = s
      · obtain ⟨a, rfl⟩ := h
        unfold z
        rw [g.injective.extend_apply]
        exact hf (t a) (n + 1)
      unfold z
      rw [extend_apply' _ _ _ h]
      exact (L (n + 1) s).property.2.some_mem
    obtain ⟨hzi, hzr⟩ := (hs n).2.2 z hz
    rw [← show z ∘ g = f ∘ t from extend_comp g.injective _ _]
    exact ⟨hzi.comp g.injective, fun i hki e ↦ hzr i (hki.trans hnk) (e.trans g)⟩
  refine ⟨f, ?_, ?_, fun i t ht ↦ (sample t ht (c i)).2 i le_rfl (Embedding.refl _)⟩
  · rintro _ ⟨a, rfl⟩
    have h := hf a 0
    rw [hL] at h
    exact h
  intro a b he
  let S : Set (ℕ → Bool) := {a, b}
  have : Finite S := ((finite_singleton b).insert a).to_subtype
  have h := (sample (Subtype.val : S → _) Subtype.val_injective 0).1
  exact congrArg Subtype.val (h (a₁ := ⟨a, by simp [S]⟩) (a₂ := ⟨b, by simp [S]⟩) he)

end Mycielski

variable {X ι : Type} {A : ι → Type}

variable [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [PerfectSpace X]
    [Countable ι] [∀ i, Finite (A i)]

/-- Mycielski's theorem with the independent family inside any nonempty open set. -/
theorem mycielski_in {U : Set X} (ho : IsOpen U) (hne : U.Nonempty)
    (R : ∀ i, Set (A i → X)) (hc : ∀ i, IsClosed (R i))
    (hn : ∀ i, IsNowhereDense (R i)) :
    ∃ f : (ℕ → Bool) → X, range f ⊆ U ∧ Injective f ∧
      ∀ i (t : A i → ℕ → Bool), Injective t → f ∘ t ∉ R i :=
  Mycielski.select ho hne R hc hn

/-- Mycielski's theorem for a countable family of closed nowhere dense relations. -/
theorem mycielski [Nonempty X] (R : ∀ i, Set (A i → X)) (hc : ∀ i, IsClosed (R i))
    (hn : ∀ i, IsNowhereDense (R i)) :
    ∃ f : (ℕ → Bool) → X, Injective f ∧
      ∀ i (t : A i → ℕ → Bool), Injective t → f ∘ t ∉ R i := by
  obtain ⟨f, -, hf⟩ := mycielski_in isOpen_univ univ_nonempty R hc hn
  exact ⟨f, hf⟩

end TopologyByExample.BiconnectedGroups
