/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowExterior
public import TopologyByExample.Spaces.CWConnectedSumCharts
public import TopologyByExample.Spaces.CWConnectedSumDecompositionCells
import all TopologyByExample.Spaces.CWConnectedSumDecompositionCells
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Spaces.BlowUp.BlowPi
import TopologyByExample.Theorems.HalfLineCharts

/-!
# Joining two disks with marked exteriors

Use a common marked ray to join vertices of the two exteriors. Only the
attaching images need to lie in lower-dimensional cells. The remaining
exterior cells may themselves have the full dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample

open CWComplexes LocalModels

namespace CWConnectedSum

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y]
  {A : Set X} {B : Set Y} {ι κ : Type} [Finite ι] [Finite κ] {d : ℕ}

/-- A CW structure on the connected sum with dimension bounds only on
those exterior cells hit by the attaching maps. -/
theorem cw_of_endpoints (a : CellAttach X A (d + 1)) (b : CellAttach Y B (d + 1))
    (f : Decomposition A ι) (g : Decomposition B κ) (p : Boundary (d + 1))
    (hd : 0 < d) (hf : ∀ u, f.dim (f.label (endpoint a u)) < d + 1)
    (hg : ∀ u, g.dim (g.label (endpoint b u)) < d + 1)
    (hp : f.dim (f.label (endpoint a p)) = 0)
    (hq : g.dim (g.label (endpoint b p)) = 0) : CWComplexSpace (Space a b) :=
  Decomposition.cw
    ⟨dimensions f g d, label a b f g p, param a b f g p, param_cont a b f g p,
      param_inj a b f g p, param_onto a b f g p, label_param a b f g p,
      lower a b f g p hd hf hg hp hq⟩

end CWConnectedSum

namespace BlowUp.Outside

open CWConnectedSum

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y]
  {m : ℕ} {b : Ball X (m + 1)} {c : Ball Y (m + 1)} (u : Outside b) (v : Outside c)
  (p : Boundary (2 * (m + 1)))

/-- The connected sum obtained by marking the same radial direction on both sides. -/
abbrev Join := CWConnectedSum.Space (u.attach p) (v.attach p)

theorem cw_join : CWComplexSpace (u.Join v p) := by
  have := u.finite
  have := v.finite
  exact cw_of_endpoints (d := 2 * m + 1) (u.attach p) (v.attach p)
    u.decomposition v.decomposition p (Nat.succ_pos _) (u.endpoint_lower p)
    (v.endpoint_lower p) (u.endpoint_vertex p) (v.endpoint_vertex p)

variable [HomogeneousSpace X] [PreconnectedSpace X]

include u p in
/-- The exterior of a marked disk in a connected homogeneous space is path connected. -/
theorem exterior_path : PathConnectedSpace (exterior b) := by
  have : LocallyPathConnectedSpace X :=
    (charts_of_open_cell (u.attach p)).locally_path_connected
  have : PathConnectedSpace ({(u.attach p).center}ᶜ : Set X) := by
    rw [u.attach_center]
    have hp := (isPathConnected_iff_pathConnectedSpace.mpr (inter_connected b)).nonempty
    exact isPathConnected_iff_pathConnectedSpace.mp
      ((isOpen_centre b).isConnected_iff_isPathConnected.mp
        ⟨hp.mono inter_subset_right, preconnected_punctured b⟩)
  exact pathConnectedSpace_of_homotopyEquiv
    (CellAttach.puncturedHomotopyEquiv (k := 2 * m + 1) (u.attach p)).symm

variable [HomogeneousSpace Y] [PreconnectedSpace Y] [CompactSpace X] [CompactSpace Y]

theorem path_join : PathConnectedSpace (u.Join v p) := by
  have := u.exterior_path p
  have := v.exterior_path p
  exact CWConnectedSum.pathConnected (k := 2 * m) (u.attach p) (v.attach p)

omit [PreconnectedSpace X] [PreconnectedSpace Y] in
theorem chart_join : Charts (u.Join v p) (Fin (2 * (m + 1)) → ℝ) :=
  charts (u.attach p) (v.attach p)

theorem homogeneous_join : HomogeneousSpace (u.Join v p) := by
  have := u.path_join v p
  exact CWConnectedSum.homogeneous (u.attach p) (v.attach p)

omit [PreconnectedSpace X] [PreconnectedSpace Y] in
theorem manifold_join : Manifold false (u.Join v p) := by
  have := CWConnectedSum.compact (u.attach p) (v.attach p)
  have := u.cw_join v p
  have := cw_compact_metrizable (X := u.Join v p)
  exact LocalModels.manifold ⟨2 * (m + 1), (u.chart_join v p).out⟩

end BlowUp.Outside
end TopologyByExample
