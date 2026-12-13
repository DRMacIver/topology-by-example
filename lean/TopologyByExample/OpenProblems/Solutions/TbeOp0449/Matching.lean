/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rep
public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid
public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Selections

/-!
# A common label for the two matrices

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

open Topology TopologicalSpace

namespace Sky

variable {d : Bool → R → R} {δ η : Bool → ℕ}

private structure Test where
  dom : Set Z
  act : dom → Z
  cont : Continuous act

private def Hits (q : Test) (x y : Z) : Prop :=
  ∃ u : q.dom, u.val = x ∧ q.act u = y

private def single (z : Z) : Test := ⟨univ, fun _ => z, continuous_const⟩

private theorem fromSheet {b : Bool} {s : Set (Sheet d b)}
    (f : s → Sky d δ) (hf : Continuous f) (c : Bool) (m : ℕ) :
    ∃ q : Test, ∀ (v : s) (t : R), f v = node c m t →
      Hits q v.val.val (atGraph d c t) := by
  let A := {v | f v ∈ range (sheet (d := d) δ c m)}
  let p : A → Z := fun v => v.val.val.val
  have hp : IsEmbedding p :=
    IsEmbedding.subtypeVal.comp (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  let e := hp.toHomeomorph
  let g : A → range (sheet (d := d) δ c m) := fun v => ⟨f v.val, v.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  let h := (isEmbedding_sheet (d := d) (δ := δ) c m).toHomeomorph
  refine ⟨⟨range p, fun z => (h.symm (g (e.symm z))).val,
    continuous_subtypeVal.comp (h.symm.continuous.comp (hg.comp e.symm.continuous))⟩, ?_⟩
  intro v t hv
  let x : Sheet d c := ⟨atGraph d c t, mem_range_self _⟩
  let u : A := ⟨v, x, hv.symm⟩
  refine ⟨e u, rfl, ?_⟩
  have he : g u = h x := Subtype.ext hv
  change (h.symm (g (e.symm (e u)))).val = _
  rw [e.symm_apply_apply, he, h.symm_apply_apply]

private def Records (T : Rep d δ η) (Q : Set Test) : Prop :=
  ∀ b n r c m t, node c m t ∈ (T.a (node b n r)).support →
    ∃ q ∈ Q, Hits q (atGraph d b r) (atGraph d c t)

private def Covers (T : Rep d δ η) (A : Set (Sky d δ)) : Prop :=
  ∀ b n r u t, roof u t ∈ (T.a (node b n r)).support → roof u t ∈ A

private def Selected (T : Rep d δ η) : Prop :=
  ∀ b n, ∃ (s : ℕ → Set (Sheet d b)) (f : ∀ k, s k → Sky d δ),
    (∀ k, Continuous (f k)) ∧ ∀ p x, x ∈ (T.a (sheet η b n p)).support →
      ∃ (k : ℕ) (v : s k), v.val = p ∧ f k v = x

private theorem tests (T : Rep d δ η) (hT : Selected T) :
    ∃ (Q : Set Test) (A : Set (Sky d δ)),
      Q.Countable ∧ A.Countable ∧ Records T Q ∧ Covers T A := by
  choose s f hf hr using hT
  choose q hq using fun b n k c m => fromSheet (f b n k) (hf b n k) c m
  let Q := range fun z : Bool × ℕ × ℕ × Bool × ℕ =>
    q z.1 z.2.1 z.2.2.1 z.2.2.2.1 z.2.2.2.2
  let A := ⋃ b, ⋃ n, ⋃ k, {x ∈ range (f b n k) | ∃ u r, x = roof u r}
  refine ⟨Q, A, countable_range _, countable_iUnion fun b => countable_iUnion fun n =>
    countable_iUnion fun k => countable_roof _ (hf b n k), ?_, ?_⟩
  · intro b n r c m t ht
    let z : Sheet d b := ⟨atGraph d b r, mem_range_self _⟩
    obtain ⟨k, v, hv, h⟩ := hr b n z (node c m t) ht
    refine ⟨q b n k c m, ⟨(b, n, k, c, m), rfl⟩, ?_⟩
    have h' := hq b n k c m v t h
    rw [hv] at h'
    exact h'
  · intro b n r u t ht
    let z : Sheet d b := ⟨atGraph d b r, mem_range_self _⟩
    obtain ⟨k, v, _, h⟩ := hr b n z (roof u t) ht
    exact mem_iUnion.mpr ⟨b, mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨k, ⟨v, h⟩, u, t, rfl⟩⟩⟩

private def exclude (S : Rep d η δ) (A : Set (Sky d δ)) : Set Test :=
  ⋃ x ∈ A, ⋃ y ∈ (↑(S.a x).support : Set (Sky d η)),
    range (fun b => single (atGraph d b (label y)))

private theorem countable_exclude (S : Rep d η δ) {A : Set (Sky d δ)}
    (hA : A.Countable) : (exclude S A).Countable :=
  hA.biUnion fun x _ => (S.a x).support.countable_toSet.biUnion fun _ _ => countable_range _

private def Avoid (d : Bool → R → R) (Q : Set Test) (r : R) : Prop :=
  ∀ q ∈ Q, ∀ b, ¬ Hits q (atGraph d b r) (atGraph d (!b) r)

private def Back (d : Bool → R → R) (Q : Set Test) (r : R) : Prop :=
  ∀ q ∈ Q, ∀ p ∈ Q, ∀ b c t,
    Hits q (atGraph d b r) (atGraph d c t) → Hits p (atGraph d c t) (atGraph d b r) →
    b = c ∧ r = t

private theorem feedback_of_tests {T : Rep d δ η} {S : Rep d η δ}
    {Q : Set Test} {A : Set (Sky d δ)} {r : R} (ht : Records T Q) (hs : Records S Q)
    (hc : Covers T A) (he : exclude S A ⊆ Q) (ha : Avoid d Q r) (hb : Back d Q r) :
    Feedback T S r := by
  intro b n x hx m hm
  cases x with
  | node c k t =>
    obtain ⟨q, hq, hi⟩ := ht b n r c k t hx
    obtain ⟨p, hp, hj⟩ := hs c k t b m r hm
    obtain ⟨rfl, rfl⟩ := hb q hq p hp b c t hi hj
    exact ⟨k, rfl⟩
  | roof u t =>
    have hmem : single (atGraph d (!b) r) ∈ exclude S A :=
      mem_iUnion₂.mpr ⟨roof u t, hc b n r u t hx, mem_iUnion₂.mpr
        ⟨node b m r, hm, !b, rfl⟩⟩
    exact (ha _ (he hmem) b ⟨⟨atGraph d b r, mem_univ _⟩, rfl, rfl⟩).elim

private theorem selected (T : Rep d δ η) : Selected T :=
  fun b n => selections T.T T.a T.ha (sheet η b n) (continuous_sheet _ _)

/-- A rigid pair of graphs ensures that at some label there is no crossing and
every two-step return in the support relation stays on that branch and label. -/
theorem matching : ∃ d : Bool → R → R, ∀ (δ η : Bool → ℕ) (T : Rep d δ η) (S : Rep d η δ),
    ∃ r, Separate T r ∧ Feedback T S r ∧ Feedback S T r := by
  obtain ⟨d, hd⟩ := rigid
  refine ⟨d, fun δ η T S => ?_⟩
  obtain ⟨P, A, hp, ha, ht, hc⟩ := tests T (selected T)
  obtain ⟨Q, B, hq, hb, hs, hd'⟩ := tests S (selected S)
  let U := (P ∪ Q) ∪ (exclude S A ∪ exclude T B)
  have hu : U.Countable := (hp.union hq).union
    ((countable_exclude S ha).union (countable_exclude T hb))
  let := hu.to_subtype
  obtain ⟨r, _, hcross, hback⟩ :=
    hd U (fun i => i.val.dom) (fun i => i.val.act) (fun i => i.val.cont)
  have hav : Avoid d U r := by
    rintro q hq' b ⟨x, hx, he⟩
    exact hcross ⟨q, hq'⟩ b x hx he
  have hre : Back d U r := by
    rintro q hq' p hp' b c t ⟨x, hx, he⟩ ⟨y, hy, hf⟩
    exact hback ⟨q, hq'⟩ ⟨p, hp'⟩ b c x y t hx hy (he.trans hy.symm) (hf.trans hx.symm)
  have ht' : Records T U := by
    intro b n r c m t h
    obtain ⟨q, hq', hhit⟩ := ht b n r c m t h
    exact ⟨q, Or.inl (Or.inl hq'), hhit⟩
  have hs' : Records S U := by
    intro b n r c m t h
    obtain ⟨q, hq', hhit⟩ := hs b n r c m t h
    exact ⟨q, Or.inl (Or.inr hq'), hhit⟩
  refine ⟨r, ?_, feedback_of_tests ht' hs' hc (fun _ h => Or.inr (Or.inl h)) hav hre,
    feedback_of_tests hs' ht' hd' (fun _ h => Or.inr (Or.inr h)) hav hre⟩
  intro b n m h
  obtain ⟨q, hq', hhit⟩ := ht' b n r (!b) m r h
  exact hav q hq' b hhit

end Sky

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
