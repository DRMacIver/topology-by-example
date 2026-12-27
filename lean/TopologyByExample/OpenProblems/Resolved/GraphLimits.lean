/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Theorems.MapFibres

/-!
# Inverse sequences of monotone retractions

Let `X` be the limit of an inverse sequence of compact Hausdorff spaces `G n` whose bonding maps
are monotone retractions. The spaces `G n` embed in `X`, there are monotone retractions of `X` onto
their images, and these retractions converge to the identity.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.GraphLimits

universe u

/-- The map from the space with index `n` to the space with index `m` of an inverse sequence of
retractions. -/
def tr : ∀ (G : ℕ → Type u) (_ : ∀ n, G (n + 1) → G n) (_ : ∀ n, G n → G (n + 1)) (n m : ℕ),
    G n → G m
  | _, _, _, 0, 0 => id
  | G, f, i, 0, m + 1 => fun y ↦ i m (tr G f i 0 m y)
  | G, f, i, n + 1, 0 => fun y ↦
      f 0 (tr (fun k ↦ G (k + 1)) (fun k ↦ f (k + 1)) (fun k ↦ i (k + 1)) n 0 y)
  | G, f, i, n + 1, m + 1 =>
      tr (fun k ↦ G (k + 1)) (fun k ↦ f (k + 1)) (fun k ↦ i (k + 1)) n m

theorem tr_self (G : ℕ → Type u) (f : ∀ n, G (n + 1) → G n) (i : ∀ n, G n → G (n + 1)) (n : ℕ)
    (y : G n) : tr G f i n n y = y := by
  induction n generalizing G with
  | zero => simp [tr]
  | succ n ih => 
    rw [tr]
    exact ih (fun k ↦ G (k + 1)) (fun k ↦ f (k + 1)) (fun k ↦ i (k + 1)) y

theorem continuous_tr (G : ℕ → Type u) [∀ n, TopologicalSpace (G n)] (f : ∀ n, G (n + 1) → G n)
    (i : ∀ n, G n → G (n + 1)) (hf : ∀ n, Continuous (f n)) (hi : ∀ n, Continuous (i n))
    (n m : ℕ) : Continuous (tr G f i n m) := by
  induction n generalizing G m with
  | zero =>
    induction m with
    | zero => simpa only [tr] using continuous_id
    | succ m ih =>
      convert (hi m).comp ih using 1
      ext y
      simp only [tr, Function.comp_apply]
  | succ n ih =>
    cases m with
    | zero =>
      convert (hf 0).comp (ih (fun k ↦ G (k + 1)) (fun k ↦ f (k + 1))
        (fun k ↦ i (k + 1)) (fun k ↦ hf _) (fun k ↦ hi _) 0) using 1
      ext y
      simp only [tr, Function.comp_apply]
    | succ m =>
      simpa only [tr] using ih (fun k ↦ G (k + 1)) (fun k ↦ f (k + 1))
        (fun k ↦ i (k + 1)) (fun k ↦ hf _) (fun k ↦ hi _) m

theorem f_tr (G : ℕ → Type u) (f : ∀ n, G (n + 1) → G n) (i : ∀ n, G n → G (n + 1))
    (hfi : ∀ n y, f n (i n y) = y) (n m : ℕ) (y : G n) :
    f m (tr G f i n (m + 1) y) = tr G f i n m y := by
  induction n generalizing G m with
  | zero => simp only [tr, hfi]
  | succ n ih =>
    cases m with
    | zero => simp only [tr]
    | succ m =>
      simp only [tr]
      exact ih (fun k ↦ G (k + 1)) (fun k ↦ f (k + 1)) (fun k ↦ i (k + 1)) (fun k ↦ hfi _) m y

theorem tr_succ_right (G : ℕ → Type u) (f : ∀ n, G (n + 1) → G n) (i : ∀ n, G n → G (n + 1))
    {n m : ℕ} (h : n ≤ m) (y : G n) : tr G f i n (m + 1) y = i m (tr G f i n m y) := by
  induction n generalizing G m with
  | zero => simp only [tr]
  | succ n ih =>
    obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    simp only [tr]
    exact ih (fun k ↦ G (k + 1)) (fun k ↦ f (k + 1)) (fun k ↦ i (k + 1)) (by omega) y

theorem tr_succ_left (G : ℕ → Type u) (f : ∀ n, G (n + 1) → G n) (i : ∀ n, G n → G (n + 1))
    {n m : ℕ} (h : n ≤ m) (z : G (m + 1)) : tr G f i (m + 1) n z = tr G f i m n (f m z) := by
  induction m generalizing G n with
  | zero =>
    obtain rfl : n = 0 := by omega
    simp only [tr, id]
  | succ m ih =>
    cases n with
    | zero =>
      have h0 : ∀ (n : ℕ) (y : G (n + 1)), tr G f i (n + 1) 0 y =
          f 0 (tr (fun k ↦ G (k + 1)) (fun k ↦ f (k + 1)) (fun k ↦ i (k + 1)) n 0 y) :=
        fun n y ↦ by simp only [tr]
      rw [h0, h0]
      exact congrArg (f 0)
        (ih (fun k ↦ G (k + 1)) (fun k ↦ f (k + 1)) (fun k ↦ i (k + 1)) (Nat.zero_le _) z)
    | succ n =>
      rw [tr, tr]
      exact ih (fun k ↦ G (k + 1)) (fun k ↦ f (k + 1)) (fun k ↦ i (k + 1)) (by omega) z

section Limit

variable {G : ℕ → Type u} {f : ∀ n, G (n + 1) → G n} {i : ∀ n, G n → G (n + 1)}

/-- The embedding of the space with index `n` in the inverse limit. -/
def thread (hfi : ∀ n y, f n (i n y) = y) (n : ℕ) (y : G n) :
    {x : ∀ n, G n // ∀ n, f n (x (n + 1)) = x n} :=
  ⟨fun m ↦ tr G f i n m y, fun m ↦ f_tr G f i hfi n m y⟩

theorem thread_succ (hfi : ∀ n y, f n (i n y) = y) (n : ℕ) (y : G n) :
    thread hfi (n + 1) (i n y) = thread hfi n y := by
  refine Subtype.ext (funext fun k ↦ ?_)
  change tr G f i (n + 1) k (i n y) = tr G f i n k y
  rcases Nat.lt_or_ge n k with h | h
  · induction k, h using Nat.le_induction with
    | base => rw [tr_self, tr_succ_right G f i le_rfl, tr_self]
    | succ k hk ih => rw [tr_succ_right G f i hk, tr_succ_right G f i (by omega), ih]
  · rw [tr_succ_left G f i h, hfi]

theorem tr_coord (x : {x : ∀ n, G n // ∀ n, f n (x (n + 1)) = x n}) {n m : ℕ} (h : n ≤ m) :
    tr G f i m n (x.val m) = x.val n := by
  induction m, h using Nat.le_induction with
  | base => exact tr_self G f i n _
  | succ m hm ih => rw [tr_succ_left G f i hm, x.property, ih]

variable [∀ n, TopologicalSpace (G n)]

theorem tendsto_thread (hfi : ∀ n y, f n (i n y) = y)
    (x : {x : ∀ n, G n // ∀ n, f n (x (n + 1)) = x n}) :
    Tendsto (fun m ↦ thread hfi m (x.val m)) atTop (𝓝 x) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro k
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop k] with m hm
  exact (tr_coord x hm).symm

theorem continuous_thread (hfi : ∀ n y, f n (i n y) = y) (hf : ∀ n, Continuous (f n))
    (hi : ∀ n, Continuous (i n)) (n : ℕ) : Continuous (thread hfi n) :=
  Continuous.subtype_mk (continuous_pi fun m ↦ continuous_tr G f i hf hi n m) _

theorem isPreconnected_fibre [∀ n, CompactSpace (G n)] [∀ n, T2Space (G n)]
    (hfi : ∀ n y, f n (i n y) = y) (hf : ∀ n, IsMonotoneMap (f n))
    (hi : ∀ n, Continuous (i n)) (n : ℕ) (y : G n) :
    IsPreconnected {x : {x : ∀ n, G n // ∀ n, f n (x (n + 1)) = x n} | x.val n = y} := by
  have hK : ∀ m, n ≤ m → IsPreconnected {z : G m | tr G f i m n z = y} := by
    intro m hm
    induction m, hm using Nat.le_induction with
    | base => simp only [tr_self, ofPred_eq_eq_singleton, isPreconnected_singleton]
    | succ m hm ih =>
      have := MapFibres.isPreconnected_preimage_of_isClosedMap (hf m).1.isClosedMap (hf m).2.2 ih
      convert this using 1
      ext z
      exact iff_of_eq (congrArg (· = y) (tr_succ_left G f i hm z))
  have hbase : ∀ m, n ≤ m →
      thread hfi n y ∈ thread hfi m '' {z : G m | tr G f i m n z = y} := by
    intro m hm
    induction m, hm using Nat.le_induction with
    | base => exact ⟨y, tr_self G f i n y, rfl⟩
    | succ m hm ih =>
      obtain ⟨z, hz, hzy⟩ := ih
      refine ⟨i m z, ?_, by rw [thread_succ, hzy]⟩
      change tr G f i (m + 1) n (i m z) = y
      rw [tr_succ_left G f i hm, hfi]
      exact hz
  have hU : IsPreconnected (⋃ m : {m // n ≤ m},
      thread hfi m.val '' {z : G m.val | tr G f i m.val n z = y}) :=
    isPreconnected_iUnion ⟨thread hfi n y, mem_iInter.2 fun m ↦ hbase m.val m.property⟩ fun m ↦
      (hK m.val m.property).image _
        (continuous_thread hfi (fun k ↦ (hf k).1) hi m.val).continuousOn
  refine hU.subset_closure ?_ ?_
  · refine iUnion_subset fun m ↦ ?_
    rintro _ ⟨z, hz, rfl⟩
    exact hz
  · intro x hx
    refine mem_closure_of_tendsto (tendsto_thread hfi x) ?_
    filter_upwards [eventually_ge_atTop n] with m hm
    exact mem_iUnion.2 ⟨⟨m, hm⟩, x.val m, (tr_coord x hm).trans hx, rfl⟩

end Limit

/-- A limit of an inverse sequence of monotone retractions has monotone retractions onto copies of
the spaces of the sequence whose images meet two given nonempty open sets. -/
theorem exists_retraction {X : Type} [TopologicalSpace X] (G : ℕ → Type)
    [∀ n, TopologicalSpace (G n)] [∀ n, CompactSpace (G n)] [∀ n, T2Space (G n)]
    (f : ∀ n, G (n + 1) → G n) (i : ∀ n, G n → G (n + 1)) (hfi : ∀ n y, f n (i n y) = y)
    (hf : ∀ n, IsMonotoneMap (f n)) (hi : ∀ n, Continuous (i n))
    (φ : X ≃ₜ {x : ∀ n, G n // ∀ n, f n (x (n + 1)) = x n}) {U V : Set X} (hU : IsOpen U)
    (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty) :
    ∃ (n : ℕ) (j : G n → X) (r : X → X), Continuous j ∧ Function.Injective j ∧ Continuous r ∧
      range r = range j ∧ (∀ x, r (r x) = r x) ∧ (∀ x, IsPreconnected (r ⁻¹' {r x})) ∧
      (range r ∩ U).Nonempty ∧ (range r ∩ V).Nonempty := by
  obtain ⟨u, hu⟩ := hUn
  obtain ⟨v, hv⟩ := hVn
  have hlim : ∀ x : X, Tendsto (fun m ↦ φ.symm (thread hfi m ((φ x).val m))) atTop (𝓝 x) := by
    intro x
    have := (φ.symm.continuous.tendsto _).comp (tendsto_thread hfi (φ x))
    rwa [φ.symm_apply_apply] at this
  obtain ⟨n, hnu, hnv⟩ := (((hlim u).eventually (hU.mem_nhds hu)).and
    ((hlim v).eventually (hV.mem_nhds hv))).exists
  have hth : ∀ y : G n, (thread hfi n y).val n = y := tr_self G f i n
  have hinj : Function.Injective fun y ↦ φ.symm (thread hfi n y) := by
    intro y z h
    have := congrArg (fun x ↦ x.val n) (φ.symm.injective h)
    simpa only [hth] using this
  refine ⟨n, fun y ↦ φ.symm (thread hfi n y), fun x ↦ φ.symm (thread hfi n ((φ x).val n)),
    φ.symm.continuous.comp (continuous_thread hfi (fun k ↦ (hf k).1) hi n), hinj, ?_, ?_, ?_, ?_,
    ⟨_, ⟨u, rfl⟩, hnu⟩, ⟨_, ⟨v, rfl⟩, hnv⟩⟩
  · exact φ.symm.continuous.comp ((continuous_thread hfi (fun k ↦ (hf k).1) hi n).comp
      ((continuous_apply n).comp (continuous_subtypeVal.comp φ.continuous)))
  · refine Subset.antisymm ?_ ?_
    · rintro _ ⟨x, rfl⟩
      exact ⟨_, rfl⟩
    · rintro _ ⟨y, rfl⟩
      exact ⟨φ.symm (thread hfi n y), by simp only [φ.apply_symm_apply, hth]⟩
  · intro x
    simp only [φ.apply_symm_apply, hth]
  · intro x
    have h := isPreconnected_fibre hfi hf hi n ((φ x).val n)
    have h2 := h.image φ.symm φ.symm.continuous.continuousOn
    convert h2 using 1
    ext z
    constructor
    · intro hz
      exact ⟨φ z, hinj hz, φ.symm_apply_apply z⟩
    · rintro ⟨w, hw, rfl⟩
      change φ.symm (thread hfi n ((φ (φ.symm w)).val n)) = φ.symm (thread hfi n ((φ x).val n))
      rw [φ.apply_symm_apply]
      exact congrArg (fun y ↦ φ.symm (thread hfi n y)) hw

end TopologyByExample.OpenProblems.Resolved.GraphLimits
