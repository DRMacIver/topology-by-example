import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.D.retract-extension-characterization.
A subspace `M` of `X` is a retract of `X` exactly when every continuous mapping of `M` into a
space `Y` extends continuously over `X`. -/
theorem isRetract_iff_forall_isContinuouslyExtendable {X : Type u} [TopologicalSpace X]
    (M : Set X) :
    IsRetract M ↔
      ∀ (Y : Type u) [TopologicalSpace Y] (f : M → Y), Continuous f →
        IsContinuouslyExtendable M f := by
  constructor
  · rintro ⟨g, ⟨hgc, hgg⟩, hrange⟩ Y _ f hf
    -- Points of `M` are fixed by `g`, since they are values of `g`.
    have hmem : ∀ x, g x ∈ M := fun x => by rw [← hrange]; exact mem_range_self x
    have hfix : ∀ m : X, m ∈ M → g m = m := fun m hm => by
      rw [← hrange] at hm
      obtain ⟨y, rfl⟩ := hm
      exact hgg y
    -- Compose `f` with the corestricted retraction.
    refine ⟨fun x => f ⟨g x, hmem x⟩, hf.comp (hgc.subtype_mk hmem), ?_⟩
    funext m
    show f ⟨g m, hmem m⟩ = f m
    congr 1
    exact Subtype.ext (hfix m m.2)
  · intro h
    -- Extend the identity of `M` to a retraction of `X` onto `M`.
    obtain ⟨F, hFc, hF⟩ := h M (fun m => m) continuous_id
    have hfix : ∀ m : M, F (m : X) = m := fun m => congrFun hF m
    refine ⟨fun x => (F x : X), ⟨continuous_subtype_val.comp hFc, ?_⟩, ?_⟩
    · intro x
      show ((F ((F x : M) : X)) : X) = ((F x : M) : X)
      rw [hfix (F x)]
    · ext y
      constructor
      · rintro ⟨x, rfl⟩
        exact (F x).2
      · intro hy
        exact ⟨y, congrArg Subtype.val (hfix ⟨y, hy⟩)⟩

/-- Engelking 2.1.D.retract-extension-characterization.
A subspace `M` of `X` is a retract of `X` exactly when there is a continuous mapping `r` of `X`
onto `M` that is the identity on `M`. -/
theorem isRetract_iff_exists_continuous_retraction_onto {X : Type u} [TopologicalSpace X]
    (M : Set X) :
    IsRetract M ↔
      ∃ r : X → M, Continuous r ∧ ∀ m : M, r (m : X) = m := by
  constructor
  · rintro ⟨g, ⟨hgc, hgg⟩, hrange⟩
    have hmem : ∀ x, g x ∈ M := fun x => by rw [← hrange]; exact mem_range_self x
    have hfix : ∀ m : X, m ∈ M → g m = m := fun m hm => by
      rw [← hrange] at hm
      obtain ⟨y, rfl⟩ := hm
      exact hgg y
    exact ⟨fun x => ⟨g x, hmem x⟩, hgc.subtype_mk hmem, fun m => Subtype.ext (hfix m m.2)⟩
  · rintro ⟨r, hrc, hr⟩
    refine ⟨fun x => (r x : X), ⟨continuous_subtype_val.comp hrc, ?_⟩, ?_⟩
    · intro x
      show ((r ((r x : M) : X)) : X) = ((r x : M) : X)
      rw [hr (r x)]
    · ext y
      constructor
      · rintro ⟨x, rfl⟩
        exact (r x).2
      · intro hy
        exact ⟨y, congrArg Subtype.val (hr ⟨y, hy⟩)⟩

end Engelking
