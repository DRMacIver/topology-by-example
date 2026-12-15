/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Lawrence.Regressive
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Pressing down on the limit ordinals below `ω₁`

This file is part of the reorganisation of the argument of L. B. Lawrence, *Failure of normality
in the box product of uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203.
It proves the consequence A6 of Fodor's pressing-down lemma used there: a function `r` on the
limit ordinals below `ω₁` with `r ε < ε` has an infinite fibre `fib r ε β` below some limit
`ε < ω₁` (`exists_infinite_fib_of_regressive`).

The proof transports `r` to the well order `(ω₁).ToType`, where the limit points form a club
(`isClub_limit`), hence a stationary set; Mathlib's Fodor lemma gives a stationary, hence
uncountable, fibre, and a countably infinite part of that fibre lies below a later point of it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Lawrence

open Order Set
open scoped Ordinal Cardinal

/-- The well order of the countable ordinals, as a small type. -/
private abbrev Ω₁ : Type := (ω₁ : Ordinal.{0}).ToType

private lemma cof_omega_one : (ω₁ : Ordinal.{0}).cof = ℵ₁ := by
  simp

private noncomputable instance : IsRegularCardinalOrder Ω₁ where
  type_lt_le_ord_cof := by
    rw [Ordinal.type_toType, Ordinal.cof_toType, cof_omega_one]
    simp

private lemma cof_Ω₁_ne : Order.cof Ω₁ ≠ ℵ₀ := by
  rw [Ordinal.cof_toType, cof_omega_one]
  exact Cardinal.aleph0_lt_aleph_one.ne'

/-- The ordinal denoted by a point of `Ω₁`. -/
private noncomputable def ord (x : Ω₁) : Ordinal.{0} := (Ordinal.ToType.mk.symm x).val

private lemma ord_lt (x : Ω₁) : ord x < ω₁ := (Ordinal.ToType.mk.symm x).property

private lemma ord_lt_ord {x y : Ω₁} : ord x < ord y ↔ x < y :=
  Ordinal.ToType.mk.symm.lt_iff_lt (x := x) (y := y)

private lemma ord_injective : Function.Injective ord := fun _ _ h =>
  Ordinal.ToType.mk.symm.injective (Subtype.ext h)

/-- The point of `Ω₁` denoting an ordinal below `ω₁`. -/
private noncomputable def pt (o : Ordinal.{0}) (h : o < ω₁) : Ω₁ :=
  Ordinal.ToType.mk ⟨o, h⟩

private lemma ord_pt (o : Ordinal.{0}) (h : o < ω₁) : ord (pt o h) = o := by
  simp [ord, pt]

private lemma succ_lt_omega_one {o : Ordinal.{0}} (h : o < ω₁) : Order.succ o < ω₁ :=
  (Cardinal.isSuccLimit_omega 1).succ_lt h

private lemma cof_Ω₁ : Order.cof Ω₁ = ℵ₁ := by
  rw [Ordinal.cof_toType, cof_omega_one]

private lemma lt_pt_succ (x : Ω₁) :
    x < pt (Order.succ (ord x)) (succ_lt_omega_one (ord_lt x)) := by
  rw [← ord_lt_ord, ord_pt]
  exact Order.lt_succ _

private instance : Nonempty Ω₁ := ⟨pt 0 (Cardinal.isSuccLimit_omega 1).pos⟩

private instance : NoMaxOrder Ω₁ := ⟨fun x => ⟨_, lt_pt_succ x⟩⟩

/-- The limit points of `Ω₁` form a club. -/
private lemma isClub_limit : IsClub {x : Ω₁ | IsSuccLimit (ord x)} := by
  have hc : IsClub {a : Ω₁ | ∀ b < a,
      a ∈ Ioi (pt (Order.succ (ord b)) (succ_lt_omega_one (ord_lt b)))} :=
    IsClub.diag cof_Ω₁_ne (fun b => isClub_Ioi _)
  have hz : IsClub (Ioi (pt 0 (Cardinal.isSuccLimit_omega 1).pos)) := isClub_Ioi _
  convert hc.inter cof_Ω₁_ne hz using 1
  ext a
  simp only [mem_ofPred_eq, mem_inter_iff, mem_Ioi, ← ord_lt_ord, ord_pt,
    Ordinal.isSuccLimit_iff, isSuccPrelimit_iff_succ_lt]
  constructor
  · rintro ⟨h0, h⟩
    exact ⟨fun b hb => h _ hb, pos_iff_ne_zero.2 h0⟩
  · rintro ⟨h, h0⟩
    refine ⟨h0.ne', fun o ho => ?_⟩
    have := h (pt o (ho.trans (ord_lt a))) (by rw [ord_pt]; exact ho)
    rwa [ord_pt] at this

/-- A countable subset of `Ω₁` has a strict upper bound. -/
private lemma exists_gt_of_countable {A : Set Ω₁} (hA : A.Countable) :
    ∃ c, ∀ x ∈ A, x < c := by
  rw [← not_isCofinal_iff]
  intro h
  have h1 := Order.cof_le h
  rw [cof_Ω₁] at h1
  exact absurd (h1.trans (Cardinal.mk_le_aleph0_iff.2 hA.to_subtype))
    (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-- **Pressing down on the limit ordinals below `ω₁`.** A function `r` with `r ε < ε` on the
limit ordinals `ε < ω₁` has an infinite fibre `fib r ε β` below some limit ordinal
`ε < ω₁`. -/
theorem exists_infinite_fib_of_regressive (r : Ordinal.{0} → Ordinal.{0})
    (hr : ∀ ε, Order.IsSuccLimit ε → ε < ω₁ → r ε < ε) :
    ∃ ε ∈ Lim ω₁, ∃ β, (fib r ε β).Infinite := by
  classical
  let S : Set Ω₁ := {x | IsSuccLimit (ord x)}
  let f : Ω₁ → Ω₁ := fun x =>
    if h : IsSuccLimit (ord x) then pt (r (ord x)) ((hr _ h (ord_lt x)).trans (ord_lt x)) else x
  have hS : IsStationary S := isClub_limit.isStationary cof_Ω₁_ne
  have hf : ∀ x ∈ S, f x < x := by
    intro x hx
    simp only [f, ↓reduceDIte, show IsSuccLimit (ord x) from hx]
    rw [← ord_lt_ord, ord_pt]
    exact hr _ hx (ord_lt x)
  obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton cof_Ω₁_ne hS hf
  have hFinf : (S ∩ f ⁻¹' {b}).Infinite := by
    intro hfin
    obtain ⟨c, hc⟩ := exists_gt_of_countable hfin.countable
    obtain ⟨x, hx, hcx⟩ := hb (isClub_Ioi c)
    exact (hc x hx).not_gt hcx
  let e := Set.Infinite.natEmbedding _ hFinf
  obtain ⟨c, hc⟩ := exists_gt_of_countable
    (Set.countable_range (fun n : ℕ => (e n).val))
  obtain ⟨ε, hε, hcε⟩ := hb (isClub_Ioi c)
  have hεlim : IsSuccLimit (ord ε) := hε.1
  refine ⟨ord ε, ⟨hεlim, ord_lt ε⟩, ord b, ?_⟩
  have hsub : (fun n : ℕ => ord (e n).val) '' univ ⊆ fib r (ord ε) (ord b) := by
    rintro _ ⟨n, -, rfl⟩
    have hn := (e n).property
    have hlt : (e n).val < ε :=
      (hc _ ⟨n, rfl⟩).trans hcε
    refine ⟨⟨hn.1, ord_lt_ord.2 hlt⟩, ?_⟩
    have h1 : f (e n).val = b := hn.2
    simp only [f, ↓reduceDIte, show IsSuccLimit (ord (e n).val) from hn.1] at h1
    have h2 := congrArg ord h1
    rw [ord_pt] at h2
    exact h2
  refine Set.Infinite.mono hsub (Set.infinite_image_iff ?_ |>.2 Set.infinite_univ)
  exact fun m _ n _ h => e.injective (Subtype.ext (ord_injective h))

end TopologyByExample.Lawrence
