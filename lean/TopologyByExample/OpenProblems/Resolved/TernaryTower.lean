/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic

/-!
# A transfinite tower of three-link chains

For a linear order `Λ`, the points of the unit interval with a ternary digit for each element of
`Λ` are identified step by step: at each stage `β` three copies of the space obtained before are
joined to a chain, the first to the second at the end `b`, the second to the third at the end `a`.
This gives compact Hausdorff spaces `Tower Λ α`, where only the stages below `α` are identified.

This file has the definition, the Hausdorff property, the projections and the inclusions and
retractions of the links at one stage.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TernaryTower

/-! ### Quotients of compact spaces -/

/-- The quotient of a compact Hausdorff space by a closed equivalence relation is Hausdorff. -/
public theorem t2Space_quotient {C : Type*} [TopologicalSpace C] [CompactSpace C] [T2Space C]
    (s : Setoid C) (hs : IsClosed {p : C × C | s p.1 p.2}) : T2Space (Quotient s) := by
  have hcl : IsClosedMap (Quotient.mk s) := fun F hF ↦ by
    rw [← isQuotientMap_quotient_mk'.isClosed_preimage]
    have : Quotient.mk s ⁻¹' (Quotient.mk s '' F) =
        Prod.snd '' ({p : C × C | s p.1 p.2} ∩ Prod.fst ⁻¹' F) := by
      ext y
      constructor
      · rintro ⟨x, hx, h⟩; exact ⟨(x, y), ⟨Quotient.exact h, hx⟩, rfl⟩
      · rintro ⟨⟨x, y⟩, ⟨h, hx⟩, rfl⟩; exact ⟨x, hx, Quotient.sound h⟩
    change IsClosed (Quotient.mk s ⁻¹' (Quotient.mk s '' F))
    rw [this]
    exact ((hs.inter (hF.preimage continuous_fst)).isCompact.image continuous_snd).isClosed
  have hc : Continuous (Quotient.mk s) := continuous_quotient_mk'
  have hfib (q : Quotient s) : IsClosed (Quotient.mk s ⁻¹' {q}) := by
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    have := hcl {x} isClosed_singleton
    rw [image_singleton] at this
    exact this.preimage hc
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := normal_separation (hfib x) (hfib y)
    ((disjoint_singleton.2 hxy).preimage _)
  refine ⟨(Quotient.mk s '' Uᶜ)ᶜ, (Quotient.mk s '' Vᶜ)ᶜ, (hcl _ hU.isClosed_compl).isOpen_compl,
    (hcl _ hV.isClosed_compl).isOpen_compl, ?_, ?_, disjoint_left.2 fun z hz hz' ↦ ?_⟩
  · rintro ⟨w, hw, rfl⟩; exact hw (hxU rfl)
  · rintro ⟨w, hw, rfl⟩; exact hw (hyV rfl)
  · obtain ⟨w, rfl⟩ := Quotient.exists_rep z
    exact hUV.notMem_of_mem_left (by_contra fun h ↦ hz ⟨w, h, rfl⟩ : w ∈ U)
      (by_contra fun h ↦ hz' ⟨w, h, rfl⟩ : w ∈ V)

/-! ### The tower -/

variable {Λ : Type} [LinearOrder Λ]

/-- Digit sequences with a point of the unit interval. -/
public abbrev Cube (Λ : Type) : Type := unitInterval × (Λ → Fin 3)

/-- The point lies over the end `a` at stage `β`. -/
@[expose] public def IsA (x : Cube Λ) (β : Λ) : Prop := x.1 = 0 ∧ ∀ γ < β, x.2 γ = 0

/-- The point lies over the end `b` at stage `β`. -/
@[expose] public def IsB (x : Cube Λ) (β : Λ) : Prop := x.1 = 1 ∧ ∀ γ < β, x.2 γ = 2

/-- The digits joined at the end `a`. -/
@[expose] public def eA : Fin 3 → Fin 3 := ![0, 1, 1]

/-- The digits joined at the end `b`. -/
@[expose] public def eB : Fin 3 → Fin 3 := ![0, 0, 2]

/-- The condition at stage `β` for two points to be identified. -/
@[expose] public def At (β : Λ) (x y : Cube Λ) : Prop :=
  x.2 β = y.2 β ∨ (IsA x β ∧ IsA y β ∧ eA (x.2 β) = eA (y.2 β)) ∨
    (IsB x β ∧ IsB y β ∧ eB (x.2 β) = eB (y.2 β))

/-- The identifications at the stages below `α`. -/
@[expose] public def Rel (α : WithTop Λ) (x y : Cube Λ) : Prop :=
  x.1 = y.1 ∧ ∀ β : Λ, (β : WithTop Λ) < α → At β x y

public theorem Rel.symm {α : WithTop Λ} {x y : Cube Λ} (h : Rel α x y) : Rel α y x :=
  ⟨h.1.symm, fun β hβ ↦ (h.2 β hβ).imp Eq.symm (Or.imp (fun h ↦ ⟨h.2.1, h.1, h.2.2.symm⟩)
    fun h ↦ ⟨h.2.1, h.1, h.2.2.symm⟩)⟩

private theorem eA_zero : ∀ i : Fin 3, eA 0 = eA i → i = 0 := by decide

private theorem eB_two : ∀ i : Fin 3, eB 2 = eB i → i = 2 := by decide

public theorem Rel.isA {α : WithTop Λ} {x y : Cube Λ} (h : Rel α x y) {β : Λ}
    (hβ : (β : WithTop Λ) ≤ α) (hx : IsA x β) : IsA y β := by
  refine ⟨h.1 ▸ hx.1, fun γ hγ ↦ ?_⟩
  have h0 := hx.2 γ hγ
  rcases h.2 γ ((WithTop.coe_lt_coe.2 hγ).trans_le hβ) with h' | ⟨-, -, h'⟩ | ⟨h', -, -⟩
  · rw [← h', h0]
  · rw [h0] at h'; exact eA_zero _ h'
  · exact absurd (hx.1.symm.trans h'.1) zero_ne_one

public theorem Rel.isB {α : WithTop Λ} {x y : Cube Λ} (h : Rel α x y) {β : Λ}
    (hβ : (β : WithTop Λ) ≤ α) (hx : IsB x β) : IsB y β := by
  refine ⟨h.1 ▸ hx.1, fun γ hγ ↦ ?_⟩
  have h0 := hx.2 γ hγ
  rcases h.2 γ ((WithTop.coe_lt_coe.2 hγ).trans_le hβ) with h' | ⟨h', -, -⟩ | ⟨-, -, h'⟩
  · rw [← h', h0]
  · exact absurd (hx.1.symm.trans h'.1) one_ne_zero
  · rw [h0] at h'; exact eB_two _ h'

public theorem Rel.trans {α : WithTop Λ} {x y z : Cube Λ} (h : Rel α x y) (h' : Rel α y z) :
    Rel α x z := by
  refine ⟨h.1.trans h'.1, fun β hβ ↦ ?_⟩
  have hxz := h.1.trans h'.1
  rcases h.2 β hβ with e | ⟨ha, ha', e⟩ | ⟨hb, hb', e⟩
  · rcases h'.2 β hβ with e' | ⟨ha, ha', e'⟩ | ⟨hb, hb', e'⟩
    · exact Or.inl (e.trans e')
    · exact Or.inr (Or.inl ⟨h.symm.isA hβ.le ha, ha', e ▸ e'⟩)
    · exact Or.inr (Or.inr ⟨h.symm.isB hβ.le hb, hb', e ▸ e'⟩)
  · rcases h'.2 β hβ with e' | ⟨-, ha'', e'⟩ | ⟨hb, -, -⟩
    · exact Or.inr (Or.inl ⟨ha, h'.isA hβ.le ha', e' ▸ e⟩)
    · exact Or.inr (Or.inl ⟨ha, ha'', e.trans e'⟩)
    · exact absurd (ha'.1.symm.trans hb.1) zero_ne_one
  · rcases h'.2 β hβ with e' | ⟨ha, -, -⟩ | ⟨-, hb'', e'⟩
    · exact Or.inr (Or.inr ⟨hb, h'.isB hβ.le hb', e' ▸ e⟩)
    · exact absurd (hb'.1.symm.trans ha.1) one_ne_zero
    · exact Or.inr (Or.inr ⟨hb, hb'', e.trans e'⟩)

public theorem Rel.mono {α α' : WithTop Λ} (hα : α ≤ α') {x y : Cube Λ} (h : Rel α' x y) :
    Rel α x y := ⟨h.1, fun β hβ ↦ h.2 β (hβ.trans_le hα)⟩

/-- The setoid of the identifications below `α`. -/
@[expose] public def setoid (α : WithTop Λ) : Setoid (Cube Λ) where
  r := Rel α
  iseqv := ⟨fun _ ↦ ⟨rfl, fun _ _ ↦ Or.inl rfl⟩, Rel.symm, Rel.trans⟩

/-- The space obtained by the identifications below `α`. -/
public abbrev Tower (α : WithTop Λ) : Type := Quotient (setoid α)

/-- The point of the tower with the given coordinates. -/
public abbrev mk (α : WithTop Λ) (x : Cube Λ) : Tower α := Quotient.mk (setoid α) x

public theorem mk_eq_iff {α : WithTop Λ} {x y : Cube Λ} : mk α x = mk α y ↔ Rel α x y :=
  ⟨fun h ↦ Quotient.exact h, fun h ↦ Quotient.sound h⟩

public theorem continuous_mk (α : WithTop Λ) : Continuous (mk α) := continuous_quotient_mk'

omit [LinearOrder Λ] in
private theorem continuous_digit (β : Λ) : Continuous fun x : Cube Λ ↦ x.2 β :=
  (continuous_apply β).comp continuous_snd

private theorem isClosed_isA (β : Λ) : IsClosed {x : Cube Λ | IsA x β} := by
  have : {x : Cube Λ | IsA x β} = {x | x.1 = 0} ∩ ⋂ γ, ⋂ _ : γ < β, {x | x.2 γ = 0} := by
    ext x; simp [IsA]
  rw [this]
  exact (isClosed_eq continuous_fst continuous_const).inter (isClosed_iInter fun γ ↦
    isClosed_iInter fun _ ↦ isClosed_eq (continuous_digit γ) continuous_const)

private theorem isClosed_isB (β : Λ) : IsClosed {x : Cube Λ | IsB x β} := by
  have : {x : Cube Λ | IsB x β} = {x | x.1 = 1} ∩ ⋂ γ, ⋂ _ : γ < β, {x | x.2 γ = 2} := by
    ext x; simp [IsB]
  rw [this]
  exact (isClosed_eq continuous_fst continuous_const).inter (isClosed_iInter fun γ ↦
    isClosed_iInter fun _ ↦ isClosed_eq (continuous_digit γ) continuous_const)

/-- The relation at one stage is closed. -/
public theorem isClosed_at (β : Λ) : IsClosed {p : Cube Λ × Cube Λ | At β p.1 p.2} := by
  have h1 : Continuous fun p : Cube Λ × Cube Λ ↦ p.1.2 β := (continuous_digit β).comp continuous_fst
  have h2 : Continuous fun p : Cube Λ × Cube Λ ↦ p.2.2 β := (continuous_digit β).comp continuous_snd
  have hd (e : Fin 3 → Fin 3) : Continuous e := continuous_of_discreteTopology
  exact (isClosed_eq h1 h2).union
    ((((isClosed_isA β).preimage continuous_fst).inter (((isClosed_isA β).preimage
      continuous_snd).inter (isClosed_eq ((hd eA).comp h1) ((hd eA).comp h2)))).union
    (((isClosed_isB β).preimage continuous_fst).inter (((isClosed_isB β).preimage
      continuous_snd).inter (isClosed_eq ((hd eB).comp h1) ((hd eB).comp h2)))))

public theorem isClosed_rel (α : WithTop Λ) : IsClosed {p : Cube Λ × Cube Λ | Rel α p.1 p.2} := by
  have : {p : Cube Λ × Cube Λ | Rel α p.1 p.2} = {p | p.1.1 = p.2.1} ∩
      ⋂ β : Λ, ⋂ _ : (β : WithTop Λ) < α, {p | At β p.1 p.2} := by
    ext p; simp [Rel]
  rw [this]
  exact (isClosed_eq (continuous_fst.comp continuous_fst) (continuous_fst.comp
    continuous_snd)).inter (isClosed_iInter fun β ↦ isClosed_iInter fun _ ↦ isClosed_at β)

public instance (α : WithTop Λ) : T2Space (Tower α) := t2Space_quotient _ (isClosed_rel α)

public instance (α : WithTop Λ) : CompactSpace (Tower α) := inferInstance

/-- The projection to an earlier space of the tower. -/
@[expose] public def pr {α α' : WithTop Λ} (h : α ≤ α') : Tower α' → Tower α :=
  Quotient.map' id fun _ _ hxy ↦ Rel.mono h hxy

public theorem pr_mk {α α' : WithTop Λ} (h : α ≤ α') (x : Cube Λ) : pr h (mk α' x) = mk α x := rfl

public theorem continuous_pr {α α' : WithTop Λ} (h : α ≤ α') : Continuous (pr h) :=
  (continuous_mk α).quotient_lift _

/-- The first end. -/
@[expose] public def a : Cube Λ := (0, fun _ ↦ 0)

/-- The second end. -/
@[expose] public def b : Cube Λ := (1, fun _ ↦ 2)

/-! ### One stage -/

/-- Changing the digit at `β`. -/
@[expose] public def up (β : Λ) (d : Fin 3) (x : Cube Λ) : Cube Λ := (x.1, Function.update x.2 β d)

private theorem isA_up {β : Λ} {d : Fin 3} {x : Cube Λ} {γ : Λ} (h : γ ≤ β) :
    IsA (up β d x) γ ↔ IsA x γ := by
  refine and_congr Iff.rfl (forall₂_congr fun δ hδ ↦ ?_)
  change Function.update x.2 β d δ = 0 ↔ _
  rw [Function.update_of_ne (hδ.trans_le h).ne]

private theorem isB_up {β : Λ} {d : Fin 3} {x : Cube Λ} {γ : Λ} (h : γ ≤ β) :
    IsB (up β d x) γ ↔ IsB x γ := by
  refine and_congr Iff.rfl (forall₂_congr fun δ hδ ↦ ?_)
  change Function.update x.2 β d δ = 2 ↔ _
  rw [Function.update_of_ne (hδ.trans_le h).ne]

public theorem up_self (β : Λ) (d : Fin 3) (x : Cube Λ) : (up β d x).2 β = d :=
  Function.update_self _ _ _

public theorem up_digit (β : Λ) (x : Cube Λ) : up β (x.2 β) x = x := by
  unfold up; rw [Function.update_eq_self]

public theorem rel_up (β : Λ) (d : Fin 3) (x : Cube Λ) : Rel β (up β d x) x :=
  ⟨rfl, fun _ hγ ↦ Or.inl (Function.update_of_ne (WithTop.coe_lt_coe.1 hγ).ne _ _)⟩

/-- The order type `α` is the successor of `β`. -/
@[expose] public def Succ (β : Λ) (α : WithTop Λ) : Prop :=
  ∀ γ : Λ, (γ : WithTop Λ) < α ↔ γ ≤ β

variable {β : Λ} {α : WithTop Λ}

public theorem Succ.le (h : Succ β α) : (β : WithTop Λ) ≤ α := ((h β).2 le_rfl).le

public theorem Rel.up (h : Succ β α) (d : Fin 3) {x y : Cube Λ} (hxy : Rel β x y) :
    Rel α (up β d x) (up β d y) := by
  refine ⟨hxy.1, fun γ hγ ↦ ?_⟩
  have hγ := (h γ).1 hγ
  rcases hγ.lt_or_eq with h' | rfl
  · have := hxy.2 γ (WithTop.coe_lt_coe.2 h')
    unfold At at this ⊢
    rw [isA_up hγ, isA_up hγ, isB_up hγ, isB_up hγ]
    change Function.update x.2 β d γ = Function.update y.2 β d γ ∨
      (_ ∧ _ ∧ eA (Function.update x.2 β d γ) = eA (Function.update y.2 β d γ)) ∨
      (_ ∧ _ ∧ eB (Function.update x.2 β d γ) = eB (Function.update y.2 β d γ))
    rwa [Function.update_of_ne h'.ne, Function.update_of_ne h'.ne]
  · left; rw [up_self, up_self]

/-- The link with digit `d`. -/
@[expose] public def sec (h : Succ β α) (d : Fin 3) : Tower (β : WithTop Λ) → Tower α :=
  Quotient.map' (TernaryTower.up β d) fun _ _ hxy ↦ Rel.up h d hxy

public theorem sec_mk (h : Succ β α) (d : Fin 3) (x : Cube Λ) :
    sec h d (mk (β : WithTop Λ) x) = mk α (TernaryTower.up β d x) := rfl

public theorem continuous_sec (h : Succ β α) (d : Fin 3) : Continuous (sec h d) := by
  have : Continuous (TernaryTower.up β d) :=
    continuous_fst.prodMk (continuous_snd.update β continuous_const)
  exact ((continuous_mk α).comp this).quotient_lift _

public theorem exists_sec (h : Succ β α) (z : Tower α) : ∃ d w, sec h d w = z := by
  obtain ⟨x, rfl⟩ := Quotient.exists_rep z
  exact ⟨x.2 β, mk (β : WithTop Λ) x, by rw [sec_mk, up_digit]⟩

public theorem pr_sec (h : Succ β α) (d : Fin 3) (z : Tower (β : WithTop Λ)) :
    pr h.le (sec h d z) = z := by
  obtain ⟨x, rfl⟩ := Quotient.exists_rep z
  exact Quotient.sound (rel_up β d x)

/-- The first link meets the second in the end `b`. -/
public theorem joint_b (h : Succ β α) :
    sec h 0 (mk (β : WithTop Λ) b) = sec h 1 (mk (β : WithTop Λ) b) := by
  refine Quotient.sound ⟨rfl, fun γ hγ ↦ ?_⟩
  have hγ := (h γ).1 hγ
  rcases hγ.lt_or_eq with h' | rfl
  · left
    change Function.update _ β _ γ = Function.update _ β _ γ
    rw [Function.update_of_ne h'.ne, Function.update_of_ne h'.ne]
  · refine Or.inr (Or.inr ⟨(isB_up hγ).2 ⟨rfl, fun _ _ ↦ rfl⟩,
      (isB_up hγ).2 ⟨rfl, fun _ _ ↦ rfl⟩, ?_⟩)
    rw [up_self, up_self]; decide

/-- The second link meets the third in the end `a`. -/
public theorem joint_a (h : Succ β α) :
    sec h 1 (mk (β : WithTop Λ) a) = sec h 2 (mk (β : WithTop Λ) a) := by
  refine Quotient.sound ⟨rfl, fun γ hγ ↦ ?_⟩
  have hγ := (h γ).1 hγ
  rcases hγ.lt_or_eq with h' | rfl
  · left
    change Function.update _ β _ γ = Function.update _ β _ γ
    rw [Function.update_of_ne h'.ne, Function.update_of_ne h'.ne]
  · refine Or.inr (Or.inl ⟨(isA_up hγ).2 ⟨rfl, fun _ _ ↦ rfl⟩,
      (isA_up hγ).2 ⟨rfl, fun _ _ ↦ rfl⟩, ?_⟩)
    rw [up_self, up_self]; decide

public theorem sec_a (h : Succ β α) : sec h 0 (mk (β : WithTop Λ) a) = mk α a := by
  rw [sec_mk]
  congr 1
  exact Prod.ext rfl (Function.update_eq_self_iff.2 rfl)

public theorem sec_b (h : Succ β α) : sec h 2 (mk (β : WithTop Λ) b) = mk α b := by
  rw [sec_mk]
  congr 1
  exact Prod.ext rfl (Function.update_eq_self_iff.2 rfl)

private theorem rel_b {x : Cube Λ} (hx : IsB x β) : Rel β x b :=
  ⟨hx.1, fun γ hγ ↦ Or.inl (hx.2 γ (WithTop.coe_lt_coe.1 hγ))⟩

private theorem rel_a {x : Cube Λ} (hx : IsA x β) : Rel β x a :=
  ⟨hx.1, fun γ hγ ↦ Or.inl (hx.2 γ (WithTop.coe_lt_coe.1 hγ))⟩

/-- Points common to two links. -/
public theorem common (h : Succ β α) {d e : Fin 3} {z w : Tower (β : WithTop Λ)}
    (hzw : sec h d z = sec h e w) :
    z = w ∧ (d = e ∨ (z = mk (β : WithTop Λ) a ∧ eA d = eA e) ∨
      (z = mk (β : WithTop Λ) b ∧ eB d = eB e)) := by
  refine ⟨by rw [← pr_sec h d z, hzw, pr_sec], ?_⟩
  obtain ⟨x, rfl⟩ := Quotient.exists_rep z
  obtain ⟨y, rfl⟩ := Quotient.exists_rep w
  have := (Quotient.exact hzw : Rel α (TernaryTower.up β d x) (TernaryTower.up β e y)).2 β
    ((h β).2 le_rfl)
  unfold At at this
  rw [up_self, up_self, isA_up le_rfl, isB_up le_rfl] at this
  exact this.imp_right (Or.imp (fun h ↦ ⟨Quotient.sound (rel_a h.1), h.2.2⟩)
    fun h ↦ ⟨Quotient.sound (rel_b h.1), h.2.2⟩)

end TopologyByExample.OpenProblems.Resolved.TernaryTower
