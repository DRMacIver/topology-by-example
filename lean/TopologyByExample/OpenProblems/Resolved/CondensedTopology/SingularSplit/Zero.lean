/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Atoms
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Book
public import TopologyByExample.Forcing.Cohen.CCC
import TopologyByExample.Forcing.Cardinals.FiniteMaps
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The initial Cohen order on the common carrier of codes

A finite set of tagged assignments codes the corresponding Cohen
condition. Every other element of the carrier denotes the top condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero

open Forcing Forcing.TransitiveModel Atoms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I L W d p q x y : ZFSet.{u}}

/-- The first forcing adds a column for each pair of an index and a countable ordinal. -/
abbrev poset (hi : I ∈ V) :=
  cohenPoset V (ZFSet.prod I (aleph1In V)) (prod_mem hi aleph1In_mem)

/-- A set of tagged assignments. -/
def code (d p : ZFSet.{u}) : ZFSet.{u} := mapset (digit d) p

theorem mem_code : x ∈ code d p ↔ ∃ a ∈ p, digit d a = x := mem_mapset

theorem digit_mem_code (hd : ZFSet.IsOrdinal d) : digit d x ∈ code d p ↔ x ∈ p :=
  ⟨fun h ↦ by
    obtain ⟨a, ha, he⟩ := mem_code.1 h
    exact digit_injective hd he ▸ ha, fun h ↦ mem_code.2 ⟨x, h, rfl⟩⟩

theorem code_injective (hd : ZFSet.IsOrdinal d) : Function.Injective (code d) := by
  intro a b h
  ext x
  rw [← digit_mem_code hd, h, digit_mem_code hd]

theorem code_empty : code d ∅ = ∅ := by
  ext x
  simp [mem_code]

theorem code_mem (hi : I ∈ V) (hl : L ∈ V) (hp : p ∈ (poset hi).P) :
    code (aleph1In V) p ∈ (frame hi hl).W := by
  have ha := alphabet_mem aleph1In_mem hi hl
  obtain ⟨hm, hs, hf, hd⟩ := (mem_cohenPoset_P (prod_mem hi aleph1In_mem)).1 hp
  have hc : code (aleph1In V) p ∈ V :=
    mapset_mem hm (def_digit aleph1In_mem) fun _ h ↦ digit_mem aleph1In_mem (trans hm h)
  have hfin := (isFiniteIn_of_isFunction_dom_finite hm hf hd).finite.image (digit (aleph1In V))
  refine Syntax.of_countable ha hc (isCountableIn_of_isFiniteIn hc
    (isFiniteIn_of_finite hc (hfin.subset fun _ h ↦ mem_code.1 h))) ?_
  intro z hz
  obtain ⟨b, hb, rfl⟩ := mem_code.1 hz
  exact Syntax.atom_mem ha ((mem_digit isOrdinal_aleph1In).2 (hs hb))

open Classical in
/-- The total decoding map, sending malformed codes to the top condition. -/
def decode (hi : I ∈ V) (x : ZFSet.{u}) : ZFSet.{u} :=
  if h : ∃ p ∈ (poset hi).P, code (aleph1In V) p = x then h.choose else ∅

theorem decode_code (hi : I ∈ V) (hp : p ∈ (poset hi).P) :
    decode hi (code (aleph1In V) p) = p := by
  have h : ∃ q ∈ (poset hi).P, code (aleph1In V) q = code (aleph1In V) p := ⟨_, hp, rfl⟩
  rw [decode, dite_eq_left h]
  exact code_injective isOrdinal_aleph1In h.choose_spec.2

theorem decode_empty (hi : I ∈ V) : decode hi ∅ = ∅ := by
  simpa only [code_empty] using decode_code hi (show ∅ ∈ (poset hi).P from (poset hi).one_mem_P)

theorem decode_cases (hi : I ∈ V) (x : ZFSet.{u}) :
    (decode hi x ∈ (poset hi).P ∧ code (aleph1In V) (decode hi x) = x) ∨
      decode hi x = ∅ ∧ ¬ ∃ p ∈ (poset hi).P, code (aleph1In V) p = x := by
  unfold decode
  split
  · exact Or.inl (Exists.choose_spec ‹_›)
  exact Or.inr ⟨rfl, ‹_›⟩

theorem decode_mem (hi : I ∈ V) (x : ZFSet.{u}) : decode hi x ∈ (poset hi).P := by
  rcases decode_cases hi x with h | h
  · exact h.1
  rw [h.1]
  exact (poset hi).one_mem_P

/-- Pull back the Cohen order along the total decoding. -/
def rel (hi : I ∈ V) (W : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ decode hi y ⊆ decode hi x) W W

theorem mem_rel (hi : I ∈ V) :
    ZFSet.pair x y ∈ rel hi W ↔ x ∈ W ∧ y ∈ W ∧ decode hi y ⊆ decode hi x :=
  pair_mem_pairSep

theorem rel_sub (hi : I ∈ V) (W : ZFSet.{u}) : rel hi W ⊆ ZFSet.prod W W := by
  intro t ht
  obtain ⟨a, ha, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.1 ht
  exact ZFSet.pair_mem_prod.2 ⟨ha, hb⟩

theorem def_code (hd : d ∈ V) : Definable2 V fun p x ↦ code d p = x := by
  have h : Definable2 V fun p x ↦
      (∀ t ∈ x, ∃ a ∈ p, digit d a = t) ∧ ∀ a ∈ p, digit d a ∈ x := by
    unfold digit mark
    have := omega_mem (M := V)
    zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨hs, ht⟩ ↦ ZFSet.ext fun z ↦ ?_, ?_⟩
  · exact ⟨fun hz ↦ by
      obtain ⟨a, ha, rfl⟩ := mem_code.1 hz
      exact ht _ ha, fun hz ↦ mem_code.2 (hs _ hz)⟩
  intro he
  change code d (ρ 0) = ρ 1 at he
  rw [← he]
  exact ⟨fun _ hz ↦ mem_code.1 hz, fun _ hz ↦ mem_code.2 ⟨_, hz, rfl⟩⟩

theorem def_decode (hi : I ∈ V) : Definable2 V fun x p ↦ decode hi x = p := by
  have hd := def_code (aleph1In_mem (M := V))
  have hP := (poset hi).P_mem
  have h0 := empty_mem V
  have h : Definable2 V fun x p ↦
      (p ∈ (poset hi).P ∧ code (aleph1In V) p = x) ∨
      p = ∅ ∧ ¬ ∃ q ∈ (poset hi).P, code (aleph1In V) q = x := by zfdef [hd]
  refine h.of_iff fun ρ _ ↦ ?_
  change _ ↔ decode hi (ρ 0) = ρ 1
  constructor
  · rintro (⟨hp, he⟩ | ⟨hp, hn⟩)
    · rw [← he, decode_code hi hp]
    rw [decode, dite_eq_right hn, hp]
  intro he
  rw [← he]
  exact decode_cases hi _

theorem rel_mem (hi : I ∈ V) (hw : W ∈ V) : rel hi W ∈ V := by
  have hp := (poset hi).P_mem
  have hd := def_decode hi
  have h : Definable2 V fun x y ↦ ∃ p ∈ (poset hi).P, ∃ q ∈ (poset hi).P,
      decode hi x = p ∧ decode hi y = q ∧ q ⊆ p := by zfdef [hd]
  refine pairSep_mem (h.of_iff fun ρ _ ↦ ?_) hw hw
  exact ⟨fun ⟨_, _, _, _, he, he', hs⟩ ↦ by rwa [he, he'],
    fun hs ↦ ⟨_, decode_mem hi _, _, decode_mem hi _, rfl, rfl, hs⟩⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The same decoding presents the order in every larger transitive model. -/
theorem exists_presentation (hi : I ∈ V) (hl : L ∈ V) (hs : V ⊆ N) :
    ∃ P : Book.Presentation N (frame hi hl).W (rel hi (frame hi hl).W),
      P.Q = cohenPoset N _ (hs (prod_mem hi aleph1In_mem)) ∧
      ∀ x ∈ (frame hi hl).W, apply P.π x = decode hi x := by
  let Q := cohenPoset N _ (hs (prod_mem hi aleph1In_mem))
  have he : Q.P = (poset hi).P :=
    finPartialFunsIn_eq_of_subset hs (prod_mem (prod_mem hi aleph1In_mem) omega_mem) zfNat_two_mem
  obtain ⟨π, hp, hf, hv⟩ := exists_selector_of_definable (frame hi hl).W_mem (poset hi).P_mem
    (def_decode hi) fun x _ ↦ ⟨_, decode_mem hi x, rfl⟩
  have hf' : ZFSet.IsFunc (frame hi hl).W Q.P π := he.symm ▸ hf
  have hv' : ∀ x ∈ (frame hi hl).W, apply π x = decode hi x := fun _ h ↦ (hv _ h).symm
  refine ⟨⟨Q, π, hs hp, hf', (hv' _ (frame hi hl).zero).trans (decode_empty hi),
    ?_, ?_, cohenPoset_hasCCC _⟩, rfl, hv'⟩
  · intro p h
    rw [he] at h
    exact ⟨_, code_mem hi hl h, (hv' _ (code_mem hi hl h)).trans (decode_code hi h)⟩
  intro x hx y hy
  refine (mem_rel hi).trans ((and_iff_right hx).trans ((and_iff_right hy).trans ?_))
  rw [cohenPoset_le_iff, and_iff_right (apply_mem_codomain hf' hx),
    and_iff_right (apply_mem_codomain hf' hy), hv' _ hx, hv' _ hy]

theorem presentation (hi : I ∈ V) (hl : L ∈ V) (hs : V ⊆ N) :
    Nonempty (Book.Presentation N (frame hi hl).W (rel hi (frame hi hl).W)) :=
  (exists_presentation hi hl hs).elim fun P _ ↦ ⟨P⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero
