/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureGlobal.Localizes
public import TopologyByExample.Forcing.CaptureGlobal.Eventual

/-!
# Ground lists at a single tuple

An ordinary localization theorem supplies a ground list for a word
evaluated at a fixed tuple. One condition forces all letters into
that list. Along a segment, an exact discrepancy bound lets us pass
this statement from a projected word back to the original.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureEvents CaptureIteration CaptureIteration.Plan
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem)
open PartitionForcing

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X Y H A E F L i j m f p q t : ZFSet.{u}} {G : Set ZFSet.{u}} {c : ℕ → ℕ}
  {I : C.Iter f i} {J : C.Iter f j}

/-- At a fixed parameter, the interpretation of a family of names is an
ordinary function in the extension taking values in the given alphabet. -/
theorem CaptureLists.Names.word_at {P : ForcingPoset M.carrier} (he : Names P X m H E)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (ha : Alphabet M.carrier Y H)
    (ht : t ∈ tuples M.carrier X m) (hg : IsGeneric P G) :
    ∃ F ∈ (M.extend _ hg).carrier, ZFSet.IsFunc ZFSet.omega Y F ∧ F ⊆ H ∧
      ∀ a ∈ H, Happens (apply E a) G t → a ∈ F := by
  let V := (M.extend _ hg).carrier
  have hv : M.carrier ⊆ V := subset_genericExtension _ hg.one_mem
  have htv := hv (trans (tuples_mem _ hx _ (trans omega_mem hm)) ht)
  have hev := hv he.mem
  have hgv : genericSet P G ∈ V := genericSet_mem_genericExtension P hg.toIsFilter
  have hd : Definable1 V (fun a ↦ Happens (apply E a) G t) := by
    have h : Definable1 V (fun a ↦ ∃ p ∈ genericSet P G, At (apply E a) p t) := by
      zfdef [def_at, def_app, app_mem]
    exact h.of_iff fun _ _ ↦ by simp only [mem_genericSet hg.subset, Happens]
  refine ⟨_, sep_mem_of_definable hd (hv ha.mem), ⟨fun _ h ↦ ha.sub (ZFSet.mem_sep.mp h).1,
    ?_⟩, ZFSet.sep_subset, fun _ h h' ↦ ZFSet.mem_sep.mpr ⟨h, h'⟩⟩
  intro j hj
  exact (existsUnique_congr fun _ ↦ ZFSet.mem_sep).mpr (he.reads _ hg _ ht _ hj)

namespace CaptureWords

/-- Densely, a single ground list captures the name at this tuple. -/
theorem PrefixLocalizes.capture (h : PrefixLocalizes I) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (hc : Budget M.carrier c) (ha : Alphabet M.carrier Y H)
    (he : Names I.poset X m H E) (ht : t ∈ tuples M.carrier X m) (hp : p ∈ I.poset.P) :
    ∃ L, Slim M.carrier Y c L ∧ ∃ q, I.poset.Le q p ∧ Captures I Y H E t L q := by
  obtain ⟨G, hg, hpg⟩ := exists_generic M _ hp
  obtain ⟨F, hf, hfun, hsub, hv⟩ := he.word_at hx hm ha ht hg
  obtain ⟨γ, hγ⟩ := hc.code
  obtain ⟨L, hl, hfl⟩ := h _ hg _ _ hγ hc.grows hc.one
    (Capture.Trace.widths_wide_iff.mpr hc.wide) _ ha.values _ ha.mem ha.sub ha.bound
    _ hf hfun hsub
  let bad (q : ZFSet.{u}) := ∃ a ∈ H, a ∉ L ∧ At (apply E a) q t
  have hd : Definable1 M.carrier bad := by
    have ht' := trans (tuples_mem _ hx _ (trans omega_mem hm)) ht
    have hh := ha.mem
    have he' := he.mem
    have hl' := hl.mem
    unfold bad
    zfdef [def_at, def_app, app_mem]
  refine ⟨L, hl, ?_⟩
  by_contra hn
  obtain ⟨q, hq, ⟨a, ha', hal, hat⟩, -⟩ := hg.meets_definable_denseBelow hpg hd
    fun q hq hqp ↦ by
      by_contra hn'
      exact hn ⟨_, hqp, _, zfNat_mem_omega 0, fun _ _ _ _ _ ha' r hr hrq hat ↦
        by_contra fun h ↦ hn' ⟨_, hr, hrq, _, ha', h, hat⟩⟩
  exact hal (hfl (hv _ ha' ⟨_, hq, hat⟩))

/-- In the upper word, every letter outside the discrepancy list is
forced in the projected word. Thus the two lists together suffice. -/
theorem Captures.of_safe (h : Captures I Y H F t A (restrict p i))
    (hs : Safe I J H E F L t p) : Captures J Y H E t (L ∪ A) p := by
  obtain ⟨k, hk, h⟩ := h
  refine ⟨k, hk, fun n hn hkn y hy ha q hq hqp hat ↦ ZFSet.mem_union.mpr ?_⟩
  by_cases hl : ZFSet.pair n y ∈ L
  · exact .inl hl
  have hu := J.cut_le I hqp
  obtain ⟨v, hv, hvq, hv'⟩ := hs _ ha hl q hq hqp hat _ hu.mem_left
    (I.poset.le_refl _ hu.mem_left)
  exact .inr (h n hn hkn y hy ha _ hv (hvq.trans hu) hv')

end CaptureWords

end TopologyByExample.Forcing
