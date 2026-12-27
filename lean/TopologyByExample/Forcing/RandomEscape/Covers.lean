/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.BoundingStep
public import TopologyByExample.Forcing.RandomEscape.Order
public import TopologyByExample.Forcing.Square.Poset

/-!
# Transporting finite covers across an earlier change of bits

At a later stage the corresponding effective trees agree on every string.
Thus the same finite injections witness the cover after translating the
conditions and choosing matching labels for their trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomEscape.Change

open TransitiveModel CohenSymmetry

variable {M : CTM.{u}} {β x y u u' w w' s S T U m K : ZFSet.{u}}

private theorem finite_image {A : ZFSet.{u}} (hs : IsFiniteIn M.carrier S) (ha : A ∈ M.carrier)
    {f : ZFSet.{u} → ZFSet.{u}} (hf : ∀ x ∈ S, f x ∈ A) :
    ∃ V ∈ b3FinSubsetsIn M.carrier A, ∀ y, y ∈ V ↔ ∃ x ∈ S, f x = y := by
  obtain ⟨V, hV, hv, he⟩ := realise_finite ((finite_out hs).image f) (M := M.carrier) (by
    rintro _ ⟨x, hx, rfl⟩
    exact trans ha (hf x hx))
  refine ⟨V, (mem_b3FinSubsetsIn ha).mpr ⟨hV, ?_, hv⟩, he⟩
  intro y hy
  obtain ⟨x, hx, rfl⟩ := (he y).mp hy
  exact hf x hx

variable {c : Change M}

private theorem eff_mem (hβ : β ∈ aleph2In M.carrier) (hd : c.atStage ∈ β)
    (hu : u ∈ fsDomain M.carrier β) (hl : c.Links u u')
    (hx : x ∈ aleph1In M.carrier) (hy : y ∈ aleph1In M.carrier)
    (ht : c.Twin β x y) (hs : s ∈ rndBinSeqs)
    (h : fsRndEffMem M.carrier β (fsIterLe M.carrier c.book (aleph2In M.carrier))
      (apply c.e β) u x s) :
    fsRndEffMem M.carrier β (fsIterLe M.carrier c.book (aleph2In M.carrier))
      (apply c.e β) u' y s := by
  have ha : Stage M β := ZFSet.mem_insert_of_mem _ hβ
  have hu' := hl.stage ha hu
  have he := (c.stage β hβ).2.2.1
  have h := (fsRndEffMem_iff_forall_generic M c.book_mem c.func hβ he hu hx hs).mp
    ((fsRndEffMem_le2_iff ha.sub ha.mem hu).mp h)
  apply (fsRndEffMem_le2_iff ha.sub ha.mem hu').mpr
  apply (fsRndEffMem_iff_forall_generic M c.book_mem c.func hβ he hu' hy hs).mpr
  intro G hg hug
  obtain ⟨H, hh, hc⟩ := (c.order ha).generic ha hg
  apply (ht.symm.eff hβ hy hx hg hh hc hs).mpr
  have hne : β ≠ c.atStage := fun e ↦ ZFSet.mem_irrefl β (e.symm ▸ hd)
  rw [twist, ite_eq_right hne]
  exact h H hh ((hc u' hu' u hu hl.symm).mp hug)

variable (c)

/-- Each matching label at a later stage witnesses the same target strings of a
cylinder injection. Hence the matching union also covers the cylinder. -/
theorem union_covers (hβ : β ∈ aleph2In M.carrier) (hd : c.atStage ∈ β)
    (hl : c.Links w w') (hS : S ⊆ aleph1In M.carrier)
    (ht : ∀ x ∈ S, ∃ y ∈ T, y ∈ aleph1In M.carrier ∧ c.Twin β x y)
    (h : fsRndUnionCovers M.carrier β (fsIterLe M.carrier c.book (aleph2In M.carrier))
      c.e w s S) :
    fsRndUnionCovers M.carrier β (fsIterLe M.carrier c.book (aleph2In M.carrier))
      c.e w' s T := by
  have ha : Stage M β := ZFSet.mem_insert_of_mem _ hβ
  intro L hL hdom q' hq' hq'w'
  obtain ⟨q, hq, lq⟩ := c.total ha q' hq'
  obtain ⟨u, hu, huq, f, hf, hinj, hmem⟩ := h L hL hdom q hq (c.le lq hl.symm hq'w')
  obtain ⟨u', hu', lu⟩ := c.total ha u hu
  refine ⟨u', hu', c.le lu lq.symm huq, f, hf, hinj, ?_⟩
  intro z hz
  obtain ⟨a, ha, j, hj, t, ht', he, x, hx, heff⟩ := hmem z hz
  obtain ⟨y, hy, hy', hxy⟩ := ht x hx
  exact ⟨a, ha, j, hj, t, ht', he, y, hy, eff_mem hβ hd hu lu (hS hx) hy' hxy ht' heff⟩

private theorem translate_entry {r r' : ZFSet.{u}} (hr : c.Links r r')
    (h : ZFSet.pair β x ∈ r ∨ (x = ∅ ∧ β ∉ dom r)) :
    ∃ y ∈ aleph1In M.carrier, c.Twin β x y ∧
      (ZFSet.pair β y ∈ r' ∨ (y = ∅ ∧ β ∉ dom r')) := by
  rcases h with hx | ⟨rfl, hn⟩
  · obtain ⟨y, hy, _⟩ := hr.entry hx
    have hs := ((mem_fsDomain aleph2In_mem).mp hr.symm.left).2.1
    exact ⟨y, (ZFSet.pair_mem_prod.mp (hs hy)).2, hr.twin hx hy, .inl hy⟩
  exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, c.twin_zero β,
    .inr ⟨rfl, by rwa [← hr.dom_eq]⟩⟩

/-- If the answers to a fixed input are invariant under an earlier change of
bits, every finite cover bound remains valid at each matching condition. -/
theorem succ_covers (hβ : β ∈ aleph2In M.carrier) (hd : c.atStage ∈ β)
    (hl : c.Links w w')
    (hinv : ∀ k ∈ ZFSet.omega, ∀ r ∈ fsDomain M.carrier (insert β β), ∀ r',
      c.Links r r' → ZFSet.pair (ZFSet.pair m k) r ∈ U → ZFSet.pair (ZFSet.pair m k) r' ∈ U)
    (hK : K ∈ ZFSet.omega)
    (h : fsRndSuccCoversAt M.carrier (fsIterLe M.carrier c.book (aleph2In M.carrier))
      c.e β U s m K w) :
    fsRndSuccCoversAt M.carrier (fsIterLe M.carrier c.book (aleph2In M.carrier))
      c.e β U s m K w' := by
  have ha : Stage M β := ZFSet.mem_insert_of_mem _ hβ
  have hb : Stage M (insert β β) := ZFSet.mem_insert_of_mem _ (zfSucc_mem_aleph2In hβ)
  obtain ⟨F, hF, S, hS, hfrom, hcov⟩ := h
  have hU : U ∈ M.carrier := by
    by_contra hu
    have hf := (ZFSet.mem_sep.mp hF).1
    rw [powersetIn, dite_eq_right hu] at hf
    exact ZFSet.notMem_empty _ hf
  have hFU := ((mem_b3FinSubsetsIn hU).mp hF).2.1
  obtain ⟨_, hsub, hfin⟩ := (mem_b3FinSubsetsIn aleph1In_mem).mp hS
  have pick (x) (hx : x ∈ S) : ∃ y t, y ∈ aleph1In M.carrier ∧ t ∈ U ∧ c.Twin β x y ∧
      ∃ k ∈ K, ∃ r ∈ fsDomain M.carrier (insert β β), t = ZFSet.pair (ZFSet.pair m k) r ∧
        ZFSet.pair w' (restrict r β) ∈ fsIterLe M.carrier c.book (aleph2In M.carrier) ∧
        (ZFSet.pair β y ∈ r ∨ (y = ∅ ∧ β ∉ dom r)) := by
    obtain ⟨k, hk, r, hr, hm, hwr, he⟩ := hfrom x hx
    obtain ⟨r', hr', lr⟩ := c.total hb r hr
    obtain ⟨y, hy, ht, he'⟩ := c.translate_entry lr he
    have hm' := hinv k (isOrdinal_omega.isTransitive _ hK hk) r hr r' lr (hFU hm)
    exact ⟨y, _, hy, hm', ht, k, hk, r', hr', rfl, c.le hl (lr.restrict_to ha) hwr, he'⟩
  choose! g f hg hf ht hp using pick
  obtain ⟨T, hT, hTe⟩ := finite_image hfin aleph1In_mem hg
  obtain ⟨E, hE, hEe⟩ := finite_image hfin hU hf
  refine ⟨E, hE, T, hT, ?_, c.union_covers hβ hd hl hsub ?_ hcov⟩
  · intro y hy
    obtain ⟨x, hx, rfl⟩ := (hTe y).mp hy
    obtain ⟨k, hk, r, hr, he, hrest⟩ := hp x hx
    exact ⟨k, hk, r, hr, (hEe _).mpr ⟨x, hx, he⟩, hrest⟩
  · exact fun x hx ↦ ⟨_, (hTe _).mpr ⟨x, hx, rfl⟩, hg x hx, ht x hx⟩

end TopologyByExample.Forcing.RandomEscape.Change
