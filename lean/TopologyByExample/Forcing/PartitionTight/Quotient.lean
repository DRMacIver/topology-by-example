/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Sets
public import TopologyByExample.Forcing.PPoint.LimitState
public import TopologyByExample.Forcing.PPoint.Limit
public import TopologyByExample.Forcing.PPoint.LimitMaster
public import TopologyByExample.Forcing.LaverHitting.Names
import TopologyByExample.Forcing.NoNewReals.NameChain

/-!
# Tables at the stages of an iteration

At a stage of a countable support iteration we consider the conditions whose restriction belongs to
the generic set. Positive tables stay positive for these conditions. We describe by a combinatorial
relation which conditions force that the tree of a table meets a line.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable PartitionForcing

variable {M : CTM.{u}} {κ β k p q r r' v v' a T D C Ω : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {θ N : ZFSet.{u}} {K : Set ZFSet.{u}}
  {ℓ : Line.{u}} {w w₀ : Node}

/-- The conditions whose restriction to the stage `k` belongs to `K`. -/
def quot (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (k : ZFSet.{u}) (K : Set ZFSet.{u}) :
    ZFSet.{u} := ZFSet.sep (fun r ↦ restrict r k ∈ K) (P S hβ).P

/-- Membership in the set of conditions with restriction in `K`. -/
theorem mem_quot : r ∈ quot S hβ k K ↔ r ∈ (P S hβ).P ∧ restrict r k ∈ K := ZFSet.mem_sep

/-- The set consists of conditions. -/
theorem quot_subset : quot S hβ k K ⊆ (P S hβ).P := ZFSet.sep_subset

/-- The conditions of a forcing poset are preordered. -/
theorem preord_poset {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) :
    Preord Q.P Q.le :=
  ⟨Q.le_refl, fun _ _ _ _ _ _ h h' ↦ ForcingPoset.Le.trans (poset := Q) h h'⟩

/-- The conditions with restriction in `K` are preordered. -/
theorem preord_quot : Preord (quot S hβ k K) (P S hβ).le :=
  ⟨fun _ h ↦ (preord_poset _).refl _ (quot_subset h), fun _ ha _ hb _ hc ↦
    (preord_poset _).trans _ (quot_subset ha) _ (quot_subset hb) _ (quot_subset hc)⟩

/-- Dense definable sets of extensions have members among the conditions with generic
restriction. -/
theorem quot_dense (hkb : k ⊆ β) (hK : IsGeneric (P S hk) K) {R : ZFSet.{u} → Prop}
    (hR : Definable1 M.carrier R) (hr : r ∈ quot S hβ k K)
    (hd : ∀ r', (P S hβ).Le r' r → ∃ r'', (P S hβ).Le r'' r' ∧ R r'') :
    ∃ r' ∈ quot S hβ k K, (P S hβ).Le r' r ∧ R r' := by
  obtain ⟨hrP, hrK⟩ := mem_quot.mp hr
  have hP := (P S hβ).P_mem
  have hrM := M.model.trans hP hrP
  have hkM := csIter_mem_M S hk
  have hL := definable_le (P S hβ)
  obtain ⟨u, huK, ⟨r', hr', h1, h2, rfl⟩, -⟩ := hK.meets_definable_denseBelow hrK
    (Q := fun u ↦ ∃ r' ∈ (P S hβ).P, (P S hβ).Le r' r ∧ R r' ∧ u = restrict r' k)
    (by zfdef [hR, hL]) fun u _ hu ↦ by
      obtain ⟨-, h1, h2, h3⟩ := csIterConcat_props S hk hβ hkb hu.mem_left hrP hu
      obtain ⟨r', h4, h5⟩ := hd _ h2
      have h6 := csIter_le_restrict S hk hβ h4
      rw [h1] at h6
      exact ⟨_, h6.mem_left, h6, r', h4.mem_left, h4.trans h2, h5, rfl⟩
  exact ⟨r', mem_quot.mpr ⟨hr', huK⟩, h1, h2⟩

/-- Restrictions of weaker conditions belong to the generic set. -/
theorem quot_upward (hK : IsGeneric (P S hk) K) (hr : r ∈ quot S hβ k K)
    (h : (P S hβ).Le r r') : r' ∈ quot S hβ k K := by
  have h1 := csIter_le_restrict S hk hβ h
  exact mem_quot.mpr ⟨h.mem_right, hK.upward (mem_quot.mp hr).2 h1.mem_right h1⟩

private theorem fst_mem {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (h : ZFSet.pair a b ∈ V) : a ∈ V := by
  have h1 : ({a} : ZFSet.{u}) ∈ V := TransitiveModel.trans h (ZFSet.mem_pair.mpr (.inl rfl))
  exact TransitiveModel.trans h1 (ZFSet.mem_singleton.mpr rfl)

/-- Positive tables remain positive for the conditions with generic restriction. -/
theorem PosTable.quot (h : PosTable C Ω (P S hβ).P (P S hβ).le T p w₀) (hkb : k ⊆ β)
    (hK : IsGeneric (P S hk) K) (hs : stepSet C Ω ∈ M.carrier) (hT : T ∈ M.carrier)
    (hp : p ∈ (P S hβ).P) : PosTable C Ω (quot S hβ k K) (P S hβ).le T p w₀ := by
  refine ⟨fun r hr r' hr' ↦ h.down r (quot_subset hr) r' (quot_subset hr'),
    fun r hr ↦ h.closed r (quot_subset hr), fun r hr w hrp hw hrT b hb m ↦ ?_⟩
  have hbM : b ∈ M.carrier := by
    obtain ⟨x, hx⟩ := exists_good C b m
    have : ZFSet.pair (ZFSet.pair b (zfNat m)) (ZFSet.pair (nd ([] : Node)) (nd ([] ++ [x]))) ∈
      stepSet C Ω := mem_stepSet.mpr ⟨hb, x, hx, rfl⟩
    exact fst_mem (fst_mem (M.model.trans hs this))
  have hzM : ZFSet.pair b (zfNat m) ∈ M.carrier := pair_mem hbM (nat_mem _)
  have hwM : nd w ∈ M.carrier := nat_mem _
  obtain ⟨r', hr', h1, u, hu, h2, h3⟩ := quot_dense hkb hK (R := fun r' ↦ ∃ u ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair b (zfNat m)) (ZFSet.pair (nd w) u) ∈ stepSet C Ω ∧
      ZFSet.pair r' u ∈ T) (by zfdef) hr fun r₁ hr₁ ↦ by
        obtain ⟨r₂, hr₂, h1, x, hx, h2⟩ := h.ext r₁ hr₁.mem_left w
          ((preord_poset _).trans _ hr₁.mem_left _ hr₁.mem_right _ hp hr₁ hrp) hw
          (h.down r hr₁.mem_right r₁ hr₁.mem_left w hrp hr₁ hrT) b hb m
        exact ⟨r₂, h1, _, nd_mem_omega _, mem_stepSet.mpr ⟨hb, x, hx, rfl⟩, h2⟩
  obtain ⟨u, rfl⟩ := exists_node.mp ⟨u, hu, rfl⟩
  obtain ⟨-, x, hx, rfl⟩ := mem_stepSet.mp h2
  exact ⟨r', hr', h1, x, hx, h3⟩

/-! ### Conditions which force that a tree meets the line -/

/-- The pairs of a node and a longer node which lies on the line above the first one. -/
def lineRel (C : ZFSet.{u}) (ℓ : Line.{u}) : ZFSet.{u} :=
  nodeRel fun w w' ↦ w <+: w' ∧ On C ℓ w.length w'

/-- The pairs of nodes in which the second one is at least as long as the first one. -/
def longRel : ZFSet.{u} := nodeRel fun x w ↦ x.length ≤ w.length

/-- The relation belongs to the model. -/
theorem lineRel_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    (h : Ar (reals V) fun p : ℕ × Node ↦ On C ℓ p.1 p.2) : lineRel C ℓ ∈ V := by
  have hV := arithClosed_reals (V := V)
  refine nodeRel_mem (.and hV (by arith hV) ?_)
  exact h.comp hV (f := fun p : Node × Node ↦ (p.1.length, p.2)) (by arith hV)

/-- The relation belongs to the model. -/
theorem longRel_mem {V : Set ZFSet.{u}} [TransitiveModel V] : longRel ∈ V := by
  have hV := arithClosed_reals (V := V)
  exact nodeRel_mem (by arith hV)

/-- The condition `u` at stage `k` decides a member of the tree of `T` below `p` which is related
to `w` by `O` and at least as long as `x`. -/
def Wit (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (O k T p w x u : ZFSet.{u}) : Prop :=
  ∃ r ∈ (P S hβ).P, (P S hβ).Le u (restrict r k) ∧ (P S hβ).Le r p ∧ ∃ w' ∈ ZFSet.omega.{u},
    ZFSet.pair r w' ∈ T ∧ ZFSet.pair w w' ∈ O ∧ ZFSet.pair x w' ∈ longRel

/-- The condition `v` at stage `k` forces that the tree of `T` below `p` meets the line above
`w`. The set `O` stands for `lineRel C ℓ`. -/
def MeetP (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (O k T p w v : ZFSet.{u}) : Prop :=
  ∀ x ∈ ZFSet.omega.{u}, ∀ v' ∈ (P S hβ).P, v' = restrict v' k → (P S hβ).Le v' v →
    ∃ u ∈ (P S hβ).P, u = restrict u k ∧ (P S hβ).Le u v' ∧ Wit S hβ O k T p w x u

/-- The relation passes to stronger conditions. -/
theorem MeetP.mono {O w : ZFSet.{u}} (h : MeetP S hβ O k T p w v) (hv : (P S hβ).Le v' v) :
    MeetP S hβ O k T p w v' :=
  fun x hx u hu he hle ↦ h x hx u hu he (hle.trans hv)

section Meet

variable (hkb : k ⊆ β)

include hkb

/-- The relation in terms of the forcing at stage `k`. -/
theorem meetP_iff {O w : ZFSet.{u}} (hv : v ∈ (P S hk).P) : MeetP S hβ O k T p w v ↔
    ∀ x ∈ ZFSet.omega.{u}, ∀ v', (P S hk).Le v' v →
      ∃ u, (P S hk).Le u v' ∧ Wit S hβ O k T p w x u := by
  constructor
  · intro h x hx v' hv'
    obtain ⟨u, hu, he, hle, hw⟩ := h x hx v' (lift_le hβ hkb hv').mem_left
      (res_self hv'.mem_left).symm (lift_le hβ hkb hv')
    have hu' := (prefix_iff (S := S) (hβ := hβ) hk hkb).mpr ⟨hu, he⟩
    exact ⟨u, (csIter_le_iff_of_mem S hk hβ hkb hu' hv'.mem_left).mp hle, hw⟩
  · intro h x hx v' hv' he hle
    have hv'' := (prefix_iff (S := S) (hβ := hβ) hk hkb).mpr ⟨hv', he⟩
    obtain ⟨u, hu, hw⟩ := h x hx v' ((csIter_le_iff_of_mem S hk hβ hkb hv'' hv).mp hle)
    exact ⟨u, (lift_le hβ hkb hu).mem_left, (res_self hu.mem_left).symm, lift_le hβ hkb hu, hw⟩

/-- A decided member belongs to the tree. -/
theorem Wit.mem {x : Node} (h : Wit S hβ (lineRel C ℓ) k T p (nd w) (nd x) v)
    (hK : IsGeneric (P S hk) K) (hv : v ∈ K) :
    ∃ w' ∈ treeAt (quot S hβ k K) (P S hβ).le T p, w <+: w' ∧ x.length ≤ w'.length ∧
      On C ℓ w.length w' := by
  obtain ⟨r, hr, hvr, hrp, w', hw', h1, h2, h3⟩ := h
  obtain ⟨w', rfl⟩ := exists_node.mp ⟨w', hw', rfl⟩
  have hrk := res_mem hk hr
  have h4 := (csIter_le_iff_of_mem S hk hβ hkb (hK.subset hv) hrk).mp hvr
  exact ⟨w', ⟨r, mem_quot.mpr ⟨hr, hK.upward hv hrk h4⟩, hrp, h1⟩, (mem_nodeRel.mp h2).1,
    mem_nodeRel.mp h3, (mem_nodeRel.mp h2).2⟩

/-- Members of the tree are decided. -/
theorem exists_wit {x w' : Node} (hK : IsGeneric (P S hk) K) (hv : v ∈ K)
    (hw' : w' ∈ treeAt (quot S hβ k K) (P S hβ).le T p) (h1 : w <+: w')
    (h2 : x.length ≤ w'.length) (h3 : On C ℓ w.length w') :
    ∃ u ∈ K, (P S hk).Le u v ∧ Wit S hβ (lineRel C ℓ) k T p (nd w) (nd x) u := by
  obtain ⟨r, hr, hrp, hT⟩ := hw'
  obtain ⟨hr, hrK⟩ := mem_quot.mp hr
  obtain ⟨u, hu, huv, hur⟩ := hK.directed hv hrK
  exact ⟨u, hu, huv, r, hr, lift_le hβ hkb hur, hrp, _, nd_mem_omega w', hT,
    mem_nodeRel.mpr ⟨h1, h3⟩, mem_nodeRel.mpr h2⟩

omit hkb in
/-- The relation is definable over the model. -/
theorem definable_wit {O k T p w : ZFSet.{u}} (hO : O ∈ M.carrier) (hk : k ∈ M.carrier)
    (hT : T ∈ M.carrier) (hp : p ∈ M.carrier) (hw : w ∈ M.carrier) :
    Definable2 M.carrier (Wit S hβ O k T p w) := by
  have hP := (P S hβ).P_mem
  have hL := definable_le (P S hβ)
  have h1 : longRel ∈ M.carrier := longRel_mem
  unfold Wit
  zfdef [hL]

/-- If a condition forces that the tree meets the line, then this holds. -/
theorem MeetP.meets (h : MeetP S hβ (lineRel C ℓ) k T p (nd w) v) (hO : lineRel C ℓ ∈ M.carrier)
    (hT : T ∈ M.carrier) (hp : p ∈ (P S hβ).P) (hK : IsGeneric (P S hk) K) (hv : v ∈ K) :
    Meets C ℓ (treeAt (quot S hβ k K) (P S hβ).le T p) w := by
  intro l
  have hx : nd (List.replicate l 0) ∈ M.carrier := nat_mem _
  have hwM : nd w ∈ M.carrier := nat_mem _
  have hW := definable_wit (S := S) (hβ := hβ) hO (csIter_mem_M S hk) hT
    (M.model.trans (P S hβ).P_mem hp) hwM
  have hd : Definable1 M.carrier
      (Wit S hβ (lineRel C ℓ) k T p (nd w) (nd (List.replicate l 0))) := by zfdef [hW]
  obtain ⟨u, hu, hw, -⟩ := hK.meets_definable_denseBelow hv hd fun v' _ hv' ↦ by
    obtain ⟨u, hu, hw⟩ := (meetP_iff hkb (hK.subset hv)).mp h _
      (nd_mem_omega (List.replicate l 0)) v' hv'
    exact ⟨u, hu.mem_left, hu, hw⟩
  obtain ⟨w', h1, h2, h3, h4⟩ := hw.mem hkb hK hu
  exact ⟨w', h1, h2, by simpa using h3, h4⟩

/-- If the tree meets the line for all generic sets through `v`, then `v` forces this. -/
theorem meetP_of_forall (hv : v ∈ (P S hk).P)
    (h : ∀ K, IsGeneric (P S hk) K → v ∈ K →
      Meets C ℓ (treeAt (quot S hβ k K) (P S hβ).le T p) w) :
    MeetP S hβ (lineRel C ℓ) k T p (nd w) v := by
  refine (meetP_iff hkb hv).mpr (forall_node.mpr fun x v' hv' ↦ ?_)
  obtain ⟨K, hK, hv'K⟩ := exists_generic M (P S hk) hv'.mem_left
  obtain ⟨w', h1, h2, h3, h4⟩ := h K hK (hK.upward hv'K hv hv') x.length
  obtain ⟨u, -, h⟩ := exists_wit hkb hK hv'K h1 h2 h3 h4
  exact ⟨u, h⟩

/-- If the tree meets the line, then a condition in the generic set forces this. -/
theorem exists_meetP (hO : lineRel C ℓ ∈ M.carrier) (hT : T ∈ M.carrier) (hp : p ∈ (P S hβ).P)
    (hK : IsGeneric (P S hk) K)
    (h : Meets C ℓ (treeAt (quot S hβ k K) (P S hβ).le T p) w) (hv : v ∈ K) :
    ∃ u ∈ K, (P S hk).Le u v ∧ MeetP S hβ (lineRel C ℓ) k T p (nd w) u := by
  have hwM : nd w ∈ M.carrier := nat_mem _
  have hd := definable_wit (S := S) (hβ := hβ) hO (csIter_mem_M S hk) hT
    (M.model.trans (P S hβ).P_mem hp) hwM
  let W (x u) := Wit S hβ (lineRel C ℓ) k T p (nd w) x u
  have hW : Definable2 M.carrier W := hd
  have hP := (P S hk).P_mem
  have hL := definable_le (P S hk)
  obtain ⟨u, hu, hQ, huv⟩ := hK.meets_definable_denseBelow hv
    (Q := fun u ↦ (∀ x ∈ ZFSet.omega.{u}, ∀ v' ∈ (P S hk).P, (P S hk).Le v' u →
      ∃ u' ∈ (P S hk).P, (P S hk).Le u' v' ∧ W x u') ∨
        ∃ x ∈ ZFSet.omega.{u}, ∀ u' ∈ (P S hk).P, (P S hk).Le u' u → ¬ W x u')
    (by zfdef [hL, hW]) fun u hu _ ↦ by
      by_cases h : ∀ x ∈ ZFSet.omega.{u}, ∀ v' ∈ (P S hk).P, (P S hk).Le v' u →
          ∃ u' ∈ (P S hk).P, (P S hk).Le u' v' ∧ W x u'
      · exact ⟨u, hu, (P S hk).le_refl u hu, .inl h⟩
      · push Not at h
        obtain ⟨x, hx, v', hv', h1, h2⟩ := h
        exact ⟨v', hv', h1, .inr ⟨x, hx, h2⟩⟩
  rcases hQ with h1 | ⟨x, hx, h1⟩
  · refine ⟨u, hu, huv, (meetP_iff hkb huv.mem_left).mpr fun x hx v' hv' ↦ ?_⟩
    obtain ⟨u', -, h2⟩ := h1 x hx v' hv'.mem_left hv'
    exact ⟨u', h2⟩
  · obtain ⟨x, rfl⟩ := exists_node.mp ⟨x, hx, rfl⟩
    obtain ⟨w', h2, h3, h4, h5⟩ := h x.length
    obtain ⟨u', -, h6, h7⟩ := exists_wit hkb hK hu h2 h3 h4 h5
    exact (h1 u' h6.mem_left h6 h7).elim

end Meet

end TopologyByExample.Forcing.PartitionTight
