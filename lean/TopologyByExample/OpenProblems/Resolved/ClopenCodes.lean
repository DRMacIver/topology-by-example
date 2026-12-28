/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Instances.Nat

/-!
# Detecting points by convergence in the clopen topology

For each natural number `m`, let `Code m` be the compact space of binary
sequences with at most `m` ones. Its Cantor–Bendixson rank distinguishes
it from the lower levels, even if the target is a topological sum of
countably many copies of a lower level.

We test a point by continuous injections of these codes. Their images
must eventually lie in every clopen neighbourhood of the point while
staying outside one ordinary neighbourhood.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.ClopenTree

/-- The set of binary sequences with at most `m` ones. -/
def codes (m : ℕ) : Set (ℕ → Bool) :=
  {s | ∀ F : Finset ℕ, (∀ i ∈ F, s i = true) → F.card ≤ m}

/-- The parameter space of rank `m`. -/
abbrev Code (m : ℕ) := ↥(codes m)

theorem closed_codes (m : ℕ) : IsClosed (codes m) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  change ¬ ∀ F : Finset ℕ, (∀ i ∈ F, x i = true) → F.card ≤ m at hx
  push Not at hx
  obtain ⟨F, hf, hm⟩ := hx
  have ht : ∀ᶠ y in 𝓝 x, ∀ i ∈ F, y i = true := by
    refine (eventually_all_finset F).mpr fun i hi ↦ ?_
    exact (continuous_apply i).continuousAt.eventually
      ((isOpen_discrete ({true} : Set Bool)).eventually_mem (hf i hi))
  exact ht.mono fun y hy h ↦ hm.not_ge (h F hy)

instance (m : ℕ) : PolishSpace (Code m) := by
  have : PolishSpace (ℕ → Bool) := {}
  exact (closed_codes m).polishSpace

instance (m : ℕ) : Inhabited (Code m) :=
  ⟨⟨fun _ ↦ false, fun F h ↦ by
    have : F = ∅ := Finset.eq_empty_of_forall_notMem fun i hi ↦ Bool.false_ne_true (h i hi)
    simp [this]⟩⟩

/-- A continuous injection into a sum of code spaces cannot lower rank.
Starting with the all-zero sequence, turn on one bit at a time. Each time
choose a sufficiently late bit to preserve the summand and all the bits
already recorded in the image. -/
theorem code_le {m r : ℕ} (f : Code m → ℕ × Code r) (hf : Continuous f)
    (hinj : Injective f) : m ≤ r := by
  have aux (k : ℕ) (x : Code m) (A B : Finset ℕ) (ha : ∀ i, x.val i = true → i ∈ A)
      (hka : k + A.card ≤ m) (hb : ∀ i ∈ B, (f x).2.val i = true) :
      k + B.card ≤ r := by
    induction k generalizing x A B with
    | zero => simpa using (f x).2.property B hb
    | succ k ih =>
      have next (y : Code m) (D : Finset ℕ) (hd : ∀ i, y.val i = true → i ∈ D)
          (hkd : k + D.card ≤ m) (hy : ∀ i ∈ B, (f y).2.val i = true)
          (i : ℕ) (hi : i ∉ B) (hi' : (f y).2.val i = true) :
          k + 1 + B.card ≤ r := by
        have h := ih y D (insert i B) hd hkd (by
          intro j hj
          rcases Finset.mem_insert.mp hj with rfl | hj
          · exact hi'
          · exact hy j hj)
        rw [Finset.card_insert_of_notMem hi] at h
        omega
      by_cases he : ∃ i ∉ B, (f x).2.val i = true
      · obtain ⟨i, hi, hi'⟩ := he
        exact next x A ha (by omega) hb i hi hi'
      let v (n i : ℕ) := if i = n then true else x.val i
      have hv (n i) (hi : v n i = true) : i ∈ insert n A := by
        by_cases h : i = n
        · exact h ▸ Finset.mem_insert_self _ _
        · exact Finset.mem_insert_of_mem (ha i (by simpa [v, h] using hi))
      have hn (n : ℕ) : k + (insert n A).card ≤ m := by
        have := Finset.card_insert_le n A
        omega
      let y : ℕ → Code m := fun n ↦ ⟨v n, fun F h ↦
        (Finset.card_le_card fun i hi ↦ hv n i (h i hi)).trans
          ((Nat.le_add_left _ k).trans (hn n))⟩
      have ht : Tendsto y atTop (𝓝 x) := by
        refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun i ↦ ?_)
        apply tendsto_const_nhds.congr'
        filter_upwards [eventually_gt_atTop i] with n h
        change x.val i = v n i
        simp [v, h.ne]
      have ht' := (hf.tendsto x).comp ht
      have hfst : ∀ᶠ n in atTop, (f (y n)).1 = (f x).1 :=
        (continuous_fst.continuousAt.tendsto.comp ht').eventually
          ((isOpen_discrete ({(f x).1} : Set ℕ)).eventually_mem rfl)
      have hbits : ∀ᶠ n in atTop, ∀ i ∈ B, (f (y n)).2.val i = true := by
        refine (eventually_all_finset B).mpr fun i hi ↦ ?_
        exact (((continuous_apply i).comp (continuous_subtypeVal.comp continuous_snd)).tendsto
          (f x) |>.comp ht').eventually ((isOpen_discrete ({true} : Set Bool)).eventually_mem
            (hb i hi))
      obtain ⟨n, h1, h2, h3⟩ := (hfst.and (hbits.and
        (eventually_gt_atTop (A.sup id)))).exists
      have hne : f (y n) ≠ f x := by
        intro hh
        have hmem := ha n (by rw [← hinj hh]; simp [y, v])
        exact h3.not_ge (Finset.le_sup (f := id) hmem)
      obtain ⟨i, hi, hi'⟩ : ∃ i ∉ B, (f (y n)).2.val i = true := by
        by_contra hh
        apply hne
        refine Prod.ext h1 (Subtype.ext (funext fun i ↦ ?_))
        by_cases h : i ∈ B
        · exact (h2 i h).trans (hb i h).symm
        have h₁ : (f (y n)).2.val i ≠ true := fun e ↦ hh ⟨i, h, e⟩
        have h₂ : (f x).2.val i ≠ true := fun e ↦ he ⟨i, h, e⟩
        exact (Bool.eq_false_iff.mpr h₁).trans (Bool.eq_false_iff.mpr h₂).symm
      exact next (y n) (insert n A) (hv n) (hn n) h2 i hi hi'
  simpa using aux m default ∅ ∅ (by intro i h; exact (Bool.false_ne_true h).elim)
    (by simp) (by simp)

variable {X Y I : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Convergence against clopen neighbourhoods. -/
def ClTendsto (f : I → X) (l : Filter I) (x : X) : Prop :=
  ∀ U : Set X, IsClopen U → x ∈ U → ∀ᶠ i in l, f i ∈ U

theorem ClTendsto.map {g : X → Y} {f : I → X} {l : Filter I} {x : X}
    (h : ClTendsto f l x) (hg : Continuous g) : ClTendsto (g ∘ f) l (g x) :=
  fun _ hu hx ↦ h _ (hu.preimage hg) hx

/-- A point at which tests for clopen convergence also force ordinary convergence. -/
def Detects (x : X) : Prop :=
  ∀ {I : Type} (l : Filter I) [l.IsCountablyGenerated] (f : I → X),
    ClTendsto f l x → Tendsto f l (𝓝 x)

/-- The filter of tails, uniformly over the code in each row. -/
def rows (m : ℕ) : Filter (ℕ × Code m) := comap Prod.fst atTop

theorem eventually_rows {m : ℕ} {p : ℕ × Code m → Prop} :
    (∀ᶠ z in rows m, p z) ↔ ∀ᶠ n in atTop, ∀ t, p (n, t) := by
  simp [rows, eventually_comap, Prod.forall]

instance (m : ℕ) : (rows m).IsCountablyGenerated := by
  unfold rows
  infer_instance

instance (m : ℕ) : (rows m).NeBot := by
  refine ⟨fun h ↦ ?_⟩
  have h' : ∀ᶠ _ in rows m, False := by simp [h]
  obtain ⟨_, hn⟩ := (eventually_rows.mp h').exists
  exact hn default

/-- The code spaces that can escape an ordinary neighbourhood of `x` while
converging to `x` in the clopen topology. -/
def Carries (x : X) (m : ℕ) : Prop :=
  ∃ f : ℕ × Code m → X, (∀ n, Continuous fun t ↦ f (n, t)) ∧
    (∀ n, Injective fun t ↦ f (n, t)) ∧ ClTendsto f (rows m) x ∧
    ∃ U ∈ 𝓝 x, ∀ᶠ z in rows m, f z ∉ U

theorem Carries.map {m : ℕ} {x : X} {g : X → Y}
    (h : Carries x m) (hg : IsEmbedding g) : Carries (g x) m := by
  obtain ⟨f, hc, hi, ht, U, hu, hesc⟩ := h
  obtain ⟨V, hv, hsub⟩ := mem_comap.mp (hg.toIsInducing.nhds_eq_comap x ▸ hu :
    U ∈ comap g (𝓝 (g x)))
  exact ⟨g ∘ f, fun n ↦ hg.continuous.comp (hc n), fun n ↦ hg.injective.comp (hi n),
    ht.map hg.continuous, V, hv, hesc.mono fun i hni hvi ↦ hni (hsub hvi)⟩

end TopologyByExample.OpenProblems.Resolved.ClopenTree
