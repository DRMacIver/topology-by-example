/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Expansion

/-!
# The double limit argument over a transitive model

The single-space sequential expansion condition provides all outer
neighbourhoods needed for the isomorphism proof. Their tail unions
protect points and promises. The inner tests approach their centres
inside these same neighbourhoods in both submodels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {A B W D c θ K : ZFSet.{u}}

/-- The union of a tail of neighbourhoods is eventually contained in any
specified neighbourhood of the limit. -/
theorem unions_inside (hn : Neighbourhoods δ B f w c D) (hs : s ∈ D) (hw : w ∈ s) :
    ∃ ε ∈ δ, ∀ x, ZFSet.pair ε x ∈ unions V δ B c D → x ∈ s := by
  obtain ⟨ε, he, h⟩ := hn.2.2 s hs hw
  refine ⟨ε, he, fun x hx ↦ ?_⟩
  obtain ⟨-, -, β, hβ, hεβ, U, -, hU, hxU⟩ := TreePoset.pair_mem_sep.mp hx
  exact h _ hβ hεβ _ hU hxU

/-- At each late index the selected open set contains an inner centre.
Consequently its tail union absorbs the inner tests on every finite support. -/
theorem unions_absorb (H : T.NeighbourhoodBase i D) (hd : δ ∈ aleph1In V)
    (hB : B ∈ cofinals V δ) (hs : B ⊆ A) (hf : ZFSet.IsFunc A (aleph1In V) f)
    (hc : ∀ β x, ZFSet.pair β x ∈ f → T.Centre i β x)
    (hn : Neighbourhoods δ B f w c D) (he : ε ∈ δ) (hb : β ∈ B) (heb : ε ∈ β) :
    T.Absorbs i (unions V δ B c D) ε β := by
  obtain ⟨x, hx, -⟩ := hf.2 β (hs hb)
  have hxo := (ZFSet.pair_mem_prod.mp (hf.1 hx)).2
  obtain ⟨U, hu, -⟩ := hn.1.2 β hb
  have huD := (ZFSet.pair_mem_prod.mp (hn.1.1 hu)).2
  have hβδ := ((mem_powersetIn (trans aleph1In_mem hd)).mp (ZFSet.mem_sep.mp hB).1).2 hb
  have hbo := isOrdinal_aleph1In.isTransitive.mem_trans hβδ hd
  obtain ⟨v, hv, hiv, z, hz, hr, hw, hz'⟩ := H.test _ hbo _ hxo (hc _ _ hx).1 U huD
    (hn.2.1 β hb x hx U hu)
  intro u hsu hiu
  obtain ⟨m, hm, ht⟩ := (hc _ _ hx).2 v hv hiv z hz hr hw u hsu hiu
  refine ⟨m, hm, fun n h₁ h₂ r h₃ h₄ y hy h ↦ ht n h₁ h₂ r h₃ h₄ y hy (hz' y hy ?_)⟩
  exact fun h' ↦ h (TreePoset.pair_mem_sep.mpr ⟨he, hy, β, hb, heb, U, huD, hu, h'⟩)

/-- An expansion of the centres supplies a whole outer domain. -/
theorem of_neighbourhoods (H : T.NeighbourhoodBase i D) (hd : δ ∈ aleph1In V)
    (hB : B ∈ cofinals V δ) (hs : B ⊆ A) (hf : ZFSet.IsFunc A (aleph1In V) f)
    (hc : ∀ β x, ZFSet.pair β x ∈ f → T.Centre i β x)
    (hw : w ∈ aleph1In V) (hv : c ∈ V) (hn : Neighbourhoods δ B f w c D) :
    T.Domain i δ B := by
  have hδ := trans aleph1In_mem hd
  obtain ⟨hb, hsub⟩ := (mem_powersetIn hδ).mp (ZFSet.mem_sep.mp hB).1
  refine ⟨w, hw, _, unions_mem hδ hb hv H.mem, T.limit_core H hd hB hs hf hc hw hn,
    ?_, ?_, ?_, fun _ he _ h h' ↦ T.unions_absorb H hd hB hs hf hc hn he h h'⟩
  · intro ε he γ _ hεγ x hx h
    obtain ⟨-, -, β, hβ, hγβ, hy⟩ := TreePoset.pair_mem_sep.mp h
    exact TreePoset.pair_mem_sep.mpr ⟨he, hx, β, hβ,
      ((isOrdinal_aleph1In.mem hd).mem (hsub hβ)).isTransitive.mem_trans hεγ hγβ, hy⟩
  · obtain ⟨U, hu, hwu, hj⟩ := H.small w hw
    obtain ⟨ε, he, h⟩ := unions_inside (V := V) hn hu hwu
    exact ⟨ε, he, U, (mem_powersetIn aleph1In_mem).mpr
      ⟨trans H.mem hu, H.subset _ hu⟩, hj, fun x _ ↦ h x⟩
  intro u hu hiu α ha z hz hr h
  obtain ⟨U, hU, hwu, h'⟩ := H.open_rule u hu hiu α ha z hz hr w hw h
  obtain ⟨ε, he, ht⟩ := unions_inside (V := V) hn hU hwu
  exact ⟨ε, he, fun x _ hx hx' ↦ h' x (ht x hx') hx⟩

/-- Derive the expansion hypothesis from the individual base data. -/
theorem expands (hb : ∀ i ∈ T.I, ∃ D, T.NeighbourhoodBase i D) : T.Expands := by
  intro θ K H ht i hi hk A ha
  obtain ⟨D, hD⟩ := hb i hi
  obtain ⟨f, hfv, hf, hc⟩ := T.choose_centres H ht hD.centres hk ha
  have hd := H.height_mem
  have hl := limit_height H hk
  have hs := ((mem_powersetIn (trans aleph1In_mem hd)).mp (ZFSet.mem_sep.mp ha).1).2
  have he := T.escapes hD hd hl hs hf hc
  have hf' : ZFSet.IsFunc A (aleph1In V) f := by
    refine ⟨fun t hh ↦ ?_, hf.2⟩
    obtain ⟨β, hβ, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hh)
    exact ZFSet.pair_mem_prod.mpr ⟨hβ, isOrdinal_aleph1In.isTransitive.mem_trans hx hd⟩
  obtain ⟨B, hB, hsub, w, hw, c, hv, hn⟩ := hD.selection _ hd hl A ha f hfv hf' he
  exact ⟨B, hB, hsub, T.of_neighbourhoods hD hd hB hsub hf' hc hw hv hn⟩

/-- Simultaneous total properness and the isomorphism condition from the individual
neighbourhood data and the safe family condition. -/
theorem of_bases (hr : T.Regular) (hs : T.Safe)
    (hb : ∀ i ∈ T.I, ∃ D, T.NeighbourhoodBase i D) :
    RowHitting.TotallyProper V T.poset ∧ IsPicOn T.I T.poset :=
  ⟨T.total hr hs (T.expands hb), T.pic hr hs (T.expands hb) (fun _ h ↦ h)⟩

end SpaceData

end TopologyByExample.Forcing.ENS
