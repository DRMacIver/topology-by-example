/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Finite T₀ spaces and their specialization orders

A finite T₀ topology is the upper set topology of its specialization order.
The bridge turns checks on open and closed sets, continuous maps, and separation into checks
on the underlying finite partial order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FiniteT0

/-- Every Alexandrov T₀ topology is the upper set topology for its specialization order.
Finite spaces supply the Alexandrov hypothesis automatically. -/
theorem isUpperSet_specializationOrder (X : Type*) [t : TopologicalSpace X] [T0Space X]
    [AlexandrovDiscrete X] : @Topology.IsUpperSet X t (specializationOrder X).toPreorder := by
  let _ := specializationOrder X
  refine ⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩
  exact isOpen_iff_forall_specializes.trans (by
    change (∀ x y : X, x ⤳ y → y ∈ s → x ∈ s) ↔ IsUpperSet s
    exact ⟨fun h a b hab ha ↦ h b a hab ha, fun h x y hxy hy ↦ h hxy hy⟩)

section UpperSet

variable {X : Type*} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- A closed singleton in the upper set topology is a minimal element, and conversely. -/
theorem isClosed_singleton_iff_isMin (x : X) : IsClosed ({x} : Set X) ↔ IsMin x := by
  rw [Topology.IsUpperSet.isClosed_iff_isLower]
  constructor
  · intro h y hy
    have heq : y = x := mem_singleton_iff.1 (h hy (mem_singleton x))
    exact heq.symm.le
  · intro h a b hab hb
    obtain rfl := mem_singleton_iff.1 hb
    exact mem_singleton_iff.2 (hab.antisymm (h hab))

/-- An open singleton in the upper set topology is a maximal element, and conversely. -/
theorem isOpen_singleton_iff_isMax (x : X) : IsOpen ({x} : Set X) ↔ IsMax x := by
  rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
  constructor
  · intro h y hy
    have heq : y = x := mem_singleton_iff.1 (h hy (mem_singleton x))
    exact heq.le
  · intro h a b hab ha
    subst a
    exact mem_singleton_iff.2 ((h hab).antisymm hab)

/-- In the upper set topology the original order determines whether the space is discrete. -/
theorem discreteTopology_iff_le_eq : DiscreteTopology X ↔ ∀ a b : X, a ≤ b → a = b := by
  rw [discreteTopology_iff_isOpen_singleton]
  constructor
  · intro h a b hab
    exact hab.antisymm (isOpen_singleton_iff_isMax a |>.1 (h a) hab)
  · intro h a
    exact (isOpen_singleton_iff_isMax a).2 fun _ hab ↦ (h _ _ hab).symm.le

omit [TopologicalSpace X] [Topology.IsUpperSet X] in
private theorem exists_isMin_le [Finite X] (x : X) : ∃ m, IsMin m ∧ m ≤ x := by
  obtain ⟨m, hxm, hm⟩ := Finite.exists_le_maximal (α := Xᵒᵈ)
    (p := fun _ ↦ True) (a := OrderDual.toDual x) trivial
  exact ⟨OrderDual.ofDual m, fun _ hy ↦ hm.2 trivial hy, hxm⟩

/-- Distinct minimal elements cannot have a common upper bound in a normal finite poset.
Conversely, this uniqueness condition suffices to separate disjoint closed sets. -/
theorem normalSpace_iff_unique_minimum_below [Finite X] :
    NormalSpace X ↔ ∀ x a b : X, IsMin a → IsMin b → a ≤ x → b ≤ x → a = b := by
  constructor
  · intro h x a b ha hb hax hbx
    by_contra hab
    have hdisj : Disjoint ({a} : Set X) {b} := by
      simpa using hab
    obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
      h.normal _ _ ((isClosed_singleton_iff_isMin a).2 ha)
        ((isClosed_singleton_iff_isMin b).2 hb) hdisj
    exact Set.disjoint_left.1 hUV
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU hax (haU (mem_singleton a)))
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV hbx (hbV (mem_singleton b)))
  · intro h
    refine ⟨fun s t hs ht hst ↦ ?_⟩
    refine ⟨↑(upperClosure s), ↑(upperClosure t), ?_, ?_, subset_upperClosure,
      subset_upperClosure, Set.disjoint_left.2 ?_⟩
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (upperClosure s).upper
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (upperClosure t).upper
    · intro x hx₁ hx₂
      obtain ⟨a, ha, hax⟩ := mem_upperClosure.1 hx₁
      obtain ⟨b, hb, hbx⟩ := mem_upperClosure.1 hx₂
      obtain ⟨a₀, ha₀, ha₀a⟩ := exists_isMin_le a
      obtain ⟨b₀, hb₀, hb₀b⟩ := exists_isMin_le b
      have heq : a₀ = b₀ := h x a₀ b₀ ha₀ hb₀ (ha₀a.trans hax) (hb₀b.trans hbx)
      exact Set.disjoint_left.1 hst
        (Topology.IsUpperSet.isClosed_iff_isLower.1 hs ha₀a ha)
        (heq ▸ (Topology.IsUpperSet.isClosed_iff_isLower.1 ht hb₀b hb))

/-- Two disjoint closed sets in a normal finite poset are separated by clopen sets. -/
theorem exists_isClopen_separating [Finite X] [NormalSpace X] {s t : Set X}
    (hs : IsClosed s) (ht : IsClosed t) (hst : Disjoint s t) :
    ∃ U : Set X, IsClopen U ∧ s ⊆ U ∧ Disjoint U t := by
  let U : Set X := {x | ∃ m, IsMin m ∧ m ∈ s ∧ m ≤ x}
  refine ⟨U, ⟨?_, ?_⟩, ?_, ?_⟩
  · refine Topology.IsUpperSet.isClosed_iff_isLower.2 fun y x hxy ⟨m, hm, hms, hmy⟩ ↦ ?_
    obtain ⟨n, hn, hnx⟩ := exists_isMin_le x
    have hmn := normalSpace_iff_unique_minimum_below.1 ‹_› y m n hm hn hmy (hnx.trans hxy)
    exact ⟨m, hm, hms, hmn ▸ hnx⟩
  · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2
      fun _ _ hxy ⟨m, hm, hms, hmx⟩ ↦ ⟨m, hm, hms, hmx.trans hxy⟩
  · intro x hx
    obtain ⟨m, hm, hmx⟩ := exists_isMin_le x
    exact ⟨m, hm, Topology.IsUpperSet.isClosed_iff_isLower.1 hs hmx hx, hmx⟩
  · exact Set.disjoint_left.2 fun x ⟨m, _, hms, hmx⟩ hxt ↦
      Set.disjoint_left.1 hst hms (Topology.IsUpperSet.isClosed_iff_isLower.1 ht hmx hxt)

/-- Complete normality of a poset with the upper set topology means that the points
below any given point are linearly ordered. -/
theorem completelyNormalSpace_iff_comparable_below :
    CompletelyNormalSpace X ↔ ∀ x a b : X, a ≤ x → b ≤ x → a ≤ b ∨ b ≤ a := by
  constructor
  · intro h x a b hax hbx
    by_contra! hab
    have h₁ : Disjoint (closure ({a} : Set X)) {b} := by
      rw [Topology.IsUpperSet.closure_singleton]
      exact Set.disjoint_left.2 fun y hy hyb ↦ hab.2 (mem_singleton_iff.1 hyb ▸ hy)
    have h₂ : Disjoint ({a} : Set X) (closure {b}) := by
      rw [Topology.IsUpperSet.closure_singleton]
      exact Set.disjoint_left.2 fun y hya hy ↦ hab.1 (mem_singleton_iff.1 hya ▸ hy)
    obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
      separatedNhds_iff_disjoint.2 (h.completely_normal h₁ h₂)
    exact Set.disjoint_left.1 hUV
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU hax (haU (mem_singleton a)))
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV hbx (hbV (mem_singleton b)))
  · refine fun h ↦ ⟨fun {s t} h₁ h₂ ↦ separatedNhds_iff_disjoint.1 ?_⟩
    refine ⟨↑(upperClosure s), ↑(upperClosure t), ?_, ?_, subset_upperClosure,
      subset_upperClosure, Set.disjoint_left.2 ?_⟩
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (upperClosure s).upper
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (upperClosure t).upper
    · intro x hx₁ hx₂
      obtain ⟨a, ha, hax⟩ := mem_upperClosure.1 hx₁
      obtain ⟨b, hb, hbx⟩ := mem_upperClosure.1 hx₂
      rcases h x a b hax hbx with hab | hba
      · apply Set.disjoint_left.1 h₂ ha
        rw [Topology.IsUpperSet.closure_eq_lowerClosure]
        exact mem_lowerClosure.2 ⟨b, hb, hab⟩
      · apply Set.disjoint_left.1 h₁ _ hb
        rw [Topology.IsUpperSet.closure_eq_lowerClosure]
        exact mem_lowerClosure.2 ⟨a, ha, hba⟩

/-- Extremal disconnectedness of a finite poset is the dual condition to normality:
each point lies below a unique maximal element. -/
theorem extremallyDisconnected_iff_unique_maximum_above [Finite X] :
    ExtremallyDisconnected X ↔ ∀ x a b : X, IsMax a → IsMax b → x ≤ a → x ≤ b → a = b := by
  constructor
  · intro h x a b ha hb hxa hxb
    have hopen := h.open_closure {a} ((isOpen_singleton_iff_isMax a).2 ha)
    rw [Topology.IsUpperSet.closure_singleton] at hopen
    have hba : b ≤ a := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hopen hxb hxa
    exact (hb hba).antisymm hba
  · intro h
    refine ⟨fun U hU ↦ ?_⟩
    rw [Topology.IsUpperSet.closure_eq_lowerClosure]
    refine Topology.IsUpperSet.isOpen_iff_isUpperSet.2 fun x y hxy hx ↦ ?_
    obtain ⟨a, ha, hxa⟩ := mem_lowerClosure.1 hx
    obtain ⟨m, ham, hm⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := a) trivial
    obtain ⟨n, hyn, hn⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := y) trivial
    have heq := h x m n (fun _ hy ↦ hm.2 trivial hy) (fun _ hy ↦ hn.2 trivial hy)
      (hxa.trans ham) (hxy.trans hyn)
    exact mem_lowerClosure.2 ⟨n, Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU (heq ▸ ham) ha,
      hyn⟩

/-- The upper set topology is preconnected exactly when each pair of points is joined
by a zigzag in the partial order. -/
theorem preconnectedSpace_iff_comparability :
    PreconnectedSpace X ↔ ∀ x y : X, Relation.EqvGen (· ≤ ·) x y := by
  rw [preconnectedSpace_iff_clopen]
  constructor
  · intro h x y
    let C : Set X := {z | Relation.EqvGen (· ≤ ·) x z}
    have hC : IsClopen C := ⟨Topology.IsUpperSet.isClosed_iff_isLower.2
        (fun _ _ hab hz ↦ Relation.EqvGen.trans _ _ _ hz
          (Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ hab))),
      Topology.IsUpperSet.isOpen_iff_isUpperSet.2
        (fun _ _ hab hz ↦ Relation.EqvGen.trans _ _ _ hz (Relation.EqvGen.rel _ _ hab))⟩
    have hx : x ∈ C := Relation.EqvGen.refl x
    rcases h C hC with he | hu
    · rw [he] at hx
      exact hx.elim
    · have hy : y ∈ C := hu.symm ▸ mem_univ _
      exact hy
  · intro h s hs
    obtain rfl | ⟨x, hx⟩ := s.eq_empty_or_nonempty
    · exact Or.inl rfl
    · refine Or.inr (eq_univ_iff_forall.2 fun y ↦ ?_)
      have hreach : ∀ {a b : X}, Relation.EqvGen (· ≤ ·) a b → (a ∈ s ↔ b ∈ s) := by
        intro a b hab
        induction hab with
        | rel a b hle =>
          exact ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hs.isOpen hle,
            Topology.IsUpperSet.isClosed_iff_isLower.1 hs.isClosed hle⟩
        | refl => rfl
        | symm _ _ _ ih => exact ih.symm
        | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂
      exact (hreach (h x y)).1 hx

/-- Connectedness and path connectedness agree in the upper set topology, including the empty
space under the convention that both unbundled properties hold there. -/
theorem pathPreconnectedSpace_iff_preconnectedSpace :
    PathPreconnectedSpace X ↔ PreconnectedSpace X := by
  refine ⟨fun h ↦ let _ := h; inferInstance, fun h ↦ ⟨fun x y ↦ ?_⟩⟩
  have hz := preconnectedSpace_iff_comparability.1 h x y
  induction hz with
  | rel a b hle =>
    have hab : b ⤳ a := Topology.IsUpperSet.specializes_iff_le.2 hle
    exact (hab.joinedIn (F := univ) (mem_univ _) (mem_univ _)).joined.symm
  | refl => exact Joined.refl _
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂

/-- A poset with its upper set topology is hereditarily connected exactly when all
points are comparable. -/
theorem hereditarilyConnectedSpace_iff_comparable :
    HereditarilyConnectedSpace X ↔ ∀ a b : X, a ≤ b ∨ b ≤ a := by
  constructor
  · intro h a b
    let _ := h
    rcases HereditarilyConnectedSpace.specializes_or_specializes a b with hab | hba
    · exact Or.inr (Topology.IsUpperSet.specializes_iff_le.1 hab)
    · exact Or.inl (Topology.IsUpperSet.specializes_iff_le.1 hba)
  · refine fun h ↦ hereditarilyConnectedSpace_iff_isChain_isOpen.2 ?_
    intro U hU V hV _
    by_contra! hUV
    obtain ⟨u, hu, huv⟩ := not_subset.1 hUV.1
    obtain ⟨v, hv, hvu⟩ := not_subset.1 hUV.2
    rcases h u v with huv' | hvu'
    · exact hvu (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU huv' hu)
    · exact huv (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV hvu' hv)

/-- A finite upper set topology is hyperconnected exactly when it has at most one maximal
element. The empty poset satisfies both conditions. -/
theorem preirreducibleSpace_iff_maxima_subsingleton [Finite X] :
    PreirreducibleSpace X ↔ {x : X | IsMax x}.Subsingleton := by
  constructor
  · intro h a ha b hb
    let _ := h
    obtain ⟨x, hx₁, hx₂⟩ := nonempty_preirreducible_inter
      ((isOpen_singleton_iff_isMax a).2 ha) ((isOpen_singleton_iff_isMax b).2 hb)
      (singleton_nonempty a) (singleton_nonempty b)
    exact (mem_singleton_iff.1 hx₁).symm.trans (mem_singleton_iff.1 hx₂)
  · refine fun h ↦ PreirreducibleSpace.of_forall_nonempty_inter
      (fun {_ _} hU hV ⟨u, hu⟩ ⟨v, hv⟩ ↦ ?_)
    obtain ⟨m, hum, hm⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := u) trivial
    obtain ⟨n, hvn, hn⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := v) trivial
    have hmn : m = n := h (fun _ hz ↦ hm.2 trivial hz) (fun _ hz ↦ hn.2 trivial hz)
    exact ⟨m, Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU hum hu,
      hmn.symm ▸ (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV hvn hv)⟩

/-- A finite upper set topology is ultraconnected exactly when it has at most one minimal
element. The empty poset satisfies both conditions. -/
theorem ultraconnectedSpace_iff_minima_subsingleton [Finite X] :
    UltraconnectedSpace X ↔ {x : X | IsMin x}.Subsingleton := by
  constructor
  · intro h a ha b hb
    have hne := h.closure_inter_closure_nonempty a b
    rw [((isClosed_singleton_iff_isMin a).2 ha).closure_eq,
      ((isClosed_singleton_iff_isMin b).2 hb).closure_eq] at hne
    obtain ⟨x, hx₁, hx₂⟩ := hne
    exact (mem_singleton_iff.1 hx₁).symm.trans (mem_singleton_iff.1 hx₂)
  · refine fun h ↦ ⟨fun x y ↦ ?_⟩
    rw [Topology.IsUpperSet.closure_singleton, Topology.IsUpperSet.closure_singleton]
    obtain ⟨m, hm, hmx⟩ := exists_isMin_le x
    obtain ⟨n, hn, hny⟩ := exists_isMin_le y
    have hmn : m = n := h hm hn
    exact ⟨m, hmx, hmn.symm ▸ hny⟩

/-- In a finite upper set topology, normality supplies empty partitions between any
pair of disjoint closed sets. -/
theorem weaklyInfiniteDimensionalSpace_iff_normalSpace [Finite X] :
    WeaklyInfiniteDimensionalSpace X ↔ NormalSpace X := by
  constructor
  · refine fun h ↦ ⟨fun s t hs ht hst ↦ ?_⟩
    obtain ⟨L, hL, _⟩ := h.out (fun _ ↦ s) (fun _ ↦ t) (fun _ ↦ ⟨hs, ht, hst⟩)
    obtain ⟨_, U, V, hU, hV, hd, hsU, htV, _⟩ := hL 0
    exact ⟨U, V, hU, hV, hsU, htV, hd⟩
  · intro h
    let _ := h
    refine ⟨fun A B hAB ↦ ⟨fun _ ↦ ∅, ?_,
      eq_empty_iff_forall_notMem.2 fun _ hx ↦ (mem_iInter.1 hx) 0⟩⟩
    intro n
    obtain ⟨U, hU, hAU, hUB⟩ :=
      exists_isClopen_separating (hAB n).1 (hAB n).2.1 (hAB n).2.2
    exact ⟨isClosed_empty, U, Uᶜ, hU.isOpen, hU.isClosed.isOpen_compl, disjoint_compl_right,
      hAU, fun _ hx hxU ↦ Set.disjoint_left.1 hUB hxU hx, by simp⟩

/-- A poset with the upper set topology is semiregular exactly when all its principal
upper sets are regular open. -/
theorem semiregularSpace_iff_isRegularOpen_Ici :
    SemiregularSpace X ↔ ∀ x : X, IsRegularOpen (Ici x) := by
  constructor
  · intro h x
    obtain ⟨V, hV, hxV, hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
      (mem_Ici.2 le_rfl) (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x))
    have heq : V = Ici x := subset_antisymm hsub fun _ hy ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.1 ((show IsRegularOpen V from hV).isOpen) hy hxV
    exact heq ▸ hV
  · intro h
    refine ⟨isTopologicalBasis_of_isOpen_of_nhds
      (fun U hU ↦ (show IsRegularOpen U from hU).isOpen) ?_⟩
    exact fun x U hx hU ↦ ⟨Ici x, h x, mem_Ici.2 le_rfl,
      fun _ hxy ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU hxy hx⟩

/-- Order test for semiregularity. If every element above `y` has a common upper bound
with `x`, then `x ≤ y`. -/
theorem semiregularSpace_iff_common_upper_bounds :
    SemiregularSpace X ↔
      ∀ x y : X, (∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) → x ≤ y := by
  rw [semiregularSpace_iff_isRegularOpen_Ici]
  have hmem (x y : X) : y ∈ interior (closure (Ici x)) ↔
      ∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w := by
    rw [mem_interior_iff_mem_nhds, Topology.IsUpperSet.nhds_eq_principal_Ici, Filter.mem_principal,
      Topology.IsUpperSet.closure_eq_lowerClosure]
    exact ⟨fun h z hz ↦ mem_lowerClosure.1 (h hz), fun h z hz ↦ mem_lowerClosure.2 (h z hz)⟩
  constructor
  · intro h x y hy
    have hin := (hmem x y).2 hy
    rwa [h x] at hin
  · refine fun h x ↦ subset_antisymm (fun y hy ↦ h x y ((hmem x y).1 hy)) ?_
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x)).subset_interior_iff.2
      subset_closure

end UpperSet

section Topological

variable {X : Type*} [TopologicalSpace X] [T0Space X]

/-- An indiscrete T₀ space has at most one point. -/
theorem indiscreteTopology_iff_subsingleton : IndiscreteTopology X ↔ Subsingleton X := by
  constructor
  · intro h
    let _ := h
    refine ⟨fun a b ↦ Inseparable.eq (inseparable_iff_forall_isOpen.2 fun s hs ↦ ?_)⟩
    rcases (IndiscreteTopology.isOpen_iff s).1 hs with rfl | rfl
    · simp
    · simp
  · intro h
    let _ := h
    infer_instance

variable [Finite X]

/-- A finite T₀ space has a closed point exactly when it is nonempty. -/
theorem hasClosedPoint_iff_nonempty : HasClosedPoint X ↔ Nonempty X := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  refine ⟨fun ⟨⟨x, _⟩⟩ ↦ ⟨x⟩, fun ⟨x⟩ ↦ ?_⟩
  obtain ⟨m, hm, _⟩ := exists_isMin_le x
  exact ⟨⟨m, (isClosed_singleton_iff_isMin m).2 hm⟩⟩

/-- A finite T₀ space has an isolated point exactly when it is nonempty. -/
theorem hasIsolatedPoint_iff_nonempty : HasIsolatedPoint X ↔ Nonempty X := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  refine ⟨fun ⟨⟨x, _⟩⟩ ↦ ⟨x⟩, fun ⟨x⟩ ↦ ?_⟩
  obtain ⟨m, _, hm⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := x) trivial
  exact ⟨⟨m, (isOpen_singleton_iff_isMax m).2 fun _ hy ↦ hm.2 trivial hy⟩⟩

omit [T0Space X] in
/-- For a finite space, discreteness and the T₁ property are equivalent. -/
theorem discreteTopology_iff_t1Space : DiscreteTopology X ↔ T1Space X :=
  ⟨fun h ↦ let _ := h; inferInstance, fun h ↦ let _ := h; inferInstance⟩

/-- A homogeneous finite T₀ space is discrete, and every discrete space is homogeneous. -/
theorem homogeneousSpace_iff_discreteTopology : HomogeneousSpace X ↔ DiscreteTopology X := by
  classical
  exact ⟨fun h ↦ let _ := h; HomeoGroups.finite_t0_homogeneous_discrete,
    fun h ↦ let _ := h; ⟨fun x y ↦ ⟨HomeoGroups.discreteHomeomorph (Equiv.swap x y),
      Equiv.swap_apply_left x y⟩⟩⟩

/-- A strongly two-homogeneous finite T₀ space is discrete. -/
theorem stronglyTwoHomogeneousSpace_iff_discreteTopology :
    StronglyTwoHomogeneousSpace X ↔ DiscreteTopology X := by
  refine ⟨fun h ↦ ?_, fun h ↦ let _ := h; HomeoGroups.discrete_stronglyTwoHomogeneous⟩
  let _ := h
  let _ := HomeoGroups.stronglyTwoHomogeneous_bihomogeneous (X := X)
  exact homogeneousSpace_iff_discreteTopology.1 ⟨fun x y ↦ by
    obtain ⟨f, hxy, _⟩ := BihomogeneousSpace.out x y
    exact ⟨f, hxy⟩⟩

omit [T0Space X] in
/-- Normality and full T₄ coincide on finite spaces. -/
theorem fullyT4Space_iff_normalSpace : FullyT4Space X ↔ NormalSpace X :=
  ⟨fun h ↦ let _ := h; inferInstance, fun h ↦ let _ := h;
    fullyT4Space_of_normalSpace_of_paracompactSpace⟩

/-- The intersection of the smallest open and closed sets containing a point in an Alexandrov
T₀ space is its singleton. -/
theorem tdSpace : TDSpace X := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  refine ⟨fun x ↦ ⟨Ici x, Iic x, Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x),
    Topology.IsUpperSet.isClosed_iff_isLower.2 (IsLowerSet.Iic x), ?_⟩⟩
  ext y
  constructor
  · intro hy
    obtain rfl := mem_singleton_iff.1 hy
    exact ⟨mem_Ici.2 le_rfl, mem_Iic.2 le_rfl⟩
  · exact fun ⟨h₁, h₂⟩ ↦ mem_singleton_iff.2 (h₂.antisymm h₁)

/-- Every finite T₀ space is scattered. -/
theorem scatteredSpace : ScatteredSpace X := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  exact Topology.IsUpperSet.scatteredSpace

end Topological

end TopologyByExample.FiniteT0
