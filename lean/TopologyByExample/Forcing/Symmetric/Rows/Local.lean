/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Separate
public import TopologyByExample.Forcing.Symmetric.Reading

/-!
# Local support of members of an enumerated set

If a function with support a returns an enumerable set at a ground
argument, every member of the set has local support a. We only use
the existence of an enumeration for one set at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric.RowForcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {D f B : ZFSet.{u}} {R : RowForcing M}

open PosetAutomorphism

variable (R : RowForcing M) {i j x y a b g w : ZFSet.{u}} {π : PosetAutomorphism R.poset}

/-- Compare three pairs of translations. On the outside pairs the first
description is unchanged. On the middle pair use the second description. -/
theorem local_of_two (hs : R.FiniteSupports) (hM : M.Countable)
    (hG : IsGeneric R.poset G)
    (hx : R.system.HS x) (hg : R.system.HS g) (hb : b ∈ R.system.basis.sets)
    (hbg : R.system.Supports b g) (hπ : R.system.Preserves π)
    (hsep : ∀ z ∈ b, π.autName z ∈ b → π.autName z ∈ a)
    (hi : i ∈ M) (hj : j ∈ M)
    (hf₀ : IsFunction (val G g)) (hg₀ : IsFunction (val G (π.autName g)))
    (hf₁ : ZFSet.pair i (val G x) ∈ val G g)
    (hg₁ : ZFSet.pair j (val G x) ∈ val G (π.autName g)) :
    R.system.LocalSupport G a x := by
  obtain ⟨p, hp, hread⟩ := hx.two_reads hG hg (hg.rename hπ) hi hj hf₀ hg₀ hf₁ hg₁
  refine ⟨p, hp, fun σ hσ hfix hσp ↦ ?_⟩
  by_contra hne
  obtain ⟨q, hq, hneq⟩ := (hx.rename hσ).separates hx hG hne
  obtain ⟨s, hs', hsp, hsσ⟩ := hG.directed hp hσp
  obtain ⟨t, ht, hts, htq⟩ := hG.directed hs' hq
  have hpp := hG.subset hp
  have hid : apply (ident R.poset).fn p = p := apply_idFunc hpp
  have hsub : {y | y ∈ b} ⊆ {y | y ∈ R.names} := fun _ hy ↦ R.system.basis.subset hb hy
  have h₀ : R.poset.Le t (apply (ident R.poset).fn p) := hid.symm ▸ R.poset.le_trans hts hsp
  have h₁ := R.poset.le_trans hts hsσ
  obtain ⟨α, β, hα, hβ, hkeep, halign, r, hr, hrt, hrα, hrβ⟩ :=
    R.align hG hpp (hG.subset ht) R.system.preserves_ident hσ h₀ h₁
      (hs _ hb) hsub ((hs _ hb).image π.autName)
      (by rintro _ ⟨y, hy, rfl⟩; exact hπ.1 _ (hsub hy)) (by
        rintro _ ⟨y, hy, rfl⟩ hz
        exact (ident_autName (R.system.name (hsub hz))).trans (hfix _ (hsep _ hy hz)).symm)
  obtain ⟨K, hk, hrk⟩ := exists_generic_of_countable hM R.poset hr
  have hup {z : ZFSet.{u}} (h : R.poset.Le r z) := hk.upward hrk h.mem_right h
  have h₀' := hread β σ hβ hσ K hk (hup hrβ) (hup (R.poset.le_trans hrt h₁))
    (.inl (hbg.agree hb hg hβ hσ (fun y hy ↦ (hkeep _ hy).2)))
  have h₁' := hread α (ident R.poset) hα R.system.preserves_ident K hk (hup hrα)
    (hup (R.poset.le_trans hrt h₀))
    (.inl (hbg.agree hb hg hα R.system.preserves_ident (fun y hy ↦ (hkeep _ hy).1)))
  have hm : α.autName (π.autName g) = β.autName (π.autName g) := by
    rw [← comp_autName, ← comp_autName]
    apply hbg.agree hb hg (hα.comp hπ) (hβ.comp hπ)
    intro y hy
    rw [comp_autName, comp_autName]
    exact halign _ ⟨_, hy, rfl⟩
  have hmid := hread α β hα hβ K hk (hup hrα) (hup hrβ) (.inr hm)
  rw [ident_autName hx.name] at h₁'
  exact hneq K hk (hup (R.poset.le_trans hrt htq)) (h₀'.symm.trans (hmid.symm.trans h₁'))

/-- One ground argument and one enumerable value suffice. The enumeration
may use any finite support. -/
theorem local_of_cover (hs : R.FiniteSupports) (hM : M.Countable)
    (hG : IsGeneric R.poset G) (ha : a ∈ R.system.basis.sets)
    (hf : R.system.HS f) (haf : R.system.Supports a f)
    (hw : R.system.HS w) (hi : i ∈ M)
    (hfn : IsFunction (val G f)) (he : ZFSet.pair i (val G w) ∈ val G f)
    (hg : R.system.HS g) (hd : D ∈ M) (hgn : IsFunction (val G g))
    (hc : ∀ z ∈ val G w, ∃ j ∈ D, ZFSet.pair j z ∈ val G g)
    (hx : R.system.HS x) (hxw : val G x ∈ val G w) :
    R.system.LocalSupport G a x := by
  obtain ⟨b, hb, hbg⟩ := hg.supported
  obtain ⟨s, hs', hr⟩ := hf.read hG hi hw hfn he
  obtain ⟨t, ht, ht'⟩ := hg.cover hG hw hd hgn hc
  obtain ⟨p, hp, hps, hpt⟩ := hG.directed hs' ht
  obtain ⟨π, hπ, hfix, hsep, hπp⟩ := R.separate hs hG ha hb hp
  have hup {z : ZFSet.{u}} (h : R.poset.Le p z) :=
    hG.upward hπp (π.apply_mem_P h.mem_right) ((π.le_iff _ h.mem_left _ h.mem_right).mp h)
  have hh := (hr π hπ G hG (hup hps)).2
  rw [haf _ hπ hfix] at hh
  obtain ⟨hgn', hc'⟩ := ht' π hπ (hup hpt)
  rw [hfn.2 _ _ _ hh he] at hc'
  obtain ⟨j, hj, h₀⟩ := hc _ hxw
  obtain ⟨k, hk, h₁⟩ := hc' _ hxw
  exact R.local_of_two hs hM hG hx hg hb hbg hπ hsep
    (trans hd hj) (trans hd hk) hgn hgn' h₀ h₁


end TopologyByExample.Forcing.Symmetric.RowForcing
