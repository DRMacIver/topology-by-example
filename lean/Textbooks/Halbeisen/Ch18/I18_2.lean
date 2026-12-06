/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.2: Cohen forcing products up to isomorphism

The item says that, for every ordinal `λ`, the Cohen poset `C_λ`, the Cohen power `C^λ` and the
Cohen posets indexed by the cardinality `|λ|` are equivalent, and that for every non-zero countable
ordinal `γ` the forcing notion `C` is equivalent to `C_γ` and to `C^γ`. The equivalence `≈` of
forcing notions is defined through generic extensions (Chapter 15) and is not formalized here; this
file states the order isomorphisms that the book's proof produces for each of the links, which is
the in-scope content. The initial ordinal `|λ|` is `λ.card.ord`, and `C` is `CohenFn = Fn(ω, 2)`.
Each statement is about the underlying preordered sets, not the smallest conditions. Mathlib's
`Ordinal.card` and `Cardinal.ord` supply `|λ|` and its initial ordinal.

The link `C_γ ≈ C^γ` for a countable `γ` is the general link at `λ = γ`, and the middle link
`C_{|λ|} ≈ C^{|λ|}` is the general link at `|λ|`.
Each statement is proved below by an explicit order isomorphism: a reindexing of coordinates, or
the correspondence between a finite support product and a finite partial function on the product
of the index set with `ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-- An ordinal's index type `λ.ToType` is equivalent to the index type of the initial ordinal of
the cardinality of `λ`. -/
private noncomputable def toTypeEquivCard (lam : Ordinal.{u}) : lam.ToType ≃ lam.card.ord.ToType :=
  Classical.choice <| Cardinal.eq.1 <| by rw [Cardinal.mk_toType, Cardinal.mk_toType, Cardinal.card_ord]

/-- Transport of a finite support along an equivalence of index sets. -/
private theorem reindex_support_finite {ι ι' : Type u} (e : ι ≃ ι') (f : ι → CohenFn)
    (hf : (supportOf (fun _ : ι => cohenFnForcing) f).Finite) :
    (supportOf (fun _ : ι' => cohenFnForcing) (fun i' => f (e.symm i'))).Finite :=
  (hf.image e).subset fun i' hi' => ⟨e.symm i', hi', e.apply_symm_apply i'⟩

/-- Transport of a finite support along an equivalence of index sets, in the other direction. -/
private theorem reindex_support_finite' {ι ι' : Type u} (e : ι ≃ ι') (f : ι' → CohenFn)
    (hf : (supportOf (fun _ : ι' => cohenFnForcing) f).Finite) :
    (supportOf (fun _ : ι => cohenFnForcing) (fun i => f (e i))).Finite :=
  (hf.image e.symm).subset fun i hi => ⟨e i, hi, e.symm_apply_apply i⟩

/-- Reindexing the index set of a finite support product by an equivalence is an order isomorphism. -/
private def cohenPowerReindex {ι ι' : Type u} (e : ι ≃ ι') :
    FiniteSupportProd (P := fun _ : ι => CohenFn) (fun _ => cohenFnForcing) ≃o
      FiniteSupportProd (P := fun _ : ι' => CohenFn) (fun _ => cohenFnForcing) where
  toFun p := ⟨fun i' => p.1 (e.symm i'), reindex_support_finite e p.1 p.2⟩
  invFun q := ⟨fun i => q.1 (e i), reindex_support_finite' e q.1 q.2⟩
  left_inv p := Subtype.ext (funext fun i => congrArg p.1 (e.symm_apply_apply i))
  right_inv q := Subtype.ext (funext fun i => congrArg q.1 (e.apply_symm_apply i))
  map_rel_iff' {p q} := by
    constructor
    · intro h i
      have h' : p.1 (e.symm (e i)) ≤ q.1 (e.symm (e i)) := h (e i)
      rwa [e.symm_apply_apply] at h'
    · intro h i'
      exact h (e.symm i')

/-- Halbeisen 18.2 (helper). There is a bijection between `ℕ` and `ℕ × γ.ToType` for a non-zero
countable ordinal `γ`. -/
private theorem nat_equiv_prod (γ : Ordinal.{u}) (hγ : γ ≠ 0) (hc : γ.card ≤ Cardinal.aleph0) :
    Nonempty (ℕ ≃ (ℕ × γ.ToType)) := by
  have hT0 : Nonempty γ.ToType := by
    rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_toType]
    exact fun h => hγ (Ordinal.card_eq_zero.mp h)
  obtain ⟨t⟩ := hT0
  have hTc : Countable γ.ToType := by
    rw [← Cardinal.mk_le_aleph0_iff, Cardinal.mk_toType]
    exact hc
  have : Infinite (ℕ × γ.ToType) :=
    Infinite.of_injective (fun n : ℕ => (n, t)) (fun a b h => congrArg Prod.fst h)
  exact nonempty_equiv_of_countable

/-- The support of the function `(n, β) ↦ p(β)(n)` is finite: it is covered by the finitely many
coordinates in the support of `p`, each contributing a finite set of naturals. -/
private theorem powerToOrd_finite (lam : Ordinal.{u}) (p : CohenPowerPoset lam) :
    {x : ℕ × lam.ToType | ((p.1 x.2).1 x.1).isSome}.Finite := by
  refine (p.2.biUnion fun β _ => ((p.1 β).2.image fun n => (n, β))).subset ?_
  rintro ⟨n, β⟩ hx
  have hx' : ((p.1 β).1 n).isSome := hx
  have hβ : p.1 β ≠ (cohenFnForcing).zero := by
    intro h
    have h0 : (cohenFnForcing.zero).1 n = none := rfl
    rw [h, h0] at hx'
    simp at hx'
  refine Set.mem_biUnion (show β ∈ supportOf (fun _ : lam.ToType => cohenFnForcing) p.1 from hβ) ?_
  exact ⟨n, hx', rfl⟩

/-- The finite partial function on `ℕ × λ` determined by a finite support product: it takes the
value `p(β)(n)` at `(n, β)`. -/
private def powerToOrd (lam : Ordinal.{u}) (p : CohenPowerPoset lam) : CohenOrdPoset lam :=
  (⟨fun x => (p.1 x.2).1 x.1, powerToOrd_finite lam p⟩ : FnPoset (ℕ × lam.ToType) (Fin 2))

/-- The coordinate `β` of the function `ordToPowerFn q` has finite domain. -/
private theorem ordToPower_fiber (lam : Ordinal.{u}) (q : CohenOrdPoset lam) (β : lam.ToType) :
    {n : ℕ | (q.1 (n, β)).isSome}.Finite :=
  Set.Finite.preimage (f := fun n : ℕ => (n, β)) (fun _ _ _ _ h => congrArg Prod.fst h) q.2

/-- The family of coordinates of a finite partial function on `ℕ × λ`. -/
private def ordToPowerFn (lam : Ordinal.{u}) (q : CohenOrdPoset lam) : lam.ToType → CohenFn :=
  fun β => ⟨fun n => q.1 (n, β), ordToPower_fiber lam q β⟩

/-- The coordinates of a finite partial function on `ℕ × λ` are non-empty on finitely many indices. -/
private theorem ordToPower_support_finite (lam : Ordinal.{u}) (q : CohenOrdPoset lam) :
    (supportOf (fun _ : lam.ToType => cohenFnForcing) (ordToPowerFn lam q)).Finite := by
  refine (q.2.image Prod.snd).subset ?_
  intro β hβ
  by_contra hnot
  apply hβ
  apply Subtype.ext
  funext n
  by_contra hn
  exact hnot ⟨(n, β), Option.isSome_iff_ne_none.mpr (fun h => hn h), rfl⟩

/-- The finite support product built from a finite partial function on `ℕ × λ`. -/
private def ordToPower (lam : Ordinal.{u}) (q : CohenOrdPoset lam) : CohenPowerPoset lam :=
  ⟨ordToPowerFn lam q, ordToPower_support_finite lam q⟩

private theorem powerToOrd_ordToPower (lam : Ordinal.{u}) (q : CohenOrdPoset lam) :
    powerToOrd lam (ordToPower lam q) = q :=
  Subtype.ext (funext fun _ => rfl)

private theorem ordToPower_powerToOrd (lam : Ordinal.{u}) (p : CohenPowerPoset lam) :
    ordToPower lam (powerToOrd lam p) = p :=
  Subtype.ext (funext fun _ => Subtype.ext (funext fun _ => rfl))

/-- The order isomorphism between `C_λ` and the Cohen power `C^λ`. -/
private def cohenOrdPowerIso (lam : Ordinal.{u}) : CohenOrdPoset lam ≃o CohenPowerPoset lam where
  toFun := ordToPower lam
  invFun := powerToOrd lam
  left_inv := powerToOrd_ordToPower lam
  right_inv := ordToPower_powerToOrd lam
  map_rel_iff' {a b} := by
    constructor
    · intro h x hx
      exact h x.2 x.1 hx
    · intro h β n hn
      exact h (n, β) hn

/-- Halbeisen 18.2. For every ordinal `λ`, the Cohen poset `C_λ` is order isomorphic to `C_{|λ|}`,
the Cohen poset indexed by the initial ordinal of the cardinality of `λ`. -/
theorem cohenOrd_iso_cohenOrd_card (lam : Ordinal.{u}) :
    Nonempty (CohenOrdPoset lam ≃o CohenOrdPoset lam.card.ord) :=
  ⟨FnPoset.reindex (Equiv.prodCongr (Equiv.refl ℕ) (toTypeEquivCard lam))⟩

/-- Halbeisen 18.2. For every ordinal `λ`, the Cohen power `C^λ` is order isomorphic to `C^{|λ|}`,
the Cohen power indexed by the initial ordinal of the cardinality of `λ`. -/
theorem cohenPower_iso_cohenPower_card (lam : Ordinal.{u}) :
    Nonempty (CohenPowerPoset lam ≃o CohenPowerPoset lam.card.ord) :=
  ⟨cohenPowerReindex (toTypeEquivCard lam)⟩

/-- Halbeisen 18.2. For every ordinal `λ`, the Cohen poset `C_λ` is order isomorphic to the Cohen
power `C^λ`. -/
theorem cohenOrd_iso_cohenPower (lam : Ordinal.{u}) :
    Nonempty (CohenOrdPoset lam ≃o CohenPowerPoset lam) :=
  ⟨cohenOrdPowerIso lam⟩

/-- Halbeisen 18.2. For every non-zero countable ordinal `γ`, the Cohen forcing `C = Fn(ω, 2)` is
order isomorphic to `C_γ`. Countability of `γ` is `γ.card ≤ ℵ₀`, that is, `|γ|` is at most
countably infinite. -/
theorem cohenFn_iso_cohenOrd_of_countable (γ : Ordinal.{u}) (hγ : γ ≠ 0)
    (hc : γ.card ≤ Cardinal.aleph0) :
    Nonempty (CohenFn ≃o CohenOrdPoset γ) := by
  obtain ⟨e⟩ := nat_equiv_prod γ hγ hc
  exact ⟨FnPoset.reindex e⟩

/-- Halbeisen 18.2. For every non-zero countable ordinal `γ`, the Cohen forcing `C = Fn(ω, 2)` is
order isomorphic to the Cohen power `C^γ`. This is the composite of the two links for `γ`. -/
theorem cohenFn_iso_cohenPower_of_countable (γ : Ordinal.{u}) (hγ : γ ≠ 0)
    (hc : γ.card ≤ Cardinal.aleph0) :
    Nonempty (CohenFn ≃o CohenPowerPoset γ) := by
  obtain ⟨e₁⟩ := cohenFn_iso_cohenOrd_of_countable γ hγ hc
  obtain ⟨e₂⟩ := cohenOrd_iso_cohenPower γ
  exact ⟨e₁.trans e₂⟩

end Halbeisen
