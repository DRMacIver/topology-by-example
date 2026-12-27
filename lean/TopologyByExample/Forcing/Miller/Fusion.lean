/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Miller.Tree
public import TopologyByExample.Forcing.Sequence.Finite
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Fusion of Miller trees

For each `n` there is an order `≤ₙ` on Miller trees which keeps the splitting nodes that are reached
through a bounded prefix, and finitely many successors at each of them. The intersection of a
sequence of Miller trees which decreases for these orders is a Miller tree below all of them. The
sequence of the orders belongs to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### The split protected above a bounded prefix -/

section

variable {R T t u v n m : ZFSet.{u}}

/-- A bounded graph has length at most n and all values strictly below n. -/
def MillerBounded (n t : ZFSet.{u}) : Prop :=
  ∀ x ∈ t, ∃ i ∈ n, ∃ k ∈ n, x = ZFSet.pair i k

/-- The first splitting node extending t. -/
def MillerFirstSplit (T t u : ZFSet.{u}) : Prop :=
  t ⊆ u ∧ u ∈ T ∧ MillerSplit T u ∧ ∀ v ∈ T, t ⊆ v → v ⊆ u ∨ u ⊆ v

/-- A splitting node protected by a bounded prefix at level n. -/
def MillerProtected (n T u : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, MillerBounded n t ∧ MillerFirstSplit T t u

theorem MillerBounded.mono (h : MillerBounded m t) (hmn : m ⊆ n) : MillerBounded n t := by
  intro x hx
  obtain ⟨i, hi, k, hk, he⟩ := h x hx
  exact ⟨i, hmn hi, k, hmn hk, he⟩

theorem MillerBounded.subset (h : MillerBounded n t) (hu : u ⊆ t) : MillerBounded n u :=
  fun x hx ↦ h x (hu hx)

theorem MillerBounded.dom_subset (h : MillerBounded n t) : dom t ⊆ n := by
  intro i hi
  obtain ⟨k, hk⟩ := mem_dom.mp hi
  obtain ⟨j, hj, l, -, he⟩ := h _ hk
  exact (ZFSet.pair_inj.mp he).1.symm ▸ hj

theorem MillerBounded.snoc_index {k : ZFSet.{u}} (h : MillerBounded n (snoc t k)) : k ∈ n := by
  obtain ⟨_, -, l, hl, he⟩ := h _ (mem_snoc.mpr (.inl rfl))
  exact (ZFSet.pair_inj.mp he).2.symm ▸ hl

theorem MillerFirstSplit.stem (h : MillerFirstSplit T t u) :
    IsMillerStem (subtreeAt T t) u := by
  obtain ⟨htu, hu, hsp, hc⟩ := h
  refine ⟨ZFSet.mem_sep.mpr ⟨hu, .inr htu⟩, ?_, hsp.subtree htu⟩
  intro v hv
  obtain ⟨hv, hvt | htv⟩ := ZFSet.mem_sep.mp hv
  · exact .inl fun _ hx ↦ htu (hvt hx)
  exact hc v hv htv

theorem IsMillerTree.firstSplit (h : IsMillerTree M T) (ht : t ∈ T) :
    ∃ u, MillerFirstSplit T t u := by
  have hs := h.subtree ht
  obtain ⟨u, hu⟩ := hs.exists_stem
  have hm : t ∈ subtreeAt T t := ZFSet.mem_sep.mpr ⟨ht, .inl fun _ hx ↦ hx⟩
  exact ⟨u, hu.2.2.above_trunk hs.2.1 hu.1 hm (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2),
    (ZFSet.mem_sep.mp hu.1).1, hu.2.2.mono ZFSet.sep_subset,
    fun _ hv htv ↦ hu.2.1 _ (ZFSet.mem_sep.mpr ⟨hv, .inr htv⟩)⟩

omit [TransitiveModel M]

theorem MillerSplit.mem (h : MillerSplit T u) (hT : IsMillerTree M T)
    (hu : u ∈ finSeqs ZFSet.omega) : u ∈ T := by
  obtain ⟨k, -, -, hk⟩ := h _ ZFSet.omega_zero
  exact hT.prefix_mem hk hu (subset_snoc _ _)

theorem MillerFirstSplit.unique (h : MillerFirstSplit T t u) (hT : IsMillerTree M T)
    (h' : MillerFirstSplit T t v) : u = v :=
  h.stem.unique (fun _ hx ↦ hT.2.1 (ZFSet.mem_sep.mp hx).1) h'.stem

theorem MillerFirstSplit.persist (h : MillerFirstSplit T t u)
    (hR : IsMillerTree M R) (hT : IsMillerTree M T) (hs : R ⊆ T)
    (hsp : MillerSplit R u) : MillerFirstSplit R t u :=
  ⟨h.1, hsp.mem hR (hT.2.1 h.2.1), hsp, fun v hv ↦ h.2.2.2 v (hs hv)⟩

theorem MillerProtected.mem (h : MillerProtected n T u) : u ∈ T := by
  obtain ⟨_, -, -, hu⟩ := h
  exact hu.2.1

theorem MillerProtected.split (h : MillerProtected n T u) : MillerSplit T u := by
  obtain ⟨_, -, -, hu⟩ := h
  exact hu.2.2.1

theorem MillerProtected.mono (h : MillerProtected m T u) (hmn : m ⊆ n) :
    MillerProtected n T u := by
  obtain ⟨t, ht, hb, hu⟩ := h
  exact ⟨t, ht, hb.mono hmn, hu⟩

theorem MillerProtected.persist (h : MillerProtected n T u)
    (hR : IsMillerTree M R) (hT : IsMillerTree M T) (hs : R ⊆ T)
    (hsp : MillerSplit R u) : MillerProtected n R u := by
  obtain ⟨t, ht, hb, hu⟩ := h
  have hr := hu.persist hR hT hs hsp
  exact ⟨t, hR.prefix_mem hr.2.1 (hT.2.1 ht) hu.1, hb, hr⟩

theorem MillerBounded.protected (h : MillerBounded n u) (hu : u ∈ T)
    (hsp : MillerSplit T u) : MillerProtected n T u :=
  ⟨u, hu, h, fun _ hx ↦ hx, hu, hsp, fun _ _ hs ↦ .inr hs⟩

/-- Any split strictly before a protected split must occur before
the bounded prefix witnessing protection. -/
theorem MillerProtected.earlier (h : MillerProtected n T u) (hT : IsMillerTree M T)
    (hv : v ∈ T) (hsp : MillerSplit T v) (hvu : v ⊆ u) (hne : v ≠ u) :
    ∃ t ∈ T, MillerBounded n t ∧ v ⊆ t ∧ v ≠ t ∧ t ⊆ u := by
  obtain ⟨t, ht, hb, hu⟩ := h
  have hn : ¬ t ⊆ v := by
    intro htv
    have he : MillerFirstSplit T t v := ⟨htv, hv, hsp, ?_⟩
    · exact hne (he.unique hT hu)
    intro w hw htw
    rcases hu.2.2.2 w hw htw with hwu | huw
    · exact finSeqs_prefix_linear (hT.2.1 hw) (hT.2.1 hv) (hT.2.1 hu.2.1) hwu hvu
    exact .inr fun _ hx ↦ huw (hvu hx)
  exact ⟨t, ht, hb, (finSeqs_prefix_linear (hT.2.1 hv) (hT.2.1 ht)
    (hT.2.1 hu.2.1) hvu hu.1).resolve_right hn, fun he ↦ hn (he ▸ fun _ hx ↦ hx), hu.1⟩

end

/-! ### Finite protection in the Miller fusion order -/

section

variable {R S T t u n m k j : ZFSet.{u}}

/-- The first available child index at or above a threshold. -/
def MillerNext (T u m k : ZFSet.{u}) : Prop :=
  m ⊆ k ∧ snoc u k ∈ T ∧ ∀ j ∈ k, m ⊆ j → snoc u j ∉ T

/-- Child indices reserved by thresholds below n. -/
def MillerReserved (n T u k : ZFSet.{u}) : Prop :=
  ∃ m ∈ n, MillerNext T u m k

/-- The finite preservation clause in the fusion order. -/
def MillerKeep (n R T : ZFSet.{u}) : Prop :=
  ∀ u ∈ T, MillerProtected n T u → MillerSplit R u ∧
    ∀ k ∈ ZFSet.omega, MillerReserved n T u k → snoc u k ∈ R

/-- Inclusion of Miller trees preserving the splits and children at level n. -/
def MillerLeAt (M : Set ZFSet.{u}) [TransitiveModel M] (n R T : ZFSet.{u}) : Prop :=
  (millerPoset M).Le R T ∧ MillerKeep n R T

theorem MillerNext.unique (h : MillerNext T u m k) (h' : MillerNext T u m j)
    (hk : k ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega) : k = j := by
  rcases (isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hj) with hlt | he | hgt
  · exact (h'.2.2 k hlt h.1 h.2.1).elim
  · exact he
  exact (h.2.2 j hgt h'.1 h'.2.1).elim

theorem MillerSplit.next (h : MillerSplit T u) (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, MillerNext T u m k := by
  let X : Set ℕ := {a | m ⊆ zfNat.{u} a ∧ snoc u (zfNat a) ∈ T}
  have hx : X.Nonempty := by
    obtain ⟨k, hk, hmk, ht⟩ := h m hm
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨a, (isOrdinal_omega.mem hk).isTransitive _ hmk, ht⟩
  obtain ⟨h1, h2⟩ := WellFounded.min_mem (wellFounded_lt (α := ℕ)) X hx
  refine ⟨_, zfNat_mem_omega _, h1, h2, fun j hj hmj ht ↦ ?_⟩
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj)
  exact WellFounded.not_lt_min (wellFounded_lt (α := ℕ)) X ⟨hmj, ht⟩ (zfNat_mem_iff.mp hj)

theorem MillerReserved.mono (h : MillerReserved m T u k) (hmn : m ⊆ n) :
    MillerReserved n T u k :=
  let ⟨j, hj, he⟩ := h
  ⟨j, hmn hj, he⟩

theorem MillerReserved.child (h : MillerReserved n T u k) : snoc u k ∈ T := by
  obtain ⟨_, -, hk⟩ := h
  exact hk.2.1

theorem MillerReserved.persist (h : MillerReserved n T u k) (hs : R ⊆ T)
    (hr : snoc u k ∈ R) : MillerReserved n R u k := by
  obtain ⟨m, hm, hmk, -, hmin⟩ := h
  exact ⟨m, hm, hmk, hr, fun j hj hmj h' ↦ hmin j hj hmj (hs h')⟩

namespace MillerLeAt

theorem refl (h : IsMillerTree M T) : MillerLeAt M n T T :=
  ⟨millerPoset_le_iff.mpr ⟨h, h, fun _ hx ↦ hx⟩,
    fun _ _ hu ↦ ⟨hu.split, fun _ _ hk ↦ hk.child⟩⟩

theorem le (h : MillerLeAt M n S T) : (millerPoset M).Le S T := h.1

theorem subset (h : MillerLeAt M n S T) : S ⊆ T := (millerPoset_le_iff.mp h.1).2.2

theorem tree (h : MillerLeAt M n S T) : IsMillerTree M S := (millerPoset_le_iff.mp h.1).1

theorem protect (h : MillerLeAt M n S T) (hu : MillerProtected n T u) :
    MillerProtected n S u :=
  hu.persist h.tree (millerPoset_le_iff.mp h.1).2.1 h.subset (h.2 u hu.mem hu).1

theorem trans (h : MillerLeAt M n R S) (h' : MillerLeAt M n S T) : MillerLeAt M n R T := by
  refine ⟨h.le.trans h'.le, fun u _ hu ↦ ?_⟩
  have hs := h'.protect hu
  obtain ⟨hsp, hc⟩ := h.2 u hs.mem hs
  exact ⟨hsp, fun k hk hr ↦ hc k hk (hr.persist h'.subset ((h'.2 u hu.mem hu).2 k hk hr))⟩

theorem mono (h : MillerLeAt M n S T) (hmn : m ⊆ n) : MillerLeAt M m S T :=
  ⟨h.le, fun u htu hu ↦
    let ⟨hsp, hc⟩ := h.2 u htu (hu.mono hmn)
    ⟨hsp, fun k hk hr ↦ hc k hk (hr.mono hmn)⟩⟩

end MillerLeAt

end

/-! ### The intersection of Miller trees along a fusion sequence -/

section

variable {s t n m : ZFSet.{u}}

/-- Every finite graph of naturals lies inside some finite square. -/
theorem exists_millerBounded (ht : t ∈ finSeqs ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, MillerBounded n t := by
  obtain ⟨d, hd⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
  induction d generalizing t with
  | zero =>
    refine ⟨_, ZFSet.omega_zero, fun x hx ↦ ?_⟩
    obtain ⟨i, k, rfl⟩ := (finSeqs_isFunction ht).1 _ hx
    exact (ZFSet.notMem_empty i (hd ▸ mem_dom.mpr ⟨k, hx⟩ : i ∈ zfNat 0)).elim
  | succ d ih =>
    have hm : zfNat d ∈ dom t := hd.symm ▸ ZFSet.mem_insert _ _
    have hs := (isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)).isTransitive _ hm
    obtain ⟨b, hb, h⟩ := ih (restrict_mem_finSeqs ht hs (zfNat_mem_omega d))
      (dom_restrict_of_subset hs)
    have hk := finSeqs_apply_mem_omega ht hm
    let k := apply t (zfNat d)
    have hN := union_mem_of_isOrdinal isOrdinal_omega hb
      (union_mem_of_isOrdinal isOrdinal_omega (finSeqs_dom_mem_omega ht) (ZFSet.omega_succ hk))
    refine ⟨_, hN, fun x hx ↦ ?_⟩
    have he : snoc (restrict t (zfNat d)) k = t := by
      rw [show k = apply t (zfNat d) from rfl, ← restrict_succ_eq_snoc ht hm,
        ← show dom t = insert (zfNat d) (zfNat d) from hd, finSeqs_restrict_self ht]
    have hx' : x ∈ snoc (restrict t (zfNat d)) k := he.symm ▸ hx
    rcases mem_snoc.mp hx' with rfl | h'
    · rw [dom_restrict_of_subset hs]
      exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hm))), _,
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))), rfl⟩
    obtain ⟨i, hi, j, hj, rfl⟩ := h _ h'
    exact ⟨_, ZFSet.mem_union.mpr (.inl hi), _, ZFSet.mem_union.mpr (.inl hj), rfl⟩

/-- Intersection over the sequence of trees, restricted to the full tree. -/
def millerLimit (s : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ T ∈ ran s, t ∈ T) (finSeqs ZFSet.omega)

theorem millerLimit_mem (hs : s ∈ M) : millerLimit s ∈ M := by
  refine sep_mem_of_definable ?_ (finSeqs_mem_of_mem omega_mem)
  exact DefinablePred.ball_const trans (ran_mem hs) (DefinablePred.mem nonempty 1 0)

/-- A sequence of Miller trees descending in the fusion orders. -/
def MillerChain (M : Set ZFSet.{u}) [TransitiveModel M] (s : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc ZFSet.omega (millerP M) s ∧
    ∀ n ∈ ZFSet.omega, MillerLeAt M n (apply s (insert n n)) (apply s n)

namespace MillerChain

theorem tree (h : MillerChain M s) (hn : n ∈ ZFSet.omega) : IsMillerTree M (apply s n) :=
  mem_millerP.mp (apply_mem_codomain h.1 hn)

theorem limit_subset (h : MillerChain M s) (hn : n ∈ ZFSet.omega) :
    millerLimit s ⊆ apply s n :=
  fun _ ht ↦ (ZFSet.mem_sep.mp ht).2 _ (mem_ran.mpr ⟨n,
    pair_apply_mem (isFunction_of_isFunc h.1) ((dom_eq_of_isFunc h.1).symm ▸ hn)⟩)

theorem mem_limit (h : MillerChain M s) (ht : ∀ n ∈ ZFSet.omega, t ∈ apply s n) :
    t ∈ millerLimit s := by
  refine ZFSet.mem_sep.mpr ⟨(h.tree ZFSet.omega_zero).2.1 (ht _ ZFSet.omega_zero), ?_⟩
  intro T hT
  obtain ⟨i, hi⟩ := mem_ran.mp hT
  rw [← apply_eq_of_mem (isFunction_of_isFunc h.1) hi]
  exact ht i (ZFSet.pair_mem_prod.mp (h.1.1 hi)).1

theorem step (h : MillerChain M s) (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega)
    (hnm : n ⊆ m) : MillerLeAt M n (apply s m) (apply s n) := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
  clear hm
  induction j, zfNat_subset_iff.mp hnm using Nat.le_induction with
  | base => exact .refl (h.tree hn)
  | succ j hij ih =>
    exact ((h.2 _ (zfNat_mem_omega j)).mono (zfNat_subset_iff.mpr hij)).trans
      (ih (zfNat_subset_iff.mpr hij))

end MillerChain

end

/-! ### Fusion of Miller trees

Every node eventually lies in the bounded square. Its first splitting
extension then remains protected and retains arbitrarily high children. -/

section

variable {s t u k n : ZFSet.{u}}

namespace MillerChain

theorem child_limit (h : MillerChain M s) (hn : n ∈ ZFSet.omega)
    (hu : MillerProtected n (apply s n) u) (hk : k ∈ ZFSet.omega)
    (hr : MillerReserved n (apply s n) u k) : snoc u k ∈ millerLimit s := by
  apply h.mem_limit
  intro m hm
  rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hn) with hmn | rfl | hnm
  · exact (h.step hm hn ((isOrdinal_omega.mem hn).isTransitive _ hmn)).subset hr.child
  · exact hr.child
  have hl := h.step hn hm ((isOrdinal_omega.mem hm).isTransitive _ hnm)
  exact (hl.2 u hu.mem hu).2 k hk hr

theorem split_limit (h : MillerChain M s) (hn : n ∈ ZFSet.omega)
    (hu : MillerProtected n (apply s n) u) : MillerSplit (millerLimit s) u := by
  intro N hN
  have hN' := ZFSet.omega_succ hN
  have hm := union_mem_of_isOrdinal isOrdinal_omega hn (ZFSet.omega_succ hN')
  have hnm : n ⊆ n ∪ insert (insert N N) (insert N N) :=
    fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)
  have hv := ((h.step hn hm hnm).protect hu).mono hnm
  obtain ⟨k, hk, hnext⟩ := hv.split.next hN'
  exact ⟨k, hk, hnext.1 (ZFSet.mem_insert _ _), h.child_limit hm hv hk
    ⟨insert N N, ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)), hnext⟩⟩

theorem prefix_mem (h : MillerChain M s) (ht : t ∈ millerLimit s)
    (hu : u ∈ finSeqs ZFSet.omega) (hut : u ⊆ t) : u ∈ millerLimit s :=
  h.mem_limit fun _ hn ↦ (h.tree hn).prefix_mem (h.limit_subset hn ht) hu hut

theorem limit_tree (h : MillerChain M s) (hs : s ∈ M) : IsMillerTree M (millerLimit s) := by
  refine ⟨millerLimit_mem hs, ZFSet.sep_subset, h.mem_limit (fun _ hn ↦ (h.tree hn).2.2.1),
    fun _ ht _ hu ↦ h.prefix_mem ht hu, ?_, ?_⟩
  · intro t ht
    obtain ⟨n, hn, hb⟩ := exists_millerBounded (ZFSet.mem_sep.mp ht).1
    have hm := h.limit_subset hn ht
    obtain ⟨u, hu⟩ := (h.tree hn).firstSplit hm
    have hsp := h.split_limit hn (show MillerProtected n (apply s n) u from ⟨t, hm, hb, hu⟩)
    obtain ⟨k, -, -, hk⟩ := hsp _ ZFSet.omega_zero
    exact ⟨u, h.prefix_mem hk ((h.tree hn).2.1 hu.2.1) (subset_snoc _ _), hu.1, hsp⟩
  intro t ht i hi j hj hne hti htj
  obtain ⟨n, hn, hb⟩ := exists_millerBounded (ZFSet.mem_sep.mp ht).1
  have hm := h.limit_subset hn ht
  exact h.split_limit hn (hb.protected hm ((h.tree hn).split_of_two hm hi hj hne
    (h.limit_subset hn hti) (h.limit_subset hn htj)))

theorem limit_le (h : MillerChain M s) (hs : s ∈ M) (hn : n ∈ ZFSet.omega) :
    MillerLeAt M n (millerLimit s) (apply s n) :=
  ⟨millerPoset_le_iff.mpr ⟨h.limit_tree hs, h.tree hn, h.limit_subset hn⟩,
    fun _ _ hu ↦ ⟨h.split_limit hn hu, fun _ hk ↦ h.child_limit hn hu hk⟩⟩

end MillerChain

/-- Every internal fusion sequence has a simultaneous lower bound
in the appropriate fusion order at each index. -/
theorem miller_fusion (hs : s ∈ M) (hf : ZFSet.IsFunc ZFSet.omega (millerP M) s)
    (hd : ∀ n ∈ ZFSet.omega, MillerLeAt M n (apply s (insert n n)) (apply s n)) :
    ∃ T ∈ millerP M, ∀ n ∈ ZFSet.omega, MillerLeAt M n T (apply s n) :=
  let h : MillerChain M s := ⟨hf, hd⟩
  ⟨_, mem_millerP.mpr (h.limit_tree hs), fun _ hn ↦ h.limit_le hs hn⟩

end

/-! ### Bounded formulas for the Miller fusion order -/

/-- The protected split predicate with the natural numbers as a parameter. -/
def MillerProtectedOn (w n T u : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, MillerBounded n t ∧ t ⊆ u ∧ u ∈ T ∧
    (∀ N ∈ w, ∃ k ∈ w, N ∈ k ∧ snoc u k ∈ T) ∧
      ∀ v ∈ T, t ⊆ v → v ⊆ u ∨ u ⊆ v

/-- The protection requirement with the natural numbers as a parameter. -/
def MillerKeepOn (w n R T : ZFSet.{u}) : Prop :=
  ∀ u ∈ T, MillerProtectedOn w n T u →
    (∀ N ∈ w, ∃ k ∈ w, N ∈ k ∧ snoc u k ∈ R) ∧
      ∀ k ∈ w, MillerReserved n T u k → snoc u k ∈ R

namespace PureDelta0

theorem millerBounded (n t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerBounded (ρ n) (ρ t)) :=
  ball t (bex (n + 1) (bex (n + 2) (isPair 1 0 2)))

theorem millerProtected (w n T v : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerProtectedOn (ρ w) (ρ n) (ρ T) (ρ v)) :=
  bex T ((millerBounded (n + 1) 0).and ((subset 0 (v + 1)).and
    ((mem (v + 1) (T + 1)).and ((millerSplit (w + 1) (T + 1) (v + 1)).and
      (ball (T + 1) ((subset 1 0).imp ((subset 0 (v + 2)).or (subset (v + 2) 0))))))))

theorem millerReserved (n T v k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerReserved (ρ n) (ρ T) (ρ v) (ρ k)) :=
  bex n ((subset 0 (k + 1)).and ((snoc_mem (T + 1) (v + 1) (k + 1)).and
    (ball (k + 1) ((subset 1 0).imp (snoc_mem (T + 2) (v + 2) 0).not))))

theorem millerKeep (w n R T : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerKeepOn (ρ w) (ρ n) (ρ R) (ρ T)) :=
  ball T ((millerProtected (w + 1) (n + 1) (T + 1) 0).imp
    ((millerSplit (w + 1) (R + 1) 0).and (ball (w + 1)
      ((millerReserved (n + 2) (T + 2) 1 0).imp (snoc_mem (R + 2) 1 0)))))

end PureDelta0

theorem DefinablePred.millerProtected (n T v : ℕ) : DefinablePred M (fun ρ ↦
    MillerProtected (ρ n) (ρ T) (ρ v)) :=
  ((PureDelta0.millerProtected 0 (n + 1) (T + 1) (v + 1)).toDefinablePred (M := M)).spec omega_mem

theorem DefinablePred.millerKeep (n R T : ℕ) : DefinablePred M (fun ρ ↦
    MillerKeep (ρ n) (ρ R) (ρ T)) :=
  ((PureDelta0.millerKeep 0 (n + 1) (R + 1) (T + 1)).toDefinablePred (M := M)).spec omega_mem

theorem DefinablePred.millerLeAt (n R T : ℕ) : DefinablePred M (fun ρ ↦
    MillerLeAt M (ρ n) (ρ R) (ρ T)) :=
  ((millerPoset M).delta0_le R T).toDefinable.and (millerKeep n R T)

/-! ### Internal sequence of the Miller fusion orders -/

/-- The relation at index n as a set of ordered pairs. -/
def millerLeAtSet (M : Set ZFSet.{u}) [TransitiveModel M] (n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (MillerLeAt M n) (millerP M) (millerP M)

theorem millerLeAtSet_mem {n : ZFSet.{u}} (hn : n ∈ M) : millerLeAtSet M n ∈ M := by
  refine pairSep_mem ?_ millerP_mem millerP_mem
  exact (DefinablePred.millerLeAt 0 1 2).spec hn

theorem millerLeAtSet_subset (n : ZFSet.{u}) :
    millerLeAtSet M n ⊆ ZFSet.prod (millerP M) (millerP M) := by
  intro x hx
  obtain ⟨R, hr, T, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
  exact ZFSet.pair_mem_prod.mpr ⟨hr, ht⟩

theorem pair_mem_millerLeAtSet {R T n : ZFSet.{u}} :
    ZFSet.pair R T ∈ millerLeAtSet M n ↔ MillerLeAt M n R T := by
  constructor
  · intro h
    obtain ⟨S, -, U, -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · intro h
    exact ZFSet.mem_pairSep.mpr ⟨R, h.le.mem_left, T, h.le.mem_right, rfl, h⟩

theorem definable_millerLeAtSet : Definable2 M (fun n S ↦ S = millerLeAtSet M n) := by
  have hP : millerP M ∈ M := millerP_mem
  refine (DefinablePred.all ((DefinablePred.mem nonempty 0 2).iff
    (DefinablePred.bex_const trans hP (DefinablePred.bex_const trans hP
      ((PureDelta0.isPair 1 0 2).toDefinablePred.and
        (DefinablePred.millerLeAt 3 1 0)))))).of_iff fun ρ hρ ↦ ?_
  change (∀ x ∈ M, x ∈ ρ 1 ↔ ∃ R ∈ millerP M, ∃ T ∈ millerP M,
    x = ZFSet.pair R T ∧ MillerLeAt M (ρ 0) R T) ↔ _
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_pairSep.mpr ((h x (trans (hρ 1) hx)).mp hx),
      fun hx ↦ (h x (trans (millerLeAtSet_mem (hρ 0)) hx)).mpr (ZFSet.mem_pairSep.mp hx)⟩
  · intro he x _
    rw [he]
    exact ZFSet.mem_pairSep

/-- All the fusion relations are available as one sequence in the model. -/
theorem exists_millerLeSeq :
    ∃ s ∈ M, IsFunction s ∧ dom s = ZFSet.omega ∧
      ∀ n ∈ ZFSet.omega, apply s n = millerLeAtSet M n := by
  have hp : ZFSet.prod (millerP M) (millerP M) ∈ M := prod_mem millerP_mem millerP_mem
  obtain ⟨s, hs, hf, he⟩ := exists_selector_of_definable omega_mem (powersetIn_mem hp)
    definable_millerLeAtSet fun n hn ↦ ⟨_, (mem_powersetIn hp).mpr
      ⟨millerLeAtSet_mem (trans omega_mem hn), millerLeAtSet_subset n⟩, rfl⟩
  exact ⟨s, hs, isFunction_of_isFunc hf, dom_eq_of_isFunc hf, he⟩

end TopologyByExample.Forcing
