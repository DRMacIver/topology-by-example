/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.FadingScale
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.SetTheory.Cardinal.Pigeonhole
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# A nondiscrete space whose function space is an open image of a power of the line

Let `κ` be a set of cardinality greater than the continuum. The space `X` consists of isolated
points, the injective sequences in `κ`, and one further point `∞`. The basic
neighbourhoods of `∞` are given by functions `w : κ → ℝ` and contain the sequences on which `w`
is constant. Countably many functions `w` can be coded into one, so a function `f` on `X` is
continuous if and only if there is `w` such that `f s = f ∞` for all sequences `s` on which `w`
is constant. As `κ` is large, every `w` is constant on some sequence, and `X` is not discrete.

A continuous function on `X` is described by its value at `∞`, a function `w`, and arbitrary
real numbers `φ s` for the sequences `s` on which `w` is not constant. We write `φ s` as the value
of a function which is continuous in `w` and in countably many further real variables, vanishes
when `w` is constant on `s`, and is as open as this allows. This gives a continuous surjection
of a power of the line onto `C_p(X)`. It is open because the function `w` can be replaced, off any
finite set `F`, by a function which has the same constancy properties and avoids the values
on `F`.

This answers six questions of Tkachuk on open images of products in the negative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ConstantOnSequences

open TkachukCpOpenProblems FadingScale

/-- Injective sequences in a set larger than the continuum. -/
@[expose] def Seq : Type := {s : ℕ → Set ℝ // Function.Injective s}

/-- The function `w` is constant on the sequence `s`. -/
@[expose] def ConstOn (w : Set ℝ → ℝ) (s : Seq) : Prop := ∀ i, w (s.val i) = w (s.val 0)

/-- Isolated points for the sequences and one further point. -/
@[expose] def Space : Type := Option Seq

/-- The further point. -/
@[expose] def Space.infty : Space := none

/-- The isolated points. -/
@[expose] def Space.pt (s : Seq) : Space := some s

open Space

private theorem exists_code : ∃ c : (ℕ → ℝ) → ℝ, Function.Injective c := by
  have h : Cardinal.mk (ℕ → ℝ) ≤ Cardinal.mk ℝ := by
    rw [← Cardinal.power_def, Cardinal.mk_real, Cardinal.mk_nat, Cardinal.continuum_power_aleph0]
  exact ⟨_, (Cardinal.le_def _ _ |>.1 h).some.injective⟩

/-- Countably many functions can be coded into one. -/
private theorem exists_combine (w : ℕ → Set ℝ → ℝ) :
    ∃ v : Set ℝ → ℝ, ∀ s, ConstOn v s → ∀ n, ConstOn (w n) s := by
  obtain ⟨c, hc⟩ := exists_code
  exact ⟨fun a ↦ c fun n ↦ w n a, fun s hs n i ↦ congrFun (hc (hs i)) n⟩

instance : TopologicalSpace Space where
  IsOpen U := infty ∈ U → ∃ w, ∀ s, ConstOn w s → pt s ∈ U
  isOpen_univ _ := ⟨0, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV h := by
    obtain ⟨u, hu⟩ := hU h.1
    obtain ⟨v, hv⟩ := hV h.2
    obtain ⟨w, hw⟩ := exists_combine fun n ↦ if n = 0 then u else v
    exact ⟨w, fun s hs ↦ ⟨hu s (hw s hs 0), hv s (hw s hs 1)⟩⟩
  isOpen_sUnion 𝒰 h := by
    rintro ⟨U, hU, hi⟩
    obtain ⟨w, hw⟩ := h U hU hi
    exact ⟨w, fun s hs ↦ ⟨U, hU, hw s hs⟩⟩

private theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ (infty ∈ U → ∃ w, ∀ s, ConstOn w s → pt s ∈ U) := Iff.rfl

private theorem isOpen_of_notMem {U : Set Space} (h : infty ∉ U) : IsOpen U :=
  isOpen_iff.2 fun h' ↦ (h h').elim

private theorem exists_not_constOn (s : Seq) : ∃ w, ¬ ConstOn w s := by
  classical
  refine ⟨fun a ↦ if a = s.val 0 then 0 else 1, fun h ↦ ?_⟩
  have h1 : (if s.val 1 = s.val 0 then (0 : ℝ) else 1) =
    if s.val 0 = s.val 0 then 0 else 1 := h 1
  rw [ite_eq_left (c := s.val 0 = s.val 0) rfl,
    ite_eq_right fun h ↦ one_ne_zero (s.property h)] at h1
  exact one_ne_zero h1

instance : T1Space Space := by
  refine ⟨fun x ↦ ⟨isOpen_iff.2 fun h ↦ ?_⟩⟩
  cases x with
  | none => exact (h rfl).elim
  | some s =>
    obtain ⟨w, hw⟩ := exists_not_constOn s
    exact ⟨w, fun t ht (h : pt t = pt s) ↦ hw (Option.some.inj h ▸ ht)⟩

instance : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) fun x U hx hU ↦ ?_
  by_cases h : infty ∈ U
  · exact ⟨U, ⟨⟨isOpen_of_notMem fun h' ↦ h' h⟩, hU⟩, hx, Subset.rfl⟩
  · refine ⟨{x}, ⟨isClosed_singleton, isOpen_of_notMem ?_⟩, rfl, singleton_subset_iff.2 hx⟩
    rintro rfl
    exact h hx

instance : T35Space Space := ⟨⟩

/-- Every function on the large set is constant on some sequence. -/
private theorem exists_constOn (w : Set ℝ → ℝ) : ∃ s, ConstOn w s := by
  obtain ⟨r, hr⟩ : ∃ r, (w ⁻¹' {r}).Infinite := by
    by_contra h
    push Not at h
    have h1 : Cardinal.mk (Set ℝ) ≤ Cardinal.mk ℝ := by
      have h2 : (univ : Set (Set ℝ)) = ⋃ r, w ⁻¹' {r} := by
        ext a
        simp
      rw [← Cardinal.mk_univ, h2]
      refine (Cardinal.mk_iUnion_le _).trans ?_
      refine (mul_le_mul_right (ciSup_le' fun r ↦
        (h r).lt_aleph0.le) _).trans ?_
      rw [Cardinal.mk_real, Cardinal.continuum_mul_aleph0]
    rw [Cardinal.mk_set] at h1
    exact h1.not_gt (Cardinal.cantor _)
  refine ⟨⟨fun n ↦ hr.natEmbedding _ n, fun i j h ↦
    (hr.natEmbedding _).injective (Subtype.ext h)⟩, fun i ↦ ?_⟩
  exact (hr.natEmbedding _ i).property.trans (hr.natEmbedding _ 0).property.symm

theorem not_discreteTopology : ¬ DiscreteTopology Space := by
  intro h
  obtain ⟨w, hw⟩ := isOpen_iff.1 (isOpen_discrete ({infty} : Set Space)) rfl
  obtain ⟨s, hs⟩ := exists_constOn w
  exact Option.some_ne_none s (hw s hs)

/-- A function is continuous if it agrees with its value at the further point on a neighbourhood
of it. -/
theorem continuous_of_eq {g : Space → ℝ} (w : Set ℝ → ℝ)
    (h : ∀ s, ConstOn w s → g (pt s) = g infty) : Continuous g :=
  continuous_def.2 fun U _ ↦ isOpen_iff.2 fun hi ↦
    ⟨w, fun s hs ↦ by rw [mem_preimage, h s hs]; exact hi⟩

private theorem exists_eq_of_continuous {g : Space → ℝ} (hg : Continuous g) :
    ∃ w, ∀ s, ConstOn w s → g (pt s) = g infty := by
  have h (n : ℕ) : ∃ w, ∀ s, ConstOn w s → dist (g (pt s)) (g infty) < 1 / (n + 1) :=
    isOpen_iff.1 (Metric.isOpen_ball.preimage hg)
      (Metric.mem_ball_self (by positivity : (0 : ℝ) < 1 / (n + 1)))
  choose w hw using h
  obtain ⟨v, hv⟩ := exists_combine w
  refine ⟨v, fun s hs ↦ dist_le_zero.1 (le_of_forall_pos_lt_add fun ε hε ↦ ?_)⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  rw [zero_add]
  exact (hw n s (hv s hs n)).trans hn

/-! ### The map -/

/-- A continuous measure of how far a sequence is from being constant. -/
theorem exists_gauge : ∃ ρ : (ℕ → ℝ) → ℝ, Continuous ρ ∧ (∀ x, 0 ≤ ρ x) ∧
    ∀ x, ρ x = 0 ↔ ∀ i, x i = x 0 := by
  let := metrizableSpaceMetric (ℕ → ℝ)
  have hc : IsClosed {x : ℕ → ℝ | ∀ i, x i = x 0} := by
    rw [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_eq (continuous_apply i) (continuous_apply 0)
  refine ⟨fun x ↦ Metric.infDist x {x : ℕ → ℝ | ∀ i, x i = x 0}, Metric.continuous_infDist_pt _,
    fun _ ↦ Metric.infDist_nonneg, fun x ↦ (hc.mem_iff_infDist_zero ⟨0, fun _ ↦ rfl⟩).symm⟩

private noncomputable def gauge : (ℕ → ℝ) → ℝ := exists_gauge.choose

private theorem continuous_gauge : Continuous gauge := exists_gauge.choose_spec.1

private theorem gauge_nonneg (x : ℕ → ℝ) : 0 ≤ gauge x := exists_gauge.choose_spec.2.1 x

private theorem gauge_eq_zero {x : ℕ → ℝ} : gauge x = 0 ↔ ∀ i, x i = x 0 :=
  exists_gauge.choose_spec.2.2 x

/-- Coordinates: the value at the further point, the function `w`, and two real sequences for
each isolated point. -/
abbrev Coord : Type := Option (Set ℝ ⊕ Seq × (ℕ ⊕ ℕ))

/-- The distance of `w` from being constant on a sequence. -/
private noncomputable def height (p : Coord → ℝ) (s : Seq) : ℝ :=
  gauge fun i ↦ p (some (.inl (s.val i)))

private noncomputable def jump (p : Coord → ℝ) (s : Seq) : ℝ :=
  fade (height p s) (fun k ↦ p (some (.inr (s, .inl k)))) fun k ↦ p (some (.inr (s, .inr k)))

private theorem jump_eq_zero {p : Coord → ℝ} {s : Seq}
    (h : ConstOn (fun a ↦ p (some (.inl a))) s) : jump p s = 0 := by
  have : height p s = 0 := gauge_eq_zero.2 h
  rw [jump, this, fade_zero]

private theorem continuous_height (s : Seq) : Continuous fun p ↦ height p s :=
  continuous_gauge.comp (continuous_pi fun _ ↦ continuous_apply _)

private theorem continuous_jump (s : Seq) : Continuous fun p ↦ jump p s :=
  continuous_fade (continuous_height s) (fun _ ↦ gauge_nonneg _)
    (continuous_pi fun _ ↦ continuous_apply _) (continuous_pi fun _ ↦ continuous_apply _)

/-- The surjection of a power of the line onto the function space. -/
noncomputable def toCp (p : Coord → ℝ) : CpSpace Space :=
  ⟨fun x ↦ p none + Option.elim x 0 (jump p),
    continuous_of_eq (fun a ↦ p (some (.inl a))) fun s hs ↦ by
      change p none + jump p s = p none + 0
      rw [jump_eq_zero hs]⟩

private theorem toCp_infty (p : Coord → ℝ) : (toCp p).val infty = p none := add_zero _

private theorem toCp_pt (p : Coord → ℝ) (s : Seq) : (toCp p).val (pt s) = p none + jump p s := rfl

theorem continuous_toCp : Continuous toCp := by
  refine (continuous_pi fun x ↦ (continuous_apply none).add ?_).subtype_mk _
  cases x with
  | none => exact continuous_const
  | some s => exact continuous_jump s

private theorem continuous_eval (x : Space) : Continuous fun g : CpSpace Space ↦ g.val x :=
  (continuous_apply x).comp continuous_subtypeVal

theorem isOpenMap_toCp : IsOpenMap toCp := by
  classical
  refine isOpenMap_iff_nhds_le.2 fun p O hO ↦ ?_
  -- a basic neighbourhood
  obtain ⟨I, ε, hε, hIO⟩ : ∃ (I : Finset Coord) (ε : ℝ), 0 < ε ∧
      ∀ q : Coord → ℝ, (∀ i ∈ I, |q i - p i| < ε) → toCp q ∈ O := by
    obtain ⟨V, hVO, hV, hpV⟩ := mem_nhds_iff.1 (mem_map.1 hO)
    obtain ⟨I, u, hu, huV⟩ := isOpen_pi_iff.1 hV p hpV
    choose! r hr hru using fun i (hi : i ∈ I) ↦ Metric.isOpen_iff.1 (hu i hi).1 _ (hu i hi).2
    rcases I.eq_empty_or_nonempty with rfl | hI
    · exact ⟨∅, 1, one_pos, fun q _ ↦ hVO (huV fun i hi ↦ by simp at hi)⟩
    refine ⟨I, I.inf' hI r, (Finset.lt_inf'_iff _).2 hr, fun q hq ↦ hVO (huV fun i hi ↦ ?_)⟩
    exact hru i hi ((hq i hi).trans_le (Finset.inf'_le _ hi))
  let E : Set Seq := {s | ∃ k, some (.inr (s, k)) ∈ I}
  have hE : E.Finite := by
    refine ((I.finite_toSet.preimage (f := fun k : Seq × (ℕ ⊕ ℕ) ↦ (some (.inr k) : Coord))
      fun a _ b _ h ↦ by simpa using h).image Prod.fst).subset ?_
    rintro s ⟨k, hk⟩
    exact ⟨(s, k), hk, rfl⟩
  obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ s k, (some (.inr (s, .inl k)) ∈ I → k < N) ∧
      (some (.inr (s, .inr k)) ∈ I → k < N) := by
    let num : Coord → ℕ := fun i ↦ i.elim 0 (Sum.elim 0 fun q ↦ q.2.elim id id)
    refine ⟨I.sup num + 1, fun s k ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
    · exact Nat.lt_succ_of_le (Finset.le_sup (f := num) h)
    · exact Nat.lt_succ_of_le (Finset.le_sup (f := num) h)
  -- local solvability at the finitely many restricted isolated points
  have hloc (s : Seq) := eventually_exists_fade_eq (gauge_nonneg fun i ↦ p (some (.inl (s.val i))))
    (fun k ↦ p (some (.inr (s, .inl k)))) (fun k ↦ p (some (.inr (s, .inr k)))) N hε
  choose A hA B hB hAB using fun s ↦ mem_nhds_prod_iff.1 (hloc s)
  -- the function `w` only matters on a finite set
  obtain ⟨F, hFI, hFA⟩ : ∃ F : Finset (Set ℝ), (∀ a, some (.inl a) ∈ I → a ∈ F) ∧
      ∀ w : Set ℝ → ℝ, (∀ a ∈ F, w a = p (some (.inl a))) →
        ∀ s ∈ E, gauge (fun i ↦ w (s.val i)) ∈ A s := by
    have hW : {w : Set ℝ → ℝ | ∀ s ∈ E, gauge (fun i ↦ w (s.val i)) ∈ A s} ∈
        𝓝 fun a ↦ p (some (.inl a)) := by
      refine (eventually_all_finite hE).2 fun s _ ↦ ?_
      have hc : Continuous fun w : Set ℝ → ℝ ↦ gauge fun i ↦ w (s.val i) :=
        continuous_gauge.comp (continuous_pi fun _ ↦ continuous_apply _)
      exact hc.continuousAt (hA s)
    obtain ⟨V, hVO, hV, hpV⟩ := mem_nhds_iff.1 hW
    obtain ⟨F, u, hu, huV⟩ := isOpen_pi_iff.1 hV _ hpV
    have hfin : {a | (some (.inl a) : Coord) ∈ I}.Finite :=
      I.finite_toSet.preimage fun a _ b _ h ↦ by simpa using h
    refine ⟨F ∪ hfin.toFinset, fun a ha ↦ Finset.mem_union_right _ (hfin.mem_toFinset.2 ha),
      fun w hw ↦ hVO (huV fun a ha ↦ ?_)⟩
    rw [hw a (Finset.mem_union_left _ ha)]
    exact (hu a ha).2
  obtain ⟨R, hR⟩ : ∃ R : ℝ, ∀ a ∈ F, p (some (.inl a)) ≤ R := by
    obtain ⟨R, hR⟩ := (F.image fun a ↦ p (some (.inl a))).bddAbove
    exact ⟨R, fun a ha ↦ hR (Finset.mem_coe.2 (Finset.mem_image_of_mem _ ha))⟩
  -- the neighbourhood of the image
  have hnhds : ∀ᶠ g : CpSpace Space in 𝓝 (toCp p), |g.val infty - p none| < ε ∧
      ∀ s ∈ E, g.val (pt s) - g.val infty ∈ B s := by
    refine .and ?_ ((eventually_all_finite hE).2 fun s _ ↦ ?_)
    · have h1 : ContinuousAt (fun g : CpSpace Space ↦ |g.val infty - p none|) (toCp p) :=
        ((continuous_eval infty).sub continuous_const).abs.continuousAt
      refine h1.eventually (gt_mem_nhds ?_)
      change |(toCp p).val infty - p none| < ε
      rw [toCp_infty, sub_self, abs_zero]
      exact hε
    · have h1 : ContinuousAt (fun g : CpSpace Space ↦ g.val (pt s) - g.val infty) (toCp p) :=
        ((continuous_eval (pt s)).sub (continuous_eval infty)).continuousAt
      refine h1 ?_
      change B s ∈ 𝓝 ((toCp p).val (pt s) - (toCp p).val infty)
      rw [toCp_infty, toCp_pt, add_sub_cancel_left]
      exact hB s
  filter_upwards [hnhds] with g hg
  obtain ⟨w', hw'⟩ := exists_eq_of_continuous g.property
  let w : Set ℝ → ℝ := fun a ↦ if a ∈ F then p (some (.inl a)) else R + Real.exp (w' a)
  have hwF : ∀ a ∈ F, w a = p (some (.inl a)) := fun a ha ↦ ite_eq_left ha
  have hconst : ∀ s, ConstOn w s → ConstOn w' s := by
    intro s hs
    obtain ⟨i, hi⟩ : ∃ i, s.val i ∉ F := by
      by_contra h
      push Not at h
      exact Set.infinite_univ ((F.finite_toSet.preimage s.property.injOn).subset fun i _ ↦ h i)
    have hall : ∀ j, s.val j ∉ F := fun j hj ↦ by
      have h1 : w (s.val j) = w (s.val i) := (hs j).trans (hs i).symm
      simp only [w, ite_eq_left hj, ite_eq_right hi] at h1
      have h2 := hR _ hj
      have h3 := Real.exp_pos (w' (s.val i))
      linarith
    intro j
    have h1 := hs j
    simp only [w, ite_eq_right (hall _)] at h1
    exact Real.exp_injective (add_left_cancel h1)
  have hzero : ∀ s, gauge (fun i ↦ w (s.val i)) = 0 → g.val (pt s) - g.val infty = 0 :=
    fun s hs ↦ sub_eq_zero.2 (hw' s (hconst s (gauge_eq_zero.1 hs)))
  have hsol : ∀ s, ∃ τ c : ℕ → ℝ, (s ∈ E → ∀ k < N,
      |τ k - p (some (.inr (s, .inl k)))| < ε ∧ |c k - p (some (.inr (s, .inr k)))| < ε) ∧
        fade (gauge fun i ↦ w (s.val i)) τ c = g.val (pt s) - g.val infty := by
    intro s
    by_cases hs : s ∈ E
    · obtain ⟨τ, c, h1, h2⟩ := hAB s (mk_mem_prod (hFA w hwF s hs) (hg.2 s hs))
        (gauge_nonneg _) (hzero s)
      exact ⟨τ, c, fun _ ↦ h1, h2⟩
    · obtain ⟨τ, c, h⟩ := exists_fade_eq_of_imp (gauge_nonneg _) (hzero s)
      exact ⟨τ, c, fun h' ↦ (hs h').elim, h⟩
  choose τ c hτc hfade using hsol
  let q : Coord → ℝ := fun i ↦ i.elim (g.val infty)
    (Sum.elim w fun r ↦ r.2.elim (τ r.1) (c r.1))
  have hq : toCp q = g := by
    refine Subtype.ext (funext fun x ↦ ?_)
    cases x with
    | none => exact toCp_infty q
    | some s =>
      refine (toCp_pt q s).trans ?_
      have h1 : jump q s = g.val (pt s) - g.val infty := hfade s
      rw [h1]
      exact add_sub_cancel _ _
  rw [← hq]
  refine hIO q fun i hi ↦ ?_
  rcases i with _ | a | ⟨s, k | k⟩
  · exact hg.1
  · have : q (some (.inl a)) = p (some (.inl a)) := hwF a (hFI a hi)
    rw [this, sub_self, abs_zero]
    exact hε
  · exact (hτc s ⟨_, hi⟩ k ((hN s k).1 hi)).1
  · exact (hτc s ⟨_, hi⟩ k ((hN s k).2 hi)).2

theorem surjective_toCp : Function.Surjective toCp := by
  intro g
  obtain ⟨w, hw⟩ := exists_eq_of_continuous g.property
  have hsol : ∀ s : Seq, ∃ τ c : ℕ → ℝ,
      fade (gauge fun i ↦ w (s.val i)) τ c = g.val (pt s) - g.val infty := fun s ↦
    exists_fade_eq_of_imp (gauge_nonneg _) fun hs ↦
      sub_eq_zero.2 (hw s (gauge_eq_zero.1 hs))
  choose τ c hfade using hsol
  refine ⟨fun i ↦ i.elim (g.val infty) (Sum.elim w fun r ↦ r.2.elim (τ r.1) (c r.1)),
    Subtype.ext (funext fun x ↦ ?_)⟩
  cases x with
  | none => exact toCp_infty _
  | some s =>
    refine (toCp_pt _ s).trans ?_
    refine (congrArg (g.val infty + ·) (hfade s)).trans ?_
    exact add_sub_cancel _ _

end TopologyByExample.OpenProblems.Resolved.ConstantOnSequences

end
