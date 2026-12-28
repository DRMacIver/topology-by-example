/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Functions
public import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Numerical operations in the language

With the stored trace tests, primitive recursive functions and finite
cardinalities have arithmetic graphs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

/-- Required basic numerical operations. -/
class Numerical (m : Language.{u}) : Prop where
  /-- Primitive recursive operations on pairs. -/
  prim : ∀ f : ℕ → ℕ → ℕ, Primrec₂ f → m.Fn fun _ _ (p : ℕ × ℕ) ↦ f p.1 p.2
  /-- Comparing cardinalities of finite objects. -/
  size : Binary m.space m.tests fun a b ↦ a ∈ m.objects ∧ b ∈ m.objects ∧
    PartitionForcing.size a = PartitionForcing.size b

theorem numerical (F : Frame V S X B) (hs : Stored V S B) : Numerical (language F) := by
  have h := F.alg
  have hh := Core.internal F hs
  constructor
  · intro f hf
    obtain ⟨g, hg, he⟩ := CreatureQSet.exists_graph_of_primrec (V := V) hf
    have ht := Core.formula F hs (P := fun x ↦ x ∈ g) (by zfdef)
    have hb : Binary S B fun _ x ↦ x ∈ core F ∧ x ∈ g := Unary.app ht (.var 1)
    refine Arith.start hb ?_
    rintro _ _ ⟨⟨i,j⟩,k⟩
    have hk := (language F).written ((i,j),k)
    exact (and_iff_right hk).trans ((he _ _ _).trans eq_comm)
  let R a b := HasInjectionIn V a b ∧ HasInjectionIn V b a
  have hr : Definable2 V R := by unfold R; zfdef [definable_hasInjectionIn (V := V)]
  refine Read.of_iff h.toDomain (Core.binary F hs hr) fun ρ _ ↦ ?_
  refine and_congr_right fun ha ↦ and_congr_right fun hb ↦ ?_
  have hn x (hx : x ∈ core F) : size x ≠ ⊤ :=
    Set.encard_ne_top_iff.mpr (Core.small F hx).1
  exact (and_congr (hasInjectionIn_iff_size (trans hh ha) (trans hh hb) (hn _ hb))
    (hasInjectionIn_iff_size (trans hh hb) (trans hh ha) (hn _ ha))).trans le_antisymm_iff.symm

variable [Numerical m] {p q : ZFSet.{u} → Oracle.{u} → α → ℕ}

theorem Fn.primitive {f : ℕ → ℕ → ℕ} (h : Primrec₂ f) (hp : m.Fn p) (hq : m.Fn q) :
    m.Fn fun t w a ↦ f (p t w a) (q t w a) :=
  (Numerical.prim f h).comp (hp.pair hq)

theorem Fn.add (hp : m.Fn p) (hq : m.Fn q) : m.Fn fun t w a ↦ p t w a + q t w a :=
  primitive Primrec.nat_add hp hq

theorem Fn.mul (hp : m.Fn p) (hq : m.Fn q) : m.Fn fun t w a ↦ p t w a * q t w a :=
  primitive Primrec.nat_mul hp hq

theorem Fn.sub (hp : m.Fn p) (hq : m.Fn q) : m.Fn fun t w a ↦ p t w a - q t w a :=
  primitive Primrec.nat_sub hp hq

theorem Fn.pow (hp : m.Fn p) (hq : m.Fn q) : m.Fn fun t w a ↦ p t w a ^ q t w a :=
  primitive (Primrec₂.unpaired'.mp Nat.Primrec.pow) hp hq

theorem Fn.card {s : ZFSet.{u} → Oracle.{u} → α → Finset β} (hs : m.Fn s) :
    m.Fn fun t w a ↦ (s t w a).card := by
  have hh : m.Fn fun _ _ (u : Finset β) ↦ u.card := by
    have ht : Binary m.space m.tests fun _ x ↦ (unpack x).1 ∈ m.objects ∧
        (unpack x).2 ∈ m.objects ∧ size (unpack x).1 = size (unpack x).2 :=
      Binary.app Numerical.size (.left (.var 1)) (.right (.var 1))
    refine Arith.start ht ?_
    rintro _ _ ⟨u,n⟩
    rw [write_pair, unpack_pair, and_iff_right (m.written u), and_iff_right (m.written n),
      write_finset, write_nat, pack_size m.inj, size_zfNat, Nat.cast_inj]
  exact hh.comp hs

end Language

end TopologyByExample.Forcing.CaptureSmall
