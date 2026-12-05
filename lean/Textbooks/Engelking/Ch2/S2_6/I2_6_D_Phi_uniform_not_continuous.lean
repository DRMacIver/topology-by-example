import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.D.Phi-uniform-not-continuous (cited from Example 4.2.14, not proved here).
For a homeomorphism `g` of `ℝ`, the map `Φ_g : ℝ^X → ℝ^X` (post-composition with `g`) need not be
continuous when `ℝ^X` carries the topology of uniform convergence on both sides. The claim is that
there is some space `X` and some homeomorphism `g : ℝ → ℝ` for which `Φ_g` is not continuous in that
topology. -/
def Cited.exists_phi_homeomorphism_not_uniform_continuous : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (g : ℝ ≃ₜ ℝ),
    ¬ @Continuous (C(X, ℝ)) (C(X, ℝ)) (uniformTopology X) (uniformTopology X)
      (Phi (X := X) (⟨⇑g, g.continuous⟩ : C(ℝ, ℝ)))

/-- The identity function on `X = ULift ℝ`, as a continuous real function. -/
private def idF : C(ULift.{u} ℝ, ℝ) := ⟨fun x => x.down, by fun_prop⟩

/-- The translate of `idF` by `1/(n+1)`. These converge uniformly to `idF`. -/
private noncomputable def shiftF (n : ℕ) : C(ULift.{u} ℝ, ℝ) :=
  ⟨fun x => x.down + 1 / ((n : ℝ) + 1), by fun_prop⟩

/-- Key estimate for `sinh`: at the point `a` with `sinh a = m = n+1`, the increment over a step
of length `h = 1/m` is at least `1`, because `cosh a ≥ m` and `sinh h ≥ h`. -/
private theorem sinh_shift_key (n : ℕ) :
    1 ≤ Real.sinh (Real.arsinh ((n : ℝ) + 1) + 1 / ((n : ℝ) + 1)) - ((n : ℝ) + 1) := by
  have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
  set m : ℝ := (n : ℝ) + 1 with hmdef
  have hm0 : 0 < m := by linarith
  set h : ℝ := 1 / m with hhdef
  have hh0 : 0 < h := div_pos one_pos hm0
  have hmh : m * h = 1 := by rw [hhdef]; field_simp
  have hcoshA : m ≤ Real.cosh (Real.arsinh m) := by
    rw [Real.cosh_arsinh]
    nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 1 + m ^ 2 by positivity),
      Real.sqrt_nonneg (1 + m ^ 2)]
  have hsinhA : Real.sinh (Real.arsinh m) = m := Real.sinh_arsinh m
  have hcosh_h : 1 ≤ Real.cosh h := Real.one_le_cosh h
  have hsinh_h : h ≤ Real.sinh h := Real.self_le_sinh_iff.mpr hh0.le
  rw [Real.sinh_add, hsinhA]
  have h1 : 0 ≤ m * (Real.cosh h - 1) := mul_nonneg hm0.le (by linarith)
  have h2 : Real.cosh (Real.arsinh m) * h ≤ Real.cosh (Real.arsinh m) * Real.sinh h :=
    mul_le_mul_of_nonneg_left hsinh_h (by linarith)
  have h3 : m * h ≤ Real.cosh (Real.arsinh m) * h :=
    mul_le_mul_of_nonneg_right hcoshA hh0.le
  nlinarith

/-- Engelking 2.6.D.Phi-uniform-not-continuous: the post-composition map `Φ_g` for the
homeomorphism `g = sinh` of `ℝ` is not continuous for the topology of uniform convergence, already
on `ℝ^X` with `X = ULift ℝ`. The witness is the sequence `idF + 1/(n+1)` which converges uniformly
to `idF`, while `sinh` moves the images by at least `1` at a suitable point. -/
theorem phi_homeomorphism_not_uniform_continuous :
    Cited.exists_phi_homeomorphism_not_uniform_continuous.{u} := by
  refine ⟨ULift.{u} ℝ, inferInstance, Real.sinhHomeomorph, ?_⟩
  intro hcont
  -- `idF` lies in the closure of the translates `shiftF n`, in the uniform topology.
  have hx : (idF : C(ULift.{u} ℝ, ℝ)) ∈
      @closure _ (uniformTopology (ULift.{u} ℝ)) (Set.range shiftF) := by
    rw [closure_uniformTopology]
    refine ⟨shiftF, fun i => ⟨i, rfl⟩, ?_⟩
    intro ε hε
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    refine ⟨k, fun x i hi => ?_⟩
    have hle : 1 / ((i : ℝ) + 1) ≤ 1 / ((k : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hi 1)
    show |x.down - (x.down + 1 / ((i : ℝ) + 1))| < ε
    rw [show x.down - (x.down + 1 / ((i : ℝ) + 1)) = -(1 / ((i : ℝ) + 1)) by ring, abs_neg,
      abs_of_pos (by positivity)]
    linarith
  -- Continuity of `Φ_g` would put `Φ_g(idF)` in the closure of the images of the translates.
  have hmem : (Phi (X := ULift.{u} ℝ) (⟨⇑Real.sinhHomeomorph, Real.sinhHomeomorph.continuous⟩ :
      C(ℝ, ℝ)) idF) ∈ @closure _ (uniformTopology (ULift.{u} ℝ))
        (Phi (X := ULift.{u} ℝ) (⟨⇑Real.sinhHomeomorph, Real.sinhHomeomorph.continuous⟩ :
          C(ℝ, ℝ)) '' Set.range shiftF) :=
    @map_mem_closure _ _ (uniformTopology (ULift.{u} ℝ)) (uniformTopology (ULift.{u} ℝ)) _ _ _ _
      hcont hx (mapsTo_image _ _)
  rw [closure_uniformTopology] at hmem
  obtain ⟨fi, hfi, hlim⟩ := hmem
  obtain ⟨k, hk⟩ := hlim 1 one_pos
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hfi k
  have hbound := hk (ULift.up (Real.arsinh ((n : ℝ) + 1))) k le_rfl
  dsimp only at hbound
  rw [← hn] at hbound
  change |Real.sinh (Real.arsinh ((n : ℝ) + 1)) -
    Real.sinh (Real.arsinh ((n : ℝ) + 1) + 1 / ((n : ℝ) + 1))| < 1 at hbound
  rw [Real.sinh_arsinh] at hbound
  have habs := abs_lt.mp hbound
  have key := sinh_shift_key n
  linarith [habs.1, key]

end Engelking
