/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Definability.Tail
public import TopologyByExample.Forcing.HechlerQSet.Poset
public import TopologyByExample.Forcing.Iteration.Iterand.SmallNames

/-!
# The avoiding posets with conditions which are sets of the ground model

The avoiding poset for a family of sets of natural numbers has conditions `(s, φ)`, where `s` is a
finite sequence and `φ` assigns to each finite sequence a set of values which is almost covered by
finitely many members of the family. We code the condition `(s, φ)` by the union of `φ` and a
marker for `s`, so the conditions are subsets of a countable set of the ground model. The family
consists of the sections of a set `B` at the indices described by a set `c` and a filter `g`. The
order is given by a formula with the parameters `c` and `g`, so the posets can be the iterands of an
iteration with a bookkeeping function.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.AvoidCoding

open TransitiveModel Hechler Avoid

variable {x y s t c g W B : ZFSet.{u}}

/-- The set whose subsets are used as conditions. -/
def cells : ZFSet.{u} := ZFSet.prod natSeqs (insert ZFSet.omega ZFSet.omega)

/-- The set of cells belongs to every model. -/
theorem cells_mem {N : Set ZFSet.{u}} [TransitiveModel N] : cells.{u} ∈ N :=
  prod_mem natSeqs_mem (insert_mem omega_mem omega_mem)

/-- The values to be avoided according to the condition `x`. -/
def avoided (x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (· ∈ ZFSet.prod natSeqs ZFSet.omega) x

/-- Membership in the set of values to be avoided. -/
theorem pair_mem_avoided {v k : ZFSet.{u}} (hv : v ∈ natSeqs.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    ZFSet.pair v k ∈ avoided x ↔ ZFSet.pair v k ∈ x :=
  ZFSet.mem_sep.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hv, hk⟩))

/-- The set of values to be avoided belongs to the model. -/
theorem avoided_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hx : x ∈ N) : avoided x ∈ N := by
  have h : ZFSet.prod natSeqs.{u} ZFSet.omega ∈ N := prod_mem natSeqs_mem omega_mem
  exact sep_mem_of_definable (by zfdef) hx

/-- The marker of the condition `x` shows that its finite sequence is `s`. -/
def Stem (x s : ZFSet.{u}) : Prop :=
  ∀ v ∈ natSeqs.{u}, ZFSet.pair v ZFSet.omega ∈ x ↔ v = s ∧ v ≠ ∅

/-- A condition has at most one finite sequence. -/
theorem Stem.unique (h : Stem x s) (h' : Stem x t) (hs : s ∈ natSeqs.{u}) (ht : t ∈ natSeqs.{u}) :
    s = t := by
  by_cases h0 : s = ∅
  · by_contra hne
    have ht0 : t ≠ ∅ := fun h ↦ hne (h0.trans h.symm)
    exact hne ((h t ht).mp ((h' t ht).mpr ⟨rfl, ht0⟩)).1.symm
  · exact ((h' s hs).mp ((h s hs).mpr ⟨rfl, h0⟩)).1

/-- The indices described by `c` and `g`. -/
def target (W c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun ξ ↦ ∃ p ∈ g, ZFSet.pair p ξ ∈ c) W

/-- The relation which gives the family of sets to be avoided. -/
def rel (W c g : ZFSet.{u}) : ZFSet.{u} := ZFSet.prod {∅} (target W c g)

/-- The relation belongs to the model. -/
theorem rel_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hW : W ∈ N) (hc : c ∈ N) (hg : g ∈ N) :
    rel W c g ∈ N :=
  prod_mem (singleton_mem (empty_mem N)) (sep_mem_of_definable (by zfdef) hW)

/-- The indices related to `∅` are the described ones. -/
theorem pair_mem_rel {ξ : ZFSet.{u}} : ZFSet.pair ∅ ξ ∈ rel W c g ↔ ξ ∈ target W c g :=
  ZFSet.pair_mem_prod.trans (and_iff_right (ZFSet.mem_singleton.mpr rfl))

section Formula

/-- The formula which says that the sections of the condition `x` are small. -/
def SmallOn (T : Set ZFSet.{u}) (F w W B c g x : ZFSet.{u}) : Prop :=
  ∀ v ∈ F, ∀ D ∈ T, D ⊆ w → (∀ m ∈ w, ∃ j ∈ w, m ∈ j ∧ j ∈ D) → (∀ k ∈ D, ZFSet.pair v k ∈ x) →
    ∃ ξ ∈ W, (∃ p ∈ g, ZFSet.pair p ξ ∈ c) ∧
      ∀ m ∈ w, ∃ j ∈ w, m ∈ j ∧ j ∈ D ∧ ZFSet.pair ξ j ∈ B

/-- The formula which says that `x` is a condition with the finite sequence `s`. -/
def CondOn (T : Set ZFSet.{u}) (X F w W B c g x s : ZFSet.{u}) : Prop :=
  x ⊆ X ∧ (∀ v ∈ F, ZFSet.pair v w ∈ x ↔ v = s ∧ ¬ v = ∅) ∧ SmallOn T F w W B c g x

/-- The formula for the order. -/
def AvoidOn (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ s ∈ ρ 3, ∃ t ∈ ρ 3, CondOn T (ρ 2) (ρ 3) (ρ 4) (ρ 6) (ρ 7) (ρ 9) (ρ 10) (ρ 0) s ∧
    CondOn T (ρ 2) (ρ 3) (ρ 4) (ρ 6) (ρ 7) (ρ 9) (ρ 10) (ρ 1) t ∧ t ⊆ s ∧
    (∀ v ∈ ρ 3, ∀ k ∈ ρ 4, ZFSet.pair v k ∈ ρ 1 → ZFSet.pair v k ∈ ρ 0) ∧
    ∀ v ∈ ρ 3, ∀ k ∈ ρ 4, t ⊆ v → (∃ r ∈ ρ 3, r = snoc v k ∧ r ⊆ s) → ¬ ZFSet.pair v k ∈ ρ 1

open CanjarIteration in
/-- The order is given by a formula. -/
theorem pure_avoidOn : PureFormula AvoidOn.{u} := by
  unfold AvoidOn CondOn SmallOn
  repeat' first
    | with_reducible refine PureFormula.iff ?_ ?_
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.isSnoc _ _ _).toPureFormula
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.isEmpty _).toPureFormula

/-- The parameters of the formula. -/
def par (W B : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 2 => cells
  | 3 => natSeqs
  | 4 => ZFSet.omega
  | 6 => W
  | 7 => B
  | _ => ∅

/-- The parameters belong to the model. -/
theorem par_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hW : W ∈ N) (hB : B ∈ N) (i : ℕ) :
    par W B i ∈ N := by
  unfold par
  split
  exacts [cells_mem, natSeqs_mem, omega_mem, hW, hB, empty_mem N]

/-- The condition `x` is below `y`. -/
def Below (N : Set ZFSet.{u}) (W B c g x y : ZFSet.{u}) : Prop :=
  AvoidOn N (Iterand.assign (par W B) c g x y)

end Formula

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The set `x` is a condition with the finite sequence `s`. -/
structure IsCond (N : Set ZFSet.{u}) [TransitiveModel N] (W B c g x s : ZFSet.{u}) : Prop where
  stem_mem : s ∈ natSeqs.{u}
  subset : x ⊆ cells
  stem : Stem x s
  small : avoided x ∈ small N B (rel W c g)

private theorem condOn_iff (hx : x ∈ N) (hs : s ∈ natSeqs.{u}) :
    CondOn N cells natSeqs ZFSet.omega W B c g x s ↔ IsCond N W B c g x s := by
  have key : SmallOn N natSeqs ZFSet.omega W B c g x ↔ avoided x ∈ small N B (rel W c g) := by
    have hs : avoided x ⊆ ZFSet.prod natSeqs ZFSet.omega := fun _ h ↦ (ZFSet.mem_sep.mp h).2
    rw [mem_small, and_iff_right (avoided_mem hx), and_iff_right hs]
    refine forall₂_congr fun v hv ↦ forall₂_congr fun D _ ↦ forall_congr' fun hD ↦
      imp_congr_right fun _ ↦ imp_congr (forall₂_congr fun k hk ↦
        (pair_mem_avoided hv (hD hk)).symm) ?_
    constructor
    · rintro ⟨ξ, hξ, hp, h⟩
      have hr := pair_mem_rel.mpr (ZFSet.mem_sep.mpr ⟨hξ, hp⟩)
      exact ⟨ξ, mem_ran.mpr ⟨_, hr⟩, hr, h⟩
    · rintro ⟨ξ, -, hr, h⟩
      obtain ⟨hξ, hp⟩ := ZFSet.mem_sep.mp (pair_mem_rel.mp hr)
      exact ⟨ξ, hξ, hp, h⟩
  unfold CondOn
  rw [key]
  exact ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨hs, h1, h2, h3⟩, fun h ↦ ⟨h.subset, h.stem, h.small⟩⟩

/-- The meaning of the formula. -/
theorem below_iff (hx : x ∈ N) (hy : y ∈ N) : Below N W B c g x y ↔
    ∃ s t, IsCond N W B c g x s ∧ IsCond N W B c g y t ∧ ALe s (avoided x) t (avoided y) := by
  have h (s) (hs : s ∈ natSeqs.{u}) (t) (ht : t ∈ natSeqs.{u}) : (t ⊆ s ∧
      (∀ v ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair v k ∈ y → ZFSet.pair v k ∈ x) ∧
      ∀ v ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u}, t ⊆ v → (∃ r ∈ natSeqs.{u}, r = snoc v k ∧ r ⊆ s) →
        ¬ ZFSet.pair v k ∈ y) ↔ ALe s (avoided x) t (avoided y) := by
    rw [← ale_iff]
    refine and_congr_right fun _ ↦ and_congr ⟨fun h z hz ↦ ?_, fun h v hv k hk hy ↦ ?_⟩
      (forall₂_congr fun v hv ↦ forall₂_congr fun k hk ↦ imp_congr_right fun _ ↦
        imp_congr_right fun _ ↦ not_congr (pair_mem_avoided hv hk).symm)
    · obtain ⟨hz, hz'⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨v, hv, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz'
      exact (pair_mem_avoided hv hk).mpr (h v hv k hk hz)
    · exact (pair_mem_avoided hv hk).mp (h ((pair_mem_avoided hv hk).mpr hy))
  constructor
  · rintro ⟨s, hs, t, ht, h1, h2, h3⟩
    exact ⟨s, t, (condOn_iff hx hs).mp h1, (condOn_iff hy ht).mp h2, (h s hs t ht).mp h3⟩
  · rintro ⟨s, t, h1, h2, h3⟩
    have hs := h1.stem_mem
    have ht := h2.stem_mem
    exact ⟨s, hs, t, ht, (condOn_iff hx hs).mpr h1, (condOn_iff hy ht).mpr h2,
      (h s hs t ht).mpr h3⟩

/-- The order is definable in the model. -/
theorem definable_below (hW : W ∈ N) (hB : B ∈ N) (hc : c ∈ N) (hg : g ∈ N) :
    Definable2 N (Below N W B c g) := by
  refine (DefinablePred.spec_tail pure_avoidOn.toDefinablePred 2
    (ν := fun i ↦ Iterand.assign (par W B) c g ∅ ∅ (i + 2)) fun i ↦ ?_).of_iff fun ρ _ ↦
      iff_of_eq (congrArg (AvoidOn N) (funext fun i ↦ ?_))
  · unfold Iterand.assign
    split
    all_goals first | exact par_mem hW hB _ | exact hc | exact hg | exact empty_mem N
  · rcases i with _ | _ | i
    · rfl
    · rfl
    · rw [ite_eq_right (by omega : ¬ i + 1 + 1 < 2)]
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | i <;> rfl

/-- The code of the condition `(s, φ)`. -/
def code (s φ : ZFSet.{u}) : ZFSet.{u} :=
  φ ∪ ZFSet.sep (fun _ ↦ s ≠ ∅) {ZFSet.pair s ZFSet.omega}

theorem code_mem {φ : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) (hφ : φ ∈ N) : code s φ ∈ N :=
  union_mem hφ (sep_mem_of_definable (by zfdef)
    (singleton_mem (pair_mem (trans natSeqs_mem hs) omega_mem)))

/-- The code of `(s, φ)` is a condition with the finite sequence `s`. -/
theorem isCond_code {φ : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) (hφ : φ ∈ small N B (rel W c g)) :
    IsCond N W B c g (code s φ) s ∧ avoided (code s φ) = φ := by
  have hφs := (mem_small.mp hφ).2.1
  have hm {z : ZFSet.{u}} : z ∈ code s φ ↔ z ∈ φ ∨ z = ZFSet.pair s ZFSet.omega ∧ s ≠ ∅ :=
    ZFSet.mem_union.trans (or_congr_right (ZFSet.mem_sep.trans
      (and_congr_left' ZFSet.mem_singleton)))
  have he : avoided (code s φ) = φ := ZFSet.ext fun z ↦ by
    refine ZFSet.mem_sep.trans ⟨fun ⟨h, h'⟩ ↦ (hm.mp h).resolve_right fun ⟨hz, _⟩ ↦ ?_,
      fun h ↦ ⟨hm.mpr (.inl h), hφs h⟩⟩
    subst hz
    exact ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp h').2
  refine ⟨⟨hs, fun z hz ↦ ?_, fun v hv ↦ hm.trans ⟨?_, fun ⟨h, h0⟩ ↦ .inr ⟨by rw [h], h ▸ h0⟩⟩,
    he.symm ▸ hφ⟩, he⟩
  · rcases hm.mp hz with hz | ⟨rfl, -⟩
    · obtain ⟨v, hv, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hφs hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hv, ZFSet.mem_insert_of_mem _ hk⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_insert _ _⟩
  · rintro (h | ⟨h, h0⟩)
    · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hφs h)).2).elim
    · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h
      exact ⟨rfl, h0⟩

/-- The empty set codes the empty sequence and the empty assignment. -/
theorem code_empty : code ∅ ∅ = (∅ : ZFSet.{u}) := by
  refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
  rcases ZFSet.mem_union.mp hz with h | h
  · exact ZFSet.notMem_empty _ h
  · exact (ZFSet.mem_sep.mp h).2 rfl

/-- The empty set is a condition. -/
theorem isCond_empty : IsCond N W B c g ∅ ∅ ∧ avoided (∅ : ZFSet.{u}) = ∅ := by
  have := isCond_code (N := N) (W := W) (B := B) (c := c) (g := g) empty_mem_finSeqs_omega
    empty_small
  rwa [code_empty] at this

variable (hW : W ∈ N) (hB : B ∈ N) (hc : c ∈ N) (hg : g ∈ N)

/-- **The avoiding poset** for the sections of `B` at the indices described by `c` and `g`. -/
def poset : ForcingPoset N where
  P := ZFSet.sep (fun x ↦ Below N W B c g x x) (powersetIn N cells)
  le := ZFSet.pairSep (Below N W B c g) (powersetIn N cells) (powersetIn N cells)
  one := ∅
  P_mem := sep_mem_of_definable (((definable_below hW hB hc hg).reindex fun _ ↦ 0).of_iff
    fun _ _ ↦ Iff.rfl) (powersetIn_mem cells_mem)
  le_mem := pairSep_mem (definable_below hW hB hc hg) (powersetIn_mem cells_mem)
    (powersetIn_mem cells_mem)
  one_mem := empty_mem N
  one_mem_P := ZFSet.mem_sep.mpr ⟨(mem_powersetIn cells_mem).mpr
    ⟨empty_mem N, ZFSet.empty_subset _⟩, (below_iff (empty_mem N) (empty_mem N)).mpr
      ⟨∅, ∅, isCond_empty.1, isCond_empty.1, .refl⟩⟩
  le_subset := fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
    have hxN := ((mem_powersetIn cells_mem).mp hx).1
    have hyN := ((mem_powersetIn cells_mem).mp hy).1
    obtain ⟨s, t, h1, h2, -⟩ := (below_iff hxN hyN).mp h
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_sep.mpr ⟨hx, (below_iff hxN hxN).mpr ⟨s, s, h1, h1, .refl⟩⟩,
        ZFSet.mem_sep.mpr ⟨hy, (below_iff hyN hyN).mpr ⟨t, t, h2, h2, .refl⟩⟩⟩
  le_refl := fun x hx ↦ by
    obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
    exact pair_mem_pairSep.mpr ⟨hx, hx, h⟩
  le_trans := fun x y z h h' ↦ by
    obtain ⟨hx, hy, h⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hz, h'⟩ := pair_mem_pairSep.mp h'
    have hxN := ((mem_powersetIn cells_mem).mp hx).1
    have hyN := ((mem_powersetIn cells_mem).mp hy).1
    have hzN := ((mem_powersetIn cells_mem).mp hz).1
    obtain ⟨s, t, h1, h2, h3⟩ := (below_iff hxN hyN).mp h
    obtain ⟨t', r, h4, h5, h6⟩ := (below_iff hyN hzN).mp h'
    obtain rfl := h2.stem.unique h4.stem h2.stem_mem h4.stem_mem
    exact pair_mem_pairSep.mpr ⟨hx, hz, (below_iff hxN hzN).mpr
      ⟨s, r, h1, h5, h3.trans h6 h1.stem_mem h2.stem_mem⟩⟩
  le_one := fun x hx ↦ by
    obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
    have hxN := ((mem_powersetIn cells_mem).mp hx).1
    obtain ⟨s, -, h1, -⟩ := (below_iff hxN hxN).mp h
    refine pair_mem_pairSep.mpr ⟨hx, (mem_powersetIn cells_mem).mpr
      ⟨empty_mem N, ZFSet.empty_subset _⟩, (below_iff hxN (empty_mem N)).mpr
        ⟨s, ∅, h1, isCond_empty.1, ?_⟩⟩
    rw [isCond_empty (N := N) (W := W) (B := B) (c := c) (g := g) |>.2]
    exact ⟨ZFSet.empty_subset _, ZFSet.empty_subset _, fun _ _ _ _ _ _ ↦ ZFSet.notMem_empty _⟩

variable {hW hB hc hg}

/-- The conditions of the avoiding poset. -/
theorem mem_poset : x ∈ (poset hW hB hc hg).P ↔ x ∈ N ∧ ∃ s, IsCond N W B c g x s := by
  change x ∈ ZFSet.sep (fun x ↦ Below N W B c g x x) (powersetIn N cells) ↔ _
  rw [ZFSet.mem_sep, mem_powersetIn cells_mem, and_assoc]
  refine and_congr_right fun hx ↦ ?_
  rw [below_iff hx hx]
  exact ⟨fun ⟨_, s, _, h, _⟩ ↦ ⟨s, h⟩, fun ⟨s, h⟩ ↦ ⟨h.subset, s, s, h, h, .refl⟩⟩

/-- The order of the avoiding poset is given by the formula. -/
theorem poset_le (hx : x ∈ N) (hy : y ∈ N) :
    (poset hW hB hc hg).Le x y ↔ Below N W B c g x y := by
  refine pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ?_⟩
  obtain ⟨s, t, h1, h2, -⟩ := (below_iff hx hy).mp h
  exact ⟨(mem_powersetIn cells_mem).mpr ⟨hx, h1.subset⟩,
    (mem_powersetIn cells_mem).mpr ⟨hy, h2.subset⟩, h⟩

/-- The conditions are sets of cells. -/
theorem poset_subset (hx : x ∈ (poset hW hB hc hg).P) : x ⊆ cells :=
  let ⟨_, h⟩ := (mem_poset.mp hx).2; h.subset

/-- The poset is a copy of the avoiding poset for the given family. -/
theorem exists_isCopy : ∃ e ∈ N, IsCopy (small N B (rel W c g)) (poset hW hB hc hg).le
    (poset hW hB hc hg).P e := by
  let Q := poset hW hB hc hg
  let F := small N B (rel W c g)
  have hP : Q.P ∈ N := Q.P_mem
  have hFN : F ∈ N := small_mem hB (rel_mem hW hc hg)
  have hFS : natSeqs.{u} ∈ N := natSeqs_mem
  have hF {φ : ZFSet.{u}} (h : φ ∈ F) := mem_small.mp h
  let e := ZFSet.pairSep (fun x q ↦ ∃ s ∈ natSeqs.{u}, ∃ φ ∈ F, q = ZFSet.pair s φ ∧
    (∀ v ∈ natSeqs.{u}, ZFSet.pair v ZFSet.omega ∈ x ↔ v = s ∧ ¬ v = ∅) ∧ ∀ v ∈ natSeqs.{u},
      ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair v k ∈ φ ↔ ZFSet.pair v k ∈ x) Q.P (ZFSet.prod natSeqs F)
  have he : e ∈ N := pairSep_mem (by zfdef) hP (prod_mem hFS hFN)
  have hm {x s φ : ZFSet.{u}} : ZFSet.pair x (ZFSet.pair s φ) ∈ e ↔
      x ∈ Q.P ∧ s ∈ natSeqs.{u} ∧ φ ∈ F ∧ Stem x s ∧ φ = avoided x := by
    refine pair_mem_pairSep.trans (and_congr_right fun _ ↦ ⟨?_, ?_⟩)
    · rintro ⟨-, s', hs, φ', hφ, h, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      refine ⟨hs, hφ, h1, ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩⟩
      · obtain ⟨v, hv, k, hk, rfl⟩ := ZFSet.mem_prod.mp ((hF hφ).2.1 hz)
        exact (pair_mem_avoided hv hk).mpr ((h2 v hv k hk).mp hz)
      · obtain ⟨hz, hz'⟩ := ZFSet.mem_sep.mp hz
        obtain ⟨v, hv, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz'
        exact (h2 v hv k hk).mpr hz
    · rintro ⟨hs, hφ, h1, rfl⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩, s, hs, _, hφ, rfl, h1,
        fun v hv k hk ↦ pair_mem_avoided hv hk⟩
  have h0 := isCond_empty (N := N) (W := W) (B := B) (c := c) (g := g)
  refine ⟨e, he, fun x hx ↦ ?_, fun s hs φ hφ ↦ ?_, ⟨∅, Q.one_mem_P, rfl, hm.mpr
    ⟨Q.one_mem_P, empty_mem_finSeqs_omega, empty_small, h0.1.stem, h0.2.symm⟩⟩,
      ⟨∅, empty_small, rfl⟩, ?_⟩
  · obtain ⟨-, s, h⟩ := mem_poset.mp hx
    exact ⟨s, h.stem_mem, _, h.small, hm.mpr ⟨hx, h.stem_mem, h.small, h.stem, rfl⟩⟩
  · obtain ⟨h, h'⟩ := isCond_code hs hφ
    have hx : code s φ ∈ Q.P := mem_poset.mpr ⟨code_mem hs (hF hφ).1, s, h⟩
    exact ⟨_, hx, hm.mpr ⟨hx, hs, hφ, h.stem, h'.symm⟩⟩
  · intro x hx y hy s _ t _ φ _ ψ _ h h'
    obtain ⟨-, hs, hφ, h1, rfl⟩ := hm.mp h
    obtain ⟨-, ht, hψ, h2, rfl⟩ := hm.mp h'
    have hxN := trans hP hx
    have hyN := trans hP hy
    refine (poset_le hxN hyN).trans ((below_iff hxN hyN).trans ⟨?_, fun h ↦ ⟨s, t,
      ⟨hs, poset_subset hx, h1, hφ⟩, ⟨ht, poset_subset hy, h2, hψ⟩, h⟩⟩)
    rintro ⟨s', t', h3, h4, h⟩
    obtain rfl := h1.unique h3.stem hs h3.stem_mem
    obtain rfl := h2.unique h4.stem ht h4.stem_mem
    exact h

/-- The avoiding posets, as posets given by a formula with parameters of the ground model. -/
def avoidData {M : Set ZFSet.{u}} [TransitiveModel M] {B : ZFSet.{u}} (hB : B ∈ M) :
    Iterand.Described M where
  form := AvoidOn
  par := par (aleph1In M) B
  X := cells
  one := ∅
  pure := pure_avoidOn
  par_mem := par_mem aleph1In_mem hB
  X_mem := cells_mem
  one_mem := empty_mem M
  one_subset := ZFSet.empty_subset _
  poset := fun _ _ hN _ _ hc hg ↦ poset (hN aleph1In_mem) (hN hB) hc hg
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ _ _ _ _ _ _ ↦ poset_subset
  form_iff := fun _ _ _ _ _ _ _ _ hσ _ hτ ↦ (poset_le hσ hτ).symm

end TopologyByExample.Forcing.AvoidCoding
