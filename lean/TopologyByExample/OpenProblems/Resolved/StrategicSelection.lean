/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import Mathlib.Topology.ClopenBox

/-!
# Strategic selective separability without a Markov strategy

A point is a clopen set of Cantor space with countably many points removed,
leaving a dense subset. The topology records the remaining membership bits
and the clopen upper bounds of the original set.

Compactness of the finite powers lets the second player cover a finite tuple
up to countably many exceptional coordinates. A strategy can keep track of
these exceptions and address them in later rounds. A Markov strategy can be
forced to miss a single coordinate for the whole game.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Resolved.StrategicSelection

noncomputable section

private abbrev A := ℕ → Bool
private abbrev C := Clopens A

private structure Point where
  box : C
  keep : Set A
  sub : keep ⊆ (box : Set A)
  count : ((box : Set A) \ keep).Countable
  witness : ∀ B : C, ¬box ≤ B → ∃ a ∈ keep, a ∉ B

private def full (K : C) : Point :=
  ⟨K, K, subset_rfl, by simp, fun _ h ↦ Set.not_subset.mp h⟩

open Classical in
private def code (x : Point) : C ⊕ A → Bool
  | .inl B => decide (x.box ≤ B)
  | .inr a => decide (a ∈ x.keep)

private instance : TopologicalSpace Point := induced code inferInstance

private theorem embed : IsEmbedding code := by
  refine IsEmbedding.induced fun x y h ↦ ?_
  have he : x.box = y.box := le_antisymm
    (by simpa [code] using congrFun h (.inl y.box))
    (by simpa [code] using (congrFun h (.inl x.box)).symm)
  have hk : x.keep = y.keep := by
    ext a
    simpa [code] using Bool.eq_iff_iff.mp (congrFun h (.inr a))
  cases x
  cases y
  congr

private instance : T3Space Point := embed.t3Space

private def fits (K : C) (M : Finset C) (x : Point) : Prop :=
  x.box ≤ K ∧ ∀ B ∈ M, (x.box ≤ B ↔ K ≤ B)

private def basic (K : C) (M : Finset C) (S : Finset A) : Set Point :=
  {x | fits K M x ∧ (S : Set A) ⊆ x.keep}

private theorem basic_open (K : C) (M : Finset C) (S : Finset A) :
    IsOpen (basic K M S) := by
  have ho (i : C ⊕ A) (b : Bool) : IsOpen {x | code x i = b} :=
    (isOpen_discrete {b}).preimage ((continuous_apply i).comp embed.continuous)
  have he : basic K M S = {x | code x (.inl K) = true} ∩
      (⋂ B ∈ M, {x | code x (.inl B) = code (full K) (.inl B)}) ∩
      ⋂ a ∈ S, {x | code x (.inr a) = true} := by
    ext x
    have he (B : C) : (x.box ≤ B ↔ K ≤ B) ↔
        (code x (.inl B) = code (full K) (.inl B)) := decide_eq_decide.symm
    simp only [basic, mem_ofPred_eq, fits, Set.subset_def, Finset.mem_coe,
      mem_inter_iff, mem_iInter, he]
    simp [code]
  rw [he]
  exact ((ho _ _).inter (isOpen_biInter_finset fun _ _ ↦ ho _ _)).inter
    (isOpen_biInter_finset fun _ _ ↦ ho _ _)

private theorem basic_nonempty {K : C} {M : Finset C} {S : Finset A}
    (hs : (S : Set A) ⊆ K) : (basic K M S).Nonempty :=
  ⟨full K, ⟨le_rfl, fun _ _ ↦ Iff.rfl⟩, hs⟩

/-- Refine finite membership tests by a smaller clopen upper bound,
keeping one witness to each failed clopen test. -/
private theorem refine_open (U : Set Point) (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ (K : C) (M : Finset C) (S : Finset A), (S : Set A) ⊆ K ∧ basic K M S ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hv, rfl⟩ := embed.isInducing.isOpen_iff.mp hu
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp hv _ hx
  let M := {B : C | Sum.inl B ∈ F}
  let T := {a : A | Sum.inr a ∈ F}
  have hm : M.Finite := F.finite_toSet.preimage Sum.inl_injective.injOn
  have ht : T.Finite := F.finite_toSet.preimage Sum.inr_injective.injOn
  let I := {B ∈ M | ¬x.box ≤ B}
  have : Finite I := hm.sep _
  choose w hkeep hmiss using fun B : I ↦ x.witness B.val B.property.2
  let S := T ∩ x.keep ∪ range w
  have hf : S.Finite := (ht.inter_of_left _).union (finite_range w)
  have hsub : S ⊆ x.keep := union_subset inter_subset_right (range_subset_iff.mpr hkeep)
  obtain ⟨K, hk, hSK, hK⟩ := exists_clopen_of_closed_subset_open hf.isClosed
    (x.box.isClopen.isOpen.sdiff (ht.sdiff (t := x.keep)).isClosed)
    (fun a ha ↦ ⟨x.sub (hsub ha), fun h ↦ h.2 (hsub ha)⟩)
  let k : C := ⟨K, hk⟩
  refine ⟨k, hm.toFinset, hf.toFinset, fun a ha ↦ hSK (hf.mem_toFinset.mp ha), ?_⟩
  rintro y ⟨⟨hy, he⟩, hpos⟩
  apply hs
  intro i hi
  suffices h : code y i = code x i by
    rw [h]
    exact (hw i hi).2
  cases i with
  | inl B =>
    apply Bool.eq_iff_iff.mpr
    simp only [code, decide_eq_true_eq]
    rw [he _ (hm.mem_toFinset.mpr hi)]
    constructor
    · intro h
      by_contra h'
      let b : I := ⟨B, hi, h'⟩
      exact hmiss b (h (hSK (Or.inr (mem_range_self b))))
    · exact fun h a ha ↦ h (hK ha).1
  | inr a =>
    apply Bool.eq_iff_iff.mpr
    simp only [code, decide_eq_true_eq]
    refine ⟨fun ha ↦ by_contra fun h ↦ (hK (hy (y.sub ha))).2 ⟨hi, h⟩, fun ha ↦ ?_⟩
    exact hpos (hf.mem_toFinset.mpr (Or.inl ⟨hi, ha⟩))

private theorem dense_iff {D : Set Point} :
    Dense D ↔ ∀ (K : C) (M : Finset C) (S : Finset A), (S : Set A) ⊆ K →
      ∃ x ∈ D, x ∈ basic K M S := by
  constructor
  · intro h K M S hs
    obtain ⟨x, hx, hd⟩ := h.inter_open_nonempty _ (basic_open K M S) (basic_nonempty hs)
    exact ⟨x, hd, hx⟩
  intro h
  refine dense_iff_inter_open.mpr fun U hu hne ↦ ?_
  obtain ⟨K, M, S, hs, hsub⟩ := refine_open U hu hne
  obtain ⟨x, hx, hb⟩ := h K M S hs
  exact ⟨x, hsub hb, hx⟩

/-- On any prescribed countable set avoiding a fixed countable dense
subset, a dense family need only retain finitely many points per member. -/
private theorem sparse_dense {B : Set A} (hb : B.Countable) (hd : Dense Bᶜ) :
    Dense {x : Point | (B ∩ x.keep).Finite} := by
  refine dense_iff.mpr fun K M S hs ↦ ?_
  let T := {a : A | a ∈ K ∧ (a ∉ B ∨ a ∈ S)}
  have hc : ((K : Set A) \ T).Countable := hb.mono fun a ha ↦
    by_contra fun h ↦ ha.2 ⟨ha.1, Or.inl h⟩
  have hw (V : C) (h : ¬K ≤ V) : ∃ a ∈ T, a ∉ V := by
    obtain ⟨a, ha, hb⟩ := hd.inter_open_nonempty _
      (K.isClopen.isOpen.sdiff V.isClopen.isClosed) (Set.not_subset.mp h)
    exact ⟨a, ⟨ha.1, Or.inl hb⟩, ha.2⟩
  refine ⟨⟨K, T, fun _ h ↦ h.1, hc, hw⟩, S.finite_toSet.subset ?_,
    ⟨le_rfl, fun _ _ ↦ Iff.rfl⟩, fun a ha ↦ ⟨hs ha, Or.inr ha⟩⟩
  exact fun _ h ↦ h.2.2.resolve_left (not_not.mpr h.1)

private theorem not_markov : ¬IsMarkovSelectivelySeparable Point := by
  rintro ⟨σ, hσ⟩
  obtain ⟨E, hc, hd⟩ := exists_countable_dense A
  let R (n : ℕ) := {a : A | a ∉ E ∧ ∀ D : Set Point, Dense D → ∃ x ∈ σ n D, a ∈ x.keep}
  have hf (n) : (R n).Finite := by
    by_contra hinf
    let e := Set.Infinite.natEmbedding _ hinf
    let f : ℕ → A := Subtype.val ∘ e
    let B := range f
    let D := {x : Point | (B ∩ x.keep).Finite}
    have hd' : Dense D := sparse_dense (countable_range f) (hd.mono (by
      rintro a ha ⟨i, rfl⟩
      exact (e i).property.1 ha))
    have hs : (σ n D : Set Point) ⊆ D := (hσ (fun _ ↦ D) (fun _ ↦ hd')).1 n
    apply infinite_range_of_injective (Subtype.val_injective.comp e.injective)
    apply ((σ n D).finite_toSet.biUnion fun x hx ↦
      show (B ∩ x.keep).Finite from hs hx).subset
    rintro _ ⟨i, rfl⟩
    obtain ⟨x, hx, ha⟩ := (e i).property.2 D hd'
    exact mem_iUnion₂.mpr ⟨x, hx, mem_range_self i, ha⟩
  obtain ⟨a, ha⟩ : (E ∪ ⋃ n, R n)ᶜ.Nonempty := by
    by_contra h
    have heq : E ∪ ⋃ n, R n = univ :=
      eq_univ_of_forall fun a ↦ by_contra fun ha ↦ h ⟨a, ha⟩
    have : Countable A := countable_univ_iff.mp (heq ▸
      hc.union (countable_iUnion fun n ↦ (hf n).countable))
    obtain ⟨f, h⟩ := exists_surjective_nat A
    obtain ⟨n, hn⟩ := h fun i ↦ !(f i i)
    have he : f n n = !(f n n) := congrFun hn n
    cases hv : f n n <;> simp [hv] at he
  have havoid (n) : ∃ D : Set Point, Dense D ∧ ∀ x ∈ σ n D, a ∉ x.keep := by
    by_contra! hn
    exact ha (Or.inr (mem_iUnion.mpr ⟨n, fun he ↦ ha (Or.inl he), hn⟩))
  choose D hD hav using havoid
  obtain ⟨x, hx, -, hxa⟩ := dense_iff.mp (hσ D hD).2 ⊤ ∅ {a} (fun _ _ ↦ trivial)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact hav n x hn (hxa (by simp))

private structure Request where
  box : C
  tests : Finset C
  fixed : Finset A
  quota : ℕ

private def serves (r : Request) (F : Finset Point) : Prop :=
  ∀ S : Finset A, S.card = r.quota → (S : Set A) ⊆ r.box →
    ∃ x ∈ F, x ∈ basic r.box r.tests r.fixed ∧ (S : Set A) ⊆ x.box

/-- Compactness only covers each tuple by a clopen upper bound.
Membership in the retained set is required for the fixed coordinates. -/
private theorem finite_choice (r : Request) (D : Set Point) (hd : Dense D)
    (hs : (r.fixed : Set A) ⊆ r.box) :
    ∃ F : Finset Point, (F : Set Point) ⊆ D ∧ serves r F := by
  classical
  let P := Fin r.quota → r.box
  have : CompactSpace r.box := isCompact_iff_compactSpace.mp r.box.isClopen.isClosed.isCompact
  let I := D ∩ basic r.box r.tests r.fixed
  let U (x : I) := {p : P | ∀ j, (p j).val ∈ x.val.box}
  have ho (x : I) : IsOpen (U x) := by
    rw [show U x = ⋂ j, {p : P | (p j).val ∈ x.val.box} from by ext; simp [U]]
    exact isOpen_iInter_of_finite fun j ↦ x.val.box.isClopen.isOpen.preimage
      (continuous_subtypeVal.comp (continuous_apply j))
  have hcover : univ ⊆ ⋃ x : I, U x := by
    intro p _
    let T := Finset.univ.image fun i ↦ (p i).val
    have ht : ((r.fixed ∪ T : Finset A) : Set A) ⊆ r.box := by
      intro a ha
      rcases Finset.mem_union.mp ha with ha | ha
      · exact hs ha
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ha
      exact (p i).property
    obtain ⟨x, hx, hm, hp⟩ := dense_iff.mp hd _ r.tests _ ht
    have hi : x ∈ I := ⟨hx, hm, fun _ h ↦ hp (Finset.mem_union_left _ h)⟩
    exact mem_iUnion.mpr ⟨⟨x, hi⟩, fun j ↦ x.sub (hp (Finset.mem_union_right _
      (Finset.mem_image.mpr ⟨j, Finset.mem_univ _, rfl⟩)))⟩
  obtain ⟨J, hj⟩ := isCompact_univ.elim_finite_subcover U ho hcover
  refine ⟨J.image Subtype.val, fun x hx ↦ ?_, ?_⟩
  · obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
    exact i.property.1
  intro S hcard hS
  let e : S ≃ Fin r.quota := Fintype.equivFinOfCardEq (by simpa using hcard)
  let p (i) : r.box := ⟨(e.symm i).val, hS (e.symm i).property⟩
  obtain ⟨x, hx, hp⟩ := mem_iUnion₂.mp (hj (mem_univ p))
  refine ⟨x.val, Finset.mem_image_of_mem _ hx, x.property.2, fun a ha ↦ ?_⟩
  have hi : (e.symm (e ⟨a, ha⟩)).val ∈ x.val.box := hp (e ⟨a, ha⟩)
  simpa using hi

private theorem can_answer (r : Request) (D : Set Point) :
    ∃ F : Finset Point, (F : Set Point) ⊆ D ∧
      (Dense D → (r.fixed : Set A) ⊆ r.box → serves r F) := by
  by_cases h : Dense D ∧ (r.fixed : Set A) ⊆ r.box
  · obtain ⟨F, hf, hs⟩ := finite_choice r D h.1 h.2
    exact ⟨F, hf, fun _ _ ↦ hs⟩
  exact ⟨∅, by simp, fun hd hs ↦ (h ⟨hd, hs⟩).elim⟩

private def answer (r : Request) (D : Set Point) := (can_answer r D).choose

private theorem initial :
    ∃ f : ℕ → Request, ∀ (K : C) (M : Finset C) (k : ℕ), ∃ j, f j = ⟨K, M, ∅, k⟩ := by
  have : Countable C := Clopens.countable_iff_secondCountable.mpr inferInstance
  obtain ⟨e, he⟩ := exists_surjective_nat (C × Finset C × ℕ)
  refine ⟨fun j ↦ ⟨(e j).1, (e j).2.1, ∅, (e j).2.2⟩, fun K M k ↦ ?_⟩
  obtain ⟨j, hj⟩ := he (K, M, k)
  exact ⟨j, by simp [hj]⟩

open Classical in
private def enlarge (r : Request) (a : A) : Request :=
  ⟨r.box, r.tests, insert a r.fixed, r.quota - 1⟩

private theorem children (r : Request) (F : Finset Point) :
    ∃ f : ℕ → Request, ∀ x ∈ F, ∀ a ∈ (x.box : Set A) \ x.keep, ∃ j, f j = enlarge r a := by
  let E := ⋃ x ∈ F, (x.box : Set A) \ x.keep
  have hc : E.Countable := F.finite_toSet.countable.biUnion fun x _ ↦ x.count
  obtain ⟨f, hf⟩ := ((hc.image (enlarge r)).insert r).exists_eq_range
    (Set.insert_nonempty _ _)
  refine ⟨f, fun x hx a ha ↦ ?_⟩
  change enlarge r a ∈ range f
  rw [← hf]
  exact Or.inr (mem_image_of_mem _ (mem_iUnion₂.mpr ⟨x, hx, ha⟩))

private theorem parent_lt {n i : ℕ} (h : n.unpair.1 = i + 1) : i < n := by
  have hle := Nat.left_le_pair n.unpair.1 n.unpair.2
  rwa [Nat.pair_unpair, h] at hle

/-- In rounds indexed by (0, j) take the jth initial request. In round
(i + 1, j) address the jth follow-up from the earlier round i. -/
private def scheduled (D : ℕ → Set Point) (n : ℕ) : Request :=
  match _h : n.unpair.1 with
  | 0 => initial.choose n.unpair.2
  | i + 1 =>
    let r := scheduled D i
    (children r (answer r (D i))).choose n.unpair.2
termination_by n
decreasing_by exact parent_lt _h

private theorem sched_congr {D E : ℕ → Set Point} {n : ℕ}
    (h : ∀ i < n, D i = E i) : scheduled D n = scheduled E n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [scheduled, scheduled]
    split
    · rfl
    · rename_i i hi
      have hlt : i < n := parent_lt hi
      exact congrArg₂ (fun r U ↦ (children r (answer r U)).choose n.unpair.2)
        (ih i hlt (fun j hj ↦ h j (hj.trans hlt))) (h i hlt)

private def respond (L : List (Set Point)) : Finset Point :=
  let D := fun i : ℕ ↦ L[i]?.getD ∅
  answer (scheduled D (L.length - 1)) (D (L.length - 1))

private theorem respond_eq (D : ℕ → Set Point) (n : ℕ) :
    respond ((List.range (n + 1)).map D) = answer (scheduled D n) (D n) := by
  unfold respond
  dsimp only
  rw [List.length_map, List.length_range, Nat.add_sub_cancel]
  congr 1
  · exact sched_congr fun i hi ↦ by simp [List.getElem?_range (show i < n + 1 by omega)]
  · simp

private theorem realize (D : ℕ → Set Point) (hd : ∀ n, Dense (D n))
    {K : C} {M : Finset C} (S T : Finset A)
    (hs : (S : Set A) ⊆ K) (ht : (T : Set A) ⊆ K)
    (hr : ∃ n, scheduled D n = ⟨K, M, T, S.card⟩) :
    ∃ n, ∃ x ∈ answer (scheduled D n) (D n), fits K M x ∧
      (T : Set A) ⊆ x.keep ∧ (S : Set A) ⊆ x.keep := by
  classical
  induction S using Finset.strongInductionOn generalizing T with
  | _ S ih =>
    obtain ⟨n, hn⟩ := hr
    let F := answer (scheduled D n) (D n)
    have hserve : serves (scheduled D n) F :=
      (can_answer (scheduled D n) (D n)).choose_spec.2 (hd n) (by rw [hn]; exact ht)
    rw [hn] at hserve
    obtain ⟨x, hx, ⟨hfit, hkeep⟩, hsub⟩ := hserve S rfl hs
    by_cases hall : (S : Set A) ⊆ x.keep
    · exact ⟨n, x, hx, hfit, hkeep, hall⟩
    obtain ⟨a, ha, hmiss⟩ := Set.not_subset.mp hall
    obtain ⟨j, hj⟩ := (children (scheduled D n) F).choose_spec x hx a ⟨hsub ha, hmiss⟩
    have hnext : scheduled D (Nat.pair (n + 1) j) =
        ⟨K, M, insert a T, (S.erase a).card⟩ := by
      rw [scheduled, Nat.unpair_pair]
      change (children (scheduled D n) F).choose j = _
      rw [hj, hn, Finset.card_erase_of_mem ha]
      rfl
    have ht' : ((insert a T : Finset A) : Set A) ⊆ K := by
      rw [Finset.coe_insert]
      exact insert_subset (hs ha) ht
    obtain ⟨m, y, hy, hfit', hkeep', hsub'⟩ := ih (S.erase a) (Finset.erase_ssubset ha)
      (insert a T) (fun _ h ↦ hs (Finset.mem_erase.mp h).2) ht' ⟨_, hnext⟩
    rw [Finset.coe_insert, insert_subset_iff] at hkeep'
    refine ⟨m, y, hy, hfit', hkeep'.2, fun b hb ↦ ?_⟩
    by_cases h : b = a
    · exact h.symm ▸ hkeep'.1
    exact hsub' (Finset.mem_erase.mpr ⟨h, hb⟩)

private theorem strategic : IsStrategicallySelectivelySeparable Point := by
  refine ⟨respond, fun D hd ↦ ⟨fun n ↦ ?_, dense_iff.mpr fun K M S hs ↦ ?_⟩⟩
  · rw [respond_eq]
    exact (can_answer _ _).choose_spec.1
  obtain ⟨j, hj⟩ := initial.choose_spec K M S.card
  have hinit : scheduled D (Nat.pair 0 j) = ⟨K, M, ∅, S.card⟩ := by
    rw [scheduled, Nat.unpair_pair]
    exact hj
  obtain ⟨n, x, hx, hfit, -, hkeep⟩ :=
    realize D hd S ∅ hs (by simp) ⟨_, hinit⟩
  exact ⟨x, mem_iUnion.mpr ⟨n, by rw [respond_eq]; exact hx⟩, hfit, hkeep⟩

/-- A zero-dimensional Hausdorff counterexample to TBE-OP-2179. -/
public theorem counterexample : ¬SpmGruenhageClontzStrategicallyToMarkovSelectivelySeparable :=
  fun h ↦ not_markov (h Point strategic)

end

end TopologyByExample.OpenProblems.Resolved.StrategicSelection
