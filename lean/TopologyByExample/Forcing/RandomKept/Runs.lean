/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.LaverDecision
public import TopologyByExample.Forcing.Miller.Tree
import TopologyByExample.Forcing.FilterMiller.Coding
import TopologyByExample.Forcing.Internal.PairSelector
import TopologyByExample.Forcing.Internal.Reachability
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Fusion for Laver forcing along definable steps

A state consists of a node, a Laver tree whose stem is the node, and further data. Suppose that a
definable relation admits, from each state, steps to states at infinitely many immediate successors
of its node, with smaller trees. Then there is a condition with the same stem as the tree of a given
state which forces that the generic filter follows a run of steps starting from this state.

The proof that the states at the nodes of the tree are unique and nested follows the argument for
unlabelled trees written by Codex.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {L Z v C z : ZFSet.{u}}

/-- A state with node `v`, tree `C` and data `z`. -/
abbrev lstate (v C z : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair v (ZFSet.pair C z)

/-- The set `L` consists of states whose trees have the node as their stem. -/
structure LaverLabels (V : Set ZFSet.{u}) [TransitiveModel V] (L Z : ZFSet.{u}) : Prop where
  mem : L ∈ V
  data : Z ∈ V
  sub : L ⊆ ZFSet.prod (finSeqs ZFSet.omega) (ZFSet.prod (laverP V) Z)
  stem : ∀ {v C z}, lstate v C z ∈ L → IsLaverStem C v

/-- The components of two equal states are equal. -/
theorem lstate_inj {v' C' z' : ZFSet.{u}} (h : lstate v C z = lstate v' C' z') :
    v = v' ∧ C = C' ∧ z = z' := by
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  exact ⟨h1, ZFSet.pair_inj.mp h2⟩

omit [TransitiveModel V] in
private theorem snoc_inj {s t i j : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega)
    (ht : t ∈ finSeqs ZFSet.omega) (hi : i ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega)
    (h : snoc s i = snoc t j) : s = t := by
  have h1 : s ⊆ snoc t j := h ▸ subset_snoc s i
  have hd : dom s = dom t := by
    have := congrArg dom h
    rw [dom_snoc hs hi, dom_snoc ht hj] at this
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
    rw [hm, hn] at this ⊢
    exact congrArg zfNat (Nat.succ.inj (zfNat_injective (show zfNat.{u} (m + 1) = zfNat (n + 1)
      from this)))
  rcases (subset_snoc_iff hs ht hj).mp h1 with h2 | h2
  · rw [h2, dom_snoc ht hj] at hd
    exact (ZFSet.mem_irrefl (dom t) (hd.le (ZFSet.mem_insert _ _))).elim
  · exact finSeqs_eq_of_subset_dom_eq hs ht h2 hd

/-- A set of timed states, closed under going to the unique parent. -/
structure Nest (W : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → Prop) (v₀ x₀ : ZFSet.{u}) :
    Prop where
  root : ∃ C z, x₀ = ZFSet.pair (zfNat 0) (lstate v₀ C z)
  form : ∀ x ∈ W, ∃ k v C z, x = ZFSet.pair k (lstate v C z) ∧ v ∈ finSeqs ZFSet.omega
  parent : ∀ x ∈ W, x = x₀ ∨ ∃ y ∈ W, E y x
  step : ∀ {k v C z k' v' C' z'},
    E (ZFSet.pair k (lstate v C z)) (ZFSet.pair k' (lstate v' C' z')) →
      C' ⊆ C ∧ ∃ j ∈ ZFSet.omega, v' = snoc v j
  time : ∀ {k v C z k' v' C' z'},
    E (ZFSet.pair k (lstate v C z)) (ZFSet.pair k' (lstate v' C' z')) → k' = insert k k
  det : ∀ {x k v C z k' C' z'}, E x (ZFSet.pair k (lstate v C z)) →
    E x (ZFSet.pair k' (lstate v C' z')) → lstate v C z = lstate v C' z' ∧ k = k'

namespace Nest

variable {W v₀ x₀ : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u} → Prop} (h : Nest W E v₀ x₀)

include h

private theorem above (n : ℕ) : ∀ {k v C z}, ZFSet.pair k (lstate v C z) ∈ W → dom v = zfNat n →
    v₀ ⊆ v := by
  induction n with
  | zero =>
    intro k v C z hx hn
    rcases h.parent _ hx with he | ⟨y, hy, hE⟩
    · obtain ⟨C₀, z₀, h0⟩ := h.root
      rw [(lstate_inj (ZFSet.pair_inj.mp (he.trans h0)).2).1]
    · obtain ⟨l, w, D, a, rfl, hw⟩ := h.form y hy
      obtain ⟨-, j, hj, rfl⟩ := h.step hE
      rw [dom_snoc hw hj] at hn
      exact (ZFSet.notMem_empty (dom w) (hn.le (ZFSet.mem_insert _ _))).elim
  | succ n ih =>
    intro k v C z hx hn
    rcases h.parent _ hx with he | ⟨y, hy, hE⟩
    · obtain ⟨C₀, z₀, h0⟩ := h.root
      rw [(lstate_inj (ZFSet.pair_inj.mp (he.trans h0)).2).1]
    · obtain ⟨l, w, D, a, rfl, hw⟩ := h.form y hy
      obtain ⟨-, j, hj, rfl⟩ := h.step hE
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hw)
      rw [dom_snoc hw hj, hm] at hn
      obtain rfl : m = n := Nat.succ.inj (zfNat_injective (show zfNat.{u} (m + 1) = _ from hn))
      exact fun _ ht ↦ subset_snoc _ _ (ih hy hm ht)

private theorem above' {k v C z : ZFSet.{u}} (hx : ZFSet.pair k (lstate v C z) ∈ W) : v₀ ⊆ v := by
  obtain ⟨_, _, _, _, he, hv⟩ := h.form _ hx
  obtain rfl := (lstate_inj (ZFSet.pair_inj.mp he).2).1
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hv)
  exact h.above n hx hn

private theorem not_child {k v C z j : ZFSet.{u}} (hx : ZFSet.pair k (lstate v C z) ∈ W)
    (h0 : v₀ = snoc v j) : False := by
  have h1 := finSeqs_subset_dom_of_subset (h.above' hx)
  have h2 : dom v ∈ dom v₀ := h0 ▸ mem_dom.mpr ⟨j, mem_snoc.mpr (.inl rfl)⟩
  exact ZFSet.mem_irrefl _ (h1 h2)

private theorem unique (n : ℕ) : ∀ {k v C z k' C' z'}, ZFSet.pair k (lstate v C z) ∈ W →
    ZFSet.pair k' (lstate v C' z') ∈ W → dom v = zfNat n →
      ZFSet.pair k (lstate v C z) = ZFSet.pair k' (lstate v C' z') := by
  induction n with
  | zero =>
    intro k v C z k' C' z' hx hx' hn
    have key {k C z} (hx : ZFSet.pair k (lstate v C z) ∈ W) : ZFSet.pair k (lstate v C z) = x₀ := by
      rcases h.parent _ hx with he | ⟨y, hy, hE⟩
      · exact he
      · obtain ⟨l, w, D, a, rfl, hw⟩ := h.form y hy
        obtain ⟨-, j, hj, rfl⟩ := h.step hE
        rw [dom_snoc hw hj] at hn
        exact (ZFSet.notMem_empty (dom w) (hn.le (ZFSet.mem_insert _ _))).elim
    rw [key hx, key hx']
  | succ n ih =>
    intro k v C z k' C' z' hx hx' hn
    obtain ⟨C₀, z₀, h0⟩ := h.root
    rcases h.parent _ hx with he | ⟨y, hy, hE⟩ <;> rcases h.parent _ hx' with he' | ⟨y', hy', hE'⟩
    · rw [he, he']
    · obtain ⟨l, w, D, a, rfl, hw⟩ := h.form y' hy'
      obtain ⟨-, j, hj, hj'⟩ := h.step hE'
      exact (h.not_child hy' ((lstate_inj (ZFSet.pair_inj.mp (he.trans h0)).2).1.symm.trans
        hj')).elim
    · obtain ⟨l, w, D, a, rfl, hw⟩ := h.form y hy
      obtain ⟨-, j, hj, hj'⟩ := h.step hE
      exact (h.not_child hy ((lstate_inj (ZFSet.pair_inj.mp (he'.trans h0)).2).1.symm.trans
        hj')).elim
    · obtain ⟨l, w, D, a, rfl, hw⟩ := h.form y hy
      obtain ⟨l', w', D', a', rfl, hw'⟩ := h.form y' hy'
      obtain ⟨-, j, hj, hv⟩ := h.step hE
      obtain ⟨-, j', hj', hv'⟩ := h.step hE'
      obtain rfl := snoc_inj hw hw' hj hj' (hv.symm.trans hv')
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hw)
      rw [hv, dom_snoc hw hj, hm] at hn
      obtain rfl : m = n := Nat.succ.inj (zfNat_injective (show zfNat.{u} (m + 1) = _ from hn))
      rw [← ih hy hy' hm] at hE'
      obtain ⟨h1, h2⟩ := h.det hE hE'
      rw [h1, h2]

private theorem unique' {k v C z k' C' z' : ZFSet.{u}} (hx : ZFSet.pair k (lstate v C z) ∈ W)
    (hx' : ZFSet.pair k' (lstate v C' z') ∈ W) : C = C' := by
  obtain ⟨_, _, _, _, he, hv⟩ := h.form _ hx
  obtain rfl := (lstate_inj (ZFSet.pair_inj.mp he).2).1
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hv)
  exact (lstate_inj (ZFSet.pair_inj.mp (h.unique n hx hx' hn)).2).2.1

private theorem nested (n : ℕ) : ∀ {k v C z k' v' C' z'}, ZFSet.pair k (lstate v C z) ∈ W →
    ZFSet.pair k' (lstate v' C' z') ∈ W → dom v' = zfNat n → v ⊆ v' → C' ⊆ C := by
  induction n with
  | zero =>
    intro k v C z k' v' C' z' hx hx' hn hv
    have h1 := h.above' hx
    rcases h.parent _ hx' with he | ⟨y, hy, hE⟩
    · obtain ⟨C₀, z₀, h0⟩ := h.root
      obtain rfl := (lstate_inj (ZFSet.pair_inj.mp (he.trans h0)).2).1
      obtain rfl : v = v' := ZFSet.ext fun _ ↦ ⟨fun h ↦ hv h, fun h ↦ h1 h⟩
      rw [h.unique' hx hx']
    · obtain ⟨l, w, D, a, rfl, hw⟩ := h.form y hy
      obtain ⟨-, j, hj, rfl⟩ := h.step hE
      rw [dom_snoc hw hj] at hn
      exact (ZFSet.notMem_empty (dom w) (hn.le (ZFSet.mem_insert _ _))).elim
  | succ n ih =>
    intro k v C z k' v' C' z' hx hx' hn hv
    have h1 := h.above' hx
    rcases h.parent _ hx' with he | ⟨y, hy, hE⟩
    · obtain ⟨C₀, z₀, h0⟩ := h.root
      obtain rfl := (lstate_inj (ZFSet.pair_inj.mp (he.trans h0)).2).1
      obtain rfl : v = v' := ZFSet.ext fun _ ↦ ⟨fun h ↦ hv h, fun h ↦ h1 h⟩
      rw [h.unique' hx hx']
    · obtain ⟨l, w, D, a, rfl, hw⟩ := h.form y hy
      obtain ⟨hsub, j, hj, rfl⟩ := h.step hE
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hw)
      rw [dom_snoc hw hj, hm] at hn
      obtain rfl : m = n := Nat.succ.inj (zfNat_injective (show zfNat.{u} (m + 1) = _ from hn))
      obtain ⟨_, _, _, _, he, hvs⟩ := h.form _ hx
      obtain rfl := (lstate_inj (ZFSet.pair_inj.mp he).2).1
      rcases (subset_snoc_iff hvs hw hj).mp hv with rfl | hvw
      · rw [h.unique' hx hx']
      · exact fun _ ht ↦ ih hx hy hm hvw (hsub ht)

private theorem nested' {k v C z k' v' C' z' : ZFSet.{u}} (hx : ZFSet.pair k (lstate v C z) ∈ W)
    (hx' : ZFSet.pair k' (lstate v' C' z') ∈ W) (hv : v ⊆ v') : C' ⊆ C := by
  obtain ⟨_, _, _, _, he, hvs⟩ := h.form _ hx'
  obtain rfl := (lstate_inj (ZFSet.pair_inj.mp he).2).1
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hvs)
  exact h.nested n hx hx' hn hv

private theorem length {n₀ : ℕ} (h₀ : dom v₀ = zfNat n₀) (n : ℕ) : ∀ {k v C z},
    ZFSet.pair k (lstate v C z) ∈ W → dom v = zfNat n → ∃ m : ℕ, k = zfNat m ∧ n = n₀ + m := by
  have key {k v C z} (hx : ZFSet.pair k (lstate v C z) = x₀) (n : ℕ) (hn : dom v = zfNat n) :
      ∃ m : ℕ, k = zfNat m ∧ n = n₀ + m := by
    obtain ⟨C₀, z₀, h0⟩ := h.root
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (hx.trans h0)
    exact ⟨0, h1, (zfNat_injective (h₀.symm.trans ((lstate_inj h2).1 ▸ hn))).symm⟩
  induction n with
  | zero =>
    intro k v C z hx hn
    rcases h.parent _ hx with he | ⟨y, hy, hE⟩
    · exact key he _ hn
    · obtain ⟨l, w, D, a, rfl, hw⟩ := h.form y hy
      obtain ⟨-, j, hj, rfl⟩ := h.step hE
      rw [dom_snoc hw hj] at hn
      exact (ZFSet.notMem_empty (dom w) (hn.le (ZFSet.mem_insert _ _))).elim
  | succ n ih =>
    intro k v C z hx hn
    rcases h.parent _ hx with he | ⟨y, hy, hE⟩
    · exact key he _ hn
    · obtain ⟨l, w, D, a, rfl, hw⟩ := h.form y hy
      obtain ⟨-, j, hj, rfl⟩ := h.step hE
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hw)
      rw [dom_snoc hw hj, hm] at hn
      obtain rfl : m = n := Nat.succ.inj (zfNat_injective (show zfNat.{u} (m + 1) = _ from hn))
      obtain ⟨i, rfl, rfl⟩ := ih hy hm
      exact ⟨i + 1, h.time hE, rfl⟩

end Nest

/-- The states which are reached by selected steps. -/
private theorem exists_nest (h : LaverLabels V L Z)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 V R)
    (hstep : ∀ k ∈ ZFSet.omega, ∀ v C z, lstate v C z ∈ L → ∀ n ∈ ZFSet.omega,
      ∃ j ∈ ZFSet.omega, n ∈ j ∧ ∃ C' z', lstate (snoc v j) C' z' ∈ L ∧ C' ⊆ C ∧
        R k (lstate v C z) (lstate (snoc v j) C' z'))
    {v₀ C₀ z₀ : ZFSet.{u}} (h₀ : lstate v₀ C₀ z₀ ∈ L) :
    ∃ W ∈ V, ∃ E, Definable2 V E ∧
      Nest W E v₀ (ZFSet.pair (zfNat 0) (lstate v₀ C₀ z₀)) ∧
      ZFSet.pair (zfNat 0) (lstate v₀ C₀ z₀) ∈ W ∧ W ⊆ ZFSet.prod ZFSet.omega L ∧
      (∀ {k v C z k' v' C' z'}, E (ZFSet.pair k (lstate v C z)) (ZFSet.pair k' (lstate v' C' z')) →
        R k (lstate v C z) (lstate v' C' z')) ∧
      ∀ {k v C z}, ZFSet.pair k (lstate v C z) ∈ W → ∀ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
        n ∈ j ∧ ∃ C' z', ZFSet.pair (insert k k) (lstate (snoc v j) C' z') ∈ W := by
  have hω := omega_mem (M := V)
  have hF := finSeqs_mem_of_mem hω
  have hP := laverP_mem (M := V)
  have hL := h.mem
  have hZ := h.data
  have hA := prod_mem hω hL
  have hsn {i j : ℕ} : DefTerm V (fun ρ ↦ snoc (ρ i) (ρ j)) := .snoc (.var i) (.var j)
  have hcomp {x} (hx : x ∈ L) : ∃ v ∈ finSeqs ZFSet.omega, ∃ C ∈ laverP V, ∃ z ∈ Z,
      x = lstate v C z := by
    obtain ⟨v, hv, w, hw, rfl⟩ := ZFSet.mem_prod.mp (h.sub hx)
    obtain ⟨C, hC, z, hz, rfl⟩ := ZFSet.mem_prod.mp hw
    exact ⟨v, hv, C, hC, z, hz, rfl⟩
  have hmem {v C z} (hx : lstate v C z ∈ L) : v ∈ finSeqs ZFSet.omega ∧ C ∈ laverP V ∧ z ∈ Z := by
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (h.sub hx)
    exact ⟨h1, ZFSet.pair_mem_prod.mp h2⟩
  let St (p u p' : ZFSet.{u}) : Prop := ∃ k ∈ ZFSet.omega, ∃ v ∈ finSeqs ZFSet.omega,
    ∃ C ∈ laverP V, ∃ z ∈ Z, ∃ C' ∈ laverP V, ∃ z' ∈ Z, ∃ j ∈ ZFSet.omega,
      p = ZFSet.pair k (ZFSet.pair v (ZFSet.pair C z)) ∧
      p' = ZFSet.pair (insert k k) (ZFSet.pair u (ZFSet.pair C' z')) ∧ u = snoc v j ∧ C' ⊆ C ∧
        R k (ZFSet.pair v (ZFSet.pair C z)) (ZFSet.pair u (ZFSet.pair C' z'))
  have hSt : Definable3 V St := by
    unfold St
    zfdef [hR, hsn]
  obtain ⟨D, hD, hDS, hDu, hDe⟩ := exists_definable_pair_selector hA hF hA hSt
  let E (p p' : ZFSet.{u}) : Prop := ∃ u ∈ finSeqs ZFSet.omega, D p u p'
  have hE : Definable2 V E := by unfold E; zfdef [hD]
  let x₀ := ZFSet.pair (zfNat 0) (lstate v₀ C₀ z₀)
  have hx₀ : x₀ ∈ ZFSet.prod ZFSet.omega L := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, h₀⟩
  obtain ⟨W, hW, hWA, hWr⟩ := exists_reachable_mem hA hx₀ hE
  have hWL {k x} (hx : ZFSet.pair k x ∈ W) : k ∈ ZFSet.omega ∧ x ∈ L :=
    ZFSet.pair_mem_prod.mp (hWA hx)
  have hEstep {k v C z k' v' C' z'}
      (he : E (ZFSet.pair k (lstate v C z)) (ZFSet.pair k' (lstate v' C' z'))) :
      D (ZFSet.pair k (lstate v C z)) v' (ZFSet.pair k' (lstate v' C' z')) ∧ k' = insert k k ∧
        C' ⊆ C ∧ (∃ j ∈ ZFSet.omega, v' = snoc v j) ∧ R k (lstate v C z) (lstate v' C' z') := by
    obtain ⟨u, -, hu⟩ := he
    obtain ⟨k₁, -, v₁, -, C₁, -, z₁, -, C₂, -, z₂, -, j, hj, h1, h2, h3, h4, h5⟩ :=
      hDS _ _ _ hu
    obtain ⟨e1, e2⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨e3, e4, e5⟩ := lstate_inj e2
    obtain ⟨e6, e7⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨e8, e9, e10⟩ := lstate_inj e7
    subst e1 e3 e4 e5 e6 e8 e9 e10
    exact ⟨hu, rfl, h4, ⟨j, hj, h3⟩, h5⟩
  have hT : Nest W E v₀ x₀ := by
    refine ⟨⟨C₀, z₀, rfl⟩, fun x hx ↦ ?_, fun x hx ↦ (hWr x (hWA hx)).mp hx,
      fun he ↦ ?_, fun he ↦ (hEstep he).2.1, fun {x k v C z k' C' z'} he he' ↦ ?_⟩
    · obtain ⟨k, hk, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hWA hx)
      obtain ⟨v, hv, C, -, z, -, rfl⟩ := hcomp hy
      exact ⟨k, v, C, z, rfl, hv⟩
    · obtain ⟨-, -, h1, h2, -⟩ := hEstep he
      exact ⟨h1, h2⟩
    · have key {k C z} (he : E x (ZFSet.pair k (lstate v C z))) :
          D x v (ZFSet.pair k (lstate v C z)) := by
        obtain ⟨u, -, hu⟩ := he
        obtain ⟨k₁, -, v₁, -, C₁, -, z₁, -, C₂, -, z₂, -, j, hj, rfl, h2, -⟩ := hDS _ _ _ hu
        obtain rfl := (lstate_inj (ZFSet.pair_inj.mp h2).2).1
        exact hu
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (hDu _ _ _ _ (key he) (key he'))
      exact ⟨h2, h1⟩
  -- the successors of a state
  have hsucc {k v C z} (hx : ZFSet.pair k (lstate v C z) ∈ W) (n : ZFSet.{u})
      (hn : n ∈ ZFSet.omega) : ∃ j ∈ ZFSet.omega, n ∈ j ∧ ∃ C' z',
        ZFSet.pair (insert k k) (lstate (snoc v j) C' z') ∈ W := by
    obtain ⟨hk, hxL⟩ := hWL hx
    obtain ⟨hv, hC, hz⟩ := hmem hxL
    obtain ⟨j, hj, hnj, C', z', h1, h2, h3⟩ := hstep k hk v C z hxL n hn
    obtain ⟨hv', hC', hz'⟩ := hmem h1
    obtain ⟨p', hp', hD'⟩ := hDe _ (hWA hx) _ hv'
      ⟨ZFSet.pair (insert k k) (lstate (snoc v j) C' z'), ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.omega_succ hk, h1⟩, k, hk, v, hv, C, hC, z, hz, C', hC', z', hz', j, hj, rfl,
          rfl, rfl, h2, h3⟩
    obtain ⟨k₁, -, v₁, -, C₁, -, z₁, -, C₂, -, z₂, -, -, -, h4, rfl, -⟩ := hDS _ _ _ hD'
    obtain rfl := (ZFSet.pair_inj.mp h4).1
    exact ⟨j, hj, hnj, C₂, z₂, (hWr _ hp').mpr (.inr ⟨_, hx, _, hv', hD'⟩)⟩
  exact ⟨W, hW, E, hE, hT, (hWr _ hx₀).mpr (.inl rfl), hWA, fun he ↦ (hEstep he).2.2.2.2, hsucc⟩

/-- **Fusion along definable steps.** -/
theorem exists_run (h : LaverLabels V L Z) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 V R)
    (hstep : ∀ k ∈ ZFSet.omega, ∀ v C z, lstate v C z ∈ L → ∀ n ∈ ZFSet.omega,
      ∃ j ∈ ZFSet.omega, n ∈ j ∧ ∃ C' z', lstate (snoc v j) C' z' ∈ L ∧ C' ⊆ C ∧
        R k (lstate v C z) (lstate (snoc v j) C' z'))
    {v₀ C₀ z₀ : ZFSet.{u}} (h₀ : lstate v₀ C₀ z₀ ∈ L) :
    ∃ q, (laverPoset V).Le q C₀ ∧ IsLaverStem q v₀ ∧ ∀ G, IsGeneric (laverPoset V) G → q ∈ G →
      ∃ s : ℕ → ZFSet.{u}, s 0 = lstate v₀ C₀ z₀ ∧ ∀ k, s k ∈ L ∧
        (∃ v C z, s k = lstate v C z ∧ C ∈ G) ∧ R (zfNat k) (s k) (s (k + 1)) ∧
          ∀ p ∈ G, ∃ n ≥ k, ∃ v C z, s n = lstate v C z ∧ ∃ p' ∈ G, IsLaverStem p' v ∧
            (laverPoset V).Le p' p ∧ (laverPoset V).Le p' C := by
  have hω := omega_mem (M := V)
  have hF := finSeqs_mem_of_mem hω
  have hP := laverP_mem (M := V)
  have hZ := h.data
  have hmem {v C z} (hx : lstate v C z ∈ L) : v ∈ finSeqs ZFSet.omega ∧ C ∈ laverP V ∧ z ∈ Z := by
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (h.sub hx)
    exact ⟨h1, ZFSet.pair_mem_prod.mp h2⟩
  obtain ⟨W, hW, E, hE, hT, hx₀W, hWA, hER, hsucc⟩ := exists_nest h hR hstep h₀
  have hWL {k x} (hx : ZFSet.pair k x ∈ W) : k ∈ ZFSet.omega ∧ x ∈ L :=
    ZFSet.pair_mem_prod.mp (hWA hx)
  let Q (t : ZFSet.{u}) : Prop := ∃ x ∈ W, ∃ k ∈ ZFSet.omega, ∃ C ∈ laverP V, ∃ z ∈ Z,
    x = ZFSet.pair k (ZFSet.pair t (ZFSet.pair C z))
  have hQ : Definable1 V Q := by unfold Q; zfdef
  have hQi {t} : Q t ↔ ∃ k C z, ZFSet.pair k (lstate t C z) ∈ W := by
    constructor
    · rintro ⟨x, hx, k, -, C, -, z, -, rfl⟩
      exact ⟨k, C, z, hx⟩
    · rintro ⟨k, C, z, hx⟩
      obtain ⟨hk, hxL⟩ := hWL hx
      obtain ⟨-, hC, hz⟩ := hmem hxL
      exact ⟨_, hx, k, hk, C, hC, z, hz, rfl⟩
  have hC₀ : IsLaverTree V C₀ := mem_laverP.mp (hmem h₀).2.1
  obtain ⟨q, hqC, hqs, hqQ⟩ := laver_prune hC₀ (h.stem h₀) hQ (hQi.mpr ⟨_, _, _, hx₀W⟩)
    fun t _ _ hQt n hn ↦ by
      obtain ⟨k, C, z, hx⟩ := hQi.mp hQt
      obtain ⟨j, hj, hnj, C', z', hy⟩ := hsucc hx n hn
      exact ⟨j, hj, hnj, hT.nested' hx₀W hy (hT.above' hy) (h.stem (hWL hy).2).1,
        hQi.mpr ⟨_, _, _, hy⟩⟩
  refine ⟨q, hqC, hqs, fun G hG hqG ↦ ?_⟩
  have hle := definable_le (laverPoset V)
  have hnext (k : ℕ) (x : ZFSet.{u}) (hx : ZFSet.pair (zfNat k) x ∈ W ∧ ∃ v C z,
      x = lstate v C z ∧ C ∈ G) : ∃ y, (ZFSet.pair (zfNat (k + 1)) y ∈ W ∧ ∃ v C z,
        y = lstate v C z ∧ C ∈ G) ∧ R (zfNat k) x y := by
    obtain ⟨hx, v, C, z, rfl, hCG⟩ := hx
    obtain ⟨r, hrG, hrq, hrC⟩ := hG.directed hqG hCG
    obtain ⟨hvs, hCP, hz⟩ := hmem (hWL hx).2
    have hCV := trans hP hCP
    have hvV := trans hF hvs
    have hzV := trans hZ hz
    have hkV := trans hω (zfNat_mem_omega k)
    obtain ⟨s, hsG, ⟨x', hx', j, hj, C', hC', z', hz', rfl, hE', hsC⟩, -⟩ :=
      hG.meets_definable_denseBelow hrG (Q := fun s ↦ ∃ x' ∈ W, ∃ j ∈ ZFSet.omega, ∃ C' ∈ laverP V,
        ∃ z' ∈ Z, x' = ZFSet.pair (insert (zfNat k) (zfNat k))
          (ZFSet.pair (snoc v j) (ZFSet.pair C' z')) ∧
          E (ZFSet.pair (zfNat k) (ZFSet.pair v (ZFSet.pair C z))) x' ∧
            (laverPoset V).Le s C') (by
              have hsn' {i : ℕ} : DefTerm V (fun ρ ↦ snoc v (ρ i)) := .snoc (.const hvV) (.var i)
              have hkV' : (zfNat k : ZFSet.{u}) ∈ V := hkV
              zfdef [hle, hE, hsn'])
      fun t _ ht ↦ by
        obtain ⟨htT, -, htC⟩ := laverPoset_le_iff.mp (ht.trans hrC)
        have htq := (laverPoset_le_iff.mp (ht.trans hrq)).2.2
        obtain ⟨u, hu⟩ := htT.2.2.2
        have hvu := hu.subset_of_tree_subset (mem_laverP.mp hCP).2.1 htC (h.stem (hWL hx).2)
        -- a node of `t` which properly extends `v`
        obtain ⟨w, hw, j, hj, hjw⟩ : ∃ w ∈ t, ∃ j ∈ ZFSet.omega, snoc v j ⊆ w := by
          obtain ⟨j, hj, -, hjt⟩ := hu.2.2 u hu.1 (fun _ h ↦ h) _ ZFSet.omega_zero
          by_cases he : v = u
          · subst he
            exact ⟨_, hjt, j, hj, fun _ h ↦ h⟩
          · obtain ⟨hd, hsu⟩ := exists_snoc_subset_of_ssubset hvs (htT.2.1 hu.1) hvu he
            exact ⟨u, hu.1, _, finSeqs_apply_mem_omega (htT.2.1 hu.1) hd, hsu⟩
        have hvjs := snoc_mem_finSeqs hvs hj
        have hvt : snoc v j ∈ t := htT.prefix_mem hw hvjs hjw
        have hv₀ : v₀ ⊆ snoc v j := fun _ h ↦ subset_snoc _ _ (hT.above' hx h)
        obtain ⟨k', C', z', hy⟩ := hQi.mp (hqQ _ (htq hvt) hv₀)
        obtain ⟨hy1, hy2⟩ := hWL hy
        obtain ⟨-, hC', hz'⟩ := hmem hy2
        -- the parent of the state at this node is the given state
        have hE' : E (ZFSet.pair (zfNat k) (lstate v C z))
            (ZFSet.pair k' (lstate (snoc v j) C' z')) := by
          rcases hT.parent _ hy with he | ⟨y, hyW, hyE⟩
          · exact (hT.not_child hx (lstate_inj (ZFSet.pair_inj.mp he).2).1.symm).elim
          · obtain ⟨l, w', D', a, rfl, hw'⟩ := hT.form y hyW
            obtain ⟨-, i, hi, hw''⟩ := hT.step hyE
            obtain rfl := snoc_inj hvs hw' hj hi hw''
            obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hvs)
            rwa [hT.unique n hx hyW hn]
        obtain rfl := hT.time hE'
        have hCt : IsLaverTree V (laverSubtree t (snoc v j)) := by
          by_cases hvu' : snoc v j ⊆ u
          · have : laverSubtree t (snoc v j) = t := ZFSet.ext fun w ↦ by
              refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).1, fun h ↦ ZFSet.mem_sep.mpr ⟨h, ?_⟩⟩
              rcases hu.2.1 w h with h1 | h1
              · exact finSeqs_prefix_linear (htT.2.1 h) hvjs (htT.2.1 hu.1) h1 hvu'
              · exact .inr fun _ ha ↦ h1 (hvu' ha)
            rwa [this]
          · rcases hu.2.1 _ hvt with h1 | h1
            · exact (hvu' h1).elim
            · exact (isLaverTree_laverSubtree htT hu hvt h1).1
        have hsub : laverSubtree t (snoc v j) ⊆ C' := fun w hw ↦ by
          obtain ⟨hwt, hw'⟩ := ZFSet.mem_sep.mp hw
          have hst := h.stem hy2
          rcases hw' with h1 | h1
          · exact (mem_laverP.mp hC').prefix_mem hst.1 (htT.2.1 hwt) h1
          · obtain ⟨l, D', a, hwW⟩ := hQi.mp (hqQ _ (htq hwt) fun _ ha ↦ h1 (hv₀ ha))
            exact hT.nested' hy hwW h1 (h.stem (hWL hwW).2).1
        exact ⟨laverSubtree t (snoc v j), mem_laverP.mpr hCt,
          laverPoset_le_iff.mpr ⟨hCt, htT, laverSubtree_subset _ _⟩, _, hy, j, hj, C', hC', z', hz',
          rfl, hE', laverPoset_le_iff.mpr ⟨hCt, mem_laverP.mp hC', hsub⟩⟩
    exact ⟨_, ⟨hx', _, _, _, rfl, hG.upward hsG hsC.mem_right hsC⟩, hER hE'⟩
  choose nx hnx hnxR using hnext
  let s : ∀ k : ℕ, {x // ZFSet.pair (zfNat k) x ∈ W ∧ ∃ v C z, x = lstate v C z ∧ C ∈ G} :=
    fun k ↦ Nat.rec ⟨_, hx₀W, _, _, _, rfl, hG.upward hqG hqC.mem_right hqC⟩
      (fun k x ↦ ⟨nx k x.val x.property, hnx k x.val x.property⟩) k
  refine ⟨fun k ↦ (s k).val, rfl, fun k ↦ ⟨(hWL (s k).property.1).2, (s k).property.2,
    hnxR k _ (s k).property, fun p hp ↦ ?_⟩⟩
  -- a condition in the filter whose stem is the node of a state in the run
  have hG' {C v p r : ZFSet.{u}} (hC : C ∈ G) (hv : IsLaverStem C v) (hp : p ∈ G)
      (hr : IsLaverStem p r) (hd : dom v = dom r) : v = r := by
    obtain ⟨t, -, ht, ht'⟩ := hG.directed hC hp
    obtain ⟨htt, hCt, h1⟩ := laverPoset_le_iff.mp ht
    obtain ⟨-, hpt, h2⟩ := laverPoset_le_iff.mp ht'
    obtain ⟨u, hu⟩ := htt.2.2.2
    have h3 := hu.subset_of_tree_subset hCt.2.1 h1 hv
    have h4 := hu.subset_of_tree_subset hpt.2.1 h2 hr
    rcases finSeqs_prefix_linear (hCt.2.1 hv.1) (hpt.2.1 hr.1) (htt.2.1 hu.1) h3 h4 with h5 | h5
    · exact finSeqs_eq_of_subset_dom_eq (hCt.2.1 hv.1) (hpt.2.1 hr.1) h5 hd
    · exact (finSeqs_eq_of_subset_dom_eq (hpt.2.1 hr.1) (hCt.2.1 hv.1) h5 hd.symm).symm
  obtain ⟨hsW, v, C, z, hsk, hCG⟩ := (s k).property
  rw [hsk] at hsW
  obtain ⟨p₁, h1, h2, h3⟩ := hG.directed hp hCG
  obtain ⟨p', h4, h5, h6⟩ := hG.directed h1 hqG
  obtain ⟨hpt, hqt, hpq⟩ := laverPoset_le_iff.mp h6
  obtain ⟨r, hr⟩ := hpt.2.2.2
  obtain ⟨hCt, hpC⟩ := (laverPoset_le_iff.mp (h5.trans h3)).2
  have hvr := hr.subset_of_tree_subset hCt.2.1 hpC (h.stem (hWL hsW).2)
  obtain ⟨n₀, hn₀⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hmem h₀).1)
  have hv₀ : v₀ ⊆ r := fun _ ha ↦ hvr (hT.above' hsW ha)
  obtain ⟨l, D', a, hrW⟩ := hQi.mp (hqQ r (hpq hr.1) hv₀)
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hpt.2.1 hr.1))
  obtain ⟨n, rfl, hmn⟩ := hT.length hn₀ m hrW hm
  obtain ⟨m', hm'⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hmem (hWL hsW).2).1)
  obtain ⟨k', hk', hmk⟩ := hT.length hn₀ m' hsW hm'
  obtain rfl := zfNat_injective hk'
  have hDt := mem_laverP.mp (hmem (hWL hrW).2).2.1
  have hpD : (laverPoset V).Le p' D' := by
    refine laverPoset_le_iff.mpr ⟨hpt, hDt, fun w hw ↦ ?_⟩
    rcases hr.2.1 w hw with h7 | h7
    · exact hDt.prefix_mem (h.stem (hWL hrW).2).1 (hpt.2.1 hw) h7
    · obtain ⟨_, _, _, hwW⟩ := hQi.mp (hqQ w (hpq hw) fun _ ha ↦ h7 (hv₀ ha))
      exact hT.nested' hrW hwW h7 (h.stem (hWL hwW).2).1
  obtain ⟨hnW, w, D, b, hsn', hDG⟩ := (s n).property
  rw [hsn'] at hnW
  have hst := h.stem (hWL hnW).2
  obtain ⟨i, hi⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hmem (hWL hnW).2).1)
  obtain ⟨n', hn', hin⟩ := hT.length hn₀ i hnW hi
  obtain rfl := zfNat_injective hn'
  obtain rfl := hG' hDG hst h4 hr (by rw [hi, hm, hin, hmn])
  refine ⟨n, ?_, w, D, b, hsn', p', h4, hr, h5.trans h2, hT.unique' hnW hrW ▸ hpD⟩
  have h7 : zfNat m' ⊆ (zfNat m : ZFSet.{u}) := by
    rw [← hm, ← hm']
    exact finSeqs_subset_dom_of_subset hvr
  have := zfNat_subset_iff.mp h7
  omega

end TopologyByExample.Forcing.RandomKept
