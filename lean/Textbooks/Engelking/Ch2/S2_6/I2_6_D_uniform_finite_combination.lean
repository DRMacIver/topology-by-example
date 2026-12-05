import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_6.I2_6_8
import Engelking.Ch2.S2_6.I2_6_9
import Engelking.Ch2.S2_6.I2_6_D_uniform_base

open Set Topology Filter

namespace Engelking

universe u

/-- Auxiliary: an open set containing a point is an Engelking neighbourhood of it. -/
private lemma isNbhd_intro' {X : Type*} [TopologicalSpace X] {x : X} {U : Set X}
    (h1 : IsOpen U) (h2 : x ∈ U) : IsNbhd x U :=
  And.intro h1 h2

/-- Auxiliary: the combination map `f ↦ ∇(f)`, `∇(f)(⟨s, x⟩) = f_s(x)`, for `Y = ℝ`. -/
private def combine {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (f : ∀ s, C(X s, ℝ)) : C(Σ s, X s, ℝ) :=
  ⟨fun p => f p.1 p.2, continuous_sigma fun s => (f s).continuous⟩

/-- Auxiliary: the inverse of the combination map, `g ↦ (g ∘ ⟨s, ·⟩)_s`. -/
private def nablaInvAux {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (g : C(Σ s, X s, ℝ)) : ∀ s, C(X s, ℝ) :=
  fun s => g.comp ⟨Sigma.mk s, continuous_sigmaMk⟩

/-- Auxiliary: restriction to the summand `s` is continuous for the uniform topologies. -/
private theorem restrict_uniform_continuous {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (s : S) :
    @Continuous C(Σ t, X t, ℝ) C(X s, ℝ) (uniformTopology (Σ t, X t)) (uniformTopology (X s))
      (fun g => g.comp ⟨Sigma.mk s, continuous_sigmaMk⟩) := by
  let : TopologicalSpace C(X s, ℝ) := uniformTopology (X s)
  let : TopologicalSpace C(Σ t, X t, ℝ) := uniformTopology (Σ t, X t)
  refine continuous_iff_continuousAt.2 fun g0 => ?_
  refine tendsto_nhds.2 fun V hV hmem => ?_
  obtain ⟨_, ⟨i, rfl⟩, -, hiV⟩ :=
    (uniformBall_isBaseAt (g0.comp ⟨Sigma.mk s, continuous_sigmaMk⟩)).2 V (isNbhd_intro' hV hmem)
  filter_upwards [((uniformBall_isBaseAt g0).1 (uniformBall g0 i) ⟨i, rfl⟩).mem_nhds] with g hg
  apply hiV
  obtain ⟨a, ha, hA⟩ := hg
  exact ⟨a, ha, fun x => hA ⟨s, x⟩⟩

/-- Auxiliary: for finite `S` the combination map is continuous from the product of the uniform
topologies to the uniform topology on the sum. -/
private theorem combine_uniform_continuous_of_finite {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] [Finite S] :
    @Continuous (∀ s, C(X s, ℝ)) C(Σ s, X s, ℝ)
      (@Pi.topologicalSpace S (fun s => C(X s, ℝ)) (fun s => uniformTopology (X s)))
      (uniformTopology (Σ s, X s)) combine := by
  let : ∀ s, TopologicalSpace C(X s, ℝ) := fun s => uniformTopology (X s)
  let : TopologicalSpace C(Σ s, X s, ℝ) := uniformTopology (Σ s, X s)
  refine continuous_iff_continuousAt.2 fun f0 => ?_
  refine tendsto_nhds.2 fun V hV hmem => ?_
  obtain ⟨_, ⟨i, rfl⟩, -, hiV⟩ := (uniformBall_isBaseAt (combine f0)).2 V (isNbhd_intro' hV hmem)
  have hW : ∀ᶠ f in 𝓝 f0, ∀ s, f s ∈ uniformBall (f0 s) (2 * i) := by
    rw [Filter.eventually_all]
    intro s
    exact ((continuous_apply s).tendsto f0).eventually
      ((uniformBall_isBaseAt (f0 s)).1 (uniformBall (f0 s) (2 * i)) ⟨2 * i, rfl⟩).mem_nhds
  filter_upwards [hW] with f hf
  apply hiV
  have hf' : ∀ s, ∃ a : ℝ, a < 1 / (((2 * i : ℕ+) : ℕ) : ℝ) ∧ ∀ x, |f0 s x - f s x| < a :=
    fun s => hf s
  choose a ha hA using hf'
  have hi : (0 : ℝ) < ((i : ℕ) : ℝ) := by exact_mod_cast i.pos
  have hlt : (1 : ℝ) / (((2 * i : ℕ+) : ℕ) : ℝ) < 1 / ((i : ℕ) : ℝ) := by
    apply one_div_lt_one_div_of_lt hi
    have : (((2 * i : ℕ+) : ℕ) : ℝ) = 2 * ((i : ℕ) : ℝ) := by push_cast [PNat.mul_coe]; ring
    rw [this]
    linarith
  refine ⟨1 / (((2 * i : ℕ+) : ℕ) : ℝ), hlt, ?_⟩
  rintro ⟨s, x⟩
  exact lt_trans (hA s x) (ha s)

/-- Auxiliary: for finite `S`, the inverse of the combination map is continuous. -/
private theorem nablaInvAux_continuous {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] :
    @Continuous C(Σ s, X s, ℝ) (∀ s, C(X s, ℝ)) (uniformTopology (Σ s, X s))
      (@Pi.topologicalSpace S (fun s => C(X s, ℝ)) (fun s => uniformTopology (X s)))
      nablaInvAux := by
  let : ∀ s, TopologicalSpace C(X s, ℝ) := fun s => uniformTopology (X s)
  let : TopologicalSpace C(Σ s, X s, ℝ) := uniformTopology (Σ s, X s)
  exact continuous_pi fun s => restrict_uniform_continuous s

/-- Auxiliary: for an infinite `S` the combination map is not continuous at zero. -/
private theorem not_continuous_nabla_of_infinite {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s)) [Infinite S]
    (e : @Homeomorph (∀ s, C(X s, ℝ)) C(Σ s, X s, ℝ)
        (@Pi.topologicalSpace S (fun s => C(X s, ℝ)) (fun s => uniformTopology (X s)))
        (uniformTopology (Σ s, X s)))
    (he : ∀ (f : ∀ s, C(X s, ℝ)) (p : Σ s, X s), e f p = f p.1 p.2) : False := by
  classical
  let : ∀ s, TopologicalSpace C(X s, ℝ) := fun s => uniformTopology (X s)
  let : TopologicalSpace C(Σ s, X s, ℝ) := uniformTopology (Σ s, X s)
  have hV : uniformBall (0 : C(Σ s, X s, ℝ)) 2 ∈ 𝓝 (0 : C(Σ s, X s, ℝ)) :=
    ((uniformBall_isBaseAt (0 : C(Σ s, X s, ℝ))).1 (uniformBall 0 2) ⟨2, rfl⟩).mem_nhds
  have h0 : e 0 = 0 := by
    ext p
    simp [he]
  have hV' : uniformBall (0 : C(Σ s, X s, ℝ)) 2 ∈ 𝓝 (e 0) := by
    rw [h0]
    exact hV
  have hpre : e ⁻¹' uniformBall (0 : C(Σ s, X s, ℝ)) 2 ∈ 𝓝 (0 : ∀ s, C(X s, ℝ)) :=
    e.continuous.continuousAt.preimage_mem_nhds hV'
  rw [nhds_pi, Filter.mem_pi'] at hpre
  obtain ⟨I, t, ht, hsub⟩ := hpre
  obtain ⟨s, hs⟩ := Infinite.exists_notMem_finset I
  obtain ⟨x⟩ := hne s
  set f : ∀ t, C(X t, ℝ) := Pi.single s (ContinuousMap.const (X s) (1 : ℝ)) with hf_def
  have hfI : f ∈ Set.pi (↑I) t := by
    intro i hi
    have hne' : i ≠ s := fun h => hs (h ▸ hi)
    have h1 : f i = (0 : ∀ t, C(X t, ℝ)) i := by
      simp [hf_def, hne']
    rw [h1]
    exact mem_of_mem_nhds (ht i)
  have hfV : e f ∈ uniformBall (0 : C(Σ s, X s, ℝ)) 2 := hsub hfI
  obtain ⟨a, ha, hA⟩ := hfV
  have hval := hA (⟨s, x⟩ : Σ t, X t)
  rw [he] at hval
  simp [hf_def] at hval
  norm_num at ha
  linarith [hval]

/-- Engelking 2.6.D.uniform-finite-combination. For a family `{X_s}` of non-empty spaces and
`Y = ℝ`, the combination map `f ↦ ∇(f)` from the product of the spaces `ℝ^{X_s}` (with the topology
of uniform convergence on each factor) onto `ℝ^{⊕ X_s}` (with the topology of uniform convergence)
is a homeomorphism exactly when the family is finite. Here `∇(f)(⟨s, x⟩) = f_s(x)`. -/
theorem uniform_nabla_homeomorph_iff_finite {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s)) :
    (∃ e : @Homeomorph (∀ s, C(X s, ℝ))
        C(Σ s, X s, ℝ)
        (@Pi.topologicalSpace S (fun s => C(X s, ℝ)) (fun s => uniformTopology (X s)))
        (uniformTopology (Σ s, X s)),
      ∀ (f : ∀ s, C(X s, ℝ)) (p : Σ s, X s), e f p = f p.1 p.2) ↔ Finite S := by
  constructor
  · rintro ⟨e, he⟩
    by_contra hS
    have : Infinite S := not_finite_iff_infinite.1 hS
    exact (not_continuous_nabla_of_infinite hne e he).elim
  · intro hS
    let _ : ∀ s, TopologicalSpace C(X s, ℝ) := fun s => uniformTopology (X s)
    let _ : TopologicalSpace C(Σ s, X s, ℝ) := uniformTopology (Σ s, X s)
    let eqv : (∀ s, C(X s, ℝ)) ≃ C(Σ s, X s, ℝ) :=
      { toFun := combine
        invFun := nablaInvAux
        left_inv := fun f => funext fun s => ContinuousMap.ext fun x => rfl
        right_inv := fun g => ContinuousMap.ext fun p => rfl }
    exact ⟨⟨eqv, combine_uniform_continuous_of_finite, nablaInvAux_continuous⟩, fun f p => rfl⟩

end Engelking
