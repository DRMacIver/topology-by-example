/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Sync
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Model.Naturals

/-!
# Preparing one side for a dense request

Fill all the addresses used by any side before taking the requested extension.
On the designated row we compare the bits after reversing them on one colour class.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.FreeQSet.Sync

open TransitiveModel

variable {M : CTM.{u}} {R e δ ξ m : ZFSet.{u}} {ι : Type v} {c : ι → Bool} {p : ι → ZFSet.{u}}

private noncomputable def decode (a : Bool) (l : ZFSet.{u}) : Bool := by
  classical
  exact if l = ∅ then a else !a

private theorem decode_iff {l r : ZFSet.{u}} (hl : l ∈ zfNat 2) (hr : r ∈ zfNat 2)
    (a d : Bool) : decode a l = decode d r ↔ (l = r ↔ a = d) := by
  have hn : zfNat.{u} 1 ≠ ∅ := fun h ↦ Nat.one_ne_zero (zfNat_injective h)
  rcases mem_zfNat_two_iff.mp hl with rfl | rfl <;>
    rcases mem_zfNat_two_iff.mp hr with rfl | rfl <;>
      cases a <;> cases d <;> simp [decode, hn, hn.symm]

private theorem decode_onto (a d : Bool) : ∃ l ∈ zfNat.{u} 2, decode a l = d := by
  have hn : zfNat.{u} 1 ≠ ∅ := fun h ↦ Nat.one_ne_zero (zfNat_injective h)
  by_cases h : a = d
  · exact ⟨_, zfNat_zero_mem_two, by change decode a ∅ = d; simp [decode, h]⟩
  exact ⟨_, zfNat_one_mem_two, by cases a <;> cases d <;> simp_all [decode]⟩

/-- A single assignment on side `i` agrees with all the current assignments. -/
@[expose] def Fits (e δ ξ m : ZFSet.{u}) (c : ι → Bool) (p : ι → ZFSet.{u}) (i : ι)
    (x l : ZFSet.{u}) : Prop :=
  ∀ b η n, x = ZFSet.pair (ZFSet.pair b η) n → ∀ j r, ZFSet.pair x r ∈ apply e (p j) →
    (η ∈ δ → l = r) ∧ (b = zfNat 1 → η = ξ → n ∉ m → (l = r ↔ c i = c j))

private theorem fits_old (ha : Sync M e δ ξ m c p) (i : ι) (x l : ZFSet.{u})
    (hl : ZFSet.pair x l ∈ apply e (p i)) : Fits e δ ξ m c p i x l := by
  rintro b η n rfl j r hr
  exact ⟨fun hη ↦ ha.low _ _ hη hl hr, by rintro rfl rfl hn; exact ha.colour _ _ hn hl hr⟩

private theorem exists_fits (ha : Sync M e δ ξ m c p) (h : CohenCopy M R e)
    (hp : ∀ i, p i ∈ aleph1In M.carrier) (hξ : ξ ∉ δ) (i : ι) {x : ZFSet.{u}}
    (j : ι) (hx : x ∈ dom (apply e (p j))) :
    x ∈ ZFSet.prod (zeroRows M) ZFSet.omega ∧ ∃ l ∈ zfNat 2, Fits e δ ξ m c p i x l := by
  have hsub (k) := ((mem_cohenPoset_P _).mp (apply_mem_codomain h.func (hp k))).2.1
  obtain ⟨s, hs⟩ := mem_dom.mp hx
  obtain ⟨hx, hs₂⟩ := ZFSet.pair_mem_prod.mp (hsub j hs)
  refine ⟨hx, ?_⟩
  by_cases ht : ∃ n, x = ZFSet.pair (ZFSet.pair (zfNat 1) ξ) n ∧ n ∉ m
  · obtain ⟨n, rfl, hn⟩ := ht
    obtain ⟨l, hl, he⟩ := decode_onto (c i) (decode (c j) s)
    refine ⟨l, hl, ?_⟩
    intro b η n' h' k r hr
    obtain ⟨hb, rfl⟩ := ZFSet.pair_inj.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hb
    have hr₂ := (ZFSet.pair_mem_prod.mp (hsub k hr)).2
    refine ⟨fun hη ↦ (hξ hη).elim, fun _ _ _ ↦ (decode_iff hl hr₂ _ _).mp ?_⟩
    exact he.trans ((decode_iff hs₂ hr₂ _ _).mpr (ha.colour j k hn hs hr))
  refine ⟨s, hs₂, ?_⟩
  rintro b η n rfl k r hr
  refine ⟨fun hη ↦ ha.low j k hη hs hr, ?_⟩
  rintro rfl rfl hn
  exact (ht ⟨n, rfl, hn⟩).elim

private theorem fill {F : ZFSet.{u}} (hF : F ∈ (zeroPoset M).P)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (h₀ : ∀ x l, ZFSet.pair x l ∈ F → P x l)
    {s : Set ZFSet.{u}} (hs : s.Finite) (h : ∀ x ∈ s, x ∈ ZFSet.prod (zeroRows M) ZFSet.omega ∧
      ∃ l ∈ zfNat 2, P x l) :
    ∃ Q ∈ (zeroPoset M).P, F ⊆ Q ∧ (∀ x l, ZFSet.pair x l ∈ Q → P x l) ∧
      ∀ x ∈ s, x ∈ dom Q := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨F, hF, fun _ h ↦ h, h₀, by simp⟩
  | @insert x s _ _ ih =>
    obtain ⟨Q, hQ, hFQ, hfit, hd⟩ := ih fun y hy ↦ h y (.inr hy)
    by_cases hx : x ∈ dom Q
    · exact ⟨Q, hQ, hFQ, hfit, fun y hy ↦ hy.elim (fun he ↦ he.symm ▸ hx) (hd y)⟩
    obtain ⟨hx', l, hl, hp⟩ := h x (.inl rfl)
    refine ⟨_, insert_mem_cohenPoset _ hQ hx' hx hl,
      fun _ hf ↦ ZFSet.mem_insert_of_mem _ (hFQ hf), fun y r h' ↦ ?_, ?_⟩
    · rcases ZFSet.mem_insert_iff.mp h' with he | h'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact hp
      exact hfit _ _ h'
    rw [dom_insert_pair]
    rintro y (rfl | hy)
    exacts [ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ (hd y hy)]

/-- After extending one side over every old domain, arbitrary further extensions of
that side agree with all assignments on the other sides. -/
theorem prepare [Finite ι] (ha : Sync M e δ ξ m c p) (h : CohenCopy M R e)
    (hp : ∀ i, p i ∈ aleph1In M.carrier) (hξ : ξ ∉ δ) (i : ι) :
    ∃ Q ∈ (zeroPoset M).P, apply e (p i) ⊆ Q ∧
      ∀ F ∈ (zeroPoset M).P, Q ⊆ F → ∀ x l, ZFSet.pair x l ∈ F → Fits e δ ξ m c p i x l := by
  let s := ⋃ j, {x | x ∈ dom (apply e (p j))}
  have hP j := apply_mem_codomain h.func (hp j)
  have hs : s.Finite := Set.finite_iUnion fun j ↦ ((mem_cohenPoset_P _).mp (hP j)).2.2.2.finite
  obtain ⟨Q, hQ, hsub, hfit, hd⟩ := fill (hP i) (fits_old ha i) hs fun x hx ↦ by
    obtain ⟨j, hj⟩ := Set.mem_iUnion.mp hx
    exact exists_fits ha h hp hξ i j hj
  refine ⟨Q, hQ, hsub, fun F hF hQF x l hl b η n he j r hr ↦ ?_⟩
  obtain ⟨l', hl'⟩ := mem_dom.mp (hd x (Set.mem_iUnion.mpr ⟨j, mem_dom.mpr ⟨r, hr⟩⟩))
  obtain rfl := ((mem_cohenPoset_P _).mp hF).2.2.1.2 _ _ _ hl (hQF hl')
  exact hfit _ _ hl' b η n he j r hr

end TopologyByExample.Forcing.FreeQSet.Sync
