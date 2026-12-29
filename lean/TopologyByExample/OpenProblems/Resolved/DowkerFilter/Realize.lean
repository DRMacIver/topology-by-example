/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Patterns

/-!
# Decoding simultaneous tests

Translate blocks of records and the exceptional set of coordinates by
their subset codes. Realize both lists of edges by one partial function,
and invoke simultaneous realization in the matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.DowkerFilter.Internal

open Set Function Cardinal TransitiveModel FarRelationRows CantorTree

variable {I S : Type} {L F : ZFSet.{0}}
  (c : UniverseCode I L) (r : UniverseCode S (aleph2In V))

/-- The code for a vertex with its list of labelled sources. -/
abbrev recordCode := r.pairs (c.pairs r).pow

theorem ready_iff {A B : Set (I × S)} {x y : S} :
    Ready F ((recordCode c r).enc (x, A)) ((c.pairs r).subsetCode B) (r.enc y) ↔
      (∀ l ∈ A, edge c r F l y) ∧ ∀ l ∈ B, edge c r F l x := by
  change Ready F (ZFSet.pair (r.enc x) ((c.pairs r).subsetCode A)) _ _ ↔ _
  rw [Ready, fst_pair, snd_pair, (c.pairs r).all_subset_iff, (c.pairs r).all_subset_iff]
  rfl

/-- Simultaneous tests allowing either a fixed vertex or an arbitrary
vertex in a final segment. -/
def Strong (R : I × S → S → Prop) (D : Set S) (H : S → Set (I × S))
    (E : Set ((I × S) × S)) : Prop :=
  ∀ B : Set (I × S), B.Countable → ∀ d ∈ aleph2In V, ∀ t ∈ zfNat 2,
    (∀ C : Set ((I × S) × S), C.Countable → ∃ x ∈ D, ∃ y : S, Allow t d (r.enc y) ∧
      ∀ p ∈ arrows (H x) y ∪ arrows B x, flip p ∉ arrows (H x) y ∪ arrows B x ∧
        Fresh E p ∧ Fresh C p) →
    ∃ x ∈ D, ∃ y : S, Allow t d (r.enc y) ∧
      (∀ l ∈ H x, R l y) ∧ ∀ l ∈ B, R l x

theorem realize (hm : Many V L (aleph2In V) F) {D : Set S} (hd : #D ≤ ℵ₁)
    {H : S → Set (I × S)} (hh : ∀ x, (H x).Countable) :
    ∃ E : Set ((I × S) × S), #E ≤ ℵ₁ ∧ Strong r (edge c r F) D H E := by
  let A := (fun x ↦ (x, H x)) '' D
  let X := (recordCode c r).subsetCode A
  have hx : X ⊆ records V L (aleph2In V) := by
    intro z hz
    obtain ⟨_, ⟨x, -, rfl⟩, rfl⟩ := (recordCode c r).mem_subsetCode.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨r.mem x, cnt_mem (c.pairs r) (hh x)⟩
  have hxs : SmallIn V X := (recordCode c r).small_iff.mpr (mk_image_le.trans hd)
  obtain ⟨W, -, hws, hsw, ht⟩ := hm X (mem_univ _) hx hxs
  let k := slots c r
  let E := k.preim W
  have he : k.subsetCode E = W := k.subsetCode_preim hws
  refine ⟨E, k.small_iff.mp (he.symm ▸ hsw), fun B hb d hd' t ht' hrob ↦ ?_⟩
  specialize ht _ (cnt_mem (c.pairs r) hb) d hd' t ht'
  have h : ∀ C ∈ cntSubsetsIn V (keys L (aleph2In V)), ∃ a ∈ X,
      ∃ y ∈ aleph2In V, Allow t d y ∧
        ∃ p ∈ cntPartialFunsIn V (keys L (aleph2In V)) (zfNat 2),
          Avoids p W C ∧ Ready p a ((c.pairs r).subsetCode B) y := by
    intro Z hz
    obtain ⟨C, hc, rfl⟩ := decode_cnt k hz
    obtain ⟨x, hx', y, hy, hf⟩ := hrob C hc
    have ha : (arrows (H x) y ∪ arrows B x).Countable :=
      ((hh x).image _).union (hb.image _)
    obtain ⟨p, hp, hav, he'⟩ := pattern c r ha hf
    refine ⟨_, (recordCode c r).enc_mem.mpr (mem_image_of_mem _ hx'), _, r.mem y, hy,
      p, hp, he ▸ hav, (ready_iff c r).mpr ⟨?_, ?_⟩⟩
    · exact fun l hl ↦ he' (l, y) (.inl (mem_image_of_mem _ hl))
    · exact fun l hl ↦ he' (l, x) (.inr (mem_image_of_mem _ hl))
  obtain ⟨a, ha, z, hz, hy, hp⟩ := ht h
  obtain ⟨_, ⟨x, hx', rfl⟩, rfl⟩ := (recordCode c r).mem_subsetCode.mp ha
  obtain ⟨y, rfl⟩ := (r.mem_iff _).mp hz
  exact ⟨x, hx', y, hy, (ready_iff c r).mp hp⟩

end TopologyByExample.Forcing.DowkerFilter.Internal
