/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniformCpTags
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Maps.Proper.CompactlyGenerated
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Order.LiminfLimsup

/-!
# Uniformly dense hereditarily normal subspaces of Cₚ(X)

For infinite X we produce the countably many auxiliary closed sets required by
the spare coordinate criterion.

* If every continuous function is bounded, choose an injective sequence of
  points. Bound the values along a tail by a rational number just above their
  limit superior. Infinitely many values can then be raised over the bound by
  a small change.
* An unbounded continuous function supplies a sequence whose image is closed
  discrete in the real line. By Tietze extension we can independently round
  the values on this sequence to the middle of intervals of a fixed mesh.
  Impose the closed condition that the values stay away from the mesh points.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.UniformCpPerfect

open TkachukCpOpenProblems

variable {X : Type} [TopologicalSpace X] {Y : Set (CpSpace X)}

omit [TopologicalSpace X] in
private theorem eventually_outside {x : ℕ → X} (hx : Function.Injective x) (F : Finset X) :
    ∀ᶠ n in atTop, x n ∉ F := by
  rw [← Nat.cofinite_eq_atTop]
  exact hx.tendsto_cofinite.eventually F.eventually_cofinite_notMem

private theorem bounded_spare [Infinite X] (hY : IsUniformlyDenseInCp Y)
    (hb : ∀ f : CpSpace X, BddAbove (range f.val)) (r : ℝ) (hr : 0 < r) :
    SpareCoordinates Y r := by
  let x := Infinite.natEmbedding X
  let L (p : ℕ × ℚ) := {z : X → ℝ | ∀ n ≥ p.1, z (x n) ≤ (p.2 : ℝ)}
  refine ⟨ℕ × ℚ, inferInstance, range x, countable_range _, L, fun p ↦ ?_,
    fun p F ↦ ?_, fun f ↦ ?_⟩
  · simp only [L, ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_le (continuous_apply (x n)) continuous_const
  · obtain ⟨n, hn, hF⟩ := ((eventually_ge_atTop p.1).and (eventually_outside x.injective F)).exists
    exact ⟨x n, hF, (p.2 : ℝ) + 1, fun z hz h ↦ by linarith [h n hn]⟩
  · obtain ⟨y, hy⟩ := approx hY f (show 0 < r / 8 by positivity)
    let u := fun n ↦ y.val.val (x n)
    obtain ⟨b, hb'⟩ := hb y.val
    have hu : IsBoundedUnder (· ≤ ·) atTop u :=
      ⟨b, eventually_map.mpr (Eventually.of_forall fun n ↦ hb' (mem_range_self (x n)))⟩
    obtain ⟨c, hc⟩ := hb ⟨fun x ↦ -y.val.val x, y.val.property.neg⟩
    have hl : IsCoboundedUnder (· ≤ ·) atTop u := by
      apply isCoboundedUnder_le_of_le atTop (x := -c)
      intro n
      exact neg_le.mp (hc (mem_range_self (x n)))
    let a := limsup u atTop
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (show a < a + r / 4 by linarith)
    obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_lt_of_limsup_lt hq hu)
    refine ⟨(N, q), y, fun n hn ↦ (hN n hn).le, fun t ↦ (hy t).trans (by linarith), fun F ↦ ?_⟩
    have hfreq := frequently_lt_of_lt_limsup hl (show a - r / 4 < a by linarith)
    obtain ⟨n, hn, hn', hx⟩ := (hfreq.and_eventually
      ((eventually_ge_atTop N).and (eventually_outside x.injective F))).exists
    refine ⟨x n, mem_range_self _, hx, (q : ℝ) + r / 4, ?_, r / 8, by positivity,
      fun z hz hz' ↦ ?_⟩
    · have h₁ : a - r / 4 < y.val.val (x n) := hn
      have h₂ : y.val.val (x n) < (q : ℝ) := hN n hn'
      obtain ⟨h₃, h₄⟩ := abs_lt.mp (hy (x n))
      rw [abs_lt]
      constructor <;> linarith
    · have h₁ : z (x n) ≤ (q : ℝ) := hz' n hn'
      linarith [(abs_lt.mp hz).1]

private theorem sequence {g : CpSpace X} (hg : ¬BddAbove (range g.val)) :
    ∃ x : ℕ → X, Function.Injective x ∧ IsClosedEmbedding (g.val ∘ x) := by
  have step (n : ℕ) : ∃ t : X, (n : ℝ) < g.val t := by
    obtain ⟨_, ⟨t, rfl⟩, ht⟩ := not_bddAbove_iff.mp hg (n : ℝ)
    exact ⟨t, ht⟩
  choose u hu using step
  have ht : Tendsto (g.val ∘ u) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ (hu n).le) tendsto_natCast_atTop_atTop
  obtain ⟨φ, hφ, hm⟩ := strictMono_subseq_of_tendsto_atTop ht
  have hp : IsProperMap (g.val ∘ (u ∘ φ)) := by
    refine isProperMap_iff_tendsto_cocompact.mpr ⟨continuous_of_discreteTopology, ?_⟩
    rw [cocompact_eq_atTop]
    exact (ht.comp hφ.tendsto_atTop).mono_right atTop_le_cocompact
  exact ⟨u ∘ φ, fun _ _ h ↦ hm.injective (congrArg g.val h),
    .of_continuous_injective_isClosedMap hp.continuous hm.injective hp.isClosedMap⟩

private theorem unbounded_spare (hY : IsUniformlyDenseInCp Y) {g : CpSpace X}
    (hg : ¬BddAbove (range g.val)) (r : ℝ) (hr : 0 < r) : SpareCoordinates Y r := by
  obtain ⟨x, hx, he⟩ := sequence hg
  let L := {z : X → ℝ | ∀ n : ℕ, ∀ k : ℤ, r / 4 ≤ |z (x n) - k * r|}
  refine ⟨Unit, inferInstance, range x, countable_range _, fun _ ↦ L,
    fun _ ↦ ?_, fun _ F ↦ ?_, fun f ↦ ?_⟩
  · simp only [L, ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun k ↦
      isClosed_le continuous_const (((continuous_apply (x n)).sub continuous_const).abs)
  · obtain ⟨n, hn⟩ := (eventually_outside hx F).exists
    refine ⟨x n, hn, 0, fun z hz h ↦ ?_⟩
    have := h n 0
    simp [hz] at this
    linarith
  · let m (n : ℕ) := ⌊f.val (x n) / r⌋
    let v (n : ℕ) := (m n : ℝ) * r
    have hv (n : ℕ) : v n ≤ f.val (x n) ∧ f.val (x n) < v n + r := by
      refine ⟨(le_div_iff₀ hr).mp (Int.floor_le _), ?_⟩
      have h : f.val (x n) < ((m n : ℝ) + 1) * r :=
        (div_lt_iff₀ hr).mp (Int.lt_floor_add_one _)
      rwa [add_mul, one_mul] at h
    let w (n : ℕ) := v n + r / 2
    obtain ⟨p, hp⟩ := ContinuousMap.exists_extension' he
      (⟨w, continuous_of_discreteTopology⟩ : C(ℕ, ℝ))
    let k : CpSpace X := ⟨fun t ↦ max (f.val t - r / 2) (min (p (g.val t)) (f.val t + r / 2)),
      (f.property.sub continuous_const).max
        ((p.continuous.comp g.property).min (f.property.add continuous_const))⟩
    have hk (n : ℕ) : k.val (x n) = w n := by
      have hn : p (g.val (x n)) = w n := congrFun hp n
      obtain ⟨h₁, h₂⟩ := hv n
      dsimp only [k]
      rw [hn, min_eq_left (by unfold w; linarith), max_eq_right (by unfold w; linarith)]
    obtain ⟨y, hy⟩ := approx hY k (show 0 < r / 4 by positivity)
    refine ⟨(), y, fun n a ↦ ?_, fun t ↦ ?_, fun F ↦ ?_⟩
    · have hn := abs_lt.mp (hy (x n))
      rw [hk] at hn
      dsimp only [w, v] at hn
      rcases le_or_gt a (m n) with h | h
      · have h' : (a : ℝ) ≤ m n := by exact_mod_cast h
        exact le_trans (by linarith [mul_le_mul_of_nonneg_right h' hr.le]) (le_abs_self _)
      · have h' : (m n : ℝ) + 1 ≤ a := by exact_mod_cast (Int.add_one_le_iff.mpr h)
        exact le_trans (by linarith [mul_le_mul_of_nonneg_right h' hr.le]) (neg_le_abs _)
    · have h₁ : f.val t - r / 2 ≤ k.val t := le_max_left _ _
      have h₂ : k.val t ≤ f.val t + r / 2 := max_le (by linarith) (min_le_right _ _)
      obtain ⟨h₃, h₄⟩ := abs_lt.mp (hy t)
      rw [abs_lt]
      constructor <;> linarith
    · obtain ⟨n, hn⟩ := (eventually_outside hx F).exists
      refine ⟨x n, mem_range_self _, hn, v n, ?_, r / 4, by positivity,
        fun z hz hz' ↦ hz.not_ge (hz' n (m n))⟩
      obtain ⟨h₁, h₂⟩ := hv n
      rw [abs_lt]
      constructor <;> linarith

/-- For arbitrary Tychonoff domains, a uniformly dense hereditarily normal
subspace forces perfect normality of the full space. -/
theorem stronger [T35Space X] [CompletelyNormalSpace Y] (hY : IsUniformlyDenseInCp Y) :
    PerfectlyNormalSpace (CpSpace X) := by
  cases finite_or_infinite X with
  | inl h =>
    exact (show IsInducing (Subtype.val : CpSpace X → X → ℝ) from ⟨rfl⟩).perfectlyNormalSpace
  | inr h =>
    apply perfect_of_spare hY
    by_cases hb : ∀ f : CpSpace X, BddAbove (range f.val)
    · exact bounded_spare hY hb
    obtain ⟨g, hg⟩ := not_forall.mp hb
    exact unbounded_spare hY hg

/-- TBE-OP-3205, Tkachuk's Problem 4.3.4. -/
theorem hereditary : CpUniformlyDenseHereditarilyNormalImpliesHereditarilyNormal := by
  intro X _ Y _ hY _
  have := stronger hY
  infer_instance

end TopologyByExample.OpenProblems.Resolved.UniformCpPerfect
