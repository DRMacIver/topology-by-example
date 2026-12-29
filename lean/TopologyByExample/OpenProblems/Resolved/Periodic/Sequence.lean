/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Tactic.FinCases

/-!
# A periodic homeomorphism from an equivariant null-homotopic map

Let a cyclic group of order six act on a compact metrizable space, with
the generator fixed-point-free. An equivariant self-map homotopic to a
constant yields a compact contractible metric continuum carrying such an
action. We encode the six translates of the homotopy by a control on a
six-armed star. Successively resetting the controls gives a contraction
of the space of compatible sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Periodic

open HoustonAndNadlerContinua

noncomputable section

private def ray (i : Fin 6) (t : unitInterval) (j : Fin 6) : ℝ :=
  if j = i then t.val else 0

private theorem continuous_ray (i : Fin 6) : Continuous (ray i) := by
  refine continuous_pi fun j => ?_
  unfold ray
  by_cases h : j = i
  · simp only [h, ↓reduceIte]
    exact continuous_subtypeVal
  · simp only [h, ↓reduceIte]
    exact continuous_const

private def star : Set (Fin 6 → ℝ) := range fun p : Fin 6 × unitInterval => ray p.1 p.2

private instance : CompactSpace star :=
  isCompact_iff_compactSpace.mp (isCompact_range
    (continuous_prod_of_discrete_left.mpr continuous_ray))

private def arm (i : Fin 6) (t : unitInterval) : star :=
  ⟨ray i t, ⟨i, t⟩, rfl⟩

private theorem continuous_arm (i : Fin 6) : Continuous (arm i) :=
  (continuous_ray i).subtype_mk _

private theorem arms (s : star) : ∃ i t, s = arm i t := by
  obtain ⟨⟨i, t⟩, h⟩ := s.property
  exact ⟨i, t, Subtype.ext h.symm⟩

private theorem arm_eq {i j : Fin 6} {s t : unitInterval} (h : arm i s = arm j t) :
    (i = j ∧ s = t) ∨ (s = 0 ∧ t = 0) := by
  have hh : ray i s = ray j t := congrArg Subtype.val h
  by_cases e : i = j
  · subst j
    exact Or.inl ⟨rfl, Subtype.ext (by simpa [ray] using congrFun hh i)⟩
  exact Or.inr ⟨Subtype.ext (by simpa [ray, e] using congrFun hh i),
    Subtype.ext (by simpa [ray, Ne.symm e] using (congrFun hh j).symm)⟩

private def turn (s : star) : star := by
  refine ⟨fun j => s.val (j - 1), ?_⟩
  obtain ⟨i, t, rfl⟩ := arms s
  refine ⟨⟨i + 1, t⟩, funext fun j => ?_⟩
  simp [arm, ray, sub_eq_iff_eq_add]

private theorem continuous_turn : Continuous turn := by
  unfold turn
  refine Continuous.subtype_mk (continuous_pi fun j => ?_) _
  exact (continuous_apply (j - 1)).comp continuous_subtypeVal

private theorem turn_arm (i : Fin 6) (t : unitInterval) : turn (arm i t) = arm (i + 1) t := by
  refine Subtype.ext (funext fun j => ?_)
  simp [turn, arm, ray, sub_eq_iff_eq_add]

private theorem turn_six (s : star) : turn^[6] s = s := by
  obtain ⟨i, t, rfl⟩ := arms s
  simp only [iterate_succ_apply, iterate_zero_apply, turn_arm]
  fin_cases i <;> rfl

private abbrev reset := arm 0 1

variable {K : Type}

private def branch (g : K → K) (H : K × unitInterval → K) (i : Fin 6)
    (a : K) (t : unitInterval) : K :=
  g^[i.val] (H (g^[6 - i.val] a, t))

private theorem branch_zero {g f : K → K} {H : K × unitInterval → K}
    (hg6 : ∀ x, g^[6] x = x) (he : ∀ x, f (g x) = g (f x))
    (h₀ : ∀ x, H (x, 0) = f x) (i : Fin 6) (a : K) :
    branch g H i a 0 = f a := by
  have h : Function.Commute f g := he
  unfold branch
  rw [h₀, ← h.iterate_right i.val _, ← iterate_add_apply,
    Nat.add_sub_of_le i.isLt.le, hg6]

private theorem branch_next {g : K → K} (hg6 : ∀ x, g^[6] x = x)
    (H : K × unitInterval → K) (i : Fin 6) (a : K) (t : unitInterval) :
    branch g H (i + 1) (g a) t = g (branch g H i a t) := by
  fin_cases i
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · change H (g^[6] (g a), t) = g (g^[5] (H (g a, t)))
    rw [hg6]
    exact (hg6 _).symm

variable [TopologicalSpace K]

private theorem transition [CompactSpace K] [T2Space K]
    (g : K → K) (hg : Continuous g) (hg6 : ∀ x, g^[6] x = x)
    (f : K → K) (he : ∀ x, f (g x) = g (f x))
    (p : K) (H : K × unitInterval → K) (hc : Continuous H)
    (h₀ : ∀ x, H (x, 0) = f x) (h₁ : ∀ x, H (x, 1) = p) :
    ∃ T : K × star → K, Continuous T ∧ (∀ a s, T (g a, turn s) = g (T (a, s))) ∧
      ∀ a, T (a, reset) = p := by
  let r : Fin 6 × (K × unitInterval) → K × star := fun z => (z.2.1, arm z.1 z.2.2)
  have hr : Continuous r :=
    continuous_prod_of_discrete_left.mpr fun i =>
      continuous_fst.prodMk ((continuous_arm i).comp continuous_snd)
  have hs : Surjective r := by
    rintro ⟨a, s⟩
    obtain ⟨i, t, rfl⟩ := arms s
    exact ⟨⟨i, a, t⟩, rfl⟩
  have hq := hr.isClosedMap.isQuotientMap hr hs
  let b : Fin 6 × (K × unitInterval) → K := fun z => branch g H z.1 z.2.1 z.2.2
  have hb : Continuous b :=
    continuous_prod_of_discrete_left.mpr fun i => (hg.iterate i.val).comp
      (hc.comp (((hg.iterate (6 - i.val)).comp continuous_fst).prodMk continuous_snd))
  have hbr : ∀ u v, r u = r v → b u = b v := by
    rintro ⟨i, a, s⟩ ⟨j, d, t⟩ h
    obtain ⟨e, e'⟩ : a = d ∧ arm i s = arm j t := Prod.mk.inj h
    subst d
    rcases arm_eq e' with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rfl
    · exact (branch_zero hg6 he h₀ i a).trans (branch_zero hg6 he h₀ j a).symm
  let T : K × star → K := fun x => b (hs x).choose
  have ht : ∀ u, T (r u) = b u := fun u => hbr _ _ (hs (r u)).choose_spec
  have hta : ∀ i a t, T (a, arm i t) = branch g H i a t := fun i a t => ht ⟨i, a, t⟩
  refine ⟨T, ?_, ?_, ?_⟩
  · rw [hq.continuous_iff, show T ∘ r = b from funext ht]
    exact hb
  · intro a s
    obtain ⟨i, t, rfl⟩ := arms s
    rw [turn_arm, hta, hta, branch_next hg6]
  · intro a
    rw [hta 0 a 1]
    exact h₁ _

/- The phase of control n moves from 0 to 2 on the dyadic interval
[1 − 2⁻ⁿ, 1 − 2⁻⁽ⁿ⁺¹⁾]. At most one control moves at any given time. -/

private def phase (n : ℕ) (t : unitInterval) : ℝ :=
  max 0 (min 2 (4 - 4 * 2 ^ n * (1 - t.val)))

private theorem continuous_phase (n : ℕ) : Continuous (phase n) := by
  unfold phase
  fun_prop

private theorem phase_zero (n : ℕ) : phase n 0 = 0 := by
  have hp := one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2) (n := n)
  apply max_eq_left
  apply le_trans (min_le_right _ _)
  change 4 - 4 * (2 : ℝ) ^ n * (1 - 0) ≤ 0
  linarith

private theorem phase_one (n : ℕ) : phase n 1 = 2 := by
  norm_num [phase]

private theorem phase_next (n : ℕ) (t : unitInterval) (h : phase n t ≠ 2) :
    phase (n + 1) t = 0 := by
  have hr : 4 - 4 * 2 ^ n * (1 - t.val) < 2 := by
    by_contra! he
    exact h (by rw [phase, min_eq_left he, max_eq_right (by norm_num : (0 : ℝ) ≤ 2)])
  apply max_eq_left
  apply le_trans (min_le_right _ _)
  rw [pow_succ]
  linarith

private theorem bounds (s : star) (j : Fin 6) : s.val j ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨i, t, rfl⟩ := arms s
  change ray i t j ∈ Icc (0 : ℝ) 1
  unfold ray
  split
  · exact t.property
  · exact ⟨le_rfl, zero_le_one⟩

/-- Shrink a control to the common origin and then move out to the reset point. -/
private def slide (s : star) (r : ℝ) : star := by
  refine ⟨fun j => max 0 (s.val j - max 0 r) +
    if j = 0 then min 1 (max 0 (r - 1)) else 0, ?_⟩
  by_cases hr : r ≤ 1
  · obtain ⟨i, t, rfl⟩ := arms s
    let t' : unitInterval := ⟨max 0 (t.val - max 0 r), le_max_left _ _,
      max_le zero_le_one ((sub_le_self _ (le_max_left _ _)).trans t.property.2)⟩
    refine ⟨⟨i, t'⟩, funext fun j => ?_⟩
    by_cases h : j = i <;>
      simp [ray, arm, t', h, max_eq_left (sub_nonpos.mpr hr)]
  · let t' : unitInterval := ⟨min 1 (max 0 (r - 1)), le_min zero_le_one (le_max_left _ _),
      min_le_left _ _⟩
    refine ⟨⟨0, t'⟩, funext fun j => ?_⟩
    have hz : s.val j - max 0 r ≤ 0 :=
      sub_nonpos.mpr ((bounds s j).2.trans ((le_of_not_ge hr).trans (le_max_right _ _)))
    simp [ray, t', max_eq_left hz]

private theorem continuous_slide : Continuous fun z : star × ℝ => slide z.1 z.2 := by
  unfold slide
  refine Continuous.subtype_mk (continuous_pi fun j => ?_) _
  apply Continuous.add
  · exact continuous_const.max (((continuous_apply j).comp
      (continuous_subtypeVal.comp continuous_fst)).sub (continuous_const.max continuous_snd))
  · by_cases h : j = 0 <;> simp only [h, ↓reduceIte] <;> fun_prop

private theorem slide_zero (s : star) : slide s 0 = s := by
  refine Subtype.ext (funext fun j => ?_)
  norm_num [slide, max_eq_right (bounds s j).1]

private theorem slide_two (s : star) : slide s 2 = reset := by
  refine Subtype.ext (funext fun j => ?_)
  have hz : s.val j - 2 ≤ 0 := by linarith [(bounds s j).2]
  norm_num [slide, reset, arm, ray, max_eq_left hz]

/- Compatible sequences of states and controls. -/

private def compatible (T : K × star → K) : Set (ℕ → K × star) :=
  {u | ∀ n, (u n).1 = T ((u (n + 1)).1, (u n).2)}

private theorem closed_compatible [T2Space K] {T : K × star → K} (hT : Continuous T) :
    IsClosed (compatible T) := by
  unfold compatible
  rw [ofPred_forall]
  exact isClosed_iInter fun n => isClosed_eq (continuous_apply n).fst
    (hT.comp ((continuous_apply (n + 1)).fst.prodMk (continuous_apply n).snd))

private theorem continuous_at_coord (T : K × star → K) (n : ℕ) :
    Continuous fun u : compatible T => u.val n :=
  (continuous_apply n).comp continuous_subtypeVal

private theorem contractible_compatible {T : K × star → K} (hT : Continuous T)
    {p : K} (hp : ∀ a, T (a, reset) = p) : IsContractible (compatible T) := by
  let z : compatible T := ⟨fun _ => (p, reset), fun _ => (hp p).symm⟩
  let s : compatible T × unitInterval → ℕ → star :=
    fun u n => slide (u.1.val n).2 (phase n u.2)
  have hs : ∀ n, Continuous fun u => s u n := fun n =>
    continuous_slide.comp ((((continuous_at_coord T n).snd).comp continuous_fst).prodMk
      ((continuous_phase n).comp continuous_snd))
  let R : compatible T × unitInterval → ℕ → K × star := fun u n =>
    (T ((u.1.val (n + 1)).1, s u n), s u n)
  have hR : Continuous R := continuous_pi fun n => (hT.comp
    (((continuous_at_coord T (n + 1)).fst.comp continuous_fst).prodMk (hs n))).prodMk (hs n)
  have hm : ∀ u, R u ∈ compatible T := by
    intro u n
    change T ((u.1.val (n + 1)).1, s u n) =
      T (T ((u.1.val (n + 1 + 1)).1, s u (n + 1)), s u n)
    by_cases h : phase n u.2 = 2
    · have he : s u n = reset := by simp only [s, h, slide_two]
      rw [he, hp, hp]
    · have he : s u (n + 1) = (u.1.val (n + 1)).2 := by
        simp only [s, phase_next n u.2 h, slide_zero]
      rw [he, ← u.1.property (n + 1)]
  refine ⟨z, fun u => ⟨R u, hm u⟩, hR.subtype_mk _, ?_, ?_⟩
  · intro u
    refine Subtype.ext (funext fun n => ?_)
    change R (u, 0) n = u.val n
    simp only [R, s, phase_zero, slide_zero, ← u.property n]
  · intro u
    refine Subtype.ext (funext fun n => ?_)
    change R (u, 1) n = (p, reset)
    simp only [R, s, phase_one, slide_two, hp]

private theorem connected_of_contraction {X : Type} [TopologicalSpace X]
    (hc : IsContractible X) : ConnectedSpace X := by
  obtain ⟨z, H, hc, h₀, h₁⟩ := hc
  have path : ∀ x, Joined x z := fun x =>
    ⟨⟨⟨fun t => H (x, t), hc.comp (continuous_const.prodMk continuous_id)⟩, h₀ x, h₁ x⟩⟩
  have : PathConnectedSpace X := ⟨⟨z⟩, fun x y => (path x).trans (path y).symm⟩
  infer_instance

private theorem action {T : K × star → K} {g : K → K} (hg : Continuous g)
    (hg6 : ∀ x, g^[6] x = x) (hn : ∀ x, g x ≠ x)
    (he : ∀ a s, T (g a, turn s) = g (T (a, s))) :
    ∃ A : compatible T ≃ₜ compatible T,
      (∀ x, (A : compatible T → compatible T)^[6] x = x) ∧ ∀ x, A x ≠ x := by
  let A : compatible T → compatible T := fun u =>
    ⟨fun n => (g (u.val n).1, turn (u.val n).2), fun n =>
      (congrArg g (u.property n)).trans (he _ _).symm⟩
  have hA : Continuous A := Continuous.subtype_mk (continuous_pi fun n =>
    (hg.comp (continuous_at_coord T n).fst).prodMk
      (continuous_turn.comp (continuous_at_coord T n).snd)) _
  have hA6 : ∀ x, A^[6] x = x := by
    intro x
    refine Subtype.ext (funext fun n => Prod.ext ?_ ?_)
    · exact hg6 (x.val n).1
    · exact turn_six (x.val n).2
  have hAn : ∀ x, A x ≠ x := fun x h =>
    hn (x.val 0).1 (congrArg (fun u : compatible T => (u.val 0).1) h)
  exact ⟨⟨⟨A, A^[5], hA6, hA6⟩, hA, hA.iterate 5⟩, hA6, hAn⟩

/-- The existence of an equivariant self-map homotopic to a constant, for a
fixed-point-free generator of a cyclic action of order six on a compact
metrizable space, gives a negative answer to Fugate's question. -/
public theorem obstruction {K : Type} [TopologicalSpace K]
    [CompactSpace K] [MetrizableSpace K]
    (g : K → K) (hg : Continuous g) (hg6 : ∀ x, g^[6] x = x) (hn : ∀ x, g x ≠ x)
    (f : K → K) (he : ∀ x, f (g x) = g (f x))
    (p : K) (H : K × unitInterval → K) (hc : Continuous H)
    (h₀ : ∀ x, H (x, 0) = f x) (h₁ : ∀ x, H (x, 1) = p) :
    ¬ FugateContractiblePeriodicHomeoFpp := by
  obtain ⟨T, hT, heq, hp⟩ := transition g hg hg6 f he p H hc h₀ h₁
  obtain ⟨A, hA6, hAn⟩ := action hg hg6 hn heq
  have hct := contractible_compatible hT hp
  have hco := connected_of_contraction hct
  have hcp : CompactSpace (compatible T) :=
    isCompact_iff_compactSpace.mp (closed_compatible hT).isCompact
  have hm : MetrizableSpace star := IsEmbedding.subtypeVal.metrizableSpace
  have hmt : MetrizableSpace (compatible T) := IsEmbedding.subtypeVal.metrizableSpace
  obtain ⟨x⟩ : Nonempty (compatible T) := inferInstance
  have hmc : IsMetricContinuum (compatible T) :=
    ⟨⟨⟨A x, x, hAn x⟩, hcp, hco, inferInstance⟩, hmt⟩
  intro h
  obtain ⟨y, hy⟩ := h (compatible T) hmc hct A 6 (by decide) hA6
  exact hAn y hy

end

end TopologyByExample.OpenProblems.Resolved.Periodic
