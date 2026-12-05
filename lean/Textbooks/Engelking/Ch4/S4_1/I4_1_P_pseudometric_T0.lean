import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.P.pseudometric-T0. For a pseudometric `ρ` on `X`, the space `X` with the topology
induced by `ρ` is a `T₀`-space exactly when `ρ` is a metric. -/
theorem t0Space_metricTopology_iff_isMetric {X : Type u} {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) :
    @T0Space X (metricTopology ρ) ↔ IsMetric ρ := by
  constructor
  · intro h
    refine ⟨hρ, fun x y hxy => ?_⟩
    by_contra hne
    have hins : @Inseparable X (metricTopology ρ) x y := by
      refine (@inseparable_iff_forall_isOpen X (metricTopology ρ) x y).2 (fun s hs => ?_)
      have hs' := isOpen_metricTopology_iff.1 hs
      have hyx : ρ y x = 0 := by rw [← hρ.2.2.1]; exact hxy
      constructor
      · intro hx
        obtain ⟨r, hr, hball⟩ := hs' x hx
        exact hball y (by rw [hxy]; exact hr)
      · intro hy
        obtain ⟨r, hr, hball⟩ := hs' y hy
        exact hball x (by rw [hyx]; exact hr)
    exact hne (@T0Space.t0 X (metricTopology ρ) h x y hins)
  · rintro ⟨hρ', hm⟩
    refine @T0Space.mk X (metricTopology ρ) (fun {x y} hins => ?_)
    by_contra hne
    have hr : 0 < ρ x y :=
      lt_of_le_of_ne (hρ'.2.1 x y) (fun h0 => hne (hm x y h0.symm))
    have hopen : @IsOpen X (metricTopology ρ) {z | ρ x z < ρ x y} := by
      refine isOpen_metricTopology_iff.2 (fun z hz => ?_)
      have hz' : ρ x z < ρ x y := hz
      refine ⟨ρ x y - ρ x z, sub_pos.2 hz', fun w hw => ?_⟩
      have htri := hρ'.2.2.2 x z w
      show ρ x w < ρ x y
      linarith
    have hiff := (@inseparable_iff_forall_isOpen X (metricTopology ρ) x y).1 hins _ hopen
    have hxU : ρ x x < ρ x y := by rw [hρ'.1 x]; exact hr
    have hyU : ρ x y < ρ x y := hiff.1 hxU
    exact lt_irrefl _ hyU

end Engelking
