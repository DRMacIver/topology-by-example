/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Connected.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Tactic.Choose

/-!
# Ranked cuts with disjoint closed neighbourhoods

We adapt the conflict induction from TBE-OP-0622. A cut now labels points by
faces of a path with three vertices. The two extreme vertices have disjoint
closures, since no face contains both.

Opposite basic neighbourhoods in a separation must disagree on some coordinate.
To remove one coordinate of minimal rank from consideration we use the path
twice. If no other coordinate witnesses disagreement, first show that no face
can meet both labels. Then prescribe the middle vertex. It can be joined to
every face, so either side of the separation gives a contradiction.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.FilterCuts.Path

private abbrev Vertex := Option Bool
private abbrev Face := Vertex ⊕ Bool

private def verts : Face → Set Vertex
  | .inl v => {v}
  | .inr b => {none, some b}

private theorem inhabited (a : Face) : (verts a).Nonempty := by
  cases a with
  | inl v => exact ⟨v, rfl⟩
  | inr b => exact ⟨none, mem_insert _ _⟩

private def Meets (a b : Face) := (verts a ∩ verts b).Nonempty

private theorem flip {a b : Face} (h : Meets a b) : Meets b a := by
  obtain ⟨v, hv, hw⟩ := h
  exact ⟨v, hw, hv⟩

private theorem middle (a : Face) : ∃ b, Meets a b ∧ Meets b (.inl none) := by
  obtain ⟨v, hv⟩ := inhabited a
  cases v with
  | none => exact ⟨.inl none, ⟨none, hv, rfl⟩, none, rfl, rfl⟩
  | some t =>
    refine ⟨.inr t, ⟨some t, hv, ?_⟩, none, mem_insert _ _, rfl⟩
    exact mem_insert_of_mem _ rfl

private theorem extremes (a : Face) : some false ∈ verts a → some true ∉ verts a := by
  cases a with
  | inl v =>
    intro h h'
    have hf : some false = v := h
    have ht : some true = v := h'
    exact Bool.false_ne_true (Option.some.inj (hf.trans ht.symm))
  | inr b => cases b <;> simp [verts]

variable {I X : Type} (c : I → X → Face)

/-- A patch at x requires the labels of its points to be subfaces of those of x. -/
private def Patch (U : Set X) (x : X) (K : Finset I) : Prop :=
  ∀ y, (∀ i ∈ K, verts (c i y) ⊆ verts (c i x)) → y ∈ U

private abbrev cutTopology : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ K, Patch c U x K
  isOpen_univ _ _ := ⟨∅, fun _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    classical
    obtain ⟨K, hk⟩ := hu x hx.1
    obtain ⟨L, hl⟩ := hv x hx.2
    exact ⟨K ∪ L, fun y hy ↦ ⟨hk y fun i hi ↦ hy i (Finset.mem_union_left _ hi),
      hl y fun i hi ↦ hy i (Finset.mem_union_right _ hi)⟩⟩
  isOpen_sUnion _ hu x hx := by
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨K, hk⟩ := hu U hU x hxU
    exact ⟨K, fun y hy ↦ mem_sUnion.mpr ⟨U, hU, hk y hy⟩⟩

private def side (i : I) (A : Set Vertex) := {x | verts (c i x) ⊆ A}

private theorem side_open (i : I) (A : Set Vertex) :
    @IsOpen X (cutTopology c) (side c i A) := by
  intro x hx
  exact ⟨{i}, fun y hy ↦ (hy i (Finset.mem_singleton_self i)).trans hx⟩

private theorem disj (i : I) (A : Set Vertex) :
    Disjoint (side c i A) (side c i Aᶜ) := by
  refine Set.disjoint_left.mpr fun x hx hy ↦ ?_
  obtain ⟨v, hv⟩ := inhabited (c i x)
  exact hy hv (hx hv)

private theorem side_closure (i : I) (v : Vertex) :
    @closure X (cutTopology c) (side c i {v}) ⊆ {x | v ∈ verts (c i x)} := by
  let := cutTopology c
  have hh : closure (side c i {v}) ⊆ (side c i {v}ᶜ)ᶜ :=
    closure_minimal (Set.disjoint_left.mp (disj c i {v})) (side_open c i _).isClosed_compl
  intro x hx
  by_contra h
  apply hh hx
  intro y hy he
  exact h ((show y = v from he) ▸ hy)

variable {c} {S U V : Set X} {x y : X} {K L : Finset I} {P : I → Prop}

/-- The labels on both patches admit a common vertex at each required coordinate. -/
private def Agree (c : I → X → Face) (P : I → Prop) (x y : X) (K L : Finset I) : Prop :=
  ∀ i ∈ K, i ∈ L → P i → Meets (c i x) (c i y)

private theorem combine (h : Agree c P x y K L) :
    ∃ v : I → Vertex, (∀ i ∈ K, P i → v i ∈ verts (c i x)) ∧
      ∀ i ∈ L, P i → v i ∈ verts (c i y) := by
  classical
  have one (i : I) : ∃ v, (i ∈ K → P i → v ∈ verts (c i x)) ∧
      (i ∈ L → P i → v ∈ verts (c i y)) := by
    by_cases hk : i ∈ K ∧ P i
    · by_cases hl : i ∈ L
      · obtain ⟨v, hx, hy⟩ := h i hk.1 hl hk.2
        exact ⟨v, fun _ _ ↦ hx, fun _ _ ↦ hy⟩
      obtain ⟨v, hv⟩ := inhabited (c i x)
      exact ⟨v, fun _ _ ↦ hv, fun e ↦ (hl e).elim⟩
    obtain ⟨v, hv⟩ := inhabited (c i y)
    exact ⟨v, fun e p ↦ (hk ⟨e, p⟩).elim, fun _ _ ↦ hv⟩
  choose v hv using one
  exact ⟨v, fun i ↦ (hv i).1, fun i ↦ (hv i).2⟩

private def Conflict (c : I → X → Face) (U V : Set X) (P : I → Prop) : Prop :=
  ∀ ⦃x y K L⦄, Patch c U x K → Patch c V y L →
    ∃ i ∈ K, i ∈ L ∧ P i ∧ ¬ Meets (c i x) (c i y)

private theorem first_conflict
    (realize : ∀ (K : Finset I) (v : I → Vertex), ∃ x ∈ S, ∀ t ∈ K, c t x = .inl (v t))
    (hd : ¬(S ∩ (U ∩ V)).Nonempty) : Conflict c U V (fun _ ↦ True) := by
  classical
  intro x y K L hx hy
  by_contra h
  have ha : Agree c (fun _ ↦ True) x y K L := fun i hi hj p ↦
    by_contra fun he ↦ h ⟨i, hi, hj, p, he⟩
  obtain ⟨v, hv, hw⟩ := combine ha
  obtain ⟨z, hz, he⟩ := realize (K ∪ L) v
  refine hd ⟨z, hz, hx z fun i hi ↦ ?_, hy z fun i hi ↦ ?_⟩
  · rw [he i (Finset.mem_union_left _ hi)]
    exact singleton_subset_iff.mpr (hv i hi trivial)
  · rw [he i (Finset.mem_union_right _ hi)]
    exact singleton_subset_iff.mpr (hw i hi trivial)

private def Skip (c : I → X → Face) (r : I → ℕ) (S : Set X) :=
  ∀ (i : I) (K : Finset I) (v : I → Vertex) (a : Face), i ∉ K → (∀ t ∈ K, r i ≤ r t) →
    ∃ x ∈ S, c i x = a ∧ ∀ t ∈ K, c t x = .inl (v t)

variable {r : I → ℕ}

/-- A point with any prescribed face at coordinate i still agrees with the
original patches on all other relevant coordinates. -/
private theorem splice (hu : @IsOpen X (cutTopology c) U)
    (hv : @IsOpen X (cutTopology c) V) (hs : S ⊆ U ∪ V) (skip : Skip c r S)
    (i : I) (hi : ∀ t, P t → r i ≤ r t) (a : Face)
    (h : Agree c (fun t ↦ P t ∧ t ≠ i) x y K L) :
    ∃ z, c i z = a ∧
      ((∃ M, Patch c U z M ∧ Agree c (fun t ↦ P t ∧ t ≠ i) z y M L) ∨
       (∃ M, Patch c V z M ∧ Agree c (fun t ↦ P t ∧ t ≠ i) x z K M)) := by
  classical
  let Q := fun t ↦ P t ∧ t ≠ i
  obtain ⟨v, hK, hL⟩ := combine h
  obtain ⟨z, hz, hzi, he⟩ := skip i ((K ∪ L).filter Q) v a
    (fun e ↦ (Finset.mem_filter.mp e).2.2 rfl)
    (fun t ht ↦ hi t (Finset.mem_filter.mp ht).2.1)
  refine ⟨z, hzi, ?_⟩
  rcases hs hz with hzu | hzv
  · obtain ⟨M, hm⟩ := hu z hzu
    refine .inl ⟨M, hm, fun j _ hj p ↦ ?_⟩
    rw [he j (Finset.mem_filter.mpr ⟨Finset.mem_union_right _ hj, p⟩)]
    exact ⟨v j, rfl, hL j hj p⟩
  · obtain ⟨M, hm⟩ := hv z hzv
    refine .inr ⟨M, hm, fun j hj _ p ↦ ?_⟩
    rw [he j (Finset.mem_filter.mpr ⟨Finset.mem_union_left _ hj, p⟩)]
    exact ⟨v j, hK j hj p, rfl⟩

private theorem at_cut (hP : Conflict c U V P) (hx : Patch c U x K)
    (hy : Patch c V y L) {i : I} (h : Agree c (fun t ↦ P t ∧ t ≠ i) x y K L) :
    ¬ Meets (c i x) (c i y) := by
  obtain ⟨j, hj, hl, hp, hn⟩ := hP hx hy
  by_cases e : j = i
  · exact e ▸ hn
  · exact (hn (h j hj hl ⟨hp, e⟩)).elim

private theorem remove_cut (hu : @IsOpen X (cutTopology c) U)
    (hv : @IsOpen X (cutTopology c) V) (hs : S ⊆ U ∪ V) (skip : Skip c r S)
    (hP : Conflict c U V P) (i : I) (hi : ∀ t, P t → r i ≤ r t) :
    Conflict c U V (fun t ↦ P t ∧ t ≠ i) := by
  have distant {x y : X} {K L : Finset I} (hx : Patch c U x K) (hy : Patch c V y L)
      (h : Agree c (fun t ↦ P t ∧ t ≠ i) x y K L) (a : Face)
      (ha : Meets (c i x) a) (hb : Meets a (c i y)) : False := by
    obtain ⟨z, hz, ⟨M, hm, h'⟩ | ⟨M, hm, h'⟩⟩ := splice hu hv hs skip i hi a h
    · exact at_cut hP hm hy h' (hz.symm ▸ hb)
    · exact at_cut hP hx hm h' (hz.symm ▸ ha)
  intro x y K L hx hy
  by_contra hn
  have h : Agree c (fun t ↦ P t ∧ t ≠ i) x y K L := fun j hj hl hp ↦
    by_contra fun e ↦ hn ⟨j, hj, hl, hp, e⟩
  obtain ⟨z, hz, ⟨M, hm, h'⟩ | ⟨M, hm, h'⟩⟩ := splice hu hv hs skip i hi (.inl none) h
  · obtain ⟨a, ha, hb⟩ := middle (c i y)
    exact distant hm hy h' a (hz.symm ▸ flip hb) (flip ha)
  · obtain ⟨a, ha, hb⟩ := middle (c i x)
    exact distant hx hm h' a ha (hz.symm ▸ hb)

private theorem preconnected (r : I → ℕ)
    (realize : ∀ (K : Finset I) (v : I → Vertex), ∃ x ∈ S, ∀ t ∈ K, c t x = .inl (v t))
    (skip : Skip c r S) :
    @IsPreconnected X (cutTopology c) S := by
  classical
  rintro U V hu hv hs ⟨x, -, hx⟩ ⟨y, -, hy⟩
  by_contra hd
  have high (n : ℕ) : Conflict c U V (fun t ↦ n ≤ r t) := by
    induction n with
    | zero => simpa only [Nat.zero_le] using first_conflict realize hd
    | succ n ih =>
      have avoid (E : Finset I) (he : ∀ i ∈ E, r i = n) :
          Conflict c U V (fun t ↦ n ≤ r t ∧ t ∉ E) := by
        induction E using Finset.induction_on with
        | empty => simpa only [Finset.notMem_empty, not_false_eq_true, and_true] using ih
        | @insert i E _ prev =>
          have hp := prev (fun j hj ↦ he j (Finset.mem_insert_of_mem hj))
          have hi := he i (Finset.mem_insert_self i E)
          have h := remove_cut hu hv hs skip hp i (fun t ht ↦ hi ▸ ht.1)
          simpa only [Finset.mem_insert, not_or, and_assoc, and_left_comm, and_comm] using h
      intro a b K L ha hb
      obtain ⟨t, hk, hl, ⟨ht, hn⟩, ne⟩ :=
        avoid (K.filter fun i ↦ r i = n) (fun _ h ↦ (Finset.mem_filter.mp h).2) ha hb
      exact ⟨t, hk, hl, lt_of_le_of_ne ht (fun h ↦ hn (Finset.mem_filter.mpr ⟨hk, h.symm⟩)), ne⟩
  obtain ⟨K, hk⟩ := hu x hx
  obtain ⟨L, hl⟩ := hv y hy
  obtain ⟨t, ht, -, hh, -⟩ := high (K.sup r + 1) hk hl
  exact Nat.not_succ_le_self _ (hh.trans (Finset.le_sup ht))

/-- The path-cut topology is Urysohn, its nondegenerate connected sets are exactly
the filter members, and self-maps pulling cuts back to cuts are continuous. -/
public theorem topology_of_cuts (c : I → X → Option Bool ⊕ Bool) (r : I → ℕ) (F : Filter X)
    (large : ∀ S ∈ F, Set.Nontrivial S)
    (realize : ∀ S ∈ F, ∀ (K : Finset I) (v : I → Option Bool),
      ∃ x ∈ S, ∀ t ∈ K, c t x = .inl (v t))
    (skip : ∀ S ∈ F, ∀ (i : I) (K : Finset I) (v : I → Option Bool) (a : Option Bool ⊕ Bool),
      i ∉ K → (∀ t ∈ K, r i ≤ r t) →
      ∃ x ∈ S, c i x = a ∧ ∀ t ∈ K, c t x = .inl (v t))
    (sep : ∀ S ∉ F, ∀ x y, x ≠ y → ∃ i, c i x = .inl (some false) ∧ c i y = .inl (some true) ∧
      ∀ z ∈ S, ∃ v, c i z = .inl v) :
    ∃ _ : TopologicalSpace X, T25Space X ∧
      (∀ S : Set X, S ∈ F ↔ IsConnected S ∧ S.Nontrivial) ∧
      ∀ f : X → X, (∀ i, ∃ j, ∀ z, c i (f z) = c j z) → Continuous f := by
  let := cutTopology c
  refine ⟨cutTopology c, ⟨fun x y hxy ↦ ?_⟩, fun S ↦ ⟨fun hs ↦ ?_, fun h ↦ ?_⟩, ?_⟩
  · obtain ⟨i, hx, hy, -⟩ := sep ∅ (fun h ↦ (large _ h).nonempty.ne_empty rfl) x y hxy
    have h₀ : x ∈ side c i {some false} := by simp [side, hx, verts]
    have h₂ : y ∈ side c i {some true} := by simp [side, hy, verts]
    rw [Filter.disjoint_iff]
    refine ⟨_, mem_lift' ((side_open c i _).mem_nhds h₀),
      _, mem_lift' ((side_open c i _).mem_nhds h₂), ?_⟩
    exact Set.disjoint_left.mpr fun z hz hw ↦
      extremes (c i z) (side_closure c i _ hz) (side_closure c i _ hw)
  · exact ⟨⟨(large S hs).nonempty, preconnected r (realize S hs) (skip S hs)⟩, large S hs⟩
  · by_contra hs
    obtain ⟨x, hx, y, hy, hxy⟩ := h.2
    obtain ⟨i, hix, hiy, cover⟩ := sep S hs x y hxy
    let A : Set Vertex := {some false}
    have sub : S ⊆ side c i A ∪ side c i Aᶜ := by
      intro z hz
      obtain ⟨v, hv⟩ := cover z hz
      change verts (c i z) ⊆ A ∨ verts (c i z) ⊆ Aᶜ
      rw [hv, verts, singleton_subset_iff, singleton_subset_iff]
      exact em (v ∈ A)
    obtain ⟨z, -, hz, hw⟩ := h.1.2 _ _ (side_open c i A) (side_open c i Aᶜ) sub
      ⟨x, hx, by simp [side, hix, verts, A]⟩ ⟨y, hy, by simp [side, hiy, verts, A]⟩
    exact Set.disjoint_left.mp (disj c i A) hz hw
  · intro f hf
    classical
    choose g hg using hf
    rw [continuous_def]
    intro U hU x hx
    obtain ⟨K, h⟩ := hU (f x) hx
    refine ⟨K.image g, fun y hy ↦ h (f y) fun i hi ↦ ?_⟩
    rw [hg, hg]
    exact hy (g i) (Finset.mem_image_of_mem g hi)

end TopologyByExample.FilterCuts.Path
