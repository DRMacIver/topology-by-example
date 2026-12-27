/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Loops
public import MLC.Collars.Portrait

@[expose] public section

/-! # Collars, Transport

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near
open MLC.Moving (Based Motion Slodkowski dD)
namespace Cyc
variable {C Λ : ℝ} {Z : Cyc C Λ} {s : ℂ} {a b : ℝ}

/-- **The cycles over the disk and the based disks at the center**, [Jas26b, proof of Lemma 17.6 and Section 6.1]. ACCEPTED: `W i` and
`B i` are the points of the attracting cycle and the vertices as holomorphic functions of the multiplier `μ ∈ D` (implicit function
theorem, `D` is simply connected), with the labels of Section 17.1 on `(0, 1)`; the points of each cycle are distinct, and the two cycles
are disjoint. `cov j` is the universal covering of the plane without `W` at the center, by the disk, with `cov j 0 = B j 0`.
The points of the external rays escape. -/
structure Disks (X : Sat C Λ) where
  W : ℤ → ℂ → ℂ
  B : ℤ → ℂ → ℂ
  cov : ℤ → ℂ → ℂ
  W_diff : ∀ i, DifferentiableOn ℂ (W i) (ball 0 1)
  B_diff : ∀ i, DifferentiableOn ℂ (B i) (ball 0 1)
  W_per : ∀ i j, (X.Z.n : ℤ) ∣ j - i → W j = W i
  W_ne : ∀ i j, ¬ (X.Z.n : ℤ) ∣ j - i → ∀ s ∈ ball (0 : ℂ) 1, W j s ≠ W i s
  B_same : ∀ i j, X.Z.Same i j → B j = B i
  B_ne : ∀ i j, ¬ X.Z.Same i j → ∀ s ∈ ball (0 : ℂ) 1, B j s ≠ B i s
  B_ne_W : ∀ i j, ∀ s ∈ ball (0 : ℂ) 1, B i s ≠ W j s
  W_eq : ∀ i J, 0 < J → (sJ J).re < Λ → W i (Real.exp (-1 / J)) = X.Z.w i (sJ J)
  B_eq : ∀ i J, 0 < J → (sJ J).re < Λ → B i (Real.exp (-1 / J)) = X.A.α i (sJ J)
  based : ∀ j, Based (range fun i => W i 0)ᶜ (B j 0) (cov j)
  esc : ∀ j d i, ∀ s ∈ ball (0 : ℂ) 1, X.R.pt j d s ≠ W i s ∧ X.R.pt j d s ≠ B i s

/-- **Lemma 6.5**, NEW, as a hypothesis on a class of components: `π` is injective on `D_{a₀}`, `a₀` and the cutoff for `k` are absolute. -/
def InjDisks (𝓒 : Set (Sat C Λ)) (D : ∀ X ∈ 𝓒, Disks X) : Prop := ∃ a₀ : ℝ, 1 ≤ a₀ ∧ ∃ k₁ : ℕ, ∀ X, ∀ hX : X ∈ 𝓒, k₁ ≤ X.Z.k →
  ∀ j, InjOn ((D X hX).cov j) (ball 0 (1 - a₀ / X.Z.k))

/-- The conclusion of **Lemma 17.4** (Proposition 11.3(b) for all portrait rays) for a class of components; proved from `OneRay` in
`lemma_17_4`: at the center the points of
depth at least `n K_a U` of a portrait ray at `α` lie in `π(D_a)`, in the based disk at `α`. -/
def RayDisks (𝓒 : Set (Sat C Λ)) (D : ∀ X ∈ 𝓒, Disks X) : Prop := ∀ a : ℝ, 1 ≤ a → ∃ (K : ℝ) (N : ℕ), ∀ X, ∀ hX : X ∈ 𝓒, N ≤ X.Z.k →
  ∀ j, ∀ d : ℝ, X.Z.n * K * X.U ≤ d → ∃ u ∈ ball (0 : ℂ) (1 - a / X.Z.k), X.R.pt j d 0 = (D X hX).cov j u

/-- one holomorphic motion for `W`, the vertices and one more point, by Słodkowski's theorem -/
lemma Disks.motion (hSl : Slodkowski) {X : Sat C Λ} (D : Disks X) {y : ℂ → ℂ} (hy : DifferentiableOn ℂ y (ball 0 1))
    (hyW : ∀ i, ∀ s ∈ ball (0 : ℂ) 1, y s ≠ D.W i s) (hyB : ∀ i, ∀ s ∈ ball (0 : ℂ) 1, y s ≠ D.B i s) :
    ∃ M : Motion, ∀ s ∈ ball (0 : ℂ) 1, (∀ i, M.H s (D.W i 0) = D.W i s) ∧ (∀ i, M.H s (D.B i 0) = D.B i s) ∧ M.H s (y 0) = y s := by
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hWi : ∀ i j, ∀ s ∈ ball (0 : ℂ) 1, D.W i s = D.W j s → D.W i = D.W j := fun i j s hs h => by
    by_contra hne
    exact D.W_ne j i (fun hd => hne (D.W_per j i hd)) s hs h
  have hBi : ∀ i j, ∀ s ∈ ball (0 : ℂ) 1, D.B i s = D.B j s → D.B i = D.B j := fun i j s hs h => by
    by_contra hne
    exact D.B_ne j i (fun hd => hne (D.B_same j i hd)) s hs h
  -- the marked points, as functions
  set T : Set (ℂ → ℂ) := range D.W ∪ range D.B ∪ {y}
  have hTd : ∀ g ∈ T, DifferentiableOn ℂ g (ball 0 1) := by
    rintro g ((⟨i, rfl⟩ | ⟨i, rfl⟩) | rfl)
    exacts [D.W_diff i, D.B_diff i, hy]
  have hTi : ∀ g ∈ T, ∀ g' ∈ T, ∀ s ∈ ball (0 : ℂ) 1, g s = g' s → g = g' := by
    rintro g ((⟨i, rfl⟩ | ⟨i, rfl⟩) | rfl) g' ((⟨j, rfl⟩ | ⟨j, rfl⟩) | rfl) s hs h
    exacts [hWi i j s hs h, absurd h.symm (D.B_ne_W j i s hs), absurd h.symm (hyW i s hs), absurd h (D.B_ne_W i j s hs), hBi i j s hs h,
      absurd h.symm (hyB i s hs), absurd h (hyW j s hs), absurd h (hyB j s hs), rfl]
  have hch : ∀ p : ℂ, ∃ g : ℂ → ℂ, p ∈ (fun g : ℂ → ℂ => g 0) '' T → g ∈ T ∧ g 0 = p := fun p => by
    by_cases h : p ∈ (fun g : ℂ → ℂ => g 0) '' T
    · obtain ⟨g, hg, hp⟩ := h; exact ⟨g, fun _ => ⟨hg, hp⟩⟩
    · exact ⟨0, fun h' => absurd h' h⟩
  choose G hG using hch
  obtain ⟨M, hM⟩ := hSl ((fun g : ℂ → ℂ => g 0) '' T) (fun s p => G p s) (fun p hp => (hG p hp).2) (fun p hp => hTd _ (hG p hp).1)
    (fun s hs p hp p' hp' h => by
      have := hTi _ (hG p hp).1 _ (hG p' hp').1 s hs h
      rw [← (hG p hp).2, ← (hG p' hp').2, this])
  have key : ∀ g ∈ T, ∀ s ∈ ball (0 : ℂ) 1, M.H s (g 0) = g s := fun g hg s hs => by
    have h1 := hM s hs (g 0) ⟨g, hg, rfl⟩
    have h2 := hG (g 0) ⟨g, hg, rfl⟩
    rw [h1, hTi _ h2.1 g hg 0 h0 h2.2]
  exact ⟨M, fun s hs => ⟨fun i => key _ (Or.inl (Or.inl ⟨i, rfl⟩)) s hs, fun i => key _ (Or.inl (Or.inr ⟨i, rfl⟩)) s hs,
    key _ (Or.inr rfl) s hs⟩⟩

/-- **Lemma 17.6 (moved disks)**. `y` is a point of any angle and any depth, as a function of `μ ∈ D`: it moves holomorphically and it
does not meet the two cycles. If at the center it lies in `π(D_a)`, in the based disk at `α_j`, then at `μ = e^{-1/J}` it lies inside the
curve of level `λ` at `α_j`. The number `a` depends on `λ` and `J₀` only (and on the class through the absolute constant of Lemma 6.5). -/
theorem lemma_17_6 (hC : 0 < C) (hS : Schottky) (hSl : Slodkowski) {𝓒 : Set (Sat C Λ)} {D : ∀ X ∈ 𝓒, Disks X}
    (hI : InjDisks 𝓒 D) {lam : ℝ} (hl : 0 < lam) : ∃ J₁ : ℝ, 1 ≤ J₁ ∧ ∀ J₀, J₁ ≤ J₀ → ∃ a : ℝ, 1 ≤ a ∧ ∃ N : ℕ, ∀ X, ∀ hX : X ∈ 𝓒, N ≤ X.Z.k →
      ∀ J ∈ Icc J₀ (2 * J₀), ∀ j, ∀ y : ℂ → ℂ, DifferentiableOn ℂ y (ball 0 1) → (∀ i, ∀ s ∈ ball (0 : ℂ) 1, y s ≠ (D X hX).W i s) →
        (∀ i, ∀ s ∈ ball (0 : ℂ) 1, y s ≠ (D X hX).B i s) → y 0 ∈ (D X hX).cov j '' ball 0 (1 - a / X.Z.k) →
          y (Real.exp (-1 / J)) ∈ X.Z.inside j (sJ J) lam := by
  obtain ⟨a₀, ha₀, k₁, hinj⟩ := hI
  obtain ⟨η, hη, R, hR, hloop⟩ := loops (C := C) (Λ := Λ) hC hS (a := lam) (b := lam) hl
  obtain ⟨N₁, J₁, h1, H1⟩ := real_cutoff (hloop.and (lim_s Λ))
  obtain ⟨N₂, J₂, h2, H2⟩ := collars_real (C := C) (Λ := Λ) hC hS (a := lam / 4) (c := lam / 2) (b := 2 * lam) (by linarith)
    (by linarith) (by linarith)
  refine ⟨max J₁ J₂, h1.trans (le_max_left _ _), fun J₀ hJ₀ => ?_⟩
  have hJ₀1 := (le_max_left _ _).trans hJ₀
  have hJ₀2 := (le_max_right _ _).trans hJ₀
  have hJ₀0 : 0 < J₀ := by linarith
  set μ₁ := Real.exp (-1 / (2 * J₀))
  have hμ₁ : μ₁ < 1 := by
    simp only [μ₁]; rw [Real.exp_lt_one_iff, neg_div]; have : 0 < 1 / (2 * J₀) := by positivity
    linarith
  obtain ⟨N, HN⟩ := transport hS hμ₁ hη hR
  set a := 2 * Real.exp N * a₀ + 1
  have hea : 0 < Real.exp N := Real.exp_pos _
  have ha1 : 1 ≤ a := by simp only [a]; nlinarith
  refine ⟨a, ha1, max k₁ (max N₁ (max N₂ ⌈a + 1⌉₊)), fun X hX hk J hJ j y hy hyW hyB hy0 => ?_⟩
  simp only [max_le_iff] at hk
  have hka : a + 1 ≤ X.Z.k := (Nat.le_ceil _).trans (by exact_mod_cast hk.2.2.2)
  have hk0 : (0 : ℝ) < X.Z.k := by linarith
  have hJ0 : 0 < J := by linarith [hJ.1]
  have col := H2 X.Z hk.2.2.1 J (hJ₀2.trans hJ.1) X.A
  have hs := col.good.hs
  have hμ : Real.exp (-1 / J) ∈ Icc 0 μ₁ := by
    refine ⟨(Real.exp_pos _).le, Real.exp_le_exp.2 ?_⟩
    rw [div_le_div_iff₀ hJ0 (by positivity)]; linarith [hJ.2]
  have hμb : ((Real.exp (-1 / J) : ℝ) : ℂ) ∈ ball (0 : ℂ) 1 := by
    rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg hμ.1]; linarith [hμ.2]
  obtain ⟨M, hM⟩ := (D X hX).motion hSl hy hyW hyB
  set μ := Real.exp (-1 / J)
  have B := (D X hX).based j
  have hr : 1 - a / X.Z.k < 1 := by have : 0 < a / X.Z.k := by positivity
                                    linarith
  have hr0 : 0 < 1 - a / X.Z.k := by
    have : a / X.Z.k < 1 := by rw [div_lt_one hk0]; linarith
    linarith
  have hsub : ball (0 : ℂ) (1 - a / X.Z.k) ⊆ ball 0 1 := ball_subset_ball hr.le
  -- the moved disk
  set S := (fun u => M.H μ ((D X hX).cov j u)) '' ball 0 (1 - a / X.Z.k)
  have hSc : IsPreconnected S := (convex_ball (0 : ℂ) _).isPreconnected.image _
    ((M.H μ).continuous.comp_continuousOn (B.diff.continuousOn.mono hsub))
  have hαS : X.A.α j (sJ J) ∈ S := ⟨0, mem_ball_self hr0, by
    simp only; rw [B.zero, (hM _ hμb).2.1 j]; exact (D X hX).B_eq j J hJ0 hs⟩
  have hyS : y μ ∈ S := by
    obtain ⟨u, hu, hu0⟩ := hy0
    exact ⟨u, hu, by simp only; rw [hu0]; exact (hM _ hμb).2.2⟩
  refine Collars.conn_inside hSc ?_ hαS ((col.α_iff j j lam ⟨by linarith, by linarith⟩ (by linarith)).2 (Same.refl j)) hyS
  rw [Set.disjoint_left]
  rintro _ ⟨u, hu, rfl⟩ ⟨ω, hω, hz⟩
  simp only at hz
  obtain ⟨m, ω₁, rfl, hre, him⟩ := re_red ω
  rw [par_shift] at hz
  obtain ⟨i', hl1, hl2⟩ := (H1 X.Z hk.2.1 J (hJ₀1.trans hJ.1) (j + m * X.Z.h)).1 ω₁ hre (by rw [him, hω]; exact ⟨le_rfl, le_rfl⟩)
  simp only at hl1 hl2
  have hδ : 0 < ‖X.Z.δ (j + m * X.Z.h) (sJ J)‖ := norm_pos_iff.2 (δ_ne hs _)
  have hu1 : ‖u‖ < 1 := by simpa using hsub hu
  obtain ⟨v, hv1, hvu, hv2, hv3⟩ := HN (D X hX).W M _ _ (fun s hs => (hM s hs).1) B μ hμ _ i' _ hδ (by rw [(D X hX).W_eq _ J hJ0 hs]; exact hl1)
    (fun i => by rw [(D X hX).W_eq _ J hJ0 hs, (D X hX).W_eq _ J hJ0 hs]; exact hl2 i) u hu1 hz
  -- the second point lies in the disk where `π` is injective
  rw [mem_ball_zero_iff] at hu
  have hau : a / X.Z.k < 1 - ‖u‖ := by linarith
  have hak : 0 < a / X.Z.k := by positivity
  have t1 := (Moving.dD_zero_bounds hv1).1
  have t2 := (Moving.dD_zero_bounds hu1).2
  have t3 := Moving.dD_tri hv1 hu1 (w := 0) (by simp)
  have hv0 : 0 < 1 - ‖v‖ := by linarith
  have hu0 : 0 < 1 - ‖u‖ := by linarith
  have t4 : Real.log (1 / (1 - ‖v‖)) ≤ Real.log (Real.exp N * (2 / (1 - ‖u‖))) := by
    rw [Real.log_mul hea.ne' (by positivity), Real.log_exp]; linarith
  rw [Real.log_le_log_iff (by positivity) (by positivity), ← mul_div_assoc, div_le_div_iff₀ hv0 hu0, one_mul] at t4
  have t5 : a₀ / X.Z.k < 1 - ‖v‖ := by
    have : a / X.Z.k < Real.exp N * 2 * (1 - ‖v‖) := hau.trans_le t4
    rw [div_lt_iff₀ hk0] at this ⊢
    have h5 : 2 * Real.exp N * a₀ < 2 * Real.exp N * ((1 - ‖v‖) * X.Z.k) := by simp only [a] at this; nlinarith
    exact lt_of_mul_lt_mul_left h5 (by positivity)
  have t6 : a₀ / X.Z.k ≤ a / X.Z.k := by
    gcongr; simp only [a]; nlinarith [Real.one_le_exp (Nat.cast_nonneg (α := ℝ) N)]
  exact hvu (hinj X hX hk.1 j (by rw [mem_ball_zero_iff]; linarith) (by rw [mem_ball_zero_iff]; linarith) hv2)

/-- **Proposition 17.7 (entry)**, from Lemma 6.5, Lemma 17.4 (Proposition 11.3(b)) and Słodkowski's theorem. -/
theorem prop_17_7 (hC : 0 < C) (hS : Schottky) (hSl : Slodkowski) {𝓒 : Set (Sat C Λ)} {D : ∀ X ∈ 𝓒, Disks X}
    (hI : InjDisks 𝓒 D) (hR : RayDisks 𝓒 D) : Entry 𝓒 := by
  intro lam hl
  obtain ⟨J₁, h1, H1⟩ := lemma_17_6 hC hS hSl hI hl
  refine ⟨J₁, fun J₀ hJ₀ => ?_⟩
  obtain ⟨a, ha, N, H⟩ := H1 J₀ hJ₀
  obtain ⟨K, N', H'⟩ := hR a ha
  refine ⟨K, max N N', fun X hX hk J hJ j d hd => ?_⟩
  obtain ⟨u, hu, hu0⟩ := H' X hX ((le_max_right _ _).trans hk) j d hd
  exact H X hX ((le_max_left _ _).trans hk) J hJ j _ (fun s hs => (X.R.diff j d s (by simpa using hs)).differentiableWithinAt)
    (fun i s hs => ((D X hX).esc j d i s hs).1) (fun i s hs => ((D X hX).esc j d i s hs).2) ⟨u, hu, hu0.symm⟩

end Cyc
end MLC.Near
