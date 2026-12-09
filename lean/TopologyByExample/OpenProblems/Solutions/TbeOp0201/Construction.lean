/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.Fusion
public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.Plant
public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.Bridge

/-!
# The construction when `𝔡 ≤ 𝔞`

Well-order the trees on `ℕ` in type `𝔠`. By recursion along this order, at the stage of a tree
`T` that is positive for the family built so far, choose a branch of `T` with positive range and
add countably many new members inside that range. Every family built before a stage is good and
has fewer than `𝔠` members. The resulting family is almost disjoint; every positive tree has a
branch whose range contains infinitely many members, hence is positive; and applying this to the
tree of finite sequences from an infinite set almost disjoint from every member shows that the
family is maximal.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal Ordinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

section Construction

variable {S : Ordinal.{0} → Set ℕ}

/-- One stage: a branch of a positive tree and countably many new members inside its range. -/
theorem exists_stage (hS : OmegaSplitting S)
    (hda : CardinalCharacteristics.dominatingNumber ≤ almostDisjointNumber)
    {G : Set (Set ℕ × Code)} (hG : GoodFam S G) (hsm : SmallFam G) {T : Set (List ℕ)}
    (hT : IsTree T) (hpos : ∀ s ∈ T, ¬ InIdeal (fam G) (succSet T s)) :
    ∃ k : ℕ → Set ℕ × Code, GoodFam S (G ∪ range k) ∧ Function.Injective (fun n => (k n).1) ∧
      ∃ f, IsBranch T f ∧ ∀ n, (k n).1 ⊆ range f := by
  obtain ⟨f, hf, hfpos⟩ := exists_positive_branch hS hda hG hsm hT hpos
  obtain ⟨k, hk1, hk2, hk3⟩ := exists_plant hS hda hG hsm hfpos
  exact ⟨k, hk1, hk2, f, hf, hk3⟩

variable (S) in
/-- The condition under which the stage of `T` acts on the family `B`. -/
def StageCond (B : Set (Set ℕ × Code)) (T : Set (List ℕ)) : Prop :=
  GoodFam S B ∧ SmallFam B ∧ IsTree T ∧ ∀ s ∈ T, ¬ InIdeal (fam B) (succSet T s)

open Classical in
variable (S) in
/-- The new pairs added at the stage of `T` to the family `B`. -/
noncomputable def stageFn (hS : OmegaSplitting S)
    (hda : CardinalCharacteristics.dominatingNumber ≤ almostDisjointNumber)
    (B : Set (Set ℕ × Code)) (T : Set (List ℕ)) : Option (ℕ → Set ℕ × Code) :=
  if h : StageCond S B T then
    some (Classical.choose (exists_stage hS hda h.1 h.2.1 h.2.2.1 h.2.2.2))
  else none

theorem stageFn_spec {hS : OmegaSplitting S}
    {hda : CardinalCharacteristics.dominatingNumber ≤ almostDisjointNumber}
    {B : Set (Set ℕ × Code)} {T : Set (List ℕ)} {k : ℕ → Set ℕ × Code}
    (h : stageFn S hS hda B T = some k) :
    GoodFam S (B ∪ range k) ∧ Function.Injective (fun n => (k n).1) ∧
      ∃ f, IsBranch T f ∧ ∀ n, (k n).1 ⊆ range f := by
  unfold stageFn at h
  split_ifs at h with hc
  · cases h
    exact Classical.choose_spec (exists_stage hS hda hc.1 hc.2.1 hc.2.2.1 hc.2.2.2)

theorem stageFn_isSome {hS : OmegaSplitting S}
    {hda : CardinalCharacteristics.dominatingNumber ≤ almostDisjointNumber}
    {B : Set (Set ℕ × Code)} {T : Set (List ℕ)} (h : StageCond S B T) :
    ∃ k, stageFn S hS hda B T = some k := by
  unfold stageFn
  simp [h]

/-- The tree of finite sequences with entries in `X`. -/
def seqTree (X : Set ℕ) : Set (List ℕ) := {l | ∀ x ∈ l, x ∈ X}

theorem seqTree_isTree (X : Set ℕ) : IsTree (seqTree X) :=
  ⟨fun _ h => absurd h List.not_mem_nil, fun _ _ h x hx => h x (List.mem_append_left _ hx)⟩

theorem subset_succSet_seqTree {X : Set ℕ} {s : List ℕ} (hs : s ∈ seqTree X) :
    X ⊆ succSet (seqTree X) s := by
  intro k hk x hx
  rcases List.mem_append.1 hx with h | h
  · exact hs x h
  · rw [List.mem_singleton.1 h]; exact hk

theorem range_subset_of_isBranch_seqTree {X : Set ℕ} {f : ℕ → ℕ} (hf : IsBranch (seqTree X) f) :
    range f ⊆ X := by
  rintro _ ⟨n, rfl⟩
  exact hf (n + 1) (f n) (by rw [pre_succ]; simp)

/-- **The case `𝔡 ≤ 𝔞`.** There is a `⁺`-Ramsey MAD family. -/
theorem exists_mad_plusRamsey_of_le
    (hda : CardinalCharacteristics.dominatingNumber ≤ almostDisjointNumber) :
    ∃ 𝒜, IsMADFamily 𝒜 ∧ PlusRamsey 𝒜 := by
  classical
  obtain ⟨S, hS⟩ := exists_omega_splitting
  obtain ⟨r, hwo, hr⟩ := Cardinal.exists_ord_eq (Set (List ℕ))
  have hmkTr : #(Set (List ℕ)) = 𝔠 := by
    rw [mk_set, mk_list_eq_aleph0, two_power_aleph0]
  have hseg : ∀ x, #{y // r y x} < 𝔠 := fun x => by
    rw [← Ordinal.card_typein, ← hmkTr]
    exact Cardinal.card_typein_lt x hr
  have hwf : WellFounded r := hwo.wf
  let N : Set (List ℕ) → Option (ℕ → Set ℕ × Code) := hwf.fix fun x IH =>
    stageFn S hS hda {q | ∃ y, ∃ h : r y x, ∃ k, IH y h = some k ∧ q ∈ range k} x
  let newSet : Set (List ℕ) → Set (Set ℕ × Code) := fun y =>
    {q | ∃ k, N y = some k ∧ q ∈ range k}
  let Bef : Set (List ℕ) → Set (Set ℕ × Code) := fun x =>
    {q | ∃ y, ∃ _ : r y x, ∃ k, N y = some k ∧ q ∈ range k}
  have hN : ∀ x, N x = stageFn S hS hda (Bef x) x := fun x => hwf.fix_eq _ x
  have hnew : ∀ y k, N y = some k → newSet y = range k := by
    intro y k hk
    ext q
    constructor
    · rintro ⟨k', hk', hq⟩
      rw [hk] at hk'
      cases hk'
      exact hq
    · exact fun hq => ⟨k, hk, hq⟩
  -- the families before each stage are small
  have hsmall : ∀ x, SmallFam (Bef x) := by
    intro x
    let d : Set ℕ × Code := (∅, (0, fun _ => false))
    refine ⟨{y // r y x} × ℕ, fun p => (N p.1.val).elim d fun k => k p.2, ?_, ?_⟩
    · rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_nat]
      exact mul_lt_of_lt aleph0_lt_continuum.le (hseg x) aleph0_lt_continuum
    · rintro q ⟨y, hy, k, hk, n, rfl⟩
      exact ⟨(⟨y, hy⟩, n), by simp [hk]⟩
  -- two new members lie in a common family `Bef z ∪ newSet z`
  have hpair : ∀ y y', ∀ q ∈ newSet y, ∀ q' ∈ newSet y', ∃ z, q ∈ Bef z ∪ newSet z ∧
      q' ∈ Bef z ∪ newSet z ∧ (z = y ∨ z = y') := by
    intro y y' q hq q' hq'
    rcases trichotomous_of r y y' with h | rfl | h
    · exact ⟨y', Or.inl ⟨y, h, hq⟩, Or.inr hq', Or.inr rfl⟩
    · exact ⟨y, Or.inr hq, Or.inr hq', Or.inl rfl⟩
    · exact ⟨y, Or.inr hq, Or.inl ⟨y', h, hq'⟩, Or.inl rfl⟩
  have hgood : ∀ x, GoodFam S (Bef x) ∧ GoodFam S (Bef x ∪ newSet x) := by
    intro x
    refine WellFounded.induction hwf
      (C := fun x => GoodFam S (Bef x) ∧ GoodFam S (Bef x ∪ newSet x)) x fun x ih => ?_
    have hB : GoodFam S (Bef x) := GoodFam.of_pairs fun q hq q' hq' => by
      obtain ⟨y, hy, hqy⟩ := hq
      obtain ⟨y', hy', hqy'⟩ := hq'
      obtain ⟨z, h1, h2, hz⟩ := hpair y y' q hqy q' hqy'
      have hzx : r z x := by rcases hz with rfl | rfl <;> assumption
      exact ⟨_, (ih z hzx).2, h1, h2⟩
    refine ⟨hB, ?_⟩
    cases hNx : N x with
    | none =>
      have : newSet x = ∅ := by
        ext q
        simp only [newSet, hNx, mem_ofPred_eq, reduceCtorEq, false_and, exists_false,
          mem_empty_iff_false]
      rw [this, union_empty]
      exact hB
    | some k =>
      rw [hnew x k hNx]
      exact (stageFn_spec ((hN x).symm.trans hNx)).1
  -- the final family
  let Tot : Set (Set ℕ × Code) := {q | ∃ y, q ∈ newSet y}
  have hTot : GoodFam S Tot := GoodFam.of_pairs fun q hq q' hq' => by
    obtain ⟨y, hqy⟩ := hq
    obtain ⟨y', hqy'⟩ := hq'
    obtain ⟨z, h1, h2, -⟩ := hpair y y' q hqy q' hqy'
    exact ⟨_, (hgood z).2, h1, h2⟩
  set 𝒜 := fam Tot with h𝒜
  have had : PairwiseAD 𝒜 := hTot.pairwiseAD
  have hmem : ∀ A ∈ 𝒜, A.Infinite := by
    rintro _ ⟨q, hq, rfl⟩
    exact hTot.inf q hq
  have hBefTot : ∀ x, Bef x ⊆ Tot := fun x q ⟨y, _, h⟩ => ⟨y, h⟩
  have hrange : ∀ y k, N y = some k → Function.Injective (fun n => (k n).1) ∧
      ∀ n, (k n).1 ∈ 𝒜 := fun y k hk =>
    ⟨(stageFn_spec ((hN y).symm.trans hk)).2.1, fun n => ⟨k n, ⟨y, k, hk, n, rfl⟩, rfl⟩⟩
  -- the stage of a positive tree
  have hkey : ∀ T, IsTree T → (∀ s ∈ T, ¬ InIdeal 𝒜 (succSet T s)) →
      ∃ (k : ℕ → Set ℕ × Code) (f : ℕ → ℕ), IsBranch T f ∧
        Function.Injective (fun n => (k n).1) ∧ ∀ n, (k n).1 ∈ 𝒜 ∧ (k n).1 ⊆ range f := by
    intro T hT hpos
    have hcond : StageCond S (Bef T) T := ⟨(hgood T).1, hsmall T, hT, fun s hs h =>
      hpos s hs (h.mono_family (image_mono (hBefTot T)))⟩
    obtain ⟨k, hk⟩ := stageFn_isSome (hS := hS) (hda := hda) hcond
    have hNT : N T = some k := (hN T).trans hk
    obtain ⟨-, -, f, hf, hsub⟩ := stageFn_spec hk
    exact ⟨k, f, hf, (hrange T k hNT).1, fun n => ⟨(hrange T k hNT).2 n, hsub n⟩⟩
  have hR : PlusRamsey 𝒜 := by
    intro T hT hpos
    obtain ⟨k, f, hf, hinj, hk⟩ := hkey T hT hpos
    refine ⟨f, hf, not_inIdeal_of_seq had hinj (fun n => (hk n).1) fun n => ?_⟩
    rw [inter_eq_right.2 (hk n).2]
    exact hmem _ (hk n).1
  have hmax : ∀ X : Set ℕ, X.Infinite → ∃ A ∈ 𝒜, (X ∩ A).Infinite := by
    intro X hX
    by_contra hcon
    push Not at hcon
    have hXpos : ¬ InIdeal 𝒜 X := not_inIdeal_of_ad hX hcon
    obtain ⟨k, f, hf, hinj, hk⟩ := hkey (seqTree X) (seqTree_isTree X) fun s hs h =>
      hXpos (h.mono (subset_succSet_seqTree hs))
    have hsub : (k 0).1 ⊆ X := (hk 0).2.trans (range_subset_of_isBranch_seqTree hf)
    have := hcon _ (hk 0).1
    rw [inter_eq_right.2 hsub] at this
    exact hmem _ (hk 0).1 this
  have hinf : 𝒜.Infinite := by
    by_cases hU : InIdeal 𝒜 univ
    · obtain ⟨F, hF, hfin⟩ := hU
      obtain ⟨A, hA⟩ : F.Nonempty := by
        by_contra h
        rw [Finset.not_nonempty_iff_eq_empty] at h
        subst h
        exact infinite_univ (by simpa using hfin)
      obtain ⟨q, ⟨y, k, hk, n, rfl⟩, -⟩ := hF hA
      obtain ⟨hinj, hk𝒜⟩ := hrange y k hk
      exact (infinite_range_of_injective hinj).mono (by rintro _ ⟨n, rfl⟩; exact hk𝒜 n)
    · obtain ⟨k, f, -, hinj, hk⟩ := hkey (seqTree univ) (seqTree_isTree univ) fun s hs h =>
        hU (h.mono (subset_succSet_seqTree hs))
      exact (infinite_range_of_injective hinj).mono (by rintro _ ⟨n, rfl⟩; exact (hk n).1)
  exact ⟨𝒜, isMADFamily_of hinf hmem had hmax, hR⟩

end Construction

/-- **Guzmán-González.** There is a `⁺`-Ramsey MAD family. -/
theorem exists_mad_plusRamsey : ∃ 𝒜, IsMADFamily 𝒜 ∧ PlusRamsey 𝒜 := by
  rcases lt_or_ge almostDisjointNumber CardinalCharacteristics.dominatingNumber with h | h
  · exact exists_mad_plusRamsey_of_lt h
  · exact exists_mad_plusRamsey_of_le h

end TopologyByExample.OpenProblems.Solutions.TbeOp0201
