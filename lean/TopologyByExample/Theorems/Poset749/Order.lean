/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
public import TopologyByExample.Theorems.FundamentalGroupMaps

/-!
# Two finite orders with equivalent realizations

Deleting four comparisons from the 27-point example gives a height-two
order. We describe its rooted tree and apply the McCord–Quillen
fibre theorem to the inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationModel.Case749cf4fa

/-! ## The two orders in the 27-point example

The given order has four more comparisons than a two-dimensional
auxiliary order on the same set. In the auxiliary order a spanning
tree of the comparability graph gives the normalization for group
labels.
-/

section

open Function

open FinitePoset EdgePath

/-- Down masks of 749cf4fa210bcd44c962b5025579d45aac9cd03a. -/
def code : Code :=
  ⟨[1, 2, 4, 8, 16, 41, 73, 145, 273, 530, 1044, 2072, 4120, 8198, 16396, 32786, 65548,
    148797, 328893, 600606, 1155295, 2156895, 4259854, 8421398, 29458462, 37818910, 75550750],
    by decide +kernel⟩

/-- Omit 16 and 3 from the lower ideal of 22, and 15 and 4 from that of 23. -/
def reduced : Code :=
  ⟨[1, 2, 4, 8, 16, 41, 73, 145, 273, 530, 1044, 2072, 4120, 8198, 16396, 32786, 65548,
    148797, 328893, 600606, 1155295, 2156895, 4194310, 8388614, 29458462, 37818910, 75550750],
    by decide +kernel⟩

/-- The auxiliary order. -/
abbrev Q := reduced.Space

/-- Point of the auxiliary order with the given label, taken modulo 27. -/
def q (i : ℕ) : Q := ⟨i % 27, Nat.mod_lt _ (by decide : 0 < 27)⟩

/-- The three levels of vertices, edges and faces. -/
def level (x : Q) : ℕ :=
  if x.val < 5 then 0 else if x.val < 17 ∨ x.val = 22 ∨ x.val = 23 then 1 else 2

theorem level_lt : ∀ x y : Q, x < y → level x < level y := by decide +kernel

theorem level_le : ∀ x : Q, level x ≤ 2 := by decide +kernel

/-- Smaller endpoint of an edge, in the original numbering. -/
def lo (e : Q) : Q :=
  q (match e.val with
    | 5 | 6 | 7 | 8 => 0
    | 9 | 13 | 15 | 22 | 23 => 1
    | 10 | 14 | 16 => 2
    | _ => 3)

/-- Larger endpoint of an edge. -/
def hi (e : Q) : Q :=
  q (match e.val with
    | 5 | 6 | 14 | 16 => 3
    | 13 | 22 | 23 => 2
    | _ => 4)

theorem endpoints : ∀ e : Q, level e = 1 → lo e < e ∧ hi e < e ∧
    ∀ x : Q, x < e → x = lo e ∨ x = hi e := by decide +kernel

/-- A tree rooted at vertex 4. The parent of the root itself is immaterial. -/
def parent (x : Q) : Q :=
  match x.val with
  | 0 => q 7
  | 1 => q 9
  | 2 => q 10
  | 3 => q 5
  | 5 => q 0
  | _ => if level x = 1 then hi x else q 4

/-- Tree depth with a common upper bound for the leaf edges. -/
def depth (x : Q) : ℕ :=
  match x.val with
  | 4 => 0
  | 7 | 9 | 10 => 1
  | 0 | 1 | 2 => 2
  | 5 => 3
  | 3 => 4
  | _ => 5

/-- The tree used for the edge-path presentation. -/
def tree : RootedTree (q 4) where
  parent := parent
  depth := depth
  comparable := by decide +kernel
  depth_lt := by decide +kernel

theorem pathConnected_aux : PathConnectedSpace Q := by
  have hj (v : Q) : Joined (q 4) v := by
    have r : Path.Homotopic.Quotient (q 4) v := tree.route v
    induction r using Quotient.inductionOn with
    | h p => exact ⟨p⟩
  exact ⟨⟨q 4⟩, fun x y ↦ (hj x).symm.trans (hj y)⟩

/-- The four edges of the vertex graph in the tree. -/
def Chosen (e : Q) : Prop := e.val = 5 ∨ e.val = 7 ∨ e.val = 9 ∨ e.val = 10

instance (e : Q) : Decidable (Chosen e) := by unfold Chosen; infer_instance

/-- Which pairs have normalized labels. -/
def Marked (x y : Q) : Prop :=
  (level y = 1 ∧ (x = hi y ∨ (Chosen y ∧ x = lo y))) ∨ (level y = 2 ∧ x = q 4)

instance (x y : Q) : Decidable (Marked x y) := by unfold Marked; infer_instance

theorem marked_iff : ∀ x y : Q,
    Marked x y ↔ x < y ∧ (tree.parent x = y ∨ tree.parent y = x) := by decide +kernel

/-- On a face, starting from 4, each further vertex is linked by an
edge of the face to a vertex already treated. -/
theorem earlier : ∀ x z : Q, x < z → level x = 0 → level z = 2 → x ≠ q 4 →
    ∃ e : Q, x < e ∧ e < z ∧ ∃ y : Q, y < e ∧ (y = q 4 ∨ y.val < x.val) := by
  decide +kernel

/-- Inclusion of the orders. -/
def inclusion : Q →o code.Space where
  toFun x := ⟨x.val, x.lt⟩
  monotone' := by
    intro x y h
    exact (show ∀ x y : Q, x ≤ y →
      (⟨x.val, x.lt⟩ : code.Space) ≤ ⟨y.val, y.lt⟩ by decide +kernel) x y h

theorem pathConnected : PathConnectedSpace code.Space := by
  have := pathConnected_aux
  have hs : Surjective inclusion := fun x ↦ ⟨⟨x.val, x.lt⟩, rfl⟩
  exact hs.pathConnectedSpace (Topology.IsUpperSet.monotone_iff_continuous.mp inclusion.monotone)

end

/-! ## Principal lower fibres of the auxiliary order

Every lower fibre is a cone except two five-point paths. Moving their
endpoints to neighbours gives explicit contractions. The fibre theorem
then identifies the fundamental groups and transfers asphericity.
-/

section

open Set Function Topology

open FinitePoset McCord McCord.Realization

private def centre (b : code.Space) : Q :=
  if b.val = 22 then q 2 else if b.val = 23 then q 1 else q b.val

private def raise (b : code.Space) (x : Q) : Q :=
  if b.val = 22 then
    if x.val = 3 then q 16 else if x.val = 1 then q 22 else x
  else if b.val = 23 then
    if x.val = 4 then q 15 else if x.val = 2 then q 23 else x
  else q b.val

private theorem stays : ∀ b : code.Space, inclusion (centre b) ≤ b ∧
    ∀ x : Q, inclusion x ≤ b →
      inclusion (raise b x) ≤ b ∧ x ≤ raise b x ∧ centre b ≤ raise b x := by
  decide +kernel

private theorem increases : ∀ b : code.Space, ∀ x : Q, inclusion x ≤ b →
    ∀ y : Q, x ≤ y → inclusion y ≤ b → raise b x ≤ raise b y := by
  decide +kernel

theorem fibre (b : code.Space) : ContractibleSpace (OfFinite (inclusion ⁻¹' Iic b)) := by
  let A := inclusion ⁻¹' Iic b
  let : Fintype A := Fintype.ofFinite A
  refine @contractibleSpace_of_upperSet A _ _ ?_
  let c : WithUpperSet A := WithUpperSet.toUpperSet ⟨centre b, (stays b).1⟩
  let f : WithUpperSet A → WithUpperSet A := fun x ↦
    let y := WithUpperSet.ofUpperSet x
    WithUpperSet.toUpperSet ⟨raise b y.val, ((stays b).2 _ y.property).1⟩
  have hf : Monotone f := fun x y he ↦
    increases b _ (WithUpperSet.ofUpperSet x).property _ he (WithUpperSet.ofUpperSet y).property
  let g : C(WithUpperSet A, WithUpperSet A) :=
    ⟨f, Topology.IsUpperSet.monotone_iff_continuous.mp hf⟩
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨c, ?_⟩
  have h₁ : ∀ x, ContinuousMap.id (WithUpperSet A) x ≤ g x :=
    fun x ↦ ((stays b).2 _ (WithUpperSet.ofUpperSet x).property).2.1
  have h₂ : ∀ x, ContinuousMap.const (WithUpperSet A) c x ≤ g x :=
    fun x ↦ ((stays b).2 _ (WithUpperSet.ofUpperSet x).property).2.2
  exact (homotopicRel_of_le h₁).homotopic.symm.trans (homotopicRel_of_le h₂).homotopic

/-- The two orders have the same asphericity. -/
theorem aspherical_iff : AsphericalSpace Q ↔ AsphericalSpace code.Space :=
  FibreTheorem.asphericalSpace_iff inclusion fibre

/-- Fundamental group comparison under the McCord–Quillen fibre
hypothesis, with arbitrary basepoints in connected spaces. -/
def fundamentalGroupOfFibres {X Y : Type} [PartialOrder X] [PartialOrder Y] [Finite X] [Finite Y]
    [PathConnectedSpace (WithUpperSet X)] [PathConnectedSpace (WithUpperSet Y)]
    (f : X →o Y) (h : ∀ y, ContractibleSpace (OfFinite (f ⁻¹' Iic y)))
    (x : WithUpperSet X) (y : WithUpperSet Y) :
    FundamentalGroup (WithUpperSet X) x ≃* FundamentalGroup (WithUpperSet Y) y := by
  let : Fintype X := Fintype.ofFinite X
  let : Fintype Y := Fintype.ofFinite Y
  let e := FibreTheorem.homotopyEquiv f h
  let w : Realization X := vertex (WithUpperSet.ofUpperSet x)
  let a := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x (comparison w)
  let b := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected (comparison (e w)) y
  let g := MulEquiv.ofBijective (FundamentalGroup.map e.toFun w)
    (bijective_fundamentalGroup_map_of_homotopyEquiv e w)
  exact a.trans ((fundamentalGroupMulEquiv w).symm.trans
    (g.trans ((fundamentalGroupMulEquiv (e w)).trans b)))

/-- Fundamental group of the given code in terms of the auxiliary order. -/
def compare (x : code.Space) : FundamentalGroup code.Space x ≃* FundamentalGroup Q (q 4) := by
  have : PathConnectedSpace (WithUpperSet code.Space) := pathConnected
  have : PathConnectedSpace (WithUpperSet Q) := pathConnected_aux
  exact (fundamentalGroupOfFibres inclusion fibre (q 4) x).symm

end

end TopologyByExample.PresentationModel.Case749cf4fa
