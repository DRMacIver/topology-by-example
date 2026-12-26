/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Model
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Operations on the sets of size at most `ℵ₁`

The side conditions of the forcing with symmetric systems are countable sets of members of `H(ℵ₂)`
which are closed under finitely many operations. This file codes the operations by one function in
the model.

* `Data`: a ccc poset, and two relations between countable ordinals. The relation `inn` says that
  the point `x` is in the interior of the neighbourhood of the point `y`, and `ok` says that the
  point `x` is admissible at the level `α`. A set of names for points contains a point which is
  admissible at a sufficiently large level only if some condition forces that it is positive.
* `Sys`: data together with the function which codes the operations.
* `Data.exists_sys`: such a function exists.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {x y z C a s t c γ : ZFSet.{u}}

/-- The value of the operation with the number `n`. -/
noncomputable def op (Φ : ZFSet.{u}) (n : ℕ) (x y : ZFSet.{u}) : ZFSet.{u} :=
  apply Φ (ZFSet.pair (ZFSet.pair (zfNat n) x) y)

/-! ### A function which codes finitely many operations -/

/-- The value `v` is correct for the argument `z`, by the relations in the list. -/
private def Cases (H : ZFSet.{u}) :
    List (ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) → ℕ → ZFSet.{u} → ZFSet.{u} → Prop
  | [], _, _, _ => True
  | R :: L, k, z, v => (∀ x ∈ H, ∀ y ∈ H, z = ZFSet.pair (ZFSet.pair (zfNat k) x) y → R x y v) ∧
      Cases H L (k + 1) z v

private theorem definable_cases {H : ZFSet.{u}} (hH : H ∈ V)
    (L : List (ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)) (hd : ∀ R ∈ L, Definable3 V R) (k : ℕ) :
    Definable2 V (Cases H L k) := by
  induction L generalizing k with
  | nil => exact DefinablePred.prop' _
  | cons R L ih =>
    have h₁ := hd R (by simp)
    have hk : zfNat k ∈ V := trans omega_mem (zfNat_mem_omega k)
    have h₂ := ih (fun R hR ↦ hd R (by simp [hR])) (k + 1)
    have h : Definable2 V fun z v ↦
        (∀ x ∈ H, ∀ y ∈ H, z = ZFSet.pair (ZFSet.pair (zfNat k) x) y → R x y v) ∧
          Cases H L (k + 1) z v := by zfdef [h₁, h₂]
    exact h

private theorem cases_iff {H : ZFSet.{u}} (L : List (ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop))
    (k : ℕ) {z v : ZFSet.{u}} : Cases H L k z v ↔ ∀ n (hn : n < L.length), ∀ x ∈ H, ∀ y ∈ H,
      z = ZFSet.pair (ZFSet.pair (zfNat (k + n)) x) y → L[n] x y v := by
  induction L generalizing k with
  | nil => simp [Cases]
  | cons R L ih =>
    simp only [Cases, ih]
    constructor
    · rintro ⟨h, h'⟩ (_ | n) hn
      · exact h
      · simpa [Nat.add_assoc, Nat.add_comm 1] using h' n (by simpa using hn)
    · intro h
      refine ⟨h 0 (by simp), fun n hn ↦ ?_⟩
      have := h (n + 1) (by simpa using hn)
      rwa [Nat.add_right_comm, Nat.add_assoc]

/-- Finitely many definable operations are coded by one function in the model. -/
theorem exists_op {H : ZFSet.{u}} (hH : H ∈ V) (h0 : ∃ x, x ∈ H)
    (L : List (ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)) (hd : ∀ R ∈ L, Definable3 V R)
    (he : ∀ R ∈ L, ∀ x ∈ H, ∀ y ∈ H, ∃ v ∈ H, R x y v) :
    ∃ Φ ∈ V, ZFSet.IsFunc (ZFSet.prod (ZFSet.prod ZFSet.omega H) H) H Φ ∧
      ∀ n (hn : n < L.length), ∀ x ∈ H, ∀ y ∈ H, L[n] x y (op Φ n x y) := by
  have hI := prod_mem (prod_mem (omega_mem (M := V)) hH) hH
  obtain ⟨Φ, hΦ, hf, h⟩ := exists_selector_of_definable hI hH (definable_cases hH L hd 0)
    fun z hz ↦ by
      obtain ⟨w, hw, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨m, hm, x, hx, rfl⟩ := ZFSet.mem_prod.mp hw
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
      have key {n' x' y'} (h : ZFSet.pair (ZFSet.pair (zfNat n) x) y =
          ZFSet.pair (ZFSet.pair (zfNat (0 + n')) x') y') : n = n' ∧ x = x' ∧ y = y' := by
        obtain ⟨h, h₁⟩ := ZFSet.pair_inj.mp h
        obtain ⟨h, h₂⟩ := ZFSet.pair_inj.mp h
        exact ⟨by simpa using zfNat_injective h, h₂, h₁⟩
      by_cases hn : n < L.length
      · obtain ⟨v, hv, hR⟩ := he _ (List.getElem_mem hn) x hx y hy
        refine ⟨v, hv, (cases_iff L 0).mpr fun n' hn' x' _ y' _ h ↦ ?_⟩
        obtain ⟨rfl, rfl, rfl⟩ := key h
        exact hR
      · obtain ⟨v, hv⟩ := h0
        refine ⟨v, hv, (cases_iff L 0).mpr fun n' hn' x' _ y' _ h ↦ ?_⟩
        obtain ⟨rfl, rfl, rfl⟩ := key h
        exact absurd hn' hn
  refine ⟨Φ, hΦ, hf, fun n hn x hx y hy ↦ ?_⟩
  refine (cases_iff L 0).mp (h _ ?_) n hn x hx y hy (by simp)
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hx⟩, hy⟩

/-! ### The sets of size at most `ℵ₁` -/

/-- The sets which are hereditarily of size at most `ℵ₁`. -/
noncomputable def hered (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  heredCardLtIn V (aleph2In V)

/-- The finite sets of countable ordinals. -/
noncomputable def fins (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  b3FinSubsetsIn V (aleph1In V)

theorem fins_mem : fins V ∈ V := b3FinSubsetsIn_mem aleph1In_mem

theorem mem_fins : x ∈ fins V ↔ x ⊆ aleph1In V ∧ {y | y ∈ x}.Finite :=
  mem_finSubsetsIn_iff aleph1In_mem

theorem regular_aleph2 : IsRegularCardinalIn V (aleph2In V) :=
  (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In).1

theorem omega_mem_aleph2 : ZFSet.omega.{u} ∈ aleph2In V :=
  isOrdinal_aleph2In.isTransitive.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In

theorem hered_mem : hered V ∈ V := heredCardLtIn_mem aleph2In_mem

theorem hered_sub (h : x ∈ hered V) : x ∈ V := trans hered_mem h

theorem hered_trans (h : x ∈ hered V) (hy : y ∈ x) : y ∈ hered V :=
  heredCardLtIn_isTransitive aleph2In_mem regular_aleph2.1 _ h hy

theorem hered_subset (h : x ∈ hered V) (hy : y ∈ V) (hs : y ⊆ x) : y ∈ hered V :=
  subset_mem_heredCardLtIn_of_mem aleph2In_mem regular_aleph2.1 hy h hs

theorem hered_pair (hx : x ∈ hered V) (hy : y ∈ hered V) : ZFSet.pair x y ∈ hered V :=
  pair_mem_heredCardLtIn aleph2In_mem regular_aleph2 omega_mem_aleph2 hx hy

theorem hered_insert (hx : x ∈ hered V) (hy : y ∈ hered V) : insert x y ∈ hered V :=
  insert_mem_heredCardLtIn aleph2In_mem regular_aleph2 omega_mem_aleph2 hx hy

theorem hered_prod (hx : x ∈ hered V) (hy : y ∈ hered V) : ZFSet.prod x y ∈ hered V :=
  prod_mem_heredCardLtIn aleph2In_mem regular_aleph2 omega_mem_aleph2 hx hy

theorem aleph1_mem_hered : aleph1In V ∈ hered V :=
  aleph1In_mem_heredCardLtIn aleph2In_mem regular_aleph2.1 aleph1In_mem_aleph2In

theorem omega_sub_hered (n : ℕ) : zfNat n ∈ hered V :=
  hered_trans aleph1_mem_hered (omega_subset_aleph1In (zfNat_mem_omega n))

/-- A set of size at most `ℵ₁` of members of `H(ℵ₂)` belongs to `H(ℵ₂)`. -/
theorem hered_of_subset (hx : x ∈ V) (hs : x ⊆ hered V) (hi : HasInjectionIn V x (aleph1In V)) :
    x ∈ hered V :=
  mem_heredCardLtIn_of_subset aleph2In_mem regular_aleph2 omega_mem_aleph2 hx hs
    ⟨_, aleph1In_mem_aleph2In, hi⟩

theorem hered_of_countable (hx : x ∈ V) (hs : x ⊆ hered V) (hc : IsCountableIn V x) :
    x ∈ hered V :=
  hered_of_subset hx hs (hasInjectionIn_trans hx omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))

theorem fins_mem_hered : fins V ∈ hered V := by
  refine hered_of_subset fins_mem (fun x hx ↦ ?_)
    (b3_hasInjectionIn_finSubsetsIn aleph1In_mem aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h))
  exact hered_subset aleph1_mem_hered (trans fins_mem hx) (mem_fins.mp hx).1

theorem card_hered (hx : x ∈ hered V) : HasInjectionIn V x (aleph1In V) := by
  obtain ⟨hxV, κ, hκ, hi⟩ := (mem_heredCardLtIn aleph2In_mem regular_aleph2.1).mp hx
  have hκV : κ ∈ V := trans aleph2In_mem hκ
  exact hasInjectionIn_trans hxV hκV aleph1In_mem (hasInjectionIn_trans hxV (tc_mem hxV) hκV
    (hasInjectionIn_of_subset hxV (subset_tc x)) hi)
    (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hκ)

/-! ### The data -/

/-- The set `Y` of pairs of a point and a condition is positive at the condition `t`: there is a
countable set of points, each put into `Y` by a condition above `t`, which meets each finite
intersection of interiors of neighbourhoods which contains an admissible point. -/
def Witness (S : ForcingPoset V) (inn ok : ZFSet.{u}) (Y : ZFSet.{u} → ZFSet.{u} → Prop)
    (t c γ : ZFSet.{u}) : Prop :=
  IsCountableIn V c ∧ c ⊆ aleph1In V ∧ (∀ y ∈ c, ∃ s ∈ S.P, S.Le t s ∧ Y y s) ∧
    ∀ x ∈ aleph1In V, ZFSet.pair γ x ∈ ok → ∀ J ∈ fins V, (∀ j ∈ J, ZFSet.pair x j ∈ inn) →
      ∃ y ∈ c, ∀ j ∈ J, ZFSet.pair y j ∈ inn

/-- A ccc poset with relations between countable ordinals. -/
structure Data (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The poset. -/
  S : ForcingPoset V
  /-- The poset has size at most `ℵ₁`. -/
  small : S.P ∈ hered V
  /-- The poset is ccc. -/
  ccc : HasCCC V S
  /-- The pairs `(x, y)` such that `x` is in the interior of the neighbourhood of `y`. -/
  inn : ZFSet.{u}
  /-- The relation belongs to the model. -/
  inn_mem : inn ∈ V
  /-- A point is in the interior of its neighbourhood. -/
  inn_refl : ∀ x ∈ aleph1In V, ZFSet.pair x x ∈ inn
  /-- The pairs `(α, x)` such that `x` is admissible at the level `α`. -/
  ok : ZFSet.{u}
  /-- The relation belongs to the model. -/
  ok_mem : ok ∈ V
  /-- Points which are admissible at a level are admissible at each smaller level. -/
  ok_anti : ∀ α β x, α ⊆ β → α ∈ aleph1In V → β ∈ aleph1In V → ZFSet.pair β x ∈ ok →
    ZFSet.pair α x ∈ ok
  /-- Each level has an admissible point. -/
  ok_ex : ∀ α ∈ aleph1In V, ∃ x ∈ aleph1In V, ZFSet.pair α x ∈ ok
  /-- If a condition puts a point which is admissible at a large level into a set, then some
  condition below it forces that the set is positive. -/
  key : ∀ Y ∈ V, ∃ γ ∈ aleph1In V, ∀ t ∈ S.P, ∀ x ∈ aleph1In V, ZFSet.pair γ x ∈ ok →
    ZFSet.pair x t ∈ Y → ∃ t' ∈ S.P, S.Le t' t ∧ ∃ c ∈ V, ∃ δ ∈ aleph1In V,
      Witness S inn ok (fun y s ↦ ZFSet.pair y s ∈ Y) t' c δ

namespace Data

variable (D : Data V)

/-- The set `c` and the level `γ` witness that the points which `C` adds to `a` form a positive
set. -/
def PosW (C a t c γ : ZFSet.{u}) : Prop :=
  Witness D.S D.inn D.ok (fun y s ↦ ZFSet.pair (insert y a) s ∈ C) t c γ

/-- The points which `C` adds to `a` form a positive set. -/
def Pos (C a t : ZFSet.{u}) : Prop := ∃ c ∈ V, ∃ γ ∈ aleph1In V, D.PosW C a t c γ

/-- The pairs `(a, t)` such that the points which `C` adds to `a` form a positive set. -/
noncomputable def down (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ fins V, ∃ t ∈ D.S.P, z = ZFSet.pair a t ∧ D.Pos C a t)
    (ZFSet.prod (fins V) D.S.P)

theorem mem_down : ZFSet.pair a t ∈ D.down C ↔ a ∈ fins V ∧ t ∈ D.S.P ∧ D.Pos C a t := by
  simp only [down, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨h, a', -, t', -, he, hp⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h.1, h.2, hp⟩
  · exact fun ⟨h, h', hp⟩ ↦ ⟨⟨h, h'⟩, a, h, t, h', rfl, hp⟩

theorem definable_insert : Definable3 V fun y a b ↦ y = insert a b := by
  have h : Definable3 V fun y a b ↦ a ∈ y ∧ b ⊆ y ∧ ∀ z ∈ y, z = a ∨ z ∈ b := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ?_, fun h ↦ ?_⟩
  · ext z
    rw [ZFSet.mem_insert_iff]
    exact ⟨h₃ z, fun h ↦ h.elim (fun h ↦ h ▸ h₁) fun h ↦ h₂ h⟩
  · rw [h]
    exact ⟨ZFSet.mem_insert _ _, fun z hz ↦ ZFSet.mem_insert_of_mem _ hz,
      fun z hz ↦ ZFSet.mem_insert_iff.mp hz⟩

theorem definable_posW : DefinablePred V fun ρ ↦ D.PosW (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have h₁ := definable1_isCountableIn (M := V)
  have h₂ := definable_le D.S
  have h₃ := definable_insert (V := V)
  have := D.S.P_mem
  have := D.inn_mem
  have := D.ok_mem
  have := aleph1In_mem (M := V)
  have := fins_mem (V := V)
  unfold PosW Witness
  zfdef [h₁, h₂, h₃]
  exact fun _ h _ h' ↦ insert_mem h h'

theorem definable_pos : Definable3 V D.Pos := by
  have := aleph1In_mem (M := V)
  have h : DefinablePred V fun ρ ↦ ∃ c ∈ V, ∃ γ ∈ aleph1In V, D.PosW (ρ 0) (ρ 1) (ρ 2) c γ :=
    .ex' (.bex' (.const this) ((D.definable_posW.reindex
      fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | _ => 0).of_iff fun _ _ ↦ Iff.rfl))
  exact h

theorem down_mem (hC : C ∈ V) : D.down C ∈ V := by
  have := fins_mem (V := V)
  have := D.S.P_mem
  have h := D.definable_pos
  exact sep_mem_of_definable (by zfdef [h]) (prod_mem fins_mem D.S.P_mem)

theorem down_mem_hered (hC : C ∈ V) : D.down C ∈ hered V :=
  hered_subset (hered_prod fins_mem_hered D.small) (D.down_mem hC) ZFSet.sep_subset

/-- A countable set of conditions, which `C` pairs with `a`, is predense in the set of these
conditions. -/
def Anti (C a v : ZFSet.{u}) : Prop :=
  IsCountableIn V v ∧ (∀ s ∈ v, s ∈ D.S.P ∧ ZFSet.pair a s ∈ C) ∧
    ∀ t ∈ D.S.P, ZFSet.pair a t ∈ C → ∃ s ∈ v, D.S.Compat s t

theorem exists_anti (hC : C ∈ V) (ha : a ∈ V) :
    ∃ v ∈ hered V, D.Anti C a v := by
  have hW : ZFSet.sep (fun t ↦ ZFSet.pair a t ∈ C) D.S.P ∈ V :=
    sep_mem_of_definable (by zfdef) D.S.P_mem
  obtain ⟨A, hA, hAD, hAm⟩ := exists_max_antichain_in_subset D.S hW ZFSet.sep_subset
  obtain ⟨hAV, hAa⟩ := (mem_antichainsIn D.S).mp hA
  refine ⟨A, hered_subset D.small hAV hAa.1, D.ccc A hAV hAa,
    fun s hs ↦ ZFSet.mem_sep.mp (hAD hs), fun t ht h ↦ ?_⟩
  obtain ⟨s, hs, hc⟩ := hAm t (ZFSet.mem_sep.mpr ⟨ht, h⟩)
  exact ⟨s, hs, hc.symm⟩

end Data

end TopologyByExample.SymmetricSystems
