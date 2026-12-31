/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Match
public import TopologyByExample.Forcing.FreeQSet.FixedQ

/-!
# Comparing stage presentations through an elementary bridge

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {O R R' z z' δ p q t : ZFSet.{u}}

variable {d : Presentation V O R z} {d' : Presentation W O R' z'}

/-- Tests below the cut have the same meaning. At separation coordinates, any
promise on the second side that belongs to the first model is allowed there. -/
structure Compares (d : Presentation V O R z) (d' : Presentation W O R' z')
    (δ : ZFSet.{u}) : Prop where
  sub : δ ⊆ O
  hechler : d.H → d'.H ∧ ∀ i ∈ δ, ∃ a f,
    Hechler.Code V d.e i a f ∧ Hechler.Code W d'.e i a f
  free : d.F → d'.F ∧ FreePoset.Agree V W d.S d'.S δ ∧ ∀ i ∈ δ, ∃ a f,
    FreePoset.Code V d.S d.e i a f ∧ FreePoset.Code W d'.S d'.e i a f ∧ a ⊆ δ ∧
      ∀ s ∈ f, s ⊆ δ
  separate : d.Q → d'.Q ∧ (∀ x ∈ d'.S, x ∈ V → x ∈ d.S) ∧
    ∀ i ∈ δ, apply d.e i = apply d'.e i

open Book in
/-- Lift agreement through the bridge. The extra assumption concerns only those
reals excluded from promises that occur in both models. -/
theorem compares {θ K : ZFSet.{u}} (b : ElemBridge V W θ K) (hk : CountableElemModel V θ K)
    (hb : b.map O = O) (hd : δ = K ∩ aleph1In V) (hfix : ∀ x ∈ δ, b.map x = x)
    (hfs : ∀ x ∈ Hechler.FS, b.map x = x) (hz : z ∈ K) (heq : b.map z = z')
    (hx : d.S = d'.S ∨ (d.Q → ∀ x ∈ cantorRealsIn V, x ∉ d.S → x ∈ W → x ∈ K)) :
    Compares d d' δ := by
  subst δ
  have hz₀ : encode d.n d.S d.e d.A d.P ∈ K := d.eq ▸ hz
  obtain ⟨h₁, h₂⟩ := hk.unpair hz₀
  obtain ⟨h₃, he⟩ := hk.unpair h₁
  obtain ⟨hn, hs⟩ := hk.unpair h₃
  obtain ⟨ha, hp⟩ := hk.unpair h₂
  have hm := (congrArg b.map d.eq.symm).trans (heq.trans d'.eq)
  unfold encode at hm
  rw [b.pair h₁ h₂, b.pair h₃ he, b.pair hn hs, b.pair ha hp] at hm
  obtain ⟨hn', hs', he', ha', hp'⟩ := encode_inj.mp hm
  have hN := b.eq hn hk.empty
  have hS := b.eq hs hk.empty
  rw [hn', b.empty] at hN
  rw [hs', b.empty] at hS
  have hsub : K ∩ aleph1In V ⊆ O := by
    rw [← d.ordinal]
    exact fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have read (i) (hi : i ∈ K ∩ aleph1In V) :=
    read_code b ha hp he (ZFSet.mem_inter.mp hi).1 (hfix _ hi)
  refine ⟨hsub, fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · have h' : d'.H := ⟨hN.mp h.1, hS.mp h.2⟩
    refine ⟨h', fun i hi ↦ ?_⟩
    obtain ⟨hA, hP, hc⟩ := d.hechler h
    obtain ⟨hA', hP', -⟩ := d'.hechler h'
    obtain ⟨a, -, f, hkf, hv, hw⟩ := read i hi (by rw [hA, hP]; exact hc.total _ (hsub hi))
    rw [hA, hP] at hv
    rw [ha', hp', he', hA', hP', hfs _ hv.1, fixed_bound b hfs hkf hv.2.1] at hw
    exact ⟨_, _, hv, hw⟩
  · have h' : d'.F := ⟨hN.mp h.1, mt hS.mpr h.2⟩
    have ho := d.ordinal.trans d'.ordinal.symm
    have hag := agree b hk ho (by rw [d.ordinal, d'.ordinal, hb]) hfix hs
    rw [hs'] at hag
    refine ⟨h', hag, fun i hi ↦ ?_⟩
    obtain ⟨ht, hA, hP, hc⟩ := d.free h
    obtain ⟨-, hA', hP', -⟩ := d'.free h'
    obtain ⟨a, hka, f, hkf, hv, hw⟩ := read i hi (by rw [hA, hP]; exact hc.total _ (hsub hi))
    rw [hA, hP] at hv
    obtain ⟨hv₁, hso, hf, -⟩ := FreePoset.mem_freeParts.mp hv.1
    have hk₀ := isCountableIn_of_finite hv₁ hf
    have hlow : a ⊆ K ∩ aleph1In V := fun _ hx ↦
      ZFSet.mem_inter.mpr ⟨hk.countable_sub hka hk₀ hx, hso hx⟩
    obtain ⟨hf', hf₀⟩ := fixed_promise b hfix ht hkf hv.2.1
    rw [ha', hp', he', hA', hP', hf', b.fixed_countable hka hk₀
      (fun _ hx ↦ hfix _ (hlow hx))] at hw
    exact ⟨_, _, hv, hw, hlow, hf₀⟩
  · have h' : d'.Q := mt hN.mpr h
    obtain ⟨hy, -, -, hc⟩ := d.separate h
    refine ⟨h', fun x hx' hv ↦ ?_, fun i hi ↦ ?_⟩
    · rcases hx with hY | hlow
      · rwa [hY]
      have hw := (d'.separate h').1.1 hx'
      have hr : x ∈ cantorRealsIn V := mem_cantorRealsIn.mpr ⟨hv, (mem_cantorRealsIn.mp hw).2⟩
      by_contra hn
      exact hn ((mem_map_iff b hs (hlow h _ hr hn (mem_cantorRealsIn.mp hw).1) hr).mpr
        (by rwa [hs']))
    · rw [← he']
      exact fixed_q b hc hs hy.1 he rfl hfix hi

end TopologyByExample.Forcing.FreeQSet
