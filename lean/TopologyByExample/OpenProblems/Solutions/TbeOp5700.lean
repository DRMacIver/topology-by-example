/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
import all TopologyByExample.Theorems.PolishSpacesPseudoArc

/-!
# Solution to TBE-OP-5700

We disprove `FrontierMined.PartialMatchPseudoArcHasTorsionHomeomorphismGroup`: the homeomorphism
group of the pseudo-arc is not torsion.

## Proof

Pick two points `p, q` in distinct composants of the pseudo-arc `P`. Choose a taut covering chain
`C_raw` from `p` to `q` of mesh `< min 1 (dist p q / 4)` (so `C_raw.length ≥ 3`), pick a point
`x₀ ∈ C_raw.link 0` with `x₀ ≠ p`, and choose a much finer taut covering chain `D_raw` from `p`
to `q` of length `M ≥ C_raw.length` whose first two link closures satisfy
`F := closure (D_raw.link 0) ∪ closure (D_raw.link 1) ⊆ C_raw.link 0` and `x₀ ∉ F`.

Subdividing `C_raw` monotonically to length `M` so that indices `0, 1` map to `0, 1` and all
indices `k ≥ 2` map to `≥ 2` gives a base stage `S₀ = (C₀, D_raw)` for Bing's back-and-forth
construction (`exists_backAndForth_step` + `exists_chainSystem_map`). The resulting
autohomeomorphism `h : P ≃ₜ P` sends every point of `C_raw.link 0` into `F`. In particular,
`h '' F ⊆ F`, `h x₀ ∈ F`, and `x₀ ∉ F`, which precludes `h^[n] = id` for every `n > 0`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5700

open Set Topology TopologicalSpace PolishSpaces

noncomputable section

private abbrev PA : Type := PseudoArcConstruction.Space

/-- Along a taut covering chain of mesh `< ε` starting at `p` and ending at `q`, the distance
`dist p q` is bounded by `C.length * ε`. -/
private lemma dist_lt_length_mul_of_hasMesh {C : TautCoverChain PA} {ε : ℝ}
    (hmesh : C.HasMesh ε) {p q : PA}
    (hp : p ∈ C.link ⟨0, C.length_pos⟩)
    (hq : q ∈ C.link ⟨C.length - 1, Nat.sub_lt C.length_pos Nat.zero_lt_one⟩) :
    dist p q < (C.length : ℝ) * ε := by
  have hwalk : ∀ k : ℕ, (hk : k < C.length) → ∀ z ∈ C.link ⟨k, hk⟩,
      dist p z < ((k + 1 : ℕ) : ℝ) * ε := by
    intro k
    induction k with
    | zero =>
      intro hk z hz
      simpa using hmesh ⟨0, hk⟩ p hp z hz
    | succ k ih =>
      intro hk z hz
      have hk' : k < C.length := Nat.lt_of_succ_lt hk
      have hinter : (C.link ⟨k, hk'⟩ ∩ C.link ⟨k + 1, hk⟩).Nonempty := by
        rw [C.inter_nonempty]
        dsimp only
        omega
      obtain ⟨w, hw1, hw2⟩ := hinter
      have hpw : dist p w < ((k + 1 : ℕ) : ℝ) * ε := ih hk' w hw1
      have hwz : dist w z < ε := hmesh ⟨k + 1, hk⟩ w hw2 z hz
      have htri : dist p z ≤ dist p w + dist w z := dist_triangle p w z
      have hcast : (((k + 1 + 1 : ℕ) : ℝ)) * ε = ((k + 1 : ℕ) : ℝ) * ε + ε := by
        push_cast; ring
      linarith
  have h1 := hwalk (C.length - 1) (Nat.sub_lt C.length_pos Nat.zero_lt_one) q hq
  have hlen : C.length - 1 + 1 = C.length := Nat.sub_add_cancel C.length_pos
  rwa [hlen] at h1

/-- Running Bing's back-and-forth construction from an explicit stage `0` produces an
autohomeomorphism whose stage-`0` link map sends each `x ∈ S0.C.link s` into
`closure (S0.D.link s)`. -/
private lemma homeomorph_of_stage0 {p q : PA} (hpq : q ∉ composant p)
    (S0 : BackAndForthStage p q p q 0) :
    ∃ h : PA ≃ₜ PA, ∀ x : PA,
      h x ∈ ⋃ (s : Fin S0.C.length) (_ : x ∈ S0.C.link s),
        closure (S0.D.link (finCongr S0.len_eq s)) := by
  let step : ∀ m, BackAndForthStage p q p q m → BackAndForthStage p q p q (m + 1) :=
    fun _ S ↦ Classical.choose (exists_backAndForth_step hpq hpq S)
  let S : ∀ m, BackAndForthStage p q p q m := Nat.rec S0 step
  have hstep : ∀ m, ∃ r : Fin (S (m + 1)).C.length → Fin (S m).C.length,
      (∀ j, closure ((S (m + 1)).C.link j) ⊆ (S m).C.link (r j)) ∧
      (∀ j, closure ((S (m + 1)).D.link (finCongr (S (m + 1)).len_eq j)) ⊆
        (S m).D.link (finCongr (S m).len_eq (r j))) := fun m ↦
    Classical.choose_spec (exists_backAndForth_step hpq hpq (S m))
  choose rMap hCref hDref using hstep
  obtain ⟨f, hf_cont, hf_mem, hf_uniq⟩ :=
    exists_chainSystem_map (fun m ↦ (S m).C) (fun m ↦ (S m).D) (fun m ↦ (S m).len_eq)
      (fun m ↦ (S m).D_mesh) rMap hCref hDref
  let rMap' : ∀ m, Fin (S (m + 1)).D.length → Fin (S m).D.length := fun m j ↦
    finCongr (S m).len_eq (rMap m (finCongr (S (m + 1)).len_eq.symm j))
  have hDref' : ∀ m (j : Fin (S (m + 1)).D.length),
      closure ((S (m + 1)).D.link j) ⊆ (S m).D.link (rMap' m j) := fun m j ↦ by
    simpa [rMap'] using hDref m (finCongr (S (m + 1)).len_eq.symm j)
  have hCref' : ∀ m (j : Fin (S (m + 1)).D.length),
      closure ((S (m + 1)).C.link (finCongr (S (m + 1)).len_eq.symm j)) ⊆
        (S m).C.link (finCongr (S m).len_eq.symm (rMap' m j)) := fun m j ↦ by
    simpa [rMap'] using hCref m (finCongr (S (m + 1)).len_eq.symm j)
  obtain ⟨g, hg_cont, hg_mem, hg_uniq⟩ :=
    exists_chainSystem_map (fun m ↦ (S m).D) (fun m ↦ (S m).C) (fun m ↦ (S m).len_eq.symm)
      (fun m ↦ (S m).C_mesh) rMap' hDref' hCref'
  have hgf : ∀ x, g (f x) = x := fun x ↦ by
    symm
    apply hg_uniq (f x) x
    intro m
    obtain ⟨j, hxj, hfj⟩ := mem_iUnion₂.mp (hf_mem (m + 1) x)
    refine mem_iUnion₂.mpr ⟨finCongr (S m).len_eq (rMap m j), hDref m j hfj, ?_⟩
    simpa using subset_closure (hCref m j (subset_closure hxj))
  have hfg : ∀ y, f (g y) = y := fun y ↦ by
    symm
    apply hf_uniq (g y) y
    intro m
    obtain ⟨j, hyj, hgj⟩ := mem_iUnion₂.mp (hg_mem (m + 1) y)
    refine mem_iUnion₂.mpr ⟨finCongr (S m).len_eq.symm (rMap' m j), hCref' m j hgj, ?_⟩
    simpa using subset_closure (hDref' m j (subset_closure hyj))
  let h : PA ≃ₜ PA :=
    { toFun := f
      invFun := g
      left_inv := hgf
      right_inv := hfg
      continuous_toFun := hf_cont
      continuous_invFun := hg_cont }
  exact ⟨h, hf_mem 0⟩

open FrontierMined in
/-- The homeomorphism group of the pseudo-arc is not torsion. -/
theorem solution : ¬PartialMatchPseudoArcHasTorsionHomeomorphismGroup := by
  intro hTors
  obtain ⟨p, _, _⟩ := exists_pair_ne PA
  have hne_p : composant p ≠ univ := pseudoArc_indecomposable.composant_ne_univ p
  obtain ⟨q, hpq⟩ : ∃ q : PA, q ∉ composant p := by
    by_contra hall; push Not at hall
    exact hne_p (eq_univ_of_forall hall)
  have hpneq : p ≠ q := fun h ↦ hpq (h ▸ mem_composant_self p)
  have hd_pos : 0 < dist p q := dist_pos.2 hpneq
  -- Step 1: Build coarse chain C_raw with length ≥ 4.
  let εC : ℝ := min 1 (dist p q / 4)
  have hεC : 0 < εC := lt_min zero_lt_one (by positivity)
  obtain ⟨Craw, hCraw2, hCraw_mesh, hCraw_p, hCraw_q⟩ :=
    exists_tautCoverChain_endpoints hpq hεC
  have hp_Craw0 : p ∈ Craw.link ⟨0, Craw.length_pos⟩ := by
    obtain ⟨s, hs⟩ := Craw.exists_mem p
    have hs0 : s = ⟨0, Craw.length_pos⟩ := Fin.ext (hCraw_p s hs)
    exact hs0 ▸ hs
  have hq_CrawLast :
      q ∈ Craw.link ⟨Craw.length - 1, Nat.sub_lt Craw.length_pos Nat.zero_lt_one⟩ := by
    obtain ⟨s, hs⟩ := Craw.exists_mem q
    have hsl : s = ⟨Craw.length - 1, Nat.sub_lt Craw.length_pos Nat.zero_lt_one⟩ :=
      Fin.ext (hCraw_q s hs)
    exact hsl ▸ hs
  have hCraw_len : 4 ≤ Craw.length := by
    have hlt := dist_lt_length_mul_of_hasMesh hCraw_mesh hp_Craw0 hq_CrawLast
    have hεC_le : εC ≤ dist p q / 4 := min_le_right _ _
    have h1 : dist p q < (Craw.length : ℝ) * (dist p q / 4) :=
      lt_of_lt_of_le hlt (mul_le_mul_of_nonneg_left hεC_le (Nat.cast_nonneg _))
    have h2 : (4 : ℝ) < (Craw.length : ℝ) := by
      have : (4 : ℝ) * dist p q < (Craw.length : ℝ) * dist p q := by linarith
      exact lt_of_mul_lt_mul_right this hd_pos.le
    have h3 : 4 < Craw.length := Nat.cast_lt.1 h2
    omega
  -- Step 2: Pick x₀ ∈ Craw.link 0 distinct from p and r > 0 with ball p r ⊆ Craw.link 0.
  have hCraw0_open : IsOpen (Craw.link ⟨0, Craw.length_pos⟩) := Craw.isOpen_link _
  obtain ⟨r, hr_pos, hr_sub⟩ := Metric.isOpen_iff.1 hCraw0_open p hp_Craw0
  have hex_x0 : ∃ x0 : PA, x0 ∈ Craw.link ⟨0, Craw.length_pos⟩ ∧ x0 ≠ p := by
    by_contra hall
    push Not at hall
    have hsing : Craw.link ⟨0, Craw.length_pos⟩ = {p} :=
      Subset.antisymm (fun z hz ↦ mem_singleton_iff.2 (hall z hz))
        (singleton_subset_iff.2 hp_Craw0)
    have hopen_p : IsOpen ({p} : Set PA) := hsing ▸ hCraw0_open
    have hclopen_p : IsClopen ({p} : Set PA) := ⟨isClosed_singleton, hopen_p⟩
    have huniv : ({p} : Set PA) = univ :=
      (isClopen_iff.1 hclopen_p).resolve_left (Set.singleton_nonempty p).ne_empty
    exact hpneq (mem_singleton_iff.1 (huniv ▸ mem_univ q)).symm
  obtain ⟨x0, hx0_mem, hx0_ne⟩ := hex_x0
  have hdx0_pos : 0 < dist x0 p := dist_pos.2 hx0_ne
  -- Step 3: Build fine chain D_raw with D_raw.length ≥ Craw.length and small first two links.
  let εD : ℝ := min (min 1 (dist p q / ((Craw.length : ℝ) + 1))) (min (r / 4) (dist x0 p / 4))
  have hεD : 0 < εD := lt_min (lt_min zero_lt_one (by positivity))
    (lt_min (by positivity) (by positivity))
  obtain ⟨Draw, hDraw2, hDraw_mesh, hDraw_p, hDraw_q⟩ :=
    exists_tautCoverChain_endpoints hpq hεD
  have hp_Draw0 : p ∈ Draw.link ⟨0, Draw.length_pos⟩ := by
    obtain ⟨s, hs⟩ := Draw.exists_mem p
    have hs0 : s = ⟨0, Draw.length_pos⟩ := Fin.ext (hDraw_p s hs)
    exact hs0 ▸ hs
  have hq_DrawLast :
      q ∈ Draw.link ⟨Draw.length - 1, Nat.sub_lt Draw.length_pos Nat.zero_lt_one⟩ := by
    obtain ⟨s, hs⟩ := Draw.exists_mem q
    have hsl : s = ⟨Draw.length - 1, Nat.sub_lt Draw.length_pos Nat.zero_lt_one⟩ :=
      Fin.ext (hDraw_q s hs)
    exact hsl ▸ hs
  have hDraw_len : Craw.length ≤ Draw.length := by
    have hlt := dist_lt_length_mul_of_hasMesh hDraw_mesh hp_Draw0 hq_DrawLast
    have hεD_le : εD ≤ dist p q / ((Craw.length : ℝ) + 1) :=
      (min_le_left _ _).trans (min_le_right _ _)
    have h1 : dist p q < (Draw.length : ℝ) * (dist p q / ((Craw.length : ℝ) + 1)) :=
      lt_of_lt_of_le hlt (mul_le_mul_of_nonneg_left hεD_le (Nat.cast_nonneg _))
    have hpos_den : (0 : ℝ) < (Craw.length : ℝ) + 1 := by positivity
    have h2 : ((Craw.length : ℝ) + 1) * dist p q < (Draw.length : ℝ) * dist p q := by
      rw [← mul_div_assoc, lt_div_iff₀ hpos_den] at h1
      linarith
    have h3 : (Craw.length : ℝ) + 1 < (Draw.length : ℝ) := lt_of_mul_lt_mul_right h2 hd_pos.le
    have h4 : Craw.length + 1 < Draw.length := by exact_mod_cast h3
    omega
  -- Step 4: Subdivide Craw to length M = Draw.length preserving indices 0, 1 vs ≥ 2.
  let M : ℕ := Draw.length
  let sC : Fin M → Fin Craw.length := fun i ↦ ⟨min i.val (Craw.length - 1), by omega⟩
  have hsC_mono : Monotone sC := fun a b hab ↦ by
    change min a.val (Craw.length - 1) ≤ min b.val (Craw.length - 1)
    have : a.val ≤ b.val := hab; omega
  have hsC_walk : IsWalk sC := fun i hi ↦ by dsimp [sC]; omega
  obtain ⟨C0, hC0len, hC0p, hC0q, hC0sub⟩ := Craw.exists_monotone_subdivision hCraw2 hCraw_p hCraw_q
    hDraw2 sC hsC_mono hsC_walk (by simp [sC]) (by dsimp [sC]; omega)
  have hC0_mesh : C0.HasMesh (1 / ((0 : ℕ) + 1 : ℝ)) := by
    intro i x hx y hy
    have h1 := hCraw_mesh (sC (finCongr hC0len i)) x (hC0sub i (subset_closure hx))
      y (hC0sub i (subset_closure hy))
    have hle : εC ≤ 1 / ((0 : ℕ) + 1 : ℝ) := by
      norm_num
      exact min_le_left _ _
    exact lt_of_lt_of_le h1 hle
  have hDraw_mesh1 : Draw.HasMesh (1 / ((0 : ℕ) + 1 : ℝ)) := by
    intro i x hx y hy
    have h1 := hDraw_mesh i x hx y hy
    have hle : εD ≤ 1 / ((0 : ℕ) + 1 : ℝ) := by
      norm_num
      exact (min_le_left _ _).trans (min_le_left _ _)
    exact lt_of_lt_of_le h1 hle
  -- Step 5: Run Bing's back-and-forth from S0 = (C0, Draw) to build h : PA ≃ₜ PA.
  let S0 : BackAndForthStage p q p q 0 :=
    ⟨C0, Draw, by omega, hC0len, hC0_mesh, hDraw_mesh1, hC0p, hC0q, hDraw_p, hDraw_q⟩
  obtain ⟨h, hh_mem⟩ := homeomorph_of_stage0 hpq S0
  -- Step 6: Show F = closure (Draw.link 0) ∪ closure (Draw.link 1) satisfies
  -- F ⊆ Craw.link 0, x0 ∉ F, and h '' Craw.link 0 ⊆ F.
  let idx0 : Fin Draw.length := ⟨0, Draw.length_pos⟩
  let idx1 : Fin Draw.length := ⟨1, by omega⟩
  let F : Set PA := closure (Draw.link idx0) ∪ closure (Draw.link idx1)
  have hF_ball : F ⊆ Metric.closedBall p (2 * εD) := by
    have hinter : (Draw.link idx0 ∩ Draw.link idx1).Nonempty := by
      rw [Draw.inter_nonempty]
      dsimp only [idx0, idx1]
      omega
    obtain ⟨w, hw0, hw1⟩ := hinter
    have hpw : dist w p < εD := hDraw_mesh idx0 w hw0 p hp_Draw0
    rintro z (hz0 | hz1)
    · rw [Metric.mem_closedBall]
      have hzp : dist z p ≤ εD := dist_le_of_mem_closure_hasMesh (hDraw_mesh idx0) hz0 hp_Draw0
      linarith
    · rw [Metric.mem_closedBall]
      have hzw : dist z w ≤ εD := dist_le_of_mem_closure_hasMesh (hDraw_mesh idx1) hz1 hw1
      have htri : dist z p ≤ dist z w + dist w p := dist_triangle z w p
      linarith
  have hF_sub : F ⊆ Craw.link ⟨0, Craw.length_pos⟩ := fun z hz ↦ by
    have hzball : dist z p ≤ 2 * εD := Metric.mem_closedBall.1 (hF_ball hz)
    have hεD_r : εD ≤ r / 4 := (min_le_right _ _).trans (min_le_left _ _)
    exact hr_sub (Metric.mem_ball.2 (by linarith))
  have hx0_notF : x0 ∉ F := fun hx0F ↦ by
    have hle : dist x0 p ≤ 2 * εD := Metric.mem_closedBall.1 (hF_ball hx0F)
    have hεD_x : εD ≤ dist x0 p / 4 := (min_le_right _ _).trans (min_le_right _ _)
    linarith
  have hh_into_F : ∀ x ∈ Craw.link ⟨0, Craw.length_pos⟩, h x ∈ F := by
    intro x hx
    obtain ⟨s, hxs, hfs⟩ := mem_iUnion₂.mp (hh_mem x)
    have hxCraw : x ∈ Craw.link (sC (finCongr hC0len s)) := hC0sub s (subset_closure hxs)
    have htaut := Craw.taut ⟨0, Craw.length_pos⟩ (sC (finCongr hC0len s))
      ⟨x, subset_closure hx, subset_closure hxCraw⟩
    have hs_le : s.val ≤ 1 := by
      have h1 : (sC (finCongr hC0len s)).val ≤ 1 := htaut.2
      change min s.val (Craw.length - 1) ≤ 1 at h1
      omega
    have hidx : finCongr hC0len s = idx0 ∨ finCongr hC0len s = idx1 := by
      rcases Nat.le_one_iff_eq_zero_or_eq_one.1 hs_le with h0 | h1
      · left; exact Fin.ext h0
      · right; exact Fin.ext h1
    rcases hidx with h0 | h1
    · exact Or.inl (h0 ▸ hfs)
    · exact Or.inr (h1 ▸ hfs)
  have hh_F : ∀ k : ℕ, ∀ z ∈ F, (h : PA → PA)^[k] z ∈ F := by
    intro k
    induction k with
    | zero => intro z hz; exact hz
    | succ k ih =>
      intro z hz
      rw [Function.iterate_succ_apply']
      exact hh_into_F _ (hF_sub (ih z hz))
  obtain ⟨n, hn_pos, hn_id⟩ := hTors.out h
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.1 hn_pos)
  have h1 : (h : PA → PA)^[k + 1] x0 = x0 := congrFun hn_id x0
  rw [Function.iterate_succ_apply] at h1
  have h2 : (h : PA → PA)^[k] (h x0) ∈ F := hh_F k (h x0) (hh_into_F x0 hx0_mem)
  rw [h1] at h2
  exact hx0_notF h2

end

end TopologyByExample.OpenProblems.Solutions.TbeOp5700
