import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.1.7. The family of all subsets of a set is a topology on it (the discrete
topology, `⊥`). -/
theorem isOpen_all_subsets {X : Type u} (U : Set X) : IsOpen[(⊥ : TopologicalSpace X)] U := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  exact isOpen_discrete U

/-- Engelking 1.1.7. In the discrete topology every subset is open and closed. -/
theorem isClopen_of_bot {X : Type u} (A : Set X) : @IsClopen X (⊥ : TopologicalSpace X) A := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  exact isClopen_discrete A

/-- Engelking 1.1.7. In the discrete topology every set containing a point is a neighbourhood
of that point. -/
theorem isNbhd_of_bot {X : Type u} {x : X} {U : Set X} (hx : x ∈ U) :
    @IsNbhd X (⊥ : TopologicalSpace X) x U := by
  exact And.intro (isOpen_all_subsets U) hx

/-- Engelking 1.1.7. In the discrete topology the one-point sets form a base. -/
theorem isBase_singletons_of_bot {X : Type u} :
    @IsBase X (⊥ : TopologicalSpace X) {S : Set X | ∃ x : X, S = {x}} := by
  refine (@isBase_iff_forall_isNbhd X ⊥ _).2 ⟨?_, fun x V hV => ⟨{x}, ⟨x, rfl⟩, rfl, ?_⟩⟩
  · rintro _ ⟨x, rfl⟩
    exact isOpen_all_subsets _
  · exact Set.singleton_subset_iff.2 hV.2

/-- Engelking 1.1.7. The family of one-point sets has cardinality equal to that of the space,
so the weight of the discrete space equals the cardinality of the space. -/
theorem mk_singletons_eq_mk {X : Type u} :
    Cardinal.mk {S : Set X | ∃ x : X, S = {x}} = Cardinal.mk X := by
  have h : {S : Set X | ∃ x : X, S = {x}} = Set.range (fun x : X => ({x} : Set X)) := by
    ext S
    simp only [Set.mem_ofPred_eq, Set.mem_range]
    exact ⟨fun ⟨x, hx⟩ => ⟨x, hx.symm⟩, fun ⟨x, hx⟩ => ⟨x, hx.symm⟩⟩
  rw [h]
  exact (Cardinal.mk_congr (Equiv.ofInjective _ Set.singleton_injective)).symm

/-- Engelking 1.1.7. Every base of the discrete topology has at least as many members as the
space has points, so the one-point base has minimal cardinality. -/
theorem mk_le_mk_of_isBase_bot {X : Type u} {B : Set (Set X)}
    (hB : @IsBase X (⊥ : TopologicalSpace X) B) :
    Cardinal.mk X ≤ Cardinal.mk B := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  have key : ∀ x : X, ∃ U ∈ B, x ∈ U ∧ U ⊆ ({x} : Set X) := fun x =>
    ((isBase_iff_forall_isNbhd.1 hB).2 x {x} ⟨isOpen_discrete _, Set.mem_singleton x⟩)
  choose f hfB hxf hfsub using key
  have hinj : Function.Injective (fun x : X => (⟨f x, hfB x⟩ : B)) := by
    intro x y hxy
    have hfxy : f x = f y := congrArg Subtype.val hxy
    have hx : x ∈ ({y} : Set X) := hfsub y (hfxy ▸ hxf x)
    exact Set.mem_singleton_iff.1 hx
  exact Cardinal.mk_le_of_injective hinj

/-- Engelking 1.1.7. In the discrete topology the weight equals the cardinality of the space. -/
theorem weight_bot {X : Type u} :
    @Engelking.weight X (⊥ : TopologicalSpace X) = Cardinal.mk X := by
  apply le_antisymm
  · exact (@weight_le_mk X ⊥ _ isBase_singletons_of_bot).trans_eq mk_singletons_eq_mk
  · obtain ⟨B, hB, e⟩ := @exists_isBase_mk_eq_weight X ⊥
    exact (mk_le_mk_of_isBase_bot hB).trans e.le

/-- Engelking 1.1.7. In the discrete topology, for each point the family consisting of the
one-point set at that point is a base at the point. -/
theorem isBaseAt_singleton_of_bot {X : Type u} (x : X) :
    @IsBaseAt X (⊥ : TopologicalSpace X) x {({x} : Set X)} := by
  refine ⟨?_, fun V hV => ⟨{x}, Set.mem_singleton _, Set.mem_singleton x,
    Set.singleton_subset_iff.2 hV.2⟩⟩
  intro U hU
  rw [Set.mem_singleton_iff.1 hU]
  exact And.intro (isOpen_all_subsets _) (Set.mem_singleton x)

/-- Engelking 1.1.7. The discrete space satisfies the first axiom of countability. -/
theorem firstCountable_bot {X : Type u} :
    @Engelking.FirstCountable X (⊥ : TopologicalSpace X) := by
  show @Engelking.character X ⊥ ≤ Cardinal.aleph0
  refine (@character_le_iff X ⊥ _).2 fun x => ?_
  exact (@charAt_le_iff X ⊥ x _).2
    ⟨({({x} : Set X)} : Set (Set X)), isBaseAt_singleton_of_bot x,
      Cardinal.mk_le_aleph0_iff.2 (Set.countable_singleton _).to_subtype⟩

/-- Engelking 1.1.7. In the discrete topology every set equals its own closure. -/
theorem closure_eq_self_of_bot {X : Type u} (A : Set X) :
    @closure X (⊥ : TopologicalSpace X) A = A := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  exact (isClosed_discrete A).closure_eq

/-- Engelking 1.1.7. In the discrete topology every set equals its own interior. -/
theorem interior_eq_self_of_bot {X : Type u} (A : Set X) :
    @interior X (⊥ : TopologicalSpace X) A = A := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  exact (isOpen_discrete A).interior_eq

end Engelking
