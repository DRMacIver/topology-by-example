/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Poset
public import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.CreatureTower.Formula
import all TopologyByExample.Forcing.CreatureQSet.Params

/-!
# The posets of trees along the sets of a tower, given by a formula

At a stage of the iteration the bookkeeping function gives a pair of an earlier stage `δ` and a code
for a set of indices. We decode the set of the tower added at the stage `δ` and the set of indices,
and use the poset of trees with big sets of labels at the levels in the set of the tower. Its order
is given by one formula in all models. So the properties of the posets of trees give the structure
which is used in the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open ProperPreservation
open CreatureQSet hiding Avoiding tower

/-- The set of the tower given by the first term of the pair `c`. -/
def levels (c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ∃ δ t, c = ZFSet.pair δ t ∧ Value g δ n) ZFSet.omega

/-- The set of indices given by the second term of the pair `c`. -/
def indices (I c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun l ↦ ∃ δ t, c = ZFSet.pair δ t ∧ ∃ p ∈ g, ZFSet.pair p (ZFSet.pair l ∅) ∈ t) I

/-- The set of the tower given by a pair. -/
theorem levels_pair (g δ t : ZFSet.{u}) : levels (ZFSet.pair δ t) g = coordSet g δ := by
  refine congrArg (ZFSet.sep · _) (funext fun n ↦ propext ⟨?_, fun h ↦ ⟨δ, t, rfl, h⟩⟩)
  rintro ⟨δ', t', h, hn⟩
  exact (ZFSet.pair_inj.mp h).1 ▸ hn

/-- The set of indices given by a pair. -/
theorem indices_pair (I g δ t : ZFSet.{u}) : indices I (ZFSet.pair δ t) g = target I t g := by
  refine congrArg (ZFSet.sep · _) (funext fun n ↦ propext ⟨?_, fun h ↦ ⟨δ, t, rfl, h⟩⟩)
  rintro ⟨δ', t', h, hn⟩
  exact (ZFSet.pair_inj.mp h).2 ▸ hn

/-- The formula for the set of the tower. -/
def LevelsOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  T ⊆ ρ 7 ∧ ∀ n ∈ ρ 7, n ∈ T ↔ ∃ δ ∈ W, ∃ t ∈ W, ρ 9 = ZFSet.pair δ t ∧ ValueOn W ρ δ n

/-- The formula for the set of indices. -/
def IndexOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (l : ZFSet.{u}) : Prop :=
  ∃ δ ∈ W, ∃ t ∈ W, ρ 9 = ZFSet.pair δ t ∧ ∃ z ∈ W, z = ∅ ∧ ∃ q ∈ W, q = ZFSet.pair l z ∧
    ∃ p ∈ ρ 10, ZFSet.pair p q ∈ t

/-- The formula for the conditions. -/
def MemOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (T z p : ZFSet.{u}) : Prop :=
  p = ρ 3 ∨ Params.ValidOn W (ρ 11) (ρ 8) (ρ 7) (ρ 12) ∧
    Params.CondOn W (ρ 3) z (ρ 5) (ρ 8) (ρ 7) (ρ 6) T (IndexOn W ρ) p

/-- The formula for the order. -/
def TreeOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ T ∈ W, LevelsOn W ρ T ∧ ∃ z ∈ W, z = ∅ ∧ MemOn W ρ T z (ρ 0) ∧ MemOn W ρ T z (ρ 1) ∧ ρ 0 ⊆ ρ 1

/-- Membership of a prolonged sequence is given by a bounded formula. -/
theorem delta0_snoc_mem (t d p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ snoc (ρ t) (ρ d) ∈ ρ p) :=
  (PureDelta0.bex p (PureDelta0.isSnoc (t + 1) (d + 1) 0)).of_iff fun ρ ↦
    ⟨fun ⟨_, h, he⟩ ↦ (show _ = snoc (ρ t) (ρ d) from he) ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩

/-- Membership of a triple is given by a bounded formula. -/
theorem delta0_triple_mem (a b c r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ r) := by
  refine (PureDelta0.bex r (PureDelta0.bex 0 (PureDelta0.bex 0
    ((PureDelta0.isPair (b + 3) (c + 3) 0).and (PureDelta0.isPair (a + 3) 0 2))))).of_iff fun ρ ↦
      ⟨?_, fun h ↦ ⟨_, h, {ρ a, ZFSet.pair (ρ b) (ρ c)}, ?_, ZFSet.pair (ρ b) (ρ c), ?_, rfl, rfl⟩⟩
  · rintro ⟨u, hu, v, -, q, -, hq, h⟩
    have hq' : q = ZFSet.pair (ρ b) (ρ c) := hq
    have h' : u = ZFSet.pair (ρ a) q := h
    exact hq' ▸ h' ▸ hu
  · exact ZFSet.mem_pair.mpr (.inr rfl)
  · exact ZFSet.mem_pair.mpr (.inr rfl)

open CanjarIteration in
/-- The order is given by a formula. -/
theorem pure_treeOn : PureFormula (TreeOn.{u}) := by
  unfold TreeOn MemOn LevelsOn Params.CondOn Params.ValidOn Params.DomOn IndexOn ValueOn IsInjection
  repeat' first
    | with_reducible exact (PureDelta0.isFunc _ _ _).toPureFormula
    | with_reducible exact (delta0_snoc_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.isPair _ _ _).toPureFormula
    | with_reducible exact (delta0_triple_mem _ _ _ _).toPureFormula
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.or ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.iff ?_ ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.isEmpty _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula

section Meaning

variable {N : Set ZFSet.{u}} [TransitiveModel N] {c g : ZFSet.{u}}

private theorem pair_right_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ N) : a ∈ N ∧ b ∈ N := by
  have h2 : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := by simp [ZFSet.pair]
  exact ⟨trans (trans h h2) (by simp), trans (trans h h2) (by simp)⟩

/-- The set of the tower belongs to the model. -/
theorem levels_mem (hc : c ∈ N) (hg : g ∈ N) : levels c g ∈ N := by
  by_cases h : ∃ δ t, c = ZFSet.pair δ t
  · obtain ⟨δ, t, rfl⟩ := h
    rw [levels_pair]
    have h1 := (pair_right_mem hc).1
    have h2 := omega_mem (M := N)
    have hd := definable_coordSet hg
    obtain ⟨T, hT⟩ : ∃ T ∈ N, ∀ n, n ∈ T ↔ n ∈ ZFSet.omega ∧ Value g δ n := by
      have h3 := finSeqs_mem_of_mem (M := N) h2
      have h4 := checkGraph_mem (M := N)
      let r : ℕ → ZFSet.{u} := fun
        | 2 => finSeqs ZFSet.omega | 4 => checkGraph | 7 => ZFSet.omega | _ => g
      have e2 : r 2 = finSeqs ZFSet.omega := rfl
      have e4 : r 4 = checkGraph := rfl
      have e7 : r 7 = ZFSet.omega := rfl
      have e10 : r 10 = g := rfl
      have h2' : r 2 ∈ N := h3
      have h4' : r 4 ∈ N := h4
      have h7' : r 7 ∈ N := h2
      have h10' : r 10 ∈ N := hg
      clear_value r
      refine ⟨ZFSet.sep (fun n ↦ ValueOn N r δ n) ZFSet.omega,
        sep_mem_of_definable (by unfold ValueOn; zfdef) h2, fun n ↦ ?_⟩
      rw [ZFSet.mem_sep, valueOn_iff hg e2 e4 e7 e10]
    have he : coordSet g δ = T := ZFSet.ext fun n ↦ ZFSet.mem_sep.trans (hT.2 n).symm
    exact he ▸ hT.1
  · have : levels c g = ∅ := (ZFSet.eq_empty _).mpr fun n hn ↦ by
      obtain ⟨-, δ, t, h', -⟩ := ZFSet.mem_sep.mp hn
      exact h ⟨δ, t, h'⟩
    exact this ▸ empty_mem N

/-- The set of indices belongs to the model. -/
theorem indices_mem {I : ZFSet.{u}} (hI : I ∈ N) (hc : c ∈ N) (hg : g ∈ N) :
    indices I c g ∈ N := by
  by_cases h : ∃ δ t, c = ZFSet.pair δ t
  · obtain ⟨δ, t, rfl⟩ := h
    rw [indices_pair]
    exact target_mem hI (pair_right_mem hc).2 hg
  · have : indices I c g = ∅ := (ZFSet.eq_empty _).mpr fun n hn ↦ by
      obtain ⟨-, δ, t, h', -⟩ := ZFSet.mem_sep.mp hn
      exact h ⟨δ, t, h'⟩
    exact this ▸ empty_mem N

variable {ρ : ℕ → ZFSet.{u}}

private theorem levelsOn_iff {T : ZFSet.{u}} (hc : c ∈ N) (hg : g ∈ N)
    (h2 : ρ 2 = finSeqs ZFSet.omega) (h4 : ρ 4 = checkGraph) (h7 : ρ 7 = ZFSet.omega)
    (h9 : ρ 9 = c) (h10 : ρ 10 = g) : LevelsOn N ρ T ↔ T = levels c g := by
  unfold LevelsOn
  simp only [valueOn_iff hg h2 h4 h7 h10]
  rw [h7, h9]
  have key (n : ZFSet.{u}) : (∃ δ ∈ N, ∃ t ∈ N, c = ZFSet.pair δ t ∧ Value g δ n) ↔
      ∃ δ t, c = ZFSet.pair δ t ∧ Value g δ n := by
    constructor
    · rintro ⟨δ, -, t, -, h⟩
      exact ⟨δ, t, h⟩
    · rintro ⟨δ, t, rfl, h⟩
      exact ⟨δ, (pair_right_mem hc).1, t, (pair_right_mem hc).2, rfl, h⟩
  simp only [key]
  constructor
  · rintro ⟨h, h'⟩
    exact ZFSet.ext fun n ↦ ⟨fun hn ↦ ZFSet.mem_sep.mpr ⟨h hn, (h' n (h hn)).mp hn⟩, fun hn ↦
      (h' n (ZFSet.mem_sep.mp hn).1).mpr (ZFSet.mem_sep.mp hn).2⟩
  · rintro rfl
    exact ⟨ZFSet.sep_subset, fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)⟩

private theorem indexOn_iff {I l : ZFSet.{u}} (hl : l ∈ I) (hI : I ∈ N) (hc : c ∈ N)
    (h9 : ρ 9 = c) (h10 : ρ 10 = g) : IndexOn N ρ l ↔ l ∈ indices I c g := by
  unfold IndexOn
  rw [h9, h10, indices, ZFSet.mem_sep, and_iff_right hl]
  constructor
  · rintro ⟨δ, -, t, -, h, z, -, rfl, q, -, rfl, h'⟩
    exact ⟨δ, t, h, h'⟩
  · rintro ⟨δ, t, rfl, h'⟩
    exact ⟨δ, (pair_right_mem hc).1, t, (pair_right_mem hc).2, rfl, ∅, empty_mem N, rfl, _,
      pair_mem (trans hI hl) (empty_mem N), rfl, h'⟩

end Meaning

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The constants of the formula, where `s` is the graph of the function which bounds the sizes of
the sets in slaloms. -/
def treeConsts (D : Params M) (s : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 2 => finSeqs ZFSet.omega
  | 3 => D.full
  | 4 => checkGraph
  | 6 => D.β
  | 7 => ZFSet.omega
  | 8 => aleph1In M
  | 11 => D.x
  | 12 => s
  | _ => D.E

/-- The constants of the formula belong to the model. -/
theorem treeConsts_mem (D : Params M) {s : ZFSet.{u}} (hs : s ∈ M) (i : ℕ) :
    treeConsts D s i ∈ M := by
  unfold treeConsts
  split
  exacts [finSeqs_mem_of_mem omega_mem, Params.full_mem, checkGraph_mem, D.β_mem, omega_mem,
    aleph1In_mem, D.family.mem, hs, D.E_mem]

/-- The poset of trees for the task given by `c`. -/
def treePoset (D : Params M) (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N) {c g : ZFSet.{u}}
    (hc : c ∈ N) (hg : g ∈ N) : ForcingPoset N :=
  D.poset hN (levels_mem hc hg) (indices_mem (hN (aleph1In_mem (M := M))) hc hg)

/-- The formula describes the order of the posets of trees. -/
theorem treeOn_iff (D : Params M) {s : ZFSet.{u}} (hs : Width M Num.s' s)
    (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N) {c g : ZFSet.{u}} (hc : c ∈ N)
    (hg : g ∈ N) {σ τ : ZFSet.{u}} (hσ : σ ∈ N) (hτ : τ ∈ N) :
    TreeOn N (assign (treeConsts D s) c g σ τ) ↔ (treePoset D N hN hc hg).Le σ τ := by
  have hI : aleph1In M ∈ N := hN aleph1In_mem
  have hm {p : ZFSet.{u}} (hp : p ∈ N) :
      MemOn N (assign (treeConsts D s) c g σ τ) (levels c g) ∅ p ↔
        p ∈ D.conds N (levels c g) (indices (aleph1In M) c g) := by
    rw [Params.mem_conds hN, and_iff_right hp]
    exact or_congr Iff.rfl (and_congr (Params.validOn_iff hN hs)
      (Params.condOn_iff hN hp fun l hl ↦ indexOn_iff hl hI hc rfl rfl))
  refine Iff.trans ?_ (Params.poset_le hN _ _).symm
  rw [← hm hσ, ← hm hτ]
  constructor
  · rintro ⟨T, -, hT, z, -, rfl, h⟩
    obtain rfl := (levelsOn_iff hc hg rfl rfl rfl rfl rfl).mp hT
    exact h
  · exact fun h ↦ ⟨_, levels_mem hc hg, (levelsOn_iff hc hg rfl rfl rfl rfl rfl).mpr rfl, ∅,
      empty_mem N, rfl, h⟩

/-- The posets of trees, given by a formula. -/
def treeDescribed (D : Params M) {s : ZFSet.{u}} (hs : Width M Num.s' s) :
    Described M where
  form := TreeOn
  par := treeConsts D s
  X := D.full
  one := D.full
  pure := pure_treeOn
  par_mem := treeConsts_mem D hs.mem
  X_mem := Params.full_mem
  one_mem := Params.full_mem
  one_subset := fun _ h ↦ h
  poset := fun N _ hN _ _ hc hg ↦ treePoset D N hN hc hg
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ hN _ _ _ _ _ hp ↦
    ((Params.mem_conds hN).mp hp).2.elim (fun h ↦ h ▸ fun _ h ↦ h) fun h ↦ h.2.sub
  form_iff := fun N _ hN _ _ hc hg _ hσ _ hτ ↦ treeOn_iff D hs N hN hc hg hσ hτ

/-- The properties of the posets of trees which are used in the iteration. -/
structure TreeFacts {M : CTM.{u}} (D : Params M.carrier) : Prop where
  isPicIn : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {T Y : ZFSet.{u}} (hT : T ∈ N.carrier)
    (hY : Y ∈ N.carrier), IsPicIn N.carrier (D.poset hN hT hY)
  souslin : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {T Y : ZFSet.{u}} (hT : T ∈ N.carrier)
    (hY : Y ∈ N.carrier), PreservesSouslin N (D.poset hN hT hY)
  localizes : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {T Y : ZFSet.{u}} (hT : T ∈ N.carrier)
    (hY : Y ∈ N.carrier), ∀ 𝓑 : (ℕ → ℕ) → Prop,
      (∀ b, 𝓑 b → ∀ᶠ i in Filter.atTop, zfNat i ∈ T →
        ∏ t ∈ Finset.range i, b t ≤ Num.C i) → ∀ H (hH : IsGeneric (D.poset hN hT hY) H),
          LocalizesIn (widths M.carrier) 𝓑 N.carrier (N.extend _ hH).carrier
  meagre : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {T Y : ZFSet.{u}} (hT : T ∈ N.carrier)
    (hY : Y ∈ N.carrier), D.Valid N.carrier → IsInfiniteSubOmega T →
      MakesMeagre N (D.poset hN hT hY)
  splits : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {T Y : ZFSet.{u}} (hT : T ∈ N.carrier)
    (hY : Y ∈ N.carrier), D.Valid N.carrier → IsInfiniteSubOmega T →
      ∀ H (hH : IsGeneric (D.poset hN hT hY) H), ∃ Δ ∈ (N.extend _ hH).carrier,
        SplitsAlong T (aleph1In M.carrier) D.x Δ Y

/-- The posets of trees can be used in the iteration. -/
theorem TreeFacts.nonempty_splittingAlong {M : CTM.{u}} {D : Params M.carrier}
    (h : TreeFacts D) : Nonempty (SplittingAlong D) := by
  obtain ⟨s, hs⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hF := finSeqs_mem_of_mem (M := M.carrier) hω
  have hI (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g : ZFSet.{u}} (hc : c ∈ N.carrier)
      (hg : g ∈ N.carrier) : indices (aleph1In M.carrier) c g ∈ N.carrier :=
    indices_mem (hN aleph1In_mem) hc hg
  exact ⟨{
    E := treeDescribed D hs
    small := fun t ht ↦ small_trans (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular
      omega_mem_aleph2 omega_small) (Params.full_sub ht)
    size := hasInjectionIn_trans Params.full_mem hF aleph1In_mem
      (hasInjectionIn_of_subset Params.full_mem Params.full_sub)
        (hasInjectionIn_trans hF hω aleph1In_mem isCountableIn_finSeqs_omega
          (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
    isPicIn := fun N hN _ _ hc hg ↦ h.isPicIn N hN (levels_mem hc hg) (hI N hN hc hg)
    souslin := fun N hN _ _ hc hg ↦ h.souslin N hN (levels_mem hc hg) (hI N hN hc hg)
    localizes := fun N hN c g δ t hc hg hct 𝓑 h𝓑 ↦
      h.localizes N hN (levels_mem hc hg) (hI N hN hc hg) 𝓑 (by
        rw [hct, levels_pair]
        exact h𝓑)
    meagre := fun N hN c g δ t hc hg hct h1 hx hT ↦
      h.meagre N hN (levels_mem hc hg) (hI N hN hc hg) ⟨h1, hx⟩ (by
        rw [hct, levels_pair]
        exact hT)
    splits := fun N hN c g δ t hc hg hct h1 hx hT H hH ↦ by
      obtain ⟨Δ, hΔ, h'⟩ := h.splits N hN (levels_mem hc hg) (hI N hN hc hg) ⟨h1, hx⟩ (by
        rw [hct, levels_pair]
        exact hT) H hH
      refine ⟨Δ, hΔ, ?_⟩
      rwa [hct, levels_pair, indices_pair] at h' }⟩

end TopologyByExample.Forcing.CreatureTower
