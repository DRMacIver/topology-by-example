/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.SpecializationContractions
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PairLoops

/-!
# Relative contractions without simply connected neighbourhoods

A sequence of nested tails contracts one level at a time. Every neighbourhood
of the limit point nevertheless has a retract homeomorphic to the pseudocircle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DescendingCircles

/-- The limit point, two increasing chains and two maximal points at each level. -/
inductive Point
  | p
  | r (n : ℕ)
  | c (n : ℕ)
  | tip (n : ℕ) (b : Bool)

open Point

instance : Countable Point := by
  let f : Point → Unit ⊕ ℕ ⊕ ℕ ⊕ (ℕ × Bool)
    | p => .inl ()
    | r n => .inr (.inl n)
    | c n => .inr (.inr (.inl n))
    | tip n b => .inr (.inr (.inr (n, b)))
  exact Function.Injective.countable (f := f) (by
    rintro (_ | _ | _ | _) (_ | _ | _ | _) <;> simp [f])

instance : Nontrivial Point := ⟨p, r 0, by simp⟩

/-- The right chain joins the central chain one level later. -/
def rel : Point → Point → Prop
  | p, r _ => False
  | p, _ => True
  | r i, r j => i ≤ j
  | r i, c j => i < j
  | c i, c j => i ≤ j
  | r i, tip j _ => i ≤ j
  | c i, tip j _ => i ≤ j
  | tip i a, tip j b => i = j ∧ a = b
  | _, _ => False

variable {x y z : Point}

private theorem rel_self (x : Point) : rel x x := by cases x <;> simp [rel]

private theorem rel_trans (h : rel x y) (g : rel y z) : rel x z := by
  cases x <;> cases y <;> cases z <;> simp [rel] at * <;> grind

private theorem rel_antisymm (h : rel x y) (g : rel y x) : x = y := by
  cases x <;> cases y <;> simp [rel] at * <;> grind

instance : TopologicalSpace Point where
  IsOpen U := (∀ x ∈ U, ∀ y, rel x y → y ∈ U) ∧ (p ∈ U → ∃ n, r n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun _ hx _ h ↦ ⟨hu.1 _ hx.1 _ h, hv.1 _ hx.2 _ h⟩, fun hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 hs.1
    obtain ⟨m, hm⟩ := hv.2 hs.2
    exact ⟨max n m, hu.1 _ hn _ (le_max_left _ _), hv.1 _ hm _ (le_max_right _ _)⟩
  isOpen_sUnion S hs := by
    refine ⟨fun _ ⟨u, hu, hx⟩ _ h ↦ ⟨u, hu, (hs u hu).1 _ hx _ h⟩, ?_⟩
    rintro ⟨u, hu, hx⟩
    obtain ⟨n, hn⟩ := (hs u hu).2 hx
    exact ⟨n, u, hu, hn⟩

private theorem spec_iff : y ⤳ x ↔ rel x y := by
  rw [specializes_iff_forall_open]
  refine ⟨fun h ↦ ?_, fun g _ ho hx ↦ ho.1 _ hx _ g⟩
  have ho : IsOpen {z | ¬rel z y} := by
    refine ⟨fun a ha b hab hby ↦ ha (rel_trans hab hby), fun hs ↦ ?_⟩
    cases y with
    | r n => exact ⟨n + 1, Nat.not_succ_le_self n⟩
    | _ => exact (hs trivial).elim
  by_contra hn
  exact h _ ho hn (rel_self y)

instance : T0Space Point := (t0Space_iff_inseparable _).mpr fun _ _ h ↦
  rel_antisymm (spec_iff.mp h.symm.specializes) (spec_iff.mp h.specializes)

private def tail (n : ℕ) : Set Point := {x | ∀ i, x = r i → n ≤ i}

private theorem p_mem (n : ℕ) : p ∈ tail n := by simp [tail]

private theorem tail_upper {n : ℕ} (hx : x ∈ tail n) (h : rel x y) : y ∈ tail n := by
  intro i hi
  subst y
  cases x with
  | r j => exact (hx j rfl).trans h
  | _ => contradiction

private theorem tail_open (n : ℕ) : IsOpen (tail n) :=
  ⟨fun _ hx _ h ↦ tail_upper hx h, fun _ ↦ ⟨n, by simp [tail]⟩⟩

private theorem tail_sub {W : Set Point} (hw : W ∈ 𝓝 p) : ∃ n, tail n ⊆ W := by
  obtain ⟨U, hu, ho, hp⟩ := mem_nhds_iff.mp hw
  obtain ⟨n, hn⟩ := ho.2 hp
  refine ⟨n, fun x hx ↦ hu ?_⟩
  cases x with
  | r i => exact ho.1 _ hn _ (hx i rfl)
  | _ => exact ho.1 _ hp _ trivial

private def shift : Point → Point
  | r n => r (n - 1)
  | x => x

private def cross : Point → Point
  | r n => c n
  | x => x

private theorem shift_cont : Continuous shift := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨fun x hx y h ↦ hu.1 _ hx _ ?_, fun hp ↦ ?_⟩
  · cases x <;> cases y <;> simp [shift, rel] at * <;> omega
  obtain ⟨n, hn⟩ := hu.2 hp
  exact ⟨n + 1, hn⟩

private theorem cross_cont : Continuous cross := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨fun x hx y h ↦ hu.1 _ hx _ ?_, fun hp ↦ ?_⟩
  · cases x <;> cases y <;> simp [cross, rel] at * <;> omega
  exact ⟨0, hu.1 p hp (c 0) trivial⟩

private theorem shift_mem {n : ℕ} (hx : x ∈ tail (n + 1)) : shift x ∈ tail n := by
  intro i hi
  cases x with
  | r j => rw [← r.inj hi]; exact Nat.le_sub_one_of_lt (hx j rfl)
  | _ => contradiction

private theorem cross_mem (n : ℕ) (x : Point) : cross x ∈ tail n := by
  cases x <;> simp [cross, tail]

private theorem shift_cross {n : ℕ} (hx : x ∈ tail (n + 1)) : rel (shift x) (cross x) := by
  cases x with
  | r i => exact Nat.sub_lt ((Nat.zero_le n).trans_lt (hx i rfl)) Nat.one_pos
  | _ => exact rel_self _

/-- The inclusion of the next tail contracts by three specialisation jumps. -/
theorem lc : LocallyContractibleSpace Point := by
  intro x U hu
  by_cases he : x = p
  · subst x
    obtain ⟨n, hn⟩ := tail_sub hu
    have hsub : tail (n + 1) ⊆ U := fun x hx ↦ hn fun i hi ↦
      (Nat.le_succ n).trans (hx i hi)
    refine ⟨_, hsub, (tail_open _).mem_nhds (p_mem _), ⟨⟨p, hn (p_mem n)⟩, ?_⟩⟩
    let s : C(tail (n + 1), U) :=
      ⟨fun y ↦ ⟨shift y.val, hn (shift_mem y.property)⟩,
        (shift_cont.comp continuous_subtypeVal).subtype_mk _⟩
    let t : C(tail (n + 1), U) :=
      ⟨fun y ↦ ⟨cross y.val, hn (cross_mem n y)⟩,
        (cross_cont.comp continuous_subtypeVal).subtype_mk _⟩
    have hs : (ContinuousMap.inclusion hsub).Homotopic s :=
      SpecializationContractions.homotopic_of_specializes fun y ↦
        (subtype_specializes_iff _ _).mpr (spec_iff.mpr (by
          change rel (shift y.val) y.val
          cases y.val <;> simp [rel, shift]))
    have ht : t.Homotopic s :=
      SpecializationContractions.homotopic_of_specializes fun y ↦
        (subtype_specializes_iff _ _).mpr (spec_iff.mpr (shift_cross y.property))
    refine (hs.trans ht.symm).trans (SpecializationContractions.homotopic_of_specializes ?_)
    intro y
    exact (subtype_specializes_iff _ _).mpr (spec_iff.mpr (show rel p (cross y.val) by
      cases y.val <;> trivial))
  let A := {y | rel x y}
  have ha : IsOpen A := by
    refine ⟨fun _ hx _ h ↦ rel_trans hx h, fun hp ↦ ?_⟩
    cases x <;> contradiction
  have hx : x ∈ A := rel_self _
  have hi : A ⊆ U := by
    obtain ⟨W, hw, ho, h⟩ := mem_nhds_iff.mp hu
    exact fun _ hy ↦ hw (ho.1 _ h _ hy)
  have : ContractibleSpace A := SpecializationContractions.contractible_of_extremum
    ⟨x, hx⟩ (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (spec_iff.mpr y.property))
  exact ⟨A, hi, ha.mem_nhds hx, (id_nullhomotopic A).comp_right (ContinuousMap.inclusion hi)⟩


open TwoTops

/-- Labels for the two lower points of the pseudocircle. -/
abbrev Label := Multiplicative (ZMod 2)

private def other : Label := Multiplicative.ofAdd 1

private theorem other_ne : other ≠ 1 := fun h ↦ one_ne_zero
  (show (1 : ZMod 2) = 0 from congrArg Multiplicative.toAdd h)

private def branch (n : ℕ) : TwoTops Label → Point
  | a => tip n false
  | b => tip n true
  | TwoTops.lower s => if s = 1 then p else r n

private theorem continuous_branch (n : ℕ) : Continuous (branch n) := by
  apply continuous_def.mpr
  intro U hu s hs
  change (if s = 1 then p else r n) ∈ U at hs
  split at hs
  · exact ⟨hu.1 _ hs (tip n false) trivial, hu.1 _ hs (tip n true) trivial⟩
  exact ⟨hu.1 _ hs (tip n false) le_rfl, hu.1 _ hs (tip n true) le_rfl⟩

private def collapse (n : ℕ) : Point → TwoTops Label
  | p => lower 1
  | r m => if m = n then lower other else a
  | c m => if m ≤ n then lower 1 else a
  | tip m d => if m = n ∧ d = true then b else a

private theorem retract (n : ℕ) : Function.LeftInverse (collapse n) (branch n) := by
  rintro (_ | _ | i)
  · simp [branch, collapse]
  · simp [branch, collapse]
  have hi : i = 1 ∨ i = other :=
    ((show ∀ t : ZMod 2, t = 0 ∨ t = 1 by decide) i.toAdd).imp
      (fun h ↦ Multiplicative.toAdd.injective h)
      (fun h ↦ Multiplicative.toAdd.injective h)
  rcases hi with rfl | rfl <;> simp [branch, collapse, other_ne]

private theorem collapse_upper {n : ℕ} {U : Set (TwoTops Label)} (hu : IsOpen U)
    (hx : x ∈ tail n) (h : rel x y) (he : collapse n x ∈ U) : collapse n y ∈ U := by
  have h₁ : TwoTops.lower (1 : Label) ∈ U → a ∈ U ∧ b ∈ U := hu 1
  have h₂ : TwoTops.lower other ∈ U → a ∈ U ∧ b ∈ U := hu other
  cases x <;> cases y <;> simp [rel, collapse, tail] at h he hx ⊢ <;> grind

private theorem continuous_collapse {n : ℕ} {W : Set Point} (hw : W ⊆ tail n) :
    Continuous (fun x : W ↦ collapse n x.val) := by
  apply continuous_def.mpr
  intro U hu
  have ho : IsOpen (tail n ∩ collapse n ⁻¹' U) := by
    refine ⟨fun x hx y hy ↦ ⟨tail_upper hx.1 hy, collapse_upper hu hx.1 hy hx.2⟩, fun hp ↦ ?_⟩
    have ha := (hu 1 hp.2).1
    exact ⟨n + 1, by simp [tail], by simpa [collapse] using ha⟩
  convert ho.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ W)) using 1
  ext x
  exact ⟨fun h ↦ ⟨hw x.property, h⟩, fun h ↦ h.2⟩

/-- Each neighbourhood of the limit point retracts onto a pseudocircle. -/
theorem circle_retract {W : Set Point} (hw : W ∈ 𝓝 p) :
    ∃ i : C(TwoTops Label, W), ∃ q : C(W, TwoTops Label), Function.LeftInverse q i := by
  classical
  obtain ⟨m, hm⟩ := tail_sub hw
  have hex : ∃ n, r n ∈ W := ⟨m, hm (by simp [tail])⟩
  let n := Nat.find hex
  have hs : W ⊆ tail n := by
    intro x hx i hi
    subst x
    exact Nat.find_min' hex hx
  have hi (s : TwoTops Label) : branch n s ∈ W := by
    cases s with
    | a | b => exact hm (by simp [branch, tail])
    | lower s =>
      simp only [branch]
      split
      · exact mem_of_mem_nhds hw
      exact Nat.find_spec hex
  exact ⟨⟨fun s ↦ ⟨_, hi s⟩, (continuous_branch n).subtype_mk hi⟩,
    ⟨_, continuous_collapse hs⟩, retract n⟩

/-- The limit point has no simply connected neighbourhood. -/
theorem not_weak : ¬LocalHomotopy.WeakLocalSimple Point := by
  intro h
  obtain ⟨W, hw, hs⟩ := h p
  obtain ⟨i, q, he⟩ := circle_retract hw
  have : Subsingleton (FundamentalGroup (TwoTops Label) a) := by
    apply LocalHomotopy.subsingleton_of_loops
    intro γ
    exact LocalHomotopy.contract_section i q he a univ
      (fun _ _ ↦ SimplyConnectedSpace.paths_homotopic _ _) γ (fun _ ↦ trivial)
  obtain ⟨f, hf⟩ := TwoTops.quotient (G := Label)
  exact not_subsingleton Label hf.subsingleton

/-- The two minimal points witness compactness. -/
theorem compact : CompactSpace Point := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_univ (r 0)))
  refine ⟨{i, j}, fun x _ ↦ ?_⟩
  cases x with
  | r k => exact mem_biUnion (by simp : j ∈ ({i, j} : Finset _)) ((hu j).1 _ hj _ (Nat.zero_le k))
  | _ => exact mem_biUnion (by simp : i ∈ ({i, j} : Finset _)) ((hu i).1 _ hi _ trivial)

end TopologyByExample.DescendingCircles
