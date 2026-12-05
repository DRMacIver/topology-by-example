import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.4.18. If `F` is an evenly continuous family of mappings `X → Y` contained in
`Y^X = C(X, Y)`, then the restriction of the evaluation mapping `Ω` to `F × X` is continuous when `F`
carries the topology of pointwise convergence. -/
theorem evaluationMap_restrict_continuous_of_isEvenlyContinuous (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (F : Set C(X, Y))
    (hF : IsEvenlyContinuous ((fun f : C(X, Y) => (f : X → Y)) '' F)) :
    letI : TopologicalSpace C(X, Y) := pointwiseTopology X Y
    Continuous (fun p : ↥F × X => evaluationMap X Y ((p.1 : C(X, Y)), p.2)) := by
  let inst : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  rw [continuous_iff_continuousAt]
  rintro ⟨g0, x0⟩
  have hev : Continuous (fun g : C(X, Y) => g x0) :=
    (continuous_apply x0).comp continuous_induced_dom
  refine tendsto_nhds.2 fun V hV hmem => ?_
  obtain ⟨U, W, hU, hW, hcond⟩ := hF x0 ((g0 : C(X, Y)) x0) V ⟨hV, hmem⟩
  have hS1 : IsOpen ((fun g : ↥F => (g : C(X, Y)) x0) ⁻¹' W) :=
    hW.1.preimage (hev.comp continuous_subtype_val)
  have hS : IsOpen (((fun g : ↥F => (g : C(X, Y)) x0) ⁻¹' W) ×ˢ U) := hS1.prod hU.1
  filter_upwards [hS.mem_nhds ⟨hW.2, hU.2⟩] with q hq
  obtain ⟨hgW, hu⟩ := hq
  exact hcond (q.1 : C(X, Y)) ⟨q.1, q.1.2, rfl⟩ hgW q.2 hu

end Engelking
