/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0587.Base

/-!
# Inverse limits of marked compact sets

The spaces in the inverse system need no surjectivity hypothesis on their bonding maps.
A coherent family of compact sets does give surjections on those sets. Compactness then
supplies compatible points with any specified coordinate. Conversely each compact set of
threads is recovered from all of its coordinate projections.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function

variable {I : Type} [Preorder I] {X : I → Type}
  (p : ∀ i j : I, i ≤ j → X j → X i)

/-- The space of coherent points for the bonding maps `p`. -/
abbrev Thread := {x : ∀ i, X i // ∀ i j h, p i j h (x j) = x i}

/-- Projection from the space of coherent points to one stage. -/
def proj (i : I) (x : Thread p) : X i := x.val i

variable [∀ i, TopologicalSpace (X i)]

private theorem continuous_proj (i : I) : Continuous (proj p i) :=
  (continuous_apply i).comp continuous_subtypeVal

variable {p}
  (hI : ∀ i j : I, ∃ k, i ≤ k ∧ j ≤ k)
  (hp : ∀ i j h, Continuous (p i j h))
  (hc : ∀ i j k hij hjk, p i j hij ∘ p j k hjk = p i k (hij.trans hjk))

section

variable [∀ i, CompactSpace (X i)] [∀ i, T2Space (X i)]

include hp in
private theorem compact_thread : CompactSpace (Thread p) := by
  suffices h : IsClosed {x : ∀ i, X i | ∀ i j h, p i j h (x j) = x i} from
    h.isClosedEmbedding_subtypeVal.compactSpace
  simp only [Set.ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun h ↦
    isClosed_eq ((hp i j h).comp (continuous_apply j)) (continuous_apply i)

include hI hp hc in
private theorem lift_point (A : ∀ i, NonemptyCompacts (X i))
    (hA : ∀ i j h, p i j h '' (A j : Set (X j)) = (A i : Set (X i)))
    (j : I) (a : X j) (ha : a ∈ A j) :
    ∃ x : Thread p, (∀ i, x.val i ∈ A i) ∧ x.val j = a := by
  classical
  have : Nonempty I := ⟨j⟩
  let S (k : I) : Set (∀ i, X i) := {x | x j = a ∧
      ∀ l, l ≤ k → x l ∈ A l ∧ ∀ i (hil : i ≤ l), p i l hil (x l) = x i}
  have hs : ∀ k, IsClosed (S k) := by
    intro k
    simp only [S, Set.ofPred_and, Set.ofPred_forall]
    apply IsClosed.inter (isClosed_eq (continuous_apply j) continuous_const)
    refine isClosed_iInter fun l ↦ isClosed_iInter fun _ ↦ ?_
    apply IsClosed.inter ((A l).isCompact.isClosed.preimage (continuous_apply l))
    exact isClosed_iInter fun i ↦ isClosed_iInter fun h ↦
      isClosed_eq ((hp i l h).comp (continuous_apply l)) (continuous_apply i)
  have hanti : Antitone S := fun _ _ h _ hx ↦
    ⟨hx.1, fun l hl ↦ hx.2 l (hl.trans h)⟩
  have hd : Directed (· ⊇ ·) S := by
    intro k l
    obtain ⟨m, hkm, hlm⟩ := hI k l
    exact ⟨m, hanti hkm, hanti hlm⟩
  have hn : ∀ k, (S k).Nonempty := by
    intro k
    obtain ⟨m, hjm, hkm⟩ := hI j k
    have hal : a ∈ p j m hjm '' (A m : Set (X m)) := by rw [hA]; exact ha
    obtain ⟨b, hb, hba⟩ := hal
    let x (i : I) : X i := if h : i ≤ m then p i m h b else (A i).nonempty.choose
    refine ⟨x, ?_, fun l hl ↦ ?_⟩
    · exact (dite_eq_left hjm).trans hba
    have hlm := hl.trans hkm
    have hxl : x l = p l m hlm b := dite_eq_left hlm
    constructor
    · change x l ∈ (A l : Set (X l))
      rw [hxl, ← hA l m hlm]
      exact mem_image_of_mem _ hb
    · intro i hil
      have hxi : x i = p i m (hil.trans hlm) b := dite_eq_left _
      rw [hxi, hxl]
      exact congrFun (hc i l m hil hlm) b
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    S hd hn (fun k ↦ (hs k).isCompact) hs
  have h := mem_iInter.mp hx
  exact ⟨⟨x, fun i l hil ↦ ((h l).2 l le_rfl).2 i hil⟩,
    fun i ↦ ((h i).2 i le_rfl).1, (h j).1⟩

end

section

variable [∀ i, T2Space (X i)]

include hI in
private theorem mem_of_projections (K : NonemptyCompacts (Thread p)) (x : Thread p)
    (hx : ∀ i, x.val i ∈ proj p i '' (K : Set (Thread p))) : x ∈ K := by
  cases isEmpty_or_nonempty I with
  | inl h =>
    obtain ⟨y, hy⟩ := K.nonempty
    have hxy : x = y := Subtype.ext (funext fun i ↦ isEmptyElim i)
    exact hxy.symm ▸ hy
  | inr h =>
    let S (i : I) := (K : Set (Thread p)) ∩ {y | proj p i y = x.val i}
    have hs (i : I) : IsCompact (S i) :=
      K.isCompact.inter_right (isClosed_eq (continuous_proj p i) continuous_const)
    have hn (i : I) : (S i).Nonempty := by
      obtain ⟨y, hy, he⟩ := hx i
      exact ⟨y, hy, he⟩
    have hanti : Antitone S := by
      intro i j hij y hy
      have he : y.val j = x.val j := hy.2
      exact ⟨hy.1, (y.property i j hij).symm.trans
        ((congrArg (p i j hij) he).trans (x.property i j hij))⟩
    have hd : Directed (· ⊇ ·) S := by
      intro i j
      obtain ⟨k, hi, hj⟩ := hI i j
      exact ⟨k, hanti hi, hanti hj⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      S hd hn hs (fun i ↦ (hs i).isClosed)
    have hall := mem_iInter.mp hy
    have he : y = x := Subtype.ext (funext fun i ↦ (hall i).2)
    exact he ▸ (hall h.some).1

include hI in
private theorem injective_projections (D : Type) :
    Injective (fun z : Obj D (Thread p) ↦ fun i ↦ act D (proj p i) z) := by
  intro z w h
  refine Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))
  · apply NonemptyCompacts.ext
    have he (i : I) : proj p i '' (z.val.1 d : Set (Thread p)) =
        proj p i '' (w.val.1 d : Set (Thread p)) := by
      have hi := congrArg (fun v : Obj D (X i) ↦ v.val.1 d) (congrFun h i)
      simp only [act_sets (continuous_proj p i)] at hi
      exact congrArg (fun K : NonemptyCompacts (X i) ↦ (K : Set (X i))) hi
    apply Set.Subset.antisymm
    · intro x hx
      apply mem_of_projections hI (w.val.1 d) x
      intro i
      rw [← he i]
      exact mem_image_of_mem _ hx
    · intro x hx
      apply mem_of_projections hI (z.val.1 d) x
      intro i
      rw [he i]
      exact mem_image_of_mem _ hx
  · refine Subtype.ext (funext fun i ↦ ?_)
    have hi := congrArg (fun v : Obj D (X i) ↦ v.val.2 n) (congrFun h i)
    simpa only [act_marks (continuous_proj p i), proj] using hi

end

/-- Direct images commute with composition. -/
theorem act_comp (D : Type) {M N P : Type} [TopologicalSpace M] [TopologicalSpace N]
    [TopologicalSpace P] {f : M → N} {g : N → P} (hf : Continuous f) (hg : Continuous g) :
    act D (g ∘ f) = act D g ∘ act D f := by
  funext z
  refine Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))
  · simp only [Function.comp_apply, act_sets (hg.comp hf), act_sets hf, act_sets hg,
      NonemptyCompacts.map_comp g f hg hf]
  · simp only [Function.comp_apply, act_marks (hg.comp hf), act_marks hg, act_marks hf]

variable [∀ i, CompactSpace (X i)] [∀ i, T2Space (X i)]

include hI hp hc in
private theorem range_projections (D : Type) :
    range (fun z : Obj D (Thread p) ↦ fun i ↦ act D (proj p i) z) =
      {y : ∀ i, Obj D (X i) | ∀ i j h, act D (p i j h) (y j) = y i} := by
  ext y
  constructor
  · rintro ⟨z, rfl⟩ i j hij
    have he : p i j hij ∘ proj p j = proj p i := funext fun x ↦ x.property i j hij
    change (act D (p i j hij) ∘ act D (proj p j)) z = act D (proj p i) z
    rw [← act_comp D (continuous_proj p j) (hp i j hij), he]
  · intro hy
    have : CompactSpace (Thread p) := compact_thread hp
    let m (n : ℕ) : Thread p :=
      ⟨fun i ↦ (y i).val.2 n, fun i j h ↦ (act_marks (hp i j h) (y j) n).symm.trans
        (congrArg (fun w : Obj D (X i) ↦ w.val.2 n) (hy i j h))⟩
    let A (d : D) (i : I) := (y i).val.1 d
    have hA (d : D) (i j : I) (h : i ≤ j) :
        p i j h '' (A d j : Set (X j)) = (A d i : Set (X i)) := by
      have hK := (act_sets (hp i j h) (y j) d).symm.trans
        (congrArg (fun w : Obj D (X i) ↦ w.val.1 d) (hy i j h))
      exact congrArg (fun K : NonemptyCompacts (X i) ↦ (K : Set (X i))) hK
    let K (d : D) : NonemptyCompacts (Thread p) :=
      { carrier := {x | ∀ i, x.val i ∈ A d i}
        isCompact' := by
          simp only [Set.ofPred_forall]
          exact (isClosed_iInter fun i ↦
            (A d i).isCompact.isClosed.preimage (continuous_proj p i)).isCompact
        nonempty' := ⟨m 0, fun i ↦ (y i).property d 0⟩ }
    let z : Obj D (Thread p) := ⟨(K, m), fun d n i ↦ (y i).property d n⟩
    refine ⟨z, funext fun i ↦ Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))⟩
    · rw [act_sets (continuous_proj p i)]
      apply NonemptyCompacts.ext
      change proj p i '' (K d : Set (Thread p)) = (A d i : Set (X i))
      refine Set.Subset.antisymm ?_ (fun a ha ↦ ?_)
      · rintro _ ⟨x, hx, rfl⟩
        exact hx i
      · exact lift_point hI hp hc (A d) (hA d) i a ha
    · exact act_marks (continuous_proj p i) z n

include hI hp hc in
/-- The marked compact-set construction commutes with limits over directed preorders. -/
theorem preserves_limits (D : Type) :
    IsEmbedding (fun z : Obj D (Thread p) ↦ fun i ↦ act D (proj p i) z) ∧
    range (fun z : Obj D (Thread p) ↦ fun i ↦ act D (proj p i) z) =
      {y : ∀ i, Obj D (X i) | ∀ i j h, act D (p i j h) (y j) = y i} := by
  have : CompactSpace (Thread p) := compact_thread hp
  have := compactSpace_obj D (Thread p)
  have h : Continuous (fun z : Obj D (Thread p) ↦ fun i ↦ act D (proj p i) z) :=
    continuous_pi fun i ↦ continuous_act D (continuous_proj p i)
  exact ⟨(h.isClosedEmbedding (injective_projections hI D)).isEmbedding,
    range_projections hI hp hc D⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0587
