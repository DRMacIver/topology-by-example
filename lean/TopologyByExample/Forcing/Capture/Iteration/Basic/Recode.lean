/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.SeedOrder
public import TopologyByExample.Forcing.Boolean.Embedding.Factor

/-!
# Lifting complete embeddings between ground forcings

When every target condition is indexed by a guide letter, a complete
embedding of the ground forcings lifts to one between their first cuts.
The only extra order requirement on a lift is to retain the support.
The square commutes on conditions and on generic filters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.Seed

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide wide' : Bool}
  {C : Plan V wide} {D : Plan V wide'} {P Q : ForcingPoset V} {f g p : ZFSet.{u}}
  (S : Seed P wide) (I : C.Iter f (insert ∅ ∅)) (hf : apply f ∅ = S.row C ∅)

/-- Read the first cut as a complete embedding into the ground forcing. -/
def embedding : CompleteEmbedding I.poset P := (S.denseMap I hf).embedding

theorem embedding_dense : (S.embedding I hf).Dense := (S.denseMap I hf).embedding_dense

theorem embedding_apply (hp : p ∈ I.poset.P) :
    apply (S.embedding I hf).fn p = S.read ∅ p :=
  (S.denseMap I hf).apply_graph hp

private theorem empty_iff (hp : p ∈ I.poset.P) : ∅ ∉ dom p ↔ p = ∅ := by
  refine ⟨fun h ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩,
    fun he ↦ ?_⟩
  · obtain ⟨j, e, rfl⟩ := (I.mem_iff.mp hp).fn.1 _ hz
    have hj := mem_dom.mpr ⟨e, hz⟩
    rw [ZFSet.mem_singleton.mp ((I.mem_iff.mp hp).bound hj)] at hj
    exact (h hj).elim
  rw [he]
  exact fun h ↦ ZFSet.notMem_empty _ (mem_dom.mp h).choose_spec

variable (T : Seed Q wide') (J : D.Iter g (insert ∅ ∅)) (hg : apply g ∅ = T.row D ∅)
  (covers : T.Covers Q.P) (i : CompleteEmbedding P Q)

include covers in
/-- A complete embedding into the target presentation can be chosen to
commute with the two readings and preserve the domain of each condition. -/
theorem exists_recode :
    ∃ k : CompleteEmbedding I.poset J.poset,
      (T.embedding J hg).comp k = i.comp (S.embedding I hf) ∧
        ∀ p ∈ I.poset.P, ∅ ∈ dom p ↔ ∅ ∈ dom (apply k.fn p) := by
  let a := i.comp (S.embedding I hf)
  let b := T.embedding J hg
  let F (p q : ZFSet.{u}) := (∅ ∈ dom p ↔ ∅ ∈ dom q) ∧ apply b.fn q = apply a.fn p
  have hd : Definable2 V F := by
    have ha := a.fn_mem
    have hb := b.fn_mem
    unfold F
    zfdef [apply_def (V := V), apply_internal (V := V)]
  have total (p) (hp : p ∈ I.poset.P) : ∃ q ∈ J.poset.P, F p q := by
    by_cases h : ∅ ∈ dom p
    · obtain ⟨n, hn, he⟩ := covers _ (a.apply_mem_P hp)
      obtain ⟨q, hq, -, h', he'⟩ := T.attach J J.prev.poset.one_mem_P hn
      exact ⟨q, hq, iff_of_true h h', (T.embedding_apply J hg hq).trans (he'.trans he)⟩
    rw [(empty_iff I hp).mp h]
    exact ⟨_, J.poset.one_mem_P, Iff.rfl, b.map_one.trans a.map_one.symm⟩
  have top (q) (hq : q ∈ J.poset.P) (h : F I.poset.one q) : q = J.poset.one :=
    (empty_iff J hq).mp fun hq' ↦ (empty_iff I I.poset.one_mem_P).mpr rfl (h.1.mpr hq')
  have mono : ∀ ⦃p p' q q'⦄, I.poset.Le p p' → q ∈ J.poset.P → q' ∈ J.poset.P →
      F p q → F p' q' → J.poset.Le q q' := by
    intro p p' q q' hl hq hq' h h'
    refine (T.first_iff J hg hq hq').mpr ⟨fun hq' ↦ h.1.mp
      ((I.le_iff.mp hl).2.2.1 (h'.1.mpr hq')), ?_⟩
    rw [← T.embedding_apply J hg hq, ← T.embedding_apply J hg hq', h.2, h'.2]
    exact a.mono _ hl.mem_left _ hl.mem_right hl
  obtain ⟨k, hk, h⟩ := a.exists_factor b hd total (fun _ _ _ _ h ↦ h.2) top mono
  exact ⟨k, hk, fun p hp ↦ (h p hp).1⟩

/-- A complete embedding of the ground forcings lifted to their presentations. -/
def recode : CompleteEmbedding I.poset J.poset :=
  (S.exists_recode I hf T J hg covers i).choose

theorem recode_comm :
    (T.embedding J hg).comp (S.recode I hf T J hg covers i) = i.comp (S.embedding I hf) :=
  (S.exists_recode I hf T J hg covers i).choose_spec.1

theorem recode_support (hp : p ∈ I.poset.P) :
    ∅ ∈ dom p ↔ ∅ ∈ dom (apply (S.recode I hf T J hg covers i).fn p) :=
  (S.exists_recode I hf T J hg covers i).choose_spec.2 p hp

/-- The recoding agrees with the ground map on every condition. -/
theorem read_recode (hp : p ∈ I.poset.P) :
    T.read ∅ (apply (S.recode I hf T J hg covers i).fn p) = apply i.fn (S.read ∅ p) := by
  rw [← T.embedding_apply J hg ((S.recode I hf T J hg covers i).apply_mem_P hp),
    ← CompleteEmbedding.comp_apply _ _ hp, S.recode_comm, CompleteEmbedding.comp_apply _ _ hp,
    S.embedding_apply I hf hp]

/-- Pullback of a ground generic agrees with the pullback between presentations. -/
theorem recode_preimage (H : Set ZFSet.{u}) :
    (S.recode I hf T J hg covers i).preimage ((T.embedding J hg).preimage H) =
      (S.embedding I hf).preimage (i.preimage H) := by
  rw [← CompleteEmbedding.preimage_comp, S.recode_comm, CompleteEmbedding.preimage_comp]

end TopologyByExample.Forcing.CaptureIteration.Plan.Seed
