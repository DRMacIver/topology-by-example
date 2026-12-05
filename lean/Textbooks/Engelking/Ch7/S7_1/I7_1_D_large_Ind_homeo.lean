import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- Helper: the levels `IndLargeLEShift k` are preserved by homeomorphisms. The induction runs on the
level `k`, and at each step the homeomorphism carries the closed set, the open set, the open set `U`
and the frontier of `U` across to the other space. -/
private theorem indLargeLEShift_of_homeo (k : ℕ) :
    ∀ {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y],
      (X ≃ₜ Y) → IndLargeLEShift k X → IndLargeLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ e h
    have hX : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => hX.false (e.symm y)⟩
  | succ k ih =>
    intro X Y _ _ e h
    show ∀ (A V : Set Y), IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set Y, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift k ↥(frontier U)
    intro A V hA hV hAV
    obtain ⟨U', hU'o, hA'U', hU'V', hk⟩ :=
      h (e ⁻¹' A) (e ⁻¹' V) (hA.preimage e.continuous) (hV.preimage e.continuous)
        (Set.preimage_mono hAV)
    refine ⟨e '' U', e.isOpenMap _ hU'o, ?_, ?_, ?_⟩
    · rw [← Set.image_preimage_eq A e.surjective]
      exact Set.image_mono hA'U'
    · rintro _ ⟨x, hx, rfl⟩
      exact hU'V' hx
    · have hfr : e '' frontier U' = frontier (e '' U') := e.image_frontier U'
      exact ih ((e.image (frontier U')).trans (Homeomorph.setCongr hfr)) hk

/-- Engelking 7.1.D.large-Ind-homeo. Homeomorphic spaces have the same large inductive
(Brouwer-Čech) dimension `Ind`. No normality hypothesis is needed: `Ind` is defined by a
condition on open and closed sets and frontiers, which a homeomorphism preserves. -/
theorem Ind_eq_of_homeomorphic {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : Homeomorphic X Y) : Ind X = Ind Y := by
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.mp hXY
  have hP : (fun k => IndLargeLEShift k X) = (fun k => IndLargeLEShift k Y) :=
    funext fun k => propext
      ⟨indLargeLEShift_of_homeo k e, indLargeLEShift_of_homeo k e.symm⟩
  unfold Ind
  rw [hP]

end Engelking
