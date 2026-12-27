/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Countable

/-!
# Countable elementary hulls and their transitive collapses

Compute with the parameters of the ambient set universe in a countable
elementary hull. Bounded formulas on those parameters are preserved by
the collapse. This applies in particular to ordered pairs and ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u v w

/-- A countable elementary substructure of the universe of sets. -/
structure Hull where
  /-- The elementary substructure. -/
  S : setLang.ElementarySubstructure ZFSet.{u}
  /-- Only countably many parameters are retained. -/
  countable : (S : Set ZFSet.{u}).Countable

namespace Hull

variable (s : Hull.{u})

/-- The parameters visible in the hull. -/
def carrier : Set ZFSet.{u} := s.S

/-- Mostowski collapse on the visible parameters. -/
def π : ZFSet.{u} → ZFSet.{u} := mostowskiCollapse s.carrier

/-- A countable transitive model with the same first-order theory on the parameters. -/
def model : CTM.{u} where
  carrier := s.π '' s.carrier
  model := transitiveModel_mostowskiCollapse_elementarySubstructure s.S
  countable := s.countable.image _

theorem extensional : IsExtensionalIn s.carrier :=
  isExtensionalIn_elementarySubstructure s.S

theorem inj : Set.InjOn s.π s.carrier := mostowskiCollapse_injOn s.extensional

theorem mem_model {x : ZFSet.{u}} (hx : x ∈ s.carrier) : s.π x ∈ s.model.carrier :=
  Set.mem_image_of_mem _ hx

theorem mem_iff {x y : ZFSet.{u}} (hx : x ∈ s.carrier) : s.π x ∈ s.π y ↔ x ∈ y :=
  mostowskiCollapse_mem_iff s.extensional hx

theorem mem {x y : ZFSet.{u}} : x ∈ s.π y ↔ ∃ z ∈ s.carrier, z ∈ y ∧ s.π z = x :=
  mem_mostowskiCollapse

theorem realize (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ n, ρ n ∈ s.carrier) :
    Realize s.model.carrier φ (s.π ∘ ρ) ↔ Realize Set.univ φ ρ :=
  (realize_mostowskiCollapse_image s.extensional φ ρ hρ).trans
    (realize_elementarySubstructure_iff s.S φ ρ hρ)

theorem formula {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (h : PureFormula P)
    (ρ : ℕ → ZFSet.{u}) (hρ : ∀ n, ρ n ∈ s.carrier) :
    P s.model.carrier (s.π ∘ ρ) ↔ P Set.univ ρ := by
  obtain ⟨φ, hφ⟩ := h.exists_formula
  exact (hφ _ (TransitiveModel.trans (M := s.model.carrier)) _ fun n =>
    s.mem_model (hρ n)).symm.trans ((s.realize φ ρ hρ).trans
      (hφ _ (TransitiveModel.trans (M := Set.univ)) ρ fun _ => Set.mem_univ _))

theorem delta {P : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 P) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ n, ρ n ∈ s.carrier) : P (s.π ∘ ρ) ↔ P ρ :=
  s.formula h.toPureFormula ρ hρ

/-- A bounded predicate with parameters from the hull has a witness in the hull
whenever it has a witness in the ambient universe. -/
theorem witness {P : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 P)
    (ρ : ℕ → ZFSet.{u}) (hρ : ∀ n, ρ n ∈ s.carrier) (hex : ∃ x, P (envCons x ρ)) :
    ∃ x ∈ s.carrier, P (envCons x ρ) := by
  obtain ⟨φ, _, hφ⟩ := h.exists_formula
  have he (x : ZFSet.{u}) : Realize Set.univ φ (envCons x ρ) ↔ P (envCons x ρ) :=
    hφ _ (TransitiveModel.trans (M := Set.univ)) _ fun _ => Set.mem_univ _
  obtain ⟨x, hx⟩ := hex
  have hx' : Realize Set.univ (.ex φ) ρ := ⟨x, Set.mem_univ _, (he x).mpr hx⟩
  obtain ⟨y, hy, hφy⟩ := (realize_elementarySubstructure_iff s.S _ _ hρ).mpr hx'
  exact ⟨y, hy, (he y).mp ((realize_elementarySubstructure_iff s.S φ (envCons y ρ)
    (by rintro (_ | n) <;> [exact hy; exact hρ n])).mp hφy)⟩

private theorem const_mem {c : ZFSet.{u}} (h : PureDelta0 (fun ρ => ρ 0 = c)) :
    c ∈ s.carrier := by
  let a : s.S := Classical.arbitrary _
  obtain ⟨x, hx, hx'⟩ := s.witness h (fun _ => a.val) (fun _ => a.property) ⟨c, rfl⟩
  exact (show x = c from hx') ▸ hx

theorem pair_mem {x y : ZFSet.{u}} (hx : x ∈ s.carrier) (hy : y ∈ s.carrier) :
    ZFSet.pair x y ∈ s.carrier := by
  obtain ⟨z, hz, hz'⟩ := s.witness (PureDelta0.isPair 1 2 0) (envCons x fun _ => y)
    (by rintro (_ | n) <;> [exact hx; exact hy]) ⟨ZFSet.pair x y, rfl⟩
  exact (show z = ZFSet.pair x y from hz') ▸ hz

theorem pair {x y : ZFSet.{u}} (hx : x ∈ s.carrier) (hy : y ∈ s.carrier) :
    s.π (ZFSet.pair x y) = ZFSet.pair (s.π x) (s.π y) :=
  (s.delta (PureDelta0.isPair 1 2 0) (envCons (ZFSet.pair x y) (envCons x fun _ => y))
    (by rintro (_ | _ | n) <;> [exact s.pair_mem hx hy; exact hx; exact hy])).mpr rfl

theorem pair_iff {x y z : ZFSet.{u}} (hx : x ∈ s.carrier) (hy : y ∈ s.carrier) :
    ZFSet.pair (s.π x) (s.π y) ∈ s.π z ↔ ZFSet.pair x y ∈ z := by
  rw [← s.pair hx hy, s.mem_iff (s.pair_mem hx hy)]

theorem nat_mem (n : ℕ) : zfNat n ∈ s.carrier := by
  induction n with
  | zero => exact s.const_mem (PureDelta0.isEmpty 0)
  | succ n ih =>
    obtain ⟨z, hz, hz'⟩ :=
      s.witness (PureDelta0.isSucc 1 0) (fun _ => zfNat n) (fun _ => ih) ⟨zfNat (n + 1), rfl⟩
    exact (show z = zfNat (n + 1) from hz') ▸ hz

theorem nat (n : ℕ) : s.π (zfNat n) = zfNat n := by
  induction n with
  | zero =>
    exact (s.delta (PureDelta0.isEmpty 0) (fun _ => zfNat 0) (fun _ => s.nat_mem 0)).mpr rfl
  | succ n ih =>
    have he : s.π (zfNat (n + 1)) = insert (s.π (zfNat n)) (s.π (zfNat n)) :=
      (s.delta (PureDelta0.isSucc 1 0) (envCons (zfNat (n + 1)) fun _ => zfNat n)
        (by rintro (_ | k) <;> exact s.nat_mem _)).mpr rfl
    rw [he, ih]
    rfl

theorem omega_mem : ZFSet.omega ∈ s.carrier := s.const_mem (PureDelta0.isOmega 0)

theorem omega : s.π ZFSet.omega = ZFSet.omega :=
  (s.delta (PureDelta0.isOmega 0) (fun _ => ZFSet.omega) (fun _ => s.omega_mem)).mpr rfl

end Hull

/-- Use ordered pairs as injective codes. -/
def pairCode : (ZFSet.{u} × ZFSet.{u}) ↪ ZFSet.{u} :=
  ⟨fun p => ZFSet.pair p.1 p.2, fun _ _ h => Prod.ext (ZFSet.pair_inj.mp h).1
    (ZFSet.pair_inj.mp h).2⟩

/-- Combine the visible parameters of two sorts into one code. -/
def paired {A : Type v} {D : Type w} (e : A ↪ ZFSet.{u}) (d : D ↪ ZFSet.{u}) :
    (A × D) ↪ ZFSet.{u} :=
  (e.prodMap d).trans pairCode

end TopologyByExample.Forcing.Reflection
