import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

-- The points of `Unit` are all equal, so a map `Unit → Y` is determined by its value at `()`.
private theorem unit_map_eq_const {Y : Type*} (f : Unit → Y) : f = fun _ => f () := by
  funext x
  rw [Subsingleton.elim x ()]

/-- Engelking 2.6.D.i_Y-homeomorphism. For a one-point space `Unit`, the map `iPoint Y` that sends
each point `y` of `Y` to the continuous map with constant value `y` is a bijection of `Y` onto
`Y^{p}` (the space of continuous maps `Unit → Y`). -/
theorem iPoint_bijective {Y : Type u} [TopologicalSpace Y] :
    Function.Bijective (iPoint Y) := by
  constructor
  · intro a b h
    have h' := congrArg (fun g : C(Unit, Y) => g ()) h
    exact h'
  · intro f
    refine ⟨f (), ?_⟩
    ext x
    simp only [iPoint, ContinuousMap.const_apply]

/-- Engelking 2.6.D.i_Y-homeomorphism. For a one-point space `Unit`, the map `iPoint Y` is a
homeomorphism of `Y` onto `Y^{p}` when `Y^{p}` carries the topology of pointwise convergence. -/
theorem iPoint_isHomeomorphism_pointwiseTopology {Y : Type u} [TopologicalSpace Y] :
    @IsHomeomorphism Y C(Unit, Y) _ (pointwiseTopology Unit Y) (iPoint Y) := by
  have hcont : @Continuous Y C(Unit, Y) _ (pointwiseTopology Unit Y) (iPoint Y) := by
    unfold pointwiseTopology
    rw [continuous_induced_rng]
    exact continuous_pi fun _ => continuous_id
  have hev : @Continuous C(Unit, Y) Y (pointwiseTopology Unit Y) _ (fun f : C(Unit, Y) => f ()) := by
    let _t : TopologicalSpace C(Unit, Y) := pointwiseTopology Unit Y
    exact (continuous_apply ()).comp continuous_induced_dom
  exact ⟨hcont, iPoint_bijective, fun f => f (), fun _ => rfl, hev⟩

-- The closure in `ℝ^{Unit}` of uniform convergence is the preimage of the ordinary closure
-- under evaluation at the unique point.
private theorem uniformClosureFun_unit (S : Set (Unit → ℝ)) :
    uniformClosureFun S = (fun f : Unit → ℝ => f ()) ⁻¹' closure ((fun f : Unit → ℝ => f ()) '' S) := by
  ext f
  rw [mem_uniformClosureFun_iff, Set.mem_preimage, Metric.mem_closure_iff]
  constructor
  · intro h ε hε
    obtain ⟨g, hg, hfg⟩ := h ε hε
    exact ⟨g (), ⟨g, hg, rfl⟩, by simpa [Real.dist_eq] using hfg ()⟩
  · intro h ε hε
    obtain ⟨b, ⟨g, hg, rfl⟩, hb⟩ := h ε hε
    refine ⟨g, hg, fun x => ?_⟩
    rw [unit_map_eq_const f, unit_map_eq_const g]
    simpa [Real.dist_eq] using hb

-- On `ℝ^{Unit}` the topology of uniform convergence is the one induced by evaluation at `()`.
private theorem uniformTopologyFun_unit_eq :
    uniformTopologyFun Unit =
      TopologicalSpace.induced (fun f : Unit → ℝ => f ()) inferInstance := by
  have hcl : ∀ S : Set (Unit → ℝ),
      @closure (Unit → ℝ) (TopologicalSpace.induced (fun f : Unit → ℝ => f ()) inferInstance) S
        = (fun f : Unit → ℝ => f ()) ⁻¹' closure ((fun f : Unit → ℝ => f ()) '' S) := by
    intro S
    let _t : TopologicalSpace (Unit → ℝ) :=
      TopologicalSpace.induced (fun f : Unit → ℝ => f ()) inferInstance
    exact (IsInducing.induced (fun f : Unit → ℝ => f ())).closure_eq_preimage_closure_image S
  have hA : ∀ U : Set (Unit → ℝ), IsOpen[uniformTopologyFun Unit] U ↔
      uniformClosureFun Uᶜ = Uᶜ :=
    fun U => isOpen_uniformTopologyFun_iff
  have hB : ∀ U : Set (Unit → ℝ),
      IsOpen[TopologicalSpace.induced (fun f : Unit → ℝ => f ()) inferInstance] U ↔
        (fun f : Unit → ℝ => f ()) ⁻¹' closure ((fun f : Unit → ℝ => f ()) '' Uᶜ) = Uᶜ := by
    intro U
    let _t : TopologicalSpace (Unit → ℝ) :=
      TopologicalSpace.induced (fun f : Unit → ℝ => f ()) inferInstance
    rw [← isClosed_compl_iff, ← closure_eq_iff_isClosed, hcl]
  ext U
  rw [hA, hB, uniformClosureFun_unit]

/-- Engelking 2.6.D.i_Y-homeomorphism. For `Y = ℝ` and a one-point space `Unit`, the map `iPoint ℝ`
is a homeomorphism of `ℝ` onto `ℝ^{p}` when `ℝ^{p}` carries the topology of uniform convergence. -/
theorem iPoint_real_isHomeomorphism_uniformTopology :
    @IsHomeomorphism ℝ C(Unit, ℝ) _ (uniformTopology Unit) (iPoint ℝ) := by
  have hT : uniformTopology Unit =
      TopologicalSpace.induced (fun f : C(Unit, ℝ) => f ()) inferInstance := by
    unfold uniformTopology
    rw [uniformTopologyFun_unit_eq, induced_compose]
    rfl
  have hcont : @Continuous ℝ C(Unit, ℝ) _ (uniformTopology Unit) (iPoint ℝ) := by
    rw [hT]
    exact continuous_induced_rng.2 (continuous_id.congr fun _ => rfl)
  have hev : @Continuous C(Unit, ℝ) ℝ (uniformTopology Unit) _ (fun f : C(Unit, ℝ) => f ()) := by
    rw [hT]
    exact continuous_induced_dom
  exact ⟨hcont, iPoint_bijective, fun f => f (), fun _ => rfl, hev⟩

end Engelking
