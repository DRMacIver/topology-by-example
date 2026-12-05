import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v w

/-- Engelking 1.4.D.homeomorphic-is-equivalence. The identity mapping of any space is a
homeomorphism. -/
theorem isHomeomorphism_id (X : Type u) [TopologicalSpace X] :
    IsHomeomorphism (id : X → X) := by
  exact isHomeomorphism_iff_exists_homeomorph.2 ⟨Homeomorph.refl X, rfl⟩

/-- Engelking 1.4.D.homeomorphic-is-equivalence. If `f` is a homeomorphism and `g` is its inverse
mapping (the two-sided inverse of the bijection `f`), then `g` is a homeomorphism. -/
theorem isHomeomorphism_inverse {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsHomeomorphism f) {g : Y → X} (hgf : ∀ x : X, g (f x) = x)
    (hfg : ∀ y : Y, f (g y) = y) :
    IsHomeomorphism g := by
  -- Pass to a Mathlib homeomorphism `h` with `⇑h = f`; its inverse is `g`.
  obtain ⟨h, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  have hg_eq : g = ⇑h.symm := funext fun y => by
    rw [eq_comm, h.symm_apply_eq]
    exact (hfg y).symm
  exact isHomeomorphism_iff_exists_homeomorph.2 ⟨h.symm, hg_eq.symm⟩

/-- Engelking 1.4.D.homeomorphic-is-equivalence. The composition of two homeomorphisms is a
homeomorphism. -/
theorem isHomeomorphism_comp_of_isHomeomorphism {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : IsHomeomorphism f) (hg : IsHomeomorphism g) :
    IsHomeomorphism (g ∘ f) := by
  obtain ⟨a, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  obtain ⟨b, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hg
  exact isHomeomorphism_iff_exists_homeomorph.2 ⟨a.trans b, rfl⟩

/-- Engelking 1.4.D.homeomorphic-is-equivalence. Reflexivity: every space is homeomorphic to
itself. -/
theorem homeomorphic_refl_space (X : Type u) [TopologicalSpace X] :
    Homeomorphic X X := by
  exact homeomorphic_iff_nonempty.2 ⟨Homeomorph.refl X⟩

/-- Engelking 1.4.D.homeomorphic-is-equivalence. Symmetry: if `X` is homeomorphic to `Y`, then `Y`
is homeomorphic to `X`. -/
theorem homeomorphic_symm_of {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (h : Homeomorphic X Y) : Homeomorphic Y X := by
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 h
  exact homeomorphic_iff_nonempty.2 ⟨e.symm⟩

/-- Engelking 1.4.D.homeomorphic-is-equivalence. Transitivity: if `X` is homeomorphic to `Y` and
`Y` is homeomorphic to `Z`, then `X` is homeomorphic to `Z`. -/
theorem homeomorphic_trans_of {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (hXY : Homeomorphic X Y) (hYZ : Homeomorphic Y Z) : Homeomorphic X Z := by
  obtain ⟨e₁⟩ := homeomorphic_iff_nonempty.1 hXY
  obtain ⟨e₂⟩ := homeomorphic_iff_nonempty.1 hYZ
  exact homeomorphic_iff_nonempty.2 ⟨e₁.trans e₂⟩

end Engelking
