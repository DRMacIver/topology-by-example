/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Pieces
public import Mathlib.Topology.Clopen

/-!
# Many strong anchors if no singleton is available

On every branch retain only the anchor points satisfying a new level
and a new persistent open condition. The disjoint children at a given
level record a bit. The closed-set construction of the Cantor map is
adapted from TopologyByExample.Theorems.CompactAntichainSize.
First countability and local compactness are not needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FirstCountableScott.Piece

variable {X : Type*} [TopologicalSpace X] [T0Space X] [ScottTopologySpace X]
  {W : Window X} {p : Piece W}

/-- The points which can be selected lie in a relatively closed subset
of the original piece that maps continuously onto Cantor space. -/
theorem cantor_of_no_singleton (h : ¬p.HasSingleton)
    (V : Window X) (D : ℕ → Set X) (ho : ∀ n, IsOpen (D n)) (hp : ∀ n, p.Persists (D n)) :
    ∃ F : Set X, Restricts F p.carrier ∧ (∀ x ∈ F, p.Strong V x ∧ ∀ n, x ∈ D n) ∧
      ∃ f : F → ℕ → Bool, Continuous f ∧ Function.Surjective f := by
  let T := {r : Piece W // r.Refines p}
  let root : T := ⟨p, Refines.refl p⟩
  have step (n : ℕ) (t : T) : ∃ child : Bool → T,
      (∀ i, (child i).val.Refines t.val) ∧
      Disjoint (child false).val.carrier (child true).val.carrier ∧
      ∀ i, ∀ x ∈ (child i).val.carrier, p.Anchor x ∧ p.GoodAt V n x ∧ x ∈ D n := by
    obtain ⟨r, hr, hd, hg⟩ := impose V n (ho n) (hp n) t.property
    have hrp := hr.trans t.property
    obtain ⟨l, m, hl, hm, ha⟩ := split_of_no_singleton (fun e ↦ h (e.mono hrp))
    let f : Bool → T := fun b ↦
      if b then ⟨m, hm.trans hrp⟩ else ⟨l, hl.trans hrp⟩
    have sub (i) : (f i).val.Refines r := by
      cases i with
      | false => exact hl
      | true => exact hm
    refine ⟨f, fun i ↦ (sub i).trans hr, ha, ?_⟩
    intro i x hx
    have hy := (sub i).subset hx
    exact ⟨(hg x hy).1, (hg x hy).2, hd hy⟩
  choose child sub apart good using step
  choose C hc he using fun t : T ↦ t.property.closed
  let level : ℕ → Set T := Nat.rec {root} fun n L ↦ ⋃ t ∈ L, range (child n t)
  have fin (n : ℕ) : (level n).Finite := by
    induction n with
    | zero => exact finite_singleton _
    | succ n ih => exact ih.biUnion fun _ _ ↦ finite_range _
  have agree (n) (t : T) (i j : Bool) {x : X}
      (hi : x ∈ (child n t i).val.carrier) (hj : x ∈ (child n t j).val.carrier) : i = j := by
    cases i <;> cases j
    · rfl
    · exact (disjoint_left.mp (apart n t) hi hj).elim
    · exact (disjoint_left.mp (apart n t) hj hi).elim
    · rfl
  have unique (n : ℕ) {x : X} {t u : T} (ht : t ∈ level n) (hu : u ∈ level n)
      (hx : x ∈ t.val.carrier) (hy : x ∈ u.val.carrier) : t = u := by
    induction n generalizing t u with
    | zero => exact (mem_singleton_iff.mp ht).trans (mem_singleton_iff.mp hu).symm
    | succ n ih =>
      obtain ⟨a, ha, i, rfl⟩ := mem_iUnion₂.mp ht
      obtain ⟨b, hb, j, rfl⟩ := mem_iUnion₂.mp hu
      obtain rfl := ih ha hb ((sub n a i).subset hx) ((sub n b j).subset hy)
      rw [agree n a i j hx hy]
  let side (n : ℕ) (b : Bool) := ⋃ t ∈ level n, C (child n t b)
  have closed (n b) : IsClosed (side n b) :=
    (fin n).isClosed_biUnion fun t _ ↦ hc _
  have member {n b x} (hx : x ∈ p.carrier) (h : x ∈ side n b) :
      ∃ t ∈ level n, x ∈ (child n t b).val.carrier := by
    obtain ⟨t, ht, hy⟩ := mem_iUnion₂.mp h
    exact ⟨t, ht, (he _).symm ▸ ⟨hx, hy⟩⟩
  have dis (n : ℕ) {x : X} (hx : x ∈ p.carrier) (h₀ : x ∈ side n false)
      (h₁ : x ∈ side n true) : False := by
    obtain ⟨t, ht, hxt⟩ := member hx h₀
    obtain ⟨u, hu, hyu⟩ := member hx h₁
    obtain rfl := unique n ht hu ((sub n t false).subset hxt) ((sub n u true).subset hyu)
    exact disjoint_left.mp (apart n t) hxt hyu
  let F := p.carrier ∩ ⋂ n, side n false ∪ side n true
  let U (n : ℕ) := (Subtype.val : F → X) ⁻¹' side n true
  have clopen (n) : IsClopen (U n) := by
    have eq : U n = ((Subtype.val : F → X) ⁻¹' side n false)ᶜ := by
      ext x
      exact ⟨fun hx hy ↦ dis n x.property.1 hy hx,
        fun hx ↦ (mem_iInter.mp x.property.2 n).resolve_left hx⟩
    exact ⟨(closed n true).preimage continuous_subtypeVal,
      eq.symm ▸ ((closed n false).preimage continuous_subtypeVal).isOpen_compl⟩
  let f (x : F) (i : ℕ) := (U i).boolIndicator x
  refine ⟨F, ⟨_, isClosed_iInter fun n ↦ (closed n false).union (closed n true), rfl⟩, ?_, f,
    continuous_pi fun n ↦ (continuous_boolIndicator_iff_isClopen _).mpr (clopen n), ?_⟩
  · intro x hx
    have all (n) : p.Anchor x ∧ p.GoodAt V n x ∧ x ∈ D n := by
      have hb : ∃ b, x ∈ side n b := (mem_iInter.mp hx.2 n).elim
        (fun e ↦ ⟨false, e⟩) fun e ↦ ⟨true, e⟩
      obtain ⟨b, hb⟩ := hb
      obtain ⟨t, _, ht⟩ := member hx.1 hb
      exact good n t b x ht
    exact ⟨⟨(all 0).1, fun n ↦ (all n).2.1⟩, fun n ↦ (all n).2.2⟩
  intro a
  let path : ℕ → T := Nat.rec root fun n t ↦ child n t (a n)
  have mem (n : ℕ) : path n ∈ level n := by
    induction n with
    | zero => exact mem_singleton _
    | succ n ih => exact mem_iUnion₂.mpr ⟨path n, ih, a n, rfl⟩
  obtain ⟨x, hx⟩ := Restricts.intersection (fun n ↦ (path n).val.carrier) p.compact
    (fun n ↦ (path n).val.nonempty) fun n ↦ (sub n (path n) (a n)).closed
  have hit (n : ℕ) : x ∈ side n (a n) :=
    mem_iUnion₂.mpr ⟨path n, mem n,
      (show x ∈ p.carrier ∩ C (path (n + 1)) from he _ ▸ hx (n + 1)).2⟩
  have hxF : x ∈ F := by
    refine ⟨hx 0, mem_iInter.mpr fun n ↦ ?_⟩
    cases h : a n with
    | false => exact .inl (h ▸ hit n)
    | true => exact .inr (h ▸ hit n)
  refine ⟨⟨x, hxF⟩, funext fun n ↦ ?_⟩
  rw [Bool.eq_iff_iff]
  refine ((U n).mem_iff_boolIndicator ⟨x, hxF⟩).symm.trans ?_
  change x ∈ side n true ↔ a n = true
  refine ⟨fun ht ↦ ?_, fun h ↦ h ▸ hit n⟩
  exact (Bool.eq_false_or_eq_true (a n)).resolve_right
    fun h ↦ dis n hxF.1 (h ▸ hit n) ht

end TopologyByExample.FirstCountableScott.Piece
