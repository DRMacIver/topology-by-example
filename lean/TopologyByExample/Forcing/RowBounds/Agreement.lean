/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Poset
public import TopologyByExample.Forcing.RowBounds.Completion

/-!
# Agreement on the common indices gives compatibility

If a delay is already present then the two index coordinates
occur in the same table. Agreement puts both numerical entries
in that same table. All remaining delays are free.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

variable {κ e p q : ZFSet.{u}}

/-- Every entry of the union using only the first table's indices and
natural numbers is in the first table. -/
def Agree (p q : ZFSet.{u}) :=
  ∀ ⦃i s r w⦄, cell i s r w ∈ p ∪ q →
    i ∈ supp p ∪ ZFSet.omega → s ∈ supp p ∪ ZFSet.omega → cell i s r w ∈ p

theorem Agree.ready (hp : Body κ e p) (hq : Body κ e q) (h : Agree p q) (h' : Agree q p) :
    Ready κ e (p ∪ q) := by
  intro i hi n hn s hs k hk a ha c hc ht hg hlt hout w hw
  rcases ZFSet.mem_union.mp hw with h₁ | h₂
  · obtain ⟨hpi, hps⟩ := supp_cell h₁
    have ht' := h ht (ZFSet.mem_union.mpr (.inl hpi)) (ZFSet.mem_union.mpr (.inr hn))
    have hg' := h hg (ZFSet.mem_union.mpr (.inl hps)) (ZFSet.mem_union.mpr (.inr hk))
    exact (hp.compare i hi n hn s hs k hk a ha c hc ht' hg' hlt hout).mono
      fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)
  obtain ⟨hqi, hqs⟩ := supp_cell h₂
  have ht' := h' (ZFSet.mem_union.mpr (ZFSet.mem_union.mp ht).symm)
    (ZFSet.mem_union.mpr (.inl hqi)) (ZFSet.mem_union.mpr (.inr hn))
  have hg' := h' (ZFSet.mem_union.mpr (ZFSet.mem_union.mp hg).symm)
    (ZFSet.mem_union.mpr (.inl hqs)) (ZFSet.mem_union.mpr (.inr hk))
  exact (hq.compare i hi n hn s hs k hk a ha c hc ht' hg' hlt hout).mono
    fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)

theorem Agree.single (hp : Body κ e p) (hq : Body κ e q) (h : Agree p q) :
    Single κ (p ∪ q) := by
  have cross {x y r a b : ZFSet.{u}} (ha : cell x y r a ∈ p) (hb : cell x y r b ∈ q) :
      a = b :=
    hp.agree ha (h (ZFSet.mem_union.mpr (.inr hb))
      (ZFSet.mem_union.mpr (.inl (supp_cell ha).1))
      (ZFSet.mem_union.mpr (.inl (supp_cell ha).2)))
  intro i _ s _ r _ a _ b _ h₁ h₂
  rcases ZFSet.mem_union.mp h₁ with ha | ha <;> rcases ZFSet.mem_union.mp h₂ with hb | hb
  · exact hp.agree ha hb
  · exact cross ha hb
  · exact (cross hb ha).symm
  exact hq.agree ha hb

/-- The two tables agree if their restrictions to the common square agree. -/
theorem agree_of_restrict {d : ZFSet.{u}} (hd : supp p ∩ supp q ⊆ d)
    (hn : ZFSet.omega ⊆ d) (he : restrict p (ZFSet.prod d d) = restrict q (ZFSet.prod d d)) :
    Agree p q := by
  intro i s r w h hi hs
  rcases ZFSet.mem_union.mp h with h₁ | h₂
  · exact h₁
  have hd' {z : ZFSet.{u}} (hz : z ∈ supp p ∪ ZFSet.omega) (hq : z ∈ supp q) : z ∈ d :=
    (ZFSet.mem_union.mp hz).elim (fun hp ↦ hd (ZFSet.mem_inter.mpr ⟨hp, hq⟩)) (fun h ↦ hn h)
  have hh := ZFSet.pair_mem_prod.mpr
    ⟨hd' hi (supp_cell h₂).1, hd' hs (supp_cell h₂).2⟩
  have hs' : cell i s r w ∈ restrict q (ZFSet.prod d d) := pair_mem_restrict.mpr ⟨h₂, hh⟩
  rw [← he] at hs'
  exact (pair_mem_restrict.mp hs').1

theorem System.compat {V : Set ZFSet.{u}} [TransitiveModel V] (S : System V)
    (hp : p ∈ S.poset.P) (hq : q ∈ S.poset.P) (h : Agree p q) (h' : Agree q p) :
    S.poset.Compat p q := by
  have h₁ := S.mem_iff.mp hp
  have h₂ := S.mem_iff.mp hq
  have hs : p ∪ q ⊆ entries (aleph2In V) := fun _ hz ↦
    (ZFSet.mem_union.mp hz).elim (fun ha ↦ h₁.sub ha) (fun ha ↦ h₂.sub ha)
  have hf : {z | z ∈ p ∪ q}.Finite :=
    (h₁.finite.union h₂.finite).subset fun _ hz ↦ ZFSet.mem_union.mp hz
  have hd : Delayed (aleph2In V) S.e (p ∪ q) := fun i hi s h' w hw hc ↦
    (ZFSet.mem_union.mp hc).elim (h₁.delayed i hi s h' w hw) (h₂.delayed i hi s h' w hw)
  obtain ⟨d, hd, hu⟩ := (h.ready h₁ h₂ h').complete hs hf (h.single h₁ h₂) hd
  have hdm := S.mem_iff.mpr hd
  exact ⟨d, hdm, S.le_iff.mpr ⟨hdm, hp, fun _ h ↦ hu (ZFSet.mem_union.mpr (.inl h))⟩,
    S.le_iff.mpr ⟨hdm, hq, fun _ h ↦ hu (ZFSet.mem_union.mpr (.inr h))⟩⟩

end TopologyByExample.Forcing.RowBounds

end
