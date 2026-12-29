/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Joint
import TopologyByExample.Forcing.Boolean.Expressions
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Cohen.Poset

/-!
# Omitting a name by duplicating a side

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

variable {hα : B.Index α} {η τ : ZFSet.{u}}

/-- In any two extensions through these conditions the indicated row on the first side
differs from the value of the name on the second. -/
@[expose] def Avoid (B : Book M) (T : ZFSet.{u}) (hα : B.Index α)
    (η τ a b : ZFSet.{u}) : Prop :=
  ∀ G H, IsGeneric (B.poset hα) G → IsGeneric (B.poset hα) H → a ∈ G → b ∈ H →
    ZFSet.IsFunc ZFSet.omega (zfNat 2) (val H τ) → ¬ Reads T (B.gset α G) η (val H τ)

private theorem decide_mem {P : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
    (hh : IsGeneric P H) (ht : τ ∈ M.carrier) (hn : IsName P.P τ)
    {x : ZFSet.{u}} (hx : x ∈ M.carrier) :
    ∃ b ∈ H, ∀ L, IsGeneric P L → b ∈ L → (x ∈ val L τ ↔ x ∈ val H τ) := by
  let σ : P.Name := ⟨τ, ht, hn⟩
  by_cases hm : x ∈ val H τ
  · have hcone := (cone% P [x := P.checkName hx, s := σ] in _V => x ∈ s) hh
    simp only [forcing_simps] at hcone
    obtain ⟨b, hb, he⟩ := hcone hm
    exact ⟨b, hb, fun L hl h ↦ iff_of_true (he L hl h) hm⟩
  have hcone := (cone% P [x := P.checkName hx, s := σ] in _V => ¬ x ∈ s) hh
  simp only [forcing_simps] at hcone
  obtain ⟨b, hb, he⟩ := hcone hm
  exact ⟨b, hb, fun L hl h ↦ iff_of_false (he L hl h) hm⟩

/-- Duplicate side `i`, force different bits there, and keep the copy which
disagrees with the name on `j`. Only weak realisation at the present stage is used. -/
theorem Weak.avoid [Finite ι] [Nonempty ι] (hw : Weak B e T A K ξ m hα)
    (h : Setup B R e T A) (hpos : ∅ ∈ α)
    (hp : ∀ i, p i ∈ fsDomain M.carrier α) (ha : Aligned B e T A K ξ m c p)
    {i j : ι} (hij : i ≠ j) (hη : η ∈ aleph1In M.carrier) (hk : η ∉ K)
    (ht : τ ∈ M.carrier) (hn : IsName (fsDomain M.carrier α) τ) :
    ∃ q, (∀ k, (B.poset hα).Le (q k) (p k)) ∧ Aligned B e T A K ξ m c q ∧
      Avoid B T hα η τ (q i) (q j) := by
  classical
  let ρ : Option ι → ι := fun k ↦ k.getD i
  obtain ⟨x, hle, hx, hfirst, n, hω, h₀, h₁⟩ := h.distinguish hα hpos
    (fun k ↦ hp (ρ k)) (ha.reindex ρ) (show none ≠ some i by simp) hη hk
  obtain ⟨G, hg⟩ := hw _ _ _ (fun k ↦ (hle k).mem_left) hx
  have hxM : ZFSet.pair n ∅ ∈ M.carrier := pair_mem (trans omega_mem hω) (empty_mem _)
  obtain ⟨b, hb, he⟩ := decide_mem (hg.generic (some j)) ht hn hxM
  obtain ⟨y, -, hy, hay, hbj⟩ := hg.refine _ hb
  have hbit {k : Option ι} {l : ZFSet.{u}} (hl : l ∈ zfNat 2)
      (hkl : ZFSet.pair (ZFSet.pair (ZFSet.pair ∅ η) n) l ∈ apply e (column x ∅ k))
      {L : Set ZFSet.{u}} (hL : IsGeneric (B.poset hα) L) (hyl : y k ∈ L)
      {a : ZFSet.{u}} (hr : Reads T (B.gset α L) η a) :
      ZFSet.pair n l ∈ a := by
    have hc : column x ∅ k ∈ B.coord L ∅ := Book.mem_coord.mpr
      ⟨label_mem hα (hle k).mem_left ∅, _, hL.upward hyl (hy k).mem_right (hy k), hfirst k⟩
    exact h.links hL hpos hη hr hc hω hl hkl
  have hcopy : ∃ k, ρ k = i ∧ Avoid B T hα η τ (y k) (y (some j)) := by
    by_cases hz : ZFSet.pair n ∅ ∈ val (G (some j)) τ
    · refine ⟨some i, rfl, fun L H hl hh hyl hyh hf hr ↦ ?_⟩
      have hv := (he H hh (hh.upward hyh hbj.mem_right hbj)).mpr hz
      exact zfNat_one_ne_empty ((isFunction_of_isFunc hf).2 _ _ _
        (hbit zfNat_one_mem_two h₁ hl hyl hr) hv)
    refine ⟨none, rfl, fun L H hl hh hyl hyh _ hr ↦ ?_⟩
    exact hz ((he H hh (hh.upward hyh hbj.mem_right hbj)).mp
      (hbit zfNat_zero_mem_two h₀ hl hyl hr))
  obtain ⟨k, hk, hav⟩ := hcopy
  let σ : ι → Option ι := Function.update some i k
  have heq : ρ ∘ σ = id := by
    funext a
    by_cases hai : a = i
    · subst a
      simpa [σ] using hk
    simp [σ, Function.update_of_ne hai, ρ]
  have hal := hay.reindex σ
  have hc : (c ∘ ρ) ∘ σ = c := by rw [Function.comp_assoc, heq, Function.comp_id]
  rw [hc] at hal
  refine ⟨y ∘ σ, fun a ↦ ?_, hal, ?_⟩
  · have he : ρ (σ a) = a := congrFun heq a
    have hm := (B.poset hα).le_trans (hy (σ a)) (hle (σ a))
    change (B.poset hα).Le _ (p (ρ (σ a))) at hm
    rwa [he] at hm
  · simpa [σ, Function.update_of_ne hij.symm] using hav

end TopologyByExample.Forcing.FreeQSet
