/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Colouring
public import TopologyByExample.Theorems.TinyBundle004

/-!
# Closed sets and coordinate fibres in finite Cantor powers

A closed set that cannot be covered by countably many fibres
of the specified coordinate maps contains a binary tree of closed
pieces. Its branch map is injective in each specified coordinate.
The simultaneous colouring then gives a monochromatic tuple.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.FiniteCutoffs

open Paths

open ScaleSets

variable {I : Type} [Finite I]

/-- The common prefix boxes form a countable family. -/
theorem countable_boxes :
    (⋃ n, range fun z : I → Path ↦ prefixBox z n).Countable := by
  refine countable_iUnion fun n ↦ ?_
  let box (w : I → Fin n → Bool) := {x : I → Path | ∀ i (k : Fin n), x i k = w i k}
  refine (countable_range box).mono ?_
  rintro _ ⟨z, rfl⟩
  refine ⟨fun i k ↦ z i k, ?_⟩
  ext x
  exact ⟨fun h i k hk ↦ h i ⟨k, hk⟩, fun h i k ↦ h i k k.isLt⟩

omit [Finite I] in
private theorem closed_box (z : I → Path) (n : ℕ) : IsClosed (prefixBox z n) := by
  simp only [prefixBox, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply k).comp (continuous_apply i)) continuous_const

private def Small (J : Set I) (K : Set (I → Path)) : Prop :=
  ∃ E : Set Path, E.Countable ∧ ∀ x ∈ K, ∃ i ∈ J, x i ∈ E

private abbrev Piece (J : Set I) := {K : Set (I → Path) // IsClosed K ∧ ¬Small J K}

variable {J : Set I} {K : Set (I → Path)}

/-- Choose outside prescribed fibres and all the small local pieces. -/
private theorem good_point (hk : ¬Small J K) (E : Set Path) (he : E.Countable) :
    ∃ x ∈ K, (∀ i ∈ J, x i ∉ E) ∧ ∀ n, ¬Small J (K ∩ prefixBox x n) := by
  let U := {V ∈ ⋃ n, range fun z : I → Path ↦ prefixBox z n | Small J (K ∩ V)}
  have hu : U.Countable := countable_boxes.mono fun _ h ↦ h.1
  choose A ha hcover using fun V : U ↦ V.property.2
  have : Countable U := hu.to_subtype
  by_contra! hn
  refine hk ⟨E ∪ ⋃ V : U, A V, he.union (countable_iUnion ha), fun x hx ↦ ?_⟩
  by_cases h : ∃ i ∈ J, x i ∈ E
  · obtain ⟨i, hi, hxi⟩ := h
    exact ⟨i, hi, .inl hxi⟩
  push Not at h
  obtain ⟨n, hn⟩ := hn x hx h
  let V : U := ⟨prefixBox x n, mem_iUnion.mpr ⟨n, mem_range_self x⟩, hn⟩
  obtain ⟨i, hi, hxi⟩ := hcover V x ⟨hx, fun _ _ _ ↦ rfl⟩
  exact ⟨i, hi, .inr (mem_iUnion.mpr ⟨V, hxi⟩)⟩

/-- The two children are separated in every specified coordinate.
Within either child all coordinates agree through digit n. -/
private theorem children (n : ℕ) (u : Piece J) :
    ∃ v : Bool → Piece J, (∀ b, (v b).val ⊆ u.val) ∧
      (∀ b, ∀ x ∈ (v b).val, ∀ y ∈ (v b).val, ∀ i, x i n = y i n) ∧
      ∀ b c, ∀ x ∈ (v b).val, ∀ y ∈ (v c).val, ∀ i ∈ J, x i = y i → b = c := by
  obtain ⟨x, -, -, hx⟩ := good_point u.property.2 ∅ countable_empty
  obtain ⟨y, -, hd, hy⟩ := good_point u.property.2 (range x) (countable_range _)
  have diff (i : J) : ∃ k, x i k ≠ y i k :=
    Function.ne_iff.mp fun h ↦ hd i i.property ⟨i, h⟩
  choose k hk using diff
  obtain ⟨m, hm⟩ := (finite_range k).bddAbove
  let d := n + m + 1
  let p (b : Bool) := cond b x y
  let v (b : Bool) : Piece J := ⟨u.val ∩ prefixBox (p b) d,
    u.property.1.inter (closed_box _ _), by cases b <;> first | exact hy d | exact hx d⟩
  refine ⟨v, fun _ ↦ inter_subset_left, ?_, ?_⟩
  · intro b s hs t ht i
    have hn : n < d := by unfold d; omega
    exact (hs.2 i n hn).trans (ht.2 i n hn).symm
  intro b c s hs t ht i hi he
  let j : J := ⟨i, hi⟩
  have hl : k j < d := by
    have := hm (mem_range_self j)
    unfold d
    omega
  have heq : p b i (k j) = p c i (k j) :=
    (hs.2 _ _ hl).symm.trans ((congrFun he _).trans (ht.2 _ _ hl))
  cases b <;> cases c
  · rfl
  · exact (hk j heq.symm).elim
  · exact (hk j heq).elim
  · rfl

private theorem tree (hc : IsClosed K) (hk : ¬Small J K) :
    ∃ f : Path → I → Path, (∀ z, f z ∈ K) ∧
      ∀ i ∈ J, IsEmbedding fun z ↦ f z i := by
  choose v hs ha hd using fun n (u : Piece J) ↦ children n u
  let root : Piece J := ⟨K, hc, hk⟩
  let F (z : Path) := Nat.rec (motive := fun _ ↦ Piece J) root (fun n u ↦ v n u (z n))
  have step (z : Path) (n : ℕ) : F z (n + 1) = v n (F z n) (z n) := rfl
  have point (z : Path) : ∃ x, ∀ n, x ∈ (F z n).val := by
    have hn (n) : (F z n).val.Nonempty := by
      obtain ⟨x, hx, -⟩ := good_point (F z n).property.2 ∅ countable_empty
      exact ⟨x, hx⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ (F z n).val) (fun n ↦ hs n (F z n) (z n)) hn hc.isCompact
      (fun n ↦ (F z n).property.1)
    exact ⟨x, mem_iInter.mp hx⟩
  choose f hf using point
  refine ⟨f, fun z ↦ hf z 0, fun i hi ↦ ?_⟩
  have cont : Continuous fun z ↦ f z i := by
    have same (w z : Path) (n) (h : ∀ j < n, w j = z j) : F w n = F z n := by
      induction n with
      | zero => rfl
      | succ n ih =>
        rw [step, step, h n (Nat.lt_succ_self n), ih (fun j hj ↦ h _ (Nat.lt_succ_of_lt hj))]
    refine continuous_pi fun n ↦ continuous_iff_continuousAt.mpr fun z ↦
      tendsto_nhds_of_eventually_eq ?_
    filter_upwards [(PiNat.isOpen_cylinder (fun _ ↦ Bool) z (n + 1)).mem_nhds
      (PiNat.self_mem_cylinder z _)] with w hw
    have hm := hf w (n + 1)
    rw [same w z _ (PiNat.mem_cylinder_iff.mp hw)] at hm
    exact ha n (F z n) (z n) _ hm _ (hf z (n + 1)) i
  suffices inj : Injective fun z ↦ f z i from (cont.isClosedEmbedding inj).isEmbedding
  intro z w he
  have recover (n) (h : F z n = F w n) : z n = w n := by
    have hm := hf z (n + 1)
    rw [step, h] at hm
    exact hd n (F w n) (z n) (w n) _ hm _ (hf w (n + 1)) i hi he
  funext n
  apply recover
  induction n with
  | zero => rfl
  | succ n ih => rw [step, step, recover n ih, ih]

/-- A closed set omitting tuples of one colour on the coordinates in J
is covered by countably many fibres of those coordinates. -/
theorem Rich.cover {C : Type} {χ : Path → C} (h : Rich χ) (c : C) (hc : IsClosed K)
    (hn : ∀ z ∈ K, ¬∀ i ∈ J, χ (z i) = c) :
    ∃ E : Set Path, E.Countable ∧ ∀ z ∈ K, ∃ i ∈ J, z i ∈ E := by
  by_contra hbad
  obtain ⟨f, hf, he⟩ := tree hc (J := J) hbad
  obtain ⟨z, hz⟩ := h.simultaneous (fun (i : J) t ↦ f t i) (fun i ↦ he i i.property) c
  exact hn _ (hf z) fun i hi ↦ hz ⟨i, hi⟩

end TopologyByExample.Alpha.Transversal.FiniteCutoffs
