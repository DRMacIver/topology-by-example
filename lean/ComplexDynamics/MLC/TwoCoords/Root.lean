/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TwoCoords.Turns

@[expose] public section

/-! # TwoCoords, Root

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real UpperHalfPlane

namespace MLC.Two
open MLC.Passage

/-! ## Lemma 18.1(a) -/

/-- **Lemma 18.1(a)**: `D_0, …, D_{n-1}` are pairwise disjoint, `F_*(D_i) = D_i`, on `D_i` the iterates tend locally
uniformly to a vertex, a fixed point of `F_*` and of `f^h`. In particular they are the immediate basins. -/
theorem lemma_18_1a {R : Root} (hB : Basins R) (hn : 0 < R.n) :
    (∀ m, R.z m ∈ interior (Kf R.c)) ∧
    (∀ m < R.n, ∀ m' < R.n, m ≠ m' → Disjoint (R.D m) (R.D m')) ∧
    (∀ m < R.n, R.F '' R.D m = R.D m) ∧
    ∃ α : ℕ → ℂ, ∀ m < R.n, TendstoLocallyUniformlyOn (fun j => R.F^[j]) (fun _ => α m) atTop (R.D m) ∧
      R.F (α m) = α m ∧ (f R.c)^[R.h] (α m) = α m := by
  obtain ⟨B, β, hBi, hB⟩ := hB
  -- each basin is some `D_m`
  have key : ∀ t, ∃ m : Fin R.n, B t = R.D m ∧ R.z m ∈ interior (Kf R.c) := by
    intro t
    obtain ⟨⟨y₀, hy₀, hBt⟩, hm, ⟨y, hy, hy0⟩, -⟩ := hB t
    have hyi : y ∈ interior (Kf R.c) := connectedComponentIn_subset _ _ (hBt ▸ hy)
    have h1 : (itP R.c R.n).derivative.eval y = 0 := by
      have h2 : R.F = fun z => (itP R.c R.n).eval z := by funext z; rw [itP_eval]; rfl
      rw [h2, Polynomial.deriv] at hy0; exact hy0
    obtain ⟨i, hi, h2⟩ := itP_crit _ _ _ h1
    rcases Nat.eq_zero_or_pos i with rfl | hi0
    · have h3 : y = 0 := h2
      refine ⟨⟨0, hn⟩, ?_, by rw [h3] at hyi; exact hyi⟩
      rw [hBt] at hy ⊢
      rw [connectedComponentIn_eq hy, h3]; rfl
    · have h3 : R.F y = R.z (R.n - i) := by
        rw [Root.F, Root.z, ← h2, ← Function.iterate_add_apply, Nat.sub_add_cancel hi.le]
      have h4 := hm hy
      rw [h3] at h4
      refine ⟨⟨R.n - i, by omega⟩, ?_, by rw [hBt] at h4; exact connectedComponentIn_subset _ _ h4⟩
      rw [hBt] at h4 ⊢
      rw [connectedComponentIn_eq h4]; rfl
  choose μ hμ hμz using key
  have hμi : Function.Injective μ := fun t t' h => hBi (by rw [hμ, hμ, h])
  have hμs : Function.Surjective μ := Finite.surjective_of_injective hμi
  have hz0 : R.z 0 ∈ interior (Kf R.c) := by
    obtain ⟨t, ht⟩ := hμs ⟨0, hn⟩
    have := hμz t; rwa [ht] at this
  have hz : ∀ m, R.z m ∈ interior (Kf R.c) := fun m => by
    have : R.z m = (f R.c)^[m] (R.z 0) := rfl
    rw [this]; exact (int_iff m).2 hz0
  refine ⟨hz, fun m hm m' hm' hne => ?_, fun m hm => ?_, ?_⟩
  · rw [disjoint_left]
    intro x hx hx'
    obtain ⟨t, ht⟩ := hμs ⟨m, hm⟩
    obtain ⟨t', ht'⟩ := hμs ⟨m', hm'⟩
    have e : R.D m = R.D m' := by
      unfold Root.D at hx hx' ⊢
      rw [connectedComponentIn_eq hx, connectedComponentIn_eq hx']
    have h1 : B t = B t' := by rw [hμ, hμ, ht, ht']; exact e
    have h2 := hBi h1
    rw [h2, ht'] at ht
    exact hne (congrArg Fin.val ht).symm
  · obtain ⟨t, ht⟩ := hμs ⟨m, hm⟩
    have hm1 : MapsTo R.F (R.D m) (R.D m) := by have := (hB t).2.1; rwa [hμ, ht] at this
    refine Subset.antisymm hm1.image_subset ?_
    have hDo : IsOpen (R.D m) := isOpen_interior.connectedComponentIn
    have hDs : R.D m ⊆ interior (Kf R.c) := connectedComponentIn_subset _ _
    have hzD : R.z m ∈ R.D m := mem_connectedComponentIn (hz m)
    -- the image is open, and closed in `D_m`
    have hIo : IsOpen (R.F '' R.D m) := it_open _ _ _ hDo
    have hcl : IsOpen (R.D m ∩ (R.F '' closure (R.D m))ᶜ) := by
      refine hDo.inter (IsClosed.isOpen_compl (self := ?_))
      exact (((Kf_bdd R.c).subset (hDs.trans interior_subset)).isCompact_closure.image Root.F_cont).isClosed
    refine (isPreconnected_connectedComponentIn (F := interior (Kf R.c)) (x := R.z m)).subset_left_of_subset_union
      hIo hcl ?_ ?_ ?_
    · rw [disjoint_left]; rintro _ ⟨x, hx, rfl⟩ ⟨-, h⟩
      exact h ⟨x, subset_closure hx, rfl⟩
    · intro y hy
      by_cases h : y ∈ R.F '' closure (R.D m)
      · left
        obtain ⟨x, hx, rfl⟩ := h
        have hxi : x ∈ interior (Kf R.c) := (int_iff R.n).1 (hDs hy)
        -- `D_m` is closed in the interior
        have h1 : IsPreconnected (R.D m ∪ {x}) :=
          isPreconnected_connectedComponentIn.subset_closure subset_union_left
            (union_subset subset_closure (singleton_subset_iff.2 hx))
        have h2 := h1.subset_connectedComponentIn (F := interior (Kf R.c)) (Or.inl hzD)
          (union_subset hDs (singleton_subset_iff.2 hxi))
        exact ⟨x, h2 (Or.inr rfl), rfl⟩
      · exact Or.inr ⟨hy, h⟩
    · exact ⟨R.F (R.z m), hm1 hzD, R.z m, hzD, rfl⟩
  · choose s hs using fun m : Fin R.n => hμs m
    refine ⟨fun m => if hm : m < R.n then β (s ⟨m, hm⟩) else 0, fun m hm => ?_⟩
    have e : R.D m = B (s ⟨m, hm⟩) := by rw [hμ, hs]
    obtain ⟨⟨y₀, hy₀, hBt⟩, hmm, -, hc, hv⟩ := hB (s ⟨m, hm⟩)
    simp only [hm, dite_true]
    rw [e]
    refine ⟨hc, ?_, hv⟩
    -- the limit is a fixed point
    have hy : y₀ ∈ B (s ⟨m, hm⟩) := by rw [hBt]; exact mem_connectedComponentIn hy₀
    have h1 := hc.tendsto_at hy
    have h2 := ((Root.F_cont (R := R)).tendsto _).comp h1
    have h3 := h1.comp (tendsto_add_atTop_nat 1)
    refine tendsto_nhds_unique h2 (h3.congr fun j => ?_)
    simp only [Function.comp]
    rw [Function.iterate_succ_apply']

namespace Base
variable {c : Comp} {C : ℝ} {j₀ : ℕ} (B : Base c C j₀)
include B

lemma pos {j : ℕ} (hj : j₀ ≤ j) : (2000 : ℝ) ≤ j := by
  have h1 := B.big
  have h2 := C0_ge
  have : (j₀ : ℝ) ≤ j := by exact_mod_cast hj
  linarith

lemma pos0 {j : ℕ} (hj : j₀ ≤ j) : (0 : ℝ) < j := by linarith [B.pos hj]

/-- The orbit of a point near the position `0` or `1`: its positions tend to `0` or `1`, with
`|x_m - p|² ≤ |x - p|² j/(j+m)`. -/
lemma iter {j : ℕ} (hj : j₀ ≤ j) {p : ℂ} (hp : p = 0 ∨ p = 1) {x : ℂ} (hx : ‖x - p‖ ≤ 1 / 50) (m : ℕ) :
    ∃ y, (c.F 0)^[m] (c.ch j 0 x) = c.ch (j + m) 0 y ∧ ‖y - p‖ ≤ ‖x - p‖ ∧
      ‖y - p‖ ^ 2 * (j + m) ≤ ‖x - p‖ ^ 2 * j := by
  induction m with
  | zero => exact ⟨x, rfl, le_rfl, by simp⟩
  | succ m ih =>
    obtain ⟨y, h1, h2, h3⟩ := ih
    obtain ⟨y', h4, h5⟩ := B.contr (j + m) (by omega) p hp y (h2.trans hx)
    have hjm := B.pos (j := j + m) (by omega)
    set i : ℝ := ((j + m : ℕ) : ℝ) with hi
    have hi0 : 0 < i := by linarith
    have hq : 0 ≤ 1 - 1 / (2 * i) := by
      rw [sub_nonneg, div_le_one (by positivity)]; linarith
    have hq1 : 1 - 1 / (2 * i) ≤ 1 := by have : 0 < 1 / (2 * i) := by positivity
                                         linarith
    refine ⟨y', by rw [Function.iterate_succ_apply', h1, h4]; rfl, ?_, ?_⟩
    · exact (h5.trans (mul_le_of_le_one_left (norm_nonneg _) hq1)).trans h2
    · have h6 : ‖y' - p‖ ^ 2 ≤ (1 - 1 / (2 * i)) ^ 2 * ‖y - p‖ ^ 2 := by
        rw [← mul_pow]; exact pow_le_pow_left₀ (norm_nonneg _) h5 2
      have h7 : (1 - 1 / (2 * i)) ^ 2 * (i + 1) ≤ i := by
        have e : (1 - 1 / (2 * i)) ^ 2 * (i + 1) = i - 3 / (4 * i) + 1 / (4 * i ^ 2) := by field_simp; ring
        have h8 : 1 / (4 * i ^ 2) ≤ 3 / (4 * i) := by
          rw [div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
        rw [e]; linarith
      have e1 : (j : ℝ) + ((m + 1 : ℕ) : ℝ) = i + 1 := by rw [hi]; push_cast; ring
      have e2 : (j : ℝ) + m = i := by rw [hi]; push_cast; ring
      rw [e1]; rw [e2] at h3
      calc _ ≤ (1 - 1 / (2 * i)) ^ 2 * ‖y - p‖ ^ 2 * (i + 1) := mul_le_mul_of_nonneg_right h6 (by linarith)
        _ = ‖y - p‖ ^ 2 * ((1 - 1 / (2 * i)) ^ 2 * (i + 1)) := by ring
        _ ≤ ‖y - p‖ ^ 2 * i := mul_le_mul_of_nonneg_left h7 (by positivity)
        _ ≤ _ := h3

end Base

namespace RootHyp
variable {ι : Type*} {R : ι → Root} {S : ι → ℕ → Comp} {r : ℝ} (H : RootHyp R S r)
include H

lemma n_pos (i : ι) : 0 < (R i).n := (H.h_pos i).trans (H.h_lt i)

lemma u_eq (i : ι) (m j : ℕ) : (S i m).u j 0 = (R i).z (j * (R i).n + m) := by
  rw [Comp.u, H.F_root, H.z0_root, Root.F_z]

lemma uh_eq (i : ι) (m j : ℕ) : (S i m).uh j 0 = (R i).z (j * (R i).n + (m + (R i).h) % (R i).n) := by
  rw [Comp.uh, H.F_root, H.zh_root, Root.F_z]

/-- The estimates of Section 16 hold in all phases, with common constants. -/
theorem base : ∃ C : ℝ, ∃ j₀ k₀ : ℕ, 0 < C ∧ 2000 * C0 ≤ j₀ ∧
    ∀ i, k₀ ≤ (R i).k → ∀ m < (R i).n, Base (S i m) C j₀ := by
  obtain ⟨C, j₀, k₀, h1, h2, h3⟩ := exists_base H.passage
  exact ⟨C, j₀, k₀, h1, h2, fun i hi m hm => h3 ⟨(i, m), hm⟩ (by rw [H.k_eq]; exact hi)⟩

/-- **Lemma 18.1(b)** at one component. -/
lemma disks {i : ι} {C : ℝ} {j₀ : ℕ} {m : ℕ} (hm : m < (R i).n) (B : Base (S i m) C j₀) {j : ℕ} (hj : j₀ ≤ j) {x : ℂ} :
    (‖x‖ < 1 / 100 → (S i m).ch j 0 x ∈ (R i).D m) ∧
      (‖x - 1‖ < 1 / 100 → (S i m).ch j 0 x ∈ (R i).D ((m + (R i).h) % (R i).n)) := by
  set c := S i m with hc
  obtain ⟨hz, -, hFD, -⟩ := lemma_18_1a (H.basins i) (H.n_pos i)
  have he := (B.est j hj).he
  -- the disks lie in the filled Julia set
  have key : ∀ p : ℂ, p = 0 ∨ p = 1 → ∀ m' < (R i).n, c.ch j 0 p = (R i).z (j * (R i).n + m') →
      ∀ x : ℂ, ‖x - p‖ < 1 / 100 → c.ch j 0 x ∈ (R i).D m' := by
    intro p hp m' hm' hpz x hx
    have hchc : Continuous (c.ch j 0) := by unfold Comp.ch; fun_prop
    set T := c.ch j 0 '' ball p (1 / 100) with hT
    have hTo : IsOpen T := by
      have : T = (fun z => (z - c.u j 0) / c.e j 0) ⁻¹' ball p (1 / 100) := by
        ext z; constructor
        · rintro ⟨y, hy, rfl⟩; rw [mem_preimage, (B.est j hj).pos_ch]; exact hy
        · intro h; exact ⟨_, h, (B.est j hj).ch_pos z⟩
      rw [this]; exact isOpen_ball.preimage (by fun_prop)
    have hTK : T ⊆ Kf (R i).c := by
      rintro _ ⟨y, hy, rfl⟩
      rw [mem_ball, dist_eq_norm] at hy
      -- the orbit under the return is bounded
      obtain ⟨M, hM⟩ := (Kf_bdd (R i).c).exists_norm_le
      have hzM : ∀ l, ‖(R i).z l‖ ≤ M := fun l => hM _ (interior_subset (hz l))
      have h1 : ∀ l, ‖(R i).F^[l] (c.ch j 0 y)‖ ≤ 7 * M := fun l => by
        obtain ⟨y', h2, h3, -⟩ := B.iter hj hp (x := y) (by linarith) l
        rw [← H.F_root i m, h2, Comp.ch, Comp.e, H.u_eq, H.uh_eq]
        have hp1 : ‖p‖ ≤ 1 := by rcases hp with rfl | rfl <;> simp
        have hy' : ‖y'‖ ≤ 2 := by have := norm_le_norm_add_norm_sub' y' p; linarith
        have h4 := hzM ((j + l) * (R i).n + m)
        have h5 := hzM ((j + l) * (R i).n + (m + (R i).h) % (R i).n)
        have hM0 : 0 ≤ M := (norm_nonneg _).trans h4
        calc _ ≤ ‖(R i).z ((j + l) * (R i).n + m)‖ + ‖(R i).z ((j + l) * (R i).n + (m + (R i).h) % (R i).n) -
              (R i).z ((j + l) * (R i).n + m)‖ * ‖y'‖ := by rw [← norm_mul]; exact norm_add_le _ _
          _ ≤ M + (M + M) * 2 := add_le_add h4 (mul_le_mul ((norm_sub_le _ _).trans (add_le_add h5 h4)) hy'
              (norm_nonneg _) (by linarith))
          _ ≤ _ := by linarith
      -- so is the orbit under `f`
      by_contra hK
      apply hK
      have hcont : ∀ s : ℕ, ∃ N, ∀ w, ‖w‖ ≤ 7 * M → ‖(f (R i).c)^[s] w‖ ≤ N := fun s => by
        obtain ⟨N, hN⟩ := ((isCompact_closedBall (0 : ℂ) (7 * M)).image (it_cont (R i).c s)).isBounded.exists_norm_le
        exact ⟨N, fun w hw => hN _ (mem_image_of_mem _ (by simpa using hw))⟩
      choose N hN using hcont
      refine (isBounded_iff_forall_norm_le.2 ⟨∑ s ∈ Finset.range (R i).n, |N s|, ?_⟩ :
        Bornology.IsBounded (range fun l : ℕ => (f (R i).c)^[l] (c.ch j 0 y)))
      rintro _ ⟨l, rfl⟩
      have hs : l % (R i).n < (R i).n := Nat.mod_lt _ (H.n_pos i)
      have e : (f (R i).c)^[l] (c.ch j 0 y) = (f (R i).c)^[l % (R i).n] ((R i).F^[l / (R i).n] (c.ch j 0 y)) := by
        rw [Root.F_iter, ← Function.iterate_add_apply, Nat.mod_add_div]
      dsimp only
      rw [e]
      exact ((hN _ _ (h1 _)).trans (le_abs_self _)).trans
        (Finset.single_le_sum (f := fun s => |N s|) (fun _ _ => abs_nonneg _) (Finset.mem_range.2 hs))
    have hTp : IsPreconnected T := (convex_ball p _).isPreconnected.image _ hchc.continuousOn
    have hTi : T ⊆ interior (Kf (R i).c) := interior_maximal hTK hTo
    refine comp_mem_eq hTp hTi ⟨p, mem_ball_self (by norm_num), rfl⟩ ?_ ⟨x, by rwa [mem_ball, dist_eq_norm], rfl⟩
    -- the center
    rw [hpz, ← Root.F_z]
    have h3 : (R i).z m' ∈ (R i).D m' := mem_connectedComponentIn (hz m')
    have h4 : MapsTo (R i).F ((R i).D m') ((R i).D m') := fun y hy => (hFD m' hm') ▸ mem_image_of_mem _ hy
    exact h4.iterate j h3
  constructor
  · intro hx
    exact key 0 (Or.inl rfl) m hm (by rw [Est.ch_zero, H.u_eq]) x (by simpa using hx)
  · intro hx
    refine key 1 (Or.inr rfl) _ (Nat.mod_lt _ (H.n_pos i)) ?_ x hx
    rw [← H.uh_eq, hc]; simp [Comp.ch, Comp.e]

/-- The step `ϱ_j → 1` in the proof of Lemma 18.1(c): the maximum principle on `|jv| ≤ 1`. -/
theorem rho {δ : ℝ} (hδ : 0 < δ) (hδ1 : δ ≤ 1 / 10) : ∃ k₀ j₀ : ℕ, ∀ i, k₀ ≤ (R i).k → ∀ j : ℕ, j₀ ≤ j →
    (S i ((R i).n - (R i).h)).e j 0 ≠ 0 ∧ (S i 0).e j 0 ≠ 0 ∧
    ‖(S i ((R i).n - (R i).h)).e j 0 / (S i 0).e j 0 - 1‖ ≤ 10 * δ := by
  have hpi := Real.pi_gt_three
  -- the circle `|a| = 1` in the logarithmic coordinate
  set K : Set ℂ := (fun t : ℝ => (t : ℂ) * I) '' Icc (-π) π with hK
  have hKc : IsCompact K := isCompact_Icc.image (by fun_prop)
  have hKs : K ⊆ cover := by
    rintro _ ⟨t, -, rfl⟩
    change ((t : ℂ) * I).re < Real.log (2 * π)
    simp only [mul_re, ofReal_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self]
    exact Real.log_pos (by linarith)
  obtain ⟨k₁, J₁, h1⟩ := e_div_d0 H.passage hKc hKs one_pos le_rfl hδ
  obtain ⟨k₂, η, hη, h2⟩ := H.passage.prop_15_5b δ hδ
  obtain ⟨k₃, J₃, h3⟩ := H.passage.lemma_16_4 1 one_pos (by linarith)
  have hr := H.passage.r_pos
  obtain ⟨J₄, hJ₄⟩ := exists_nat_gt (max (1 / η) (1 / r))
  refine ⟨max k₁ (max k₂ k₃), max 1 (max J₁ (max J₃ J₄)), fun i hi j hj => ?_⟩
  simp only [max_le_iff] at hi hj
  obtain ⟨hi1, hi2, hi3⟩ := hi
  obtain ⟨hj1, hjJ1, hjJ3, hjJ4⟩ := hj
  have hj0 : (0 : ℝ) < j := by exact_mod_cast hj1
  have hjc : (j : ℂ) ≠ 0 := by exact_mod_cast hj0.ne'
  have hj4 : max (1 / η) (1 / r) < j := hJ₄.trans_le (by exact_mod_cast hjJ4)
  have hjη : 1 / (j : ℝ) < η := by
    rw [one_div_lt hj0 hη]; exact (le_max_left _ _).trans_lt hj4
  have hjr : 1 / (j : ℝ) < r := by
    rw [one_div_lt hj0 hr]; exact (le_max_right _ _).trans_lt hj4
  have hh := H.h_pos i
  have hhn := H.h_lt i
  have hnh : (R i).n - (R i).h < (R i).n := by omega
  set p0 : {p : ι × ℕ // p.2 < (R p.1).n} := ⟨(i, 0), H.n_pos i⟩
  set p1 : {p : ι × ℕ // p.2 < (R p.1).n} := ⟨(i, (R i).n - (R i).h), hnh⟩
  set c0 := S i 0
  set c1 := S i ((R i).n - (R i).h)
  have hk0 : k₁ ≤ c0.k ∧ k₂ ≤ c0.k ∧ k₃ ≤ c0.k := by rw [H.k_eq]; exact ⟨hi1, hi2, hi3⟩
  have hk1 : k₁ ≤ c1.k ∧ k₂ ≤ c1.k ∧ k₃ ≤ c1.k := by rw [H.k_eq]; exact ⟨hi1, hi2, hi3⟩
  have hv : ∀ v ∈ closedBall (0 : ℂ) (1 / j), ‖(j : ℂ) * v‖ ≤ 2 * π - 1 := fun v hv => by
    rw [mem_closedBall_zero_iff, le_div_iff₀ hj0] at hv
    rw [norm_mul, Complex.norm_natCast]; linarith
  have he0 : ∀ v ∈ closedBall (0 : ℂ) (1 / j), c0.e j v ≠ 0 := fun v h => h3 p0 hk0.2.2 j hjJ3 v (hv v h)
  have he1 : ∀ v ∈ closedBall (0 : ℂ) (1 / j), c1.e j v ≠ 0 := fun v h => h3 p1 hk1.2.2 j hjJ3 v (hv v h)
  have h00 : (0 : ℂ) ∈ closedBall (0 : ℂ) (1 / j) := mem_closedBall_self (by positivity)
  refine ⟨he1 0 h00, he0 0 h00, ?_⟩
  have hsub : closedBall (0 : ℂ) (1 / j) ⊆ ball 0 r := closedBall_subset_ball hjr
  have hd : DifferentiableOn ℂ (fun v => c1.e j v / c0.e j v - 1) (closedBall 0 (1 / j)) := fun v hv =>
    (((e_an H.passage p1 j v (hsub hv)).div (e_an H.passage p0 j v (hsub hv)) (he0 v hv)).sub
      analyticAt_const).differentiableAt.differentiableWithinAt
  have hj1' : (1 / (j : ℝ)) ≠ 0 := by positivity
  refine norm_le_of_forall_mem_frontier_norm_le (U := ball (0 : ℂ) (1 / j)) (f := fun v => c1.e j v / c0.e j v - 1)
    isBounded_ball ?_ ?_ (by rw [closure_ball _ hj1']; exact h00)
  · exact (hd.mono (by rw [closure_ball _ hj1'])).diffContOnCl
  · intro v hv
    rw [frontier_ball _ hj1', mem_sphere_zero_iff_norm] at hv
    have hv0 : v ≠ 0 := by rw [← norm_pos_iff, hv]; positivity
    set s := Complex.log v with hs
    have hexp : exp s = v := Complex.exp_log hv0
    have hsK : s + Real.log j ∈ K := by
      have h4 : s + Real.log j = Complex.log (j * v) := by rw [hs]; exact log_natMul hj1 hv0
      rw [h4]
      have h5 : (Complex.log (j * v)).re = 0 := by
        rw [Complex.log_re, norm_mul, Complex.norm_natCast, hv, mul_one_div_cancel hj0.ne', Real.log_one]
      refine ⟨(Complex.log (j * v)).im, ⟨(Complex.neg_pi_lt_log_im _).le, Complex.log_im_le_pi _⟩, ?_⟩
      apply Complex.ext <;> simp [h5]
    have a0 := (h1 p0 hk0.1 j hjJ1 s hsK j (by simp) le_rfl).1
    have a1 := (h1 p1 hk1.1 j hjJ1 s hsK j (by simp) le_rfl).1
    have a2 := h2 p1 hk1.2.1 s (by rw [hexp, hv]; exact hjη.le)
    change ‖c0.e j (exp s) / c0.d0 s - 1‖ ≤ δ at a0
    change ‖c1.e j (exp s) / c1.d0 s - 1‖ ≤ δ at a1
    change ‖c1.dh s / c1.d0 s - 1‖ ≤ δ at a2
    have hdh : c1.dh s = c0.d0 s := by rw [Comp.dh, Comp.d0, (H.w_link i s).1, (H.w_link i s).2]
    rw [hdh] at a2
    have hlt : ‖exp s‖ < r := by rw [hexp, hv]; exact hjr
    have d0 : c0.d0 s ≠ 0 := H.passage.d0_ne p0 s hlt
    have d1 : c1.d0 s ≠ 0 := H.passage.d0_ne p1 s hlt
    rw [hexp] at a0 a1
    have e0 := he0 v (by rw [mem_closedBall_zero_iff, hv])
    set A := c1.e j v / c1.d0 s
    set B := c0.d0 s / c1.d0 s
    set C := c0.e j v / c0.d0 s
    have hBC : c1.e j v / c0.e j v = A / (B * C) := by simp only [A, B, C]; field_simp
    have hB1 : ‖B * C - 1‖ ≤ 3 * δ := by
      have : B * C - 1 = (B - 1) * (C - 1) + (B - 1) + (C - 1) := by ring
      rw [this]
      refine (norm_add_le _ _).trans ?_
      have h6 := norm_add_le ((B - 1) * (C - 1)) (B - 1)
      rw [norm_mul] at h6
      have h7 : ‖B - 1‖ * ‖C - 1‖ ≤ δ * 1 := mul_le_mul a2 (a0.trans (by linarith)) (norm_nonneg _) hδ.le
      linarith
    have hB2 : 7 / 10 ≤ ‖B * C‖ := by
      have := norm_sub_le (B * C) (B * C - 1)
      rw [sub_sub_cancel, norm_one] at this; linarith
    have hBC0 : B * C ≠ 0 := by rw [← norm_pos_iff]; linarith
    rw [hBC, div_sub_one hBC0, norm_div, div_le_iff₀ (by linarith)]
    have : A - B * C = (A - 1) - (B * C - 1) := by ring
    rw [this]
    refine (norm_sub_le _ _).trans ?_
    nlinarith

/-- **Lemma 18.1(b), (c)**, with cutoffs that do not depend on the component. -/
theorem lemma_18_1bc : ∃ k₀ j₀ : ℕ, ∀ i, k₀ ≤ (R i).k → ∀ j : ℕ, j₀ ≤ j →
    (∀ m < (R i).n, ∀ x : ℂ, (‖x‖ < 1 / 100 → (S i m).ch j 0 x ∈ (R i).D m) ∧
      (‖x - 1‖ < 1 / 100 → (S i m).ch j 0 x ∈ (R i).D ((m + (R i).h) % (R i).n))) ∧
    ∀ x : ℂ, ‖x + 1‖ < 1 / 200 → (S i 0).ch j 0 x ∈ (R i).D ((R i).n - (R i).h) := by
  obtain ⟨C, j₁, k₁, -, -, h1⟩ := H.base
  obtain ⟨k₂, j₂, h2⟩ := H.rho (δ := 1 / 5000) (by norm_num) (by norm_num)
  refine ⟨max k₁ k₂, max j₁ j₂, fun i hi j hj => ?_⟩
  simp only [max_le_iff] at hi hj
  have hb := h1 i hi.1
  refine ⟨fun m hm x => H.disks hm (hb m hm) hj.1, fun x hx => ?_⟩
  have hh := H.h_pos i
  have hhn := H.h_lt i
  have hm : (R i).n - (R i).h < (R i).n := by omega
  obtain ⟨e1, e0, h3⟩ := h2 i hi.2 j hj.2
  set c0 := S i 0
  set c1 := S i ((R i).n - (R i).h) with hc1
  set ϱ := c1.e j 0 / c0.e j 0 with hϱ
  -- `u_j` is the second visit of the chart in the phase `n - h`
  have hu : c1.uh j 0 = c0.u j 0 := by
    rw [H.uh_eq, H.u_eq, Nat.sub_add_cancel hhn.le, Nat.mod_self]
  have hx' : c0.ch j 0 x = c1.ch j 0 ((x + ϱ) / ϱ) := by
    have h4 : c0.u j 0 = c1.u j 0 + c1.e j 0 := by rw [← hu, Comp.e]; ring
    rw [Comp.ch, Comp.ch, h4, hϱ]; field_simp; ring
  have hϱ1 : 499 / 500 ≤ ‖ϱ‖ := by
    have := norm_sub_le ϱ (ϱ - 1)
    rw [sub_sub_cancel, norm_one] at this; linarith
  rw [hx']
  refine (H.disks hm (hb _ hm) hj.1).1 ?_
  rw [norm_div, div_lt_iff₀ (by linarith)]
  have : x + ϱ = (x + 1) + (ϱ - 1) := by ring
  rw [this]
  refine (norm_add_le _ _).trans_lt ?_
  linarith

end RootHyp

end MLC.Two
