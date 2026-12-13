/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Euler
public import TopologyByExample.Slices.FiniteT0.Stong
public import TopologyByExample.Slices.FiniteT0.UpperBoundDefs

/-!
# Valid clauses from H-space structures and Euler characteristics

In a finite partial order in which every point lies below a unique maximal point, the chains
strictly above a non-maximal point form a cone on that maximal point and have chain sum zero, so
the Euler number counts the maximal points (`one_sub_chainSum_eq_card_isMax`). Extremally
disconnected finite T₀ spaces are of this kind, and normal ones are of the order-dual kind, so a
nonempty such space has nonzero Euler characteristic. In such a space the points below a maximal
point (dually, above a minimal point) form a clopen subspace deforming onto that point, which
gives an H-space structure.

A connected finite T₀ H-space is contractible, so it dismantles to a point, has the fixed-point
property and has Euler characteristic one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.UpperBound

open Set Topology FiniteT0

/-! ### Chain sums of cones -/

section Chains

variable {β : Type*} [PartialOrder β]

/-- A finite set with a greatest element has chain sum zero. -/
theorem chainSum_eq_zero_of_le {s : Finset β} {g : β} (hg : g ∈ s) (hle : ∀ x ∈ s, x ≤ g) :
    chainSum (· ≤ ·) s = 0 := by
  classical
  rw [chainSum_eq_erase (· ≤ ·) hg fun x hx h ↦ le_antisymm (hle x hx) h]
  have : (s.erase g).filter (· ≤ g) = s.erase g :=
    Finset.filter_true_of_mem fun x hx ↦ hle x (Finset.mem_of_mem_erase hx)
  rw [this, sub_self]

/-- If every point of a finite partial order lies below a unique maximal point, its Euler number
counts the maximal points. -/
theorem one_sub_chainSum_eq_card_isMax [Fintype β] [DecidablePred fun b : β ↦ IsMax b]
    (h : ∀ x a b : β, IsMax a → IsMax b → x ≤ a → x ≤ b → a = b) :
    1 - chainSum (· ≤ ·) (Finset.univ : Finset β) =
      ((Finset.univ.filter fun b : β ↦ IsMax b).card : ℤ) := by
  classical
  rw [one_sub_chainSum_eq_sum, Finset.card_filter]
  push_cast
  refine Finset.sum_congr rfl fun b _ ↦ ?_
  by_cases hb : IsMax b
  · simp only [hb, ↓reduceIte]
    rw [Finset.filter_false_of_mem fun c _ hbc ↦ hb.not_lt hbc, chainSum_empty]
  · simp only [hb, ↓reduceIte]
    obtain ⟨c, hbc⟩ := not_isMax_iff.mp hb
    obtain ⟨a, hca, ha⟩ := Finite.exists_le_maximal (p := fun _ : β ↦ True) trivial (a := c)
    have ha' : IsMax a := fun y hy ↦ ha.2 trivial hy
    refine chainSum_eq_zero_of_le (g := a)
      (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hbc.trans_le hca⟩) fun y hy ↦ ?_
    have hby : b < y := (Finset.mem_filter.mp hy).2
    obtain ⟨a', hya', ha''⟩ := Finite.exists_le_maximal (p := fun _ : β ↦ True) trivial (a := y)
    have hm : IsMax a' := fun z hz ↦ ha''.2 trivial hz
    rw [h b a a' ha' hm (hbc.le.trans hca) (hby.le.trans hya')]
    exact hya'

/-- A nonempty finite partial order in which every point lies below a unique maximal point has
positive Euler number. -/
theorem one_sub_chainSum_pos [Fintype β] [Nonempty β]
    (h : ∀ x a b : β, IsMax a → IsMax b → x ≤ a → x ≤ b → a = b) :
    0 < 1 - chainSum (· ≤ ·) (Finset.univ : Finset β) := by
  classical
  rw [one_sub_chainSum_eq_card_isMax h]
  obtain ⟨x⟩ := ‹Nonempty β›
  obtain ⟨a, -, ha⟩ := Finite.exists_le_maximal (p := fun _ : β ↦ True) trivial (a := x)
  exact_mod_cast Finset.card_pos.mpr
    ⟨a, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun y hy ↦ ha.2 trivial hy⟩⟩

end Chains

/-! ### Euler numbers -/

variable {α : Type} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α] [Finite α]

/-- The empty space has vanishing Euler characteristic. -/
theorem eulerCharacteristicZeroSpace_of_isEmpty [IsEmpty α] : EulerCharacteristicZeroSpace α := by
  have := t0Space_of_isUpperSet (α := α)
  let := Fintype.ofFinite α
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_eq_chainSum_le,
    Finset.univ_eq_empty, chainSum_empty, sub_self]

/-- A nonempty extremally disconnected finite space with the topology of upper sets has nonzero
Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace_of_extremallyDisconnected [Nonempty α]
    [ExtremallyDisconnected α] : ¬ EulerCharacteristicZeroSpace α := by
  have := t0Space_of_isUpperSet (α := α)
  let := Fintype.ofFinite α
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_eq_chainSum_le]
  have h := (extremallyDisconnected_iff_unique_maximum_above (X := α)).mp ‹_›
  exact (one_sub_chainSum_pos h).ne'

/-- A nonempty normal finite space with the topology of upper sets has nonzero Euler
characteristic. -/
theorem not_eulerCharacteristicZeroSpace_of_normalSpace [Nonempty α] [NormalSpace α] :
    ¬ EulerCharacteristicZeroSpace α := by
  have := t0Space_of_isUpperSet (α := α)
  let := Fintype.ofFinite α
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_eq_chainSum_le,
    ← chainSum_swap]
  have h := (normalSpace_iff_unique_minimum_below (X := α)).mp ‹_›
  exact (one_sub_chainSum_pos (β := αᵒᵈ) fun x a b ha hb hxa hxb ↦ h x a b ha hb hxa hxb).ne'

/-- A nonempty contractible finite space with the topology of upper sets has nonzero Euler
characteristic. -/
theorem not_eulerCharacteristicZeroSpace_of_contractibleSpace [ContractibleSpace α] :
    ¬ EulerCharacteristicZeroSpace α := by
  have := t0Space_of_isUpperSet (α := α)
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, ← ratEulerSum_card_eq_eulerNumber,
    ratEulerSum_of_contractible α Nat.card_pos]
  exact one_ne_zero

/-! ### H-space structures -/

omit [Finite α] in
/-- A clopen subspace with a greatest point gives an H-space structure. -/
theorem admitsHSpaceStructure_of_isGreatest {s : Set α} (hup : IsUpperSet s)
    (hlow : IsLowerSet s) {g : α} (hg : g ∈ s) (hle : ∀ x ∈ s, x ≤ g) :
    AdmitsHSpaceStructure α := by
  have hcl : IsClopen s := ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr hlow,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hup⟩
  have hrel := homotopicRel_of_le (f := ContinuousMap.id s)
    (g := ContinuousMap.const s ⟨g, hg⟩) fun x ↦ show x ≤ (⟨g, hg⟩ : s) from hle x x.property
  have hH : (ContinuousMap.id s).HomotopicRel (ContinuousMap.const s ⟨g, hg⟩)
      {(⟨g, hg⟩ : s)} :=
    hrel.symm.mono' fun x hx ↦ (mem_singleton_iff.mp hx : x = _)
  obtain ⟨⟨hs⟩⟩ := admitsHSpaceStructure_of_homotopicRel_const _ hH
  exact ⟨⟨FiniteT0.hSpaceOfClopenSubtype hcl hs⟩⟩

omit [Finite α] in
/-- A clopen subspace with a least point gives an H-space structure. -/
theorem admitsHSpaceStructure_of_isLeast {s : Set α} (hup : IsUpperSet s)
    (hlow : IsLowerSet s) {m : α} (hm : m ∈ s) (hle : ∀ x ∈ s, m ≤ x) :
    AdmitsHSpaceStructure α := by
  have hcl : IsClopen s := ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr hlow,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hup⟩
  have hrel := homotopicRel_of_le (f := ContinuousMap.const s (⟨m, hm⟩ : s))
    (g := ContinuousMap.id s) fun x ↦ show (⟨m, hm⟩ : s) ≤ x from hle x x.property
  have hH : (ContinuousMap.id s).HomotopicRel (ContinuousMap.const s ⟨m, hm⟩)
      {(⟨m, hm⟩ : s)} :=
    hrel.mono' fun x hx ↦ ((mem_singleton_iff.mp hx).symm : _ = x)
  obtain ⟨⟨hs⟩⟩ := admitsHSpaceStructure_of_homotopicRel_const _ hH
  exact ⟨⟨FiniteT0.hSpaceOfClopenSubtype hcl hs⟩⟩

/-- A nonempty extremally disconnected finite space with the topology of upper sets admits an
H-space structure. -/
theorem admitsHSpaceStructure_of_extremallyDisconnected [Nonempty α] [ExtremallyDisconnected α] :
    AdmitsHSpaceStructure α := by
  have h := (extremallyDisconnected_iff_unique_maximum_above (X := α)).mp ‹_›
  obtain ⟨x⟩ := ‹Nonempty α›
  obtain ⟨M, -, hM⟩ := Finite.exists_le_maximal (p := fun _ : α ↦ True) trivial (a := x)
  have hM' : IsMax M := fun y hy ↦ hM.2 trivial hy
  have hup : IsUpperSet (Iic M) := fun a b hab ha ↦ by
    obtain ⟨M', hbM', hM''⟩ := Finite.exists_le_maximal (p := fun _ : α ↦ True) trivial (a := b)
    have hm : IsMax M' := fun y hy ↦ hM''.2 trivial hy
    rw [mem_Iic, h a M M' hM' hm ha (hab.trans hbM')]
    exact hbM'
  exact admitsHSpaceStructure_of_isGreatest hup (IsLowerSet.Iic M) le_rfl fun _ hx ↦ hx

/-- A nonempty normal finite space with the topology of upper sets admits an H-space
structure. -/
theorem admitsHSpaceStructure_of_normalSpace [Nonempty α] [NormalSpace α] :
    AdmitsHSpaceStructure α := by
  have h := (normalSpace_iff_unique_minimum_below (X := α)).mp ‹_›
  obtain ⟨x⟩ := ‹Nonempty α›
  obtain ⟨m, -, hm⟩ := Finite.exists_le_minimal (p := fun _ : α ↦ True) trivial (a := x)
  have hm' : IsMin m := fun y hy ↦ hm.2 trivial hy
  have hlow : IsLowerSet (Ici m) := fun a b hba ha ↦ by
    obtain ⟨n, hnb, hn⟩ := Finite.exists_le_minimal (p := fun _ : α ↦ True) trivial (a := b)
    have hn' : IsMin n := fun y hy ↦ hn.2 trivial hy
    rw [mem_Ici, h a m n hm' hn' ha (hnb.trans hba)]
    exact hnb
  exact admitsHSpaceStructure_of_isLeast (IsUpperSet.Ici _) hlow le_rfl fun _ hx ↦ hx

/-! ### Connected H-spaces -/

/-- A connected finite H-space with the topology of upper sets is contractible. -/
theorem contractibleSpace_of_admitsHSpaceStructure' [PreconnectedSpace α]
    (h : AdmitsHSpaceStructure α) : ContractibleSpace α :=
  have := t0Space_of_isUpperSet (α := α)
  FiniteT0.contractibleSpace_of_admitsHSpaceStructure h

/-- A contractible finite space with the topology of upper sets has the fixed-point property. -/
theorem fixedPointProperty_of_contractibleSpace [ContractibleSpace α] : FixedPointProperty α := by
  classical
  let := Fintype.ofFinite α
  obtain ⟨e, he⟩ := contractibleSpace_iff_exists_dismantles.mp ‹ContractibleSpace α›
  exact fixedPointProperty_of_dismantles he

/-! ### The clauses -/

/-- The empty space has vanishing Euler characteristic. -/
theorem clause_empty_eulerZero : ClauseValid [(2, false), (22, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_cases h : IsEmpty α
    · exact Or.inr eulerCharacteristicZeroSpace_of_isEmpty
    · exact Or.inl h

/-- A normal finite T₀ space is discrete or has nonzero Euler characteristic. -/
theorem clause_normal_eulerZero_discrete : ClauseValid [(0, true), (8, false), (22, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    rcases isEmpty_or_nonempty α with h | h
    · exact Or.inl inferInstance
    by_cases hn : NormalSpace α
    · exact Or.inr (Or.inr not_eulerCharacteristicZeroSpace_of_normalSpace)
    · exact Or.inr (Or.inl hn)

/-- An extremally disconnected finite T₀ space is discrete or admits an H-space structure. -/
theorem clause_extremallyDisconnected_discrete_hSpace :
    ClauseValid [(0, true), (11, false), (21, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    rcases isEmpty_or_nonempty α with h | h
    · exact Or.inl inferInstance
    by_cases hn : ExtremallyDisconnected α
    · exact Or.inr (Or.inr admitsHSpaceStructure_of_extremallyDisconnected)
    · exact Or.inr (Or.inl hn)

/-- A nonempty normal finite T₀ space admits an H-space structure. -/
theorem clause_normal_empty_hSpace : ClauseValid [(2, true), (8, false), (21, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    rcases isEmpty_or_nonempty α with h | h
    · exact Or.inl h
    by_cases hn : NormalSpace α
    · exact Or.inr (Or.inr admitsHSpaceStructure_of_normalSpace)
    · exact Or.inr (Or.inl hn)

/-- A nonempty extremally disconnected finite T₀ space has nonzero Euler characteristic. -/
theorem clause_extremallyDisconnected_eulerZero_empty :
    ClauseValid [(2, true), (11, false), (22, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    rcases isEmpty_or_nonempty α with h | h
    · exact Or.inl h
    by_cases hn : ExtremallyDisconnected α
    · exact Or.inr (Or.inr not_eulerCharacteristicZeroSpace_of_extremallyDisconnected)
    · exact Or.inr (Or.inl hn)

/-- A connected finite T₀ H-space has the fixed-point property. -/
theorem clause_connected_hSpace_fpp : ClauseValid [(13, false), (19, true), (21, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_cases hc : PreconnectedSpace α
    · by_cases hH : AdmitsHSpaceStructure α
      · have := contractibleSpace_of_admitsHSpaceStructure' hH
        exact Or.inr (Or.inl fixedPointProperty_of_contractibleSpace)
      · exact Or.inr (Or.inr hH)
    · exact Or.inl hc

/-- A connected finite T₀ H-space has nonzero Euler characteristic. -/
theorem clause_connected_hSpace_eulerZero : ClauseValid [(13, false), (21, false), (22, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_cases hc : PreconnectedSpace α
    · by_cases hH : AdmitsHSpaceStructure α
      · have := contractibleSpace_of_admitsHSpaceStructure' hH
        exact Or.inr (Or.inr not_eulerCharacteristicZeroSpace_of_contractibleSpace)
      · exact Or.inr (Or.inl hH)
    · exact Or.inl hc

end TopologyByExample.FinitePoset.UpperBound
