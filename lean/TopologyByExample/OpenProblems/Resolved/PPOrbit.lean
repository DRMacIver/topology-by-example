/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PPTower
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2

/-!
# Locating a point of the Dieudonné completion

We use the quasi-Roelcke uniformity of Banakh and Ravsky, as formalized
by Lucas Wiman for the first countable case. Countably many of its
entourages now detect membership in a double coset HxH. Indeed,
if Vₙ x meets y Vₙ at every stage, a cluster argument yields hx = yk
with h and k in H. Testing these entourages by continuous pseudometrics
shows that each point of the completion belongs to the closure of some
double coset. The extension and metric tests are due to Deklan Webster
in the proof of TBE-OP-3567.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.OpenProblems.Solutions.TbeOp3567
open TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

namespace TopologyByExample.OpenProblems.Resolved.PPCompletion

variable {G M : Type} [TopologicalSpace G] [TopologicalSpace M] {e : G → M}

/-- A completion point can be approximated by original points with
prescribed values of any countable collection of continuous functions. -/
private theorem fiber (he : IsDieudonneCompletion G M e) (m : M)
    (f : ℕ → M → ℝ) (hf : ∀ n, Continuous (f n)) :
    m ∈ closure (e '' {x | ∀ n, f n (e x) = f n m}) := by
  have := he.1
  refine mem_closure_iff.mpr ?_
  intro U hU hm
  obtain ⟨s, hs, hs0, hs1⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen m U hU hm
  let := metrizableSpaceMetric (ℕ → ℝ)
  let F (y : M) : (ℕ → ℝ) × unitInterval := (fun n ↦ f n y, s y)
  have hF : Continuous F := (continuous_pi fun n ↦ hf n).prodMk hs
  have hx : ∃ x, F (e x) = F m := by
    by_contra! hn
    let d (y : M) := dist (F y) (F m)
    have hd : Continuous d := hF.dist continuous_const
    have hd' : Continuous (fun x ↦ (d (e x))⁻¹) :=
      (hd.comp he.2.2.1.continuous).inv₀ fun x ↦ dist_ne_zero.mpr (hn x)
    obtain ⟨a, ha, heq⟩ := extend_complete he hd'
    have hh : (fun y ↦ a y * d y) = (fun _ ↦ (1 : ℝ)) := by
      apply (show DenseRange e from he.2.2.2.1).equalizer (ha.mul hd) continuous_const
      funext x
      exact (congrArg (· * d (e x)) (heq x)).trans
        (inv_mul_cancel₀ (dist_ne_zero.mpr (hn x)))
    simpa [d] using congrFun hh m
  obtain ⟨x, hx⟩ := hx
  refine ⟨e x, ?_, x, fun n ↦ congrArg (fun p ↦ p.1 n) hx, rfl⟩
  by_contra h
  have h0 : s (e x) = 0 := (congrArg Prod.snd hx).trans hs0
  exact zero_ne_one (h0.symm.trans (hs1 h))

variable [Group G] [ContinuousMul G]

private theorem test (he : IsDieudonneCompletion G M e) (m : M)
    {V : Set G} (hv : V ∈ 𝓝 (1 : G)) :
    ∃ f : M → ℝ, Continuous f ∧ ∀ x y, f (e x) = f m → f (e y) = f m →
      ∃ a ∈ V, ∃ b ∈ V, a * x = y * b := by
  have hg : IsParatopologicalGroup G := continuous_mul
  let u := Solutions.ParatopologicalSubmetrizable.uniformSpace hg
  have hv' : quasiRoelcke V ∈ @uniformity G u := mem_lift' hv
  obtain ⟨Z, _, j, hj, ε, hε, h⟩ := @exists_metric_test G u _ hv'
  have hj' : Continuous j :=
    continuous_iff_le_induced.mpr ((le_uniformSpace_toTopologicalSpace hg).trans
      (continuous_iff_le_induced.mp hj))
  obtain ⟨d, hc, hz, hs, ht, hd⟩ := he.2.2.2.2 (fun a b ↦ dist (j a) (j b))
    ((hj'.comp continuous_fst).dist (hj'.comp continuous_snd)) (fun _ ↦ dist_self _)
    (fun _ _ ↦ dist_comm _ _) (fun _ _ _ ↦ dist_triangle _ _ _)
  refine ⟨fun y ↦ d y m, hc.comp (continuous_id.prodMk continuous_const), ?_⟩
  intro x y hx hy
  refine (h x y ?_).1
  rw [← hd]
  refine lt_of_le_of_lt (ht _ m _) ?_
  change d (e x) m = d m m at hx
  change d (e y) m = d m m at hy
  rw [hx, hs m (e y), hy, hz, zero_add]
  exact hε

private theorem double_coset (A : Tower G) (x y : G)
    (ht : ∀ n, ∃ a ∈ A.V n, ∃ b ∈ A.V n, a * x = y * b) :
    ∃ h k : A.H, h.val * x * k.val = y := by
  let f (a : G) := y⁻¹ * (a * x)
  have hf : Continuous f := continuous_const.mul (continuous_id.mul continuous_const)
  let O (n : ℕ) := A.V n ∩ f ⁻¹' A.V n
  have ho (n : ℕ) : IsOpen (O n) ∧ (O n).Nonempty ∧ O n ⊆ A.V n := by
    obtain ⟨a, ha, b, hb, he⟩ := ht n
    refine ⟨(A.opened n).inter ((A.opened n).preimage hf), ⟨a, ha, ?_⟩, inter_subset_left⟩
    simpa [f, he] using hb
  obtain ⟨z, hz, hc⟩ := A.cluster O ho
  have anti : Antitone A.V :=
    antitone_nat_of_succ_le fun n ↦ subset_closure.trans (A.shrink n)
  have h : f z ∈ A.H := by
    refine (A.mem _).mpr fun n ↦ A.shrink n (mem_closure_iff.mpr ?_)
    intro U hu hU
    obtain ⟨j, ⟨a, ha, ha'⟩, hj⟩ := (hc _ (hu.preimage hf) hU).exists_gt n
    exact ⟨f a, ha, anti hj ha'.2⟩
  refine ⟨⟨z, hz⟩, ⟨(f z)⁻¹, A.H.inv_mem h⟩, ?_⟩
  change z * x * (f z)⁻¹ = y
  have he : z * x = y * f z := by simp [f]
  rw [he, mul_inv_cancel_right]

/-- The closures of the double cosets cover the completion. -/
public theorem orbit (A : Tower G) (he : IsDieudonneCompletion G M e) (m : M) :
    ∃ x : G, m ∈ closure (range (fun p : A.H × A.H ↦ e (p.1.val * x * p.2.val))) := by
  choose f hf ht using fun n ↦ test he m ((A.opened n).mem_nhds (A.one n))
  have hm := fiber he m f hf
  obtain ⟨_, _, x, hx, rfl⟩ := mem_closure_iff.mp hm univ isOpen_univ (mem_univ _)
  refine ⟨x, closure_mono ?_ hm⟩
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨h, k, hk⟩ := double_coset A x y fun n ↦ ht n x y (hx n) (hy n)
  exact ⟨(h, k), congrArg e hk⟩

end TopologyByExample.OpenProblems.Resolved.PPCompletion
