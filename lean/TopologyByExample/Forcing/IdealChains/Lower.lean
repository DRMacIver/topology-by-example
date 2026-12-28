/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Protection

/-!
# A lower bound from the preserved promises

Take the unions of both entries of the conditions. In addition to all the promises of
the run, test each coordinate ideal using its full product over a singleton. This task
has room at every stage. Keeping room for it in the union gives a bound in that ideal
for the whole corresponding section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ K U I L : ZFSet.{u}}

/-- A countable set built as a union of countable submodels containing the order. -/
structure Covered (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u}) : Prop where
  mem : U ∈ V
  countable : IsCountableIn V U
  cover : ∀ p ∈ U, ∃ θ K, Model V θ K ∧ idealConds V ∈ K ∧ K ⊆ U ∧ p ∈ K

theorem covered_of_model (h : Model V θ K) (hP : idealConds V ∈ K) : Covered V K :=
  ⟨h.elem.1, h.elem.2.1, fun _ hp ↦ ⟨_, K, h, hP, fun _ hx ↦ hx, hp⟩⟩

theorem Covered.subset {x S : ZFSet.{u}} (h : Covered V U)
    (hp : ZFSet.pair x S ∈ idealConds V) (hpU : ZFSet.pair x S ∈ U) :
    x ⊆ U ∧ S ⊆ U := by
  obtain ⟨θ, K, hK, -, hs, hpK⟩ := h.cover _ hpU
  obtain ⟨⟨-, -, hx⟩, ⟨-, -, hS⟩, -⟩ := mem_idealConds.mp hp
  exact ⟨fun _ h ↦ hs (hK.countable_subset (hK.unpair hpK).1 hx h),
    fun _ h ↦ hs (hK.countable_subset (hK.unpair hpK).2 hS h)⟩

private theorem test (h : Covered V U) (hI : I ∈ goods V) (hIU : I ∈ U) :
    ZFSet.pair {I} (prodIdeal V {I}) ∈ U ∧
      ZFSet.pair {I} (prodIdeal V {I}) ∈ promises V ∧
      (∀ x S, ZFSet.pair x S ∈ idealConds V → Holds V x {I} (prodIdeal V {I})) ∧
      ∀ x, Holds V x {I} (prodIdeal V {I}) → Fits V x I := by
  have hs : ({I} : ZFSet.{u}) ⊆ goods V := fun J hJ ↦ ZFSet.mem_singleton.mp hJ ▸ hI
  have hf : Set.Finite {J | J ∈ ({I} : ZFSet.{u})} := by simp
  have hF := mem_of_finite hs hf
  have hJ := directed_of_goods hs hf
  obtain ⟨θ, K, hK, hP, hKU, hIK⟩ := h.cover _ hIU
  have hFK := hK.finite_mem hP hf (fun J hJ ↦ ZFSet.mem_singleton.mp hJ ▸ hIK)
  refine ⟨hKU (hK.pair hFK (model_prodIdeal_mem hK hP hs hf hFK)),
    pair_mem_promises.mpr ⟨⟨hs, hf⟩, hJ.mem, fun _ hz ↦ ctbl_of_product hs hF hz⟩,
    fun x S hp z hz ↦ ?_, fun x hh ↦ ?_⟩
  · obtain ⟨⟨hx, -, hxc⟩, -, hfit, -⟩ := mem_idealConds.mp hp
    have hx' := inter_mem_prodIdeal hF hx hxc fun I hI ↦ hfit I (hs hI)
    exact ⟨_, hJ.union _ hx' _ hz, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      .of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  · obtain ⟨z, hz, hsub, -⟩ := hh _ hJ.empty_mem
    obtain ⟨s, hs, h⟩ := ((mem_prodIdeal hF).mp hz).2 _ (ZFSet.mem_singleton.mpr rfl)
    exact ⟨_, hs, fun a ha hx ↦ h a ha (hsub (ZFSet.mem_inter.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ha⟩⟩))⟩

/-- Lower bound criterion for a sequence of conditions in a covered set. -/
theorem exists_lower {x S : ℕ → ZFSet.{u}} (hU : Covered V U) (hL : L ∈ V)
    (hl : ∀ p, p ∈ L ↔ ∃ n, p = ZFSet.pair (x n) (S n))
    (hc : ∀ n, ZFSet.pair (x n) (S n) ∈ idealConds V)
    (hu : ∀ n, ZFSet.pair (x n) (S n) ∈ U)
    (hs : ∀ n, S n ⊆ S (n + 1))
    (hk : ∀ F Y, ZFSet.pair F Y ∈ U → ZFSet.pair F Y ∈ promises V →
      ∀ a, (∀ n ≥ a, Holds V (x n) F Y) →
      ∃ n B, Protects V U F Y (x n) B ∧ ∀ m, ∀ z ∈ x m, z ∈ B → z ∈ x n) :
    ∃ X Z, ZFSet.pair X Z ∈ idealConds V ∧ X ⊆ U ∧
      (∀ n, CondLe (ZFSet.pair X Z) (ZFSet.pair (x n) (S n))) ∧
      ∀ z ∈ X, ∃ n, z ∈ x n := by
  let X := ZFSet.sUnion (dom L)
  let Z := ZFSet.sUnion (ran L)
  have hX : X ∈ V := sUnion_mem (dom_mem hL)
  have hZ : Z ∈ V := sUnion_mem (ran_mem hL)
  have hx {z} : z ∈ X ↔ ∃ n, z ∈ x n := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨x', h, hz⟩
      obtain ⟨S', hp⟩ := mem_dom.mp h
      obtain ⟨n, he⟩ := (hl _).mp hp
      exact ⟨n, (ZFSet.pair_inj.mp he).1 ▸ hz⟩
    · exact fun ⟨n, hz⟩ ↦ ⟨_, mem_dom.mpr ⟨_, (hl _).mpr ⟨n, rfl⟩⟩, hz⟩
  have hz {d} : d ∈ Z ↔ ∃ n, d ∈ S n := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨S', h, hd⟩
      obtain ⟨x', hp⟩ := mem_ran.mp h
      obtain ⟨n, he⟩ := (hl _).mp hp
      exact ⟨n, (ZFSet.pair_inj.mp he).2 ▸ hd⟩
    · exact fun ⟨n, hd⟩ ↦ ⟨_, mem_ran.mpr ⟨_, (hl _).mpr ⟨n, rfl⟩⟩, hd⟩
  have hxU : X ⊆ U := by
    intro z h
    obtain ⟨n, hn⟩ := hx.mp h
    exact (hU.subset (hc n) (hu n)).1 hn
  have hzU : Z ⊆ U := by
    intro d h
    obtain ⟨n, hn⟩ := hz.mp h
    exact (hU.subset (hc n) (hu n)).2 hn
  have hh (F Y) (hd : ZFSet.pair F Y ∈ U) (hp : ZFSet.pair F Y ∈ promises V)
      (a) (ha : ∀ n ≥ a, Holds V (x n) F Y) : Holds V X F Y := by
    obtain ⟨n, B, hb, hm⟩ := hk F Y hd hp a ha
    refine holds_of_protects hb hp hxU fun z h ↦ ?_
    obtain ⟨m, h⟩ := hx.mp h
    exact hm _ _ h
  have h n := mem_idealConds.mp (hc n)
  refine ⟨X, Z, mem_idealConds.mpr ⟨⟨hX, ?_, isCountableIn_of_subset hX hU.mem hxU hU.countable⟩,
    ⟨hZ, ?_, isCountableIn_of_subset hZ hU.mem hzU hU.countable⟩, ?_, ?_⟩, hxU, fun n ↦
    condLe_pair.mpr ⟨fun _ h ↦ hx.mpr ⟨n, h⟩, fun _ h ↦ hz.mpr ⟨n, h⟩⟩, fun _ h ↦ hx.mp h⟩
  · intro z h'
    obtain ⟨n, hn⟩ := hx.mp h'
    exact (h n).1.2.1 hn
  · intro d h'
    obtain ⟨n, hn⟩ := hz.mp h'
    exact (h n).2.1.2.1 hn
  · intro I hI
    by_cases hIU : I ∈ U
    · obtain ⟨hd, hp, hall, hf⟩ := test hU hI hIU
      exact hf _ (hh _ _ hd hp 0 fun n _ ↦ hall _ _ (hc n))
    refine ⟨_, (mem_goods.mp hI).1.empty_mem, fun a ha h ↦ ?_⟩
    obtain ⟨θ, K, hK, -, hKU, hIK⟩ := hU.cover _ (hxU h)
    exact (hIU (hKU (hK.unpair hIK).1)).elim
  · intro F Y hd
    obtain ⟨a, ha⟩ := hz.mp hd
    refine hh F Y (hzU hd) ((h a).2.1.2.1 ha) a fun n hn ↦ (h n).2.2.2 _ _ ?_
    induction n, hn using Nat.le_induction with
    | base => exact ha
    | succ n _ ih => exact hs n ih

end TopologyByExample.Forcing.RandomTrees.IdealChains
