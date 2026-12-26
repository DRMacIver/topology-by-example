/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Agreement
public import TopologyByExample.Forcing.Iteration.ValuationGraph

/-!
# A table of atomic truth in the intermediate model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

open NoNewReals (names mem_names)

/-- Ground coding of the forcing relation on a fixed set of names. -/
theorem forcing_table (Q : ForcingPoset V) (ha : A ∈ V) :
    ∃ T ∈ V, ∀ a ∈ A, ∀ b ∈ A, ∀ q ∈ Q.P,
      ZFSet.pair (ZFSet.pair a b) q ∈ T ↔ ForcesMem Q q a b := by
  let R x q := ∃ a ∈ A, ∃ b ∈ A, x = ZFSet.pair a b ∧ ForcesMem Q q a b
  have h : Definable2 V R := by unfold R; zfdef [definable3_forcesMem Q]
  refine ⟨_, pairSep_mem h (prod_mem ha ha) Q.P_mem, fun a ha' b hb q hq ↦ ?_⟩
  rw [Filling.pair_mem_pairSep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨ha', hb⟩),
    and_iff_right hq]
  refine ⟨?_, fun hf ↦ ⟨_, ha', _, hb, rfl, hf⟩⟩
  rintro ⟨_, -, _, -, he, hh⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hh

omit [TransitiveModel V] [TransitiveModel W] in
/-- Countability survives enlarging the transitive universe. -/
theorem count_later (h : V ⊆ W) (hc : IsCountableIn V A) : IsCountableIn W A := by
  obtain ⟨f, hf, hv⟩ := hc
  exact ⟨_, h hf, hv⟩

variable {P Q : ForcingPoset M.carrier}

/-- Membership on values of all model names is available as a single
relation in the earlier universe. -/
theorem Supports.table (s : Supports P Q θ K) (hg : IsGeneric Q G) :
    ∃ R ∈ (M.extend P (s.cut.generic hg)).carrier, ∀ a ∈ names Q K, ∀ b ∈ names Q K,
      ZFSet.pair a b ∈ R ↔ val G a ∈ val G b := by
  have h := name_set Q s.knows.elem.1
  obtain ⟨T, ht, ht'⟩ := forcing_table Q h
  let U := M.extend P (s.cut.generic hg)
  have hw : M.carrier ⊆ U.carrier := subset_genericExtension _ (s.cut.generic hg).one_mem
  have htU := hw ht
  have hz := residual_mem Q (s.cut.generic hg)
  let R a b := ∃ q ∈ residual P Q (part P G), ZFSet.pair (ZFSet.pair a b) q ∈ T
  have hr : Definable2 U.carrier R := by unfold R; zfdef
  refine ⟨_, pairSep_mem hr (hw h) (hw h), fun a ha b hb ↦ ?_⟩
  rw [Filling.pair_mem_pairSep, and_iff_right ha, and_iff_right hb, s.test hg ha hb]
  exact exists_congr fun q ↦ and_congr_right fun hq ↦ ht' _ ha _ hb _ (ZFSet.mem_sep.mp hq).1

/-- A definable family of subsets indexed by a countable set is countable. -/
theorem sections (ha : A ∈ V) (hc : IsCountableIn V A) (hb : B ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 V R) :
    ∃ Z ∈ V, IsCountableIn V Z ∧
      ∀ z, z ∈ Z ↔ ∃ a ∈ A, z = ZFSet.sep (R a) B := by
  let S (z a : ZFSet.{u}) := ∀ x ∈ B, x ∈ z ↔ R a x
  have hs : Definable2 V S := by unfold S; zfdef [hr]
  let Z := ZFSet.sep (fun z ↦ ∃ a ∈ A, S z a) (powersetIn V B)
  have hz : Z ∈ V := sep_mem_of_definable (by zfdef [hs]) (powersetIn_mem hb)
  have he {z a} (h : z ∈ Z) (h' : S z a) : z = ZFSet.sep (R a) B := by
    ext x
    rw [ZFSet.mem_sep]
    have hu := ((mem_powersetIn hb).mp (ZFSet.mem_sep.mp h).1).2
    exact ⟨fun hx ↦ ⟨hu hx, (h' _ (hu hx)).mp hx⟩, fun ⟨hx, hv⟩ ↦ (h' _ hx).mpr hv⟩
  obtain ⟨f, hf, hfn, hh⟩ := exists_selector_of_definable hz ha hs
    (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
  refine ⟨_, hz, isCountableIn_of_hasInjectionIn hz ha ⟨_, hf, hfn, ?_⟩ hc, fun z ↦ ?_⟩
  · intro x hx y hy a _ hxa hya
    have hv := hh x hx
    have hv' := hh y hy
    rw [apply_eq_of_mem (isFunction_of_isFunc hfn) hxa] at hv
    rw [apply_eq_of_mem (isFunction_of_isFunc hfn) hya] at hv'
    exact (he hx hv).trans (he hy hv').symm
  constructor
  · intro h
    obtain ⟨a, ha', h'⟩ := (ZFSet.mem_sep.mp h).2
    exact ⟨_, ha', he h h'⟩
  rintro ⟨a, ha', rfl⟩
  have hv := trans ha ha'
  exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hb).mpr
    ⟨sep_mem_of_definable (by zfdef [hr]) hb, ZFSet.sep_subset⟩,
    _, ha', fun _ hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩

end TopologyByExample.Forcing.CaptureMixed
