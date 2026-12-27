/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Limit
public import TopologyByExample.Forcing.Capture.Iteration.Pure.OneStep
public import TopologyByExample.Forcing.Model.Elements

/-!
# Pure truth respects complements on every segment

Pure decisions compose by taking the first answer on the shorter segment
and using the answer on the remaining segment to identify its meaning.
At a limit we propagate failures instead.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k f p u s t T E Z d δ : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G : Set ZFSet.{u}}

/-- A decision can be used at an intermediate cut to turn a projected failure
into a projected negative answer. -/
theorem Answers.failure {I : C.Iter f i} {K : C.Iter f δ} (ha : Answers I K) (h : i ⊆ δ)
    (hc : C.Sound f i)
    (hs : C.Pattern i s) (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K.augmented T E)
    (hp : p ∈ I.poset.P) (hf : I.Supported s (C.failure f δ T E i) p t) :
    I.Supported s (C.rho f i δ T (opposite K.augmented T E)) p t := by
  have hN := opposite_code K.augmented hT hE.mem
  refine (I.supported_iff hp hs hc (trans hT ht) (I.rho_code K hT hN.mem)).mpr ?_
  intro G hG hpg
  have hn := (I.seen_failure K h hs hc hT ht hE.mem hG).mp ⟨p, hpg, hf⟩
  exact (I.seen_rho K h hG hs hc hT ht hN.mem).mpr (ha.of_not hs hG hT ht hE hn)

/-- Concatenation preserves pure decision. -/
theorem Mixing.compose_answers {K : C.Iter f k} (B : Mixing K) (I : C.Iter f i)
    (J : C.Iter f j)
    (hij : i ⊆ j) (hjk : j ⊆ k) (hc : C.Sound f k)
    (h₁ : Answers I J) (h₂ : Answers J K) : Answers I K := by
  intro s hs G hG T E t hT ht hE
  rcases h₁ hs hG hT ht (J.rho_code K hT hE.mem) with h | h
  · exact .inl ((B.witness_compose I J hij hjk hc hT ht hE hs).mp h)
  right
  rw [← B.witness_compose I J hij hjk hc hT ht (opposite_code _ hT hE.mem) hs]
  obtain ⟨p, hp, hg, hm, hf⟩ := h
  exact ⟨p, hp, hg, hm, h₂.failure hjk (hc.cut hjk) (hs.tail I.mem J.mem hij) hT ht hE hp
    (by rw [failure, J.neg_eq]; exact hf)⟩

/-- The one-step hypothesis is only needed on `[i, δ)`. This allows the iteration to
start with a forcing which has no notion of pure decision. -/
theorem Mixing.answers_from {K : C.Iter f δ} (B : Mixing K) (I : C.Iter f i) (h : i ⊆ δ)
    (hc : C.Sound f δ)
    (ho : ∀ j, ∀ J : C.Iter f (insert j j), i ⊆ j → insert j j ⊆ δ → Answers J.prev J) :
    Answers I K := by
  induction δ using ZFSet.inductionOn generalizing i with
  | _ δ ih =>
    rcases I.ord.eq_or_mem_of_subset K.ord h with rfl | hi
    · exact answers_self I hc
    by_cases hs : ∃ j, δ = insert j j
    · obtain ⟨j, rfl⟩ := hs
      have hj := ZFSet.mem_insert j j
      have hij : i ⊆ j := (ZFSet.mem_insert_iff.mp hi).elim
        (fun he ↦ he ▸ (fun _ h ↦ h : j ⊆ j)) (K.prev.ord.isTransitive i)
      exact B.compose_answers I K.prev hij (subset_insert_self _) hc
        (ih j hj (K := K.stage _ hj) (fun _ h ↦ B _ (K.ord.isTransitive j hj h)) I hij
          (hc.cut (subset_insert_self _)) (fun k J hik h ↦
          ho k J hik (fun _ hu ↦ subset_insert_self _ (h hu))))
        (ho _ K hij fun _ h ↦ h)
    have hl : ∀ j ∈ δ, insert j j ∈ δ := by
      intro j hj
      have h' : insert j j ⊆ δ := fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim
        (fun he ↦ he ▸ hj) (fun hk ↦ K.ord.isTransitive j hj hk)
      exact ((ZFSet.isOrdinal_succ (K.ord.mem hj)).eq_or_mem_of_subset
        K.ord h').resolve_left fun he ↦ hs ⟨j, he.symm⟩
    refine B.limit_answers_from hl I hi hc fun j hj _ J hij h' ↦ ?_
    have hs := K.ord.isTransitive j hj
    exact ih j hj (K := K.stage _ hj) (fun _ h ↦ B _ (hs h)) J h' (hc.cut hs)
      (fun k J hik h ↦ ho k J (fun _ hu ↦ hik (hij hu)) (fun _ hu ↦ hs (h hu)))

/-- Every segment of the scheduled iteration gives pure answers. -/
theorem Mixing.answers {K : C.Iter f δ} (B : Mixing K) (I : C.Iter f i) (h : i ⊆ δ)
    (hc : C.Sound f δ)
    (ho : ∀ j, ∀ J : C.Iter f (insert j j), insert j j ⊆ δ → Answers J.prev J) :
    Answers I K :=
  B.answers_from I h hc (fun j J _ ↦ ho j J)

/-- Pure truth commutes with complementation at every pair of cuts. -/
theorem Answers.rho_opposite {I : C.Iter f i} {J : C.Iter f j} (ha : Answers I J) (h : i ⊆ j)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code J.augmented T E)
    (hG : IsGeneric I.augmented G) :
    Happens (C.rho f i j T (opposite J.augmented T E)) G t ↔
      ¬ Happens (C.rho f i j T E) G t := by
  obtain ⟨K, H, hK, hH, rfl⟩ := Product.exists_eq_joint hG
  rw [I.happens_rho J h hK hH ht, I.happens_rho J h hK hH ht]
  have hs := pattern_of_generic (C := C) hH
  exact ⟨fun hn hw ↦ I.witness_excludes J h hK hs.fn hE hw hn,
    ha.of_not hs hK hT ht hE⟩

/-- Concatenation of two fan segments. -/
theorem Built.compose_answers {C : Plan M.carrier} (B : C.Built R Z d f k)
    (I : C.Iter f i) (J : C.Iter f j)
    (hij : i ⊆ j) (hjk : j ⊆ k) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (h₁ : Answers I J) (h₂ : Answers J B.iter) : Answers I B.iter :=
  B.mixing.compose_answers I J hij hjk hc h₁ h₂

/-- The pure decision theorem for iterations of fans. -/
theorem Built.answers {C : Plan M.carrier} (B : C.Built R Z d f δ) (I : C.Iter f i)
    (h : i ⊆ δ) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) : Answers I B.iter :=
  B.mixing.answers I h hc fun _ J h ↦ (B.initial J.mem J.ord h).one_answers hc

/-- The complement rule for iterations of fans. -/
theorem Built.rho_opposite {C : Plan M.carrier} (B : C.Built R Z d f j) (I : C.Iter f i)
    (h : i ⊆ j) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code B.iter.augmented T E)
    (hG : IsGeneric I.augmented G) :
    Happens (C.rho f i j T (opposite B.iter.augmented T E)) G t ↔
      ¬ Happens (C.rho f i j T E) G t :=
  (B.answers I h hc).rho_opposite h hT ht hE hG

end Plan

end TopologyByExample.Forcing.CaptureIteration
