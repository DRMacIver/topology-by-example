/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.Iteration.CountableSupport
public import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.CohenSymmetry.Sequence
import TopologyByExample.Forcing.Internal.Selector

/-!
# Reflection points of uncountable cofinality below the second uncountable ordinal

Construct a point closed under chosen witness bounds by an internal recursion
of length ω₁. This will be used for reflecting countable tests in iterations
of the kind used by Eisworth, Nyikos and Shelah, *Gently killing S-spaces*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflection

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b f : ZFSet.{u}}

/-- A limit at which every internally countable set of smaller ordinals is bounded. -/
@[expose] def HighLimit (V : Set ZFSet.{u}) (δ : ZFSet.{u}) : Prop :=
  IsLimitOrdinal δ ∧ ∀ C ∈ V, C ⊆ δ → IsCountableIn V C → ∃ β ∈ δ, C ⊆ β

/-- Record a value in a function graph, given membership in its domain. -/
theorem edge (hf : ZFSet.IsFunc a b f) {i : ZFSet.{u}} (hi : i ∈ a) :
    ZFSet.pair i (apply f i) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hi)

/-- Every member of the range comes from the specified domain. -/
theorem value (hf : ZFSet.IsFunc a b f) {y : ZFSet.{u}} (hy : y ∈ ran f) :
    ∃ i ∈ a, y = apply f i := by
  obtain ⟨i, hi⟩ := mem_ran.mp hy
  exact ⟨_, (ZFSet.pair_mem_prod.mp (hf.1 hi)).1,
    (apply_eq_of_mem (isFunction_of_isFunc hf) hi).symm⟩

/-- Bound the range of a small ordinal-valued function. -/
theorem bound (ha : a ∈ V) (hs : HasInjectionIn V a (aleph1In V)) (hf : f ∈ V)
    (h : ZFSet.IsFunc a (aleph2In V) f) :
    ∃ β ∈ aleph2In V, ran f ⊆ β := by
  refine exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hf) (fun x hx ↦ ?_)
    (hasInjectionIn_trans (ran_mem hf) ha aleph1In_mem (hasInjectionIn_ran_of_func ha hf h) hs)
  obtain ⟨i, hi, rfl⟩ := value h hx
  exact apply_mem_codomain h hi

private theorem sup_high (hf : f ∈ V) (h : ZFSet.IsFunc (aleph1In V) (aleph2In V) f)
    (hinc : ∀ i ∈ aleph1In V, ∀ j ∈ i, apply f j ∈ apply f i) :
    ZFSet.sUnion (ran f) ∈ aleph2In V ∧ HighLimit V (ZFSet.sUnion (ran f)) ∧
    ∀ i ∈ aleph1In V, apply f i ∈ ZFSet.sUnion (ran f) := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have h2 : aleph2In V ∈ V := aleph2In_mem
  have hr {x} (hx : x ∈ ran f) : x ∈ aleph2In V := by
    obtain ⟨i, hi, rfl⟩ := value h hx
    exact apply_mem_codomain h hi
  have ho := isOrdinal_sUnion fun x hx ↦ isOrdinal_aleph2In.mem (hr hx)
  have hm {i} (hi : i ∈ aleph1In V) : apply f i ∈ ZFSet.sUnion (ran f) := by
    have hs := isLimitOrdinal_aleph1In.2.2 _ hi
    exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, edge h hs⟩, hinc _ hs _ (ZFSet.mem_insert i i)⟩
  obtain ⟨β, hβ, hb⟩ := bound h1 (hasInjectionIn_of_subset h1 (fun _ hx ↦ hx)) hf h
  have hsub : ZFSet.sUnion (ran f) ⊆ β := by
    intro x hx
    obtain ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx
    exact (isOrdinal_aleph2In.mem hβ).isTransitive _ (hb hy) hxy
  refine ⟨?_, ⟨⟨ho, ?_, ?_⟩, ?_⟩, fun _ ↦ hm⟩
  · rcases (ho.subset_iff_eq_or_mem (isOrdinal_aleph2In.mem hβ)).mp hsub with he | he
    · exact he.symm ▸ hβ
    exact isOrdinal_aleph2In.isTransitive _ hβ he
  · exact fun he ↦ ZFSet.notMem_empty _ (he ▸ hm omega_mem_aleph1In)
  · intro x hx
    obtain ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨i, hi, rfl⟩ := value h hy
    have hy' := isOrdinal_aleph2In.mem (hr hy)
    rcases ((ZFSet.isOrdinal_succ (hy'.mem hxy)).subset_iff_eq_or_mem hy').mp (fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      exacts [hxy, hy'.isTransitive _ hxy hz]) with he | he
    · exact he.symm ▸ hm hi
    exact ho.isTransitive _ (hm hi) he
  intro C hC hsubC hc
  let R (x i : ZFSet.{u}) := ∃ y ∈ aleph2In V, ZFSet.pair i y ∈ f ∧ x ∈ y
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hC h1
    (P := R) (by unfold R; zfdef) (fun x hx ↦ by
      obtain ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp (hsubC hx)
      obtain ⟨i, hi, rfl⟩ := value h hy
      exact ⟨i, hi, _, hr hy, edge h hi, hxy⟩)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨i, hi, hib⟩ := exists_bound_lt_of_regular h1
    (isRegularCardinalIn_cardSuccIn hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)).1
    omega_mem_aleph1In (ran_mem hg) (fun j hj ↦ by
      obtain ⟨x, hx, rfl⟩ := value hgf hj
      exact apply_mem_codomain hgf hx)
    ⟨_, omega_mem_aleph1In, hasInjectionIn_trans (ran_mem hg) hC hw
      (hasInjectionIn_ran_of_func hC hg hgf) hc⟩
  refine ⟨_, hm hi, fun x hx ↦ ?_⟩
  obtain ⟨y, -, hy, hxy⟩ := hgs x hx
  rw [← apply_eq_of_mem (isFunction_of_isFunc h) hy] at hxy
  exact (isOrdinal_aleph2In.mem (apply_mem_codomain h hi)).isTransitive _
    (hinc _ hi _ (hib _ (mem_ran.mpr ⟨_, edge hgf hx⟩))) hxy

/-- If every stage admits a later stage satisfying a definable requirement, some limit of
uncountable cofinality contains cofinally many such pairs of stages. -/
theorem exists_closed {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hex : ∀ α ∈ aleph2In V, ∃ β ∈ aleph2In V, α ∈ β ∧ R α β) :
    ∃ δ ∈ aleph2In V, HighLimit V δ ∧
      ∀ i ∈ δ, ∃ α ∈ δ, i ∈ α ∧ ∃ β ∈ δ, R α β := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have h2 : aleph2In V ∈ V := aleph2In_mem
  let D (_ r y : ZFSet.{u}) := ∃ x ∈ y, R x y ∧
    ∀ i ∈ aleph1In V, ∀ z ∈ aleph2In V, ZFSet.pair i z ∈ r → z ∈ x
  obtain ⟨f, hf, h, hs⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In h2
    aleph1In_mem_aleph2In (R := D) (by unfold D; zfdef [hR])
  have step {i} (hi : i ∈ aleph1In V) :
      ∃ x ∈ apply f i, R x (apply f i) ∧ ∀ j ∈ i, apply f j ∈ x := by
    have hiV := trans h1 hi
    have hsub := isOrdinal_aleph1In.isTransitive _ hi
    obtain ⟨α, hα, hb⟩ := bound hiV (hasInjectionIn_of_subset hiV hsub)
      (restrict_mem hf hiV) (CohenSymmetry.restrict_func h hsub)
    obtain ⟨β, hβ, hαβ, hr⟩ := hex α hα
    obtain ⟨x, hx, hxy, hh⟩ := hs i hi ⟨β, hβ, α, hαβ, hr,
      fun j _ z _ hz ↦ hb (mem_ran.mpr ⟨j, hz⟩)⟩
    exact ⟨x, hx, hxy, fun j hj ↦ hh j (hsub hj) _ (apply_mem_codomain h (hsub hj))
      (mem_restrict.mpr ⟨edge h (hsub hj), j, hj, _, rfl⟩)⟩
  obtain ⟨hd, hl, hm⟩ := sup_high hf h fun i hi j hj ↦ by
    obtain ⟨_, hx, -, hb⟩ := step hi
    exact (isOrdinal_aleph2In.mem (apply_mem_codomain h hi)).isTransitive _ hx (hb j hj)
  refine ⟨_, hd, hl, fun z hz ↦ ?_⟩
  obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
  obtain ⟨i, hi, rfl⟩ := value h hy
  have hi' := isLimitOrdinal_aleph1In.2.2 _ hi
  obtain ⟨x, hx, hr, hb⟩ := step hi'
  have hxd := hl.1.1.isTransitive _ (hm _ hi') hx
  exact ⟨_, hxd, (hl.1.1.mem hxd).isTransitive _ (hb _ (ZFSet.mem_insert i i)) hzy,
    _, hm _ hi', hr⟩

end TopologyByExample.Forcing.StageReflection
