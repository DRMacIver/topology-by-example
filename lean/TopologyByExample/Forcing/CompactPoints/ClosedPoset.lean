/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Adherence
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Definability.Choice

/-!
# Countable sets of points with a given ultrafilter in their closures

Let `R` be a relation of being far with a countably compact family of points in a transitive model,
and let `z` be an ultrafilter of the model. The conditions of the poset are the countable sets `c`
of points with `z` in the closure of `c`; a condition `d` is stronger than `c` if `d` is contained
in the closure of `c`.

* `descend`: the poset.
* `descend_isCountablyClosed`: if `R` has no free sequence of length `ω₁`, then the poset is
  countably closed.
* `PointFamily.exists_below`: each condition has a stronger one inside countably many given sets
  around `z`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I R k z : ZFSet.{u}}
variable {D N T W a b c d f g q w v x α β δ η ξ : ZFSet.{u}}

/-- The set `d` is contained in the closure of the set `c`. -/
@[expose] def CloserLe (V : Set ZFSet.{u}) [TransitiveModel V] (R k d c : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ d, Adh V R k c (In k ξ)

/-- The countable sets of points with `z` in their closures. -/
@[expose] noncomputable def closers (V : Set ZFSet.{u}) [TransitiveModel V]
    (I R k z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun c ↦ Adh V R k c (· ∈ z)) (ctbl V I)

theorem mem_closers (hI : I ∈ V) : c ∈ closers V I R k z ↔
    c ∈ V ∧ c ⊆ I ∧ IsCountableIn V c ∧ Adh V R k c (· ∈ z) := by
  rw [closers, ZFSet.mem_sep, mem_ctbl hI, and_assoc, and_assoc]

namespace PointFamily

variable (S : PointFamily V I R k)

include S

theorem closers_mem (hz : z ∈ V) : closers V I R k z ∈ V :=
  sep_mem_of_definable (S.definable_adh_set hz) (ctbl_mem S.idx_mem)

theorem definable_condLe : Definable2 V (CloserLe V R k) := by
  have h := S.definable_adh
  unfold CloserLe
  exact .ball' (.var 0) (h.app (.var 2) (.var 0))

theorem condLe_refl (hc : c ⊆ I) : CloserLe V R k c c :=
  fun _ hξ ↦ S.adh_self (hc hξ) hξ

theorem condLe_of_subset (hc : c ⊆ I) (h : d ⊆ c) : CloserLe V R k d c :=
  fun _ hξ ↦ S.adh_self (hc (h hξ)) (h hξ)

theorem condLe_trans (hc : c ⊆ I) (h : CloserLe V R k d c) (h' : CloserLe V R k c b) :
    CloserLe V R k d b := fun ξ hξ ↦ S.adh_trans hc h' (h ξ hξ)

/-- A countable dense set of points. -/
@[expose] noncomputable def top : ZFSet.{u} := S.dense.choose

theorem adh_top {P : ZFSet.{u} → Prop} (hP : IsUltra V P) : Adh V R k S.top P :=
  fun A hA h a ha hPa hf ↦ by
    obtain rfl := S.dense.choose_spec.2.2.2 A hA h a ha hf
    obtain ⟨n, hn⟩ := hP.nonempty hPa
    exact ZFSet.notMem_empty _ hn

theorem top_mem (hzu : IsUltra V (· ∈ z)) : S.top ∈ closers V I R k z :=
  have h := S.dense.choose_spec
  (mem_closers S.idx_mem).mpr ⟨h.1, h.2.1, h.2.2.1, S.adh_top hzu⟩

/-- Below each condition there is one such that all points in its closure are deep in countably many
given sets around `z`. -/
theorem exists_below (hF : NoFree V R) (hz : z ∈ V) (hzu : IsUltra V (· ∈ z))
    (hb : b ∈ closers V I R k z) (hN : N ∈ V) (hNs : N ⊆ realsIn V) (hNc : IsCountableIn V N)
    (hNz : ∀ W ∈ N, Around V R z W) : ∃ d ∈ closers V I R k z, CloserLe V R k d b ∧
      ∀ ξ ∈ I, Adh V R k d (In k ξ) → ∀ W ∈ N, Deep V R k ξ W := by
  have h1 := S.idx_mem
  have hbV := trans (S.closers_mem hz) hb
  obtain ⟨T, hT, hTf, hTs⟩ := exists_selector_of_definable (omega_mem (M := V)) (ctbl_mem h1)
    (P := fun _ c ↦ c = b) (.eq' (.var 1) (.const hbV)) fun _ _ ↦ ⟨b, ZFSet.sep_subset hb, rfl⟩
  obtain ⟨d, hd, hdz, hdT, hdN⟩ := S.exists_lower hF hz hzu omega_mem_aleph1In
    ⟨∅, ZFSet.omega_zero⟩ hT hTf (fun w hw v hv ↦ by
      rw [hTs w hw, hTs v (isOrdinal_omega.isTransitive.mem_trans hv hw)]
      exact S.condLe_refl ((mem_closers S.idx_mem).mp hb).2.1)
    (fun v hv ↦ by
      rw [hTs v hv]
      exact ((mem_closers S.idx_mem).mp hb).2.2.2) hN hNs hNc hNz
  have hdb := hdT ∅ ZFSet.omega_zero
  rw [hTs ∅ ZFSet.omega_zero] at hdb
  exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, hdz⟩, hdb, hdN⟩

end PointFamily

/-- **The poset of countable sets of points which have `z` in their closures.** A stronger condition
is contained in the closure of a weaker one. -/
@[expose] noncomputable def descend (S : PointFamily V I R k) (hz : z ∈ V)
    (hzu : IsUltra V (· ∈ z)) : ForcingPoset V where
  P := closers V I R k z
  le := ZFSet.pairSep (CloserLe V R k) (closers V I R k z) (closers V I R k z)
  one := S.top
  P_mem := S.closers_mem hz
  le_mem := pairSep_mem S.definable_condLe (S.closers_mem hz) (S.closers_mem hz)
  one_mem := ((mem_closers S.idx_mem).mp (S.top_mem hzu)).1
  one_mem_P := S.top_mem hzu
  le_subset := fun x hx ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun c hc ↦
  pair_mem_pairSep.mpr ⟨hc, hc, S.condLe_refl ((mem_closers S.idx_mem).mp hc).2.1⟩
  le_trans := fun a b c h h' ↦ by
    obtain ⟨ha, hb, h⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hc, h'⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨ha, hc, S.condLe_trans ((mem_closers S.idx_mem).mp hb).2.1 h h'⟩
  le_one := fun c hc ↦ pair_mem_pairSep.mpr ⟨hc, S.top_mem hzu, fun _ hξ ↦
    S.adh_top (S.isUltra (((mem_closers S.idx_mem).mp hc).2.1 hξ))⟩

variable (S : PointFamily V I R k) (hz : z ∈ V) (hzu : IsUltra V (· ∈ z))

theorem descend_P : (descend S hz hzu).P = closers V I R k z := rfl

theorem descend_one : (descend S hz hzu).one = S.top := rfl

theorem descend_le : (descend S hz hzu).Le d c ↔
    d ∈ closers V I R k z ∧ c ∈ closers V I R k z ∧ CloserLe V R k d c := pair_mem_pairSep

/-- **The poset is countably closed** if there is no free sequence. -/
theorem descend_isCountablyClosed (hF : NoFree V R) :
    IsCountablyClosedIn V (descend S hz hzu) := by
  intro s hs hsf hd
  have hm (n : ℕ) : apply s (zfNat n) ∈ closers V I R k z :=
    apply_mem_codomain hsf (zfNat_mem_omega n)
  have hle {m n : ℕ} (h : m ≤ n) :
      (descend S hz hzu).Le (apply s (zfNat n)) (apply s (zfNat m)) := by
    induction n, h using Nat.le_induction with
    | base => exact (descend S hz hzu).le_refl _ (hm m)
    | succ n _ ih => exact (descend S hz hzu).le_trans (hd n) ih
  obtain ⟨d, hd, hdz, hdT, -⟩ := S.exists_lower hF hz hzu omega_mem_aleph1In
    ⟨∅, ZFSet.omega_zero⟩ hs ⟨fun x hx ↦ by
      obtain ⟨n, hn, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hx)
      have hc : c ∈ closers V I R k z := hc
      exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.sep_subset hc⟩, hsf.2⟩ (fun w hw v hv ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hw
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hw hv)
        exact ((descend_le S hz hzu).mp (hle (zfNat_mem_iff.mp hv).le)).2.2)
    (fun v hv ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hv
      exact ((mem_closers S.idx_mem).mp (hm n)).2.2.2)
    (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
    fun W hW ↦ (ZFSet.notMem_empty _ hW).elim
  have hd' : d ∈ closers V I R k z := ZFSet.mem_sep.mpr ⟨hd, hdz⟩
  exact ⟨d, hd', fun n ↦ (descend_le S hz hzu).mpr ⟨hd', hm n, hdT _ (zfNat_mem_omega n)⟩⟩

end TopologyByExample.Forcing.CompactPoints
