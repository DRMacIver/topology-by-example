/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Space
import TopologyByExample.Theorems.Disconnectedness

/-!
# Limits and labels

We compare the two sequences at a fixed label and construct continuous tests
with prescribed common values on corresponding sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

namespace Sky

variable {d : Bool → R → R} {δ : Bool → ℕ}

theorem seq_close {f : Sky d δ → ℝ} (hf : Continuous f) (r : R) :
    Tendsto (fun n => f (seq δ false r n) - f (seq δ true r n)) atTop (𝓝 0) := by
  apply (tendsto_iff_ultrafilter _ _ _).mpr
  intro u hu
  have ht := (good_iff.mpr hf).2
  simpa using (ht false r ⟨u, hu⟩).sub (ht true r ⟨u, hu⟩)

theorem nodes_bound (b : Bool) (r : R) (f : CpSpace (Sky d δ)) :
    ∃ C : ℝ, ∀ n, |f.val (node b n r)| ≤ C := by
  suffices ∃ C : ℝ, ∀ᶠ n in atTop, |f.val (seq δ b r n)| ≤ C by
    obtain ⟨C, hc⟩ := this
    obtain ⟨N, hn⟩ := eventually_atTop.1 hc
    obtain ⟨D, hd⟩ := ((finite_Iio (N + δ b)).image
      (fun n => |f.val (node b n r)|)).bddAbove
    refine ⟨max C D, fun n => ?_⟩
    rcases lt_or_ge n (N + δ b) with hn' | hn'
    · exact (hd (mem_image_of_mem _ hn')).trans (le_max_right ..)
    · have he : node (d := d) (δ := δ) b n r = seq δ b r (n - δ b) := by
        unfold seq
        rw [Nat.sub_add_cancel (by omega)]
      rw [he]
      exact (hn (n - δ b) (by omega)).trans (le_max_left ..)
  by_contra! h
  have hex (n : ℕ) : ∃ m ≥ n, (n : ℝ) < |f.val (seq δ b r m)| := by
    exact frequently_atTop.1 (h n) n
  choose m hm hm' using hex
  let u := Ultrafilter.of (atTop : Filter ℕ)
  let v : Free := ⟨Ultrafilter.map m u, by
    rw [Ultrafilter.coe_map]
    exact (tendsto_atTop_mono hm tendsto_id).mono_left (Ultrafilter.of_le _)⟩
  have ht := ((good_iff.mpr f.property).2 b r v).abs
  change Tendsto _ (Ultrafilter.map m u : Filter ℕ) _ at ht
  rw [Ultrafilter.coe_map, tendsto_map'_iff] at ht
  obtain ⟨N,hN⟩ := exists_nat_gt |f.val (roof v r)|
  obtain ⟨i,hi,hi'⟩ := ((ht.eventually (gt_mem_nhds hN)).and
    ((eventually_ge_atTop N).filter_mono (Ultrafilter.of_le _))).exists
  exact absurd (((Nat.cast_le.mpr hi').trans_lt (hm' i))) (not_lt_of_ge (le_of_lt hi))

theorem shared (δ : Bool → ℕ) (F : ℕ → R → ℝ) (hf : ∀ n, Continuous (F n))
    (hb : ∀ n t, |F n t| ≤ 1) :
    ∃ f : CpSpace (Sky d δ),
      (∀ b n t, f.val (node b n t) = if δ b ≤ n then F (n - δ b) t else 0) ∧
      (∀ (u : Free) t a, (∀ᶠ n in (u.val : Filter ℕ), F n t = a) → f.val (roof u t) = a) := by
  have hl (u : Free) (t : R) : ∃ a : ℝ,
      Tendsto (fun n => F n t) (u.val : Filter ℕ) (𝓝 a) := by
    obtain ⟨a, -, ha⟩ := (isCompact_Icc (a := (-1 : ℝ)) (b := 1)).ultrafilter_le_nhds
      (Ultrafilter.map (fun n => F n t) u.val) (by
        rw [Ultrafilter.coe_map, le_principal_iff, mem_map]
        exact Eventually.of_forall fun n => abs_le.mp (hb n t))
    exact ⟨a, by rw [Ultrafilter.coe_map] at ha; exact ha⟩
  choose a ha using hl
  let f : Sky d δ → ℝ
    | node b n t => if δ b ≤ n then F (n - δ b) t else 0
    | roof u t => a u t
  have hc : Good f := by
    constructor
    · intro b n
      by_cases h : δ b ≤ n
      · simpa [comp_def, f, sheet, h] using
          (hf (n - δ b)).comp (continuous_fst.comp
            (continuous_subtypeVal (p := (· ∈ range (atGraph d b)))))
      · simpa [comp_def, f, sheet, h] using
          (continuous_const : Continuous fun _ : Sheet d b => (0 : ℝ))
    · intro b t u
      simpa [f, seq, comp_def] using ha u t
  exact ⟨⟨f, hc.cont⟩, fun _ _ _ => rfl, fun u t _ h =>
    tendsto_nhds_unique (ha u t) (tendsto_nhds_of_eventually_eq h)⟩

private theorem isolate (r : R) :
    ∃ f : CpSpace (Sky d δ), ∀ u t, f.val (roof u t) = if t = r then 1 else 0 := by
  classical
  let F (n : ℕ) (t : R) := max 0 (1 - n * dist t r)
  have hc (n : ℕ) : Continuous (F n) := by unfold F; fun_prop
  have hb (n : ℕ) (t : R) : |F n t| ≤ 1 := by
    unfold F
    rw [abs_of_nonneg (le_max_left ..)]
    exact max_le zero_le_one (sub_le_self _ (mul_nonneg (Nat.cast_nonneg n) dist_nonneg))
  obtain ⟨f, -, hf⟩ := shared (d := d) δ F hc hb
  refine ⟨f, fun u t => hf u t _ ?_⟩
  split
  next h => exact Eventually.of_forall fun n => by simp [F, h]
  next h =>
    obtain ⟨m, hm⟩ := exists_nat_gt (1 / dist t r)
    filter_upwards [(eventually_ge_atTop m).filter_mono u.property] with n hn
    exact max_eq_left (sub_nonpos.mpr ((div_lt_iff₀ (dist_pos.mpr h)).mp
      (hm.trans_le (Nat.cast_le.mpr hn))).le)

theorem countable_roof {P : Type} [TopologicalSpace P] [SecondCountableTopology P]
    (g : P → Sky d δ) (hg : Continuous g) :
    {x ∈ range g | ∃ u r, x = roof u r}.Countable := by
  let A := {p : P | ∃ u r, g p = roof u r}
  let h : A → Sky d δ := g ∘ Subtype.val
  have hc : Continuous h := hg.comp continuous_subtypeVal
  have hl (p : A) : ∀ᶠ q in 𝓝 p, h q = h p := by
    let := StoneCechNaturals.extremallyDisconnected
    let := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
    have hi : ∀ᶠ q in 𝓝 p, index (h q) = index (h p) := by
      apply (tendsto_pure (f := index ∘ h)).mp
      refine tendsto_of_seq_tendsto fun x hx => tendsto_pure.mpr ?_
      exact SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
        (((continuous_index.comp hc).tendsto p).comp hx)
    obtain ⟨u, r, hp⟩ : ∃ u r, h p = roof u r := p.property
    obtain ⟨f, hf⟩ := isolate (d := d) (δ := δ) r
    have ht := (f.property.comp hc).tendsto p
    have hfp : 0 < (f.val ∘ h) p := by simp [hp, hf]
    filter_upwards [hi, ht.eventually (lt_mem_nhds hfp)] with q hq hq'
    obtain ⟨v, t, hv⟩ : ∃ v t, h q = roof v t := q.property
    have hr : t = r := by by_contra hn; simp [hv, hf, hn] at hq'
    rw [hp, hv] at hq ⊢
    exact congrArg₂ roof (Subtype.ext hq) hr
  obtain ⟨s, hs, he⟩ := countable_cover_nhds (f := fun p => {q | h q = h p}) hl
  refine (hs.image h).mono ?_
  rintro x ⟨⟨p, rfl⟩, hp⟩
  have ht : (⟨p,hp⟩ : A) ∈ ⋃ p ∈ s, {q | h q = h p} := by rw [he]; trivial
  obtain ⟨q,hq,hq'⟩ := mem_iUnion₂.mp ht
  exact ⟨q,hq, Eq.symm hq'⟩

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
