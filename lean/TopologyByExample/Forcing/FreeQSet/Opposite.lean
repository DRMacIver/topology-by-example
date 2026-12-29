/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Limit
public import TopologyByExample.Forcing.FreeQSet.Initial
public import TopologyByExample.Forcing.FreeQSet.Split
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Opposite tails on a high row

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

open Book

variable {hα : B.Index α}

private theorem Setup.zero_mono (h : Setup B R e T A)
    {q p a : ZFSet.{u}} (hle : (B.poset hα).Le q p) (ha : ZFSet.pair ∅ a ∈ p) :
    apply e a ⊆ apply e (apply q ∅) := by
  obtain ⟨hpos, hat, hd, he⟩ := pair_mem_condition hα hle.mem_right ha
  have h₀ := B.index_subset hα hpos
  have hi := B.index_lt h₀
  have hm := restrict_mem_domain hα hi (ZFSet.empty_subset _) hle.mem_left
  have ht := label_mem hα hle.mem_left ∅
  obtain ⟨H, hh, hq⟩ := exists_generic M (B.poset hi) hm
  have hv := ((mem_fsIterLe_iff (B.index_subset hα) (B.index_mem hα)).mp hle).2.2.2
    ∅ hd (h.stages.good _ h₀)
  rw [he] at hv
  have hr : ZFSet.pair (apply q ∅) a ∈ B.rel h₀ H :=
    (fsNameMem_iff_forall_generic M B.mem B.func hi (B.name_mem h₀) hm ht hat).mp hv H hh hq
  rw [h.stages.first _ _ hh] at hr
  exact (h.cohen.le _ ht _ hat).mp hr

/-- At any nonempty prefix each Cohen bit in the second table is read from a
condition of the generic filter. -/
private theorem exists_bit {H : Set ZFSet.{u}}
    (hh : IsGeneric (B.poset hα) H) (hpos : ∅ ∈ α) (hξ : ξ ∈ aleph1In M.carrier)
    {r n : ZFSet.{u}} (hr : ZFSet.IsFunc ZFSet.omega (zfNat 2) r)
    (hx : Reads (decisions M e (zfNat 1)) (genericSet (B.poset hα) H) ξ r)
    (hn : n ∈ ZFSet.omega) :
    ∃ p ∈ H, ∃ a, ZFSet.pair ∅ a ∈ p ∧
      ZFSet.pair (ZFSet.pair (ZFSet.pair (zfNat 1) ξ) n) (apply r n) ∈ apply e a := by
  have hb := apply_mem_codomain hr hn
  have ht := (hx n hn _ hb).mp (pair_apply_mem_of_isFunc hr hn)
  obtain ⟨a, ha, he⟩ := (decisions_iff hh hpos hξ hn hb).mp ht
  obtain ⟨-, p, hp, ha⟩ := mem_coord.mp ha
  exact ⟨p, hp, a, ha, he⟩

/-- Agreement at zero across the cofinal matching tuples forces opposite tails
on the chosen row of the second table. -/
theorem Realises.opposite {G : Bool → Set ZFSet.{u}} {p : Bool → ZFSet.{u}}
    (hg : Realises B e T A K ξ m id hα p G) (h : Setup B R e T A)
    (hpos : ∅ ∈ α) (hξ : ξ ∈ aleph1In M.carrier) {r : Bool → ZFSet.{u}}
    (hr : ∀ i, ZFSet.IsFunc ZFSet.omega (zfNat 2) (r i))
    (hx : ∀ i, Reads (decisions M e (zfNat 1))
      (genericSet (B.poset hα) (G i)) ξ (r i))
    {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hmn : m ∈ n) :
    apply (r false) n ≠ apply (r true) n := by
  choose x hx a ha hv using fun i ↦ exists_bit (hg.generic i) hpos hξ (hr i) (hx i) hn
  obtain ⟨q, -, hq, hal⟩ := hg.cofinal x hx
  have hs i := h.zero_mono (hα := hα) (hq i) (ha i) (hv i)
  have hnm : n ∉ m := fun h ↦ ZFSet.mem_irrefl _
    ((isOrdinal_omega.mem hn).mem_trans h hmn)
  exact mt (hal.sync.colour false true hnm (hs false) (hs true)).mp Bool.false_ne_true

/-- The designated second sequence still splits all infinite subsets of the naturals. -/
theorem Setup.splitting (h : Setup B R e T A) (hpos : ∅ ∈ α)
    {H : Set ZFSet.{u}} (hh : IsGeneric (B.poset hα) H) :
    SplittingNumberEqAleph1In (M.extend _ hh).carrier := by
  have hT := h.cohen.start h.start.mem h.start.sub zfNat_one_mem_two
  have hc := fsIter_hasCCC M B.mem B.func _ hα
  refine splitting_of_rows hT.table hc
    (fun _ hg ↦ hT.exists_family h.stages hα hpos hg) ?_ hh
  intro l hl
  obtain ⟨θ, K, hm, ξ, hξ, hk⟩ := h.frame l hl
  refine ⟨θ, K, hk.toCountableElemModel, hm, ξ, hξ, fun a ha ↦ ?_⟩
  obtain ⟨m, hm, G, hg, -⟩ := (h.strong hα hpos).pair h hk ha
  refine ⟨G false, G true, hg.generic _, hg.generic _, hg.mem _, hg.mem _,
    fun q hq ↦ ⟨hg.agree _ _ q hq, hg.agree _ _ q hq⟩, fun U hu U' hu' ↦
      ⟨m, hm, fun n hn hmn ↦ ?_⟩⟩
  let r : Bool → ZFSet.{u} := fun b ↦ if b then apply U' ξ else apply U ξ
  refine hg.opposite h hpos hξ (r := r) ?_ ?_ hn hmn
  · rintro (_ | _)
    · exact (mem_cantorRealsIn.mp (apply_mem_codomain hu.2.1.1 hξ)).2
    · exact (mem_cantorRealsIn.mp (apply_mem_codomain hu'.2.1.1 hξ)).2
  · rintro (_ | _)
    · exact hu.2.2 _ hξ
    · exact hu'.2.2 _ hξ

end TopologyByExample.Forcing.FreeQSet
