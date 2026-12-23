/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.Image
public import TopologyByExample.Forcing.PartitionForcing.Different.Nice
public import TopologyByExample.Forcing.Unpredictable.LocalSwap
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Involutions of posets given by bounded formulas

A poset of subsets of `(ω × ω) ∪ ω` is given in all models by the same bounded formulas. An
involution of the set `(ω × ω) ∪ ω` in the ground model acts on the subsets. If it gives an
automorphism of the conditions which meet a fixed set, and these conditions are dense, then it gives
an involution of the generic filters.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration DiamondModels

variable {M : CTM.{u}}

/-- The poset given by the formulas is determined by the model. -/
private theorem exists_determined (D : BoundedPoset M) :
    ∃ a b : Set ZFSet.{u} → ZFSet.{u}, ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier),
      (D.poset hN).P = a N.carrier ∧ (D.poset hN).le = b N.carrier := by
  classical
  refine ⟨fun V ↦ if h : ∃ _ : TransitiveModel V, M.carrier ⊆ V then
      letI := h.choose; (D.poset (V := V) h.choose_spec).P else ∅,
    fun V ↦ if h : ∃ _ : TransitiveModel V, M.carrier ⊆ V then
      letI := h.choose; (D.poset (V := V) h.choose_spec).le else ∅, fun N hN ↦ ?_⟩
  have h : ∃ _ : TransitiveModel N.carrier, M.carrier ⊆ N.carrier := ⟨N.model, hN⟩
  constructor <;> simp only [dite_eq_left h]

/-- The iterands given by bounded formulas are determined by the model. -/
theorem isDetermined_spec (D : BoundedPoset M) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : κ.IsOrdinal) : IsDetermined (D.spec hκ ho) :=
  let ⟨a, b, h⟩ := exists_determined D
  ⟨a, b, D.supplies hκ ho h⟩

/-- The iterands given by bounded formulas, with nice names, are determined by the model. -/
theorem isDetermined_niceSpec (D : BoundedPoset M) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : κ.IsOrdinal) : IsDetermined (PartitionForcing.Different.niceSpec D hκ ho) :=
  let ⟨a, b, h⟩ := exists_determined D
  ⟨a, b, PartitionForcing.Different.supplies_niceSpec D hκ ho h⟩

/-- An involution of `(ω × ω) ∪ ω` in the ground model which gives an automorphism of the
conditions meeting the set `C`, and which moves the condition `e` to an incompatible one. -/
structure IsLocalSwap (D : BoundedPoset M) (Φ C e : ZFSet.{u}) : Prop where
  invol : IsInvolution base Φ
  mem : Φ ∈ M.carrier
  set_mem : C ∈ M.carrier
  cond_mem : e ∈ M.carrier
  cond : D.Cond e
  sub : ∀ x y, D.Order x y → y ⊆ x
  closed : ∀ s t, ZFSet.pair s t ∈ Φ → s ∈ C → t ∈ C
  dense : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], M.carrier ⊆ V → ∀ x ∈ V, D.Cond x →
    ∃ y ∈ V, D.Order y x ∧ ∃ z ∈ y, z ∈ C
  img_cond : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], M.carrier ⊆ V → ∀ x ∈ V, D.Cond x →
    (∃ z ∈ x, z ∈ C) → D.Cond (img base Φ x)
  img_order : ∀ x y, D.Order x y → (∃ z ∈ y, z ∈ C) →
    D.L (envCons (img base Φ x) (envCons (img base Φ y) D.env))
  incompat : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], M.carrier ⊆ V → ∀ x ∈ V, D.Cond x →
    e ⊆ x → ¬ img base Φ e ⊆ x

namespace IsLocalSwap

variable {D : BoundedPoset M} {Φ C e : ZFSet.{u}}

/-- The condition `p` is weaker than the image of the condition `q`. -/
private def Weaker (D : BoundedPoset M) (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∃ z ∈ ρ 1, z ∈ ρ 4) ∧ ∃ r ∈ V,
    D.Test (envCons r (envCons (ρ 0) (envCons (ρ 2) fun i ↦ ρ (i + 5)))) ∧
      (∀ t ∈ r, ∃ s ∈ ρ 1, ZFSet.pair s t ∈ ρ 3) ∧
        ∀ s ∈ ρ 1, ∀ t ∈ ρ 2, ZFSet.pair s t ∈ ρ 3 → t ∈ r

private theorem weaker_def (D : BoundedPoset M) : PureFormula (Weaker D) := by
  have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ z ∈ ρ 1, z ∈ ρ 4 := .bex 1 (.mem 0 5)
  have h2 := D.test_def.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | i + 3 => i + 6)
  -- The bound variable `r` comes first.
  have h3 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∀ t ∈ ρ 0, ∃ s ∈ ρ 2, ZFSet.pair s t ∈ ρ 4 :=
    .ball 0 (.bex 3 (.pair_mem 0 1 6))
  have h4 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ s ∈ ρ 2, ∀ t ∈ ρ 3, ZFSet.pair s t ∈ ρ 4 → t ∈ ρ 0 :=
    .ball 2 (.ball 4 ((PureDelta0.pair_mem 1 0 6).imp (.mem 0 2)))
  refine h1.toPureFormula.and ((PureFormula.ex (h2.and (h3.and h4)).toPureFormula).of_iff
    fun V _ ρ _ ↦ exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_left' ?_)
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | _ | i <;> rfl

/-- **Local involutions give involutions of the generic filters**, uniformly in all models which
contain the ground model. -/
theorem exists_hasSwap (h : IsLocalSwap D Φ C e) (n : ℕ) (hn : ∀ i, n ≤ i → D.env i = D.env n) :
    ∃ (T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (c : ZFSet.{u}),
      (PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) ∧ c ∈ M.carrier ∧
        ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier), HasSwap T c e N (D.poset hN) := by
  have := M.model
  let env : ℕ → ZFSet.{u} := envCons base (envCons Φ (envCons C D.env))
  have henv (i : ℕ) : env i ∈ M.carrier := by
    rcases i with _ | _ | _ | i
    exacts [base_mem, h.mem, h.set_mem, D.env_mem i]
  obtain ⟨T, c, hT, hc, hTF⟩ := exists_packed (weaker_def D) (n + 3) env fun i hi ↦ by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hi
    exact hn (i + n) (by omega)
  have hcM := hc _ M.model henv
  refine ⟨T, c, hT, hcM, fun N hN ↦ ?_⟩
  have := N.model
  have hP {x : ZFSet.{u}} : x ∈ (D.poset hN).P ↔ x ∈ N.carrier ∧ D.Cond x :=
    BoundedPoset.mem_poset hN
  have hle {x y : ZFSet.{u}} : (D.poset hN).Le x y ↔ x ∈ N.carrier ∧ y ∈ N.carrier ∧ D.Order x y :=
    BoundedPoset.poset_le hN
  have hb : base.{u} ∈ N.carrier := base_mem
  have hΦ := hN h.mem
  have himg {x : ZFSet.{u}} (hx : x ∈ N.carrier) : img base Φ x ∈ N.carrier :=
    sep_mem_of_definable (by zfdef) hb
  let A : Set ZFSet.{u} := {x | x ∈ (D.poset hN).P ∧ ∃ z ∈ x, z ∈ C}
  have hA (x) (hx : x ∈ A) : img base Φ x ∈ A := by
    obtain ⟨hxP, z, hz, hzC⟩ := hx
    obtain ⟨hxN, hxD⟩ := hP.mp hxP
    obtain ⟨w, hw⟩ := h.invol.total z (hxD.1 hz)
    exact ⟨hP.mpr ⟨himg hxN, h.img_cond N.carrier hN x hxN hxD ⟨z, hz, hzC⟩⟩, w,
      h.invol.mem_img.mpr ⟨z, hz, hw⟩, h.closed z w hw hzC⟩
  have hii (x) (hx : x ∈ A) : img base Φ (img base Φ x) = x :=
    h.invol.img_img (hP.mp hx.1).2.1
  have hle' (x) (hx : x ∈ A) (y) (hy : y ∈ A) (hxy : (D.poset hN).Le x y) :
      (D.poset hN).Le (img base Φ x) (img base Φ y) := by
    have h1 := hP.mp (hA x hx).1
    have h2 := hP.mp (hA y hy).1
    exact hle.mpr ⟨h1.1, h2.1, h1.2, h2.2, h.img_order x y (hle.mp hxy).2.2 hy.2⟩
  refine hasSwap_of_local hT (hN hcM) A (img base Φ) (fun x hx ↦ hx.1) (fun x hx ↦ ?_)
    (fun x hx y hyx ↦ ?_) (fun x hx ↦ ⟨hA x hx, hii x hx⟩) hle' (fun x hx y hy ↦ ?_)
    (hP.mpr ⟨hN h.cond_mem, h.cond⟩) fun x hx hxe ↦ ?_
  · obtain ⟨hxN, hxD⟩ := hP.mp hx
    obtain ⟨y, hy, hyx, hyC⟩ := h.dense N.carrier hN x hxN hxD
    exact ⟨y, ⟨hP.mpr ⟨hy, hyx.1⟩, hyC⟩, hle.mpr ⟨hy, hxN, hyx⟩⟩
  · obtain ⟨z, hz, hzC⟩ := hx.2
    exact ⟨hyx.mem_left, z, h.sub _ _ (hle.mp hyx).2.2 hz, hzC⟩
  · obtain ⟨hxN, hxD⟩ := hP.mp hx
    obtain ⟨hyN, hyD⟩ := hP.mp hy
    have hr (r : ZFSet.{u}) : ((∀ t ∈ r, ∃ s ∈ y, ZFSet.pair s t ∈ Φ) ∧
        ∀ s ∈ y, ∀ t ∈ base, ZFSet.pair s t ∈ Φ → t ∈ r) ↔ r = img base Φ y := by
      constructor
      · rintro ⟨h1, h2⟩
        ext t
        rw [h.invol.mem_img]
        exact ⟨h1 t, fun ⟨s, hs, hst⟩ ↦
          h2 s hs t (ZFSet.pair_mem_prod.mp (h.invol.sub hst)).2 hst⟩
      · rintro rfl
        exact ⟨fun t ht ↦ h.invol.mem_img.mp ht, fun s hs t _ hst ↦
          h.invol.mem_img.mpr ⟨s, hs, hst⟩⟩
    refine (hTF N.carrier x y).trans (and_congr ⟨fun h ↦ ⟨hy, h⟩, fun h ↦ h.2⟩ ?_)
    constructor
    · rintro ⟨r, hrN, h1, h2⟩
      obtain rfl := (hr r).mp h2
      exact hle.mpr ⟨hrN, hxN, h1⟩
    · intro h1
      exact ⟨_, himg hyN, (hle.mp h1).2.2, (hr _).mpr rfl⟩
  · rintro ⟨r, hr, h1, h2⟩
    have h1 := h.sub _ _ (hle.mp h1).2.2
    have h2 := h.sub _ _ (hle.mp h2).2.2
    have h3 := h.sub _ _ (hle.mp hxe).2.2
    exact h.incompat N.carrier hN r (hP.mp hr).1 (hP.mp hr).2 h2 ((h.invol.img_mono h3).trans h1)

end IsLocalSwap

end TopologyByExample.Forcing.Unpredictable
