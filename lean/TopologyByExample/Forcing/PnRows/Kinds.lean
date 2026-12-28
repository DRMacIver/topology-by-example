/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.CentredOrder
public import TopologyByExample.Forcing.PnRows.SouslinOrder
public import TopologyByExample.Forcing.TowerQSet.Property
import TopologyByExample.Forcing.PnRows.RowSouslin

/-!
# Four kinds of iterands

We describe iterands by the relation which is listed at the stage. A Souslin order is destroyed. For
a marked relation `m` a copy of a Laver–Prikry poset is used, for the empty relation a copy of
Hechler forcing, and for all other relations a copy of the poset which avoids the ideal given by the
relation. The last three kinds are σ-centred.

* `IsKind`: the condition on the iterand.
* `exists_kind_formula`: this condition is first-order.
* `exists_centred_kind`: if the listed relation is not a Souslin order, then under the continuum
  hypothesis there is a σ-centred iterand.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

/-- The condition on the iterand `R` for the listed relation `S`. -/
structure IsKind (T : Set ZFSet.{u}) [TransitiveModel T] (A B m O R S : ZFSet.{u}) : Prop where
  /-- The iterand is a relation on `O`. -/
  subset : R ⊆ ZFSet.prod O O
  /-- The iterand satisfies the countable chain condition. -/
  ccc : Book.IsCccOrder T O R
  /-- A Souslin order is destroyed. -/
  souslin : IsSouslinOrder T O S → Destroys T (Avoid.env R S O ∅)
  /-- For the marked relation a copy of a Laver–Prikry poset is used. -/
  prikry : ¬ IsSouslinOrder T O S → S = m → Tower.Prikry T A R O
  /-- For the empty relation a copy of Hechler forcing is used. -/
  hechler : ¬ IsSouslinOrder T O S → S ≠ m → S = ∅ → ∃ e ∈ T, Hechler.IsCopy T R O e
  /-- For other relations a copy of a poset which avoids an ideal is used. -/
  avoid : ¬ IsSouslinOrder T O S → S ≠ m → S ≠ ∅ →
    ∃ e ∈ T, Avoid.IsCopy (Avoid.small T B S) R O e

/-- The parameters of the condition on the iterands. -/
@[expose] noncomputable def kindParams (A B m : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair Hechler.FS B) (ZFSet.pair (ZFSet.pair Hechler.FS A)
    (ZFSet.pair Hechler.FS (ZFSet.pair ZFSet.omega m)))

theorem kindParams_mem {T : Set ZFSet.{u}} [TransitiveModel T] {A B m : ZFSet.{u}} (hA : A ∈ T)
    (hB : B ∈ T) (hm : m ∈ T) : kindParams A B m ∈ T :=
  have hF : Hechler.FS.{u} ∈ T := Hechler.FS_mem
  pair_mem (pair_mem hF hB) (pair_mem (pair_mem hF hA) (pair_mem hF (pair_mem omega_mem hm)))

/-- The condition on the iterand is first-order. -/
theorem exists_kind_formula (M : CTM.{u}) (A B m : ZFSet.{u}) :
    ∃ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Ψ ∧
      ∀ (T : Set ZFSet.{u}) [TransitiveModel T], ∀ R S, B ∈ T → S ∈ T →
        (Ψ T (Avoid.env R S (aleph1In M.carrier) (kindParams A B m)) ↔
          IsKind T A B m (aleph1In M.carrier) R S) := by
  obtain ⟨Φh, hΦh, hh⟩ := Hechler.exists_property.{u}
  obtain ⟨Φa, hΦa, ha⟩ := Avoid.exists_property.{u}
  obtain ⟨Φp, hΦp, hp⟩ := Tower.exists_property.{u}
  let Ψ (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop := ∃ a q, ρ 3 = ZFSet.pair a q ∧
    ∃ b q', q = ZFSet.pair b q' ∧ ∃ f q'', q' = ZFSet.pair f q'' ∧ ∃ w m, q'' = ZFSet.pair w m ∧
      Book.CccForm T (ρ 2) (ρ 0) w ∧
      (IsSouslinOrder T (ρ 2) (ρ 1) → Destroys T (Avoid.env (ρ 0) (ρ 1) (ρ 2) m)) ∧
      (¬ IsSouslinOrder T (ρ 2) (ρ 1) →
        (ρ 1 = m → Φp T (FSBook.env (ρ 0) (ρ 2) b)) ∧
        (¬ ρ 1 = m → (ρ 1 = ∅ → Φh T (FSBook.env (ρ 0) (ρ 2) f)) ∧
          (¬ ρ 1 = ∅ → Φa T (Avoid.env (ρ 0) (ρ 1) (ρ 2) a))))
  have e1 (ρ : ℕ → ZFSet.{u}) (i j k l : ℕ) :
      (ρ ∘ fun | 0 => i | 1 => j | 2 => k | _ => l : ℕ → ZFSet.{u}) =
        Avoid.env (ρ i) (ρ j) (ρ k) (ρ l) := by
    funext n
    match n with
    | 0 | 1 | 2 | _ + 3 => rfl
  have e2 (ρ : ℕ → ZFSet.{u}) (i j k : ℕ) :
      (ρ ∘ fun | 0 => i | 1 => j | _ => k : ℕ → ZFSet.{u}) = FSBook.env (ρ i) (ρ j) (ρ k) := by
    funext n
    match n with
    | 0 | 1 | _ + 2 => rfl
  have h1 : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      Destroys T (Avoid.env (ρ 8) (ρ 9) (ρ 10) (ρ 0)) := by
    refine (pureFormula_destroys.reindex fun | 0 => 8 | 1 => 9 | 2 => 10 | _ => 0).of_iff
      fun T _ ρ _ ↦ ?_
    rw [← e1]
  have h2 : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ Φp T (FSBook.env (ρ 8) (ρ 10) (ρ 5)) := by
    simpa only [e2] using hΦp.reindex fun | 0 => 8 | 1 => 10 | _ => 5
  have h3 : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ Φh T (FSBook.env (ρ 8) (ρ 10) (ρ 3)) := by
    simpa only [e2] using hΦh.reindex fun | 0 => 8 | 1 => 10 | _ => 3
  have h4 : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      Φa T (Avoid.env (ρ 8) (ρ 9) (ρ 10) (ρ 7)) := by
    simpa only [e1] using hΦa.reindex fun | 0 => 8 | 1 => 9 | 2 => 10 | _ => 7
  have hs := pureFormula_isSouslinOrder.{u} 10 9
  have hm := (PureDelta0.eq.{u} 9 0).toPureFormula
  have h0 := (PureDelta0.isEmpty.{u} 9).toPureFormula
  refine ⟨Ψ, .bex_pair 3 (.bex_pair 0 (.bex_pair 0 (.bex_pair 0 ((Book.cccForm_def 10 8 1).and
    ((hs.imp h1).and (hs.not.imp ((hm.imp h2).and (hm.not.imp
      ((h0.imp h3).and (h0.not.imp h4)))))))))), fun T _ R S hB hS ↦ ?_⟩
  constructor
  · rintro ⟨_, _, e1, _, _, e2, _, _, e3, _, _, e4, h3, h4, h5⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show kindParams A B m = _ from e1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e4
    obtain ⟨h3, h3'⟩ := Book.cccForm_iff.mp h3
    exact ⟨h3, h3', h4, fun h h' ↦ (hp _ _ _ _).mp ((h5 h).1 h'),
      fun h h' h0 ↦ (hh _ _ _).mp (((h5 h).2 h').1 h0),
      fun h h' h0 ↦ (ha _ _ _ _ _ hB hS).mp (((h5 h).2 h').2 h0)⟩
  · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl,
      Book.cccForm_iff.mpr ⟨h.subset, h.ccc⟩, h.souslin, fun h' ↦
        ⟨fun e ↦ (hp _ _ _ _).mpr (h.prikry h' e), fun e ↦
          ⟨fun e' ↦ (hh _ _ _).mpr (h.hechler h' e e'),
            fun e' ↦ (ha _ _ _ _ _ hB hS).mpr (h.avoid h' e e')⟩⟩⟩

section Centred

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A B m R S : ZFSet.{u}}

/-- The order of a σ-centred poset on `ω₁` with greatest element `∅` is a σ-centred order. -/
theorem isCentredOrder_of_isSigmaCentred (hR : R ∈ N)
    (hs : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (hr : ∀ ξ ∈ aleph1In N, ZFSet.pair ξ ξ ∈ R) (ht : ∀ ξ ∈ aleph1In N, ZFSet.pair ξ ∅ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (h : ∀ P : ForcingPoset N, P.P = aleph1In N → P.le = R → IsSigmaCentredIn N P) :
    IsCentredOrder N (aleph1In N) R := by
  have hO := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  let π := ZFSet.pairSep (fun x y ↦ y = x) (aleph1In N) (aleph1In N)
  have hπ : π ∈ N := pairSep_mem (by zfdef) hO hO
  have hm {x y : ZFSet.{u}} : ZFSet.pair x y ∈ π ↔ x ∈ aleph1In N ∧ y = x := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, ha, b, _, he, h⟩ ↦ ?_,
      fun ⟨hx, h⟩ ↦ ⟨x, hx, y, h ▸ hx, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, h⟩
  have hπf : ZFSet.IsFunc (aleph1In N) (aleph1In N) π := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨x, hm.mpr ⟨hx, rfl⟩, fun y hy ↦ (hm.mp hy).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have ha {x : ZFSet.{u}} (hx : x ∈ aleph1In N) : apply π x = x :=
    apply_eq_of_mem (isFunction_of_isFunc hπf) (hm.mpr ⟨hx, rfl⟩)
  exact ⟨hs, hr, ht, htr, exists_colours (h (preorderPoset hO h0 hR hs hr ht htr) rfl rfl) hπ hπf
    (fun p hp ↦ ⟨p, hp, ha hp⟩) fun ξ hξ η hη ↦ by rw [ha hξ, ha hη]; rfl⟩

/-- A presentation of Hechler forcing on the first uncountable cardinal is σ-centred. -/
theorem _root_.TopologyByExample.Forcing.Hechler.IsCopy.isCentredOrder
    {V : Set ZFSet.{u}} [TransitiveModel V] {R e : ZFSet.{u}}
    (h : Hechler.IsCopy V R (aleph1In V) e) (he : e ∈ V) (hR : R ∈ V)
    (hs : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V)) : IsCentredOrder V (aleph1In V) R := by
  refine isCentredOrder_of_isSigmaCentred hR hs (fun _ ↦ h.refl)
    (fun _ ↦ h.le_zero (omega_subset_aleph1In ZFSet.omega_zero))
    (fun x y z hxy hyz ↦ ?_) fun _ hp hr ↦ h.isSigmaCentredIn hp hr he
  obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (hs hxy)
  exact h.trans hx hy (ZFSet.pair_mem_prod.mp (hs hyz)).2 hxy hyz

/-- A σ-centred iterand for a relation which is not a Souslin order. -/
theorem exists_centred_kind (hCH : CHIn N) (hB : B ∈ N) (hS : S ∈ N)
    (hns : ¬ IsSouslinOrder N (aleph1In N) S) :
    ∃ R ∈ N, IsCentredOrder N (aleph1In N) R ∧ IsKind N A B m (aleph1In N) R S := by
  by_cases hm : S = m
  · obtain ⟨R, hR, hs, h⟩ := Tower.exists_prikry hCH A
    obtain ⟨h1, h2, h3⟩ := h.preorder hs
    have hc := isCentredOrder_of_isSigmaCentred hR hs h1 h2 h3 fun P hP hle ↦
      h.isSigmaCentredIn hP hle
    exact ⟨R, hR, hc, hs, hc.isCccOrder, fun h ↦ (hns h).elim, fun _ _ ↦ h,
      fun _ h ↦ (h hm).elim, fun _ h ↦ (h hm).elim⟩
  by_cases he : S = ∅
  · obtain ⟨R, hR, hs, e, heN, h⟩ := Hechler.exists_isCopy hCH
    have hc := h.isCentredOrder heN hR hs
    exact ⟨R, hR, hc, hs, hc.isCccOrder, fun h ↦ (hns h).elim, fun _ h ↦ (hm h).elim,
      fun _ _ _ ↦ ⟨e, heN, h⟩, fun _ _ h ↦ (h he).elim⟩
  · obtain ⟨R, hR, hs, e, heN, h⟩ := Avoid.exists_isCopy hCH hB hS
    have hc := isCentredOrder_of_isSigmaCentred hR hs (fun ξ hξ ↦ h.refl hξ)
      (fun ξ hξ ↦ h.le_zero hξ) (fun ξ η ζ h1 h2 ↦ by
        obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hs h1)
        exact h.trans hξ hη (ZFSet.pair_mem_prod.mp (hs h2)).2 h1 h2)
      fun P hP hle ↦ h.isSigmaCentredIn hB hS hP hle heN
    exact ⟨R, hR, hc, hs, hc.isCccOrder, fun h ↦ (hns h).elim, fun _ h ↦ (hm h).elim,
      fun _ _ h ↦ (he h).elim, fun _ _ _ ↦ ⟨e, heN, h⟩⟩

end Centred

assert_standard_axioms exists_kind_formula
assert_standard_axioms exists_centred_kind

end TopologyByExample.Forcing.PnRows
