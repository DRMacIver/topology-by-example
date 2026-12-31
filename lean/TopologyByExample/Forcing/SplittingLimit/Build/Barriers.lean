/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.History
public import TopologyByExample.Forcing.SplittingLimit.Build.Supply

/-!
# Sparing the earlier blocks

For a lower record we pass over the small indices and every block touched by a
previous choice in the simultaneous activation. Each point can touch only one block
of a record. Hence only finitely many lower blocks are ever forbidden at a step.
Every fresh block we do touch has index at least the entire cost of that choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

open PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b e t r n m d A F H I p x y : ZFSet.{u}}

/-- An upper bound for one step, n neighbourhoods with n² witnesses apiece. -/
def cube (n : ZFSet.{u}) := ZFSet.prod n (ZFSet.prod n n)

/-- The supply of possible blocks at a stage. -/
def pool (V : Set ZFSet.{u}) [TransitiveModel V] (a : ZFSet.{u}) :=
  finSubsetsIn V (powersetIn V a)

/-- The target previously served by a history entry. -/
def sourceOf (p : ZFSet.{u}) := fst (fst p)

/-- Avoid the earlier choices of this same simultaneous activation in both directions. -/
def Apart (t A d : ZFSet.{u}) : Prop :=
  ∀ p ∈ A, ∀ y ∈ snd p, (y ∩ low t ≠ d) ∧
    (low (sourceOf p) ⊆ low t → y ≠ centre t ∩ low (sourceOf p) →
      d ∩ low (sourceOf p) ≠ y)

/-- An earlier batch has already touched the m-th block. -/
def Used (A r m : ZFSet.{u}) : Prop :=
  ∃ p ∈ A, ∃ y ∈ snd p, y ∩ low r ∈ block r m

/-- A block is too early or already used. -/
def Barred (V : Set ZFSet.{u}) (A r n m : ZFSet.{u}) : Prop :=
  ¬ HasInjectionIn V (cube n) m ∨ Used A r m

/-- The new point honours all barred blocks in a finite list. -/
def Spare (V : Set ZFSet.{u}) (t A F n d : ZFSet.{u}) : Prop :=
  ∀ r ∈ F, low r ⊆ low t → centre t ∩ low r = centre r →
    ∀ m ∈ ZFSet.omega, Barred V A r n m → d ∩ low r ∉ block r m

theorem pool_mem (ha : a ∈ V) : pool V a ∈ V := finSubsetsIn_mem (powersetIn_mem ha)

theorem pool_finite (ha : a ∈ V) (hx : x ∈ pool V a) : {y | y ∈ x}.Finite :=
  finite_of_mem_finSubsetsIn (powersetIn_mem ha) hx

theorem cube_mem (V : Set ZFSet.{u}) [TransitiveModel V] (hn : n ∈ ZFSet.omega) : cube n ∈ V :=
  have h := trans (M := V) omega_mem hn
  prod_mem h (prod_mem h h)

theorem cube_size (hn : n ∈ ZFSet.omega) :
    size (cube n) = ↑(num n * (num n * num n)) := by
  rw [cube, size_prod, size_prod, size_num (omega_fin hn)]
  norm_cast

theorem cube_injects (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) :
    HasInjectionIn V (cube n) m ↔ num n * (num n * num n) ≤ num m := by
  rw [hasInjectionIn_iff_size (cube_mem V hn) (trans omega_mem hm)
    (Set.encard_ne_top_iff.mpr (omega_fin hm)), cube_size hn, size_num (omega_fin hm)]
  norm_cast

theorem into_cube (hn : n ∈ ZFSet.omega) (hx : x ∈ V) (hf : {d | d ∈ x}.Finite) :
    HasInjectionIn V x (cube n) ↔ num x ≤ num n * (num n * num n) := by
  rw [hasInjectionIn_iff_size hx (cube_mem V hn)
    (by rw [cube_size hn]; exact ENat.natCast_ne_top _),
    cube_size hn, size_num hf]
  norm_cast

theorem late_notin (h : Sound V a r) (x : ZFSet.{u}) :
    Late (fun m ↦ x ∉ block r m) := by
  by_cases he : ∃ m ∈ ZFSet.omega, x ∈ block r m
  · obtain ⟨m, hm, hx⟩ := he
    exact (late_ne m).mono fun _ hn hne hy ↦ hne (h.disjoint hn hm hy hx)
  exact .of_all fun _ hm hx ↦ he ⟨_, hm, hx⟩

private theorem late_unused (ha : a ∈ V) (hh : History I (pool V a) A)
    (h : Sound V a r) : Late (fun m ↦ ¬ Used A r m) := by
  have he := late_fin (p := fun p m ↦ ∀ y ∈ snd p, y ∩ low r ∉ block r m) hh.1 fun p hp ↦
    late_fin (p := fun y m ↦ y ∩ low r ∉ block r m) (pool_finite ha (hh.val hp))
      fun y _ ↦ late_notin h _
  refine he.mono fun _ _ h ⟨p, hp, y, hy, hz⟩ ↦ ?_
  exact h _ hp _ hy hz

theorem late_allowed (ha : a ∈ V) (hh : History I (pool V a) A)
    (h : Sound V a r) (hn : n ∈ ZFSet.omega) : Late (fun m ↦ ¬ Barred V A r n m) := by
  have ht := late_subset (zfNat_mem_omega.{u} (num n * (num n * num n)))
  refine (ht.and (late_unused ha hh h)).mono fun m hm he hb ↦ ?_
  have hc := zfNat_subset_iff.mp (show zfNat (num n * (num n * num n)) ⊆ zfNat (num m) from by
    rw [omega_num hm]
    exact he.1)
  exact he.2 (hb.resolve_left (fun hi ↦ hi ((cube_injects hn hm).mpr hc)))

private theorem late_away (h : Sound V a r) (hr : r ∈ V) (he : IsInjection (low t) ZFSet.omega e)
    (hle : low r ⊆ low t) (hc : centre t ∩ low r = centre r) (hm : m ∈ ZFSet.omega) :
    Late fun k ↦ ∀ d, Hits d (disc (low t) e (centre t) k) → d ∩ low r ∉ block r m := by
  have ht := late_fin (p := fun x k ↦ ∀ d, Hits d (disc (low t) e (centre t) k) →
    d ∩ low r ≠ x) (h.finite hr hm) (fun _ hx ↦ disc_separates he hle
      (h.below hr hm hx) (fun heq ↦ h.away hm hx (heq.symm.trans hc)))
  exact ht.mono fun _ _ hv d hd hx ↦ hv _ hx _ hd rfl

theorem late_spare (ha : a ∈ V) (hh : History I (pool V a) A) (hn : n ∈ ZFSet.omega)
    (he : IsInjection (low t) ZFSet.omega e) (hf : {r | r ∈ F}.Finite)
    (hs : ∀ r ∈ F, r ∈ V ∧ Sound V a r) :
    Late fun k ↦ ∀ d, Hits d (disc (low t) e (centre t) k) → Spare V t A F n d := by
  let P := fun r k ↦ low r ⊆ low t → centre t ∩ low r = centre r →
    ∀ m ∈ ZFSet.omega, Barred V A r n m → ∀ d, Hits d (disc (low t) e (centre t) k) →
      d ∩ low r ∉ block r m
  have ht : ∀ r ∈ F, Late (P r) := by
    intro r hr
    obtain ⟨hv, h⟩ := hs r hr
    by_cases hl : low r ⊆ low t
    · by_cases hc : centre t ∩ low r = centre r
      · obtain ⟨j, hj, hy⟩ := late_allowed ha hh h hn
        have he' := late_fin (p := fun m k ↦ ∀ d,
          Hits d (disc (low t) e (centre t) k) → d ∩ low r ∉ block r m)
          (omega_fin hj) (fun _ hm ↦ late_away h hv he hl hc (omega_sub hj hm))
        refine he'.mono fun k _ he _ _ m hm hb ↦ ?_
        rcases omega_comp hm hj with hle | hlt
        · exact (hy m hm hle hb).elim
        exact he _ hlt
      exact .of_all fun _ _ _ h ↦ (hc h).elim
    exact .of_all fun _ _ h ↦ (hl h).elim
  exact (late_fin hf ht).mono fun _ _ h d hd r hr hl hc m hm hb ↦ h r hr hl hc m hm hb d hd

private theorem late_exclude (he : IsInjection (low t) ZFSet.omega e) (y b : ZFSet.{u}) :
    Late fun k ↦ ∀ d, d ≠ centre t → Hits d (disc (low t) e (centre t) k) →
      (y ∩ low t ≠ d) ∧ (b ⊆ low t → y ≠ centre t ∩ b → d ∩ b ≠ y) := by
  have hi : Late (fun k ↦ ∀ d, d ≠ centre t → Hits d (disc (low t) e (centre t) k) →
      y ∩ low t ≠ d) := by
    by_cases h : y ∩ low t = centre t
    · exact .of_all fun _ _ _ hd _ hy ↦ hd (hy.symm.trans h)
    have ht := disc_separates he (show low t ⊆ low t from fun _ h ↦ h)
      (show y ∩ low t ⊆ low t from zfInter_subset_right)
      (s := centre t) (by rw [cut_self (centre_sub t)]; exact Ne.symm h)
    exact ht.mono fun _ _ hh _ _ hx hy ↦ hh _ hx (by rw [← hy, cut_self zfInter_subset_right])
  by_cases hl : b ⊆ low t
  · by_cases hs : y ⊆ b
    · by_cases hn : y ≠ centre t ∩ b
      · exact (hi.and (disc_separates he hl hs hn.symm)).mono fun _ _ h d hd hx ↦
          ⟨h.1 d hd hx, fun _ _ ↦ h.2 d hx⟩
      exact hi.mono fun _ _ h d hd hx ↦ ⟨h d hd hx, fun _ h' ↦ (hn h').elim⟩
    exact hi.mono fun _ _ h d hd hx ↦ ⟨h d hd hx, fun _ _ he ↦
      hs (show y ⊆ b from he ▸ (show d ∩ b ⊆ b from zfInter_subset_right))⟩
  exact hi.mono fun _ _ h d hd hx ↦ ⟨h d hd hx, fun h' ↦ (hl h').elim⟩

theorem late_apart (ha : a ∈ V) (hh : History I (pool V a) A)
    (he : IsInjection (low t) ZFSet.omega e) :
    Late fun k ↦ ∀ d, d ≠ centre t → Hits d (disc (low t) e (centre t) k) → Apart t A d := by
  let P := fun p y k ↦ ∀ d, d ≠ centre t → Hits d (disc (low t) e (centre t) k) →
    (y ∩ low t ≠ d) ∧ (low (sourceOf p) ⊆ low t → y ≠ centre t ∩ low (sourceOf p) →
      d ∩ low (sourceOf p) ≠ y)
  have ht : ∀ p ∈ A, Late (fun k ↦ ∀ y ∈ snd p, P p y k) :=
    fun p hp ↦ late_fin (pool_finite ha (hh.val hp)) (p := P p)
      (fun y _ ↦ late_exclude he y (low (sourceOf p)))
  exact (late_fin hh.1 ht).mono fun _ _ h d hd hx p hp y hy ↦ h p hp y hy d hd hx

end TopologyByExample.Forcing.SplittingLimit.Build
