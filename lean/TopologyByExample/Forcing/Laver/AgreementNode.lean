/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Combinatorics.ListThinning
public import TopologyByExample.Forcing.Laver.Decision
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Towers
public import TopologyByExample.Forcing.MartinAxiom.Unions
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Avoiding decisions throughout a Laver tree

Suppose that at each successor of a node a pure extension decides a bounded list of possible values.
The deciding conditions can be thinned and joined so that each member of a separated family, apart
from boundedly many, misses the decisions on all sufficiently large retained successors. Fusion
applies this at every splitting node, with one exceptional set which is countable in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Choosing successor labels and Laver conditions

First select a label of bounded size at each immediate successor
where it is needed. On any retained set of successors a second
internal selector gives corresponding conditions. -/

section

variable {T t D A B S b : ZFSet.{u}}

/-- Extending a fixed sequence at its next coordinate is bounded-definable. -/
theorem delta0_snoc (ht : t ∈ M) (i j : ℕ) :
    Delta0Pred M fun ρ ↦ ρ j = snoc t (ρ i) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hd := dom_mem ht
  have hp : Delta0Pred M (fun ρ ↦
      (∀ x ∈ ρ j, x = ZFSet.pair (dom t) (ρ i) ∨ x ∈ t) ∧
      ZFSet.pair (dom t) (ρ i) ∈ ρ j ∧ t ⊆ ρ j) :=
    (Delta0Pred.ball h j (((Delta0Pred.isPair h hn 0 (i + 2) 1).spec hd).or
      (Delta0Pred.mem_const ht 0))).and
    (((Delta0Pred.pair_mem h hn 0 (i + 1) (j + 1)).spec hd).and
      ((Delta0Pred.subset h hn 0 (j + 1)).spec ht))
  refine hp.of_iff fun ρ _ ↦ ⟨fun ⟨hx, hp, hs⟩ ↦ ZFSet.ext fun x ↦ ?_, fun he ↦ ?_⟩
  · rw [mem_snoc]
    exact ⟨hx x, fun h ↦ h.elim (fun e ↦ e.symm ▸ hp) (fun hm ↦ hs hm)⟩
  rw [he]
  exact ⟨fun _ hx ↦ mem_snoc.mp hx, mem_snoc.mpr (.inl rfl), subset_snoc _ _⟩

/-- Membership of a triple in the relation used for decisions. -/
theorem delta0_label (hD : D ∈ M) (i j k : ℕ) :
    Delta0Pred M fun ρ ↦ ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ k)) ∈ D := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hd : Delta0Pred M (fun ρ ↦ ∃ p ∈ ran D, p = ZFSet.pair (ρ j) (ρ k) ∧
      ZFSet.pair (ρ i) p ∈ D) :=
    Delta0Pred.bex_const h (ran_mem hD) ((Delta0Pred.isPair h hn (j + 1) (k + 1) 0).and
      (Delta0Pred.pair_mem_const h hn hD (i + 1) 0))
  exact hd.of_iff fun _ _ ↦ ⟨fun ⟨_, _, e, hm⟩ ↦ e ▸ hm,
    fun hm ↦ ⟨_, mem_ran.mpr ⟨_, hm⟩, rfl, hm⟩⟩

/-- Admitting an injection into a fixed set is definable in the model. -/
theorem definable_width (hb : b ∈ M) (i : ℕ) :
    DefinablePred M fun ρ ↦ HasInjectionIn M (ρ i) b :=
  DefinablePred.ex ((Delta0Pred.isInjection trans nonempty (i + 2) 0 1).spec hb).toDefinable

/-- Select a bounded label for each index in a set of successors. -/
theorem labels (hT : IsLaverTree M T) (ht : t ∈ T) (hb : b ∈ M)
    (hB : B ∈ M) (hD : D ∈ M) (hS : S ∈ M)
    (hs : ∀ k ∈ S, snoc t k ∈ T)
    (hex : ∀ k ∈ S, ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V (snoc t k) ∧
      ∃ a ∈ B, HasInjectionIn M a b ∧ ZFSet.pair V (ZFSet.pair k a) ∈ D) :
    ∃ A ∈ M, ZFSet.IsFunc S B A ∧ ∀ k ∈ S, HasInjectionIn M (apply A k) b ∧
      ∃ V ∈ laverP M, (laverPoset M).Le V T ∧ IsLaverStem V (snoc t k) ∧
        ZFSet.pair V (ZFSet.pair k (apply A k)) ∈ D := by
  let P (k a : ZFSet.{u}) := HasInjectionIn M a b ∧ ∃ u ∈ T, u = snoc t k ∧
    ∃ V ∈ laverP M, ((laverPoset M).Le V T ∧ IsLaverStem V u) ∧
      ZFSet.pair V (ZFSet.pair k a) ∈ D
  have hp : Definable2 M P :=
    (definable_width hb 1).and (DefinablePred.bex_const trans hT.1
      ((delta0_snoc (trans hT.1 ht) 1 0).toDefinable.and
      (DefinablePred.bex_const trans laverP_mem
        (((definable2_laver_le_stem hT).reindex (fun | 0 => 1 | _ => 0)).and
          (delta0_label hD 0 2 3).toDefinable))))
  obtain ⟨A, hA, hf, ha⟩ := exists_selector_of_definable hS hB hp fun k hk ↦ by
    obtain ⟨V, hV, hstem, a, ha, hw, hd⟩ := hex k hk
    exact ⟨a, ha, hw, _, hs _ hk, rfl, V, hV.mem_left, ⟨hV, hstem⟩, hd⟩
  refine ⟨A, hA, hf, fun k hk ↦ ?_⟩
  obtain ⟨hw, _, _, rfl, V, hV, ⟨hv, hstem⟩, hd⟩ := ha k hk
  exact ⟨hw, V, hV, hv, hstem, hd⟩

/-- Given selected labels and a retained set of indices, choose witnessing
conditions indexed by the immediate successors themselves. -/
theorem conditions {R : ZFSet.{u}} (hT : IsLaverTree M T) (ht : t ∈ T)
    (hD : D ∈ M) (hs : ∀ k ∈ S, snoc t k ∈ T)
    (hA : A ∈ M) (hf : ZFSet.IsFunc S B A)
    (ha : ∀ k ∈ S, ∃ V ∈ laverP M, (laverPoset M).Le V T ∧ IsLaverStem V (snoc t k) ∧
      ZFSet.pair V (ZFSet.pair k (apply A k)) ∈ D)
    (hR : R ∈ M) (hrs : R ⊆ S) :
    ∃ I, (∀ u, u ∈ I ↔ ∃ k ∈ R, u = snoc t k) ∧
      ∃ F ∈ M, ZFSet.IsFunc I (laverP M) F ∧
        ∀ u ∈ I, ((laverPoset M).Le (apply F u) T ∧ IsLaverStem (apply F u) u) ∧
          ∃ k ∈ R, u = snoc t k ∧ ZFSet.pair (apply F u) (ZFSet.pair k (apply A k)) ∈ D := by
  let I := ZFSet.sep (fun u ↦ ∃ k ∈ R, u = snoc t k) T
  have htM := trans hT.1 ht
  have hd : Definable1 M (fun u ↦ ∃ k ∈ R, u = snoc t k) :=
    (Delta0Pred.bex_const trans hR (delta0_snoc htM 0 1)).toDefinable
  have hI : I ∈ M := sep_mem_of_definable hd hT.1
  have hi (u) : u ∈ I ↔ ∃ k ∈ R, u = snoc t k := by
    refine ⟨fun hu ↦ (ZFSet.mem_sep.mp hu).2, ?_⟩
    rintro ⟨k, hk, rfl⟩
    exact ZFSet.mem_sep.mpr ⟨hs _ (hrs hk), k, hk, rfl⟩
  let P (u V : ZFSet.{u}) := ((laverPoset M).Le V T ∧ IsLaverStem V u) ∧
    ∃ k ∈ R, u = snoc t k ∧ ∃ a ∈ ran A, ZFSet.pair k a ∈ A ∧
      ZFSet.pair V (ZFSet.pair k a) ∈ D
  have hp : Definable2 M P :=
    (definable2_laver_le_stem hT).and (Delta0Pred.bex_const trans hR
      ((delta0_snoc htM 0 1).and (Delta0Pred.bex_const trans (ran_mem hA)
        ((Delta0Pred.pair_mem_const trans nonempty hA 1 0).and
          (delta0_label hD 3 1 0))))).toDefinable
  obtain ⟨F, hF, hf', hw⟩ := exists_selector_of_definable hI laverP_mem hp fun u hu ↦ by
    obtain ⟨k, hk, rfl⟩ := (hi _).mp hu
    obtain ⟨V, hV, hv, hs, hd⟩ := ha k (hrs hk)
    have hm := pair_apply_mem (isFunction_of_isFunc hf)
      (show k ∈ dom A by rw [dom_eq_of_isFunc hf]; exact hrs hk)
    exact ⟨V, hV, ⟨hv, hs⟩, k, hk, rfl, _, mem_ran.mpr ⟨_, hm⟩, hm, hd⟩
  refine ⟨I, hi, F, hF, hf', fun u hu ↦ ?_⟩
  obtain ⟨hv, k, hk, he, a, _, hka, hd⟩ := hw _ hu
  exact ⟨hv, k, hk, he, (apply_eq_of_mem (isFunction_of_isFunc hf) hka).symm ▸ hd⟩

end

/-! ### Subtrees of a join of Laver conditions

A join along immediate successors retains no extra successors.
Above each retained successor, the joined tree is contained in the
originally chosen condition. -/

section

variable {T t I F : ZFSet.{u}}

/-- Every immediate successor retained by the join was selected, and
its whole subtree in the join lies in its selected condition. -/
theorem subtree_join (ht : t ∈ finSeqs ZFSet.omega)
    (hI : ∀ u ∈ I, ∃ k ∈ ZFSet.omega, u = snoc t k)
    (hf : ZFSet.IsFunc I (laverP M) F)
    (hw : ∀ u ∈ I, (laverPoset M).Le (apply F u) T ∧ IsLaverStem (apply F u) u)
    {k : ZFSet.{u}} (hk : snoc t k ∈ ZFSet.sUnion (ran F)) :
    snoc t k ∈ I ∧ subtreeAt (ZFSet.sUnion (ran F)) (snoc t k) ⊆ apply F (snoc t k) := by
  have hmem (v) (hv : v ∈ ZFSet.sUnion (ran F)) :
      ∃ u ∈ I, v ∈ apply F u := by
    obtain ⟨V, hV, hv⟩ := ZFSet.mem_sUnion.mp hv
    obtain ⟨u, hu⟩ := mem_ran.mp hV
    exact ⟨u, (ZFSet.pair_mem_prod.mp (hf.1 hu)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hf) hu).symm ▸ hv⟩
  have htree (u) (hu : u ∈ I) := (laverPoset_le_iff.mp (hw u hu).1).1
  have hchild (v) (hv : v ∈ ZFSet.sUnion (ran F)) (hkv : snoc t k ⊆ v) :
      snoc t k ∈ I ∧ v ∈ apply F (snoc t k) := by
    obtain ⟨u, hu, hv⟩ := hmem v hv
    obtain ⟨i, hi, rfl⟩ := hI _ hu
    have ha : ZFSet.pair (dom t) k ∈ v := hkv (mem_snoc.mpr (.inl rfl))
    have he : k = i := by
      rcases (hw _ hu).2.2.1 v hv with h | h
      · exact (finSeqs_isFunction (snoc_mem_finSeqs ht hi)).2 (dom t) k i
          (h ha) (mem_snoc.mpr (.inl rfl))
      exact (finSeqs_isFunction ((htree _ hu).2.1 hv)).2 (dom t) k i ha
        (h (mem_snoc.mpr (.inl rfl)))
    exact he.symm ▸ And.intro hu hv
  obtain ⟨hi, hm⟩ := hchild _ hk (fun _ h ↦ h)
  refine ⟨hi, fun v hv ↦ ?_⟩
  obtain ⟨hv, h | h⟩ := ZFSet.mem_sep.mp hv
  · obtain ⟨u, hu, hvu⟩ := hmem v hv
    exact (htree _ hi).prefix_mem hm ((htree _ hu).2.1 hvu) h
  exact (hchild _ hv h).2

end

/-! ### Definability of avoidance at a Laver node

Each decision is tagged with the level, deciding condition, successor
index and chosen list. On an internal family of functions the absence
of a value from its list can be checked directly on the graph. -/

section

variable {X T S s t x B Z C : ZFSet.{u}}

/-- The subtree at an immediate successor is contained in a deciding
condition whose list misses the indicated graph value. -/
def Decides (M : Set ZFSet.{u}) [TransitiveModel M] (B Z V n u x k : ZFSet.{u}) : Prop :=
  ∃ W ∈ laverP M, subtreeAt V u ⊆ W ∧ ∃ a ∈ B,
    ZFSet.pair n (ZFSet.pair W (ZFSet.pair k a)) ∈ Z ∧
      ∀ i ∈ ZFSet.omega, ZFSet.pair k i ∈ x → i ∉ a

/-- At every sufficiently large immediate successor of `t` retained
in `V`, the graph of `x` misses the decided list there. -/
def Avoid (M : Set ZFSet.{u}) [TransitiveModel M] (B Z V t x : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, N ⊆ k → ∀ u ∈ V, u = snoc t k →
    Decides M B Z V (dom t) u x k

/-- Inclusion of a subtree in a condition is a bounded relation. -/
theorem delta0_subtree (i j k : ℕ) :
    Delta0Pred M fun ρ ↦ subtreeAt (ρ i) (ρ j) ⊆ ρ k := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hd : Delta0Pred M (fun ρ ↦ ∀ v ∈ ρ i, v ⊆ ρ j ∨ ρ j ⊆ v → v ∈ ρ k) :=
    Delta0Pred.ball h i (((Delta0Pred.subset h hn 0 (j + 1)).or
      (Delta0Pred.subset h hn (j + 1) 0)).imp (Delta0Pred.mem hn 0 (k + 1)))
  exact hd.of_iff fun _ _ ↦
    ⟨fun hf _ hv ↦ (ZFSet.mem_sep.mp hv).elim (hf _),
     fun hf _ hv hc ↦ hf (ZFSet.mem_sep.mpr ⟨hv, hc⟩)⟩

/-- A decision tagged by its level is bounded-definable. -/
theorem delta0_decision (hZ : Z ∈ M) (n i j k : ℕ) :
    Delta0Pred M fun ρ ↦ ZFSet.pair (ρ n) (ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ k))) ∈ Z := by
  have hd : Delta0Pred M (fun ρ ↦ ∃ p ∈ ran (ran Z), p = ZFSet.pair (ρ j) (ρ k) ∧
      ZFSet.pair (ρ n) (ZFSet.pair (ρ i) p) ∈ Z) :=
    Delta0Pred.bex_const trans (ran_mem (ran_mem hZ))
      ((Delta0Pred.isPair trans nonempty (j + 1) (k + 1) 0).and
        (delta0_label hZ (n + 1) (i + 1) 0))
  exact hd.of_iff fun _ _ ↦ ⟨fun ⟨_, _, e, hm⟩ ↦ e ▸ hm,
    fun hm ↦ ⟨_, mem_ran.mpr ⟨_, mem_ran.mpr ⟨_, hm⟩⟩, rfl, hm⟩⟩

/-- The graph of the operation of adjoining the next entry is definable,
including when the prefix is variable. -/
theorem definable_snoc (t k u : ℕ) :
    DefinablePred M fun ρ ↦ ρ u = snoc (ρ t) (ρ k) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hd : DefinablePred M (fun ρ ↦ ∃ d ∈ M, d = dom (ρ t) ∧
      (∀ v ∈ ρ u, v = ZFSet.pair d (ρ k) ∨ v ∈ ρ t) ∧
      ZFSet.pair d (ρ k) ∈ ρ u ∧ ρ t ⊆ ρ u) :=
    DefinablePred.ex ((Delta0Pred.isDom h hn (t + 1) 0).and
      ((Delta0Pred.ball h (u + 1) ((Delta0Pred.isPair h hn 1 (k + 2) 0).or
        (Delta0Pred.mem hn 0 (t + 2)))).and
        ((Delta0Pred.pair_mem h hn 0 (k + 1) (u + 1)).and
          (Delta0Pred.subset h hn (t + 1) (u + 1))))).toDefinable
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun he ↦ ?_⟩
  · rintro ⟨_, _, rfl, hv, hp, hs⟩
    exact ZFSet.ext fun v ↦ ⟨fun hm ↦ mem_snoc.mpr (hv _ hm),
      fun hm ↦ (mem_snoc.mp hm).elim (fun e ↦ e.symm ▸ hp) (fun ht ↦ hs ht)⟩
  rw [he]
  exact ⟨_, dom_mem (hρ t), rfl, fun _ hx ↦ mem_snoc.mp hx, mem_snoc.mpr (.inl rfl),
    subset_snoc _ _⟩

/-- Existence of a decision witnessing a miss at a specified successor. -/
theorem delta0_decides (hB : B ∈ M) (hZ : Z ∈ M) (V n u x k : ℕ) :
    Delta0Pred M fun ρ ↦ Decides M B Z (ρ V) (ρ n) (ρ u) (ρ x) (ρ k) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  exact Delta0Pred.bex_const h laverP_mem
    ((delta0_subtree (V + 1) (u + 1) 0).and (Delta0Pred.bex_const h hB
      ((delta0_decision hZ (n + 2) 1 (k + 2) 0).and (Delta0Pred.ball_const h hw
        ((Delta0Pred.pair_mem h hn (k + 3) 0 (x + 3)).imp (Delta0Pred.mem hn 0 1).not)))))

/-- Definability with the condition, node and branch all varying. -/
theorem definable_avoid (hB : B ∈ M) (hZ : Z ∈ M) (V t x : ℕ) :
    DefinablePred M fun ρ ↦ Avoid M B Z (ρ V) (ρ t) (ρ x) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : DefinablePred M (fun ρ ↦ ∃ d ∈ M, d = dom (ρ t) ∧
      ∃ N ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, N ⊆ k →
      ∀ u ∈ ρ V, u = snoc (ρ t) k → Decides M B Z (ρ V) d u (ρ x) k) :=
    DefinablePred.ex ((Delta0Pred.isDom h hn (t + 1) 0).toDefinable.and
      (DefinablePred.bex_const h hw (DefinablePred.ball_const h hw
        ((Delta0Pred.subset h hn 1 0).toDefinable.imp (DefinablePred.ball h (V + 3)
          ((definable_snoc (t + 4) 1 0).imp
            (delta0_decides hB hZ (V + 4) 3 0 (x + 4) 1).toDefinable))))))
  refine hd.of_iff fun _ hρ ↦ ⟨?_, fun he ↦ ⟨_, dom_mem (hρ t), rfl, he⟩⟩
  rintro ⟨_, _, rfl, he⟩
  exact he

/-- For graphs of functions, avoidance says exactly that the value at
each sufficiently large retained successor lies outside its list. -/
theorem avoid_iff (hx : x ∈ omegaFunsIn M) :
    Avoid M B Z T t x ↔
      ∃ N ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, N ⊆ k → snoc t k ∈ T →
        ∃ V ∈ laverP M, subtreeAt T (snoc t k) ⊆ V ∧ ∃ a ∈ B,
          ZFSet.pair (dom t) (ZFSet.pair V (ZFSet.pair k a)) ∈ Z ∧ apply x k ∉ a := by
  have hf := (mem_omegaFunsIn.mp hx).2
  constructor
  · rintro ⟨N, hN, he⟩
    refine ⟨N, hN, fun k hk hnk hu ↦ ?_⟩
    obtain ⟨V, hv, hs, a, ha, hd, hi⟩ := he k hk hnk _ hu rfl
    exact ⟨V, hv, hs, a, ha, hd, hi _ (apply_mem_codomain hf hk)
      (pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hk))⟩
  rintro ⟨N, hN, he⟩
  refine ⟨N, hN, fun k hk hnk u hu heq ↦ ?_⟩
  subst u
  obtain ⟨V, hv, hs, a, ha, hd, hi⟩ := he k hk hnk hu
  exact ⟨V, hv, hs, a, ha, hd, fun i _ hp ↦
    apply_eq_of_mem (isFunction_of_isFunc hf) hp ▸ hi⟩

end

/-! ### Thinning a Laver tree at one node

When a bounded list can be decided by pure extension at each
successor, thin and join the deciding conditions. Apart from a bounded
set of exceptions, each member of the family misses the decisions on
all sufficiently large retained successors. -/

/-- At one splitting node keep a cofinal set of successors, with a
deciding condition above each retained successor and at most `b`
exceptional members of `X`. The relation `D` codes triples of the form
`(V,(k,a))` consisting of the condition, successor index and list. -/
theorem thin {X T t b B D : ZFSet.{u}}
    (hX : X ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hT : IsLaverTree M T) (ht : IsLaverStem T t)
    (hb : b ∈ ZFSet.omega) (hB : B ∈ M) (hD : D ∈ M)
    (h : ∀ k ∈ ZFSet.omega, snoc t k ∈ T →
      ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V (snoc t k) ∧
        ∃ a ∈ B, HasInjectionIn M a b ∧ ZFSet.pair V (ZFSet.pair k a) ∈ D) :
    ∃ U, (laverPoset M).Le U T ∧ IsLaverStem U t ∧
      ∃ C ∈ M, C ⊆ X ∧ HasInjectionIn M C b ∧
        ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, N ⊆ k → snoc t k ∈ U →
          ∃ V ∈ laverP M, subtreeAt U (snoc t k) ⊆ V ∧ ∃ a ∈ B,
            ZFSet.pair V (ZFSet.pair k a) ∈ D ∧ apply x k ∉ a := by
  let S := ZFSet.sep (fun k ↦ snoc t k ∈ T) ZFSet.omega
  have hd : Definable1 M (fun k ↦ snoc t k ∈ T) := by
    refine (Delta0Pred.bex_const trans hT.1 (delta0_snoc (trans hT.1 ht.1) 1 0)).toDefinable
      |>.of_iff fun _ _ ↦ ⟨fun ⟨_, hm, he⟩ ↦ (congrArg (· ∈ T) he).mp hm,
        fun h ↦ ⟨_, h, rfl⟩⟩
  have hS : S ∈ M := sep_mem_of_definable hd omega_mem
  have hi : IsInfiniteSubOmega S := by
    refine ⟨ZFSet.sep_subset, fun N hN ↦ ?_⟩
    obtain ⟨k, hk, hNk, hm⟩ := ht.2.2 _ ht.1 (fun _ h ↦ h) _ hN
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, hm⟩, hNk⟩
  have hs (k) (hk : k ∈ S) : snoc t k ∈ T := (ZFSet.mem_sep.mp hk).2
  obtain ⟨A, hA, ha, hw⟩ := labels hT ht.1 (trans omega_mem hb) hB hD hS hs
    fun _ hk ↦ h _ (hi.1 hk) (hs _ hk)
  obtain ⟨R, hR, hrs, hri, C, hC, hc, hcb, he⟩ :=
    AgreementThin.thin hX hsub hbd hsep hS hi hA hb fun _ hk ↦ (hw _ hk).1
  obtain ⟨I, hI, F, hF, hf, hg⟩ := conditions hT ht.1 hD hs hA ha
    (fun _ hk ↦ (hw _ hk).2) hR hrs
  have hchild (u) (hu : u ∈ I) : ∃ k ∈ ZFSet.omega, u = snoc t k := by
    obtain ⟨k, hk, hu⟩ := (hI u).mp hu
    exact ⟨k, hri.1 hk, hu⟩
  obtain ⟨hle, hstem, -⟩ := laver_join_succ hT ht.1 hchild (fun N hN ↦ by
    obtain ⟨k, hk, hNk⟩ := hri.2 N hN
    exact ⟨k, hri.1 hk, hNk, (hI _).mpr ⟨k, hk, rfl⟩⟩)
    hF hf (fun _ hu ↦ (hg _ hu).1)
  refine ⟨_, hle, hstem, C, hC, hc, hcb, fun x hx hn ↦ ?_⟩
  obtain ⟨N, hN, hn⟩ := he x hx hn
  refine ⟨N, hN, fun k hk hNk hu ↦ ?_⟩
  obtain ⟨hki, hkf⟩ := subtree_join (hT.2.1 ht.1) hchild hf (fun _ h ↦ (hg _ h).1) hu
  obtain ⟨i, hi, hi', hid⟩ := (hg _ hki).2
  obtain rfl := snoc_inj (hT.2.1 ht.1) hk (hri.1 hi) hi'
  exact ⟨_, apply_mem_codomain hf hki, hkf, _, apply_mem_codomain ha (hrs hi), hid,
    hn _ hi hNk⟩

/-! ### Collecting a countable set of exceptions

For a definable relation, internally countably many statements each
true outside an internally countable exceptional set hold together
outside a single such set. The internal selector matters when the model
is not closed under arbitrary countable sequences. -/

/-- An internally countable family of definable tests on `X`, each true
off an internally countable set, has one common countable exceptional set
in the model. -/
theorem uniform_exceptions {I X : ZFSet.{u}} {Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (hX : X ∈ M) (hI : I ∈ M) (hi : IsCountableIn M I) (hq : Definable2 M Q)
    (he : ∀ i ∈ I, ∃ C ∈ M, C ⊆ X ∧ IsCountableIn M C ∧
      ∀ x ∈ X, x ∉ C → Q i x) :
    ∃ C ∈ M, C ⊆ X ∧ IsCountableIn M C ∧ ∀ x ∈ X, x ∉ C → ∀ i ∈ I, Q i x := by
  let P (i C : ZFSet.{u}) := IsCountableIn M C ∧ ∀ x ∈ X, x ∉ C → Q i x
  have hp : Definable2 M P :=
    ((definable1_isCountableIn (M := M)).reindex fun _ ↦ 1).and
      (DefinablePred.ball_const trans hX
        ((Delta0Pred.mem nonempty 0 2).not.toDefinable.imp
          (hq.reindex (fun | 0 => 1 | _ => 0))))
  obtain ⟨F, hF, hf, hsel⟩ := exists_selector_of_definable hI (powersetIn_mem hX) hp
    fun i hi ↦ by
      obtain ⟨C, hC, hc, hr⟩ := he i hi
      exact ⟨C, (mem_powersetIn hX).mpr ⟨hC, hc⟩, hr⟩
  have hfn := isFunction_of_isFunc hf
  have hfr : ZFSet.IsFunc I (ran F) F := dom_eq_of_isFunc hf ▸ hfn.isFunc_dom_ran
  have hr : IsCountableIn M (ran F) := by
    refine isCountableIn_of_hasSurjectionIn (ran_mem hF) hI ⟨F, hF, hfr, ?_⟩ hi
    intro C hc
    obtain ⟨i, hi⟩ := mem_ran.mp hc
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hf.1 hi)).1, hi⟩
  refine ⟨ZFSet.sUnion (ran F), sUnion_mem (ran_mem hF), ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hF) hr ?_, fun x hx hxc i hii ↦ ?_⟩
  · intro x hx
    obtain ⟨C, hc, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨i, hi⟩ := mem_ran.mp hc
    exact ((mem_powersetIn hX).mp (ZFSet.pair_mem_prod.mp (hf.1 hi)).2).2 hx
  · intro C hc
    obtain ⟨i, hi⟩ := mem_ran.mp hc
    rw [← apply_eq_of_mem hfn hi]
    exact (hsel i (ZFSet.pair_mem_prod.mp (hf.1 hi)).1).1
  exact (hsel i hii).2 x hx fun hmem ↦
    hxc (ZFSet.mem_sUnion.mpr ⟨_, apply_mem_codomain hfr hii, hmem⟩)

/-! ### A definable property of pure Laver extensions

The property used for fusion is avoidance at the stem off an
internally countable subset of the family. At each fixed level the
single-node thinning gives a pure extension with this property. -/

section

variable {X T U B Z t : ZFSet.{u}}

/-- A condition below `T` witnessing avoidance at its stem with an
internally countable exceptional subset of `X`. -/
def Good (M : Set ZFSet.{u}) [TransitiveModel M] (X T B Z V : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, ((laverPoset M).Le V T ∧ IsLaverStem V t) ∧
    ∃ C ∈ powersetIn M X, IsCountableIn M C ∧ ∀ x ∈ X, x ∉ C → Avoid M B Z V t x

/-- The pure-extension property is definable in the model. -/
theorem definable_good (hX : X ∈ M) (hT : IsLaverTree M T) (hB : B ∈ M) (hZ : Z ∈ M) :
    Definable1 M (Good M X T B Z) :=
  DefinablePred.bex_const trans hT.1 ((definable2_laver_le_stem hT).and
    (DefinablePred.bex_const trans (powersetIn_mem hX)
      ((definable1_isCountableIn (M := M)).and (DefinablePred.ball_const trans hX
        ((Delta0Pred.mem nonempty 0 1).not.toDefinable.imp (definable_avoid hB hZ 3 2 0))))))

/-- At any stem, decisions of bounded width on the children give a
pure extension witnessing the property used for fusion. -/
theorem exists_good {b : ZFSet.{u}} (hX : X ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hU : (laverPoset M).Le U T) (ht : IsLaverStem U t)
    (hb : b ∈ ZFSet.omega) (hB : B ∈ M) (hZ : Z ∈ M)
    (h : ∀ k ∈ ZFSet.omega, snoc t k ∈ U →
      ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V (snoc t k) ∧
        ∃ a ∈ B, HasInjectionIn M a b ∧
          ZFSet.pair (dom t) (ZFSet.pair V (ZFSet.pair k a)) ∈ Z) :
    ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V t ∧ Good M X T B Z V := by
  obtain ⟨hu, -, hut⟩ := laverPoset_le_iff.mp hU
  let D := ZFSet.sep (fun p ↦ ZFSet.pair (dom t) p ∈ Z) (ran Z)
  have hd : Definable1 M (fun p ↦ ZFSet.pair (dom t) p ∈ Z) :=
    ((Delta0Pred.pair_mem_const trans nonempty hZ 0 1).spec
      (dom_mem (trans hu.1 ht.1))).toDefinable
  have hD : D ∈ M := sep_mem_of_definable hd (ran_mem hZ)
  obtain ⟨V, hV, hv, C, hC, hc, hw, hmiss⟩ :=
    thin hX hsub hbd hsep hu ht hb hB hD fun k hk hu ↦ by
      obtain ⟨W, hW, hs, a, ha, hba, he⟩ := h k hk hu
      exact ⟨W, hW, hs, a, ha, hba, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, he⟩, he⟩⟩
  have hbM := trans (M := M) omega_mem hb
  have hcnt : IsCountableIn M C :=
    isCountableIn_of_hasInjectionIn hC hbM hw
      (hasInjectionIn_of_subset hbM (isOrdinal_omega.isTransitive _ hb))
  refine ⟨V, hV, hv, t, hut ht.1, ⟨hV.trans hU, hv⟩, C, (mem_powersetIn hX).mpr
    ⟨hC, hc⟩, hcnt, fun x hx hcx ↦ (avoid_iff (hsub hx)).mpr ?_⟩
  obtain ⟨N, hN, hn⟩ := hmiss x hx hcx
  refine ⟨N, hN, fun k hk hnk hu ↦ ?_⟩
  obtain ⟨W, hW, hs, a, ha, he, hi⟩ := hn k hk hnk hu
  exact ⟨W, hW, hs, a, ha, (ZFSet.mem_sep.mp he).2, hi⟩

end

/-! ### Countably many exceptions on a Laver tree

Avoidance at a node descends from a condition containing its
subtree. Consequently, when every splitting node has such a condition,
we can collect all the exceptions inside the model. -/

section

variable {X S T V B Z s t x : ZFSet.{u}}

/-- Avoidance above a node passes to any tree whose subtree at that
node lies in the witnessing condition. -/
theorem Avoid.mono (h : Avoid M B Z V t x) (hS : IsLaverTree M S)
    (ht : t ∈ S) (hs : subtreeAt S t ⊆ V) : Avoid M B Z S t x := by
  obtain ⟨N, hN, hn⟩ := h
  refine ⟨N, hN, fun k hk hnk u hu he ↦ ?_⟩
  have htu : t ⊆ u := he.symm ▸ subset_snoc t k
  have huv := hs (ZFSet.mem_sep.mpr ⟨hu, .inr htu⟩)
  obtain ⟨W, hw, hsub, a, ha, hd⟩ := hn k hk hnk u huv he
  refine ⟨W, hw, fun v hv ↦ hsub (ZFSet.mem_sep.mpr ⟨?_, (ZFSet.mem_sep.mp hv).2⟩),
    a, ha, hd⟩
  obtain ⟨hv, hc⟩ := ZFSet.mem_sep.mp hv
  refine hs (ZFSet.mem_sep.mpr ⟨hv, ?_⟩)
  rcases hc with h | h
  · exact finSeqs_prefix_linear (hS.2.1 hv) (hS.2.1 ht) (hS.2.1 hu) h htu
  exact .inr fun _ hmem ↦ h (htu hmem)

/-- Collect the exceptions at all nodes extending the stem. Only
local witnesses containing the corresponding subtrees are needed. -/
theorem collect (hX : X ∈ M) (hS : IsLaverTree M S) (hs : s ∈ M)
    (hB : B ∈ M) (hZ : Z ∈ M)
    (h : ∀ t ∈ S, s ⊆ t → ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V t ∧
      Good M X T B Z V ∧ subtreeAt S t ⊆ V) :
    ∃ C ∈ M, C ⊆ X ∧ IsCountableIn M C ∧
      ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → Avoid M B Z S t x := by
  let I := ZFSet.sep (fun t ↦ s ⊆ t) S
  have hd : Definable1 M (fun t ↦ s ⊆ t) :=
    ((Delta0Pred.subset trans nonempty 0 1).spec hs).toDefinable
  have hI : I ∈ M := sep_mem_of_definable hd hS.1
  have hi : IsCountableIn M I :=
    isCountableIn_of_subset hI (finSeqs_mem_of_mem omega_mem)
      (fun _ ht ↦ hS.2.1 (ZFSet.mem_sep.mp ht).1) isCountableIn_finSeqs_omega
  have hq : Definable2 M (Avoid M B Z S) := (definable_avoid hB hZ 0 1 2).spec hS.1
  obtain ⟨C, hC, hc, hcnt, he⟩ := uniform_exceptions hX hI hi hq fun t ht ↦ by
    obtain ⟨ht, hst⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨V, hV, hv, ⟨u, -, ⟨-, hu⟩, C, hC, hc, he⟩, hv'⟩ := h _ ht hst
    obtain rfl := hu.unique (laverPoset_le_iff.mp hV).1.2.1 hv
    obtain ⟨hC, hc'⟩ := (mem_powersetIn hX).mp hC
    exact ⟨C, hC, hc', hc, fun x hx hn ↦ (he x hx hn).mono hS ht hv'⟩
  exact ⟨C, hC, hc, hcnt,
    fun x hx hn t ht hst ↦ he x hx hn t (ZFSet.mem_sep.mpr ⟨ht, hst⟩)⟩

end

/-! ### Avoiding slalom decisions throughout a Laver tree

With fusion for definable pure extensions, apply the one-node
thinning at every splitting node. An internally countable exceptional
set suffices simultaneously at all nodes. -/

/-- Given fusion at `T`, thin the tree while retaining the stem so that,
outside one countable set, each member of `X` misses the lists decided
on all sufficiently large successors at every splitting node. -/
theorem all_nodes {X T s B Z : ZFSet.{u}}
    (hX : X ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hT : IsLaverTree M T) (hs : IsLaverStem T s) (hB : B ∈ M) (hZ : Z ∈ M)
    (h : ∀ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, ∀ U, (laverPoset M).Le U T →
      ∀ t, IsLaverStem U t → dom t = n → ∀ k ∈ ZFSet.omega, snoc t k ∈ U →
        ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V (snoc t k) ∧
          ∃ a ∈ B, HasInjectionIn M a b ∧
            ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∈ Z)
    (hFuse : ∀ P : ZFSet.{u} → Prop, Definable1 M P →
      (∀ U, (laverPoset M).Le U T → ∀ t, IsLaverStem U t →
        ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V t ∧ P V) →
      ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧
        ∀ t ∈ S, s ⊆ t → ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V t ∧ P V ∧
          subtreeAt S t ⊆ V) :
    ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧
      ∃ C ∈ M, C ⊆ X ∧ HasInjectionIn M C ZFSet.omega ∧
        ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → ∃ N ∈ ZFSet.omega,
          ∀ k ∈ ZFSet.omega, N ⊆ k → snoc t k ∈ S →
            ∃ V ∈ laverP M, subtreeAt S (snoc t k) ⊆ V ∧ ∃ a ∈ B,
              ZFSet.pair (dom t) (ZFSet.pair V (ZFSet.pair k a)) ∈ Z ∧ apply x k ∉ a := by
  obtain ⟨S, hS, hss, he⟩ := hFuse _ (definable_good hX hT hB hZ) fun U hU t ht ↦ by
    obtain ⟨b, hb, hw⟩ := h _ (finSeqs_dom_mem_omega ((laverPoset_le_iff.mp hU).1.2.1 ht.1))
    exact exists_good hX hsub hbd hsep hU ht hb hB hZ (hw U hU t ht rfl)
  obtain ⟨C, hC, hc, hcnt, ha⟩ :=
    collect hX (laverPoset_le_iff.mp hS).1 (trans hT.1 hs.1) hB hZ he
  exact ⟨S, hS, hss, C, hC, hc, hcnt,
    fun x hx hn t ht hst ↦ (avoid_iff (hsub hx)).mp (ha x hx hn t ht hst)⟩

end TopologyByExample.Forcing.AgreementNode
