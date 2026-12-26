/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialGluing.Separable
import TopologyByExample.Forcing.Unpredictable.Values

/-!
# Separable posets and dense embeddings

If a poset embeds into a separable poset, by a relation in the model, in such a way that the image
is dense, then it is separable. A generic filter for the large poset gives a generic filter for the
small one, and the name for the real with the separation property is translated.

* `DenseEmbedding`: the embeddings.
* `Separable.of_embedding`: the result.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.FilterMiller

/-- The relation `I` in the model is an embedding of the poset `Q'` onto a dense part of the poset
`Q`, up to equivalence of conditions. -/
structure DenseEmbedding {V : Set ZFSet.{u}} [TransitiveModel V] (Q' Q : ForcingPoset V)
    (I : ZFSet.{u}) : Prop where
  mem : I ∈ V
  sub : ∀ T c, ZFSet.pair T c ∈ I → T ∈ Q'.P ∧ c ∈ Q.P
  total : ∀ T ∈ Q'.P, ∃ c, ZFSet.pair T c ∈ I
  dense : ∀ c ∈ Q.P, ∃ T d, ZFSet.pair T d ∈ I ∧ Q.Le d c
  le_iff : ∀ S c T d, ZFSet.pair S c ∈ I → ZFSet.pair T d ∈ I → (Q'.Le S T ↔ Q.Le c d)

variable {W : CTM.{u}} {Q' Q : ForcingPoset W.carrier} {I : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The conditions whose images belong to `G`. -/
private def pull (I : ZFSet.{u}) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {T | ∃ c ∈ G, ZFSet.pair T c ∈ I}

private theorem image_mem (h : DenseEmbedding Q' Q I) (hG : IsGeneric Q G) {T c : ZFSet.{u}}
    (hT : T ∈ pull I G) (hc : ZFSet.pair T c ∈ I) : c ∈ G := by
  obtain ⟨d, hd, h1⟩ := hT
  exact hG.upward hd (h.sub _ _ hc).2
    ((h.le_iff _ _ _ _ h1 hc).mp (Q'.le_refl _ (h.sub _ _ hc).1))

/-- Conditions of the generic filter have extensions in the image which belong to the filter. -/
private theorem exists_below (h : DenseEmbedding Q' Q I) (hG : IsGeneric Q G) {c : ZFSet.{u}}
    (hc : c ∈ G) : ∃ T ∈ pull I G, ∃ d ∈ G, ZFSet.pair T d ∈ I ∧ Q.Le d c := by
  have hI := h.mem
  have hP := Q.P_mem
  have hP' := Q'.P_mem
  obtain ⟨d, hd, ⟨T, hT, h1⟩, h2⟩ := hG.meets_definable_denseBelow hc
    (Q := fun d ↦ ∃ T ∈ Q'.P, ZFSet.pair T d ∈ I) (by zfdef) fun r hr _ ↦ by
      obtain ⟨T, d, h1, h2⟩ := h.dense r hr
      exact ⟨d, h2.mem_left, h2, T, (h.sub _ _ h1).1, h1⟩
  exact ⟨T, ⟨d, hd, h1⟩, d, hd, h1, h2⟩

private theorem isGeneric_pull (h : DenseEmbedding Q' Q I) (hG : IsGeneric Q G) :
    IsGeneric Q' (pull I G) := by
  have hI := h.mem
  have hP := Q.P_mem
  have hP' := Q'.P_mem
  refine ⟨⟨fun T ⟨c, _, hT⟩ ↦ (h.sub _ _ hT).1, ?_, fun {T T'} hT hT' hle ↦ ?_,
    fun {T T'} ⟨c, hc, hT⟩ ⟨c', hc', hT'⟩ ↦ ?_⟩, fun D hD hDd ↦ ?_⟩
  · obtain ⟨T, ⟨c, hc, hT⟩, -⟩ := exists_below h hG hG.one_mem
    obtain ⟨d, hd⟩ := h.total _ Q'.one_mem_P
    exact ⟨d, hG.upward hc (h.sub _ _ hd).2
      ((h.le_iff _ _ _ _ hT hd).mp (Q'.le_one _ (h.sub _ _ hT).1)), hd⟩
  · obtain ⟨c, hc, h1⟩ := hT
    obtain ⟨d, hd⟩ := h.total _ hT'
    exact ⟨d, hG.upward hc (h.sub _ _ hd).2 ((h.le_iff _ _ _ _ h1 hd).mp hle), hd⟩
  · obtain ⟨e, he, h1, h2⟩ := hG.directed hc hc'
    obtain ⟨S, hS, d, -, h3, h4⟩ := exists_below h hG he
    exact ⟨S, hS, (h.le_iff _ _ _ _ h3 hT).mpr (h4.trans h1),
      (h.le_iff _ _ _ _ h3 hT').mpr (h4.trans h2)⟩
  · obtain ⟨d, hd, ⟨T, hT, h1⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun d ↦ ∃ T ∈ D, ZFSet.pair T d ∈ I) (by zfdef) fun r hr _ ↦ by
        obtain ⟨S, c, h1, h2⟩ := h.dense r hr
        obtain ⟨T, hT, hTS⟩ := hDd S (h.sub _ _ h1).1
        obtain ⟨d, h3⟩ := h.total T hTS.mem_left
        have h4 := (h.le_iff _ _ _ _ h3 h1).mp hTS
        exact ⟨d, h4.mem_left, h4.trans h2, T, hT, h3⟩
    exact ⟨T, ⟨d, hd, h1⟩, hT⟩

/-- **Separability passes to dense parts.** -/
theorem Separable.of_embedding (hS : Separable W Q) (h : DenseEmbedding Q' Q I) :
    Separable W Q' := by
  obtain ⟨x, L, m, hS⟩ := hS
  obtain ⟨E, hE⟩ := exists_memRel hS.name_mem hS.isName
  have hI := h.mem
  have hP := Q.P_mem
  have hP' := Q'.P_mem
  have hle := Q.le_mem
  have hL := hS.mem
  have hEm := hE.mem
  -- the translated name
  let Z := ZFSet.pairSep (fun l T ↦ ∃ c ∈ Q.P, ZFSet.pair T c ∈ I ∧ ZFSet.pair c l ∈ E)
    ZFSet.omega Q'.P
  obtain ⟨y, hy, hyn, hyv⟩ := Unpredictable.exists_set_name Q' (W := ZFSet.omega) (Z := Z)
    omega_mem (pairSep_mem (by zfdef) omega_mem hP') fun w hw ↦ by
      obtain ⟨l, hl, T, hT, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
      exact ZFSet.pair_mem_prod.mpr ⟨hl, hT⟩
  have hval {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (l : ℕ) :
      l ∈ rd ℕ (val (pull I G) y) ↔ l ∈ rd ℕ (val G x) := by
    refine (hyv _ (isGeneric_pull h hG) _).trans ⟨?_, fun hl ↦ ?_⟩
    · rintro ⟨T, hT, hz⟩
      obtain ⟨l', -, T', -, he, c, -, h1, h2⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ((hE.iff _ _).mp h2).2.2 G hG (image_mem h hG hT h1)
    · obtain ⟨p, hp, h1⟩ := hE.truth G hG _ (en_mem_omega l) hl
      obtain ⟨T, hT, d, hd, h2, h3⟩ := exists_below h hG hp
      exact ⟨T, hT, ZFSet.mem_pairSep.mpr ⟨_, en_mem_omega l, T, (h.sub _ _ h2).1, rfl, d,
        hG.subset hd, h2, hE.down h1 h3⟩⟩
  -- the translated sequence of sets of conditions
  let L' := ZFSet.pairSep (fun T n ↦ ∃ c ∈ Q.P, ZFSet.pair T c ∈ I ∧ ∃ r ∈ Q.P,
    ZFSet.pair r c ∈ Q.le ∧ ZFSet.pair r n ∈ L) Q'.P ZFSet.omega
  have hLm {T n : ZFSet.{u}} (hT : ZFSet.pair T n ∈ L') : ∃ c ∈ Q.P, ZFSet.pair T c ∈ I ∧
      ∃ r ∈ Q.P, ZFSet.pair r c ∈ Q.le ∧ ZFSet.pair r n ∈ L := by
    obtain ⟨T', -, n', -, he, h⟩ := ZFSet.mem_pairSep.mp hT
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  refine ⟨y, L', m, hy, hyn, pairSep_mem (by zfdef) hP' omega_mem, hS.bound, fun T hT ↦ ?_,
    fun n S T _ _ hSn hTn l l' hl hl' hne ↦ ?_⟩
  · obtain ⟨c, hc⟩ := h.total T hT
    obtain ⟨r, hr, hrc, n, hn⟩ := hS.dense c (h.sub _ _ hc).2
    exact ⟨T, hT, .refl hT, n, ZFSet.mem_pairSep.mpr ⟨T, hT, _, en_mem_omega n, rfl, c,
      (h.sub _ _ hc).2, hc, r, hr, hrc, hn⟩⟩
  · obtain ⟨c, hc, hSc, r, hr, hrc, hrn⟩ := hLm hSn
    obtain ⟨d, hd, hTd, s, hs, hsd, hsn⟩ := hLm hTn
    obtain ⟨G, hG, hrG, hsG, h1, h2⟩ := hS.split n r s hr hs hrn hsn l l' hl hl' hne
    exact ⟨pull I G, isGeneric_pull h hG, ⟨c, hG.upward hrG hc hrc, hSc⟩,
      ⟨d, hG.upward hsG hd hsd, hTd⟩, (hval hG l).mpr h1, fun h3 ↦ h2 ((hval hG l').mp h3)⟩

end TopologyByExample.TrivialGluing
