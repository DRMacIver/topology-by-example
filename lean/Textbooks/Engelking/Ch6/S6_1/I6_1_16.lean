import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- A nonempty open subset of the Alexandroff two-point space contains the open point `0`. -/
private theorem alexandroffF_nonempty_open_contains_zero {s : Set AlexandroffF}
    (hs : IsOpen s) (hne : s.Nonempty) : alexZero ∈ s := by
  rcases isOpen_alexandroffF_iff.1 hs with rfl | rfl | rfl
  · obtain ⟨x, hx⟩ := hne
    exact absurd hx (notMem_empty x)
  · exact mem_singleton _
  · exact mem_univ _

/-- The Alexandroff two-point space is connected: two nonempty open sets both contain `0`. -/
private instance alexandroffF_preconnectedSpace : PreconnectedSpace AlexandroffF := by
  refine ⟨fun u v hu hv _ hu_ne hv_ne => ?_⟩
  obtain ⟨x, hx⟩ := hu_ne
  obtain ⟨y, hy⟩ := hv_ne
  have h0u := alexandroffF_nonempty_open_contains_zero hu ⟨x, hx.2⟩
  have h0v := alexandroffF_nonempty_open_contains_zero hv ⟨y, hy.2⟩
  exact ⟨alexZero, trivial, h0u, h0v⟩

/-- Engelking 6.1.16. Euclidean `n`-space `ℝ^n` is connected. -/
theorem preconnectedSpace_euclidean (n : ℕ) : PreconnectedSpace (Fin n → ℝ) := by
  infer_instance

/-- Engelking 6.1.16. The Tychonoff cube `I^m` is connected, for every cardinal `m`. -/
theorem preconnectedSpace_tychonoffCube (m : Cardinal.{u}) : PreconnectedSpace (TychonoffCube m) := by
  unfold TychonoffCube
  infer_instance

/-- Engelking 6.1.16. The Alexandroff cube `F^m` is connected, for every cardinal `m`. -/
theorem preconnectedSpace_alexandroffCube (m : Cardinal.{u}) : PreconnectedSpace (AlexandroffCube m) := by
  unfold AlexandroffCube
  infer_instance

end Engelking
