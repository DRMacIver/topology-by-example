/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
public import TopologyByExample.Spaces.CWManifoldBase
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.AsphericalCW`

Consolidated from 17 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AsphericalCW/Action.lean
section _Consolidated_001

/-!
# Restricting an action to a finite cyclic subgroup

An element of finite order acts by its powers, with exponents taken modulo its order.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace TopologyByExample.AsphericalCW

/-- A nontrivial finite-order element of a free continuous action over `q` induces a free
continuous cyclic action over `q` of the same order. -/
public theorem with_cyclic_action {G E X : Type*} [Group G] [TopologicalSpace E] [MulAction G E]
    [IsCancelSMul G E] [ContinuousConstSMul G E] {q : E → X}
    (hq : ∀ (k : G) (e : E), q (k • e) = q e) (g : G) (hg : 1 < orderOf g)
    (h : ∀ (p : ℕ) [NeZero p] [AddAction (ZMod p) E] [IsCancelVAdd (ZMod p) E]
      [ContinuousConstVAdd (ZMod p) E], 1 < p →
      (∀ (k : ZMod p) (e : E), q (k +ᵥ e) = q e) → False) : False := by
  have : NeZero (orderOf g) := ⟨(Nat.zero_lt_of_lt hg).ne'⟩
  let : AddAction (ZMod (orderOf g)) E :=
    { vadd := fun k e ↦ g ^ k.val • e
      zero_vadd := fun e ↦ by
        change g ^ (0 : ZMod (orderOf g)).val • e = e
        simp only [ZMod.val_zero, pow_zero, one_smul]
      add_vadd := fun a b e ↦ by
        change g ^ (a + b).val • e = g ^ a.val • (g ^ b.val • e)
        rw [ZMod.val_add, pow_mod_orderOf, pow_add, mul_smul] }
  have : IsCancelVAdd (ZMod (orderOf g)) E :=
    { left_cancel' := fun a b c hab ↦ IsCancelSMul.left_cancel (g ^ a.val) b c hab
      right_cancel' := fun a b e hab ↦ by
        have hp : g ^ a.val = g ^ b.val := IsCancelSMul.right_cancel _ _ e hab
        apply ZMod.val_injective (orderOf g)
        simpa only [Nat.mod_eq_of_lt (ZMod.val_lt a), Nat.mod_eq_of_lt (ZMod.val_lt b)] using
          (pow_inj_mod.mp hp) }
  have : ContinuousConstVAdd (ZMod (orderOf g)) E :=
    ⟨fun k ↦ continuous_const_smul (g ^ k.val)⟩
  exact h (orderOf g) hg (fun k e ↦ hq (g ^ k.val) e)

end TopologyByExample.AsphericalCW

end _Consolidated_001

-- Source: AsphericalCW/Cochain.lean
section _Consolidated_002

/-!
# Augmented cochains on lists

The coboundary is the alternating sum over deletions. Local vanishing is imposed on lists
whose entries lie in a common neighborhood, including the empty list.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Topology

namespace TopologyByExample.AsphericalCW

/-- The coboundary of a cochain, given by the alternating sum over deletions. -/
@[expose] public def cob {E V : Type*} [AddCommGroup V] (f : List E → V) (l : List E) : V :=
  match l with
  | [] => 0
  | x :: xs => f xs - cob (fun l ↦ f (x :: l)) xs
termination_by structural l

/-- The coboundary vanishes on the empty list. -/
@[simp] public theorem cob_nil {E V : Type*} [AddCommGroup V] (f : List E → V) :
    cob f [] = 0 := rfl

/-- Deleting the first entry contributes with positive sign. -/
@[simp] public theorem cob_cons {E V : Type*} [AddCommGroup V] (f : List E → V)
    (x : E) (xs : List E) : cob f (x :: xs) = f xs - cob (fun l ↦ f (x :: l)) xs := rfl

/-- The cochain vanishes on all lists contained in a neighborhood of each point of `K`. -/
@[expose] public def Near {E V : Type*} [TopologicalSpace E] [AddCommGroup V]
    (K : Set E) (f : List E → V) : Prop :=
  ∀ x ∈ K, ∃ U ∈ 𝓝 x, ∀ l : List E, (∀ z ∈ l, z ∈ U) → f l = 0

public section

variable {E : Type*}

section Coboundary

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]

/-- The coboundary commutes with applying an additive homomorphism to the values. -/
theorem cob_hom (φ : A →+ B) (f : List E → A) (l : List E) :
    cob (fun m ↦ φ (f m)) l = φ (cob f l) := by
  induction l generalizing f with
  | nil => rw [cob_nil, cob_nil, map_zero]
  | cons x xs ih => rw [cob_cons, cob_cons, map_sub, ← ih]

theorem cob_add (f g : List E → A) (l : List E) :
    cob (f + g) l = cob f l + cob g l := by
  induction l generalizing f g with
  | nil => simp only [cob_nil, add_zero]
  | cons x xs ih =>
    simp only [cob_cons]
    change f xs + g xs - cob ((fun l ↦ f (x :: l)) + fun l ↦ g (x :: l)) xs = _
    rw [ih]
    abel

theorem cob_sub_apply (f g : List E → A) (l : List E) :
    cob (fun m ↦ f m - g m) l = cob f l - cob g l := by
  induction l generalizing f g with
  | nil => simp only [cob_nil, sub_self]
  | cons x xs ih =>
    simp only [cob_cons]
    rw [ih, sub_sub_sub_comm]

/-- Two successive coboundaries vanish. -/
theorem cob_cob (f : List E → A) (l : List E) : cob (cob f) l = 0 := by
  induction l generalizing f with
  | nil => rfl
  | cons x xs ih => simp only [cob_cons, cob_sub_apply, ih, sub_zero, sub_self]

theorem cob_map {F : Type*} (a : E → F) (f : List F → A) (l : List E) :
    cob f (l.map a) = cob (fun m ↦ f (m.map a)) l := by
  induction l generalizing f with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, cob_cons, ih]

end Coboundary

end

end TopologyByExample.AsphericalCW

end _Consolidated_002

-- Source: AsphericalCW/Colors.lean
section _Consolidated_003

/-!
# Equivariant colours on a covering

Choose one representative of each orbit to label points in a fibre.
Extend these labels along local sheets over a connected open set. Uniqueness
of lifts makes the resulting colouring equivariant. Compactness of the
base gives finitely many colourings, at least one locally constant at
each point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
namespace TopologyByExample.AsphericalCW

variable {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]
  {G : Type*} [AddGroup G] [AddAction G E]


private theorem equivariant_choice (G : Type*) [AddGroup G] (E : Type*)
    [AddAction G E] [IsCancelVAdd G E] :
    ∃ c : E → G, ∀ k e, c (k +ᵥ e) = k + c e := by
  let r := AddAction.orbitRel G E
  let rep (e : E) := (Quotient.mk r e).out
  have h (e : E) : ∃ k : G, k +ᵥ rep e = e :=
    AddAction.mem_orbit_iff.mp (Quotient.exact (s := r) (Quotient.out_eq _).symm)
  choose c hc using h
  refine ⟨c, fun k e ↦ ?_⟩
  have hke : rep (k +ᵥ e) = rep e :=
    congrArg Quotient.out (Quotient.sound (s := r) (AddAction.mem_orbit e k))
  apply IsCancelVAdd.right_cancel' _ _ (rep e)
  have he := hc (k +ᵥ e)
  rw [hke] at he
  rw [he, add_vadd, hc]

private theorem local_color [LocallyPathConnectedSpace X] [ContinuousConstVAdd G E]
    {q : E → X} (hq : IsCoveringMap q) (hov : ∀ (k : G) (e : E), q (k +ᵥ e) = q e)
    (d : E → G) (hd : ∀ k e, d (k +ᵥ e) = k + d e) (x : X) :
    ∃ (V : Set X) (c : E → G), IsOpen V ∧ x ∈ V ∧
      (∀ k e, c (k +ᵥ e) = k + c e) ∧
      ∀ e : E, q e ∈ V → ∀ᶠ y in 𝓝 e, c y = c e := by
  classical
  obtain ⟨hdisc, U, hx, hu, hpre, H, hH⟩ := hq x
  obtain ⟨V, ⟨ho, hxv, hc⟩, hsub⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp (hu.mem_nhds hx)
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hc
  let sectionOf (e : q ⁻¹' U) (z : V) : E :=
    (H.symm (⟨z.val, hsub z.property⟩, (H e).2)).val
  have hs (e : q ⁻¹' U) : Continuous (sectionOf e) :=
    continuous_subtypeVal.comp (H.symm.continuous.comp
      ((continuous_subtypeVal.subtype_mk _).prodMk continuous_const))
  have hp (e : q ⁻¹' U) (z : V) : q (sectionOf e z) = z.val := by
    unfold sectionOf
    rw [← hH, H.apply_symm_apply]
  have he (e : E) (h : q e ∈ V) :
      sectionOf ⟨e, hsub h⟩ ⟨q e, h⟩ = e := by
    let f : q ⁻¹' U := ⟨e, hsub h⟩
    have hf : (⟨q e, hsub h⟩ : U) = (H f).1 := Subtype.ext (hH f).symm
    unfold sectionOf
    rw [hf]
    exact congrArg Subtype.val (H.symm_apply_apply f)
  let c (e : E) := if h : q e ∈ V then d (sectionOf ⟨e, hsub h⟩ ⟨x, hxv⟩) else d e
  refine ⟨V, c, ho, hxv, ?_, ?_⟩
  · intro k e
    by_cases h : q e ∈ V
    · have hk : q (k +ᵥ e) ∈ V := (hov k e).symm ▸ h
      have eq : sectionOf ⟨k +ᵥ e, hsub hk⟩ = fun z ↦ k +ᵥ sectionOf ⟨e, hsub h⟩ z := by
        apply hq.eq_of_comp_eq (hs _) ((continuous_const_vadd k).comp (hs _)) _ ⟨q e, h⟩
        · change sectionOf _ _ = k +ᵥ sectionOf _ _
          rw [he e h]
          have hh : (⟨q e, h⟩ : V) = ⟨q (k +ᵥ e), hk⟩ := Subtype.ext (hov k e).symm
          rw [hh, he]
        · ext z
          exact (hp _ z).trans ((hov _ _).trans (hp _ z)).symm
      simp only [c, dite_eq_left h, dite_eq_left hk, eq, hd]
    · have hk : q (k +ᵥ e) ∉ V := by rw [hov]; exact h
      simp only [c, dite_eq_right h, dite_eq_right hk, hd]
  · intro e heV
    let e' : q ⁻¹' U := ⟨e, hsub heV⟩
    have hi := hpre.isOpenEmbedding_subtypeVal.map_nhds_eq e'
    rw [show 𝓝 e = map Subtype.val (𝓝 e') from hi.symm, eventually_map]
    have hh : ∀ᶠ y in 𝓝 e', (H y).2 = (H e').2 :=
      (H.continuous.snd.continuousAt.preimage_mem_nhds
        ((isOpen_discrete {(H e').2}).mem_nhds rfl) : _)
    have hhV : ∀ᶠ y in 𝓝 e', q y.val ∈ V :=
      (hq.continuous.comp continuous_subtypeVal).continuousAt.preimage_mem_nhds
        (ho.mem_nhds heV)
    filter_upwards [hh, hhV] with y hy hyV
    simp only [c, dite_eq_left hyV, dite_eq_left heV, sectionOf]
    exact congrArg (fun a ↦ d (H.symm (⟨x, hsub hxv⟩, a)).val) hy

/-- A free cyclic action over a compact locally path-connected base admits
a finite family of equivariant colourings. At every point of the covering,
some member of the family is locally constant. -/
theorem exists_colors [CompactSpace X] [LocallyPathConnectedSpace X] {p : ℕ}
    [AddAction (ZMod p) E] [IsCancelVAdd (ZMod p) E] [ContinuousConstVAdd (ZMod p) E]
    {q : E → X} (hq : IsCoveringMap q) (hov : ∀ (k : ZMod p) (e : E), q (k +ᵥ e) = q e) :
    ∃ (ι : Type) (_ : Finite ι) (c : ι → E → ZMod p),
      (∀ i k e, c i (k +ᵥ e) = k + c i e) ∧ ∀ e : E, ∃ i, ∀ᶠ y in 𝓝 e, c i y = c i e := by
  classical
  obtain ⟨d, hd⟩ := equivariant_choice (ZMod p) E
  choose V c ho hx he hl using local_color hq hov d hd
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let f := Fintype.equivFin ↥s
  refine ⟨Fin (Fintype.card ↥s), inferInstance, fun i ↦ c (f.symm i), fun _ ↦ he _, ?_⟩
  intro e
  obtain ⟨x, hxs, hxe⟩ := mem_iUnion₂.mp (hs (mem_univ (q e)))
  refine ⟨f ⟨x, hxs⟩, ?_⟩
  simpa only [Equiv.symm_apply_apply] using hl x e hxe


end TopologyByExample.AsphericalCW

end
end _Consolidated_003

-- Source: AsphericalCW/Cyclic.lean
section _Consolidated_004

/-!
# Periodic operators on a finite cyclic group

The norm and the difference of the identity and rotation give the periodic resolution
for a finite cyclic group. Their right inverses on the previous kernel depend on a
marked coordinate and commute with rotation of the mark.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Finset

namespace TopologyByExample.AsphericalCW.Cyclic

/-- Integer-valued functions on the cyclic group. -/
abbrev V (p : ℕ) := ZMod p → ℤ

/-- Rotation of the cyclic coordinates by `k`. -/
@[expose] def rot {p : ℕ} (k : ZMod p) : V p →+ V p where
  toFun v i := v (i - k)
  map_zero' := rfl
  map_add' _ _ := rfl

variable {p : ℕ}

/-- The norm for `true` and the difference of the identity and unit rotation for `false`. -/
@[expose] def op (p : ℕ) [NeZero p] : Bool → V p →+ V p
  | true => {
      toFun v _ := ∑ i, v i
      map_zero' := by ext i; simp only [Pi.zero_apply, sum_const_zero]
      map_add' := by intro v w; ext i; exact sum_add_distrib }
  | false => AddMonoidHom.id _ - rot 1

private theorem rot_rot (k j : ZMod p) (v : V p) :
    rot k (rot j v) = rot (k + j) v := by
  funext i
  exact congrArg v (sub_sub i k j)

private def splitBase : Bool → V p →+ V p
  | true => {
      toFun v i := if i = 0 then v 0 else 0
      map_zero' := by ext i; simp only [Pi.zero_apply, ite_self]
      map_add' := by intro v w; ext i; by_cases hi : i = 0 <;> simp [hi] }
  | false => {
      toFun v i := ∑ a ∈ range (i.val + 1), v (a : ZMod p)
      map_zero' := by ext i; simp only [Pi.zero_apply, sum_const_zero]
      map_add' := by intro v w; ext i; exact sum_add_distrib }

/-- A right inverse on the previous kernel, with the splitting based at coordinate `k`. -/
def split (b : Bool) (k : ZMod p) : V p →+ V p :=
  (rot k).comp ((splitBase b).comp (rot (-k)))

/-- Rotating the data and the mark rotates the chosen preimage. -/
theorem split_rot (b : Bool) (k j : ZMod p) (v : V p) :
    split b (k + j) (rot j v) = rot j (split b k v) := by
  have hneg : -(k + j) + j = -k := by
    rw [neg_add, add_assoc, neg_add_cancel, add_zero]
  simp only [split, AddMonoidHom.comp_apply, rot_rot, hneg, add_comm j k]

variable [NeZero p]

private theorem sum_rot (j : ZMod p) (v : V p) : ∑ i, rot j v i = ∑ i, v i := by
  let e : ZMod p ≃ ZMod p :=
    ⟨fun i ↦ i - j, fun i ↦ i + j, fun i ↦ sub_add_cancel i j, fun i ↦ add_sub_cancel_right i j⟩
  exact e.sum_comp v

/-- The periodic operators commute with rotation. -/
theorem op_rot (b : Bool) (j : ZMod p) (v : V p) :
    op p b (rot j v) = rot j (op p b v) := by
  funext i
  cases b
  · change v (i - j) - v (i - 1 - j) = v (i - j) - v (i - j - 1)
    rw [sub_right_comm i 1 j]
  · exact sum_rot j v

/-- Consecutive operators in the periodic resolution compose to zero. -/
theorem op_op (b : Bool) (v : V p) : op p (!b) (op p b v) = 0 := by
  funext i
  cases b
  · change (∑ j, (v j - rot 1 v j)) = 0
    rw [sum_sub_distrib, sum_rot, sub_self]
  · exact sub_self _

/-- The constant vector of ones belongs to the kernel of the difference operator. -/
theorem op_one : op p false (fun _ ↦ 1) = 0 := by
  funext i
  exact sub_self (1 : ℤ)

private theorem constant_of_rot_one (v : V p) (h : rot 1 v = v) (i : ZMod p) : v i = v 0 := by
  suffices hn : ∀ n : ℕ, v (n : ZMod p) = v 0 by
    simpa only [ZMod.natCast_zmod_val] using hn i.val
  intro n
  induction n with
  | zero => rw [Nat.cast_zero]
  | succ n ih =>
    have hn := congrFun h ((n : ZMod p) + 1)
    change v ((n : ZMod p) + 1 - 1) = v ((n : ZMod p) + 1) at hn
    rw [add_sub_cancel_right] at hn
    simpa only [Nat.cast_succ] using hn.symm.trans ih

private theorem sum_range_cast (v : V p) : ∑ a ∈ range p, v (a : ZMod p) = ∑ i, v i := by
  cases p with
  | zero => exact (NeZero.ne 0 rfl).elim
  | succ p =>
    rw [← Fin.sum_univ_eq_sum_range]
    apply sum_congr rfl
    intro i _
    exact congrArg v (Fin.cast_val_eq_self i)

private theorem val_sub_one_of_ne_zero (i : ZMod p) (hi : i ≠ 0) :
    (i - 1).val + 1 = i.val := by
  have hval : 0 < i.val := Nat.pos_of_ne_zero fun h ↦
    hi ((ZMod.val_injective p) (h.trans ZMod.val_zero.symm))
  have hp : p ≠ 1 := by
    have := i.val_lt
    omega
  rw [ZMod.val_sub (by rw [ZMod.val_one'' hp]; omega), ZMod.val_one'' hp]
  omega

private theorem op_splitBase (b : Bool) (v : V p) (h : op p (!b) v = 0) :
    op p b (splitBase b v) = v := by
  funext i
  cases b
  · have hsum : ∑ j, v j = 0 := congrFun h 0
    change (∑ a ∈ range (i.val + 1), v (a : ZMod p)) -
      (∑ a ∈ range ((i - 1).val + 1), v (a : ZMod p)) = v i
    by_cases hi : i = 0
    · subst i
      have hval : ((0 : ZMod p) - 1).val + 1 = p := by
        cases p with
        | zero => exact (NeZero.ne 0 rfl).elim
        | succ p => simp
      simp only [ZMod.val_zero, zero_add, sum_range_one, Nat.cast_zero, hval,
        sum_range_cast, hsum, sub_zero]
    · rw [val_sub_one_of_ne_zero i hi, sum_range_succ, add_sub_cancel_left,
        ZMod.natCast_zmod_val]
  · have hrot : rot 1 v = v := by
      funext j
      have hj : v j - rot 1 v j = 0 := congrFun h j
      exact (sub_eq_zero.mp hj).symm
    change (∑ j : ZMod p, if j = 0 then v 0 else 0) = v i
    rw [Finset.sum_ite_eq' _ _ _]
    simp only [mem_univ, ↓reduceIte, constant_of_rot_one v hrot i]

/-- The marked splitting is a right inverse of the operator on the previous kernel. -/
theorem op_split (b : Bool) (k : ZMod p) (v : V p) (h : op p (!b) v = 0) :
    op p b (split b k v) = v := by
  have hv : op p (!b) (rot (-k) v) = 0 := by rw [op_rot, h, map_zero]
  rw [split, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, op_rot,
    op_splitBase b _ hv, rot_rot, add_neg_cancel]
  funext i
  change v (i - 0) = v i
  rw [sub_zero]

/-- No unit-rotation invariant integer vector has norm equal to the constant one vector. -/
theorem norm_ne_one (hp : 1 < p) (v : V p) (h : rot 1 v = v) :
    op p true v ≠ (fun _ ↦ 1) := by
  intro hv
  have hsum : (∑ i, v i) = 1 := congrFun hv 0
  simp only [constant_of_rot_one v h, sum_const, card_univ, ZMod.card, nsmul_eq_mul] at hsum
  rcases Int.mul_eq_one_iff_eq_one_or_neg_one.mp hsum with ⟨hp', _⟩ | ⟨hp', _⟩ <;> omega

end TopologyByExample.AsphericalCW.Cyclic

end
end _Consolidated_004

-- Source: AsphericalCW/GenLoop.lean
section _Consolidated_005

/-!
# Null-homotopies of cells relative to their boundaries

In a simply connected aspherical space, every map from a closed cell that is constant on its
boundary is homotopic relative to that boundary to the constant map.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

private abbrev ClosedCell (n : ℕ) := ↥(closedBall (0 : Fin n → ℝ) 1)

/-- The sup-norm unit ball is the affine image of the unit cube. -/
private noncomputable def cubeToCell (n : ℕ) : (Fin n → I) ≃ₜ ClosedCell n where
  toFun x := ⟨fun i ↦ 2 * (x i : ℝ) - 1, by
    rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i
    rw [Real.norm_eq_abs, abs_le]
    have hi := (x i).property
    exact ⟨by linarith [hi.1], by linarith [hi.2]⟩⟩
  invFun x i := ⟨(x.val i + 1) / 2, by
    have hx : ‖x.val‖ ≤ 1 := by
      simpa only [mem_closedBall, dist_zero_right] using x.property
    have hi := (pi_norm_le_iff_of_nonneg zero_le_one).mp hx i
    rw [Real.norm_eq_abs, abs_le] at hi
    exact ⟨by linarith [hi.1], by linarith [hi.2]⟩⟩
  left_inv x := by
    funext i
    apply Subtype.ext
    dsimp only
    ring
  right_inv x := by
    apply Subtype.ext
    funext i
    dsimp only
    ring
  continuous_toFun := by fun_prop
  continuous_invFun := by
    refine continuous_pi fun i ↦ Continuous.subtype_mk ?_ _
    exact (((continuous_apply i).comp continuous_subtypeVal).add continuous_const).div_const 2

private theorem cubeToCell_boundary {n : ℕ} (x : Fin n → I) :
    x ∈ Cube.boundary (Fin n) ↔ (cubeToCell n x).val ∈ sphere (0 : Fin n → ℝ) 1 := by
  have hn : ‖(cubeToCell n x).val‖ ≤ 1 := by
    simpa only [mem_closedBall, dist_zero_right] using (cubeToCell n x).property
  rw [mem_sphere, dist_zero_right, le_antisymm_iff, and_iff_right hn, ← not_lt,
    pi_norm_lt_iff zero_lt_one]
  simp only [Cube.boundary, mem_ofPred_eq, not_forall, not_lt]
  apply exists_congr
  intro i
  change x i = 0 ∨ x i = 1 ↔ 1 ≤ ‖2 * (x i : ℝ) - 1‖
  rw [Real.norm_eq_abs, le_abs]
  constructor
  · rintro (hi | hi) <;> norm_num [hi]
  · rintro (hi | hi)
    · right
      apply Subtype.ext
      change (x i : ℝ) = 1
      linarith [(x i).property.2]
    · left
      apply Subtype.ext
      change (x i : ℝ) = 0
      linarith [(x i).property.1]

private theorem subsingleton_homotopyGroup {Y : Type*} [TopologicalSpace Y]
    [SimplyConnectedSpace Y] [AsphericalSpace Y] (n : ℕ) (y : Y) :
    Subsingleton (HomotopyGroup.Pi n Y y) := by
  rcases n with _ | _ | n
  · exact HomotopyGroup.pi0EquivZerothHomotopy.injective.subsingleton
  · exact HomotopyGroup.pi1EquivFundamentalGroup.injective.subsingleton
  · exact AsphericalSpace.out y _ (by omega)

/-- A closed cell map with constant boundary is null-homotopic relative to its boundary. -/
theorem contract_cell {Y : Type*} [TopologicalSpace Y] [SimplyConnectedSpace Y] [AsphericalSpace Y]
    {n : ℕ} (f : C(↥(closedBall (0 : Fin n → ℝ) 1), Y)) (y : Y)
    (h : ∀ x : ↥(sphere (0 : Fin n → ℝ) 1), f ⟨x.val, sphere_subset_closedBall x.property⟩ = y) :
    ∃ G : C(↥(closedBall (0 : Fin n → ℝ) 1), C(I, Y)),
      (∀ x, G x 0 = f x) ∧ (∀ x, G x 1 = y) ∧
      ∀ x : ↥(sphere (0 : Fin n → ℝ) 1),
        G ⟨x.val, sphere_subset_closedBall x.property⟩ = ContinuousMap.const I y := by
  let e := cubeToCell n
  let p : GenLoop (Fin n) Y y := ⟨f.comp e.toContinuousMap, fun x hx ↦
    h ⟨(e x).val, (cubeToCell_boundary x).mp hx⟩⟩
  let q : GenLoop (Fin n) Y y := GenLoop.const
  have hpq : (⟦p⟧ : HomotopyGroup.Pi n Y y) = ⟦q⟧ :=
    (subsingleton_homotopyGroup n y).elim _ _
  obtain ⟨H⟩ : GenLoop.Homotopic p q := Quotient.exact hpq
  let K : C(ClosedCell n × I, Y) := ⟨fun z ↦ H (z.2, e.symm z.1), by fun_prop⟩
  refine ⟨K.curry, ?_, ?_, ?_⟩
  · intro x
    change H (0, e.symm x) = f x
    rw [H.apply_zero]
    simp only [ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap,
        Homeomorph.apply_symm_apply, p]
  · intro x
    exact H.apply_one (e.symm x)
  · intro x
    let a : ClosedCell n := ⟨x.val, sphere_subset_closedBall x.property⟩
    have ha : e.symm a ∈ Cube.boundary (Fin n) := by
      apply (cubeToCell_boundary (e.symm a)).mpr
      change (e (e.symm a)).val ∈ sphere _ _
      simp only [Homeomorph.apply_symm_apply, mem_sphere_iff_norm, sub_zero, norm_eq_of_mem_sphere,
          a]
    ext t
    exact H.eq_snd t ha

end TopologyByExample.AsphericalCW

end
end _Consolidated_005

-- Source: AsphericalCW/Lift.lean
section _Consolidated_006

/-!
# Continuity on lifts of a compact parameter space

Over a covering map, continuity on the inverse image of a closed cell
can be tested on all lifted characteristic maps. The lifts need not
form a finite family. Instead, use that projection along the compact
parameter is a closed map.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

variable {X E D Z : Type*} [TopologicalSpace X] [TopologicalSpace E]
  [TopologicalSpace D] [TopologicalSpace Z] {p : E → X}

/-- The closed-set test for a family of lifted parameters. -/
theorem closed_on_lifts [T2Space X] [CompactSpace D] [SimplyConnectedSpace D]
    [LocallyPathConnectedSpace D] (hp : IsCoveringMap p) (a : C(D, X)) (s : Set E)
    (hs : ∀ b : C(D, E), p ∘ b = a → IsClosed (b ⁻¹' s)) :
    IsClosed (s ∩ p ⁻¹' range a) := by
  let R := {z : E × D | p z.1 = a z.2 ∧ z.1 ∈ s}
  have hc : IsClosed R := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    rintro ⟨e, x⟩ h
    by_cases he : p e = a x
    · obtain ⟨b, ⟨hb, ha⟩, _⟩ := hp.existsUnique_continuousMap_lifts a x e he
      have hx : x ∈ (b ⁻¹' s)ᶜ := by
        change b x ∉ s
        rw [hb]
        exact fun he' ↦ h ⟨he, he'⟩
      obtain ⟨U, hUo, heU, hU⟩ := hp.isLocalHomeomorph.isLocallyInjective e
      have hu := hUo.mem_nhds heU
      have hv : ∀ᶠ z : E × D in 𝓝 (e, x), z.1 ∈ U := continuousAt_fst hu
      have hw : ∀ᶠ z : E × D in 𝓝 (e, x), b z.2 ∈ U :=
        (b.continuous.comp continuous_snd).continuousAt
          (by simpa only [Function.comp_apply, hb] using hu)
      have ht : ∀ᶠ z : E × D in 𝓝 (e, x), b z.2 ∉ s :=
        continuousAt_snd ((hs b ha).isOpen_compl.mem_nhds hx)
      filter_upwards [hv, hw, ht] with z hz hz' hn
      rintro ⟨heq, hmem⟩
      exact hn ((hU hz hz' (heq.trans (congrFun ha z.2).symm)) ▸ hmem)
    · have hne := isOpen_ne_fun (hp.continuous.comp continuous_fst)
        (a.continuous.comp continuous_snd)
      exact mem_of_superset (hne.mem_nhds (show (e, x) ∈ _ from he))
        (fun _ hn hh ↦ hn hh.1)
  have heq : Prod.fst '' R = s ∩ p ⁻¹' range a := by
    ext e
    constructor
    · rintro ⟨⟨e, x⟩, ⟨h₁, h₂⟩, rfl⟩
      exact ⟨h₂, x, h₁.symm⟩
    · rintro ⟨h₂, x, h₁⟩
      exact ⟨(e, x), ⟨h₁.symm, h₂⟩, rfl⟩
  rw [← heq]
  exact isClosedMap_fst_of_compactSpace R hc

/-- Test continuity over a closed cell on all its lifts. -/
theorem continuousOn_lifts [T2Space X] [CompactSpace D] [SimplyConnectedSpace D]
    [LocallyPathConnectedSpace D] (hp : IsCoveringMap p) (a : C(D, X)) (g : E → Z)
    (hg : ∀ b : C(D, E), p ∘ b = a → Continuous (g ∘ b)) :
    ContinuousOn g (p ⁻¹' range a) := by
  rw [continuousOn_iff_isClosed]
  intro t ht
  exact ⟨_, closed_on_lifts hp a (g ⁻¹' t) (fun b hb ↦ ht.preimage (hg b hb)),
    (inter_assoc _ _ _).trans (by rw [inter_self]) |>.symm⟩

end TopologyByExample.AsphericalCW

end
end _Consolidated_006

-- Source: AsphericalCW/PathCover.lean
section _Consolidated_007

/-!
# The path-class covering

A neighbourhood of a path class contains its continuations along all
paths in some neighbourhood of its endpoint. Over a path-connected open
set whose paths are homotopic in the ambient space whenever they have
the same endpoints, extending paths in this way gives local sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Any two paths in this set with the same endpoints are homotopic in the ambient space. -/
def TrivialPaths (U : Set X) : Prop :=
  ∀ ⦃a b : X⦄ (p q : Path a b), (∀ t, p t ∈ U) → (∀ t, q t ∈ U) →
    Path.Homotopic.Quotient.mk p = .mk q

/-- Every point has a neighbourhood in which paths are determined up to ambient
homotopy by their endpoints. -/
def Semilocal (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ y : X, ∃ U ∈ 𝓝 y, TrivialPaths U

/-- A path class from a fixed base point, with variable endpoint. -/
structure PathCover (x : X) where
  /-- Endpoint of the path. -/
  proj : X
  /-- Path up to homotopy relative to the endpoints. -/
  route : Path.Homotopic.Quotient x proj

namespace PathCover

variable {x : X}

/-- Continue a path class along a path. -/
def follow (e : PathCover x) {z : X} (p : Path e.proj z) : PathCover x :=
  ⟨z, e.route.trans (.mk p)⟩

instance : TopologicalSpace (PathCover x) where
  IsOpen S := ∀ e ∈ S, ∃ V ∈ 𝓝 e.proj,
    ∀ ⦃z : X⦄ (p : Path e.proj z), (∀ t, p t ∈ V) → e.follow p ∈ S
  isOpen_univ e _ := ⟨univ, univ_mem, fun _ _ _ ↦ trivial⟩
  isOpen_inter S T hS hT e he := by
    obtain ⟨V, hV, f⟩ := hS e he.1
    obtain ⟨W, hW, g⟩ := hT e he.2
    exact ⟨V ∩ W, inter_mem hV hW, fun _ p h ↦
      ⟨f p (fun t ↦ (h t).1), g p (fun t ↦ (h t).2)⟩⟩
  isOpen_sUnion S hS e he := by
    obtain ⟨T, hT, heT⟩ := he
    obtain ⟨V, hV, f⟩ := hS T hT e heT
    exact ⟨V, hV, fun _ p h ↦ mem_sUnion_of_mem (f p h) hT⟩

/-- The endpoint varies continuously in the path-class covering. -/
theorem continuous_proj : Continuous (proj (x := x)) := by
  refine continuous_def.mpr fun S hS e he ↦ ⟨S, hS.mem_nhds he, ?_⟩
  intro z p h
  exact (show JoinedIn S e.proj z from ⟨p, h⟩).target_mem

private structure Label (x y : X) where
  val : Path.Homotopic.Quotient x y

private instance (y : X) : TopologicalSpace (Label x y) := ⊥
private instance (y : X) : DiscreteTopology (Label x y) := ⟨rfl⟩

section Chart

variable {U : Set X} {y : X} (r : ∀ z : U, JoinedIn U y z.val)

private def sectionAt (a : Label x y) (z : U) : PathCover x :=
  ⟨z.val, a.val.trans (.mk (r z).somePath)⟩

private def sheet (e : (proj (x := x)) ⁻¹' U) : Label x y :=
  ⟨e.val.route.trans
    (Path.Homotopic.Quotient.mk (r ⟨e.val.proj, e.property⟩).somePath).symm⟩

private theorem sectionAt_sheet (e : (proj (x := x)) ⁻¹' U) :
    sectionAt r (sheet r e) ⟨e.val.proj, e.property⟩ = e.val := by
  simp only [sectionAt, sheet, Path.Homotopic.Quotient.trans_assoc,
      Path.Homotopic.Quotient.symm_trans, Path.Homotopic.Quotient.trans_refl]

private theorem sheet_sectionAt (a : Label x y) (z : U) :
    sheet r ⟨sectionAt r a z, z.property⟩ = a := by
  simp only [sheet, sectionAt, Std.le_refl, coe_inclusion, Path.Homotopic.Quotient.trans_assoc,
      Path.Homotopic.Quotient.trans_symm, Path.Homotopic.Quotient.trans_refl]

private theorem sectionAt_follow (hT : TrivialPaths U) (a : Label x y) (z w : U)
    (p : Path z.val w.val) (hp : ∀ t, p t ∈ U) :
    (sectionAt r a z).follow p = sectionAt r a w := by
  have hr : ∀ t, ((r z).somePath.trans p) t ∈ U := by
    have h := (show range ((r z).somePath.trans p) ⊆ U by
      rw [Path.trans_range]
      exact union_subset (range_subset_iff.mpr (r z).somePath_mem) (range_subset_iff.mpr hp))
    exact fun t ↦ h (mem_range_self t)
  simp only [sectionAt, follow, Path.Homotopic.Quotient.trans_assoc,
    ← Path.Homotopic.Quotient.mk_trans, hT _ _ hr (r w).somePath_mem]

private theorem continuous_sheet (hU : IsOpen U) (hT : TrivialPaths U) :
    Continuous (sheet (x := x) r) := by
  refine continuous_def.mpr fun S _ ↦ ?_
  let T : Set (PathCover x) := {e | ∃ h : e.proj ∈ U, sheet r ⟨e, h⟩ ∈ S}
  have ht : IsOpen T := by
    rintro e ⟨he, hs⟩
    refine ⟨U, hU.mem_nhds he, ?_⟩
    intro z p hp
    have hz := (show JoinedIn U e.proj z from ⟨p, hp⟩).target_mem
    refine ⟨hz, ?_⟩
    have hfollow : e.follow p = sectionAt r (sheet r ⟨e, he⟩) ⟨z, hz⟩ := by
      have h := sectionAt_follow r hT (sheet r ⟨e, he⟩) ⟨e.proj, he⟩ ⟨z, hz⟩ p hp
      exact (congrArg (fun q : Path.Homotopic.Quotient x e.proj ↦
        (⟨z, q.trans (.mk p)⟩ : PathCover x))
        (show e.route = (sectionAt r (sheet r ⟨e, he⟩) ⟨e.proj, he⟩).route by
          simp [sectionAt, sheet])).trans h
    rw [show (⟨e.follow p, hz⟩ : (proj (x := x)) ⁻¹' U) =
        ⟨sectionAt r (sheet r ⟨e, he⟩) ⟨z, hz⟩, hz⟩ from Subtype.ext hfollow,
      sheet_sectionAt]
    exact hs
  have hpre : sheet (x := x) r ⁻¹' S =
      (Subtype.val : ((proj (x := x)) ⁻¹' U) → PathCover x) ⁻¹' T := by
    ext e
    exact ⟨fun h ↦ ⟨e.property, h⟩, fun ⟨_, h⟩ ↦ h⟩
  rw [hpre]
  exact ht.preimage continuous_subtypeVal

private theorem continuous_sectionAt [LocallyPathConnectedSpace X]
    (hU : IsOpen U) (hT : TrivialPaths U) (a : Label x y) :
    Continuous (sectionAt r a) := by
  refine continuous_def.mpr fun S hS ↦ isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  obtain ⟨V, hV, he⟩ := hS (sectionAt r a z) hz
  have h := pathComponentIn_mem_nhds (inter_mem (hU.mem_nhds z.property) hV)
  filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds h] with w hw
  obtain ⟨p, hp⟩ : JoinedIn (U ∩ V) z.val w.val := hw
  rw [mem_preimage, ← sectionAt_follow r hT a z w p (fun t ↦ (hp t).1)]
  exact he p (fun t ↦ (hp t).2)

end Chart

/-- The local sheets trivialize the path-class space over the base. -/
theorem covering [LocallyPathConnectedSpace X] (h : Semilocal X) (x : X) :
    IsCoveringMap (proj (x := x)) := by
  intro y
  obtain ⟨V, hV, hT⟩ := h y
  obtain ⟨U, ⟨hU, hy, hc⟩, huv⟩ := (isOpen_isPathConnected_basis y).mem_iff.mp hV
  let r : ∀ z : U, JoinedIn U y z.val := fun z ↦ hc.joinedIn _ hy _ z.property
  have ht : TrivialPaths U :=
    fun _ _ p q hp hq ↦ hT p q (fun t ↦ huv (hp t)) (fun t ↦ huv (hq t))
  refine IsEvenlyCovered.to_isEvenlyCovered_preimage
    (show IsEvenlyCovered (proj (x := x)) y (Label x y) from ?_)
  refine ⟨inferInstance, U, hy, hU, hU.preimage continuous_proj, ?_⟩
  refine ⟨{ toFun := fun e ↦ (⟨e.val.proj, e.property⟩, sheet r e)
            invFun := fun z ↦ ⟨sectionAt r z.2 z.1, z.1.property⟩
            left_inv := fun e ↦ Subtype.ext (sectionAt_sheet r e)
            right_inv := fun z ↦ Prod.ext rfl (sheet_sectionAt r z.2 z.1)
            continuous_toFun := ((continuous_proj.comp continuous_subtypeVal).subtype_mk _).prodMk
              (continuous_sheet r hU ht)
            continuous_invFun := continuous_prod_of_discrete_right.mpr fun a ↦
              (continuous_sectionAt r hU ht a).subtype_mk _ }, fun e ↦ rfl⟩

end PathCover
end TopologyByExample.AsphericalCW

end
end _Consolidated_007

-- Source: AsphericalCW/Retraction.lean
section _Consolidated_008

/-!
# Homotopy extension on a cell

Projection from the point above the center retracts the cylinder onto its bottom and sides.
Pasting the initial map to the given boundary homotopy there yields a homotopy on the disk.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

local notation "Disk[" n "]" => {x // x ∈ closedBall (0 : Fin n → ℝ) 1}
local notation "Boundary[" n "]" => {x // x ∈ sphere (0 : Fin n → ℝ) 1}

/-- A homotopy on the boundary of a closed cell extends over any given initial map on the cell. -/
public theorem extend_cell {Y : Type*} [TopologicalSpace Y] {n : ℕ}
    (f : C(↥(closedBall (0 : Fin n → ℝ) 1), Y))
    (H : C(↥(sphere (0 : Fin n → ℝ) 1), C(I, Y)))
    (h : ∀ x, H x 0 = f ⟨x.val, sphere_subset_closedBall x.property⟩) :
    ∃ G : C(↥(closedBall (0 : Fin n → ℝ) 1), C(I, Y)),
      (∀ x, G x 0 = f x) ∧
      ∀ x : ↥(sphere (0 : Fin n → ℝ) 1),
        G ⟨x.val, sphere_subset_closedBall x.property⟩ = H x := by
  classical
  obtain ⟨r, hr, hr_bottom, hr_side⟩ := CWComplexes.closedBallHepRetraction n
  let A : Set (Disk[n] × I) := {p | (r p).2 = 0}
  let B : Set (Disk[n] × I) := {p | (r p).1.val ∈ sphere (0 : Fin n → ℝ) 1}
  have hA : IsClosed A := isClosed_eq r.continuous.snd continuous_const
  have hB : IsClosed B := isClosed_sphere.preimage
    (continuous_subtypeVal.comp r.continuous.fst)
  have hcover : A ∪ B = univ := eq_univ_of_forall hr
  let g (p : Disk[n] × I) : Y :=
    if hp : p ∈ A then f (r p).1 else H ⟨(r p).1.val, (hr p).resolve_left hp⟩ (r p).2
  have hg_bottom (p : Disk[n] × I) (hp : p ∈ A) : g p = f (r p).1 := dite_eq_left hp
  have hg_side (p : Disk[n] × I) (hp : p ∈ B) : g p = H ⟨(r p).1.val, hp⟩ (r p).2 := by
    by_cases hzero : p ∈ A
    · simpa only [show (r p).2 = 0 from hzero] using
        (hg_bottom p hzero).trans (h ⟨(r p).1.val, hp⟩).symm
    · exact dite_eq_right hzero
  have hg : Continuous g := by
    rw [← continuousOn_univ, ← hcover, continuousOn_union_iff_of_isClosed hA hB]
    refine ⟨(f.continuous.comp r.continuous.fst).continuousOn.congr hg_bottom,
      continuousOn_iff_continuous_domRestrict.mpr ?_⟩
    let b (p : B) : Boundary[n] := ⟨(r p.val).1.val, p.property⟩
    have hb : Continuous b :=
      ((continuous_subtypeVal.comp r.continuous.fst).comp continuous_subtypeVal).subtype_mk _
    have hbt : Continuous (fun p : B ↦ (r p.val).2) := r.continuous.snd.comp continuous_subtypeVal
    exact (H.uncurry.continuous.comp (hb.prodMk hbt)).congr fun p ↦ (hg_side p.val p.property).symm
  refine ⟨(⟨g, hg⟩ : C(Disk[n] × I, Y)).curry, ?_, ?_⟩
  · intro x
    have hx : (x, (0 : I)) ∈ A := congrArg Prod.snd (hr_bottom x)
    change g (x, 0) = f x
    rw [hg_bottom _ hx, hr_bottom]
  · intro x
    apply ContinuousMap.ext
    intro t
    let z : Disk[n] × I := (⟨x.val, sphere_subset_closedBall x.property⟩, t)
    have hrx : r z = z := hr_side z.1 t x.property
    have hx : z ∈ B := by
      change (r z).1.val ∈ sphere (0 : Fin n → ℝ) 1
      rw [hrx]
      exact x.property
    have hx' : (⟨(r z).1.val, hx⟩ : Boundary[n]) = x :=
      Subtype.ext (congrArg (fun p : Disk[n] × I ↦ p.1.val) hrx)
    change g z = H x t
    rw [hg_side z hx, hx']
    exact congrArg (H x) (congrArg Prod.snd hrx)

end TopologyByExample.AsphericalCW

end _Consolidated_008

-- Source: AsphericalCW/Prism.lean
section _Consolidated_009

/-!
# Local primitives on a contractible space

The prism formula compares the pullbacks by two maps. An interval subdivision lets us use
this formula along a contraction on neighborhoods of a compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Filter Set Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

private def prism {E V : Type*} [AddCommGroup V] (u v : E → E)
    (f : List E → V) (l : List E) : V :=
  match l with
  | [] => 0
  | x :: xs => f (u x :: v x :: xs.map v) - prism u v (fun l ↦ f (u x :: l)) xs
termination_by structural l

variable {E V : Type*} [AddCommGroup V]

private theorem cob_sub (f g : List E → V) (l : List E) :
    cob (f - g) l = cob f l - cob g l := cob_sub_apply f g l

private theorem prism_sub (u v : E → E) (f g : List E → V) (l : List E) :
    prism u v (f - g) l = prism u v f l - prism u v g l := by
  induction l generalizing f g with
  | nil => simp only [prism, sub_self]
  | cons x xs ih =>
    simp only [prism]
    change f _ - g _ - prism u v ((fun l ↦ f (u x :: l)) - fun l ↦ g (u x :: l)) xs = _
    rw [ih]
    abel

private theorem cob_prism_add_prism_cob (u v : E → E) (f : List E → V) (l : List E) :
    cob (prism u v f) l + prism u v (cob f) l = f (l.map v) - f (l.map u) := by
  induction l generalizing f with
  | nil => simp only [cob_nil, prism, add_zero, List.map_nil, sub_self]
  | cons x xs ih =>
    let fx : List E → V := fun l ↦ f (u x :: l)
    let fxy : List E → V := fun l ↦ f (u x :: v x :: l)
    have hc : cob (prism u v f) (x :: xs) =
        prism u v f xs - cob fxy (xs.map v) + cob (prism u v fx) xs := by
      rw [cob_cons]
      change prism u v f xs - cob ((fun l ↦ fxy (l.map v)) - prism u v fx) xs = _
      rw [cob_sub, ← cob_map]
      abel
    have hp : prism u v (cob f) (x :: xs) =
        f ((x :: xs).map v) - fx (xs.map v) + cob fxy (xs.map v) -
          prism u v f xs + prism u v (cob fx) xs := by
      rw [prism]
      change cob f (u x :: v x :: xs.map v) - prism u v (f - cob fx) xs = _
      rw [prism_sub, cob_cons, cob_cons]
      change f ((x :: xs).map v) - (fx (xs.map v) - cob fxy (xs.map v)) -
        (prism u v f xs - prism u v (cob fx) xs) = _
      abel
    rw [hc, hp]
    calc
      _ = f ((x :: xs).map v) - fx (xs.map v) +
          (cob (prism u v fx) xs + prism u v (cob fx) xs) := by abel
      _ = _ := by
        rw [ih]
        change f ((x :: xs).map v) - fx (xs.map v) + (fx (xs.map v) - fx (xs.map u)) =
          f ((x :: xs).map v) - fx (xs.map u)
        abel

private theorem prism_zero_of_mapsTo (u v : E → E) (f : List E → V) (l : List E)
    {U W : Set E} (hu : MapsTo u U W) (hv : MapsTo v U W)
    (hzero : ∀ l : List E, (∀ z ∈ l, z ∈ W) → f l = 0)
    (hl : ∀ z ∈ l, z ∈ U) : prism u v f l = 0 := by
  induction l generalizing f with
  | nil => rfl
  | cons x xs ih =>
    have hx : x ∈ U := hl _ (List.mem_cons_self ..)
    have hxs : ∀ z ∈ xs, z ∈ U := fun z hz ↦ hl z (List.mem_cons_of_mem _ hz)
    rw [prism, hzero, ih, sub_zero]
    · intro ys hys
      exact hzero _ (by simpa only [List.mem_cons, forall_eq_or_imp, hu hx, true_and] using hys)
    · exact hxs
    · intro z hz
      simp only [List.mem_cons, List.mem_map] at hz
      rcases hz with rfl | rfl | ⟨y, hy, rfl⟩
      · exact hu hx
      · exact hv hx
      · exact hv (hxs y hy)

private theorem near_add_local [TopologicalSpace E] {K : Set E} {f g : List E → V}
    (hf : Near K f) (hg : Near K g) : Near K (f + g) := by
  intro x hx
  obtain ⟨U, hU, hf'⟩ := hf x hx
  obtain ⟨W, hW, hg'⟩ := hg x hx
  refine ⟨U ∩ W, inter_mem hU hW, fun l hl ↦ ?_⟩
  change f l + g l = 0
  rw [hf' l (fun z hz ↦ (hl z hz).1), hg' l (fun z hz ↦ (hl z hz).2), add_zero]

private theorem exists_prism_subdivision [TopologicalSpace E] (K : Set E) (hK : IsCompact K)
    (H : C(I × E, E)) (f : List E → V) (hf : Near (H '' (univ ×ˢ K)) f) :
    ∃ t : ℕ → I, t 0 = 0 ∧ (∃ m, t m = 1) ∧
      ∀ n, Near K (prism (fun x ↦ H (t (n + 1), x)) (fun x ↦ H (t n, x)) f) := by
  classical
  let Good (S : Set I) : Prop := ∀ x ∈ K, ∃ U ∈ 𝓝 x, ∃ W : Set E,
    MapsTo H (S ×ˢ U) W ∧ ∀ l : List E, (∀ z ∈ l, z ∈ W) → f l = 0
  let c : {S : Set I // IsOpen S ∧ Good S} → Set I := Subtype.val
  have hcover : univ ⊆ ⋃ i, c i := by
    intro t _
    have hrect (x : K) : ∃ A : Set I, ∃ B W : Set E,
        IsOpen A ∧ IsOpen B ∧ t ∈ A ∧ x.val ∈ B ∧ MapsTo H (A ×ˢ B) W ∧
          ∀ l : List E, (∀ z ∈ l, z ∈ W) → f l = 0 := by
      have hx : H (t, x.val) ∈ H '' (univ ×ˢ K) :=
        ⟨(t, x.val), ⟨mem_univ _, x.property⟩, rfl⟩
      obtain ⟨W, hW, hzero⟩ := hf _ hx
      have hpre : IsOpen (H ⁻¹' interior W) := isOpen_interior.preimage H.continuous
      have hmem : (t, x.val) ∈ H ⁻¹' interior W := mem_interior_iff_mem_nhds.mpr hW
      obtain ⟨A, B, hA, hB, ht, hxB, hsub⟩ := isOpen_prod_iff.mp hpre t x.val hmem
      exact ⟨A, B, W, hA, hB, ht, hxB, fun _ hp ↦ interior_subset (hsub hp), hzero⟩
    choose A B W hA hB ht hxB hmaps hzero using hrect
    obtain ⟨s, hs⟩ := hK.elim_finite_subcover B hB
      (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxB ⟨x, hx⟩⟩)
    let S : Set I := ⋂ i ∈ s, A i
    have hS : IsOpen S := isOpen_biInter_finset fun i _ ↦ hA i
    have hSt : t ∈ S := mem_iInter₂.mpr fun i _ ↦ ht i
    have hgood : Good S := by
      intro x hx
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hx)
      obtain ⟨his, hxi⟩ := mem_iUnion.mp hi
      refine ⟨B i, (hB i).mem_nhds hxi, W i, ?_, hzero i⟩
      intro p hp
      exact hmaps i ⟨mem_iInter₂.mp hp.1 i his, hp.2⟩
    exact mem_iUnion.mpr ⟨⟨S, hS, hgood⟩, hSt⟩
  obtain ⟨t, ht, hmono, ⟨m, hm⟩, hsub⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval (c := c) (fun i ↦ i.property.1) hcover
  refine ⟨t, ht, ⟨m, hm m le_rfl⟩, fun n x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hsub n
  obtain ⟨U, hU, W, hmaps, hzero⟩ := i.property.2 x hx
  have hle : t n ≤ t (n + 1) := hmono (Nat.le_succ _)
  exact ⟨U, hU, fun l hl ↦ prism_zero_of_mapsTo _ _ f l
    (fun y hy ↦ hmaps ⟨hi ⟨hle, le_rfl⟩, hy⟩)
    (fun y hy ↦ hmaps ⟨hi ⟨le_rfl, hle⟩, hy⟩) hzero hl⟩

/-- Near a compact subset of a contractible space, a cochain whose coboundary vanishes near
the compact trace of a contraction admits a local primitive. -/
public theorem compact_primitive [TopologicalSpace E] [ContractibleSpace E]
    (K : Set E) (hK : IsCompact K) :
    ∃ L : Set E, IsCompact L ∧ ∀ f : List E → V, Near L (cob f) →
      ∃ g : List E → V, Near K (f - cob g) := by
  obtain ⟨base, ⟨H⟩⟩ := id_nullhomotopic E
  let trace : Set E := H '' (univ ×ˢ K)
  refine ⟨insert base trace, ((isCompact_univ.prod hK).image H.continuous).insert base, ?_⟩
  intro f hf
  obtain ⟨t, ht₀, ⟨m, hm⟩, hprism⟩ :=
    exists_prism_subdivision K hK H.toContinuousMap (cob f)
      (fun x hx ↦ hf x (mem_insert_of_mem _ hx))
  let u (n : ℕ) (x : E) := H (t n, x)
  have hu₀ : u 0 = id := by
    funext x
    change H (t 0, x) = x
    rw [ht₀]
    exact H.apply_zero x
  have hum : u m = fun _ ↦ base := by
    funext x
    change H (t m, x) = base
    rw [hm]
    exact H.apply_one x
  have hprefix (n : ℕ) :
      ∃ g : List E → V, Near K (fun l ↦ f l - f (l.map (u n)) - cob g l) := by
    induction n with
    | zero =>
      refine ⟨0, fun x _ ↦ ⟨univ, univ_mem, fun l _ ↦ ?_⟩⟩
      have hz : cob (0 : List E → V) l = 0 := by
        simpa only [sub_self] using (cob_sub f f l)
      simp only [hu₀, List.map_id_fun, id_eq, sub_self, hz]
    | succ n ih =>
      obtain ⟨g, hg⟩ := ih
      let p := prism (u (n + 1)) (u n) f
      refine ⟨g + p, ?_⟩
      have hs := near_add_local hg (hprism n)
      convert hs using 1
      funext l
      change f l - f (l.map (u (n + 1))) - cob (g + p) l =
        (f l - f (l.map (u n)) - cob g l) + prism (u (n + 1)) (u n) (cob f) l
      have hp : f (l.map (u n)) - f (l.map (u (n + 1))) - cob p l =
          prism (u (n + 1)) (u n) (cob f) l := by
        apply sub_eq_iff_eq_add.mpr
        exact (cob_prism_add_prism_cob (u (n + 1)) (u n) f l).symm.trans (add_comm _ _)
      rw [cob_add, ← hp]
      abel
  obtain ⟨g, hg⟩ := hprefix m
  let a (l : List E) := f (base :: l.map (u m))
  refine ⟨g + a, ?_⟩
  have ha (l : List E) : f (l.map (u m)) - cob a l = 0 := by
    obtain ⟨W, hW, hzero⟩ := hf base (mem_insert _ _)
    have hc := hzero (base :: l.map (u m)) (by
      intro z hz
      simp only [hum, List.mem_cons, List.mem_map] at hz
      rcases hz with rfl | ⟨y, hy, rfl⟩ <;> exact mem_of_mem_nhds hW)
    rwa [cob_cons, cob_map] at hc
  convert hg using 1
  funext l
  change f l - cob (g + a) l = f l - f (l.map (u m)) - cob g l
  have ha' := sub_eq_zero.mp (ha l)
  rw [cob_add, ha']
  abel

end TopologyByExample.AsphericalCW

end _Consolidated_009

-- Source: AsphericalCW/Climb.lean
section _Consolidated_010

/-!
# Equivariant cyclic cochains

Successive splittings and coboundaries turn the constant degree-zero cochain into
a locally vanishing cochain when the marks include a locally constant one around
each point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Filter Set Topology

namespace TopologyByExample.AsphericalCW.Cyclic

variable {E : Type*}

section Coboundary

variable {A : Type*} [AddCommGroup A]

private theorem cob_congr_on (U : Set E) (f g : List E → A)
    (h : ∀ m : List E, (∀ z ∈ m, z ∈ U) → f m = g m)
    (l : List E) (hl : ∀ z ∈ l, z ∈ U) : cob f l = cob g l := by
  induction l generalizing f g with
  | nil => rfl
  | cons x xs ih =>
    have htail : ∀ z ∈ xs, z ∈ U := fun z hz ↦ hl z (List.mem_cons_of_mem x hz)
    rw [cob_cons, cob_cons, h xs htail, ih _ _ ?_ htail]
    intro m hm
    apply h
    intro z hz
    rcases List.mem_cons.mp hz with rfl | hz
    · exact hl _ List.mem_cons_self
    · exact hm z hz

theorem cob_zero_apply (l : List E) : cob (0 : List E → A) l = 0 := by
  induction l with
  | nil => rfl
  | cons x xs ih => exact (show (0 : A) - cob (0 : List E → A) xs = 0 by rw [ih, sub_zero])

end Coboundary

variable {p : ℕ}

/-- Cochains that intertwine the action on entries with rotation of their values. -/
@[expose] def EquivC [AddAction (ZMod p) E] (f : List E → V p) : Prop :=
  ∀ (k : ZMod p) (l : List E), f (l.map (k +ᵥ ·)) = rot k (f l)

/-- The constant cochain of degree zero, represented on lists of length one. -/
@[expose] def start (p : ℕ) (l : List E) : V p :=
  if l.length = 1 then (fun _ ↦ 1) else 0

/-- Apply the marked splitting using the label at the first entry. -/
@[expose] def divide (b : Bool) (c : E → ZMod p) (f : List E → V p) : List E → V p
  | [] => 0
  | x :: xs => split b (c x) (f (x :: xs))

/-- Take one splitting and coboundary for each label, alternating the periodic operators. -/
@[expose] def climb (b : Bool) (f : List E → V p) (cs : List (E → ZMod p)) : List E → V p :=
  match cs with
  | [] => f
  | c :: cs => climb (!b) (cob (divide b c f)) cs

private theorem divide_eq_on (b : Bool) (c : E → ZMod p) (f : List E → V p)
    (hn : f [] = 0) (U : Set E) (k : ZMod p) (hc : ∀ e ∈ U, c e = k)
    (l : List E) (hl : ∀ z ∈ l, z ∈ U) :
    divide b c f l = split b k (f l) := by
  cases l with
  | nil => rw [divide, hn, map_zero]
  | cons x xs => rw [divide, hc x (hl x List.mem_cons_self)]

private theorem climb_zero_on (b : Bool) (f : List E → V p) (cs : List (E → ZMod p))
    (U : Set E) (h : ∀ l : List E, (∀ z ∈ l, z ∈ U) → f l = 0)
    (l : List E) (hl : ∀ z ∈ l, z ∈ U) : climb b f cs l = 0 := by
  induction cs generalizing b f with
  | nil => exact h l hl
  | cons c cs ih =>
    rw [climb]
    apply ih _ _
    intro m hm
    rw [cob_congr_on U (divide b c f) 0 ?_ m hm, cob_zero_apply]
    intro a ha
    cases a with
    | nil => rfl
    | cons x xs => rw [divide, h _ ha, map_zero]; rfl

private theorem climb_zero_on_mark (b : Bool) (f : List E → V p) (cs : List (E → ZMod p))
    (hn : f [] = 0) (hd : ∀ l : List E, cob f l = 0) (U : Set E)
    (c : E → ZMod p) (hc : c ∈ cs) (k : ZMod p) (hk : ∀ e ∈ U, c e = k)
    (l : List E) (hl : ∀ z ∈ l, z ∈ U) : climb b f cs l = 0 := by
  induction cs generalizing b f with
  | nil => exact (List.not_mem_nil hc).elim
  | cons d ds ih =>
    rw [climb]
    rcases List.mem_cons.mp hc with rfl | hc
    · apply climb_zero_on _ _ _ U ?_ l hl
      intro m hm
      rw [cob_congr_on U _ _ (divide_eq_on b c f hn U k hk) m hm, cob_hom, hd, map_zero]
    · exact ih (!b) _ (cob_nil _) (cob_cob _) hc

private theorem cob_start (l : List E) : cob (start p) l = 0 := by
  cases l with
  | nil => rfl
  | cons x xs =>
    rw [cob_cons]
    cases xs with
    | nil => simp only [start, List.length_nil, zero_ne_one, ↓reduceIte, List.length_cons,
        Nat.add_eq_right, List.length_eq_zero_iff, cob_nil, sub_self]
    | cons y ys =>
      rw [cob_cons]
      have hxy : start p (y :: ys) = start p (x :: ys) := by simp only [start, List.length_cons,
          Nat.add_eq_right, List.length_eq_zero_iff]
      have hzero : (fun m : List E ↦ start p (x :: y :: m)) = 0 := by
        funext m
        simp only [start, List.length_cons, Nat.add_eq_right, Nat.add_eq_zero_iff,
            List.length_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte, Pi.zero_apply]
      rw [hxy, hzero, cob_zero_apply, sub_zero, sub_self]

variable [NeZero p]

/-- The starting cochain is equivariant, vanishes on the empty list, and is a cocycle in
the kernel of the difference operator. -/
theorem valid_start [AddAction (ZMod p) E] :
    EquivC (E := E) (start p) ∧ (start p : List E → V p) [] = 0 ∧
      (∀ l : List E, op p false (start p l) = 0) ∧ (∀ l : List E, cob (start p) l = 0) := by
  refine ⟨?_, rfl, ?_, cob_start⟩
  · intro k l
    simp only [start, List.length_map]
    split <;> rfl
  · intro l
    unfold start
    split
    · exact op_one
    · exact map_zero _

/-- Splitting lifts a valid cochain through the current operator and yields a valid cochain
for the next operator after taking the coboundary. -/
theorem valid_step [AddAction (ZMod p) E] (b : Bool) (f : List E → V p) (c : E → ZMod p)
    (hf : EquivC f) (hn : f [] = 0) (ho : ∀ l, op p (!b) (f l) = 0)
    (hd : ∀ l, cob f l = 0) (hc : ∀ (k : ZMod p) e, c (k +ᵥ e) = k + c e) :
    let g := divide b c f
    EquivC g ∧ (∀ l, op p b (g l) = f l) ∧ EquivC (cob g) ∧ cob g [] = 0 ∧
      (∀ l, op p b (cob g l) = 0) ∧ (∀ l, cob (cob g) l = 0) := by
  dsimp only
  have hg : EquivC (divide b c f) := by
    intro k l
    cases l with
    | nil => exact (map_zero (rot k)).symm
    | cons x xs =>
      change split b (c (k +ᵥ x)) (f ((x :: xs).map (k +ᵥ ·))) =
        rot k (split b (c x) (f (x :: xs)))
      rw [hc, hf, add_comm k (c x), split_rot]
  have hdiv (l : List E) : op p b (divide b c f l) = f l := by
    cases l with
    | nil => rw [divide, map_zero, hn]
    | cons x xs => exact op_split b (c x) (f (x :: xs)) (ho _)
  refine ⟨hg, hdiv, ?_, rfl, ?_, cob_cob _⟩
  · intro k l
    rw [cob_map, funext (hg k), cob_hom]
  · intro l
    rw [← cob_hom, funext hdiv, hd]

omit [NeZero p] in
/-- A locally constant label among the marks around each point makes the final cochain
vanish locally. -/
theorem climb_near [TopologicalSpace E] (cs : List (E → ZMod p))
    (hc : ∀ e : E, ∃ c ∈ cs, ∀ᶠ y in 𝓝 e, c y = c e) :
    Near univ (climb true (start p) cs) := by
  intro e _
  obtain ⟨c, hc, he⟩ := hc e
  refine ⟨{y | c y = c e}, he, fun l hl ↦ ?_⟩
  exact climb_zero_on_mark true (start p) cs rfl cob_start
    _ c hc (c e) (fun _ hy ↦ hy) l hl

end TopologyByExample.AsphericalCW.Cyclic

end
end _Consolidated_010

-- Source: AsphericalCW/PathLocal.lean
section _Consolidated_011

/-!
# Semilocal simple connectivity of compact CW complexes

At each attachment we use the open cell and the complement of its
centre. The latter has the homotopy type of the preceding complex. A
homotopy equivalence preserves semilocal simple connectivity because
it induces a faithful functor on fundamental groupoids.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

universe u

variable {X : Type u} [TopologicalSpace X]

open CWComplexes

/-- Induction over a compact CW complex by peeling off cells of maximal
dimension. The property can be transferred along homeomorphisms. -/
theorem compactCW_induction (P : ∀ (Y : Type u) [TopologicalSpace Y], Prop)
    (empty : ∀ (Y : Type u) [TopologicalSpace Y] [IsEmpty Y], P Y)
    (iso : ∀ {Y Z : Type u} [TopologicalSpace Y] [TopologicalSpace Z],
      (Y ≃ₜ Z) → P Z → P Y)
    (attach : ∀ {Y : Type u} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]
      {A : Set Y} {n : ℕ}, CellAttach Y A n → P A → P Y)
    (X : Type u) [TopologicalSpace X] [h : CWComplexSpace X] [CompactSpace X] :
    P X := by
  classical
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  have : Finite (Σ n, cw.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, cw.cell n)
  let U (S : Finset (Σ n, cw.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux (S : Finset (Σ n, cw.cell n)) (hs : IsClosed (U S)) : P (U S) := by
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      rcases S.eq_empty_or_nonempty with hS | hS
      · have : IsEmpty (U S) := ⟨fun z ↦ by simpa [U, hS] using z.property⟩
        exact empty _
      obtain ⟨c, hc, _, ht, ⟨ca⟩⟩ := cw_peel_max_cell S hS hs
      have hsub : U (S.erase c) ⊆ U S :=
        iUnion₂_subset fun _ hu _ hz ↦ mem_biUnion (Finset.mem_of_mem_erase hu) hz
      have : CompactSpace (U S) := isCompact_iff_compactSpace.mp hs.isCompact
      have hprev := ih (S.erase c) (Finset.erase_ssubset hc) ht
      exact attach ca (iso (subcomplexSubtypeHomeomorph hsub) hprev)
  have hU : U Finset.univ = univ := by
    simp only [U, Finset.mem_univ, iUnion_true, iUnion_sigma]
    exact Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  exact iso ((Homeomorph.setCongr hU).trans (Homeomorph.Set.univ X)).symm
    (aux Finset.univ (by rw [hU]; exact isClosed_univ))

/-- A homotopy equivalence detects homotopies of paths with fixed endpoints. -/
theorem Semilocal.of_homotopyEquiv {Y : Type*} [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (h : Semilocal Y) : Semilocal X := by
  intro x
  obtain ⟨V, hv, ht⟩ := h (e x)
  refine ⟨e ⁻¹' V, e.continuous.continuousAt.preimage_mem_nhds hv, ?_⟩
  intro a b p q hp hq
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  exact @CategoryTheory.Functor.map_injective _ _ _ _ (FundamentalGroupoid.mk a)
    (FundamentalGroupoid.mk b) E.functor E.faithful_functor _ _
    (ht (p.map e.continuous) (q.map e.continuous) hp hq)

private theorem trivialPaths_image {U : Set X} {V : Set U} (ht : TrivialPaths V) :
    TrivialPaths (Subtype.val '' V) := by
  intro a b p q hp hq
  have hsub : Subtype.val '' V ⊆ U := image_subset_iff.mpr fun y _ ↦ y.property
  have hp' : ∀ t, p t ∈ U := fun t ↦ hsub (hp t)
  have hq' : ∀ t, q t ∈ U := fun t ↦ hsub (hq t)
  have ha : a ∈ U := by simpa only [Path.source] using hp' 0
  have hb : b ∈ U := by simpa only [Path.target] using hp' 1
  let r : Path (⟨a, ha⟩ : U) ⟨b, hb⟩ :=
    ⟨⟨fun t ↦ ⟨p t, hp' t⟩, p.continuous.subtype_mk _⟩,
      Subtype.ext p.source, Subtype.ext p.target⟩
  let s : Path (⟨a, ha⟩ : U) ⟨b, hb⟩ :=
    ⟨⟨fun t ↦ ⟨q t, hq' t⟩, q.continuous.subtype_mk _⟩,
      Subtype.ext q.source, Subtype.ext q.target⟩
  have hr : ∀ t, r t ∈ V := fun t ↦
    (Subtype.val_injective.mem_set_image (s := V) (a := r t)).mp (hp t)
  have hs : ∀ t, s t ∈ V := fun t ↦
    (Subtype.val_injective.mem_set_image (s := V) (a := s t)).mp (hq t)
  exact congrArg (fun u ↦ Path.Homotopic.Quotient.map u
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X))) (ht r s hr hs)

private theorem semilocalAt_of_open {U : Set X} (ho : IsOpen U)
    (h : Semilocal U) {x : X} (hx : x ∈ U) : ∃ V ∈ 𝓝 x, TrivialPaths V := by
  obtain ⟨V, hv, ht⟩ := h ⟨x, hx⟩
  exact ⟨Subtype.val '' V, ho.isOpenMap_subtypeVal.image_mem_nhds hv, trivialPaths_image ht⟩

/-- Attaching a single cell preserves semilocal simple connectivity. -/
theorem semilocal_cellAttach [T2Space X] {A : Set X} {n : ℕ} (ca : CellAttach X A n)
    (ha : Semilocal A) : Semilocal X := by
  intro x
  by_cases hx : x ∈ A
  · cases n with
    | zero =>
      have ho : IsOpen A := isClosed_compl_iff.mp (by
        rw [ca.compl_eq_singleton_zero]; exact isClosed_singleton)
      exact semilocalAt_of_open ho ha hx
    | succ n =>
      exact semilocalAt_of_open isClosed_singleton.isOpen_compl
        (ha.of_homotopyEquiv ca.puncturedHomotopyEquiv)
        (fun h ↦ ca.center_mem_compl ((show x = ca.center from h) ▸ hx))
  · have : ContractibleSpace (Aᶜ : Set X) := ca.openCell_contractible
    exact semilocalAt_of_open ca.isClosed_A.isOpen_compl
      (fun _ ↦ ⟨univ, univ_mem, fun _ _ _ _ _ _ ↦ Subsingleton.elim ..⟩) hx

/-- Every compact CW complex admits the path-class covering. -/
theorem cw_semilocal (X : Type u) [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X] :
    Semilocal X :=
  compactCW_induction Semilocal (fun _ _ _ x ↦ isEmptyElim x)
    (fun e h ↦ h.of_homotopyEquiv e.toHomotopyEquiv)
    (fun ca ↦ semilocal_cellAttach ca) X


end TopologyByExample.AsphericalCW

end
end _Consolidated_011

-- Source: AsphericalCW/Universal.lean
section _Consolidated_012

/-!
# Monodromy and deck translations of the path-class covering

The lift of a path follows its successive initial segments. Thus the
monodromy is concatenation on the right, which determines each projected
path class from its lifted endpoints. Prefixing by inverse loops on the left
gives a free action of the fundamental group on this simply connected cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

universe u

variable {X : Type u} [TopologicalSpace X]

namespace PathCover

variable {x y z : X}

private theorem mk_inj {a b : Path.Homotopic.Quotient x y}
    (h : (⟨y, a⟩ : PathCover x) = ⟨y, b⟩) : a = b := by
  simpa only [mk.injEq, heq_eq_eq, true_and] using h

private theorem mk_cast (a : Path.Homotopic.Quotient x y) (h : z = y) :
    (⟨z, a.cast rfl h⟩ : PathCover x) = ⟨y, a⟩ := by
  subst z
  simp only [Path.Homotopic.Quotient.cast_rfl_rfl]

private theorem trans_cast (a : Path.Homotopic.Quotient x y)
    (b : Path.Homotopic.Quotient y z) {u v} (hu : u = y) (hv : v = z) :
    (a.cast rfl hu).trans (b.cast hu hv) = (a.trans b).cast rfl hv := by
  subst u v
  simp only [Path.Homotopic.Quotient.cast_rfl_rfl]

/-- The lift obtained by continuing a path class along the successive initial
segments of a path. -/
def initial (a : Path.Homotopic.Quotient x y) (p : Path y z) (t : I) : PathCover x :=
  ⟨p t, (a.cast rfl p.source).trans (.mk (p.subpath 0 t))⟩

theorem initial_zero (a : Path.Homotopic.Quotient x y) (p : Path y z) :
    initial a p 0 = ⟨y, a⟩ := by
  simp only [initial, Path.subpath_self, Path.Homotopic.Quotient.mk_refl,
    Path.Homotopic.Quotient.trans_refl]
  exact mk_cast _ _

theorem initial_one (a : Path.Homotopic.Quotient x y) (p : Path y z) :
    initial a p 1 = ⟨z, a.trans (.mk p)⟩ := by
  simp only [initial, Path.subpath_zero_one, Path.Homotopic.Quotient.mk_cast, trans_cast]
  exact mk_cast _ _

theorem continuous_initial (a : Path.Homotopic.Quotient x y) (p : Path y z) :
    Continuous (initial a p) := by
  refine continuous_def.mpr fun S hS ↦ isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
  obtain ⟨V, hV, hv⟩ := hS (initial a p t) ht
  have hue : ∀ᶠ s in 𝓝 t, uIcc t s ⊆ p ⁻¹' V :=
    tendsto_smallSets_iff.mp (tendsto_const_nhds.uIcc tendsto_id)
      _ (p.continuous.continuousAt.preimage_mem_nhds hV)
  filter_upwards [hue] with s hs
  have hsub : range (p.subpath t s) ⊆ V := by
    rw [Path.range_subpath]
    exact image_subset_iff.mpr hs
  have he := hv (p.subpath t s) (range_subset_iff.mp hsub)
  simpa only [mem_preimage, initial, follow, Path.Homotopic.Quotient.trans_assoc,
    Path.Homotopic.mk_subpath_trans_mk_subpath] using he

instance : PathConnectedSpace (PathCover x) where
  nonempty := ⟨⟨x, .refl x⟩⟩
  joined e f := by
    have h : ∀ z : PathCover x, Joined (⟨x, .refl x⟩ : PathCover x) z := by
      rintro ⟨y, p⟩
      induction p using Path.Homotopic.Quotient.ind with
      | mk p =>
        exact ⟨⟨⟨initial (.refl x) p, continuous_initial _ _⟩, initial_zero _ _,
          (initial_one _ _).trans (by simp only [Path.Homotopic.Quotient.refl_trans])⟩⟩
    exact (h e).symm.trans (h f)

section

variable (hc : IsCoveringMap (proj (x := x)))

include hc in
private theorem monodromy (a : Path.Homotopic.Quotient x y)
    (b : Path.Homotopic.Quotient y z) :
    (hc.monodromy b ⟨⟨y, a⟩, rfl⟩).val = ⟨z, a.trans b⟩ := by
  induction b using Path.Homotopic.Quotient.ind with
  | mk p =>
    exact (hc.monodromy_eq_apply_one
      (Γ := ⟨initial a p, continuous_initial a p⟩) rfl (initial_zero a p)).trans (initial_one a p)

include hc in
private theorem endpoint (e f : PathCover x) (p : Path.Homotopic.Quotient e f) :
    e.route.trans (p.map ⟨proj, hc.continuous⟩) = f.route := by
  apply mk_inj
  exact (monodromy hc e.route _).symm.trans (congrArg Subtype.val (hc.monodromy_map p))

include hc in
/-- Each lifted path class is determined by its pair of endpoints. -/
theorem simplyConnected_of_covering : SimplyConnectedSpace (PathCover x) := by
  refine simply_connected_iff_paths_homotopic.mpr ⟨inferInstance, fun e f ↦ ⟨fun p q ↦ ?_⟩⟩
  have he := (endpoint hc e f p).trans (endpoint hc e f q).symm
  apply hc.injective_path_homotopic_map
  simpa only [← Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.symm_trans,
    Path.Homotopic.Quotient.refl_trans] using congrArg e.route.symm.trans he

end

/-- Left action by prefixing the inverse loop, with multiplication of loops
taken in categorical order. -/
instance : MulAction (FundamentalGroup X x) (PathCover x) where
  smul g e := ⟨e.proj, (g⁻¹).asHom.trans e.route⟩
  one_smul e := by
    change (⟨e.proj, ((1 : FundamentalGroup X x)⁻¹).asHom.trans e.route⟩ : PathCover x) = e
    rw [inv_one]
    exact congrArg (PathCover.mk e.proj) (Path.Homotopic.Quotient.refl_trans e.route)
  mul_smul g h e := by
    change (⟨e.proj, ((g * h)⁻¹).asHom.trans e.route⟩ : PathCover x) =
      ⟨e.proj, (g⁻¹).asHom.trans ((h⁻¹).asHom.trans e.route)⟩
    rw [mul_inv_rev, ← Path.Homotopic.Quotient.trans_assoc]
    rfl

@[simp] theorem proj_smul (g : FundamentalGroup X x) (e : PathCover x) :
    (g • e).proj = e.proj := rfl

instance : ContinuousConstSMul (FundamentalGroup X x) (PathCover x) where
  continuous_const_smul g := by
    refine continuous_def.mpr fun S hS e he ↦ ?_
    obtain ⟨V, hV, hv⟩ := hS (g • e) he
    refine ⟨V, hV, ?_⟩
    intro z p hp
    have h : g • e.follow p = (g • e).follow p := by
      change (⟨z, g.asHom.symm.trans (e.route.trans (.mk p))⟩ : PathCover x) =
        ⟨z, (g.asHom.symm.trans e.route).trans (.mk p)⟩
      rw [Path.Homotopic.Quotient.trans_assoc]
    change g • e.follow p ∈ S
    rw [h]
    exact hv p hp

instance : IsCancelSMul (FundamentalGroup X x) (PathCover x) where
  right_cancel' g h e he := by
    have eq := mk_inj (a := g.asHom.symm.trans e.route)
      (b := h.asHom.symm.trans e.route) he
    have he' : g.asHom.symm = h.asHom.symm := by
      simpa only [Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.trans_symm,
          Path.Homotopic.Quotient.trans_refl] using congrArg (·.trans e.route.symm) eq
    apply inv_injective
    exact congrArg FundamentalGroup.fromPath he'

end PathCover


end TopologyByExample.AsphericalCW

end
end _Consolidated_012

-- Source: AsphericalCW/Step.lean
section _Consolidated_013

/-!
# Extending a contraction over one more cell

First extend the boundary homotopy, then contract the resulting disk
relative to its boundary. On the old skeleton this just adds a pause
after the original contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

open Metric

/-- Parameter disk of a classical CW cell. -/
abbrev Disk (n : ℕ) := ↥(closedBall (0 : Fin n → ℝ) 1)

/-- Boundary of the parameter disk. -/
abbrev Rim (n : ℕ) := ↥(sphere (0 : Fin n → ℝ) 1)

/-- The inclusion of the rim into the disk. -/
def rim {n : ℕ} : C(Rim n, Disk n) :=
  ⟨fun x ↦ ⟨x.val, sphere_subset_closedBall x.property⟩, continuous_subtypeVal.subtype_mk _⟩

variable {Y : Type*} [TopologicalSpace Y]

/-- Run at double speed, then wait at the endpoint. -/
def pause : C(C(I, Y), C(I, Y)) where
  toFun g := g.comp ⟨fun t ↦ ⟨min (2 * t.val) 1, by
    exact ⟨le_min (mul_nonneg (by norm_num) t.property.1) zero_le_one, min_le_right _ _⟩⟩,
    by fun_prop⟩
  continuous_toFun := by fun_prop

@[simp] theorem pause_zero (g : C(I, Y)) : pause g 0 = g 0 := by
  change g _ = g 0
  congr 1
  exact Subtype.ext (by simp)

@[simp] theorem pause_one (g : C(I, Y)) : pause g 1 = g 1 := by
  change g _ = g 1
  congr 1
  exact Subtype.ext (by norm_num)

/-- Extend a contraction on the rim, allowing the boundary homotopy to pause. -/
theorem step_cell [SimplyConnectedSpace Y] [AsphericalSpace Y] {n : ℕ}
    (f : C(Disk n, Y)) (y : Y) (H : C(Rim n, C(I, Y)))
    (h₀ : ∀ x, H x 0 = f (rim x)) (h₁ : ∀ x, H x 1 = y) :
    ∃ G : C(Disk n, C(I, Y)), (∀ x, G x 0 = f x) ∧ (∀ x, G x 1 = y) ∧
      ∀ x : Rim n, G (rim x) = pause (H x) := by
  obtain ⟨L, hl, he⟩ := extend_cell f H h₀
  change ∀ x : Rim n, L (rim x) = H x at he
  let g : C(Disk n, Y) := ⟨fun x ↦ L x 1, by fun_prop⟩
  have hg (x : Rim n) : g (rim x) = y := by
    change L (rim x) 1 = y
    rw [he, h₁]
  obtain ⟨R, hr, hr', he'⟩ := contract_cell g y hg
  change ∀ x : Rim n, R (rim x) = ContinuousMap.const I y at he'
  let A : f.Homotopy g := ⟨L.uncurry.comp (.prodSwap), hl, fun _ ↦ rfl⟩
  let B : g.Homotopy (.const _ y) := ⟨R.uncurry.comp (.prodSwap), hr, hr'⟩
  let T := A.trans B
  refine ⟨(T.toContinuousMap.comp (.prodSwap)).curry, T.map_zero_left,
    T.map_one_left, ?_⟩
  intro x
  ext t
  change A.trans B (t, rim x) = H x ⟨min (2 * t.val) 1,
    le_min (mul_nonneg (by norm_num) t.property.1) zero_le_one, min_le_right _ _⟩
  rw [ContinuousMap.Homotopy.trans_apply]
  split
  · rename_i ht
    change L (rim x) _ = _
    rw [he]
    congr 1
    exact Subtype.ext (min_eq_left (by linarith : 2 * t.val ≤ 1)).symm
  · rename_i ht
    change R (rim x) _ = _
    rw [he', ← h₁ x]
    change H x 1 = _
    congr 1
    exact Subtype.ext (min_eq_right (by linarith : 1 ≤ 2 * t.val)).symm

end TopologyByExample.AsphericalCW

end
end _Consolidated_013

-- Source: AsphericalCW/Descent.lean
section _Consolidated_014

/-!
# Local constancy sets of equivariant labels cannot cover a contractible space finitely

Apply the periodic cyclic operators to augmented cochains on lists of
points. A finite family of labels would let us climb from the constant
degree-zero cochain to one that vanishes locally. Contractibility lets
us descend again by taking primitives on successively smaller compact
sets. At the bottom we would have written one as the norm of a fixed
integral vector, which is impossible for a group of order greater than one.

The compact sets matter here. The contraction need not admit a single
subdivision of its time interval that works on the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

namespace Cyclic

variable {p : ℕ} {E : Type*} [AddAction (ZMod p) E]

/-- Turn any cochain into an equivariant one by translating the inputs of
its zeroth component. This operation fixes every equivariant cochain. -/
private def regular (f : List E → V p) (l : List E) (i : ZMod p) : ℤ :=
  f (l.map (-i +ᵥ ·)) 0

private theorem equiv_regular (f : List E → V p) : EquivC (regular f) := by
  intro k l
  ext i
  change f ((l.map (k +ᵥ ·)).map (-i +ᵥ ·)) 0 = f (l.map (-(i - k) +ᵥ ·)) 0
  rw [List.map_map]
  simp only [Function.comp_def, ← add_vadd, show -(i - k) = -i + k by abel]

private theorem cob_regular (f : List E → V p) (l : List E) (i : ZMod p) :
    cob (regular f) l i = cob f (l.map (-i +ᵥ ·)) 0 := by
  let ev (k : ZMod p) : V p →+ ℤ := ⟨⟨fun v ↦ v k, rfl⟩, fun _ _ ↦ rfl⟩
  change ev i (cob (regular f) l) = ev 0 (cob f (l.map (-i +ᵥ ·)))
  rw [cob_map, ← cob_hom, ← cob_hom]
  rfl

variable [NeZero p] [TopologicalSpace E] [ContinuousConstVAdd (ZMod p) E] [ContractibleSpace E]

private theorem equiv_primitive (K : Set E) (hK : IsCompact K) :
    ∃ L : Set E, IsCompact L ∧ ∀ f : List E → V p, EquivC f → Near L (cob f) →
      ∃ g : List E → V p, EquivC g ∧ Near K (f - cob g) := by
  let S := ⋃ i : ZMod p, (-i +ᵥ ·) '' K
  have hS : IsCompact S := isCompact_iUnion fun _ ↦ hK.image (continuous_const_vadd _)
  obtain ⟨L, hL, h⟩ := compact_primitive (V := V p) S hS
  refine ⟨L, hL, fun f hf hc ↦ ?_⟩
  obtain ⟨g, hg⟩ := h f hc
  refine ⟨regular g, equiv_regular g, fun x hx ↦ ?_⟩
  have hs (i : ZMod p) : -i +ᵥ x ∈ S :=
    mem_iUnion.mpr ⟨i, mem_image_of_mem _ hx⟩
  choose U hu he using fun i ↦ hg _ (hs i)
  refine ⟨⋂ i : ZMod p, (-i +ᵥ ·) ⁻¹' U i,
    iInter_mem.mpr (fun i ↦ (continuous_const_vadd (-i)).continuousAt (hu i)), ?_⟩
  intro l hl
  apply sub_eq_zero.mpr
  ext i
  rw [cob_regular, ← sub_eq_zero]
  have h' := he i (l.map (-i +ᵥ ·)) (by
    intro z hz
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hz
    exact mem_iInter.mp (hl v hv) i)
  rw [Pi.sub_apply, hf] at h'
  have h0 := congrFun h' 0
  change f l (0 - -i) - cob g (l.map (-i +ᵥ ·)) 0 = 0 at h0
  simpa only [sub_neg_eq_add, zero_add] using h0

/-- Undo the marked splittings, retaining a local coboundary modulo the
current cyclic operator. -/
private theorem descend (cs : List (E → ZMod p))
    (hc : ∀ c ∈ cs, ∀ (k : ZMod p) e, c (k +ᵥ e) = k + c e)
    (b : Bool) (f : List E → V p) (hf : EquivC f) (hn : f [] = 0)
    (ho : ∀ l, op p (!b) (f l) = 0) (hd : ∀ l, cob f l = 0)
    (hl : Near univ (climb b f cs)) (K : Set E) (hK : IsCompact K) :
    ∃ t : List E → V p, EquivC t ∧ Near K (f - fun l ↦ op p b (cob t l)) := by
  induction cs generalizing b f K with
  | nil =>
    refine ⟨0, fun k l ↦ (map_zero (rot k)).symm, fun x _ ↦ ?_⟩
    obtain ⟨U, hu, h⟩ := hl x trivial
    refine ⟨U, hu, fun l hU ↦ ?_⟩
    change f l - op p b (cob (0 : List E → V p) l) = 0
    rw [cob_zero_apply, map_zero, sub_zero]
    exact h _ hU
  | cons c cs ih =>
    let g := divide b c f
    obtain ⟨hg, hgf, hgc, hgn, hgo, hgd⟩ := valid_step b f c hf hn ho hd
      (hc c List.mem_cons_self)
    obtain ⟨L, hL, h⟩ := equiv_primitive (p := p) K hK
    obtain ⟨t, ht, ht'⟩ := ih (fun d hm ↦ hc d (List.mem_cons_of_mem c hm)) (!b) (cob g)
      hgc hgn (by simpa only [Bool.not_not] using hgo) hgd hl L hL
    let a : List E → V p := fun l ↦ g l - op p (!b) (t l)
    have ha : EquivC a := by
      intro k l
      change g (l.map _) - op p (!b) (t (l.map _)) = rot k (g l - op p (!b) (t l))
      rw [ht, op_rot, map_sub, show g _ = _ from hg k l]
    have hcob : cob a = cob g - fun l ↦ op p (!b) (cob t l) := by
      funext l
      exact (cob_sub_apply g (fun m ↦ op p (!b) (t m)) l).trans
        (congrArg (cob g l - ·) (cob_hom _ t l))
    obtain ⟨s, hs, hs'⟩ := h a ha (hcob.symm ▸ ht')
    refine ⟨s, hs, fun x hx ↦ ?_⟩
    obtain ⟨U, hu, hU⟩ := hs' x hx
    refine ⟨U, hu, fun l hl' ↦ ?_⟩
    have he : g l - op p (!b) (t l) = cob s l := sub_eq_zero.mp (hU l hl')
    change f l - op p b (cob s l) = 0
    rw [← he, map_sub, show op p b (g l) = f l from hgf l,
      show op p b (op p (!b) (t l)) = 0 by simpa only [Bool.not_not] using op_op (!b) (t l)]
    simp only [sub_zero, sub_self]

/-- On a contractible space there is no finite family of equivariant colourings
with at least one locally constant at each point. -/
theorem no_colors (hp : 1 < p) (cs : List (E → ZMod p))
    (hc : ∀ c ∈ cs, ∀ (k : ZMod p) e, c (k +ᵥ e) = k + c e)
    (hl : ∀ e : E, ∃ c ∈ cs, ∀ᶠ y in 𝓝 e, c y = c e) : False := by
  let x := Classical.arbitrary E
  obtain ⟨hf, hn, ho, hd⟩ := valid_start (E := E) (p := p)
  obtain ⟨t, ht, h⟩ := descend cs hc true (start p) hf hn ho hd
    (climb_near cs hl) {x} isCompact_singleton
  obtain ⟨U, hu, hU⟩ := h x rfl
  have he := hU [x] (by simpa using mem_of_mem_nhds hu)
  apply norm_ne_one hp (t []) (ht 1 []).symm
  simpa only [cob_cons, cob_nil, sub_zero, start, List.length_cons, List.length_nil, zero_add,
      ↓reduceIte] using (sub_eq_zero.mp he).symm

end Cyclic

end TopologyByExample.AsphericalCW

end
end _Consolidated_014

-- Source: AsphericalCW/Layer.lean
section _Consolidated_015

/-!
# Gluing homotopies on the lifted cells of one dimension

A point over an open cell determines its disk parameter and then its
entire lifted characteristic map. This makes homotopies on different
lifts compatible once they agree on the preceding skeleton.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

open Metric Topology.RelCWComplex

variable {X E : Type*} [TopologicalSpace X] [TopologicalSpace E] [T2Space X]
  [hX : CWComplex (univ : Set X)] {p : E → X} {n : ℕ}

/-- The part of a covering lying above the cells of dimension less than n. -/
def stage (p : E → X) (n : ℕ) := p ⁻¹' (skeletonLT (univ : Set X) n : Set X)

/-- The characteristic map on the closed parameter disk. -/
def diskMap (i : hX.cell n) : C(Disk n, X) :=
  ⟨fun v ↦ hX.map n i v.val, continuousOn_iff_continuous_domRestrict.mp (hX.continuousOn n i)⟩

omit [T2Space X] in
private theorem disk_range (i : hX.cell n) :
    range (diskMap i) = closedCell (C := (univ : Set X)) n i := by
  ext z
  exact ⟨fun ⟨x, hx⟩ ↦ ⟨x.val, x.property, hx⟩, fun ⟨x, hx, he⟩ ↦ ⟨⟨x, hx⟩, he⟩⟩

theorem boundary_mem {i : hX.cell n} {b : C(Disk n, E)}
    (hb : p ∘ b = diskMap i) (x : Rim n) : b (rim x) ∈ stage p n := by
  change (p ∘ b) (rim x) ∈ (skeletonLT (univ : Set X) n : Set X)
  rw [hb]
  exact cellFrontier_subset_skeletonLT (C := (univ : Set X)) n i ⟨x.val, x.property, rfl⟩

private theorem inner_mem {i : hX.cell n} {b : C(Disk n, E)} (hb : p ∘ b = diskMap i)
    {x : Disk n} (hx : b x ∉ stage p n) : x.val ∈ ball (0 : Fin n → ℝ) 1 := by
  apply mem_ball.mpr
  apply (mem_closedBall.mp x.property).lt_of_ne
  exact fun he ↦ hx (boundary_mem hb ⟨x.val, mem_sphere.mpr he⟩)

private theorem rim_of_mem {i : hX.cell n} {b : C(Disk n, E)} (hb : p ∘ b = diskMap i)
    {x : Disk n} (he : b x ∈ stage p n) : x.val ∈ sphere (0 : Fin n → ℝ) 1 := by
  apply mem_sphere.mpr
  apply le_antisymm (mem_closedBall.mp x.property)
  by_contra! hlt
  have ho : p (b x) ∈ openCell (C := (univ : Set X)) n i :=
    ⟨x.val, mem_ball.mpr hlt, (congrFun hb x).symm⟩
  exact disjoint_left.mp (disjoint_skeletonLT_openCell le_rfl) he ho

private theorem unique_inner (hp : IsCoveringMap p) {i j : hX.cell n}
    {b c : C(Disk n, E)} (hb : p ∘ b = diskMap i) (hc : p ∘ c = diskMap j)
    {x y : Disk n} (hx : b x ∉ stage p n) (he : b x = c y) :
    i = j ∧ b = c ∧ x = y := by
  have h₁ := inner_mem hb hx
  have h₂ := inner_mem hc (show c y ∉ stage p n by rwa [← he])
  have ha : hX.map n i x.val = hX.map n j y.val :=
    (congrFun hb x).symm.trans ((congrArg p he).trans (congrFun hc y))
  have hij : i = j := by
    by_contra hne
    have hd := disjoint_openCell_of_ne (C := (univ : Set X)) (i := i) (j := j)
      (by simpa only [ne_eq, Sigma.mk.injEq, heq_eq_eq, true_and] using hne)
    exact disjoint_left.mp hd ⟨x.val, h₁, ha⟩ ⟨y.val, h₂, rfl⟩
  subst j
  rw [← hX.source_eq n i] at h₁ h₂
  have hxy : x = y := Subtype.ext ((hX.map n i).injOn h₁ h₂ ha)
  subst y
  have : ContractibleSpace (Disk n) :=
    (convex_closedBall (0 : Fin n → ℝ) 1).contractibleSpace
      ⟨0, mem_closedBall_self zero_le_one⟩
  have : LocallyPathConnectedSpace (Disk n) :=
    Convex.locallyPathConnectedSpace _ (convex_closedBall _ _)
  exact ⟨rfl, (hp.existsUnique_continuousMap_lifts (diskMap i) x (b x) (congrFun hb x)).unique
    ⟨rfl, hb⟩ ⟨he.symm, hc⟩, rfl⟩

variable {Z : Type*} [TopologicalSpace Z]

/-- Paste a family of maps on the lifted cells to one on the preceding skeleton. -/
theorem glue_layer [CompactSpace X] (hp : IsCoveringMap p) (g : E → Z)
    (hg : ContinuousOn g (stage p n))
    (F : ∀ i : hX.cell n, ∀ b : C(Disk n, E), p ∘ b = diskMap i → C(Disk n, Z))
    (hf : ∀ i b hb (x : Rim n), F i b hb (rim x) = g (b (rim x))) :
    ∃ G : E → Z, ContinuousOn G (stage p (n + 1)) ∧ EqOn G g (stage p n) ∧
      ∀ i b hb (x : Disk n), G (b x) = F i b hb x := by
  classical
  have : CompactSpace (Disk n) := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  have : ContractibleSpace (Disk n) :=
    (convex_closedBall (0 : Fin n → ℝ) 1).contractibleSpace
      ⟨0, mem_closedBall_self zero_le_one⟩
  have : LocallyPathConnectedSpace (Disk n) :=
    Convex.locallyPathConnectedSpace _ (convex_closedBall _ _)
  let R (e : E) (z : Z) := ∃ (i : hX.cell n) (b : C(Disk n, E)) (hb : p ∘ b = diskMap i)
    (x : Disk n), b x = e ∧ F i b hb x = z
  let G (e : E) := if h : ∃ z, R e z then h.choose else g e
  have h_old : EqOn G g (stage p n) := by
    intro e he
    dsimp only [G]
    split
    · rename_i h
      obtain ⟨i, b, hb, x, rfl, hx⟩ := h.choose_spec
      have hs := rim_of_mem hb he
      exact hx.symm.trans (hf i b hb ⟨x.val, hs⟩)
    · rfl
  have h_new (i : hX.cell n) (b : C(Disk n, E)) (hb : p ∘ b = diskMap i)
      (x : Disk n) : G (b x) = F i b hb x := by
    have h : ∃ z, R (b x) z := ⟨_, i, b, hb, x, rfl, rfl⟩
    by_cases he : b x ∈ stage p n
    · rw [h_old he]
      have hs := rim_of_mem hb he
      exact (hf i b hb ⟨x.val, hs⟩).symm
    rw [show G (b x) = h.choose from dite_eq_left h]
    obtain ⟨j, c, hc, y, hy, hu⟩ := h.choose_spec
    obtain ⟨rfl, rfl, rfl⟩ := unique_inner hp hb hc he hy.symm
    exact hu.symm
  refine ⟨G, ?_, h_old, h_new⟩
  have := CWComplexes.cw_compact_finiteCells (X := X)
  have : Finite (hX.cell n) := RelCWComplex.FiniteType.finite_cell (C := (univ : Set X)) n
  unfold stage
  rw [Nat.cast_succ, ← skeletonLT_union_iUnion_closedCell_eq_skeletonLT_succ, preimage_union,
    preimage_iUnion]
  have hcls (i : hX.cell n) : IsClosed (p ⁻¹' closedCell (C := (univ : Set X)) n i) :=
    isClosed_closedCell.preimage hp.continuous
  refine (hg.congr h_old).union_of_isClosed
    ((locallyFinite_of_finite _).continuousOn_iUnion hcls ?_)
    ((skeletonLT (univ : Set X) n).closed.preimage hp.continuous)
    (isClosed_iUnion_of_finite hcls)
  intro i
  rw [← disk_range]
  exact continuousOn_lifts hp _ _ fun b hb ↦ (F i b hb).continuous.congr
    (fun x ↦ (h_new i b hb x).symm)

/-- A point of the next stage is either old or on some lifted disk. -/
theorem stage_cases (hp : IsCoveringMap p) {e : E} (he : e ∈ stage p (n + 1)) :
    e ∈ stage p n ∨ ∃ (i : hX.cell n) (b : C(Disk n, E)) (x : Disk n),
      p ∘ b = diskMap i ∧ b x = e := by
  have : ContractibleSpace (Disk n) :=
    (convex_closedBall (0 : Fin n → ℝ) 1).contractibleSpace
      ⟨0, mem_closedBall_self zero_le_one⟩
  have : LocallyPathConnectedSpace (Disk n) :=
    Convex.locallyPathConnectedSpace _ (convex_closedBall _ _)
  unfold stage at he
  rw [Nat.cast_succ, ← skeletonLT_union_iUnion_closedCell_eq_skeletonLT_succ] at he
  rcases he with he | he
  · exact Or.inl he
  obtain ⟨i, hi⟩ := mem_iUnion.mp he
  rw [← disk_range] at hi
  obtain ⟨x, hx⟩ := hi
  obtain ⟨b, ⟨h₁, h₂⟩, _⟩ := hp.existsUnique_continuousMap_lifts (diskMap i) x e hx.symm
  exact Or.inr ⟨i, b, x, h₂, h₁⟩

omit [TopologicalSpace E] in
/-- Compactness of the base suffices for a finite number of stages. -/
theorem stage_all [CompactSpace X] (p : E → X) : ∃ n, stage p n = univ := by
  have := CWComplexes.cw_compact_finiteCells (X := X)
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (RelCWComplex.FiniteDimensional.eventually_isEmpty_cell (C := (univ : Set X)) (D := ∅))
  refine ⟨N, eq_univ_of_forall fun e ↦ ?_⟩
  have he : p e ∈ ⋃ m, ⋃ i, openCell (C := (univ : Set X)) m i := by
    rw [CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))]
    trivial
  obtain ⟨m, hm⟩ := mem_iUnion.mp he
  obtain ⟨i, hi⟩ := mem_iUnion.mp hm
  have hlt : m < N := lt_of_not_ge fun h ↦ (hN m h).false i
  change p e ∈ (skeletonLT (univ : Set X) N : Set X)
  rw [← CWComplex.iUnion_openCell_eq_skeletonLT]
  exact mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨by exact_mod_cast hlt, mem_iUnion.mpr ⟨i, hi⟩⟩⟩

end TopologyByExample.AsphericalCW

end
end _Consolidated_015

-- Source: AsphericalCW/Whitehead.lean
section _Consolidated_016

/-!
# Weak contractibility for coverings of compact CW complexes

A map from a covering of a compact CW complex into a simply connected
aspherical space contracts by induction over the skeleta of the base.
This gives the weakly contractible case of Whitehead's theorem for such
spaces. Compactness is only required downstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

variable {X E Y : Type*} [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace Y]
  [CompactSpace X] {p : E → X} [SimplyConnectedSpace Y] [AsphericalSpace Y]

private theorem shrink_stage [T2Space X] [hX : CWComplex (univ : Set X)]
    (hp : IsCoveringMap p) (f : C(E, Y)) (y : Y) (n : ℕ) :
    ∃ G : E → C(I, Y), ContinuousOn G (stage p n) ∧
      ∀ e ∈ stage p n, G e 0 = f e ∧ G e 1 = y := by
  induction n with
  | zero =>
    have he : stage p 0 = ∅ := by simp only [stage, CharP.cast_eq_zero,
        CWComplex.skeletonLT_zero_eq_empty, preimage_empty]
    rw [he]
    exact ⟨fun _ ↦ .const _ y, continuous_const.continuousOn, by simp⟩
  | succ n ih =>
    obtain ⟨G, hg, he⟩ := ih
    have hex (i : hX.cell n) (b : C(Disk n, E)) (hb : p ∘ b = diskMap i) :
        ∃ F : C(Disk n, C(I, Y)), (∀ x, F x 0 = f (b x)) ∧ (∀ x, F x 1 = y) ∧
          ∀ x : Rim n, F (rim x) = pause (G (b (rim x))) := by
      let H : C(Rim n, C(I, Y)) :=
        ⟨fun x ↦ G (b (rim x)),
          hg.comp_continuous (b.continuous.comp rim.continuous) (boundary_mem hb)⟩
      exact step_cell (f.comp b) y H (fun x ↦ (he _ (boundary_mem hb x)).1)
        (fun x ↦ (he _ (boundary_mem hb x)).2)
    choose F h₀ h₁ hbd using hex
    obtain ⟨T, ht, hold, hnew⟩ := glue_layer hp (fun e ↦ pause (G e))
      (pause.continuous.comp_continuousOn hg) F hbd
    refine ⟨T, ht, fun e hem ↦ ?_⟩
    rcases stage_cases hp hem with h | ⟨i, b, x, hb, rfl⟩
    · rw [hold h, pause_zero, pause_one]
      exact he _ h
    · rw [hnew i b hb x]
      exact ⟨h₀ i b hb x, h₁ i b hb x⟩

/-- All maps into a simply connected aspherical target are null-homotopic
when the domain covers a compact CW complex. -/
theorem homotopic_const [hX : CWComplexSpace X] (hp : IsCoveringMap p)
    (f : C(E, Y)) (y : Y) : f.Homotopic (.const E y) := by
  have := hX.t2
  obtain ⟨h⟩ := hX.cw
  obtain ⟨n, hn⟩ := stage_all p
  obtain ⟨G, hg, he⟩ := shrink_stage hp f y n
  rw [hn, continuousOn_univ] at hg
  rw [hn] at he
  let H : C(E, C(I, Y)) := ⟨G, hg⟩
  exact ⟨H.uncurry.comp .prodSwap, fun e ↦ (he e trivial).1, fun e ↦ (he e trivial).2⟩

/-- A weakly contractible covering of a compact CW complex is contractible. -/
theorem contractible_cover [CWComplexSpace X] (hp : IsCoveringMap p)
    [SimplyConnectedSpace E] [AsphericalSpace E] : ContractibleSpace E := by
  rw [contractible_iff_id_nullhomotopic]
  exact ⟨Classical.arbitrary E, homotopic_const hp _ _⟩

/-- A simply connected aspherical compact CW complex is contractible. -/
theorem contractible [hX : CWComplexSpace X] [SimplyConnectedSpace X] [AsphericalSpace X] :
    ContractibleSpace X := by
  have := hX.t2
  exact contractible_cover (isLocalHomeomorph_iff_isCoveringMap.mp
    (Homeomorph.refl X).isLocalHomeomorph)

end TopologyByExample.AsphericalCW

end
end _Consolidated_016

-- Source: AsphericalCW/Torsion.lean
section _Consolidated_017

/-!
# Torsion in deck groups of contractible covers

A nontrivial finite cyclic subgroup of the deck group would give a finite family
of equivariant labels, at least one locally constant near each point.
The cochain obstruction for a contractible space rules this out. Apply
this to the path-class covering of an aspherical compact CW complex.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]

/-- A group acting freely by deck transformations on a contractible covering of
a locally path-connected compact space has no nontrivial elements of finite order. -/
theorem free_action_torsionFree [LocallyPathConnectedSpace X]
    {E G : Type*} [TopologicalSpace E] [ContractibleSpace E] [Group G] [MulAction G E]
    [IsCancelSMul G E] [ContinuousConstSMul G E] {q : E → X} (hq : IsCoveringMap q)
    (h : ∀ (k : G) (e : E), q (k • e) = q e)
    (g : G) (n : ℕ) (hn : n ≠ 0) (hg : g ^ n = 1) : g = 1 := by
  classical
  by_contra hne
  have hpos := Nat.pos_of_dvd_of_pos (orderOf_dvd_of_pow_eq_one hg) (Nat.pos_of_ne_zero hn)
  have hgt : 1 < orderOf g :=
    lt_of_le_of_ne hpos (fun he ↦ hne (orderOf_eq_one_iff.mp he.symm))
  refine with_cyclic_action h g hgt ?_
  intro p _ _ _ _ hp hov
  obtain ⟨ι, hι, c, he, hl⟩ := exists_colors hq hov
  let := Fintype.ofFinite ι
  refine Cyclic.no_colors hp (Finset.univ.toList.map c) ?_ ?_
  · intro d hd
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hd
    exact he i
  · intro e
    obtain ⟨i, hi⟩ := hl e
    exact ⟨c i, List.mem_map.mpr ⟨i, by simp only [Finset.mem_toList, Finset.mem_univ], rfl⟩, hi⟩

/-- At each base point of an aspherical compact CW complex the path-class covering
is contractible. -/
theorem contractible_pathCover [CWComplexSpace X] [AsphericalSpace X] (x : X) :
    ContractibleSpace (PathCover x) := by
  have : LocallyPathConnectedSpace X := CWComplexes.cw_locallyPathConnected
  have hc := PathCover.covering (cw_semilocal X) x
  have := PathCover.simplyConnected_of_covering hc
  have := CWManifolds.aspherical_of_isCoveringMap_aspherical hc
  exact contractible_cover hc

/-- The fundamental group of an aspherical compact CW complex is torsion-free. -/
theorem torsionFree [CWComplexSpace X] [AsphericalSpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  have : LocallyPathConnectedSpace X := CWComplexes.cw_locallyPathConnected
  refine ⟨fun x ↦ ?_⟩
  have := contractible_pathCover x
  exact free_action_torsionFree (PathCover.covering (cw_semilocal X) x) PathCover.proj_smul

end TopologyByExample.AsphericalCW

end
end _Consolidated_017
