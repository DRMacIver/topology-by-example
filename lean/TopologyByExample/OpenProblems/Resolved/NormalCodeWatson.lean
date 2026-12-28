/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeBurke

/-!
# Separating closed discrete sets without collectionwise normality

Separate only partial identities. A point generic in a single fibre avoids all the
model's discrete sets. This gives a repeatable pattern on the family of fibres.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

namespace Watson

/-- Indices for ordered pairs, fibres and points outside the family of fibres. -/
def names : Pt ≃ (Pt × Pt) ⊕ Pt ⊕ Pt := Classical.choice (Cardinal.eq.mp (by
  simp only [mk_sum, mk_prod, sizePt, lift_id, continuum_add_self, continuum_mul_self]))

/-- Only partial identities are eligible for separation. -/
def config : Config where
  preset a x :=
    match names a with
    | .inl (y, z) => if x = y then some 1 else if x = z then some 0 else none
    | .inr (.inl y) => (tag x).map fun j => if j = y then 1 else 0
    | .inr (.inr y) => if tag x = none then (if x = y then some 1 else none) else some 0
  permit f := ∀ x u, f x = some u → x = u
  cuts := False

variable (s : System config)

private theorem t1 : @T1Space Pt s.space := by
  apply s.t1
  intro x y h
  exact ⟨b (names.symm (.inl (x, y))), by simp [s.base_val, config, h.symm]⟩

private theorem hausdorff : @IsCollectionwiseHausdorff Pt s.space := by
  let := s.space
  classical
  intro D hc hd
  let f (x : Pt) := if x ∈ D then some x else none
  have hp : config.permit f := by
    intro x u h
    unfold f at h
    split at h
    · exact Option.some.inj h
    · contradiction
  have hg : guarded s.space f := by
    intro x
    have localize (W : Set Pt) (h : ∀ y ∈ W, y ∈ D → y = x) : W ⊆ {y | agrees f x y} := by
      intro y hy u hu
      by_cases he : y ∈ D
      · rwa [← h y hy he]
      · simp [f, he] at hu
    by_cases hx : x ∈ D
    · obtain ⟨W, hw, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
      exact ⟨W, hw, (show x ∈ W ∩ D by rw [he]; exact mem_singleton _).1,
        localize W fun y hy hy' => mem_singleton_iff.mp (he ▸ (show y ∈ W ∩ D from ⟨hy, hy'⟩))⟩
    · exact ⟨Dᶜ, hc.isOpen_compl, hx, localize _ fun _ hy hy' => (hy hy').elim⟩
  obtain ⟨i, hi⟩ := s.separates f hp hg
  refine ⟨fun x => {y | (s.k i y).2 = some x.val}, fun x => ⟨discrete_open _ _ _, ?_⟩, ?_⟩
  · change (s.k i x).2 = some x.val
    rw [s.value, hi]
    simp [evaluate, f, x.property]
  · intro x y h
    exact disjoint_left.mpr fun _ hx hy => h (Subtype.ext (Option.some.inj
      (Eq.trans (Eq.symm hx) hy)))

private def fibre (u : Pt) := {x | tag x = some u}

private theorem around (x : Pt) :
    ∃ W, IsOpen[s.space] W ∧ x ∈ W ∧ ∀ y ∈ W, ∀ u, tag y = some u → tag x = some u := by
  let := s.space
  cases e : tag x with
  | none =>
    let i := b (names.symm (.inr (.inr x)))
    refine ⟨{y | 0 < (s.k i y).1}, (coord_cont _ _).isOpen_preimage _ isOpen_Ioi, ?_, ?_⟩
    · simp [i, s.base_val, config, e]
    · intro y hy u hu
      simp [i, s.base_val, config, hu] at hy
  | some v =>
    let i := b (names.symm (.inr (.inl v)))
    refine ⟨{y | 0 < (s.k i y).1}, (coord_cont _ _).isOpen_preimage _ isOpen_Ioi, ?_, ?_⟩
    · simp [i, s.base_val, config, e]
    · intro y hy u hu
      by_contra h
      simp [i, s.base_val, config, hu, show u ≠ v from fun h' => h (by rw [h'])] at hy

private theorem discrete : @IsDiscreteFamily Pt s.space Pt fibre := by
  intro x
  obtain ⟨W, ho, hx, h⟩ := around s x
  refine ⟨W, ho, hx, ?_⟩
  rintro i j ⟨y, hy, he⟩ ⟨z, hz, he'⟩
  exact Option.some.inj ((h y hy i he).symm.trans (h z hz j he'))

private theorem closed (u : Pt) : IsClosed[s.space] (fibre u) := by
  let := s.space
  classical
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨W, ho, hm, h⟩ := around s x
  exact ⟨W, fun y hy he => hx (h y hy u he), ho, hm⟩

private def avoid (a : Pt) : Set Pt :=
  insert a (match names a with
    | .inl (y, z) => {y, z}
    | .inr (.inl _) => ∅
    | .inr (.inr y) => {y})

private def ban (C : Set Idx) := ⋃ a ∈ b ⁻¹' C, avoid a

private theorem count_ban {C : Set Idx} (hc : C.Countable) : (ban C).Countable := by
  apply (hc.preimage b_inj).biUnion
  intro a _
  unfold avoid
  split <;> simp

private theorem fresh {C : Set Idx} {z : Pt} (hz : ∀ x ∈ ban C, x < z)
    {a : Pt} (ha : b a ∈ C) : z ∉ avoid a :=
  fun hm => lt_irrefl _ (hz z (mem_biUnion (show a ∈ b ⁻¹' C from ha) hm))

private theorem clear {C : Set Idx} {z : Pt} (hz : ∀ x ∈ ban C, x < z)
    (i : Idx) (hi : i ∈ C) :
    (∀ a, i = b a → config.preset a z = none) ∨
    (tag z ≠ none ∧ ∀ y, tag y = tag z → s.k i z = s.k i y) := by
  by_cases h : ∃ a, i = b a
  · obtain ⟨a, rfl⟩ := h
    have hf := fresh hz hi
    suffices config.preset a z = none ∨
        (tag z ≠ none ∧ ∀ y, tag y = tag z → s.k (b a) z = s.k (b a) y) by
      exact this.imp (fun he _ h' => b_inj h' ▸ he) id
    cases e : names a with
    | inl p =>
      obtain ⟨x, y⟩ := p
      simp [avoid, e] at hf
      left
      simp [config, e, hf.2.1, hf.2.2]
    | inr p =>
      cases p with
      | inl x =>
        cases ht : tag z with
        | none => left; simp [config, e, ht]
        | some u =>
          exact Or.inr ⟨by simp, fun y he => by simp [s.base_val, config, e, ht, he]⟩
      | inr x =>
        have hne : z ≠ x := fun h => hf (by simp [avoid, e, h])
        cases ht : tag z with
        | none => left; simp [config, e, ht, hne]
        | some u =>
          exact Or.inr ⟨by simp, fun y he => by simp [s.base_val, config, e, ht, he]⟩
  · exact Or.inl fun a e => (h ⟨a, e⟩).elim

private theorem onFibre (u : Pt) (M : Set Idx) (hm : M.Countable) :
    ∃ z, tag z = some u ∧ ∀ i ∈ M, (s.k i z).2 = none := by
  have hn : ¬config.cuts := id
  obtain ⟨F, hg, _⟩ := s.guards hn (fibre u) (fun _ => univ)
    (fun _ => @isOpen_univ Pt s.space) (fun _ => mem_univ _) id
  obtain ⟨d, hd⟩ := s.scheme hn F _ hg.toReady M hm
  obtain ⟨z, ht, hz, hv, he⟩ := d.zero (some u) _ (count_ban d.count)
  have gen : d.Generic z := by
    refine ⟨fun i hi => ?_, hv⟩
    exact (clear s hz i hi).imp id fun h y hy => h.2 y (Eq.trans hy ht.symm)
  have hsmall := hg.small d gen ht fun i hi => congrArg Prod.snd (he i hi)
  refine ⟨z, ht, fun i hi => ?_⟩
  cases e : (s.k i z).2 with
  | none => rfl
  | some x =>
    have hx := hsmall i (hd hi) x e
    have hne := fresh hz (d.sub hx)
    rw [s.value, he i (hd hi)] at e
    have hg' := s.valid i
    cases hr : s.rule i <;> simp only [hr, evaluate, Option.or_none] at e hg'
    case sep f => exact (hne (Or.inl (hg'.1 z x e))).elim
    all_goals contradiction

private theorem not_cwn : ¬ @IsCollectionwiseNormal Pt s.space := by
  let := s.space
  classical
  intro h
  obtain ⟨U, hu, hdis⟩ := h Pt fibre (closed s) (discrete s)
  let l (x : Pt) := (tag x).getD x
  let W (x : Pt) := if tag x = none then univ else U (l x)
  have ho (x : Pt) : IsOpen (W x) := by
    unfold W
    split
    · exact isOpen_univ
    · exact (hu _).1
  have hm (x : Pt) : x ∈ W x := by
    cases e : tag x with
    | none => simp [W, e]
    | some u => simpa [W, e, l] using (hu u).2 (show x ∈ fibre u from e)
  have hn : ¬config.cuts := id
  obtain ⟨F, hg, hb⟩ := s.guards hn {x | tag x ≠ none} W ho hm l
  let w := Classical.arbitrary Pt
  obtain ⟨d, hd⟩ := s.scheme hn F _ hg.toReady {b w} (countable_singleton _)
  have hc := d.count.mono d.sub
  obtain ⟨u, hu'⟩ := manyPt _ (hc.preimage b_inj)
  obtain ⟨z, ht, he⟩ := onFibre s u d.M hc
  have hA : z ∈ F.A (b w) := by rw [hg.all]; simp [ht]
  have hL : b (F.label (b w) z) ∉ d.M := by
    rw [(hb _ _).1]
    simpa [l, ht] using (show b u ∉ d.M from hu')
  have hp := d.refl (b w) (hd (mem_singleton _)) z hA hL (by
    intro i t hmem hi j hj
    have hh := (hg.centre (b w) z i t hmem).2.trans hj
    rw [he i hi] at hh
    contradiction)
  obtain ⟨y, hy, hy'⟩ := d.use _ hp
  choose v hv using s.possible hn (F.fin (b w) z) (hg.centre (b w) z)
  obtain ⟨q, hq, hq', hfree⟩ := realize d.C d.count
    (fun i => if i ∈ d.M then v i else d.v i) none _ (count_ban d.count)
  have hcl (i : Idx) (hi : i ∈ d.C) : s.clear i q :=
    (clear s hq' i hi).resolve_right fun h => h.1 hq
  have hmem (n : ℕ) : q ∈ U (F.label (b w) (y n)) := by
    have hyA := (hy' n).1
    change y n ∈ F.A (b w) at hyA
    rw [hg.all] at hyA
    have hyW := (hb w (y n)).2 ((hy' n).2 q (fun i hi => Or.inl (hcl i hi))
      (fun i hi hn => (hfree i hi).trans (ite_eq_right hn)) (by
        intro i t htest
        have hi : i ∈ d.M := htest.2
        right
        refine ⟨hcl i (d.sub hi), ?_⟩
        rw [hfree _ (d.sub hi), ite_eq_left hi]
        exact hv i t htest.1))
    rw [(hb _ _).1]
    exact (ite_eq_right (show tag (y n) ≠ none from hyA) : W (y n) = _) ▸ hyW
  exact disjoint_left.mp (hdis (hy.ne Nat.zero_ne_one)) (hmem 0) (hmem 1)

end Watson

/-- A perfectly normal collectionwise Hausdorff space need not be collectionwise normal. -/
theorem op0964 : PearlTopologyProceedings1.PearlE09PerfectlyNormalCwhNonCwnZfc := by
  obtain ⟨s⟩ := system_exists Watson.config
  exact ⟨Pt, s.space, s.perfect, Watson.t1 s, Watson.hausdorff s, Watson.not_cwn s⟩

end TopologyByExample.OpenProblems.Resolved.CodedSpaces
