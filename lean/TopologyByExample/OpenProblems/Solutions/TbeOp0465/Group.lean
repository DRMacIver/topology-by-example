/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0465.Space
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Constructions

/-!
# The acting group: lifted shifts of the slots

A *slot* is a quintuple `(x, y, n, s, k)` naming the chain of points `fan x y n (Pos.slot s k j)`,
`j : ℤ`. A shift assignment `a : Slot → ℤ` acts on `Pt` by `lift a`: it shifts the index `j` of
every point of the slot `(x, y, n, s, k)` by `a (x, y, n, s, k)` and transports every double fan
along with its base points (`lift a (fan x y n p) = fan (lift a x) (lift a y) n _`). This is a
version of the generalized wreath products of Pestov (*A topological transformation group
without non-trivial equivariant compactifications*, Adv. Math. 311 (2017), §§4.3–5.1), here
obtained in one step for the whole union of the stages.

The maps `lift a` are bijections (`liftPerm`), closed under composition and inverses, so they form
a subgroup `Gsub` of `Equiv.Perm Pt`. As in Pestov §3.4 and §5.1, `Gsub` carries the topology of
pointwise convergence on `Pt` viewed as a discrete space; it is a Hausdorff topological group,
and every neighbourhood of the identity contains the pointwise stabilizer of a finite set
(`exists_finset_of_mem_nhds_one`).

The single shift `shiftElt sl d` moves the slot `sl` by `d` and fixes every point whose term does
not involve `sl` (`shiftElt_apply_of_not_mem`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0465

open Pt

/-- A slot `(x, y, n, s, k)`: the chain of points `fan x y n (Pos.slot s k j)`, `j : ℤ`. -/
abbrev Slot := Pt × Pt × ℕ × Bool × ℕ

/-- Shift the index of a slot position by `e s k`; other positions are unchanged. -/
def shiftPos (e : Bool → ℕ → ℤ) : Pos → Pos
  | .slot s k j => .slot s k (j + e s k)
  | p => p

theorem shiftPos_shiftPos (e e' : Bool → ℕ → ℤ) (p : Pos) :
    shiftPos e (shiftPos e' p) = shiftPos (fun s k => e' s k + e s k) p := by
  cases p <;> simp [shiftPos, add_assoc]

theorem shiftPos_eq_self {e : Bool → ℕ → ℤ} (p : Pos)
    (h : ∀ s k j, p = .slot s k j → e s k = 0) : shiftPos e p = p := by
  cases p with
  | slot s k j => simp [shiftPos, h s k j rfl]
  | _ => rfl

/-- The action of a shift assignment on `Pt`. -/
def lift (a : Slot → ℤ) : Pt → Pt
  | .base b => .base b
  | .fan x y n p => .fan (lift a x) (lift a y) n (shiftPos (fun s k => a (x, y, n, s, k)) p)

/-- The inverse of `lift a`. -/
def liftInv (a : Slot → ℤ) : Pt → Pt
  | .base b => .base b
  | .fan x y n p => .fan (liftInv a x) (liftInv a y) n
      (shiftPos (fun s k => -a (liftInv a x, liftInv a y, n, s, k)) p)

theorem lift_fan (a : Slot → ℤ) (x y : Pt) (n : ℕ) (p : Pos) :
    lift a (.fan x y n p) =
      .fan (lift a x) (lift a y) n (shiftPos (fun s k => a (x, y, n, s, k)) p) := rfl

theorem lift_liftInv (a : Slot → ℤ) (q : Pt) : lift a (liftInv a q) = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [liftInv, lift, ihx, ihy, shiftPos_shiftPos, neg_add_cancel]
    rw [shiftPos_eq_self]
    intro s k j _; rfl

theorem liftInv_lift (a : Slot → ℤ) (q : Pt) : liftInv a (lift a q) = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [liftInv, lift, ihx, ihy, shiftPos_shiftPos, add_neg_cancel]
    rw [shiftPos_eq_self]
    intro s k j _; rfl

theorem lift_zero (q : Pt) : lift 0 q = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [lift, ihx, ihy]
    rw [shiftPos_eq_self]
    intro s k j _; rfl

/-- The shift assignment of a composite `lift a ∘ lift b`. -/
def compA (a b : Slot → ℤ) : Slot → ℤ := fun t =>
  b t + a (lift b t.1, lift b t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2)

theorem lift_lift (a b : Slot → ℤ) (q : Pt) : lift a (lift b q) = lift (compA a b) q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [lift, ihx, ihy, shiftPos_shiftPos]
    rfl

/-- The shift assignment of the inverse `liftInv a`. -/
def invA (a : Slot → ℤ) : Slot → ℤ := fun t =>
  -a (liftInv a t.1, liftInv a t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2)

theorem liftInv_eq_lift (a : Slot → ℤ) (q : Pt) : liftInv a q = lift (invA a) q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [liftInv, lift, ← ihx, ← ihy]
    rfl

/-- `lift a` as a permutation of `Pt`. -/
def liftPerm (a : Slot → ℤ) : Equiv.Perm Pt where
  toFun := lift a
  invFun := liftInv a
  left_inv := liftInv_lift a
  right_inv := lift_liftInv a

/-- The acting group: all permutations of the form `lift a`. -/
def Gsub : Subgroup (Equiv.Perm Pt) where
  carrier := {σ | ∃ a, ⇑σ = lift a}
  one_mem' := ⟨0, funext fun q => (lift_zero q).symm⟩
  mul_mem' := by
    rintro σ τ ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨compA a b, funext fun q => ?_⟩
    simp only [Equiv.Perm.coe_mul, Function.comp_apply, ha, hb, lift_lift]
  inv_mem' := by
    rintro σ ⟨a, ha⟩
    refine ⟨invA a, funext fun q => ?_⟩
    rw [← liftInv_eq_lift, Equiv.Perm.inv_def, Equiv.symm_apply_eq, ha, lift_liftInv]

theorem exists_lift (g : Gsub) : ∃ a, ⇑(g : Equiv.Perm Pt) = lift a := g.property

/-- The element `lift a` of the acting group. -/
def liftElt (a : Slot → ℤ) : Gsub := ⟨liftPerm a, a, rfl⟩

theorem liftElt_apply (a : Slot → ℤ) (q : Pt) :
    ((liftElt a : Gsub) : Equiv.Perm Pt) q = lift a q := rfl

/-! ### The topology of pointwise convergence -/

/-- A copy of `Pt`, to be given the discrete topology. -/
structure Dsc where
  /-- The underlying point. -/
  pt : Pt

instance : TopologicalSpace Dsc := ⊥

instance : DiscreteTopology Dsc := ⟨rfl⟩

/-- The evaluation map of the acting group into `Pt → Dsc`. -/
def ev (σ : Gsub) : Pt → Dsc := fun p => ⟨(σ : Equiv.Perm Pt) p⟩

/-- The topology of pointwise convergence on `Pt` viewed as discrete. -/
instance : TopologicalSpace Gsub := TopologicalSpace.induced ev inferInstance

theorem continuous_ev : Continuous (ev : Gsub → Pt → Dsc) := continuous_induced_dom

theorem continuous_ev_apply (p : Pt) : Continuous fun σ : Gsub => ev σ p :=
  (continuous_apply p).comp continuous_ev

theorem isOpen_setOf_apply_eq (p q : Pt) :
    IsOpen {σ : Gsub | (σ : Equiv.Perm Pt) p = q} := by
  have : {σ : Gsub | (σ : Equiv.Perm Pt) p = q} = (fun σ => ev σ p) ⁻¹' {⟨q⟩} := by
    ext σ; simp [ev]
  rw [this]
  exact (continuous_ev_apply p).isOpen_preimage _ (isOpen_discrete _)

theorem ev_injective : Function.Injective ev := by
  intro σ τ h
  apply Subtype.ext
  apply Equiv.ext
  intro p
  exact congrArg Dsc.pt (congrFun h p)

instance : T2Space Gsub := T2Space.of_injective_continuous ev_injective continuous_induced_dom

instance : IsTopologicalGroup Gsub where
  continuous_mul := by
    refine continuous_induced_rng.2 (continuous_pi fun p => ?_)
    refine continuous_discrete_rng.2 fun r => ?_
    rw [isOpen_iff_forall_mem_open]
    rintro ⟨σ, τ⟩ h
    refine ⟨{σ' : Gsub | (σ' : Equiv.Perm Pt) ((τ : Equiv.Perm Pt) p) = r.pt} ×ˢ
      {τ' : Gsub | (τ' : Equiv.Perm Pt) p = (τ : Equiv.Perm Pt) p}, ?_,
      (isOpen_setOf_apply_eq _ _).prod (isOpen_setOf_apply_eq _ _), ?_, rfl⟩
    · rintro ⟨σ', τ'⟩ ⟨h1, h2⟩
      simp only [Set.mem_ofPred_eq] at h1 h2
      change (⟨((σ' * τ' : Gsub) : Equiv.Perm Pt) p⟩ : Dsc) = r
      rw [Subgroup.coe_mul, Equiv.Perm.mul_apply, h2, h1]
    · change (⟨((σ * τ : Gsub) : Equiv.Perm Pt) p⟩ : Dsc) = r at h
      rw [← h]; rfl
  continuous_inv := by
    refine continuous_induced_rng.2 (continuous_pi fun p => ?_)
    refine continuous_discrete_rng.2 fun r => ?_
    have : (fun σ : Gsub => ev σ⁻¹ p) ⁻¹' {r} =
        {σ : Gsub | (σ : Equiv.Perm Pt) r.pt = p} := by
      ext σ
      simp only [mem_preimage, mem_singleton_iff, Set.mem_ofPred_eq]
      change (⟨((σ⁻¹ : Gsub) : Equiv.Perm Pt) p⟩ : Dsc) = r ↔ _
      rw [Subgroup.coe_inv]
      constructor
      · rintro rfl; simp
      · intro h; cases r; simp [← h]
    rw [Function.comp_def, this]
    exact isOpen_setOf_apply_eq _ _

/-- Every neighbourhood of the identity contains the pointwise stabilizer of a finite set. -/
theorem exists_finset_of_mem_nhds_one {A : Set Gsub} (hA : A ∈ 𝓝 (1 : Gsub)) :
    ∃ F : Finset Pt, ∀ g : Gsub, (∀ p ∈ F, (g : Equiv.Perm Pt) p = p) → g ∈ A := by
  rw [nhds_induced] at hA
  obtain ⟨V, hV, hVA⟩ := hA
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨I, hI, t, ht, hIt⟩ := hV
  refine ⟨hI.toFinset, fun g hg => hVA (hIt fun i hi => ?_)⟩
  have hi' : i ∈ hI.toFinset := hI.mem_toFinset.2 hi
  have h1 : (ev g) i = (ev 1) i := congrArg Dsc.mk (hg i hi')
  rw [h1]
  exact mem_of_mem_nhds (ht i)

/-- The set of group elements agreeing with `σ` on a finite set is a neighbourhood of `σ`. -/
theorem setOf_agree_mem_nhds (σ : Gsub) (F : Finset Pt) :
    {g : Gsub | ∀ p ∈ F, (g : Equiv.Perm Pt) p = (σ : Equiv.Perm Pt) p} ∈ 𝓝 σ :=
  (Filter.eventually_all_finset F).2 fun p _ =>
    (isOpen_setOf_apply_eq p ((σ : Equiv.Perm Pt) p)).mem_nhds rfl

/-! ### Slots occurring in a point, and single shifts -/

/-- The slots occurring in the term of a point. -/
def slots : Pt → Finset Slot
  | .base _ => ∅
  | .fan x y n p => slots x ∪ slots y ∪
      (match p with
        | .slot s k _ => {(x, y, n, s, k)}
        | _ => ∅)

theorem lift_eq_self {a : Slot → ℤ} {q : Pt} (h : ∀ t ∈ slots q, a t = 0) : lift a q = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    have hx : ∀ t ∈ slots x, a t = 0 := fun t ht => h t (by simp [slots, ht])
    have hy : ∀ t ∈ slots y, a t = 0 := fun t ht => h t (by simp [slots, ht])
    rw [lift_fan, ihx hx, ihy hy, shiftPos_eq_self]
    rintro s k j rfl
    exact h _ (by simp [slots])

theorem rank_lt_of_mem_slots {t : Slot} {q : Pt} (h : t ∈ slots q) :
    rank t.1 < rank q ∧ rank t.2.1 < rank q := by
  induction q with
  | base b => simp [slots] at h
  | fan x y n p ihx ihy =>
    simp only [slots, Finset.mem_union] at h
    have hr : max (rank x) (rank y) < rank (.fan x y n p) := by
      simp only [rank]; omega
    rcases h with (h | h) | h
    · have := ihx h; omega
    · have := ihy h; omega
    · cases p with
      | slot s k j =>
        simp only [Finset.mem_singleton] at h
        subst h; simp only; omega
      | _ => simp at h

/-- The single shift of the slot `t` by `d`. -/
def shiftElt (t : Slot) (d : ℤ) : Gsub := liftElt (Pi.single t d)

theorem shiftElt_apply_of_not_mem {t : Slot} {q : Pt} (d : ℤ) (h : t ∉ slots q) :
    ((shiftElt t d : Gsub) : Equiv.Perm Pt) q = q := by
  refine lift_eq_self fun t' ht' => ?_
  have : t' ≠ t := fun e => h (e ▸ ht')
  simp [this]

theorem shiftElt_apply_slot (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (d j : ℤ) :
    ((shiftElt (x, y, n, s, k) d : Gsub) : Equiv.Perm Pt) (.fan x y n (.slot s k j)) =
      .fan x y n (.slot s k (j + d)) := by
  have hx : (x, y, n, s, k) ∉ slots x := fun h => by
    have := (rank_lt_of_mem_slots h).1; simp at this
  have hy : (x, y, n, s, k) ∉ slots y := fun h => by
    have := (rank_lt_of_mem_slots h).2; simp at this
  change lift _ _ = _
  rw [lift_fan]
  have ex := shiftElt_apply_of_not_mem d hx
  have ey := shiftElt_apply_of_not_mem d hy
  change lift _ x = x at ex
  change lift _ y = y at ey
  rw [ex, ey]
  simp [shiftPos]

end TopologyByExample.OpenProblems.Solutions.TbeOp0465
