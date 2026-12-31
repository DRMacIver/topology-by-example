/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerPoints.FiniteRows
public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.Definability.Choice

/-!
# Partial selectors for disjoint rows

Use disjoint finite sets of natural numbers, the set with index `n`
having at least `n + 2` elements. A partial selector picks at most one
point in each set. For each sequence of sets which meet every row,
the partial selector which picks an element of the `n`-th set in the
`n`-th row meets the whole sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TowerPoints

open TransitiveModel RowHitting PartitionForcing

/-- Row `m` of a relation between natural numbers. -/
def row (e m : ZFSet.{u}) : Set ZFSet.{u} :=
  {i | i ∈ ZFSet.omega ∧ ZFSet.pair m i ∈ e}

/-- Disjoint finite rows whose sizes tend to infinity. -/
structure Rows (e : ZFSet.{u}) : Prop where
  finite : FiniteRows e
  nonempty : NonemptyRows e
  disjoint : ∀ m n i, i ∈ row e m → i ∈ row e n → m = n
  large : ∀ k : ℕ, ((k + 2 : ℕ) : ℕ∞) ≤ (row e (zfNat k)).encard

/-- A partial selector takes at most one point of each row. -/
def Sparse (e H : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∀ i ∈ H, ∀ j ∈ H,
    ZFSet.pair m i ∈ e → ZFSet.pair m j ∈ e → i = j

/-- The family of all partial selectors in a model. -/
def selectors (V : Set ZFSet.{u}) [TransitiveModel V] (e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Sparse e) (powersetIn V ZFSet.omega)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e H : ZFSet.{u}}

/-- Finite rows of the prescribed sizes can be built in any model. -/
theorem exists_rows (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ e ∈ V, Rows e := by
  obtain ⟨p, hp, hpi⟩ := hasInjectionIn_omega_prod_omega (M := V)
  have hw := omega_mem (M := V)
  let r (m : ZFSet.{u}) := insert (insert m m) (insert m m)
  let e := ZFSet.pairSep (fun m i ↦ ∃ d ∈ r m, ZFSet.pair (ZFSet.pair m d) i ∈ p)
    ZFSet.omega ZFSet.omega
  have hd : DefTerm V (fun ρ ↦ r (ρ 0)) := .succ (.succ (.var 0))
  have he : e ∈ V := pairSep_mem (by zfdef [hd]) hw hw
  have hf := isFunction_of_isFunc hpi.1
  have hmi {m d : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hd : d ∈ r m) :
      ZFSet.pair m d ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨hm, isOrdinal_omega.isTransitive _ (ZFSet.omega_succ
      (ZFSet.omega_succ hm)) hd⟩
  have hc {m d : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hd : d ∈ r m) :
      apply p (ZFSet.pair m d) ∈ row e m := by
    have h := hmi hm hd
    have hv := apply_mem_codomain hpi.1 h
    exact ⟨hv, pair_mem_pairSep.mpr ⟨hm, hv, d, hd,
      pair_apply_mem hf ((dom_eq_of_isFunc hpi.1).symm ▸ h)⟩⟩
  have hinj {x y i : ZFSet.{u}} (hx : ZFSet.pair x i ∈ p) (hy : ZFSet.pair y i ∈ p) :
      x = y := hpi.2 _ (ZFSet.pair_mem_prod.mp (hpi.1.1 hx)).1 _
        (ZFSet.pair_mem_prod.mp (hpi.1.1 hy)).1 i (ZFSet.pair_mem_prod.mp (hpi.1.1 hx)).2 hx hy
  refine ⟨e, he, fun m hm ↦ ?_, ⟨fun z hz ↦ ?_, fun m hm ↦ ?_⟩, fun m n i hmi hni ↦ ?_,
    fun k ↦ ?_⟩
  · refine ((finite_of_mem_omega (ZFSet.omega_succ (ZFSet.omega_succ hm))).image
      fun d ↦ apply p (ZFSet.pair m d)).subset ?_
    rintro i ⟨-, hi⟩
    obtain ⟨-, -, d, hd, hdi⟩ := pair_mem_pairSep.mp hi
    exact ⟨d, hd, apply_eq_of_mem hf hdi⟩
  · obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩
  · exact ⟨_, hc hm (ZFSet.mem_insert _ _)⟩
  · obtain ⟨-, -, d, -, hd⟩ := pair_mem_pairSep.mp hmi.2
    obtain ⟨-, -, d', -, hd'⟩ := pair_mem_pairSep.mp hni.2
    exact (ZFSet.pair_inj.mp (hinj hd hd')).1
  · rw [← size_zfNat.{u}]
    refine Set.encard_le_encard_of_injOn (f := fun d ↦ apply p (ZFSet.pair (zfNat k) d))
      (fun d hd ↦ hc (zfNat_mem_omega k) hd) fun x hx y hy hxy ↦ ?_
    have h {d} (hd : d ∈ r (zfNat k)) :=
      pair_apply_mem hf ((dom_eq_of_isFunc hpi.1).symm ▸ hmi (zfNat_mem_omega k) hd)
    change apply p (ZFSet.pair (zfNat k) x) = apply p (ZFSet.pair (zfNat k) y) at hxy
    exact (ZFSet.pair_inj.mp (hinj (h hx) (hxy ▸ h hy))).2

/-- Partial selectors in the model form a set in the model. -/
theorem selectors_mem (he : e ∈ V) : selectors V e ∈ V :=
  sep_mem_of_definable (by have := omega_mem (M := V); unfold Sparse; zfdef)
    (powersetIn_mem omega_mem)

/-- Every partial selector of natural numbers in the model belongs to the family. -/
theorem mem_selectors : H ∈ selectors V e ↔ (H ∈ V ∧ H ⊆ ZFSet.omega) ∧ Sparse e H :=
  ZFSet.mem_sep.trans (and_congr_left' (mem_powersetIn omega_mem))

/-- Removing an initial segment leaves a partial selector in the same model. -/
theorem tail_mem_selectors (h : H ∈ selectors V e) {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) :
    H \ j ∈ selectors V e := by
  obtain ⟨⟨hH, hsub⟩, hs⟩ := mem_selectors.mp h
  exact mem_selectors.mpr ⟨⟨sdiff_mem hH (trans omega_mem hj),
    fun _ h ↦ hsub (ZFSet.mem_sdiff.mp h).1⟩, fun m hm i hi k hk ↦
      hs m hm i (ZFSet.mem_sdiff.mp hi).1 k (ZFSet.mem_sdiff.mp hk).1⟩

/-- A diagonal choice meets the given sequence. -/
theorem Rows.catches (h : Rows e) (he : e ∈ V) :
    CatchesRows V ZFSet.omega e (selectors V e) := by
  intro D hD hseq
  have hw := omega_mem (M := V)
  obtain ⟨g, hg, hf, hhit⟩ := exists_selector_of_definable hw hw
    (P := fun n i ↦ ZFSet.pair n i ∈ e ∧ ZFSet.pair n i ∈ D) (by zfdef)
    fun n hn ↦ hseq n hn n hn
  have hm {i : ZFSet.{u}} (hi : i ∈ ran g) :
      ∃ n ∈ ZFSet.omega, ZFSet.pair n i ∈ g ∧ i ∈ row e n := by
    obtain ⟨n, hni⟩ := mem_ran.mp hi
    obtain ⟨hn, hi⟩ := ZFSet.pair_mem_prod.mp (hf.1 hni)
    exact ⟨n, hn, hni, hi, apply_eq_of_mem (isFunction_of_isFunc hf) hni ▸ (hhit n hn).1⟩
  refine ⟨ran g, mem_selectors.mpr ⟨⟨ran_mem hg, fun i hi ↦ ?_⟩, ?_⟩, fun n hn ↦ ?_⟩
  · obtain ⟨_, _, _, hi, -⟩ := hm hi
    exact hi
  · intro m _ i hi j hj hmi hmj
    obtain ⟨a, -, hai, hia⟩ := hm hi
    obtain ⟨b, -, hbj, hjb⟩ := hm hj
    obtain rfl := h.disjoint m a i ⟨hia.1, hmi⟩ hia
    obtain rfl := h.disjoint m b j ⟨hjb.1, hmj⟩ hjb
    exact (isFunction_of_isFunc hf).2 _ _ _ hai hbj
  · exact ⟨_, apply_mem_codomain hf hn, (hhit n hn).2, mem_ran.mpr
      ⟨n, pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn)⟩⟩

end TopologyByExample.Forcing.TowerPoints
