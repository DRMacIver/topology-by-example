import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- Helper for 7.1.D.ind-homeo. A homeomorphism carries the level condition `IndLEShift k` from `X`
to `Y`. The induction is on the level `k`, and the statement is quantified over all spaces of the
universe, because the frontier of an open set is a new space at each step. -/
private theorem indLEShift_of_homeo (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y],
      (X ≃ₜ Y) → IndLEShift k X → IndLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f h
    have h' : IsEmpty X := h
    exact ⟨fun y => isEmptyElim (f.symm y)⟩
  | succ k ih =>
    intro X Y _ _ f hX y V hV
    -- Pull `V` back to `X` through `f`, use the level condition there, and push the open set back.
    have hW : IsNbhd (f.symm y) (f ⁻¹' V) :=
      ⟨hV.1.preimage f.continuous, by simpa using hV.2⟩
    obtain ⟨U, hU, hUW, hfr⟩ := hX (f.symm y) (f ⁻¹' V) hW
    refine ⟨f '' U, ⟨f.isOpenMap U hU.1, ⟨f.symm y, hU.2, by simp⟩⟩, ?_, ?_⟩
    · rintro _ ⟨z, hz, rfl⟩
      exact hUW hz
    · -- `f` maps the frontier of `U` onto the frontier of `f '' U`, so the subspaces are homeomorphic.
      have h_iff : ∀ z : X, z ∈ frontier U ↔ f z ∈ frontier (f '' U) := by
        intro z
        rw [← f.image_frontier]
        exact f.injective.mem_set_image.symm
      exact ih _ _ (f.subtype (p := fun z => z ∈ frontier U)
        (q := fun z => z ∈ frontier (f '' U)) h_iff) hfr

/-- Engelking 7.1.D.ind-homeo. If two spaces are homeomorphic, then their small inductive
(Menger-Urysohn) dimensions `ind` agree. The dimension `ind` is defined for regular spaces, so
the regularity of `X` is assumed; a homeomorphic `Y` is then regular as well. -/
theorem ind_eq_of_homeomorphic {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsRegularSpace X) (hXY : Homeomorphic X Y) : ind X = ind Y := by
  -- The level conditions are defined for every space, so regularity is not needed for the argument.
  have _hreg := hX
  obtain ⟨f⟩ := homeomorphic_iff_nonempty.1 hXY
  have hP : (fun k => IndLEShift k X) = (fun k => IndLEShift k Y) :=
    funext fun k => propext ⟨indLEShift_of_homeo k X Y f, indLEShift_of_homeo k Y X f.symm⟩
  unfold ind
  rw [hP]

end Engelking
