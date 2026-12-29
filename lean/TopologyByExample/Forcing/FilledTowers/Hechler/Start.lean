/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Transport
import TopologyByExample.Forcing.TowerAutomorphisms.Chain
import TopologyByExample.Forcing.FilledTowers.Chain
import TopologyByExample.Forcing.FilledTowers.Good
import TopologyByExample.Forcing.FilledTowers.Order

/-!
# Prescribing the same normal condition in two filters

The meanings of the promises of a normal condition can differ between the two filters. The
largest earlier tower stage in its domain witnesses coherence on both sides. Thus we may
adjoin the translated promises from the other side without lengthening the stem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

variable {M : CTM.{u}} {D : Code.{u}} {B : Book M} {G H : Set ZFSet.{u}}
  {β α L p a b : ZFSet.{u}} {n : ℕ}

section

variable (ok : D.Ok M.carrier) (ht : β ∈ D.T) (h : Related D B β G H) (hB : IsTower D B)
  (hG : IsGeneric (B.poset (B.index_lt (ok.T_sub ht))) G)
  (hH : IsGeneric (B.poset (B.index_lt (ok.T_sub ht))) H)
  (hp : p ∈ fsDomain M.carrier (insert β β)) (hn : NormalAt D n L p)
  (hd : β ∈ dom p) (hg : restrict p β ∈ G) (hh : restrict p β ∈ H)

include ok ht hB hG hp hn hd hg in
private theorem keeps_of_largest (hα : α ∈ dom p) (hαβ : α ∈ β) (hT : α ∈ D.T)
    (hm : ∀ ζ ∈ dom p, ζ ∈ β → ζ ∈ D.T → ζ ∈ α ∨ ζ = α) :
    Keeps D G α (D.pr β (apply p β)) n := by
  have hi := B.index_lt (ok.T_sub ht)
  have hr := hn.restrict (cond_spec (B.index_succ (ok.T_sub ht)) hp).1
    (B.index_ordinal hi).isTransitive (ok.low _ hn.mem _ hi)
  have hα' : α ∈ dom (restrict p β) := by
    rw [dom_restrict, ZFSet.mem_inter]
    exact ⟨hα, hαβ⟩
  rw [hn.prom β hd ht]
  refine ⟨hr.cut_tow hg hα' hT, fun ζ ν hx ↦ ?_⟩
  have hx' := pair_mem_low.mp hx
  exact hr.follows ok hB hi (fun _ _ ht ↦ good ok hB ht) hG hg hα' hT hx
    (hm ζ (hn.level ζ ν hx'.1) hx'.2 (ok.level L hn.mem ζ ν hx'.1))

include ok ht h hB hG hH hp hn hd hg hh

private theorem act_of_union (ha : a ∈ aleph1In M.carrier) (hm : Match D β G H a (apply p β))
    (hs : D.st β b = D.st β (apply p β))
    (he : D.pr β b = D.pr β (apply p β) ∪ D.pr β a) :
    Rel D G β b (apply p β) := by
  have hc : Coh D G β (D.pr β b) n := by
    rw [he]
    obtain ⟨hL, hl⟩ := ok.prom β (ok.T_sub ht) a ha
    by_cases h0 : D.pr β (apply p β) = ∅
    · rw [hm.forth.empty ok hL h0, h0]
      exact .inl (ZFSet.ext fun x ↦ by simp [ZFSet.mem_union])
    obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty _).resolve_left h0
    rw [hn.prom β hd ht] at hx
    obtain ⟨ζ, -, ν, rfl, -⟩ := ok.name L hn.mem x (low_subset hx)
    have hx := pair_mem_low.mp hx
    obtain ⟨α, ⟨hα, hαβ, hT⟩, hmax⟩ := exists_max (S := {γ | γ ∈ dom p ∧ γ ∈ β ∧ γ ∈ D.T})
      ((cond_spec (B.index_succ (ok.T_sub ht)) hp).2.1.subset fun _ h ↦ h.1)
      ⟨ζ, hn.level ζ ν hx.1, hx.2, ok.level L hn.mem ζ ν hx.1⟩
      fun _ h ↦ (B.index_ordinal (B.index_lt (ok.T_sub ht))).mem h.2.1
    have hm' := fun ζ h1 h2 h3 ↦ hmax ζ ⟨h1, h2, h3⟩
    have hx := keeps_of_largest ok ht hB hG hp hn hd hg hα hαβ hT hm'
    have hy := keeps_of_largest ok ht hB hH hp hn hd hh hα hαβ hT hm'
    have hz := hm.forth.keeps ok h.symm hL hl hαβ hT hy
    exact .inr ⟨α, hαβ, hT, hx.1, fun ζ ν h ↦ (ZFSet.mem_union.mp h).elim
      (hx.2 ζ ν) (hz.2 ζ ν)⟩
  intro hact
  obtain ⟨⟨k, hk, -, -, hf⟩, -⟩ := Rel.refl G β _ hact
  refine ⟨⟨k, hk, ?_, fun _ h ↦ he.symm ▸ ZFSet.mem_union.mpr (.inl h), ?_⟩,
    .inl ⟨n, hs.symm ▸ hn.stem β hd ht, hc⟩⟩
  · rw [hs]
    exact fun _ _ h ↦ h
  · rwa [hs]

omit ok ht h hB hG hH hp hn hd hg hh in
private theorem Covered.combine {P Q P' Q' : ZFSet.{u}} (h : Covered G H P Q')
    (h' : Covered G H P' Q) : Covered G H (P ∪ P') (Q ∪ Q') := by
  intro ζ ν hx
  rcases ZFSet.mem_union.mp hx with hx | hx
  · obtain ⟨μ, hμ, he⟩ := h ζ ν hx
    exact ⟨μ, ZFSet.mem_union.mpr (.inr hμ), he⟩
  obtain ⟨μ, hμ, he⟩ := h' ζ ν hx
  exact ⟨μ, ZFSet.mem_union.mpr (.inl hμ), he⟩

/-- A common normal condition admits matching refinements at the new tower coordinate. -/
theorem Related.start (full : D.Full M.carrier) :
    ∃ i j, ZFSet.pair i (apply p β) ∈ B.rel (ok.T_sub ht) G ∧
      ZFSet.pair j (apply p β) ∈ B.rel (ok.T_sub ht) H ∧ Match D β G H i j := by
  have hv := ((cond_spec (B.index_succ (ok.T_sub ht)) hp).2.2.2 β hd).1
  obtain ⟨a, ha, hma⟩ := h.symm.translate ok full ht hH hG hv
  obtain ⟨b, hb, hmb⟩ := h.translate ok full ht hG hH hv
  obtain ⟨i, hi, hsi, hei⟩ := append_promises ok ht hv ha
  obtain ⟨j, hj, hsj, hej⟩ := append_promises ok ht hv hb
  refine ⟨i, j, (hB β ht _ _ hG i hi _ hv).mpr
    (act_of_union ok ht h hB hG hH hp hn hd hg hh ha hma.symm hsi hei),
    (hB β ht _ _ hH j hj _ hv).mpr
      (act_of_union ok ht h.symm hB hH hG hp hn hd hh hg hb hmb.symm hsj hej),
    hsi.trans hsj.symm, ?_, ?_⟩
  · rw [hei, hej]
    exact hmb.forth.combine hma.back
  rw [hej, hei]
  exact hma.forth.combine hmb.back

end

variable (ok : D.Ok M.carrier) (ht : β ∈ D.T) (hB : IsTower D B)
  (hi : B.Index α) (hβ : β ∈ α) (hg : IsGeneric (B.poset hi) G)
  (hh : IsGeneric (B.poset hi) H)

include ok ht hB hβ hg

/-- Each permutation is the union of the active stems in its coordinate filter. -/
theorem tow_iff_coord {i j : ℕ} :
    tow D G β i j ↔ ∃ a ∈ B.coord G β, Act D (B.res G β) β a ∧ D.st β a i j := by
  have hT := ok.T_sub ht
  have ha := agree_res hi ok hg (B.index_lt hT) (B.subset_of_mem hi hβ) (ok.closed β ht)
  have hgood : ∀ γ ∈ α, γ ∈ D.T → B.Good γ := fun _ _ h ↦ good ok hB h
  constructor
  · rintro ⟨p, hp, ⟨n, L, hn⟩, hd, he⟩
    obtain ⟨hf, -, -, h⟩ := cond_spec hi (hg.subset hp)
    obtain ⟨hm, hl⟩ := ok.prom β hT _ (h β hd).1
    exact ⟨_, Book.mem_coord.mpr ⟨(h β hd).1, p, hp, pair_apply_mem hf hd⟩,
      ha.symm.act hm hl (hn.act ok hB hi hgood hg hp hd ht), he⟩
  rintro ⟨a, h, hac, he⟩
  obtain ⟨hv, p, hp, hx⟩ := Book.mem_coord.mp h
  have hd := mem_dom.mpr ⟨a, hx⟩
  obtain ⟨q, hq, hqp, n, -, L, hn⟩ := exists_normal_mem ok hB hi hg hp 0
  obtain ⟨hm, hl⟩ := ok.prom β hT _ hv
  have hr := rel_of_le hi ok hB hg hgood hqp hq hd ht
  rw [apply_eq_of_mem (cond_spec hi (hg.subset hp)).1 hx] at hr
  obtain ⟨k, -, he', -, -⟩ := (hr (ha.act hm hl hac)).1
  exact hn.sub_tow hq (dom_of_le hi hqp hd) _ _ (he' i j he)

include hh in
/-- Matching coordinate filters produce the same tower permutation. -/
theorem Related.tow_eq (full : D.Full M.carrier)
    (h : Related D B β (B.res G β) (B.res H β))
    (hc : ∀ a ∈ aleph1In M.carrier, ∀ b ∈ aleph1In M.carrier,
      Match D β (B.res G β) (B.res H β) a b → (a ∈ B.coord G β ↔ b ∈ B.coord H β)) :
    tow D G β = tow D H β := by
  have hG := Book.res_generic hi (B.index_lt (ok.T_sub ht)) (B.subset_of_mem hi hβ) hg
  have hH := Book.res_generic hi (B.index_lt (ok.T_sub ht)) (B.subset_of_mem hi hβ) hh
  funext i j
  apply propext
  rw [tow_iff_coord ok ht hB hi hβ hg, tow_iff_coord ok ht hB hi hβ hh]
  constructor
  · rintro ⟨a, ha, ha', he⟩
    have hv := (Book.mem_coord.mp ha).1
    obtain ⟨b, hb, hm⟩ := h.translate ok full ht hG hH hv
    exact ⟨b, (hc a hv b hb hm).mp ha, hm.symm.act ok ht h.symm hb ha', hm.stem ▸ he⟩
  rintro ⟨b, hb, hb', he⟩
  have hv := (Book.mem_coord.mp hb).1
  obtain ⟨a, ha, hm⟩ := h.symm.translate ok full ht hH hG hv
  exact ⟨a, (hc a ha b hv hm.symm).mpr hb, hm.symm.act ok ht h ha hb', hm.stem ▸ he⟩

end TopologyByExample.Forcing.MixedTower
