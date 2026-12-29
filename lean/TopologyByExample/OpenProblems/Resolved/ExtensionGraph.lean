/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Resolved.BoundedTraces
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A bounded extension without unrestricted extension under CH

On the row tips of the Ψ-space prescribe a bounded sequence. Put its value
on a row above a suitable threshold and put zero below. On the earlier
partial graphs this assignment is eventually zero. On later graphs it
converges by construction. In contrast, the function giving the row
number cannot extend, since a partial graph escapes any prescribed
thresholds for continuity at the row tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BoundedTraces

open CardinalCharacteristics PsiPartitions

namespace Family

variable (s : Family)

private theorem tendsto_tip (a) :
    Tendsto (s.data.pt ∘ s.seq a) atTop (𝓝 (s.data.tip a)) := by
  rw [tendsto_def]
  intro U hu
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hu
  have hf := (s.data.isOpen_iff.mp ho a hm).preimage (s.inj a).injOn
  obtain ⟨k, hk⟩ := hf.bddAbove
  filter_upwards [eventually_gt_atTop k] with n hn
  apply hv
  by_contra h
  exact hn.not_ge (hk (show n ∈ s.seq a ⁻¹' (s.data.trace a \ s.data.pt ⁻¹' V) from
    ⟨mem_range_self n, h⟩))

private theorem extend (v : ℕ → ℝ) (w : ℕ ⊕ BoundingIndex → ℝ)
    (h : ∀ i, Tendsto (v ∘ s.seq i) atTop (𝓝 (w i))) :
    ∃ g : C(s.data.Space, ℝ), ∀ i, g (s.data.tip i) = w i := by
  let f : s.data.Space → ℝ
    | .nat n => v n
    | .point a => w (invFun s.data.trace a.val)
  have ht (i) : f (s.data.tip i) = w i :=
    congrArg w (leftInverse_invFun s.data.injective i)
  refine ⟨⟨f, continuous_def.mpr ?_⟩, ht⟩
  intro U hu
  apply s.data.isOpen_iff.mpr
  intro i hi
  rw [mem_preimage, ht] at hi
  obtain ⟨k, hk⟩ := eventually_atTop.mp ((h i).eventually (hu.mem_nhds hi))
  apply ((finite_Iio k).image (s.seq i)).subset
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, lt_of_not_ge fun hnk ↦ hn (hk n hnk), rfl⟩

private def row (n : ℕ) := s.data.tip (.inl n)

private theorem bounded : IsCStarEmbedded (range s.row) := by
  rintro f ⟨M, hM⟩
  let b (n : ℕ) := f ⟨s.row n, mem_range_self n⟩
  obtain ⟨j, hj⟩ := s.conv b ⟨M, fun n ↦ hM _⟩
  let v (m : ℕ) :=
    if s.g j m.unpair.1 ≤ m.unpair.2 then b m.unpair.1 else 0
  have h (i) : ∃ c, Tendsto (v ∘ s.seq (.inr i)) atTop (𝓝 c) := by
    rcases lt_or_ge i j with l | l
    · refine ⟨0, tendsto_const_nhds.congr' ?_⟩
      filter_upwards [(s.mono i).tendsto_atTop.eventually (s.lt _ _ l)] with n hn
      simp [v, seq, hn.not_ge]
    · obtain ⟨c, hc⟩ := hj i l
      refine ⟨c, hc.congr' ?_⟩
      have he : ∀ᶠ n in atTop, s.g j n ≤ s.g i n := by
        rcases l.eq_or_lt with rfl | lt
        · exact Eventually.of_forall fun _ ↦ le_rfl
        exact (s.lt _ _ lt).mono fun _ hn ↦ hn.le
      filter_upwards [(s.mono i).tendsto_atTop.eventually he] with n hn
      simp [v, seq, hn]
  choose w hw using h
  have hh (a) : Tendsto (v ∘ s.seq a) atTop (𝓝 (Sum.elim b w a)) := by
    cases a with
    | inl n =>
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_ge_atTop (s.g j n)] with m hm
      simp [v, seq, hm]
    | inr i => exact hw i
  obtain ⟨g, hg⟩ := s.extend v (Sum.elim b w) hh
  refine ⟨g, ?_⟩
  rintro ⟨_, n, rfl⟩
  exact hg (.inl n)

private theorem unbounded : ¬ IsCEmbedded (range s.row) := by
  intro he
  have hd : IsDiscrete (range s.row) := s.data.closed_discrete.2.mono (by
    rintro _ ⟨n, rfl⟩
    exact ⟨.inl n, rfl⟩)
  have := isDiscrete_iff_discreteTopology.mp hd
  have hi : Injective s.row := s.data.injective_tip.comp Sum.inl_injective
  let f : C(range s.row, ℝ) :=
    ⟨fun x ↦ (invFun s.row x.val : ℕ), continuous_of_discreteTopology⟩
  obtain ⟨g, hg⟩ := he f
  have h (n : ℕ) : ∃ k, ∀ m ≥ k, (n : ℝ) < g (s.data.pt (Nat.pair n m)) + 1 := by
    have eq : g (s.data.tip (.inl n)) = n := by
      exact (hg ⟨s.row n, mem_range_self n⟩).trans
        (congrArg Nat.cast (leftInverse_invFun hi n))
    have ht := (g.continuous.continuousAt.tendsto.comp (s.tendsto_tip (.inl n)))
    rw [eq] at ht
    exact eventually_atTop.mp ((ht.add_const 1).eventually (lt_mem_nhds (by linarith)))
  choose k hk using h
  obtain ⟨i, hki⟩ := s.dom k
  have ht := g.continuous.continuousAt.tendsto.comp (s.tendsto_tip (.inr i))
  have hlim := ((ht.add_const 1).eventually
    (gt_mem_nhds (lt_add_one (g (s.data.tip (.inr i)) + 1))))
  have hu := (tendsto_natCast_atTop_atTop (R := ℝ)).comp (s.mono i).tendsto_atTop
  obtain ⟨n, hn, hl, hm⟩ := ((s.mono i).tendsto_atTop.eventually hki |>.and
    (hlim.and (hu.eventually (eventually_gt_atTop (g (s.data.tip (.inr i)) + 1 + 1))))).exists
  exact (lt_trans (hk _ _ hn) hl).not_ge hm.le

end Family

/-- Negative CH side of TBE-OP-1809. -/
public theorem op1809 (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ GeneralAndOrdered.OhtaYamazakiFirstCountableCStarImpliesC := by
  obtain ⟨s⟩ := of_ch h
  have := s.data.t2Space
  have := s.data.zeroDimensionalSpace
  exact fun he ↦ s.unbounded (he _ inferInstance inferInstance _ s.bounded)

assert_standard_axioms op1809

end TopologyByExample.OpenProblems.Resolved.BoundedTraces
