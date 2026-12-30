/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Neighborhood
public import Mathlib.Topology.Compactness.Lindelof
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Symmetric neighbourhoods and coded moves in the strong Choquet game

For each scale choose countably many conjugation controls and a countable
cover by translates at half the scale. Marking the centre gives a move.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChoquetGroup

noncomputable section

variable {G : Type*} [TopologicalSpace G] [Group G]

/-- Open symmetric neighbourhoods of the identity. -/
abbrev Window (G : Type*) [TopologicalSpace G] [Group G] :=
  {U : Set G // IsOpen U ∧ (1 : G) ∈ U ∧ ∀ ⦃x : G⦄, x ∈ U → x⁻¹ ∈ U}

/-- The whole group as a window. -/
@[expose] def full : Window G := ⟨univ, isOpen_univ, trivial, fun _ _ => trivial⟩

theorem one (U : Window G) : (1 : G) ∈ U.val := U.property.2.1

theorem inverse {U : Window G} {x : G} (hx : x ∈ U.val) : x⁻¹ ∈ U.val :=
  U.property.2.2 hx

theorem nh (U : Window G) : U.val ∈ 𝓝 (1 : G) := U.property.1.mem_nhds (one U)

/-- The intersection of two windows. -/
@[expose] def meet (U V : Window G) : Window G :=
  ⟨U.val ∩ V.val, U.property.1.inter V.property.1, ⟨one _, one _⟩,
    fun _ h => ⟨inverse h.1, inverse h.2⟩⟩

/-- The right translate `U * x` of a window. -/
@[expose] def right (x : G) (U : Window G) := {y | y / x ∈ U.val}

/-- The left translate `x * U` of a window. -/
@[expose] def left (x : G) (U : Window G) := {y | x⁻¹ * y ∈ U.val}

theorem mem_right (x : G) (U : Window G) : x ∈ right x U := by
  simpa only [right, mem_ofPred_eq, div_self'] using one U

theorem mem_left (x : G) (U : Window G) : x ∈ left x U := by
  simpa only [left, mem_ofPred_eq, inv_mul_cancel] using one U

theorem right_symm {x y : G} {U : Window G} (h : y ∈ right x U) : x ∈ right y U := by
  simpa only [right, mem_ofPred_eq, inv_div] using inverse (show y / x ∈ U.val from h)

theorem left_symm {x y : G} {U : Window G} (h : y ∈ left x U) : x ∈ left y U := by
  simpa only [left, mem_ofPred_eq, mul_inv_rev, inv_inv] using
    inverse (show x⁻¹ * y ∈ U.val from h)

variable [IsTopologicalGroup G]

theorem window_subset {s : Set G} (hs : s ∈ 𝓝 (1 : G)) : ∃ U : Window G, U.val ⊆ s := by
  obtain ⟨V, hv, ho, h1⟩ := mem_nhds_iff.mp hs
  refine ⟨⟨V ∩ Inv.inv ⁻¹' V, ho.inter (ho.preimage continuous_inv),
    ⟨h1, by simpa only [mem_preimage, inv_one]⟩,
    fun x hx => ⟨hx.2, ?_⟩⟩, inter_subset_left.trans hv⟩
  simpa only [mem_preimage, inv_inv] using hx.1

theorem exists_half (U : Window G) :
    ∃ V : Window G, ∀ ⦃x y : G⦄, x ∈ V.val → y ∈ V.val → x * y ∈ U.val := by
  obtain ⟨s, hs, h⟩ := exists_nhds_split_inv (nh U)
  obtain ⟨V, hv⟩ := window_subset hs
  refine ⟨V, fun x y hx hy => ?_⟩
  simpa only [div_eq_mul_inv, inv_inv] using h _ (hv hx) _ (hv (inverse hy))

/-- A window whose products of two members lie in `U`. -/
def half (U : Window G) : Window G := (exists_half U).choose

theorem multiply (U : Window G) {x y : G} (hx : x ∈ (half U).val)
    (hy : y ∈ (half U).val) : x * y ∈ U.val :=
  (exists_half U).choose_spec hx hy

theorem half_subset (U : Window G) : (half U).val ⊆ U.val := fun _ h => by
  simpa only [mul_one] using multiply U h (one _)

theorem right_trans {x y z : G} {U : Window G}
    (h : y ∈ right x (half U)) (k : z ∈ right y (half U)) : z ∈ right x U := by
  simpa only [right, mem_ofPred_eq, div_mul_div_cancel] using
    multiply U (show z / y ∈ _ from k) (show y / x ∈ _ from h)

theorem left_trans {x y z : G} {U : Window G}
    (h : y ∈ left x (half U)) (k : z ∈ left y (half U)) : z ∈ left x U := by
  change x⁻¹ * z ∈ U.val
  rw [show x⁻¹ * z = (x⁻¹ * y) * (y⁻¹ * z) by
    simp only [mul_assoc, mul_inv_cancel_left]]
  exact multiply U (show x⁻¹ * y ∈ _ from h) (show y⁻¹ * z ∈ _ from k)

theorem right_open (x : G) (U : Window G) : IsOpen (right x U) :=
  U.property.1.preimage (continuous_id.div' (continuous_const (y := x)))

theorem left_open (x : G) (U : Window G) : IsOpen (left x U) :=
  U.property.1.preimage (continuous_const_mul _)

theorem right_subset {x : G} {s : Set G} (h : s ∈ 𝓝 x) :
    ∃ U : Window G, right x U ⊆ s := by
  obtain ⟨U, hu⟩ := window_subset ((continuous_mul_const x).tendsto' 1 x (one_mul x) h)
  refine ⟨U, fun y hy => ?_⟩
  simpa only [div_mul_cancel] using (show y / x * x ∈ s from hu hy)

variable [LindelofSpace G]

omit [IsTopologicalGroup G] in
theorem subcover (V : G → Set G) (ho : ∀ x, IsOpen (V x)) (hv : ∀ x, x ∈ V x) :
    ∃ g : ℕ → G, ∀ y, ∃ i, y ∈ V (g i) := by
  obtain ⟨g, hg⟩ := isLindelof_univ.indexed_countable_subcover V ho
    (fun y _ => mem_iUnion.mpr ⟨y, hv y⟩)
  exact ⟨g, fun y => mem_iUnion.mp (hg (mem_univ y))⟩

/-- Choose countably many small sets that work under all inner automorphisms. -/
theorem conjugates (U : Window G) :
    ∃ V : ℕ → Window G, ∀ x : G, ∃ i, ∀ y ∈ (V i).val, x * y / x ∈ U.val := by
  have loc (x : G) : ∃ W : Set G, IsOpen W ∧ x ∈ W ∧
      ∃ V : Window G, ∀ z ∈ W, ∀ y ∈ V.val, z * y / z ∈ U.val := by
    let f (p : G × G) := p.1 * p.2 / p.1
    have hf : Continuous f := (continuous_fst.mul continuous_snd).div' continuous_fst
    obtain ⟨P, hp, Q, hq, h⟩ := mem_nhds_prod_iff.mp
      ((hf.tendsto' (x, 1) 1 (by simp only [f, mul_one, div_self'])) (nh U))
    obtain ⟨V, hv⟩ := window_subset hq
    exact ⟨interior P, isOpen_interior, mem_interior_iff_mem_nhds.mpr hp, V,
      fun z hz y hy => @h (z, y) ⟨interior_subset hz, hv hy⟩⟩
  choose W ho hw V hv using loc
  obtain ⟨g, hg⟩ := subcover W ho hw
  exact ⟨V ∘ g, fun x => (hg x).imp fun i hi => hv _ _ hi⟩

end

noncomputable section

variable {G : Type*} [TopologicalSpace G]

/-- A move of the first player: a point and a set around it. -/
abbrev Move (G : Type*) := G × Set G

/-- A play may be chosen recursively using the entire finite history. -/
theorem play {Y : Type*} (U : (n : ℕ) → (Fin n → Y) → Set Y)
    (h : ∀ n t, (U n t).Nonempty) : ∃ s : ℕ → Y, ∀ n, s n ∈ U n (fun i => s i) := by
  choose f hf using h
  let F (n : ℕ) (a : ∀ i < n, Y) := f n fun i => a i i.isLt
  let s := Nat.lt_wfRel.wf.fix F
  have he (n) : s n = f n (past s n) := WellFounded.fix_eq _ _ _
  exact ⟨s, fun n => by rw [he]; exact hf _ _⟩

variable [hc : StronglyChoquetSpace G]

/-- Open the replies by taking interiors. This preserves winning. -/
@[expose] def reply (n : ℕ) (t : Fin n → Move G) (p : Move G) : Set G :=
  interior (hc.out.choose n t p)

theorem reply_open (n : ℕ) (t : Fin n → Move G) (p : Move G) :
    IsOpen (reply n t p) := isOpen_interior

theorem legal (n : ℕ) (t : Fin n → Move G) (p : Move G) (hp : p.2 ∈ 𝓝 p.1) :
    reply n t p ∈ 𝓝 p.1 ∧ reply n t p ⊆ p.2 := by
  have h := hc.out.choose_spec.1 n t p hp
  exact ⟨interior_mem_nhds.mpr h.1, interior_subset.trans h.2⟩

theorem win (p : ℕ → Move G) (hp : ∀ n, (p n).2 ∈ 𝓝 (p n).1)
    (hn : ∀ n, (p (n + 1)).2 ⊆ reply n (fun i => p i) (p n)) :
    ∃ x, ∀ n, x ∈ (p n).2 :=
  hc.out.choose_spec.2 p hp fun n => (hn n).trans interior_subset

variable [Group G] [IsTopologicalGroup G] [LindelofSpace G]

/-- A window together with the index of one of countably many centres. -/
abbrev Code (G : Type*) [TopologicalSpace G] [Group G] := Window G × ℕ

omit hc in
theorem centres (U : Window G) : ∃ c : ℕ → G, ∀ y, ∃ i, y ∈ right (c i) (half U) :=
  subcover (fun x => right x (half U)) (fun _ => right_open _ _) (fun _ => mem_right _ _)

/-- The move coded by a window and an index: a centre and the translate of the
halved window to it. -/
@[expose] def move (p : Code G) : Move G :=
  let x := (centres p.1).choose p.2
  (x, right x (half p.1))

omit hc in
theorem move_nhds (p : Code G) : (move p).2 ∈ 𝓝 (move p).1 :=
  (right_open _ _).mem_nhds (mem_right _ _)

omit hc in
theorem refine_right (x : G) (U : Window G) : ∃ i : ℕ, (move (U, i)).2 ⊆ right x U := by
  obtain ⟨i, hi⟩ := (centres U).choose_spec x
  exact ⟨i, fun _ hy => right_trans (right_symm hi) hy⟩

theorem code_reply (n : ℕ) (t : Fin n → Code G) (p : Code G) :
    ∃ U : Window G, right (move p).1 U ⊆ reply n (move ∘ t) (move p) :=
  right_subset (legal _ _ _ (move_nhds p)).1

/-- A window whose translate to the played point lies in the reply to the coded
play. -/
def answer (n : ℕ) (t : Fin n → Code G) (p : Code G) : Window G :=
  (code_reply n t p).choose

theorem answer_subset (n : ℕ) (t : Fin n → Code G) (p : Code G) :
    right (move p).1 (answer n t p) ⊆ reply n (move ∘ t) (move p) :=
  (code_reply n t p).choose_spec

end

end TopologyByExample.ChoquetGroup
