/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Ordinals

/-!
# Coding subsets and graphs in the full universe

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open Set Function Cardinal TransitiveModel

/-- A bijection of a Lean type with the elements of a ZF set. -/
structure UniverseCode (α : Type) (X : ZFSet.{0}) where
  /-- The code of an element of the type. -/
  enc : α → ZFSet.{0}
  /-- Codes distinguish distinct elements. -/
  inj : Injective enc
  /-- The set has exactly the codes as its members. -/
  mem_iff : ∀ x, x ∈ X ↔ ∃ a, enc a = x

namespace UniverseCode

variable {α β : Type} {X Y : ZFSet.{0}} (c : UniverseCode α X) (d : UniverseCode β Y)

/-- The von Neumann codes for natural numbers. -/
def nat : UniverseCode ℕ ZFSet.omega :=
  ⟨zfNat, zfNat_injective, fun _ ↦ mem_omega_iff.trans (exists_congr fun _ ↦ eq_comm)⟩

/-- Every code belongs to the representing set. -/
theorem mem (a : α) : c.enc a ∈ X := (c.mem_iff _).mpr ⟨a, rfl⟩

/-- Translate a universal quantifier over the representing set. -/
theorem all_iff {P : ZFSet.{0} → Prop} :
    (∀ x ∈ X, P x) ↔ ∀ a, P (c.enc a) := by
  refine ⟨fun h a ↦ h _ (c.mem a), fun h x hx ↦ ?_⟩
  obtain ⟨a, rfl⟩ := (c.mem_iff _).mp hx
  exact h a

/-- Translate an existential quantifier over the representing set. -/
theorem ex_iff {P : ZFSet.{0} → Prop} :
    (∃ x ∈ X, P x) ↔ ∃ a, P (c.enc a) := by
  refine ⟨?_, fun ⟨a, ha⟩ ↦ ⟨_, c.mem a, ha⟩⟩
  rintro ⟨x, hx, h⟩
  obtain ⟨a, rfl⟩ := (c.mem_iff _).mp hx
  exact ⟨a, h⟩

/-- The ZF subset representing a Lean subset. -/
def subsetCode (s : Set α) : ZFSet.{0} := ZFSet.range fun a : s ↦ c.enc a.val

/-- Elements of a subset are exactly the codes of its members. -/
theorem mem_subsetCode {s : Set α} {z : ZFSet.{0}} :
    z ∈ c.subsetCode s ↔ ∃ a ∈ s, c.enc a = z := by
  rw [subsetCode, ZFSet.mem_range]
  exact ⟨fun ⟨a, ha⟩ ↦ ⟨_, a.property, ha⟩, fun ⟨a, ha, he⟩ ↦ ⟨⟨a, ha⟩, he⟩⟩

/-- Subset codes preserve membership. -/
theorem enc_mem {s : Set α} {a : α} : c.enc a ∈ c.subsetCode s ↔ a ∈ s := by
  rw [mem_subsetCode]
  exact ⟨fun ⟨_, h, he⟩ ↦ c.inj he ▸ h, fun h ↦ ⟨a, h, rfl⟩⟩

/-- Lift a coding to power sets. -/
def pow : UniverseCode (Set α) (powersetIn (univ : Set ZFSet.{0}) X) where
  enc := c.subsetCode
  inj := by
    intro a b h
    ext x
    rw [← c.enc_mem, ← c.enc_mem, h]
  mem_iff s := by
    rw [mem_powersetIn_univ]
    constructor
    · intro hs
      refine ⟨{a | c.enc a ∈ s}, ?_⟩
      ext x
      rw [mem_subsetCode]
      refine ⟨fun ⟨a, ha, he⟩ ↦ he ▸ (show c.enc a ∈ s from ha), fun hx ↦ ?_⟩
      obtain ⟨a, rfl⟩ := (c.mem_iff _).mp (hs hx)
      exact ⟨a, hx, rfl⟩
    rintro ⟨a, rfl⟩ x hx
    obtain ⟨i, -, rfl⟩ := c.mem_subsetCode.mp hx
    exact c.mem i

/-- Translate a universal quantifier over a subset code. -/
theorem all_subset_iff {s : Set α} {P : ZFSet.{0} → Prop} :
    (∀ x ∈ c.subsetCode s, P x) ↔ ∀ a ∈ s, P (c.enc a) := by
  refine ⟨fun h a ha ↦ h _ (c.enc_mem.mpr ha), fun h x hx ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := c.mem_subsetCode.mp hx
  exact h _ ha

/-- Translate an existential quantifier over a subset code. -/
theorem ex_subset_iff {s : Set α} {P : ZFSet.{0} → Prop} :
    (∃ x ∈ c.subsetCode s, P x) ↔ ∃ a ∈ s, P (c.enc a) := by
  refine ⟨?_, fun ⟨_, ha, hp⟩ ↦ ⟨_, c.enc_mem.mpr ha, hp⟩⟩
  rintro ⟨x, hx, hp⟩
  obtain ⟨a, ha, rfl⟩ := c.mem_subsetCode.mp hx
  exact ⟨_, ha, hp⟩

/-- The size of a subset code agrees with that of the original subset. -/
theorem card_subsetCode (s : Set α) : ZFSet.card (c.subsetCode s) = #s := by
  have he : (c.subsetCode s : Set ZFSet.{0}) = c.enc '' s :=
    Set.ext fun _ ↦ c.mem_subsetCode
  have h := Cardinal.mk_image_eq_lift _ s c.inj
  have hc : #((c.subsetCode s) : Set ZFSet.{0}) = Cardinal.lift.{1, 0}
      (ZFSet.card (c.subsetCode s)) := ZFSet.cardinalMk_coe_sort
  rw [← he, hc, Cardinal.lift_lift] at h
  exact Cardinal.lift_inj.mp h

/-- A subset has at most ℵ₁ elements precisely when its code admits an
injection into the internal first uncountable ordinal. -/
theorem small_iff {s : Set α} :
    HasInjectionIn univ (c.subsetCode s) (aleph1In univ) ↔ #s ≤ ℵ₁ := by
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ, c.card_subsetCode]

/-- Decode an element of the representing set. -/
def decode (x : X) : α := ((c.mem_iff x.val).mp x.property).choose

/-- Encoding a decoded member gives back the member. -/
theorem enc_decode (x : X) : c.enc (c.decode x) = x.val :=
  ((c.mem_iff x.val).mp x.property).choose_spec

/-- A function is represented by the graph on corresponding codes. -/
def graph (f : α → β) : ZFSet.{0} := funGraph X (fun x ↦ d.enc (f (c.decode x)))

/-- The graph on corresponding codes is a ZF function. -/
theorem isFunc_graph (f : α → β) : ZFSet.IsFunc X Y (c.graph d f) :=
  isFunc_funGraph (fun _ ↦ d.mem _)

/-- Application of the coded graph corresponds to ordinary application. -/
theorem apply_graph (f : α → β) (a : α) : apply (c.graph d f) (c.enc a) = d.enc (f a) := by
  have h : c.decode ⟨c.enc a, c.mem a⟩ = a := c.inj (c.enc_decode _)
  rw [graph, apply_funGraph _ (c.mem a)]
  exact congrArg (fun i ↦ d.enc (f i)) h

/-- Lift the two codes to their corresponding function space. -/
def maps : UniverseCode (α → β) (funsIn (univ : Set ZFSet.{0}) X Y) where
  enc := c.graph d
  inj := by
    intro a b h
    funext x
    apply d.inj
    rw [← c.apply_graph d, ← c.apply_graph d, h]
  mem_iff F := by
    rw [mem_funsIn (mem_univ X) (mem_univ Y), and_iff_right (mem_univ _)]
    refine ⟨fun h ↦ ?_, fun ⟨f, hf⟩ ↦ hf ▸ c.isFunc_graph d f⟩
    let f (a : α) := d.decode ⟨_, apply_mem_codomain h (c.mem a)⟩
    refine ⟨f, ?_⟩
    refine (funGraph_apply_eq (c.isFunc_graph d f)).symm.trans ?_
    refine Eq.trans ?_ (funGraph_apply_eq h)
    apply congrArg (funGraph X)
    funext x
    obtain ⟨a, he⟩ := (c.mem_iff _).mp x.property
    rw [← he, c.apply_graph]
    exact d.enc_decode ⟨_, apply_mem_codomain h (c.mem a)⟩

/-- Translate a universal quantifier over ZF functions. -/
theorem all_graph_iff {P : ZFSet.{0} → Prop} :
    (∀ F, ZFSet.IsFunc X Y F → P F) ↔ ∀ f, P (c.graph d f) := by
  refine ⟨fun h f ↦ h _ (c.isFunc_graph d f), fun h F hF ↦ ?_⟩
  obtain ⟨f, rfl⟩ := ((c.maps d).mem_iff F).mp
    ((mem_funsIn (mem_univ X) (mem_univ Y)).mpr ⟨mem_univ _, hF⟩)
  exact h f

end UniverseCode

end TopologyByExample.Forcing
