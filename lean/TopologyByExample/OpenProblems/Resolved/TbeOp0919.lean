/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.ContinuumTools
import TopologyByExample.Theorems.ExistingCharacterisations
import Mathlib.NumberTheory.Padics.PadicVal.Basic

/-!
# Cantor minimal sets for continuum-wise expansive homeomorphisms

Every continuum-wise expansive homeomorphism of a positive-dimensional compact metric space has a
minimal set homeomorphic to the Cantor set. This answers Kato's Question 3.6 in the catalogue's
form `KatoContinuumWiseExpansiveCantorMinimalSet`.

The insight is that a nondegenerate continuum which stays small in the past splits, after a
uniformly bounded time, into two continua with the same property and which are far apart. The
resulting binary tree of orbits is used twice. Choosing at each node the branch which lies far
from the appropriate past position of its parent gives a point whose limit set has no periodic
points, hence a minimal set which is infinite. In a minimal system there cannot be such a tree,
since counting the branches shows that some orbit avoids a given open set. So the minimal set is
totally disconnected and has no isolated points.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology Metric
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0919

variable {X : Type} [MetricSpace X]

/-! ### Iterates of a homeomorphism -/

private theorem symm_iterate_iterate (f : X ≃ₜ X) (j : ℕ) (y : X) :
    (f.symm)^[j] (f^[j] y) = y :=
  (show LeftInverse f.symm f from f.symm_apply_apply).iterate j y

private theorem cancel_le (f : X ≃ₜ X) {j s : ℕ} (hjs : j ≤ s) (x : X) :
    (f.symm)^[j] (f^[s] x) = f^[s - j] x := by
  conv_lhs => rw [← Nat.add_sub_cancel' hjs, iterate_add_apply]
  rw [symm_iterate_iterate]

private theorem cancel_ge (f : X ≃ₜ X) {j s : ℕ} (hsj : s ≤ j) (x : X) :
    (f.symm)^[j] (f^[s] x) = (f.symm)^[j - s] x := by
  conv_lhs => rw [← Nat.sub_add_cancel hsj, iterate_add_apply]
  rw [symm_iterate_iterate]

private theorem continuous_iter (f : X ≃ₜ X) (n : ℕ) : Continuous (f^[n]) :=
  f.continuous.iterate n

/-! ### Limits of continua -/

private theorem exists_lim [CompactSpace X] {ι : Type*} (U : Ultrafilter ι) (K : ι → Set X)
    (hK : ∀ i, IsCompact (K i)) (hc : ∀ i, IsConnected (K i)) :
    ∃ L : Set X, IsCompact L ∧ IsConnected L ∧
      (∀ b : ι → X, (∀ i, b i ∈ K i) → ∃ z ∈ L, Tendsto b U (𝓝 z)) ∧
      ∀ z ∈ L, ∃ b : ι → X, (∀ i, b i ∈ K i) ∧ Tendsto b U (𝓝 z) := by
  have hlim : ∀ b : ι → X, ∃ z, Tendsto b U (𝓝 z) := fun b ↦ by
    obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (U.map b) (by simp)
    exact ⟨z, hz⟩
  choose a ha using fun i ↦ (hc i).nonempty
  obtain ⟨x, hx⟩ := hlim a
  obtain ⟨L, hL, hLc, hmem, hsub⟩ :=
    OpenProblems.Resolved.ContinuumTools.exists_limit U K
      (Eventually.of_forall fun i ↦ (hc i).isPreconnected) (Eventually.of_forall ha) hx
  refine ⟨L, hL, hLc, fun b hb ↦ ?_, fun z hz ↦ ?_⟩
  · obtain ⟨z, hz⟩ := hlim b
    exact ⟨z, hmem b z (Eventually.of_forall hb) hz, hz⟩
  · choose b hb hmin using fun i ↦ (hK i).exists_isMinOn (hc i).nonempty
      (continuous_id.dist (continuous_const (y := z))).continuousOn
    refine ⟨b, hb, Metric.tendsto_nhds.2 fun ε hε ↦ ?_⟩
    by_contra h
    have h' : ∀ᶠ i in U, K i ⊆ {y | ε ≤ dist y z} :=
      (Ultrafilter.eventually_not.2 h).mono fun i hi y hy ↦
        (not_lt.1 hi).trans (isMinOn_iff.1 (hmin i) y hy)
    have h'' : ε ≤ dist z z :=
      hsub _ (isClosed_le continuous_const (continuous_id.dist continuous_const)) h' hz
    rw [dist_self] at h''
    exact hε.not_ge h''

/-- All pairs of points of `C` are moved by `φ` to points at distance at most `a`. -/
private def Small (φ : X → X) (C : Set X) (a : ℝ) : Prop :=
  ∀ u ∈ C, ∀ w ∈ C, dist (φ u) (φ w) ≤ a

/-- `C` has two points at distance at least `a`. -/
private def Big (C : Set X) (a : ℝ) : Prop :=
  ∃ u ∈ C, ∃ w ∈ C, a ≤ dist u w

private theorem lim_small {ι : Type*} {U : Ultrafilter ι} {K : ι → Set X} {L : Set X}
    (h : ∀ z ∈ L, ∃ b : ι → X, (∀ i, b i ∈ K i) ∧ Tendsto b U (𝓝 z))
    {φ : X → X} (hφ : Continuous φ) {a : ℝ} (hs : ∀ᶠ i in U, Small φ (K i) a) :
    Small φ L a := by
  intro u hu w hw
  obtain ⟨b, hb, hbu⟩ := h u hu
  obtain ⟨b', hb', hbw⟩ := h w hw
  refine le_of_tendsto (((hφ.tendsto u).comp hbu).dist ((hφ.tendsto w).comp hbw)) ?_
  exact hs.mono fun i hi ↦ hi _ (hb i) _ (hb' i)

private theorem lim_big {ι : Type*} {U : Ultrafilter ι} {K : ι → Set X} {L : Set X}
    (h : ∀ b : ι → X, (∀ i, b i ∈ K i) → ∃ z ∈ L, Tendsto b U (𝓝 z))
    (hne : ∀ i, (K i).Nonempty) {a : ℝ} (hb : ∀ᶠ i in U, Big (K i) a) :
    Big L a := by
  have : ∀ i, ∃ u ∈ K i, ∃ w ∈ K i, Big (K i) a → a ≤ dist u w := fun i ↦ by
    by_cases hi : Big (K i) a
    · obtain ⟨u, hu, w, hw, huw⟩ := hi
      exact ⟨u, hu, w, hw, fun _ ↦ huw⟩
    · obtain ⟨u, hu⟩ := hne i
      exact ⟨u, hu, u, hu, fun h' ↦ (hi h').elim⟩
  choose u hu w hw huw using this
  obtain ⟨y, hy, hyu⟩ := h u hu
  obtain ⟨z, hz, hzw⟩ := h w hw
  exact ⟨y, hy, z, hz, ge_of_tendsto (hyu.dist hzw) (hb.mono fun i hi ↦ huw i hi)⟩

private theorem big_nontrivial {C : Set X} {a : ℝ} (ha : 0 < a) (h : Big C a) : C.Nontrivial := by
  obtain ⟨u, hu, w, hw, huw⟩ := h
  exact ⟨u, hu, w, hw, dist_pos.1 (ha.trans_le huw)⟩

private theorem small_cont {C : Set X} (hC : IsCompact C) (hCc : IsConnected C)
    {p q : X} (hp : p ∈ C) (hq : q ∈ C) {r : ℝ} (hr : 0 < r) (hrq : r ≤ dist q p) :
    ∃ D ⊆ C, D ⊆ closedBall p r ∧ IsCompact D ∧ IsConnected D ∧ p ∈ D ∧
      ∃ w ∈ D, r ≤ dist w p := by
  obtain ⟨D, hD, h1, h2, h3, w, hw, hwr⟩ :=
    OpenProblems.Resolved.ContinuumTools.bump hC hCc (isOpen_ball (x := p) (ε := r))
      (fun h ↦ (mem_ball.1 (h hq)).not_ge hrq) hp (mem_ball_self hr)
  exact ⟨D, hD.trans inter_subset_right,
    (hD.trans inter_subset_left).trans closure_ball_subset_closedBall, h1, h2, h3, w, hw,
    not_lt.1 hwr⟩

/-! ### Splitting systems -/

/-- A family of sets each of which splits, after a bounded time, into two members of the family. -/
private structure Sys (X : Type) [MetricSpace X] where
  f : X ≃ₜ X
  r : ℝ
  N : ℕ
  B : ℕ
  P : Set X → Prop
  rpos : 0 < r
  Npos : 1 ≤ N
  Bpos : 1 ≤ B
  ex : ∃ C, P C
  ne : ∀ C, P C → C.Nonempty
  cpt : ∀ C, P C → IsCompact C
  split : ∀ C, P C → ∃ D : Bool → Set X, ∃ s : Bool → ℕ,
    (∀ i, IsClosed (D i) ∧ (D i).Nonempty ∧ D i ⊆ C ∧ 1 ≤ s i ∧ s i ≤ N ∧ P (f^[s i] '' D i)) ∧
    ∀ u ∈ D false, ∀ w ∈ D true, 8 * r ≤ dist u w
  past : ∀ C, P C → ∀ b, B ≤ b → ∀ u ∈ C, ∀ w ∈ C,
    dist ((f.symm)^[b] u) ((f.symm)^[b] w) < r

/-- Every nondegenerate continuum is eventually stretched beyond `a`. -/
private def Exp (f : X ≃ₜ X) (a : ℝ) : Prop :=
  ∀ A : Set X, IsCompact A → IsConnected A → A.Nontrivial →
    ∃ n : ℕ, ¬Small (f^[n]) A a ∨ ¬Small ((f.symm)^[n]) A a

private theorem Exp.symm {f : X ≃ₜ X} {a : ℝ} (h : Exp f a) : Exp f.symm a := by
  intro A h1 h2 h3
  obtain ⟨n, hn⟩ := h A h1 h2 h3
  exact ⟨n, hn.symm⟩

private def Past (f : X ≃ₜ X) (a : ℝ) (C : Set X) : Prop :=
  ∀ j : ℕ, 1 ≤ j → Small ((f.symm)^[j]) C a

private def Parent (f : X ≃ₜ X) (a : ℝ) (C : Set X) : Prop :=
  IsCompact C ∧ IsConnected C ∧ Big C a ∧ Past f a C

private theorem exists_parent [CompactSpace X] (h : X ≃ₜ X) {a : ℝ} (ha : 0 < a)
    (hexp : Exp h a) {Q : Set X} (hQ : IsCompact Q) (hQc : IsConnected Q) (hQn : Q.Nontrivial) :
    ∃ f : X ≃ₜ X, (f = h ∨ f = h.symm) ∧ ∃ C, Parent f a C := by
  classical
  obtain ⟨p, hp, q, hq, hpq⟩ := hQn
  have hd : 0 < dist q p := dist_pos.2 hpq.symm
  let r : ℕ → ℝ := fun n ↦ dist q p / ((n + 2 : ℕ) : ℝ)
  have hr : ∀ n, 0 < r n := fun n ↦ div_pos hd (by positivity)
  have hrd : ∀ n, r n ≤ dist q p := fun n ↦
    div_le_self hd.le (by exact_mod_cast Nat.le_add_left 1 (n + 1))
  choose D _ hDb hDc hDcc hpD w hwD hwr using fun n ↦ small_cont hQ hQc hp hq (hr n) (hrd n)
  have hm : ∀ n, ∃ m : ℕ, ¬Small (h^[m]) (D n) a ∨ ¬Small ((h.symm)^[m]) (D n) a := fun n ↦
    hexp _ (hDc n) (hDcc n) ⟨w n, hwD n, p, hpD n, dist_pos.1 ((hr n).trans_le (hwr n))⟩
  let m : ℕ → ℕ := fun n ↦ Nat.find (hm n)
  let U : Ultrafilter ℕ := Ultrafilter.of atTop
  have hU : (U : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  have hr0 : Tendsto r atTop (𝓝 0) :=
    (tendsto_add_atTop_iff_nat (f := fun n : ℕ ↦ dist q p / (n : ℝ)) 2).2
      (tendsto_const_div_atTop_nhds_zero_nat _)
  have hmtop : ∀ M, ∀ᶠ n in U, M < m n := by
    intro M
    refine hU ?_
    have hn : ∀ᶠ x in 𝓝 p, ∀ j ∈ Iic M,
        dist (h^[j] x) (h^[j] p) < a / 2 ∧ dist ((h.symm)^[j] x) ((h.symm)^[j] p) < a / 2 := by
      refine (finite_Iic M).eventually_all.2 fun j _ ↦ ?_
      exact (Metric.tendsto_nhds.1 ((continuous_iter h j).tendsto p) _ (half_pos ha)).and
        (Metric.tendsto_nhds.1 ((continuous_iter h.symm j).tendsto p) _ (half_pos ha))
    obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.1 hn
    filter_upwards [hr0.eventually_lt_const hε] with n hn
    by_contra hle
    have hD : ∀ x ∈ D n, dist x p < ε := fun x hx ↦ (mem_closedBall.1 (hDb n hx)).trans_lt hn
    rcases Nat.find_spec (hm n) with h1 | h1 <;> apply h1 <;> intro x hx y hy
    · refine (dist_triangle_right _ _ (h^[m n] p)).trans ?_
      linarith [(hball (hD x hx) (m n) (not_lt.1 hle)).1,
        (hball (hD y hy) (m n) (not_lt.1 hle)).1]
    · refine (dist_triangle_right _ _ ((h.symm)^[m n] p)).trans ?_
      linarith [(hball (hD x hx) (m n) (not_lt.1 hle)).2,
        (hball (hD y hy) (m n) (not_lt.1 hle)).2]
  obtain ⟨f, hf, hbig⟩ : ∃ f : X ≃ₜ X, (f = h ∨ f = h.symm) ∧
      ∀ᶠ n in U, ¬Small (f^[m n]) (D n) a := by
    rcases Ultrafilter.eventually_or.1 (Eventually.of_forall (f := (U : Filter ℕ))
      fun n ↦ Nat.find_spec (hm n)) with h1 | h1
    exacts [⟨h, .inl rfl, h1⟩, ⟨h.symm, .inr rfl, h1⟩]
  have hsmall : ∀ n j, j < m n → Small (f^[j]) (D n) a := by
    intro n j hj
    have := Nat.find_min (hm n) hj
    rw [not_or, not_not, not_not] at this
    rcases hf with rfl | rfl
    exacts [this.1, this.2]
  obtain ⟨L, hL, hLc, h1, h2⟩ := exists_lim U (fun n ↦ f^[m n] '' D n)
    (fun n ↦ (hDc n).image (continuous_iter f _))
    (fun n ↦ (hDcc n).image _ (continuous_iter f _).continuousOn)
  refine ⟨f, hf, L, hL, hLc, ?_, fun j hj ↦ ?_⟩
  · refine lim_big h1 (fun n ↦ (hDcc n).nonempty.image _) (hbig.mono fun n hn ↦ ?_)
    simp only [Small, not_forall, not_le] at hn
    obtain ⟨x, hx, y, hy, hxy⟩ := hn
    exact ⟨_, mem_image_of_mem _ hx, _, mem_image_of_mem _ hy, hxy.le⟩
  · refine lim_small h2 (continuous_iter f.symm j) ((hmtop j).mono fun n hn ↦ ?_)
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    rw [cancel_le f hn.le, cancel_le f hn.le]
    exact hsmall n _ (by omega) x hx y hy

private theorem exists_sys [CompactSpace X] (h : X ≃ₜ X) {a : ℝ} (ha : 0 < a)
    (hexp : Exp h a) {Q : Set X} (hQ : IsCompact Q) (hQc : IsConnected Q) (hQn : Q.Nontrivial) :
    ∃ S : Sys X, S.f = h ∨ S.f = h.symm := by
  classical
  obtain ⟨f, hf, C₀, hC₀⟩ := exists_parent h ha hexp hQ hQc hQn
  have hexpf : Exp f a := by
    rcases hf with rfl | rfl
    exacts [hexp, hexp.symm]
  let r := a / 10
  have hr : 0 < r := by positivity
  have h2r : 2 * r ≤ a := by simp only [r]; linarith
  let U : Ultrafilter ℕ := Ultrafilter.of atTop
  have hU : (U : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  -- the candidates for children
  let K : Set X → Prop := fun D ↦
    IsCompact D ∧ IsConnected D ∧ Big D r ∧ Small id D (2 * r) ∧ Past f a D
  have hgrow : ∀ D, K D → ∃ s, 1 ≤ s ∧ ¬Small (f^[s]) D a := by
    rintro D ⟨h1, h2, h3, h4, h5⟩
    have h0 : Small id D a := fun u hu w hw ↦ (h4 u hu w hw).trans h2r
    obtain ⟨n, hn⟩ := hexpf D h1 h2 (big_nontrivial hr h3)
    rcases n with - | n
    · exact (hn.elim (fun hn ↦ hn h0) fun hn ↦ hn h0).elim
    · exact ⟨n + 1, by omega, hn.resolve_right fun hn ↦ hn (h5 _ (by omega))⟩
  obtain ⟨N, hN⟩ : ∃ N, ∀ D, K D → ∃ s, 1 ≤ s ∧ s ≤ N ∧ ¬Small (f^[s]) D a := by
    by_contra hcon
    push Not at hcon
    choose D hD hs using hcon
    obtain ⟨L, hL, hLc, h1, h2⟩ := exists_lim U D (fun n ↦ (hD n).1) (fun n ↦ (hD n).2.1)
    have hK : K L :=
      ⟨hL, hLc,
        lim_big h1 (fun n ↦ (hD n).2.1.nonempty) (Eventually.of_forall fun n ↦ (hD n).2.2.1),
        lim_small h2 continuous_id (Eventually.of_forall fun n ↦ (hD n).2.2.2.1),
        fun j hj ↦ lim_small h2 (continuous_iter f.symm j)
          (Eventually.of_forall fun n ↦ (hD n).2.2.2.2 j hj)⟩
    obtain ⟨s, hs1, hsL⟩ := hgrow L hK
    exact hsL (lim_small h2 (continuous_iter f s)
      (((eventually_ge_atTop s).filter_mono hU).mono fun n hn ↦ hs n s hs1 hn))
  have hchild : ∀ D, K D → ∃ s, 1 ≤ s ∧ s ≤ N ∧ Parent f a (f^[s] '' D) := by
    intro D hD
    have hg := hgrow D hD
    obtain ⟨s', hs1', hsN', hs'⟩ := hN D hD
    obtain ⟨hs1, hs⟩ := Nat.find_spec hg
    have hsN : Nat.find hg ≤ N := (Nat.find_min' hg ⟨hs1', hs'⟩).trans hsN'
    have hmin : ∀ m < Nat.find hg, ¬(1 ≤ m ∧ ¬Small (f^[m]) D a) := fun m hm ↦ Nat.find_min hg hm
    generalize Nat.find hg = t at hs1 hs hsN hmin
    refine ⟨t, hs1, hsN, hD.1.image (continuous_iter f _),
      hD.2.1.image _ (continuous_iter f _).continuousOn, ?_, fun j hj ↦ ?_⟩
    · have hs2 := hs
      simp only [Small, not_forall, not_le] at hs2
      obtain ⟨x, hx, y, hy, hxy⟩ := hs2
      exact ⟨_, mem_image_of_mem _ hx, _, mem_image_of_mem _ hy, hxy.le⟩
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      rcases lt_trichotomy j t with hlt | rfl | hgt
      · rw [cancel_le f hlt.le, cancel_le f hlt.le]
        have := hmin (t - j) (by omega)
        rw [not_and, not_not] at this
        exact this (by omega) x hx y hy
      · rw [symm_iterate_iterate, symm_iterate_iterate]
        exact (hD.2.2.2.1 x hx y hy).trans h2r
      · rw [cancel_ge f hgt.le, cancel_ge f hgt.le]
        exact hD.2.2.2.2 _ (by omega) x hx y hy
  obtain ⟨B, hB⟩ : ∃ B, ∀ C, Parent f a C → ∀ b, B ≤ b → ∀ u ∈ C, ∀ w ∈ C,
      dist ((f.symm)^[b] u) ((f.symm)^[b] w) < r := by
    by_contra hcon
    push Not at hcon
    choose C hC b hb u hu w hw huw using hcon
    obtain ⟨L, hL, hLc, h1, h2⟩ := exists_lim U (fun n ↦ (f.symm)^[b n] '' C n)
      (fun n ↦ (hC n).1.image (continuous_iter f.symm _))
      (fun n ↦ (hC n).2.1.image _ (continuous_iter f.symm _).continuousOn)
    have hbig : Big L r := lim_big h1 (fun n ↦ (hC n).2.1.nonempty.image _)
      (Eventually.of_forall fun n ↦
        ⟨_, mem_image_of_mem _ (hu n), _, mem_image_of_mem _ (hw n), huw n⟩)
    obtain ⟨s, hs⟩ := hexpf L hL hLc (big_nontrivial hr hbig)
    have hlarge : ∀ᶠ n in U, s + 1 ≤ b n :=
      ((eventually_ge_atTop (s + 1)).filter_mono hU).mono fun n hn ↦ hn.trans (hb n)
    rcases hs with hs | hs
    · refine hs (lim_small h2 (continuous_iter f s) (hlarge.mono fun n hn ↦ ?_))
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      have e : ∀ z, f^[s] ((f.symm)^[b n] z) = (f.symm)^[b n - s] z := fun z ↦
        cancel_le f.symm (by omega) z
      rw [e, e]
      exact (hC n).2.2.2 _ (by omega) x hx y hy
    · refine hs (lim_small h2 (continuous_iter f.symm s) (hlarge.mono fun n hn ↦ ?_))
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      rw [← iterate_add_apply, ← iterate_add_apply]
      exact (hC n).2.2.2 _ (by omega) x hx y hy
  refine ⟨⟨f, r, max N 1, max B 1, Parent f a, hr, le_max_right _ _, le_max_right _ _,
    ⟨C₀, hC₀⟩, fun C hC ↦ hC.2.1.nonempty, fun C hC ↦ hC.1, fun C hC ↦ ?_,
    fun C hC b hb ↦ hB C hC b ((le_max_left _ _).trans hb)⟩, hf⟩
  obtain ⟨hCc, hCcc, ⟨u, hu, v, hv, huv⟩, hCp⟩ := hC
  have hra : r ≤ a := by linarith
  have hpiece : ∀ p ∈ C, ∀ q ∈ C, a ≤ dist q p →
      ∃ D ⊆ C, D ⊆ closedBall p r ∧ D.Nonempty ∧ K D := by
    intro p hp q hq hpq
    obtain ⟨D, hDC, hDb, hD1, hD2, hpD, z, hzD, hz⟩ :=
      small_cont hCc hCcc hp hq hr (hra.trans hpq)
    refine ⟨D, hDC, hDb, ⟨p, hpD⟩, hD1, hD2, ⟨z, hzD, p, hpD, hz⟩, fun x hx y hy ↦ ?_,
      fun j hj x hx y hy ↦ hCp j hj x (hDC hx) y (hDC hy)⟩
    have h1 := mem_closedBall.1 (hDb hx)
    have h2 := mem_closedBall.1 (hDb hy)
    exact (dist_triangle_right x y p).trans (by linarith)
  obtain ⟨D₀, hD₀C, hD₀b, hD₀n, hD₀⟩ := hpiece u hu v hv (by rwa [dist_comm])
  obtain ⟨D₁, hD₁C, hD₁b, hD₁n, hD₁⟩ := hpiece v hv u hu huv
  obtain ⟨s₀, hs₀, hs₀N, hp₀⟩ := hchild D₀ hD₀
  obtain ⟨s₁, hs₁, hs₁N, hp₁⟩ := hchild D₁ hD₁
  refine ⟨fun i ↦ bif i then D₁ else D₀, fun i ↦ bif i then s₁ else s₀, fun i ↦ ?_,
    fun x hx y hy ↦ ?_⟩
  · cases i
    exacts [⟨hD₀.1.isClosed, hD₀n, hD₀C, hs₀, hs₀N.trans (le_max_left _ _), hp₀⟩,
      ⟨hD₁.1.isClosed, hD₁n, hD₁C, hs₁, hs₁N.trans (le_max_left _ _), hp₁⟩]
  · have h1 := mem_closedBall.1 (hD₀b hx)
    have h2 := mem_closedBall.1 (hD₁b hy)
    have h3 := dist_triangle4 u x y v
    rw [dist_comm u x] at h3
    have h4 : a = 10 * r := by simp only [r]; ring
    linarith

/-! ### The tree of a splitting system -/

namespace Sys

private abbrev State (S : Sys X) : Type := {C : Set X // S.P C} × ℕ

/-- The initial points whose orbits pass through the node. -/
private def A (S : Sys X) (z : S.State) : Set X := (S.f)^[z.2] ⁻¹' z.1.val

private noncomputable def D (S : Sys X) (z : S.State) : Bool → Set X :=
  (S.split z.1.val z.1.property).choose

private noncomputable def s (S : Sys X) (z : S.State) : Bool → ℕ :=
  (S.split z.1.val z.1.property).choose_spec.choose

private theorem spec (S : Sys X) (z : S.State) :
    (∀ i, IsClosed (S.D z i) ∧ (S.D z i).Nonempty ∧ S.D z i ⊆ z.1.val ∧ 1 ≤ S.s z i ∧
      S.s z i ≤ S.N ∧ S.P ((S.f)^[S.s z i] '' S.D z i)) ∧
    ∀ u ∈ S.D z false, ∀ w ∈ S.D z true, 8 * S.r ≤ dist u w :=
  (S.split z.1.val z.1.property).choose_spec.choose_spec

private noncomputable def next (S : Sys X) (z : S.State) (i : Bool) : S.State :=
  (⟨(S.f)^[S.s z i] '' S.D z i, ((S.spec z).1 i).2.2.2.2.2⟩, z.2 + S.s z i)

private theorem A_next (S : Sys X) (z : S.State) (i : Bool) :
    S.A (S.next z i) = (S.f)^[z.2] ⁻¹' S.D z i := by
  ext x
  change (S.f)^[z.2 + S.s z i] x ∈ (S.f)^[S.s z i] '' S.D z i ↔ (S.f)^[z.2] x ∈ S.D z i
  rw [Nat.add_comm, iterate_add_apply]
  exact (S.f.injective.iterate _).mem_set_image

private theorem A_next_subset (S : Sys X) (z : S.State) (i : Bool) : S.A (S.next z i) ⊆ S.A z := by
  rw [A_next]
  exact preimage_mono ((S.spec z).1 i).2.2.1

private theorem time_next (S : Sys X) (z : S.State) (i : Bool) :
    z.2 + 1 ≤ (S.next z i).2 ∧ (S.next z i).2 ≤ z.2 + S.N :=
  ⟨Nat.add_le_add_left ((S.spec z).1 i).2.2.2.1 _,
    Nat.add_le_add_left ((S.spec z).1 i).2.2.2.2.1 _⟩

private theorem exists_point [CompactSpace X] (S : Sys X) (st : ℕ → S.State)
    (h : ∀ j, S.A (st (j + 1)) ⊆ S.A (st j)) : ∃ x, ∀ j, x ∈ S.A (st j) := by
  have hcl : ∀ j, IsClosed (S.A (st j)) := fun j ↦
    (S.cpt _ (st j).1.property).isClosed.preimage (continuous_iter S.f _)
  have hne : ∀ j, (S.A (st j)).Nonempty := fun j ↦
    (S.ne _ (st j).1.property).preimage (S.f.surjective.iterate _)
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun j ↦ S.A (st j)) h hne (hcl 0).isCompact hcl
  exact ⟨x, mem_iInter.1 hx⟩

end Sys

/-! ### Limit sets -/

private def Om (f : X → X) (x : X) : Set X := ⋂ n : ℕ, closure (range fun m ↦ f^[m + n] x)

private theorem om_spec [CompactSpace X] (f : X ≃ₜ X) (x : X) :
    IsClosed (Om f x) ∧ (Om f x).Nonempty ∧ f '' Om f x = Om f x ∧
      ∀ K : Set X, IsClosed K → (∀ m, f^[m] x ∈ K) → Om f x ⊆ K := by
  let T : ℕ → Set X := fun n ↦ closure (range fun m ↦ f^[m + n] x)
  have hT : Antitone T := by
    intro n n' hnn
    refine closure_mono (range_subset_iff.2 fun m ↦ ⟨m + (n' - n), ?_⟩)
    change f^[m + (n' - n) + n] x = f^[m + n'] x
    rw [show m + (n' - n) + n = m + n' by omega]
  have hcl : ∀ n, IsClosed (T n) := fun _ ↦ isClosed_closure
  refine ⟨isClosed_iInter hcl, ?_, ?_, fun K hK h ↦ ?_⟩
  · exact IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T
      (fun n ↦ hT n.le_succ) (fun n ↦ (range_nonempty _).closure) (hcl 0).isCompact hcl
  · have himg : ∀ n, f '' T n = T (n + 1) := by
      intro n
      simp only [T]
      rw [f.image_closure, ← range_comp]
      congr 2
      funext m
      exact (iterate_succ_apply' f (m + n) x).symm
    change f '' (⋂ n, T n) = ⋂ n, T n
    rw [image_iInter f.bijective]
    simp_rw [himg]
    exact hT.iInter_nat_add 1
  · exact (iInter_subset _ 0).trans (closure_minimal (range_subset_iff.2 fun m ↦ h _) hK)

/-! ### A limit set without periodic points -/

private theorem exists_aperiodic [CompactSpace X] (S : Sys X) :
    ∃ W : Set X, IsClosed W ∧ W.Nonempty ∧ S.f '' W = W ∧
      ∀ y ∈ W, ∀ p, 1 ≤ p → (S.f)^[p] y ≠ y := by
  classical
  obtain ⟨C₀, hC₀⟩ := S.ex
  let κ : ℕ → ℕ := fun j ↦ multiplicity 2 j + 1
  let ch : ℕ → S.State → Bool := fun j z ↦
    if ∀ u ∈ S.D z false, ∀ v ∈ (S.f.symm)^[κ j * S.B] '' z.1.val, S.r ≤ dist u v then false
    else true
  have hch : ∀ j z, ∀ u ∈ S.D z (ch j z), ∀ y ∈ z.1.val,
      S.r ≤ dist u ((S.f.symm)^[κ j * S.B] y) := by
    intro j z u hu y hy
    by_cases h : ∀ u ∈ S.D z false, ∀ v ∈ (S.f.symm)^[κ j * S.B] '' z.1.val, S.r ≤ dist u v
    · have he : ch j z = false := ite_eq_left h
      rw [he] at hu
      exact h u hu _ (mem_image_of_mem _ hy)
    · have he : ch j z = true := ite_eq_right h
      rw [he] at hu
      push Not at h
      obtain ⟨u', hu', _, ⟨y', hy', rfl⟩, h'⟩ := h
      by_contra hlt
      have hP : dist ((S.f.symm)^[κ j * S.B] y') ((S.f.symm)^[κ j * S.B] y) < S.r :=
        S.past _ z.1.property _ (Nat.le_mul_of_pos_left _ (Nat.succ_pos _)) _ hy' _ hy
      have hsep := (S.spec z).2 u' hu' u hu
      have h4 := dist_triangle4 u' ((S.f.symm)^[κ j * S.B] y') ((S.f.symm)^[κ j * S.B] y) u
      rw [dist_comm ((S.f.symm)^[κ j * S.B] y) u] at h4
      linarith [not_le.1 hlt, S.rpos]
  let st : ℕ → S.State := fun j ↦
    Nat.rec (motive := fun _ ↦ S.State) (⟨C₀, hC₀⟩, 0) (fun j z ↦ S.next z (ch j z)) j
  have hst : ∀ j, st (j + 1) = S.next (st j) (ch j (st j)) := fun _ ↦ rfl
  obtain ⟨x, hx⟩ := S.exists_point st fun j ↦ by rw [hst]; exact S.A_next_subset _ _
  let t : ℕ → ℕ := fun j ↦ (st j).2
  have ht0 : t 0 = 0 := rfl
  have htge : ∀ j, j ≤ t j := by
    intro j
    induction j with
    | zero => exact Nat.zero_le _
    | succ j ih => exact (Nat.succ_le_succ ih).trans (S.time_next (st j) (ch j (st j))).1
  have htstep : ∀ j, t j ≤ t (j + 1) ∧ t (j + 1) ≤ t j + S.N := fun j ↦
    ⟨(Nat.le_succ _).trans (S.time_next (st j) (ch j (st j))).1,
      (S.time_next (st j) (ch j (st j))).2⟩
  have hmono : Monotone t := monotone_nat_of_le_succ fun j ↦ (htstep j).1
  have htlin : ∀ j i, t (j + i) ≤ t j + i * S.N := by
    intro j i
    induction i with
    | zero => simp
    | succ i ih =>
      rw [Nat.succ_mul, ← add_assoc j]
      exact (htstep (j + i)).2.trans (by omega)
  have hfar : ∀ j, S.r ≤ dist ((S.f)^[t j] x) ((S.f.symm)^[κ j * S.B] ((S.f)^[t j] x)) := by
    intro j
    have h1 := hx (j + 1)
    rw [hst, S.A_next] at h1
    exact hch j (st j) _ h1 _ (hx j)
  refine ⟨Om S.f x, (om_spec S.f x).1, (om_spec S.f x).2.1, (om_spec S.f x).2.2.1,
    fun y hy p hp hper ↦ ?_⟩
  let M := S.N + 2 ^ (p + 1) * S.N
  let Z : Set X := ⋃ e ∈ Finset.range (M + 1),
    {z | S.r ≤ dist ((S.f)^[e] z) ((S.f.symm)^[p * S.B] ((S.f)^[e] z))}
  have hZ : IsClosed Z := isClosed_biUnion_finset fun e _ ↦
    isClosed_le continuous_const ((continuous_iter S.f e).dist
      ((continuous_iter S.f.symm _).comp (continuous_iter S.f e)))
  have horb : ∀ n, (S.f)^[n] x ∈ Z := by
    intro n
    have hex : ∃ j, n ≤ t j := ⟨n, htge n⟩
    let j₀ := Nat.find hex
    have hj₀ : n ≤ t j₀ := Nat.find_spec hex
    have hj₀' : t j₀ ≤ n + S.N := by
      rcases Nat.eq_zero_or_eq_succ_pred j₀ with h | h
      · rw [h, ht0]; exact Nat.zero_le _
      · have h1 := Nat.find_min hex (show j₀.pred < j₀ by omega)
        rw [h]
        exact (htstep _).2.trans (by omega)
    let j := 2 ^ (p - 1) * (2 * (j₀ / 2 ^ p + 1) + 1)
    have h2p : 2 ^ p = 2 ^ (p - 1) * 2 := by
      rw [← pow_succ, Nat.sub_add_cancel hp]
    have hj : j = 2 ^ p * (j₀ / 2 ^ p) + 2 ^ p + 2 ^ (p - 1) := by
      simp only [j]
      rw [h2p]
      ring
    have hdm := Nat.div_add_mod j₀ (2 ^ p)
    have hmod := Nat.mod_lt j₀ (show 0 < 2 ^ p by positivity)
    have hpow : 0 < 2 ^ (p - 1) := by positivity
    have hjge : j₀ ≤ j := by omega
    have hjle : j - j₀ ≤ 2 ^ (p + 1) := by
      rw [pow_succ]
      omega
    have hκ : κ j = p := by
      simp only [κ, j]
      rw [Nat.multiplicity_mul hpow.ne' (by omega), Nat.multiplicity_prime_pow,
        multiplicity_eq_zero_of_not_dvd (by omega)]
      omega
    have htj : n ≤ t j := hj₀.trans (hmono hjge)
    have htj' : t j ≤ n + M := by
      have h1 := htlin j₀ (j - j₀)
      rw [Nat.add_sub_cancel' hjge] at h1
      have h2 := Nat.mul_le_mul_right S.N hjle
      omega
    refine mem_iUnion₂.2 ⟨t j - n, Finset.mem_range.2 (by omega), ?_⟩
    change S.r ≤ dist _ _
    rw [← iterate_add_apply, Nat.sub_add_cancel htj, ← hκ]
    exact hfar j
  obtain ⟨e, -, he⟩ := mem_iUnion₂.1 ((om_spec S.f x).2.2.2 Z hZ horb hy)
  have hz : (S.f)^[p * S.B] ((S.f)^[e] y) = (S.f)^[e] y :=
    (IsPeriodicPt.apply_iterate (show IsPeriodicPt S.f p y from hper) e).mul_const S.B
  have hz' : (S.f.symm)^[p * S.B] ((S.f)^[e] y) = (S.f)^[e] y := by
    conv_lhs => rw [← hz]
    rw [symm_iterate_iterate]
  change S.r ≤ dist _ _ at he
  rw [hz', dist_self] at he
  exact he.not_gt S.rpos

/-! ### A minimal system has no splitting system -/

private theorem not_minimal [CompactSpace X] (S : Sys X)
    (hmin : ∀ K : Set X, IsClosed K → K.Nonempty → S.f '' K = K → K = univ) : False := by
  classical
  obtain ⟨C₀, hC₀⟩ := S.ex
  obtain ⟨z₀, -⟩ := S.ne _ hC₀
  let q := 4 * S.N
  have hN := S.Npos
  have hq : q * S.N + 1 < 2 ^ q := by
    have h1 : 2 * S.N < 2 ^ (2 * S.N) := Nat.lt_two_pow_self
    have h2 : 2 ^ q = 2 ^ (2 * S.N) * 2 ^ (2 * S.N) := by
      rw [← pow_add]
      congr 1
      omega
    have h3 := Nat.mul_le_mul (Nat.succ_le_of_lt h1) (Nat.succ_le_of_lt h1)
    rw [← h2] at h3
    refine lt_of_lt_of_le ?_ h3
    simp only [q]
    nlinarith
  obtain ⟨W, hWo, hz₀, hW⟩ : ∃ W : Set X, IsOpen W ∧ z₀ ∈ W ∧ ∀ u ∈ W, ∀ v ∈ W,
      ∀ e ≤ q * S.N, dist ((S.f)^[e] u) ((S.f)^[e] v) < 8 * S.r ∧
        dist ((S.f.symm)^[e] u) ((S.f.symm)^[e] v) < 8 * S.r := by
    have h4 : 0 < 4 * S.r := mul_pos four_pos S.rpos
    have hn : ∀ᶠ u in 𝓝 z₀, ∀ e ∈ Iic (q * S.N),
        dist ((S.f)^[e] u) ((S.f)^[e] z₀) < 4 * S.r ∧
          dist ((S.f.symm)^[e] u) ((S.f.symm)^[e] z₀) < 4 * S.r := by
      refine (finite_Iic _).eventually_all.2 fun e _ ↦ ?_
      exact (Metric.tendsto_nhds.1 ((continuous_iter S.f e).tendsto z₀) _ h4).and
        (Metric.tendsto_nhds.1 ((continuous_iter S.f.symm e).tendsto z₀) _ h4)
    obtain ⟨W, hW, hWo, hz⟩ := _root_.eventually_nhds_iff.1 hn
    refine ⟨W, hWo, hz, fun u hu v hv e he ↦ ⟨?_, ?_⟩⟩
    · refine (dist_triangle_right _ _ ((S.f)^[e] z₀)).trans_lt ?_
      linarith [(hW u hu e he).1, (hW v hv e he).1]
    · refine (dist_triangle_right _ _ ((S.f.symm)^[e] z₀)).trans_lt ?_
      linarith [(hW u hu e he).2, (hW v hv e he).2]
  let run : List Bool → S.State → S.State := fun w z ↦ w.foldl S.next z
  have hrun : ∀ (w : List Bool) (z : S.State), S.A (run w z) ⊆ S.A z ∧
      z.2 + w.length ≤ (run w z).2 ∧ (run w z).2 ≤ z.2 + w.length * S.N := by
    intro w
    induction w with
    | nil => exact fun z ↦ ⟨subset_rfl, by simp [run], by simp [run]⟩
    | cons i w ih =>
      intro z
      obtain ⟨h1, h2, h3⟩ := ih (S.next z i)
      obtain ⟨h4, h5⟩ := S.time_next z i
      change S.A (run w (S.next z i)) ⊆ _ ∧ z.2 + _ ≤ (run w (S.next z i)).2 ∧
        (run w (S.next z i)).2 ≤ _
      refine ⟨h1.trans (S.A_next_subset z i), ?_, ?_⟩
      · rw [List.length_cons]
        omega
      · rw [List.length_cons, Nat.succ_mul]
        omega
  have hsep : ∀ (w w' : List Bool), w.length = w'.length → w ≠ w' → ∀ (z : S.State),
      ∀ x ∈ S.A (run w z), ∀ x' ∈ S.A (run w' z),
      ∃ u, z.2 ≤ u ∧ u < z.2 + w.length * S.N ∧ 8 * S.r ≤ dist ((S.f)^[u] x) ((S.f)^[u] x') := by
    intro w
    induction w with
    | nil =>
      intro w' hl hne
      exact (hne (List.length_eq_zero_iff.1 hl.symm).symm).elim
    | cons i w ih =>
      intro w' hl hne z x hx x' hx'
      rcases w' with - | ⟨i', w'⟩
      · simp at hl
      have hx1 : x ∈ S.A (run w (S.next z i)) := hx
      have hx2 : x' ∈ S.A (run w' (S.next z i')) := hx'
      rw [List.length_cons, Nat.succ_mul]
      by_cases hi : i = i'
      · subst hi
        obtain ⟨u, h1, h2, h3⟩ := ih w' (by simpa using hl) (fun h ↦ hne (h ▸ rfl))
          (S.next z i) x hx1 x' hx2
        obtain ⟨h4, h5⟩ := S.time_next z i
        exact ⟨u, by omega, by omega, h3⟩
      · have h1 := (hrun w _).1 hx1
        have h2 := (hrun w' _).1 hx2
        rw [S.A_next] at h1 h2
        refine ⟨z.2, le_rfl, by omega, ?_⟩
        cases i <;> cases i'
        · exact (hi rfl).elim
        · exact (S.spec z).2 _ h1 _ h2
        · rw [dist_comm]
          exact (S.spec z).2 _ h2 _ h1
        · exact (hi rfl).elim
  have hblock : ∀ z : S.State, ∃ w : List Bool, w.length = q ∧
      ∀ x ∈ S.A (run w z), ∀ v, z.2 ≤ v → v ≤ z.2 + q * S.N → (S.f)^[v] x ∉ W := by
    intro z
    by_contra hcon
    push Not at hcon
    choose x hx v hv1 hv2 hv using fun c : Fin q → Bool ↦ hcon (List.ofFn c) List.length_ofFn
    obtain ⟨c, c', hne, he⟩ := Fintype.exists_ne_map_eq_of_card_lt
      (fun c : Fin q → Bool ↦ (⟨v c - z.2, by have := hv2 c; omega⟩ : Fin (q * S.N + 1)))
      (by simpa using hq)
    have hvv : v c = v c' := by
      have h1 := Fin.ext_iff.1 he
      have h2 := hv1 c
      have h3 := hv1 c'
      simp only at h1
      omega
    obtain ⟨u, hu1, hu2, hu⟩ := hsep (List.ofFn c) (List.ofFn c') (by simp)
      (fun h ↦ hne (List.ofFn_injective h)) z _ (hx c) _ (hx c')
    rw [List.length_ofFn] at hu2
    have h1 := hv c
    have h2 := hv c'
    rw [← hvv] at h2
    have h3 := hv1 c
    have h4 := hv2 c
    rcases le_total (v c) u with h | h
    · have := (hW _ h1 _ h2 (u - v c) (by omega)).1
      rw [← iterate_add_apply, ← iterate_add_apply, Nat.sub_add_cancel h] at this
      exact this.not_ge hu
    · have := (hW _ h1 _ h2 (v c - u) (by omega)).2
      rw [cancel_le S.f (Nat.sub_le _ _), cancel_le S.f (Nat.sub_le _ _),
        Nat.sub_sub_self h] at this
      exact this.not_ge hu
  choose w hwl hw using hblock
  let st : ℕ → S.State := fun j ↦
    Nat.rec (motive := fun _ ↦ S.State) (⟨C₀, hC₀⟩, 0) (fun _ z ↦ run (w z) z) j
  have hst : ∀ j, st (j + 1) = run (w (st j)) (st j) := fun _ ↦ rfl
  obtain ⟨x, hx⟩ := S.exists_point st fun j ↦ by rw [hst]; exact (hrun _ _).1
  have htime : ∀ j, (st j).2 + q ≤ (st (j + 1)).2 ∧ (st (j + 1)).2 ≤ (st j).2 + q * S.N := by
    intro j
    have := (hrun (w (st j)) (st j)).2
    rwa [hwl] at this
  have htge : ∀ j, j ≤ (st j).2 := by
    intro j
    induction j with
    | zero => exact Nat.zero_le _
    | succ j ih =>
      have := (htime j).1
      omega
  have havoid : ∀ n, (S.f)^[n] x ∈ Wᶜ := by
    intro n
    have hex : ∃ j, n < (st (j + 1)).2 := ⟨n, htge (n + 1)⟩
    let j := Nat.find hex
    have hj : n < (st (j + 1)).2 := Nat.find_spec hex
    have hj' : (st j).2 ≤ n := by
      rcases Nat.eq_zero_or_eq_succ_pred j with h | h
      · rw [h]; exact Nat.zero_le _
      · have h1 := Nat.find_min hex (show j.pred < j by omega)
        rw [h]
        exact not_lt.1 h1
    have h1 := hx (j + 1)
    rw [hst] at h1
    exact hw (st j) x h1 n hj' (hj.le.trans (htime j).2)
  have h := om_spec S.f x
  have h1 := hmin _ h.1 h.2.1 h.2.2.1
  exact h.2.2.2 _ hWo.isClosed_compl havoid (h1.ge (mem_univ z₀)) hz₀

/-! ### The theorem -/

private theorem coveringDimLe_zero [CompactSpace X] [TotallyDisconnectedSpace X] :
    CoveringDimLe 0 X := by
  classical
  intro k U hU hcov
  have hx : ∀ x : X, ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ ∃ i, V ⊆ U i := fun x ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov.ge (mem_univ x))
    obtain ⟨V, hV, hxV, hVU⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hi (hU i)
    exact ⟨V, hV, hxV, i, hVU⟩
  choose V hV hxV hVU using hx
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V (fun x ↦ (hV x).isOpen)
    fun x _ ↦ mem_iUnion.2 ⟨x, hxV x⟩
  let e := t.equivFin.symm
  let W : Fin t.card → Set X := fun j ↦ V (e j) \ ⋃ l ∈ Finset.Iio j, V (e l)
  refine ⟨t.card, W, fun j ↦ ⟨?_, ?_⟩, ?_, fun x ↦ ?_⟩
  · exact (hV _).isOpen.sdiff (isClosed_biUnion_finset fun l _ ↦ (hV _).isClosed)
  · obtain ⟨i, hi⟩ := hVU (e j)
    exact ⟨i, sdiff_subset.trans hi⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    have hex : (Finset.univ.filter fun j ↦ x ∈ V (e j)).Nonempty := by
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht (mem_univ x))
      exact ⟨e.symm ⟨y, hy⟩, by simpa using hxy⟩
    refine mem_iUnion.2 ⟨(Finset.univ.filter fun j ↦ x ∈ V (e j)).min' hex,
      (Finset.mem_filter.1 (Finset.min'_mem _ hex)).2, fun h ↦ ?_⟩
    obtain ⟨l, hl, hxl⟩ := mem_iUnion₂.1 h
    exact (Finset.mem_Iio.1 hl).not_ge
      (Finset.min'_le (Finset.univ.filter fun j ↦ x ∈ V (e j)) l (by simpa using hxl))
  · refine (ncard_le_one (toFinite _)).2 fun j hj l hl ↦ ?_
    rcases lt_trichotomy j l with h | h | h
    · exact (hl.2 (mem_iUnion₂.2 ⟨j, Finset.mem_Iio.2 h, hj.1⟩)).elim
    · exact h
    · exact (hj.2 (mem_iUnion₂.2 ⟨l, Finset.mem_Iio.2 h, hl.1⟩)).elim

private theorem image_eq_of (h k : X ≃ₜ X) (hk : k = h ∨ k = h.symm) (K : Set X) :
    k '' K = K ↔ h '' K = K := by
  rcases hk with rfl | rfl
  · exact Iff.rfl
  · constructor
    · intro e
      conv_lhs => rw [← e]
      rw [image_image]
      simp
    · intro e
      conv_lhs => rw [← e]
      rw [image_image]
      simp

/-- Kato's Question 3.6 has a positive answer: a continuum-wise expansive homeomorphism of a
positive-dimensional compact metric space has a minimal set homeomorphic to the Cantor set. -/
theorem proved : KatoContinuumWiseExpansiveCantorMinimalSet := by
  intro X _ h _ hdim hcw
  obtain ⟨c, hc, hcw⟩ := hcw
  have ha : 0 < c / 2 := half_pos hc
  have hexp : Exp h (c / 2) := by
    intro A h1 h2 h3
    obtain ⟨n, hn⟩ := hcw A h1 h2 h3
    have key : ∀ φ : X → X, c ≤ diam (φ '' A) → ¬Small φ A (c / 2) := by
      intro φ hle hs
      have : diam (φ '' A) ≤ c / 2 := by
        refine diam_le_of_forall_dist_le ha.le ?_
        rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
        exact hs x hx y hy
      linarith
    exact ⟨n, hn.imp (key _) (key _)⟩
  obtain ⟨Q, hQ, hQc, hQn⟩ : ∃ Q : Set X, IsCompact Q ∧ IsConnected Q ∧ Q.Nontrivial := by
    by_contra hcon
    have : TotallyDisconnectedSpace X := by
      refine totallyDisconnectedSpace_iff_connectedComponent_subsingleton.2 fun x ↦ ?_
      by_contra hx
      exact hcon ⟨_, isClosed_connectedComponent.isCompact, isConnected_connectedComponent,
        not_subsingleton_iff.1 hx⟩
    exact hdim coveringDimLe_zero
  obtain ⟨S, hS⟩ := exists_sys h ha hexp hQ hQc hQn
  obtain ⟨W, hW, hWn, hWi, hWp⟩ := exists_aperiodic S
  -- a minimal set inside the aperiodic set
  obtain ⟨M, hMW, hMin⟩ := zorn_superset_nonempty
    {K : Set X | IsClosed K ∧ K.Nonempty ∧ h '' K = K} (fun c' hc' hch hne ↦ by
      have : Nonempty c' := hne.to_subtype
      refine ⟨⋂₀ c', ⟨isClosed_sInter fun K hK ↦ (hc' hK).1, ?_, ?_⟩,
        fun K hK ↦ sInter_subset_of_mem hK⟩
      · refine IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed ?_
          (fun K hK ↦ (hc' hK).2.1) (fun K hK ↦ (hc' hK).1.isCompact) fun K hK ↦ (hc' hK).1
        intro K hK L hL
        rcases hch.total hK hL with hKL | hLK
        exacts [⟨K, hK, subset_rfl, hKL⟩, ⟨L, hL, hLK, subset_rfl⟩]
      · rw [sInter_eq_iInter, image_iInter h.bijective]
        exact iInter_congr fun K ↦ (hc' K.property).2.2)
    W ⟨hW, hWn, (image_eq_of h S.f hS W).1 hWi⟩
  obtain ⟨hMc, hMn, hMi⟩ := hMin.prop
  have hmin : ∀ K : Set X, IsClosed K → K.Nonempty → K ⊆ M → h '' K = K → K = M :=
    fun K h1 h2 h3 h4 ↦ h3.antisymm (hMin.le_of_le ⟨h1, h2, h4⟩ h3)
  refine ⟨M, ⟨hMc, hMn, hMi, hmin⟩, ?_⟩
  have : CompactSpace M := isCompact_iff_compactSpace.1 hMc.isCompact
  let g : M ≃ₜ M := (h.image M).trans (Homeomorph.setCongr hMi)
  have hsc : Semiconj (Subtype.val : M → X) g h := fun _ ↦ rfl
  have hsc' : Semiconj (Subtype.val : M → X) g.symm h.symm := fun y ↦ by
    apply h.injective
    rw [h.apply_symm_apply, ← hsc, g.apply_symm_apply]
  have hgmin : ∀ K : Set M, IsClosed K → K.Nonempty → g '' K = K → K = univ := by
    intro K h1 h2 h3
    have h4 : h '' (Subtype.val '' K) = Subtype.val '' K := by
      conv_rhs => rw [← h3]
      rw [image_image, image_image]
      rfl
    have h5 := hmin _ (hMc.isClosedEmbedding_subtypeVal.isClosedMap K h1) (h2.image _)
      (Subtype.coe_image_subset M K) h4
    exact eq_univ_of_forall fun y ↦
      Subtype.val_injective.mem_set_image.1 (h5.ge y.property)
  have hgexp : Exp g (c / 2) := by
    intro A h1 h2 h3
    obtain ⟨n, hn⟩ := hexp (Subtype.val '' A) (h1.image continuous_subtypeVal)
      (h2.image _ continuous_subtypeVal.continuousOn)
      (h3.image_of_injOn Subtype.val_injective.injOn)
    have key : ∀ (φ : M → M) (ψ : X → X), Semiconj (Subtype.val : M → X) φ ψ →
        ¬Small ψ (Subtype.val '' A) (c / 2) → ¬Small φ A (c / 2) := by
      intro φ ψ hs hns hsm
      refine hns ?_
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      rw [← hs.eq, ← hs.eq]
      exact hsm x hx y hy
    exact ⟨n, hn.imp (key _ _ (hsc.iterate_right n)) (key _ _ (hsc'.iterate_right n))⟩
  have htd : TotallyDisconnectedSpace M := by
    refine totallyDisconnectedSpace_iff_connectedComponent_subsingleton.2 fun x ↦ ?_
    by_contra hx
    obtain ⟨S', hS'⟩ := exists_sys g ha hgexp
      (isClosed_connectedComponent (x := x)).isCompact isConnected_connectedComponent
      (not_subsingleton_iff.1 hx)
    exact not_minimal S' fun K h1 h2 h3 ↦ hgmin K h1 h2 ((image_eq_of g S'.f hS' K).1 h3)
  have hnoiso : ¬HasIsolatedPoint M := by
    rintro ⟨y, hy⟩
    have ho := om_spec g y
    have h1 := hgmin _ ho.1 ho.2.1 ho.2.2.1
    have h2 : y ∈ closure (range fun m ↦ g^[m + 1] y) :=
      mem_iInter.1 (h1.ge (mem_univ y)) 1
    obtain ⟨_, h3, m, rfl⟩ := mem_closure_iff.1 h2 _ hy rfl
    have h4 : h^[m + 1] y.val = y.val := by
      rw [← (hsc.iterate_right (m + 1)).eq]
      exact congrArg Subtype.val h3
    have h5 : (S.f)^[m + 1] y.val = y.val := by
      rcases hS with e | e
      · rw [e]; exact h4
      · rw [e]
        conv_lhs => rw [← h4]
        rw [symm_iterate_iterate]
    exact hWp _ (hMW y.property) _ (by omega) h5
  have : Nonempty M := hMn.to_subtype
  exact TopologyByExample.Characterisations.brouwer_cantorSet hnoiso (not_isEmpty_iff.2 this)

end TopologyByExample.OpenProblems.Resolved.TbeOp0919
