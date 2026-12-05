import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v

/-- The family of all open sets of a space is a subbase for it (finite intersections of open sets
are open, and every open set is its own one-fold intersection). -/
private theorem isSubbase_setOf_isOpen {Y : Type v} [TopologicalSpace Y] :
    IsSubbase {U : Set Y | IsOpen U} := by
  refine ⟨fun U hU => hU, ?_⟩
  have h : finiteIntersections {U : Set Y | IsOpen U} = {U : Set Y | IsOpen U} := by
    ext V
    constructor
    · rintro ⟨F, -, hF, rfl⟩
      exact F.finite_toSet.isOpen_sInter fun t ht => hF ht
    · intro hV
      exact ⟨{V}, Finset.singleton_nonempty V, by simpa using hV, by simp⟩
  rw [h]
  exact isBase_isOpen

/-- Engelking 1.4.1 (i) iff (ii). A map `f` between topological spaces is continuous exactly when
the preimage of every member of every subbase of the target is open. -/
theorem continuous_iff_forall_subbase_preimage_isOpen {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ P : Set (Set Y), IsSubbase P → ∀ V ∈ P, IsOpen (f ⁻¹' V) := by
  constructor
  · intro hf P hP V hV
    exact (hP.1 V hV).preimage hf
  · intro h
    refine continuous_def.2 fun U hU => ?_
    exact h _ isSubbase_setOf_isOpen U hU

/-- Engelking 1.4.1 (i) iff (ii'). A map `f` between topological spaces is continuous exactly when
the preimage of every member of every base of the target is open. -/
theorem continuous_iff_forall_base_preimage_isOpen {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ B : Set (Set Y), IsBase B → ∀ V ∈ B, IsOpen (f ⁻¹' V) := by
  constructor
  · intro hf B hB V hV
    exact (hB.1 V hV).preimage hf
  · intro h
    refine continuous_def.2 fun U hU => ?_
    exact h _ isBase_isOpen U hU

/-- Engelking 1.4.1 (i) iff (iii). A map `f` is continuous exactly when there are neighbourhood
systems on the source and the target such that every neighbourhood of `f x` pulls back, under
`f`, to a set containing a neighbourhood of `x` in the source. -/
theorem continuous_iff_exists_nbhdSystems_image_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∃ (B : X → Set (Set X)) (D : Y → Set (Set Y)),
      IsNbhdSystem B ∧ IsNbhdSystem D ∧
        ∀ x : X, ∀ V ∈ D (f x), ∃ U ∈ B x, f '' U ⊆ V := by
  constructor
  · intro hf
    refine ⟨fun x => {U | IsNbhd x U}, fun y => {V | IsNbhd y V}, fun x => isBaseAt_isNbhd x,
      fun y => isBaseAt_isNbhd y, ?_⟩
    intro x V hV
    exact ⟨f ⁻¹' V, ⟨hf.isOpen_preimage V hV.1, hV.2⟩, image_preimage_subset f V⟩
  · rintro ⟨B, D, hB, hD, h⟩
    refine continuous_def.2 fun V hV => ?_
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨W, hW, hxW, hWV⟩ := (hD (f x)).2 V ⟨hV, hx⟩
    obtain ⟨U, hU, hfU⟩ := h x W hW
    refine ⟨U, fun y hy => hWV (hfU ⟨y, hy, rfl⟩), ((hB x).1 U hU).1, ((hB x).1 U hU).2⟩

/-- Engelking 1.4.1 (i) iff (iv). A map `f` is continuous exactly when preimages of closed sets
are closed. -/
theorem continuous_iff_forall_closed_preimage_isClosed {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ F : Set Y, IsClosed F → IsClosed (f ⁻¹' F) :=
  continuous_iff_isClosed

/-- Engelking 1.4.1 (i) iff (v). A map `f` is continuous exactly when it sends the closure of
every set into the closure of the image of that set. -/
theorem continuous_iff_forall_image_closure_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ A : Set X, f '' closure A ⊆ closure (f '' A) := by
  constructor
  · intro hf A
    exact image_closure_subset_closure_image hf
  · intro h
    rw [continuous_iff_isClosed]
    intro F hF
    have h1 := h (f ⁻¹' F)
    have h2 : closure (f '' (f ⁻¹' F)) ⊆ F := closure_minimal (image_preimage_subset f F) hF
    have h3 : closure (f ⁻¹' F) ⊆ f ⁻¹' F := fun x hx => h2 (h1 ⟨x, hx, rfl⟩)
    exact isClosed_of_closure_subset h3

/-- Engelking 1.4.1 (i) iff (v'). A map `f` is continuous exactly when the closure of the preimage
of every set is contained in the preimage of its closure. This is the inclusion used in the
book's own proof of the equivalence, not the reverse inclusion. -/
theorem continuous_iff_forall_closure_preimage_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ B : Set Y, closure (f ⁻¹' B) ⊆ f ⁻¹' closure B := by
  constructor
  · intro hf B
    exact hf.closure_preimage_subset B
  · intro h
    rw [continuous_iff_isClosed]
    intro F hF
    refine isClosed_of_closure_subset fun x hx => ?_
    have := h F hx
    rw [hF.closure_eq] at this
    exact this

/-- Engelking 1.4.1 (i) iff (vi). A map `f` is continuous exactly when the preimage of the interior
of every set is contained in the interior of the preimage of that set. -/
theorem continuous_iff_forall_preimage_interior_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ B : Set Y, f ⁻¹' interior B ⊆ interior (f ⁻¹' B) := by
  constructor
  · intro hf B
    exact preimage_interior_subset_interior_preimage hf
  · intro h
    refine continuous_def.2 fun U hU => ?_
    have h1 : f ⁻¹' U ⊆ interior (f ⁻¹' U) := by
      have := h U
      rwa [hU.interior_eq] at this
    have h2 : interior (f ⁻¹' U) = f ⁻¹' U := Subset.antisymm interior_subset h1
    rw [← h2]
    exact isOpen_interior

end Engelking
