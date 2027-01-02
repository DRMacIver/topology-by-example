/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Stages of a finite-support iteration

Notation and basic facts for the iteration given by a bookkeeping function: restrictions of a
generic filter to earlier stages, the relation used at a stage, and conditions in the
next stage obtained by adding one coordinate.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A frame of length `ω₂` with labels between `ω₁` and `ω₂`. The usual frame checks
the countable chain condition in its definition. A wider frame can use a separate proof. -/
structure BookFrame (M : CTM.{u}) where
  /-- The underlying finite support frame. -/
  base : FSFrame M.carrier
  length : base.L = aleph2In M.carrier
  lower : aleph1In M.carrier ⊆ base.W
  upper : base.W ⊆ aleph2In M.carrier
  /-- Evaluation of names, with the standard frame retaining the expression `fsEvalRel`. -/
  eval : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  eval_eq : eval = base.eval

/-- Use `ω₂` as the length, so indices have the same type at both widths. -/
noncomputable abbrev BookFrame.frame {M : CTM.{u}} (U : BookFrame M) : FSFrame M.carrier :=
  { U.base with L := aleph2In M.carrier, L_mem := aleph2In_mem, L_ord := isOrdinal_aleph2In }

/-- The standard frame of ccc preorders on `ω₁`. -/
noncomputable abbrev BookFrame.standard (M : CTM.{u}) : BookFrame M :=
  ⟨fsFrame M.carrier, rfl, fun _ h ↦ h,
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In, fsEvalRel M.carrier, rfl⟩

/-- A bookkeeping function for a finite-support iteration of length `ω₂` over `M`. -/
structure Book (M : CTM.{u}) (U : BookFrame M := .standard M) where
  /-- The function. -/
  f : ZFSet.{u}
  mem : f ∈ M.carrier
  func : ZFSet.IsFunc (aleph2In M.carrier) U.frame.names f

namespace Book

variable {M : CTM.{u}} {U : BookFrame M} (B : Book M U) {α β : ZFSet.{u}}

/-- The stages of the iteration, including the last one. -/
abbrev Index (_ : Book M U) (α : ZFSet.{u}) : Prop :=
  α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)

/-- The iteration of length `α`. -/
noncomputable abbrev poset (hα : B.Index α) : ForcingPoset M.carrier :=
  U.frame.poset B.f B.mem B.func α hα

/-- Every stage, up to and including the full iteration, has the countable chain condition. -/
class Ccc (B : Book M U) : Prop where
  /-- The countable chain condition at a stage. -/
  stage : ∀ α, ∀ hα : B.Index α, HasCCC M.carrier (B.poset hα)

instance (A : Book M) : Ccc A where
  stage := fsIter_hasCCC M A.mem A.func

theorem hasCCC [Ccc B] (hα : B.Index α) : HasCCC M.carrier (B.poset hα) := Ccc.stage _ hα

/-- The conditions of `G` with support in `α`. -/
@[expose] def res (_ : Book M U) (G : Set ZFSet.{u}) (α : ZFSet.{u}) : Set ZFSet.{u} :=
  {p | p ∈ G ∧ p ∈ U.frame.conds α}

/-- Stages belong to the model. -/
theorem index_mem (hα : B.Index α) : α ∈ M.carrier := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  exacts [aleph2In_mem, trans aleph2In_mem h]

/-- Stages are ordinals. -/
theorem index_ordinal (hα : B.Index α) : ZFSet.IsOrdinal α := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  exacts [isOrdinal_aleph2In, isOrdinal_aleph2In.mem h]

/-- Stages are subsets of `ω₂`. -/
theorem index_subset (hα : B.Index α) : α ⊆ aleph2In M.carrier := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  exacts [fun _ h ↦ h, isOrdinal_aleph2In.isTransitive _ h]

/-- Elements of a stage are stages. -/
theorem index_of_mem (hα : B.Index α) (h : β ∈ α) : B.Index β :=
  ZFSet.mem_insert_of_mem _ (B.index_subset hα h)

/-- Elements of `ω₂` are stages. -/
theorem index_lt (h : β ∈ aleph2In M.carrier) : B.Index β := ZFSet.mem_insert_of_mem _ h

/-- The last stage is `ω₂`. -/
theorem index_top : B.Index (aleph2In M.carrier) := ZFSet.mem_insert _ _

/-- The successor of an element of `ω₂` is a stage. -/
theorem index_succ (h : β ∈ aleph2In M.carrier) : B.Index (insert β β) :=
  B.index_lt (succ_mem_aleph2In h)

/-- Earlier stages are subsets of later ones. -/
theorem subset_of_mem (hα : B.Index α) (h : β ∈ α) : β ⊆ α :=
  (B.index_ordinal hα).isTransitive _ h

variable {B} {G K : Set ZFSet.{u}}

/-- The restriction of a generic filter to an earlier stage is generic. -/
theorem res_generic (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α)
    (hG : IsGeneric (B.poset hα) G) : IsGeneric (B.poset hβ) (B.res G β) :=
  U.frame.iter_generic_restrict B.mem B.func hα hβ hs hG

/-- Restricting a generic filter to its own stage does not change it. -/
theorem res_self (hα : B.Index α) (hG : IsGeneric (B.poset hα) G) : B.res G α = G :=
  Set.ext fun _ ↦ ⟨And.left, fun h ↦ ⟨h, hG.subset h⟩⟩

/-- A condition whose restriction is in a generic filter belongs to a generic filter for the
longer iteration with the given restriction. -/
theorem exists_extend (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α)
    (hK : IsGeneric (B.poset hβ) K) {p : ZFSet.{u}} (hp : p ∈ U.frame.conds α)
    (hpK : restrict p β ∈ K) :
    ∃ G, IsGeneric (B.poset hα) G ∧ p ∈ G ∧ B.res G β = K :=
  U.frame.iter_generic_extend M B.mem B.func hα hβ hs hK hp hpK

/-- Restrictions of conditions are conditions. -/
theorem restrict_mem_domain (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α) {p : ZFSet.{u}}
    (hp : p ∈ U.frame.conds α) : restrict p β ∈ U.frame.conds β :=
  U.frame.restrict_mem_conds (B.index_mem hα) (B.index_mem hβ) hs hp

/-- Conditions of an earlier stage are conditions of a later stage. -/
theorem domain_mono_label (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α) :
    U.frame.conds β ⊆ U.frame.conds α :=
  U.frame.conds_mono (B.index_mem hβ) (B.index_mem hα) hs

/-- A condition is stronger than its restrictions. -/
theorem le_restrict (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α) {p : ZFSet.{u}}
    (hp : p ∈ U.frame.conds α) : (B.poset hα).Le p (restrict p β) := by
  have h := U.frame.iter_compat_of_le_restrict (book := B.f) hα hβ hs hp
    (restrict_mem_domain hα hβ hs hp) ((B.poset hβ).le_refl _ (restrict_mem_domain hα hβ hs hp))
  have he : restrict p β ∪ (p \ restrict p β) = p := by
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_sdiff]
    exact ⟨fun h ↦ h.elim (fun h ↦ (mem_restrict.mp h).1) And.left, fun h ↦
      (em (z ∈ restrict p β)).imp id fun h' ↦ ⟨h, h'⟩⟩
  have h' := h.2.2.1
  rw [he] at h'
  exact h'

/-- Restrictions of conditions in a generic filter belong to its restriction. -/
theorem restrict_mem_res (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α)
    (hG : IsGeneric (B.poset hα) G) {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ B.res G β :=
  have hd := restrict_mem_domain hα hβ hs (hG.subset hp)
  ⟨hG.upward hp (domain_mono_label hα hβ hs hd) (le_restrict hα hβ hs (hG.subset hp)), hd⟩

variable (B) in
/-- The relation on the labels used at stage `β`. -/
@[expose] noncomputable def rel (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u}) : ZFSet.{u} :=
  U.eval (apply B.f β) (genericSet (B.poset (B.index_lt hβ)) K)

/-- Evaluation in the underlying frame. -/
theorem rel_eq (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u}) :
    B.rel hβ K = U.frame.eval (apply B.f β) (genericSet (B.poset (B.index_lt hβ)) K) := by
  rw [rel, U.eval_eq]
  rfl

/-- Values of the stage name are relations on the labels. -/
theorem rel_subset (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u}) :
    B.rel hβ K ⊆ ZFSet.prod U.frame.W U.frame.W := by
  rw [rel_eq]
  exact nameValue_subset

variable (B) in
/-- The stage `β` uses its relation. -/
@[expose] def Good (β : ZFSet.{u}) : Prop :=
  U.frame.Good β (U.frame.le B.f β) (apply B.f β)

/-- The bookkeeping function takes nice names of preorders as values. -/
theorem name_mem_label (hβ : β ∈ aleph2In M.carrier) : apply B.f β ∈ U.frame.names :=
  apply_mem_codomain B.func hβ

/-- The values of a condition are labels. -/
theorem dom_apply_label {p : ZFSet.{u}} (hα : B.Index α) (hp : p ∈ U.frame.conds α)
    (hβ : β ∈ dom p) : apply p β ∈ U.frame.W ∧ ZFSet.pair β (apply p β) ∈ p := by
  obtain ⟨-, hs, hf, -⟩ := (U.frame.mem_conds (B.index_mem hα)).mp hp
  have h := pair_apply_mem hf hβ
  exact ⟨(ZFSet.pair_mem_prod.mp (hs h)).2, h⟩

/-- At a good stage a stronger condition has a stronger last coordinate. -/
theorem rel_of_le (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) {p q : ZFSet.{u}}
    (hqp : (B.poset (B.index_succ hβ)).Le q p) (hp : β ∈ dom p) (hq : restrict q β ∈ K) :
    ZFSet.pair (apply q β) (apply p β) ∈ B.rel hβ K := by
  have hi := B.index_succ hβ
  obtain ⟨hqd, hpd, hdom, h⟩ := (U.frame.mem_le_iff (B.index_subset hi) (B.index_mem hi)).mp hqp
  rw [rel_eq]
  exact (U.frame.nameMem_iff_forall_generic B.mem B.func (B.index_lt hβ) (name_mem_label hβ)
    (hK.subset hq) (dom_apply_label hi hqd (hdom hp)).1 (dom_apply_label hi hpd hp).1).mp
      (h β hp hgood) K hK hq

/-- Every instance of the relation used at a stage is forced by a condition in the generic
filter. -/
theorem exists_forces_rel (hβ : β ∈ aleph2In M.carrier)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) {ξ η : ZFSet.{u}}
    (h : ZFSet.pair ξ η ∈ B.rel hβ K) :
    ∃ u ∈ K, FSNameMem (U.frame.conds β) (U.frame.le B.f β) (apply B.f β) u ξ η := by
  rw [rel_eq] at h
  obtain ⟨-, -, t, ht, htK⟩ := U.frame.mem_eval.mp h
  have htK' := (mem_genericSet hK.subset).mp htK
  exact ⟨t, htK', fun q hq hqt ↦
    ⟨q, hq, (B.poset (B.index_lt hβ)).le_refl q hq, t, ht, hK.subset htK', hqt⟩⟩

/-- Adding one coordinate to a condition. -/
theorem insert_le_label (hβ : β ∈ aleph2In M.carrier) {u ζ p : ZFSet.{u}}
    (hu : u ∈ U.frame.conds β) (hζ : ζ ∈ U.frame.W)
    (hp : p ∈ U.frame.conds (insert β β))
    (hle : (B.poset (B.index_lt hβ)).Le u (restrict p β))
    (h : B.Good β → β ∈ dom p →
      FSNameMem (U.frame.conds β) (U.frame.le B.f β) (apply B.f β) u ζ (apply p β)) :
    (B.poset (B.index_succ hβ)).Le (insert (ZFSet.pair β ζ) u) p :=
  (U.frame.insert_spec hβ hu hζ).2.2 p hp hle h

section

variable {B : Book M}

/-- The stage relation in the standard frame. -/
theorem rel_standard (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u}) :
    B.rel hβ K = fsEvalRel M.carrier (apply B.f β) (genericSet (B.poset (B.index_lt hβ)) K) :=
  rfl

/-- The stage predicate in the standard frame. -/
theorem good_standard :
    B.Good β ↔ FSStageGood M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β) :=
  Iff.rfl

/-- Conditions of an earlier stage remain conditions in the standard frame. -/
theorem domain_mono (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α) :
    fsDomain M.carrier β ⊆ fsDomain M.carrier α :=
  domain_mono_label (B := B) hα hβ hs

/-- The names in the standard frame are nice names of preorders on `ω₁`. -/
theorem name_mem (hβ : β ∈ aleph2In M.carrier) : apply B.f β ∈ fsNicePreorders M.carrier :=
  name_mem_label (B := B) hβ

/-- In the standard frame values of conditions are countable ordinals. -/
theorem dom_apply {p : ZFSet.{u}} (hα : B.Index α) (hp : p ∈ fsDomain M.carrier α)
    (hβ : β ∈ dom p) : apply p β ∈ aleph1In M.carrier ∧ ZFSet.pair β (apply p β) ∈ p :=
  dom_apply_label hα hp hβ

/-- Adding a countable ordinal to a condition in the standard frame. -/
theorem insert_le (hβ : β ∈ aleph2In M.carrier) {u ζ p : ZFSet.{u}}
    (hu : u ∈ fsDomain M.carrier β) (hζ : ζ ∈ aleph1In M.carrier)
    (hp : p ∈ fsDomain M.carrier (insert β β))
    (hle : (B.poset (B.index_lt hβ)).Le u (restrict p β))
    (h : B.Good β → β ∈ dom p →
      FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier B.f β) (apply B.f β) u ζ (apply p β)) :
    (B.poset (B.index_succ hβ)).Le (insert (ZFSet.pair β ζ) u) p :=
  insert_le_label hβ hu hζ hp hle h

end

end Book

end TopologyByExample.Forcing
