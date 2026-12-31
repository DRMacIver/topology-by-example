/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Matching
public import TopologyByExample.Forcing.HechlerSplitting.Pairing

/-!
# Refining matching codes

Agreement of names need not preserve literal inclusion of the lists of promises. Adjoining
the old names to the translated refinement repairs this without changing its meaning.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

variable {M : CTM.{u}} {D : Code.{u}} {B : Book M} {G H : Set ZFSet.{u}}
  {β α L R a b c d : ZFSet.{u}} {n : ℕ}

variable (ok : D.Ok M.carrier) (ht : β ∈ D.T) (h : Related D B β G H)

include ok in
theorem Covered.empty (h : Covered G H L R) (hL : L ∈ D.X) (he : R = ∅) : L = ∅ := by
  refine (ZFSet.eq_empty _).mpr fun x hx ↦ ?_
  obtain ⟨ζ, -, ν, rfl, -⟩ := ok.name L hL x hx
  obtain ⟨μ, hμ, -⟩ := h ζ ν hx
  exact ZFSet.notMem_empty _ (he ▸ hμ)

include ok h in
theorem Covered.keeps (hl : L ∈ D.X) (hβ : low L β = L) (hα : α ∈ β) (hT : α ∈ D.T)
    (hc : Covered H G L R) (hk : Keeps D G α R n) : Keeps D H α L n := by
  rw [Keeps, ← h.tower α hT hα]
  refine ⟨hk.1, fun ζ ν hx ↦ ?_⟩
  obtain ⟨μ, hμ, he⟩ := hc ζ ν hx
  rw [he, ← h.tower ζ (ok.level _ hl ζ ν hx) (pair_mem_low.mp (hβ.symm ▸ hx)).2]
  exact hk.2 ζ μ hμ

include ok ht h

theorem Match.act (ha : a ∈ aleph1In M.carrier) (hm : Match D β G H a b)
    (hb : Act D H β b) : Act D G β a := by
  obtain ⟨n, hn, hco⟩ := hb
  obtain ⟨hL, hl⟩ := ok.prom β (ok.T_sub ht) _ ha
  refine ⟨n, hm.stem.symm ▸ hn, ?_⟩
  rcases hco with he | ⟨α, hα, hT, hk⟩
  · exact .inl (hm.forth.empty ok hL he)
  exact .inr ⟨α, hα, hT, hm.forth.keeps ok h.symm hL hl hα hT hk⟩

theorem Match.rel (hb : b ∈ aleph1In M.carrier) (hc : c ∈ aleph1In M.carrier)
    (hd : d ∈ aleph1In M.carrier) (hp : Match D β G H a b) (hq : Match D β G H c d)
    (hr : Rel D G β a c) (hs : D.pr β d ⊆ D.pr β b) : Rel D H β b d := by
  intro had
  obtain ⟨⟨k, hk, he, -, hf⟩, ha⟩ := hr (hq.act ok ht h hc had)
  obtain ⟨hL, hl⟩ := ok.prom β (ok.T_sub ht) _ hd
  refine ⟨⟨k, hq.stem ▸ hk, ?_, hs, fun ζ ν hx ↦ ?_⟩, ha.imp
    (hp.symm.act ok ht h.symm hb) (fun ⟨he, hn⟩ ↦ ⟨hq.stem ▸ he, hq.back.empty ok hL hn⟩)⟩
  · rwa [← hp.stem, ← hq.stem]
  obtain ⟨μ, hμ, he⟩ := hq.back ζ ν hx
  rw [← hp.stem, he, ← h.tower ζ (ok.level _ hL ζ ν hx) (pair_mem_low.mp (hl.symm ▸ hx)).2]
  exact hf ζ μ hμ

omit h in
theorem append_promises (ha : a ∈ aleph1In M.carrier) (hc : c ∈ aleph1In M.carrier) :
    ∃ b ∈ aleph1In M.carrier, D.st β b = D.st β a ∧ D.pr β b = D.pr β a ∪ D.pr β c := by
  obtain ⟨hL, hl⟩ := ok.prom β (ok.T_sub ht) _ ha
  obtain ⟨hR, hr⟩ := ok.prom β (ok.T_sub ht) _ hc
  obtain ⟨n, hn⟩ := ok.stem β (ok.T_sub ht) _ ha
  refine ok.surj β (ok.T_sub ht) n _ hn _ (ok.union _ hL _ hR)
    (ZFSet.ext fun x ↦ ⟨fun hx ↦ low_subset hx, fun hx ↦ ?_⟩)
  rcases ZFSet.mem_union.mp hx with hx | hx
  · exact low_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) (hl.symm ▸ hx)
  · exact low_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) (hr.symm ▸ hx)

/-- Agreement of the tower codes gives transport between the two stage orders. -/
theorem Related.transport (full : D.Full M.carrier) (hB : IsTower D B)
    (hG : IsGeneric (B.poset (B.index_lt (ok.T_sub ht))) G)
    (hH : IsGeneric (B.poset (B.index_lt (ok.T_sub ht))) H) :
    Pairing.Transport (aleph1In M.carrier) (B.rel (ok.T_sub ht) G) (B.rel (ok.T_sub ht) H)
      (Match D β G H) := by
  refine ⟨fun _ ha ↦ h.translate ok full ht hG hH ha, ?_⟩
  have h₁ := hB β ht (ok.T_sub ht) G hG
  have h₂ := hB β ht (ok.T_sub ht) H hH
  intro a ha b hb hp c hc d hd hq hr
  have hrel := (h₁ a ha c hc).mp hr
  by_cases had : Act D H β d
  · have hsub := (hrel (hq.act ok ht h hc had)).1.choose_spec.2.2.1
    obtain ⟨e, he, hs, heq⟩ := append_promises (β := β) ok ht hb hd
    have hm : Match D β G H a e := by
      refine ⟨hp.stem.trans hs.symm, fun ζ ν hx ↦ ?_, fun ζ ν hx ↦ ?_⟩
      · obtain ⟨μ, hμ, hv⟩ := hp.forth ζ ν hx
        exact ⟨μ, heq.symm ▸ ZFSet.mem_union.mpr (.inl hμ), hv⟩
      rcases ZFSet.mem_union.mp (heq ▸ hx) with h' | h'
      · exact hp.back ζ ν h'
      obtain ⟨μ, hμ, hv⟩ := hq.back ζ ν h'
      exact ⟨μ, hsub hμ, hv⟩
    exact ⟨e, (h₂ e he b hb).mpr (hm.rel ok ht h he ha hb hp (Rel.refl _ _ _)
      fun _ hx ↦ heq.symm ▸ ZFSet.mem_union.mpr (.inl hx)),
      (h₂ e he d hd).mpr (hm.rel ok ht h he hc hd hq hrel
        fun _ hx ↦ heq.symm ▸ ZFSet.mem_union.mpr (.inr hx)), hm⟩
  exact ⟨b, (h₂ b hb b hb).mpr (Rel.refl _ _ _),
    (h₂ b hb d hd).mpr fun h ↦ (had h).elim, hp⟩

end TopologyByExample.Forcing.MixedTower
