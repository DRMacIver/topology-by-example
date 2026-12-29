/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.PowerBounds
import TopologyByExample.Forcing.CompactnessFails.Bit
import TopologyByExample.Forcing.Iteration.Listing
import all TopologyByExample.Forcing.MixedIteration.Rule

/-!
# Scheduling ground requests and product stages

At each successor repeat three entries from a cofinal list. These are a
position in the product schedule, a constant name and a reference to a
labelling. A zero reference reserves a stage for the product schedule.
The other references allow us to request any countable ground set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitDow

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Z F g g' : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "κ" => aleph2In V

private noncomputable def names (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep (fun F ↦ ∀ z ∈ ZFSet.prod (aleph1In V) (aleph1In V),
    ∀ p ∈ apply F z, ∅ ∈ apply F z) (fsNicePreorders V)

private theorem names_mem : names V ∈ V := by
  have hw := prod_mem (aleph1In_mem (M := V)) aleph1In_mem
  exact sep_mem_of_definable (by zfdef) fsNicePreorders_mem

private theorem of_relation (hz : Z ∈ V) (hs : Z ⊆ ZFSet.prod W W) :
    ∃ F ∈ names V, ∀ g, ∅ ∈ g → fsEvalRel V F g = Z := by
  obtain ⟨F, hf, he⟩ := CompactnessFails.exists_constant_name hz hs
  refine ⟨F, ZFSet.mem_sep.mpr ⟨hf, fun z h p hp ↦ ?_⟩, he⟩
  have ht : z ∈ fsEvalRel V F (insert p {∅}) :=
    ZFSet.mem_sep.mpr ⟨h, p, hp, ZFSet.mem_insert _ _⟩
  rw [he _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)),
    ← he {∅} (ZFSet.mem_singleton.mpr rfl)] at ht
  obtain ⟨-, q, hq, hq'⟩ := ZFSet.mem_sep.mp ht
  exact ZFSet.mem_singleton.mp hq' ▸ hq

private theorem constant (hf : F ∈ names V) (hg : ∅ ∈ g) (hg' : ∅ ∈ g') :
    fsEvalRel V F g = fsEvalRel V F g' := by
  ext z
  simp only [fsEvalRel, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ⟨?_, ?_⟩
  · rintro ⟨p, hp, -⟩
    exact ⟨_, (ZFSet.mem_sep.mp hf).2 z hz p hp, hg'⟩
  rintro ⟨p, hp, -⟩
  exact ⟨_, (ZFSet.mem_sep.mp hf).2 z hz p hp, hg⟩

/-- Repetition at successor stages with constant requests. -/
structure Slots (V : Set ZFSet.{u}) [TransitiveModel V] (m r raw : ZFSet.{u}) : Prop where
  tag_mem : m ∈ V
  index_mem : r ∈ V
  raw_mem : raw ∈ V
  zero : apply m ∅ = ∅
  index : ZFSet.IsFunc (aleph2In V) (aleph2In V) r
  func : ZFSet.IsFunc (aleph2In V) (fsNicePreorders V) raw
  same : ∀ d ∈ aleph2In V, ∀ g, ∅ ∈ g → ∀ h, ∅ ∈ h →
    fsEvalRel V (apply raw d) g = fsEvalRel V (apply raw d) h
  late : ∀ Z ∈ V, Z ⊆ ZFSet.prod (aleph1In V) (aleph1In V) →
    ∀ ξ ∈ aleph2In V, ∀ δ ∈ aleph2In V, ∀ a ∈ aleph2In V,
      ∃ d ∈ aleph2In V, a ∈ d ∧ ¬ IsLimitOrdinal d ∧ apply r d = ξ ∧ apply m d = δ ∧
        ∀ g, ∅ ∈ g → fsEvalRel V (apply raw d) g = Z

theorem exists_slots (hg : GCHIn V) : ∃ m r raw, Slots V m r raw := by
  have hκ := aleph2In_mem (M := V)
  have h₀ := omega_subset_alephNatIn (M := V) 2 ZFSet.omega_zero
  have hn := names_mem (V := V)
  have hi := hasInjectionIn_trans hn fsNicePreorders_mem hκ
    (hasInjectionIn_of_subset hn ZFSet.sep_subset) (hasInjectionIn_fsNicePreorders_aleph2_of_gch hg)
  have hx := prod_mem hκ hn
  obtain ⟨F, hF, -⟩ := of_relation (empty_mem V) (ZFSet.empty_subset _)
  have hi' := hasInjectionIn_prod_of_bounds hκ isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    hκ hn (hasInjectionIn_refl hκ) hi
  obtain ⟨a, ha, t, ht, haf, htf, hh⟩ := exists_tagged_listing hx
    (ZFSet.pair_mem_prod.mpr ⟨h₀, hF⟩) hi' hκ h₀ (hasInjectionIn_refl hκ)
  obtain ⟨z, hz, hzf, hz0⟩ := exists_selector_of_definable hκ hκ
    (P := fun _ x ↦ x = ∅) (by zfdef) fun _ _ ↦ ⟨_, h₀, rfl⟩
  obtain ⟨m, hm, -, hmt, hmz⟩ := Book.exists_shifted_listing hκ ht htf hz hzf
  obtain ⟨s, hs, hsf, hsa, -⟩ := Book.exists_shifted_listing hx ha haf ha haf
  have pair (d) (hd : d ∈ κ) : ∃ i ∈ κ, ∃ f ∈ names V, apply s d = ZFSet.pair i f :=
    ZFSet.mem_prod.mp (apply_mem_codomain hsf hd)
  obtain ⟨r, hr, hrf, hri⟩ := exists_selector_of_definable hκ hκ
    (P := fun d i ↦ ∃ f ∈ names V, apply s d = ZFSet.pair i f)
    (by zfdef) pair
  obtain ⟨u, hu, huf, huf'⟩ := exists_selector_of_definable hκ hn
    (P := fun d f ↦ ∃ i ∈ κ, apply s d = ZFSet.pair i f)
    (by zfdef) fun d hd ↦ by
      obtain ⟨i, hi, f, hf, he⟩ := pair d hd
      exact ⟨f, hf, i, hi, he⟩
  refine ⟨m, r, u, hm, hr, hu, (hmz _ h₀ (fun y hy ↦ (ZFSet.notMem_empty _ hy).elim)).trans
    (hz0 _ h₀), hrf, isFunc_mono huf ZFSet.sep_subset,
    fun d hd _ hg _ hg' ↦ constant (apply_mem_codomain huf hd) hg hg',
    fun Z hz hs ξ hξ δ hδ b hb ↦ ?_⟩
  obtain ⟨f, hf, he⟩ := of_relation hz hs
  obtain ⟨x, hx, hbx, hax, htx⟩ := hh _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hf⟩) _ hδ b hb
  have hd := isLimitOrdinal_aleph2In.2.2 x hx
  have eq := (hsa x hd).trans hax
  obtain ⟨_, -, he₁⟩ := hri _ hd
  obtain ⟨_, -, he₂⟩ := huf' _ hd
  refine ⟨_, hd, ZFSet.mem_insert_of_mem _ hbx, fun h ↦
    ZFSet.mem_irrefl _ (h.2.2 x (ZFSet.mem_insert _ _)), (ZFSet.pair_inj.mp
      (he₁.symm.trans eq)).1, (hmt x hd).trans htx, ?_⟩
  rw [(ZFSet.pair_inj.mp (he₂.symm.trans eq)).2]
  exact he

end TopologyByExample.Forcing.OrbitDow
