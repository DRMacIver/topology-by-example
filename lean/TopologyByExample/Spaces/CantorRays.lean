/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KhalimskyAlmostP
public import TopologyByExample.Operators.CofiniteLayer
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.DenseSets
import TopologyByExample.Operators.CofiniteLayerTransfers
import TopologyByExample.Operators.VolterraLeaves
import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Khalimsky rays on a cofinite extension of Cantor space

Glue one ray to each point of the extension, using the final topology.
Every point cuts. The closed Cantor copy survives, although continuous
real-valued functions are constant on the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CantorRays

open KhalimskyLongLine (origin)
open KhalimskyOmegaOneOpen

/-- Cantor space with an added countable cofinite layer. -/
abbrev Base := CofiniteLayer (ℕ → Bool) ℕ

/-- Each point is labelled by its ray and height. -/
structure Space where
  /-- Attachment point of the ray. -/
  anchor : Base
  /-- Position in the ray. -/
  height : KhalimskyOmegaOneOpen

open Space

/-- The zero section. -/
def base (x : Base) : Space := ⟨x, origin⟩

/-- Inclusion of the ray over x. -/
def ray (x : Base) (a : KhalimskyOmegaOneOpen) : Space := ⟨x, a⟩

instance : Nonempty Space := ⟨base (.fresh 0)⟩

instance : Nontrivial Space :=
  ⟨base (.fresh 0), base (.fresh 1),
    fun h ↦ Nat.zero_ne_one (CofiniteLayer.fresh.inj (congrArg anchor h))⟩

instance : TopologicalSpace Space :=
  coinduced base inferInstance ⊔ ⨆ x, coinduced (ray x) inferInstance

private theorem open_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (base ⁻¹' U) ∧ ∀ x, IsOpen (ray x ⁻¹' U) := by
  refine (isOpen_sup (t₁ := coinduced base inferInstance)
    (t₂ := ⨆ x, coinduced (ray x) inferInstance)).trans ?_
  exact and_congr isOpen_coinduced (isOpen_iSup_iff.trans (forall_congr' fun _ ↦ isOpen_coinduced))

private theorem test {Y : Type} [TopologicalSpace Y] {f : Space → Y}
    (hf : Continuous (f ∘ base)) (hr : ∀ x, Continuous (f ∘ ray x)) : Continuous f :=
  continuous_def.mpr fun _ ho ↦ open_iff.mpr
    ⟨ho.preimage hf, fun x ↦ ho.preimage (hr x)⟩

private theorem anchor_cont : Continuous anchor := test continuous_id fun _ ↦ continuous_const

private theorem ray_cont (x : Base) : Continuous (ray x) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).2 x

private theorem base_cont : Continuous base :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

/-- Projection to the base splits the inclusion, which preserves the Cantor copy. -/
theorem cantor : ContainsCantorSet Space := by
  have hi : IsEmbedding base :=
    .of_leftInverse (fun _ ↦ rfl) anchor_cont base_cont
  exact ⟨_, hi.comp CofiniteLayer.closed_old.isEmbedding⟩

/-- Continuous real functions agree along the base and along each ray. -/
theorem strong : StronglyConnectedSpace Space := by
  have : PreirreducibleSpace Base := CofiniteLayer.hyperconnected
  have := KhalimskyOmegaOneOpen.stronglyConnectedSpace
  refine ⟨fun f p q ↦ ?_⟩
  have h (z : Space) : f z = f (base z.anchor) :=
    StronglyConnectedSpace.apply_eq_apply
      ⟨_, f.continuous.comp (ray_cont z.anchor)⟩ z.height origin
  exact (h p).trans ((StronglyConnectedSpace.apply_eq_apply
    ⟨_, f.continuous.comp base_cont⟩ p.anchor q.anchor).trans (h q).symm)

private theorem open_ray (x : Base) {V : Set KhalimskyOmegaOneOpen}
    (ho : IsOpen V) (hv : origin ∉ V) : IsOpen (ray x '' V) := by
  refine open_iff.mpr ⟨?_, fun y ↦ ?_⟩
  · rw [show base ⁻¹' (ray x '' V) = ∅ from eq_empty_of_forall_notMem fun z hz ↦ ?_]
    · exact isOpen_empty
    obtain ⟨a, ha, he⟩ := hz
    exact hv ((show a = origin from congrArg height he) ▸ ha)
  by_cases h : x = y
  · subst y
    have hi : Function.Injective (ray x) := fun _ _ e ↦ congrArg height e
    rwa [hi.preimage_image]
  rw [show ray y ⁻¹' (ray x '' V) = ∅ from eq_empty_of_forall_notMem fun z hz ↦ ?_]
  · exact isOpen_empty
  obtain ⟨a, _, he⟩ := hz
  exact h (congrArg anchor he)

private theorem isolated (p : Space) : ∃ q, IsOpen ({q} : Set Space) ∧ q ⤳ p := by
  obtain ⟨a, ha, he⟩ := isolated_above p.height
  have hn : origin ∉ ({a} : Set KhalimskyOmegaOneOpen) := by
    rintro rfl
    have hs : ofOrd (Order.succ ⊥) ⤳ origin :=
      isInducing_toX.specializes_iff.mp
        (KhalimskyOmegaOne.specializes_succ_of_not_isOdd KhalimskyOmegaOne.not_isOdd_bot)
    exact (Order.lt_succ (⊥ : OmegaOne)).ne' (ofOrd_injective (hs.mem_open ha rfl))
  have ho := open_ray p.anchor ha hn
  rw [image_singleton] at ho
  exact ⟨_, ho, he.map (ray_cont p.anchor)⟩

/-- Isolated odd points witness the almost P condition. -/
theorem almostP : AlmostPSpace Space :=
  AlmostPSpace.of_specializes isolated

/-- Every point is in the closure of a singleton consisting of an isolated point. -/
theorem dense : DenseIsolatedPoints Space := by
  intro p
  obtain ⟨q, ho, he⟩ := isolated p
  exact closure_mono (show {q} ⊆ {x : Space | IsOpen ({x} : Set Space)} from
    singleton_subset_iff.mpr ho) he.mem_closure

private theorem cut_zero (x : Base) : ¬ IsPreconnected ({base x}ᶜ : Set Space) := by
  intro hc
  have hzero : IsClosed ({origin} : Set KhalimskyOmegaOneOpen) := by
    rw [show ({origin} : Set KhalimskyOmegaOneOpen) = segOpen ⊥ by
      rw [segOpen_eq_image, Iic_bot, image_singleton]; rfl]
    exact isClosed_segOpen KhalimskyOmegaOne.not_isOdd_bot
  have hn : Nontrivial Base :=
    ⟨.fresh 0, .fresh 1, fun h ↦ Nat.zero_ne_one (CofiniteLayer.fresh.inj h)⟩
  obtain ⟨z, hz⟩ := exists_ne x
  obtain ⟨a, ha⟩ := exists_ne origin
  obtain ⟨p, -, ⟨b, _, rfl⟩, hh⟩ := hc _ _
    (open_ray x hzero.isOpen_compl (fun h ↦ h rfl))
    (isOpen_compl_singleton.preimage anchor_cont) (by
      rintro ⟨y, b⟩ hy
      by_cases h : y = x
      · subst y
        exact .inl ⟨b, fun e ↦ hy (congrArg (ray x) e), rfl⟩
      exact .inr h)
    ⟨ray x a, fun e ↦ ha (congrArg height e), a, ha, rfl⟩
    ⟨base z, fun e ↦ hz (congrArg anchor e), hz⟩
  exact hh rfl

private theorem cut_positive (x : Base) {a : KhalimskyOmegaOneOpen} (ha : a ≠ origin) :
    ¬IsPreconnected ({ray x a}ᶜ : Set Space) := by
  classical
  let f (p : Space) := if p.anchor = x then p.height else origin
  have hf : Continuous f := by
    apply test
    · rw [show f ∘ base = fun _ ↦ origin from funext fun z ↦ by
        change (if z = x then origin else origin) = origin
        split <;> rfl]
      exact continuous_const
    intro y
    by_cases h : y = x
    · rw [show f ∘ ray y = id from funext fun _ ↦ ite_eq_left h]
      exact continuous_id
    rw [show f ∘ ray y = fun _ ↦ origin from funext fun _ ↦ ite_eq_right h]
    exact continuous_const
  have he : f '' {ray x a}ᶜ = {a}ᶜ := by
    ext b
    constructor
    · rintro ⟨⟨y, z⟩, hz, rfl⟩ e
      change (if y = x then z else origin) = a at e
      split_ifs at e with h
      · subst y z
        exact hz rfl
      exact ha e.symm
    exact fun hb ↦ ⟨ray x b, fun e ↦ hb (congrArg height e), ite_eq_left rfl⟩
  intro h
  exact KhalimskyLongLine.ray_cut a ha (he ▸ h.image f hf.continuousOn)

/-- At an anchor the open punctured ray separates from the others.
Away from the anchor, collapse all other rays to the origin. -/
theorem cut : CutPointSpace Space := by
  have := strong
  have : ConnectedSpace Space := ⟨inferInstance⟩
  refine ⟨fun ⟨x, a⟩ ↦ ?_⟩
  by_cases h : a = origin
  · subst a
    exact cut_zero x
  exact cut_positive x h

end TopologyByExample.CantorRays
