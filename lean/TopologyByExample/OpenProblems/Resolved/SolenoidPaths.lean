/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic

/-!
# Solenoids and Cantor bundles are not path connected

A solenoid with winding degrees at least two is not path connected. The proof lifts a path to the
real line, and it finds by a diagonal argument a point of the fibre of the first coordinate that is
not reached.

A locally trivial bundle with Cantor set fibres over a locally connected space with a countable base
is not path connected. Indeed a path component meets each fibre in a countable set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace unitInterval Real

namespace TopologyByExample.OpenProblems.Resolved.EvenCovers

/-! ### Solenoids -/

/-- A solenoid is not path connected. -/
theorem not_pathConnectedSpace_solenoid {m : ℕ → ℕ} (hm : ∀ k, 2 ≤ m k) :
    ¬ PathConnectedSpace (PearlTopologyProceedings2.SolenoidSpace m) := by
  intro hpc
  let M (k : ℕ) : ℤ := ∏ j ∈ Finset.range k, (m j : ℤ)
  have hM (k : ℕ) : M (k + 1) = M k * m k := Finset.prod_range_succ _ _
  have hM0 (k : ℕ) : 0 < M k := Finset.prod_pos fun j _ ↦ by
    have := hm j
    positivity
  have hM0' (k : ℕ) : (M k : ℝ) ≠ 0 := Int.cast_ne_zero.2 (hM0 k).ne'
  have hm0 (k : ℕ) : (m k : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (by have := hm k; omega)
  have hMr (k : ℕ) : (M (k + 1) : ℝ) = M k * m k := by rw [hM]; push_cast; rfl
  -- a sequence of integers which avoids each integer
  let e : ℕ → ℤ := Equiv.intEquivNat.symm
  let n : ℕ → ℤ := Nat.rec 0 fun k a ↦ if M (k + 1) ∣ a - e k then a + M k else a
  have hn (k : ℕ) : n (k + 1) = if M (k + 1) ∣ n k - e k then n k + M k else n k := rfl
  let r (k : ℕ) : ℝ := Int.cast (n k)
  have hnd (k : ℕ) : ¬ M (k + 1) ∣ n (k + 1) - e k := by
    rw [hn]
    split_ifs with h
    · intro h1
      have h2 : M (k + 1) ∣ M k := by
        have := dvd_sub h1 h
        rwa [show n k + M k - e k - (n k - e k) = M k by ring] at this
      have h3 := Int.le_of_dvd (hM0 k) h2
      rw [hM] at h3
      have h4 : (2 : ℤ) ≤ m k := by exact_mod_cast hm k
      nlinarith [hM0 k]
    · exact h
  have hx (k : ℕ) : Circle.exp (2 * π * r (k + 1) / M (k + 1)) ^ m k =
      Circle.exp (2 * π * r k / M k) := by
    rw [← Circle.exp_nsmul, nsmul_eq_mul, hMr,
      show (m k : ℝ) * (2 * π * r (k + 1) / (M k * m k)) = 2 * π * r (k + 1) / M k by
        have := hm0 k
        have := hM0' k
        field_simp]
    have h1 : r (k + 1) = r k + M k ∨ r (k + 1) = r k := by
      change (n (k + 1) : ℝ) = Int.cast (n k) + _ ∨ (n (k + 1) : ℝ) = Int.cast (n k)
      rw [hn]
      split_ifs
      · exact Or.inl (Int.cast_add _ _)
      · exact Or.inr rfl
    rcases h1 with h1 | h1
    · rw [h1, show 2 * π * (r k + M k) / M k = 2 * π * r k / M k + 2 * π by
        have := hM0' k
        field_simp, Circle.exp_add, Circle.exp_two_pi, mul_one]
    · rw [h1]
  let x : PearlTopologyProceedings2.SolenoidSpace m := ⟨fun k ↦ Circle.exp (2 * π * r k / M k), hx⟩
  let p : Path (⟨fun _ ↦ 1, fun k ↦ one_pow _⟩ : PearlTopologyProceedings2.SolenoidSpace m) x :=
    PathConnectedSpace.somePath _ _
  -- the lifts of the coordinates
  let γ (k : ℕ) : C(I, Circle) := ⟨fun t ↦ (p t).val k,
    (continuous_apply k).comp (continuous_subtypeVal.comp p.continuous)⟩
  have hγ (k : ℕ) : γ k 0 = Circle.exp 0 := by
    change (p 0).val k = _
    rw [p.source, Circle.exp_zero]
  let θ (k : ℕ) : C(I, ℝ) := Circle.isCoveringMap_exp.liftPath (γ k) 0 (hγ k)
  have hθ0 (k : ℕ) : θ k 0 = 0 := Circle.isCoveringMap_exp.liftPath_zero _ _ _
  have hθ (k : ℕ) (t : I) : Circle.exp (θ k t) = (p t).val k :=
    congrFun (Circle.isCoveringMap_exp.liftPath_lifts (γ k) 0 (hγ k)) t
  have hstep (k : ℕ) (t : I) : m k * θ (k + 1) t = θ k t := by
    refine congrFun (Circle.isCoveringMap_exp.eq_of_comp_eq
      (g₁ := fun t ↦ m k * θ (k + 1) t) (g₂ := θ k) (by fun_prop) (θ k).continuous
      (funext fun t ↦ ?_) 0 ?_) t
    · change Circle.exp (m k * θ (k + 1) t) = Circle.exp (θ k t)
      rw [← nsmul_eq_mul, Circle.exp_nsmul, hθ, hθ]
      exact (p t).property k
    · rw [hθ0, hθ0, mul_zero]
  have hall (k : ℕ) : θ 0 1 = M k * θ k 1 := by
    induction k with
    | zero => simp [M]
    | succ k ih => rw [ih, ← hstep k 1, hMr, mul_assoc]
  obtain ⟨N, hN⟩ : ∃ N : ℤ, θ 0 1 = N * (2 * π) := by
    rw [← Circle.exp_eq_one, hθ, p.target]
    change Circle.exp (2 * π * r 0 / M 0) = 1
    rw [show r 0 = 0 from Int.cast_zero]
    simp
  obtain ⟨k, rfl⟩ := Equiv.intEquivNat.symm.surjective N
  refine hnd k ?_
  have h1 : Circle.exp (2 * π * r (k + 1) / M (k + 1) - θ (k + 1) 1) = 1 := by
    rw [Circle.exp_sub, hθ, p.target]
    exact div_self' _
  obtain ⟨z, hz⟩ := Circle.exp_eq_one.1 h1
  refine ⟨z, ?_⟩
  have h2 : θ (k + 1) 1 = e k * (2 * π) / M (k + 1) := by
    rw [eq_div_iff (hM0' _), mul_comm, ← hall]
    exact hN
  rw [h2] at hz
  have h3 : ((n (k + 1) - e k : ℤ) : ℝ) = (M (k + 1) * z : ℤ) := by
    have h4 := hM0' (k + 1)
    have h5 : (2 * π) ≠ 0 := by positivity
    change 2 * π * (n (k + 1) : ℝ) / _ - _ = _ at hz
    field_simp at hz
    push_cast
    exact hz
  exact Int.cast_injective h3

/-! ### Cantor bundles -/

/-- A Cantor bundle over a locally connected space with a countable base is not path connected. -/
theorem not_pathConnectedSpace_bundle {X M : Type*} [TopologicalSpace X] [TopologicalSpace M]
    [SecondCountableTopology M] [LocallyConnectedSpace M] {f : X → M} (hf : Continuous f)
    (h : ∀ y : M, ∃ U : Set M, IsOpen U ∧ y ∈ U ∧
      ∃ g : ↥(f ⁻¹' U) ≃ₜ ↥U × (ℕ → Bool), ∀ x : ↥(f ⁻¹' U), (g x).1.val = f x.val) :
    ¬ PathConnectedSpace X := by
  classical
  have hcard : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by simp
  intro hpc
  choose U hU hyU g hg using h
  obtain ⟨S, hS, hcov⟩ := TopologicalSpace.countable_cover_nhds fun y ↦ (hU y).mem_nhds (hyU y)
  have := hS.to_subtype
  have hcov (y : M) : ∃ i : S, y ∈ U i := by
    obtain ⟨i, hi, hy⟩ := mem_iUnion₂.1 (hcov.symm.subset (mem_univ y))
    exact ⟨⟨i, hi⟩, hy⟩
  obtain ⟨D, hD, hDd⟩ := exists_countable_dense M
  have := hD.to_subtype
  -- the fibre coordinate and the sections of a chart
  let c (i : S) (x : X) : ℕ → Bool := if hx : f x ∈ U i then (g i ⟨x, hx⟩).2 else fun _ ↦ false
  have hc (i : S) (x : X) (hx : f x ∈ U i) : c i x = (g i ⟨x, hx⟩).2 := dite_eq_left hx
  let s (i : S) (κ : ℕ → Bool) (y : U i) : X := ((g i).symm (y, κ)).val
  have hs (i : S) (κ : ℕ → Bool) : Continuous (s i κ) :=
    continuous_subtypeVal.comp ((g i).symm.continuous.comp (by fun_prop))
  have hfs (i : S) (κ : ℕ → Bool) (y : U i) : f (s i κ y) = y := by
    have h1 := hg i ((g i).symm (y, κ))
    rw [(g i).apply_symm_apply] at h1
    exact h1.symm
  have hsc (i : S) (x : X) (hx : f x ∈ U i) : s i (c i x) ⟨f x, hx⟩ = x := by
    have h1 : g i ⟨x, hx⟩ = (⟨f x, hx⟩, c i x) :=
      Prod.ext (Subtype.ext (hg i ⟨x, hx⟩)) (hc i x hx).symm
    change ((g i).symm _).val = x
    rw [← h1, (g i).symm_apply_apply]
  have hcs (i : S) (κ : ℕ → Bool) (y : U i) : c i (s i κ y) = κ := by
    rw [hc i _ (by rw [hfs]; exact y.property)]
    change (g i ((g i).symm (y, κ))).2 = κ
    rw [(g i).apply_symm_apply]
  have hcont (i : S) : ContinuousOn (c i) (f ⁻¹' U i) := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact (continuous_snd.comp (g i).continuous).congr fun x ↦ (hc i x.val x.property).symm
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  -- the leaf through a point
  obtain ⟨x₀⟩ : Nonempty X := inferInstance
  obtain ⟨i₀, hi₀⟩ := hcov (f x₀)
  let val (i j : S) (κ : ℕ → Bool) (y : M) : ℕ → Bool :=
    if hy : y ∈ U i then c j (s i κ ⟨y, hy⟩) else fun _ ↦ false
  let φ : List (S × D) → S × (ℕ → Bool) :=
    List.foldr (fun a p ↦ (a.1, val p.1 a.1 p.2 a.2)) (i₀, c i₀ x₀)
  let Ω : Set X := {x | ∃ l, f x ∈ U (φ l).1 ∧ c (φ l).1 x = (φ l).2}
  have hx₀ : x₀ ∈ Ω := ⟨[], hi₀, rfl⟩
  have hΩ (x : X) : x ∈ Ω := by
    let p : Path x₀ x := PathConnectedSpace.somePath _ _
    -- the fibre coordinate is locally constant along the path
    have hloc (t : I) (i : S) (hi : f (p t) ∈ U i) : ∃ J ∈ 𝓝 t, ∀ t' ∈ J,
        f (p t') ∈ U i ∧ c i (p t') = c i (p t) := by
      have h1 : (fun t ↦ f (p t)) ⁻¹' U i ∈ 𝓝 t :=
        ((hU i).preimage (by fun_prop)).mem_nhds hi
      obtain ⟨J, hJ, hJp, hJU⟩ := locallyConnectedSpace_iff_connected_subsets.1 inferInstance t _ h1
      refine ⟨J, hJ, fun t' ht' ↦ ⟨hJU ht', ?_⟩⟩
      exact (hJp.image (fun t ↦ c i (p t))
        ((hcont i).comp p.continuous.continuousOn hJU)).subsingleton ⟨t', ht', rfl⟩
          ⟨t, mem_of_mem_nhds hJ, rfl⟩
    have h2 : IsClopen {t | p t ∈ Ω} := by
      constructor
      · refine isClosed_of_closure_subset fun t ht ↦ ?_
        obtain ⟨j, hj⟩ := hcov (f (p t))
        obtain ⟨J, hJ, hJc⟩ := hloc t j hj
        obtain ⟨t', ht', l, hl1, hl2⟩ := mem_closure_iff_nhds.1 ht J hJ
        obtain ⟨hj', hjc⟩ := hJc t' ht'
        -- find a point of the dense set with the same value
        have h3 : ∃ d ∈ D, d ∈ U (φ l).1 ∧ val (φ l).1 j (φ l).2 d = c j (p t) := by
          let V : Set (U (φ l).1) := Subtype.val ⁻¹' U j
          have hV : IsOpen V := (hU j).preimage continuous_subtypeVal
          have h4 : (⟨f (p t'), hl1⟩ : U (φ l).1) ∈ V := hj'
          have := (hU (φ l).1).locallyConnectedSpace
          obtain ⟨W, hWV, hW, hyW, hWp⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
            inferInstance _ V (hV.mem_nhds h4)
          obtain ⟨d, hdW, hdD⟩ := hDd.inter_open_nonempty _ ((hU (φ l).1).isOpenMap_subtypeVal W hW)
            ⟨_, _, hyW, rfl⟩
          obtain ⟨d, hdW, rfl⟩ := hdW
          refine ⟨d, hdD, d.property, ?_⟩
          rw [← hjc]
          have h5 : ContinuousOn (fun y ↦ c j (s (φ l).1 (φ l).2 y)) W :=
            (hcont j).comp (hs _ _).continuousOn fun y hy ↦ by
              change f _ ∈ U j
              rw [hfs]
              exact hWV hy
          have h6 := (hWp.isPreconnected.image _ h5).subsingleton ⟨d, hdW, rfl⟩ ⟨_, hyW, rfl⟩
          have h7 : val (φ l).1 j (φ l).2 d = c j (s (φ l).1 (φ l).2 d) := dite_eq_left d.property
          rw [h7]
          refine h6.trans ?_
          dsimp only
          rw [← hl2, hsc]
        obtain ⟨d, hd, -, hdv⟩ := h3
        exact ⟨(j, ⟨d, hd⟩) :: l, hj, hdv.symm⟩
      · rw [isOpen_iff_mem_nhds]
        rintro t ⟨l, hl1, hl2⟩
        obtain ⟨J, hJ, hJc⟩ := hloc t _ hl1
        exact Filter.mem_of_superset hJ fun t' ht' ↦
          ⟨l, (hJc t' ht').1, (hJc t' ht').2.trans hl2⟩
    have h3 := (h2.eq_univ ⟨0, by change p 0 ∈ Ω; rwa [p.source]⟩).symm.subset (mem_univ 1)
    change p 1 ∈ Ω at h3
    rwa [p.target] at h3
  -- the fibre is countable
  have h1 (κ : ℕ → Bool) : ∃ l, f x₀ ∈ U (φ l).1 ∧
      c (φ l).1 (s i₀ κ ⟨f x₀, hi₀⟩) = (φ l).2 := by
    obtain ⟨l, hl1, hl2⟩ := hΩ (s i₀ κ ⟨f x₀, hi₀⟩)
    exact ⟨l, by rwa [hfs] at hl1, hl2⟩
  choose l hl1 hl2 using h1
  have hinj : Function.Injective l := fun κ κ' hκ ↦ by
    have key (κ : ℕ → Bool) : s (φ (l κ)).1 (φ (l κ)).2 ⟨f x₀, hl1 κ⟩ =
        s i₀ κ ⟨f x₀, hi₀⟩ := by
      have h2 : f (s i₀ κ ⟨f x₀, hi₀⟩) ∈ U (φ (l κ)).1 := by
        rw [hfs]
        exact hl1 κ
      rw [← hsc _ _ h2, ← hl2 κ]
      congr 1
      exact Subtype.ext (hfs i₀ κ ⟨f x₀, hi₀⟩).symm
    have h3 : s i₀ κ ⟨f x₀, hi₀⟩ = s i₀ κ' ⟨f x₀, hi₀⟩ := by
      rw [← key κ, ← key κ']
      congr! 2 <;> rw [hκ]
    rw [← hcs i₀ κ ⟨f x₀, hi₀⟩, h3, hcs]
  have h2 : Countable (ℕ → Bool) := hinj.countable
  refine (Cardinal.mk_le_aleph0_iff.2 h2).not_gt ?_
  rw [hcard]
  exact Cardinal.aleph0_lt_continuum

end TopologyByExample.OpenProblems.Resolved.EvenCovers
