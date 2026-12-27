/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTightness.Spaces
public import TopologyByExample.Forcing.FarRelationRows.Components

/-!
# A poset adding large sets of points with small countable subsets

We are given spaces on `ω₁` as in `Spaces`. A condition consists of a countable set `s` of pairs
`(i, x)`, where `x` is a point of the space with index `i`, a countable set `t` of pairs `(i, z)`,
and a countable set of promises. For each index some closed set of the sequence has to be disjoint
from the closure of the points in `s`. A stronger condition may add points. If `(i, z)` is in the
second component of the weaker condition, then the new points with index `i` belong to the closed
set with number `z`. For every promise `f` of the weaker condition, the pairs `(z, b)` in `f` such
that all new points belong to the box `b` have to form a promise of the stronger condition.

The parameters are stored in each condition, so that a map which fixes the set of conditions fixes
the parameters.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset
open FarRelationRows (fst snd sup ht pro fst_pair snd_pair fst_mem snd_mem sup_mem ht_mem pro_mem
  definable_fst definable_snd definable_sup definable_ht definable_pro)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {e f g p q r s t x y z i γ Φ : ZFSet.{u}}

/-! ### Restricting promises -/

/-- The pairs `(z, b)` in `f` such that all points in `s` but not in `t` belong to the box `b`. -/
def restr (V : Set ZFSet.{u}) [TransitiveModel V] (X U f s t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ Within V X U s t (snd e)) f

theorem mem_restr : e ∈ restr V X U f s t ↔ e ∈ f ∧ Within V X U s t (snd e) := ZFSet.mem_sep

theorem pair_mem_restr : ZFSet.pair x y ∈ restr V X U f s t ↔
    ZFSet.pair x y ∈ f ∧ Within V X U s t y := by
  rw [mem_restr, snd_pair]

theorem Within.of_eq : Within V X U s s x := fun _ _ _ _ h h' ↦ (h' h).elim

theorem within_trans (hts : t ⊆ s) (hsr : s ⊆ r) :
    Within V X U s t x ∧ Within V X U r s x ↔ Within V X U r t x := by
  refine ⟨fun ⟨h1, h2⟩ i hi y hy hr ht ↦ ?_, fun h ↦
    ⟨fun i hi y hy hs ht ↦ h i hi y hy (hsr hs) ht, fun i hi y hy hr hs ↦
      h i hi y hy hr fun ht ↦ hs (hts ht)⟩⟩
  by_cases hs : ZFSet.pair i y ∈ s
  exacts [h1 i hi y hy hs ht, h2 i hi y hy hr hs]

theorem restr_self : restr V X U f s s = f := by
  ext e
  rw [mem_restr, and_iff_left .of_eq]

theorem restr_restr (hts : t ⊆ s) (hsr : s ⊆ r) :
    restr V X U (restr V X U f s t) r s = restr V X U f r t := by
  ext e
  simp only [mem_restr, and_assoc, within_trans hts hsr]

theorem restr_subset : restr V X U f s t ⊆ f := ZFSet.sep_subset

/-! ### Conditions -/

/-- The parameters of the poset. -/
def pars (X U A : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair X (ZFSet.pair U A)

/-- The condition with the given components. -/
def cond (X U A s t Φ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair s (ZFSet.pair t Φ)) (pars X U A)

@[simp] theorem sup_mk : sup (cond X U A s t Φ) = s := by simp [sup, cond]
@[simp] theorem ht_mk : ht (cond X U A s t Φ) = t := by simp [ht, cond]
@[simp] theorem pro_mk : pro (cond X U A s t Φ) = Φ := by simp [pro, cond]

/-- At each index some closed set of the sequence is disjoint from the closure of the points
in `s`. -/
def Apart (V : Set ZFSet.{u}) [TransitiveModel V] (X U A s : ZFSet.{u}) : Prop :=
  ∀ i ∈ X, ∃ z ∈ aleph1In V, ∀ x ∈ aleph1In V, At A i z x →
    ∃ γ ∈ aleph1In V, At U i γ x ∧ ∀ y ∈ aleph1In V, ZFSet.pair i y ∈ s → ¬ At U i γ y

/-- The set of conditions. -/
def conds (V : Set ZFSet.{u}) [TransitiveModel V] (X U A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ Apart V X U A (sup p))
    (ZFSet.prod (ZFSet.prod (ctbl V (cells V X)) (ZFSet.prod (ctbl V (cells V X))
      (ctbl V (proms V X U A)))) {pars X U A})

/-- The order of the conditions. -/
def CondLe (V : Set ZFSet.{u}) [TransitiveModel V] (X U A q p : ZFSet.{u}) : Prop :=
  sup p ⊆ sup q ∧ ht p ⊆ ht q ∧ Within V X A (sup q) (sup p) (ht p) ∧
    ∀ f ∈ pro p, restr V X U f (sup q) (sup p) ∈ pro q

theorem mk_mem : cond X U A s t Φ ∈ conds V X U A ↔ s ∈ ctbl V (cells V X) ∧
    t ∈ ctbl V (cells V X) ∧ Φ ∈ ctbl V (proms V X U A) ∧ Apart V X U A s := by
  rw [conds, ZFSet.mem_sep, sup_mk, cond, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod,
    ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  tauto

theorem eq_mk (hp : p ∈ conds V X U A) : p = cond X U A (sup p) (ht p) (pro p) := by
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  obtain ⟨s, -, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨t, -, Φ, -, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain rfl := ZFSet.mem_singleton.mp hy
  change cond X U A s t Φ = cond X U A (sup (cond X U A s t Φ)) (ht (cond X U A s t Φ))
    (pro (cond X U A s t Φ))
  rw [sup_mk, ht_mk, pro_mk]

theorem mem_conds (hp : p ∈ conds V X U A) : sup p ∈ ctbl V (cells V X) ∧
    ht p ∈ ctbl V (cells V X) ∧ pro p ∈ ctbl V (proms V X U A) ∧ Apart V X U A (sup p) := by
  rw [eq_mk hp, mk_mem] at hp
  exact hp

theorem CondLe.refl : CondLe V X U A p p :=
  ⟨fun _ h ↦ h, fun _ h ↦ h, Within.of_eq (V := V), fun _ hf ↦ by rwa [restr_self]⟩

theorem CondLe.trans (h : CondLe V X U A r q) (h' : CondLe V X U A q p) : CondLe V X U A r p :=
  ⟨fun _ hx ↦ h.1 (h'.1 hx), fun _ hx ↦ h.2.1 (h'.2.1 hx),
    (within_trans (V := V) h'.1 h.1).mp ⟨h'.2.2.1, fun i hi x hx hr hq γ hγ hp ↦
      h.2.2.1 i hi x hx hr hq γ hγ (h'.2.1 hp)⟩,
    fun f hf ↦ by
      rw [← restr_restr h'.1 h.1]
      exact h.2.2.2 _ (h'.2.2.2 f hf)⟩

theorem empty_mem_ctbl (hx : x ∈ V) : ∅ ∈ ctbl V x :=
  (mem_ctbl hx).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩

namespace Spaces

variable (S : Spaces V X U A)

include S

theorem restr_mem (hf : f ∈ V) (hs : s ∈ V) (ht : t ∈ V) : restr V X U f s t ∈ V := by
  refine sep_mem_of_definable ?_ hf
  zfdef [S.definable_within, definable_snd]
  exact fun _ ↦ snd_mem

theorem pars_mem : pars X U A ∈ V := pair_mem S.index_mem (pair_mem S.open_mem S.closed_mem)

theorem conds_mem : conds V X U A ∈ V := by
  have h1 := S.index_mem
  have h2 := S.open_mem
  have h3 := S.closed_mem
  have h4 := aleph1In_mem (M := V)
  have h5 := ctbl_mem (cells_mem (V := V) h1)
  refine sep_mem_of_definable ?_ (prod_mem (prod_mem h5 (prod_mem h5 (ctbl_mem S.proms_mem)))
    (singleton_mem S.pars_mem))
  unfold Apart At
  zfdef [definable_sup]
  exact fun _ ↦ sup_mem

theorem definable_condLe : Definable2 V (CondLe V X U A) := by
  have h1 := S.index_mem
  have h3 := S.closed_mem
  have h4 := aleph1In_mem (M := V)
  have hw := S.definable_within
  have h : Definable2 V fun q p : ZFSet.{u} ↦ (sup p ⊆ sup q ∧ ht p ⊆ ht q ∧
      ∀ i ∈ X, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ sup q → ZFSet.pair i x ∉ sup p →
        ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ ht p → ZFSet.pair i (ZFSet.pair γ x) ∈ A) ∧
      ∀ f ∈ pro p, ∃ g ∈ pro q, (∀ e ∈ g, e ∈ f ∧ Within V X U (sup q) (sup p) (snd e)) ∧
        ∀ e ∈ f, Within V X U (sup q) (sup p) (snd e) → e ∈ g := by
    zfdef [hw, definable_sup, definable_ht, definable_pro, definable_snd] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ ht_mem | exact fun _ ↦ pro_mem |
        exact fun _ ↦ snd_mem
  refine h.of_iff fun ρ _ ↦ ?_
  have he {f g s t : ZFSet.{u}} : ((∀ e ∈ g, e ∈ f ∧ Within V X U s t (snd e)) ∧
      ∀ e ∈ f, Within V X U s t (snd e) → e ∈ g) ↔ g = restr V X U f s t :=
    ⟨fun ⟨h, h'⟩ ↦ ZFSet.ext fun e ↦ ⟨fun he ↦ mem_restr.mpr (h e he), fun he ↦
      h' e (mem_restr.mp he).1 (mem_restr.mp he).2⟩, fun h ↦ ⟨fun _ he ↦ mem_restr.mp (h ▸ he),
        fun _ he hw ↦ h ▸ mem_restr.mpr ⟨he, hw⟩⟩⟩
  simp only [he, exists_eq_right, and_assoc]
  exact Iff.rfl

omit S in
theorem condLe_one : CondLe V X U A p (cond X U A ∅ ∅ ∅) := by
  refine ⟨?_, ?_, fun i _ x _ _ _ γ _ h ↦ ?_, fun f hf ↦ ?_⟩
  · rw [sup_mk]
    exact ZFSet.empty_subset _
  · rw [ht_mk]
    exact ZFSet.empty_subset _
  · rw [ht_mk] at h
    exact (ZFSet.notMem_empty _ h).elim
  · rw [pro_mk] at hf
    exact (ZFSet.notMem_empty _ hf).elim

theorem one_mem : cond X U A ∅ ∅ ∅ ∈ conds V X U A := by
  have h := empty_mem_ctbl (cells_mem (V := V) S.index_mem)
  refine mk_mem.mpr ⟨h, h, empty_mem_ctbl S.proms_mem, fun i hi ↦
    ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun x hx _ ↦ ?_⟩⟩
  obtain ⟨γ, hγ, h⟩ := S.cover i hi x hx
  exact ⟨γ, hγ, h, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The poset which adds a set of points to each of the spaces. -/
def poset : ForcingPoset V where
  P := conds V X U A
  le := ZFSet.pairSep (CondLe V X U A) (conds V X U A) (conds V X U A)
  one := cond X U A ∅ ∅ ∅
  P_mem := S.conds_mem
  le_mem := pairSep_mem S.definable_condLe S.conds_mem S.conds_mem
  one_mem := trans S.conds_mem S.one_mem
  one_mem_P := S.one_mem
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, hp, .refl⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, h₁⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, h₁.trans h₂⟩
  le_one := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, S.one_mem, condLe_one⟩

theorem le_iff : S.poset.Le q p ↔ q ∈ conds V X U A ∧ p ∈ conds V X U A ∧ CondLe V X U A q p :=
  pair_mem_pairSep

end Spaces

end TopologyByExample.Forcing.SpacePromise
