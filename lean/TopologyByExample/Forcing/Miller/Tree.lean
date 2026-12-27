/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AxiomA
public import TopologyByExample.Forcing.Laver.Fusion
public import TopologyByExample.Forcing.Laver.InitialSuccessors
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Sequence.Append
import TopologyByExample.Forcing.Sequence.Finite

/-!
# Miller forcing

A Miller tree is a set of finite sequences of natural numbers which is closed under initial
segments, such that every node extends to a splitting node and every splitting node has infinitely
many immediate successors. The Miller trees of a transitive model are definable by a bounded
formula, and ordered by inclusion they form a poset, Miller forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Miller trees of finite sequences

A Miller tree is closed under initial segments. Every node extends
to a splitting node, and every splitting node has infinitely many
immediate successors. We use arbitrary finite sequences of naturals. -/

section

variable {S T s t u k : ZFSet.{u}}

/-- A node has unboundedly many immediate successor indices. -/
def MillerSplit (T t : ZFSet.{u}) : Prop :=
  ∀ N ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, N ∈ k ∧ snoc t k ∈ T

/-- The stem is a splitting node comparable with the entire tree. -/
def IsMillerStem (T s : ZFSet.{u}) : Prop :=
  s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧ MillerSplit T s

/-- The structural requirements on a family of finite sequences. -/
def MillerShape (T : ZFSet.{u}) : Prop :=
  ∅ ∈ T ∧ (∀ t ∈ T, ∀ u ∈ finSeqs ZFSet.omega, u ⊆ t → u ∈ T) ∧
    (∀ t ∈ T, ∃ u ∈ T, t ⊆ u ∧ MillerSplit T u) ∧
      ∀ t ∈ T, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ≠ j →
        snoc t i ∈ T → snoc t j ∈ T → MillerSplit T t

/-- Miller trees internal to the given model. -/
def IsMillerTree (M : Set ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  T ∈ M ∧ T ⊆ finSeqs ZFSet.omega ∧ MillerShape T

/-- A cone of a Miller tree, retaining all prefixes of its root. -/
abbrev millerSubtree (T t : ZFSet.{u}) : ZFSet.{u} := laverSubtree T t

section Structural

omit [TransitiveModel M]

/-- A splitting node stays splitting when its children are retained. -/
theorem MillerSplit.mono (h : MillerSplit S t) (hs : S ⊆ T) : MillerSplit T t := by
  intro N hn
  obtain ⟨k, hk, hnk, ht⟩ := h N hn
  exact ⟨k, hk, hnk, hs ht⟩

/-- Any finite prefix of a node of a Miller tree belongs to the tree. -/
theorem IsMillerTree.prefix_mem (h : IsMillerTree M T) (ht : t ∈ T)
    (hu : u ∈ finSeqs ZFSet.omega) (hut : u ⊆ t) : u ∈ T :=
  h.2.2.2.1 _ ht _ hu hut

/-- Every node extends to a splitting node. -/
theorem IsMillerTree.exists_split (h : IsMillerTree M T) (ht : t ∈ T) :
    ∃ u ∈ T, t ⊆ u ∧ MillerSplit T u := h.2.2.2.2.1 _ ht

/-- Distinct children already suffice for infinitely many children. -/
theorem IsMillerTree.split_of_two (h : IsMillerTree M T) (ht : t ∈ T)
    {i j : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega)
    (hne : i ≠ j) (hti : snoc t i ∈ T) (htj : snoc t j ∈ T) : MillerSplit T t :=
  h.2.2.2.2.2 _ ht _ hi _ hj hne hti htj

/-- Every node comparable with the entire tree is a prefix of each
splitting node. -/
theorem MillerSplit.above_trunk (h : MillerSplit T t) (hT : T ⊆ finSeqs ZFSet.omega)
    (ht : t ∈ T) (hu : u ∈ T) (hc : ∀ v ∈ T, v ⊆ u ∨ u ⊆ v) : u ⊆ t := by
  by_contra hn
  have hsub (k) (hk : k ∈ ZFSet.omega) (hm : snoc t k ∈ T) :=
    snoc_subset_of_comparable (hT ht) (hT hu) hk hn (hc _ hm)
  obtain ⟨i, hi, -, hti⟩ := h _ ZFSet.omega_zero
  obtain ⟨j, hj, hij, htj⟩ := h i hi
  have he := snoc_index_eq_of_subset (hT hu) (hsub i hi hti) (hsub j hj htj)
  exact ZFSet.mem_irrefl j (he ▸ hij)

/-- Stems extend when the tree is strengthened. -/
theorem IsMillerStem.subset_of_tree_subset (ht : IsMillerStem S t)
    (hT : T ⊆ finSeqs ZFSet.omega) (hsub : S ⊆ T) (hs : IsMillerStem T s) : s ⊆ t :=
  (ht.2.2.mono hsub).above_trunk hT (hsub ht.1) hs.1 hs.2.1

/-- A Miller tree has at most one stem. -/
theorem IsMillerStem.unique (hs : IsMillerStem T s) (hT : T ⊆ finSeqs ZFSet.omega)
    (ht : IsMillerStem T t) : s = t :=
  ZFSet.ext fun _ ↦ ⟨fun h ↦ ht.2.2.above_trunk hT ht.1 hs.1 hs.2.1 h,
    fun h ↦ hs.2.2.above_trunk hT hs.1 ht.1 ht.2.1 h⟩

/-- The cone keeps every split above its root. -/
theorem MillerSplit.subtree (h : MillerSplit T t) (hst : s ⊆ t) :
    MillerSplit (millerSubtree T s) t := by
  intro N hN
  obtain ⟨k, hk, hnk, hm⟩ := h N hN
  exact ⟨k, hk, hnk, ZFSet.mem_sep.mpr ⟨hm, .inr fun _ hx ↦ subset_snoc t k (hst hx)⟩⟩

/-- Restricting at a splitting node makes it the stem. -/
theorem MillerSplit.stem_subtree (h : MillerSplit T t) (ht : t ∈ T) :
    IsMillerStem (millerSubtree T t) t :=
  ⟨ZFSet.mem_sep.mpr ⟨ht, .inl fun _ hx ↦ hx⟩, fun _ hm ↦ (ZFSet.mem_sep.mp hm).2,
    h.subtree (fun _ hx ↦ hx)⟩

end Structural

/-- Restriction at any node of a Miller tree is a Miller tree. -/
theorem IsMillerTree.subtree (h : IsMillerTree M T) (ht : t ∈ T) :
    IsMillerTree M (millerSubtree T t) := by
  refine ⟨laverSubtree_mem h.1 (trans h.1 ht), fun _ hx ↦ h.2.1 (ZFSet.mem_sep.mp hx).1,
    ZFSet.mem_sep.mpr ⟨h.2.2.1, .inl (ZFSet.empty_subset _)⟩, ?_, ?_, ?_⟩
  · intro v hv w hw hwv
    obtain ⟨hv, hc⟩ := ZFSet.mem_sep.mp hv
    refine ZFSet.mem_sep.mpr ⟨h.prefix_mem hv hw hwv, ?_⟩
    rcases hc with hvt | htv
    · exact .inl fun _ hx ↦ hvt (hwv hx)
    exact finSeqs_prefix_linear hw (h.2.1 ht) (h.2.1 hv) hwv htv
  · intro v hv
    obtain ⟨hv, hvt | htv⟩ := ZFSet.mem_sep.mp hv
    · obtain ⟨w, hw, htw, hs⟩ := h.exists_split ht
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr htw⟩, fun _ hx ↦ htw (hvt hx), hs.subtree htw⟩
    obtain ⟨w, hw, hvw, hs⟩ := h.exists_split hv
    have htw : t ⊆ w := fun _ hx ↦ hvw (htv hx)
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr htw⟩, hvw, hs.subtree htw⟩
  intro v hv i hi j hj hne hvi hvj
  have hvt := (ZFSet.mem_sep.mp hv).1
  obtain ⟨hvi, hci⟩ := ZFSet.mem_sep.mp hvi
  obtain ⟨hvj, hcj⟩ := ZFSet.mem_sep.mp hvj
  apply (h.split_of_two hvt hi hj hne hvi hvj).subtree
  by_contra hn
  exact hne (snoc_index_eq_of_subset (h.2.1 ht)
    (snoc_subset_of_comparable (h.2.1 hvt) (h.2.1 ht) hi hn hci)
    (snoc_subset_of_comparable (h.2.1 hvt) (h.2.1 ht) hj hn hcj))

end

/-! ### Bounded formulas for Miller trees -/

namespace PureDelta0

/-- Unbounded branching with a variable for the natural numbers. -/
theorem millerSplit (w T t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ n ∈ ρ w, ∃ k ∈ ρ w, n ∈ k ∧ snoc (ρ t) k ∈ ρ T) :=
  ball w (bex (w + 1) ((mem 1 0).and (snoc_mem (T + 2) (t + 2) 0)))

/-- The stem test with a variable for the natural numbers. -/
theorem millerStem (w T s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ s ∈ ρ T ∧ (∀ t ∈ ρ T, t ⊆ ρ s ∨ ρ s ⊆ t) ∧
      ∀ n ∈ ρ w, ∃ k ∈ ρ w, n ∈ k ∧ snoc (ρ s) k ∈ ρ T) :=
  (mem s T).and ((ball T ((subset 0 (s + 1)).or (subset (s + 1) 0))).and (millerSplit w T s))

end PureDelta0

/-- Definability of unbounded branching. -/
theorem DefinablePred.millerSplit (T t : ℕ) : DefinablePred M (fun ρ ↦
    MillerSplit (ρ T) (ρ t)) :=
  ((PureDelta0.millerSplit 0 (T + 1) (t + 1)).toDefinablePred (M := M)).spec omega_mem

/-- Definability of the Miller stem. -/
theorem DefinablePred.millerStem (T t : ℕ) : DefinablePred M (fun ρ ↦
    IsMillerStem (ρ T) (ρ t)) :=
  ((PureDelta0.millerStem 0 (T + 1) (t + 1)).toDefinablePred (M := M)).spec omega_mem

/-- Miller shape with the empty set, full tree and naturals as parameters. -/
def MillerShapeOn (T e F w : ZFSet.{u}) : Prop :=
  e ∈ T ∧ (∀ t ∈ T, ∀ v ∈ F, v ⊆ t → v ∈ T) ∧
    (∀ t ∈ T, ∃ v ∈ T, t ⊆ v ∧ ∀ n ∈ w, ∃ k ∈ w, n ∈ k ∧ snoc v k ∈ T) ∧
    (∀ t ∈ T, ∀ i ∈ w, ∀ j ∈ w, i ≠ j → snoc t i ∈ T → snoc t j ∈ T →
      ∀ n ∈ w, ∃ k ∈ w, n ∈ k ∧ snoc t k ∈ T)

theorem PureDelta0.millerShape : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerShapeOn (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  open PureDelta0 in
    exact (mem 1 0).and ((ball 0 (ball 3 ((subset 0 1).imp (mem 0 2)))).and
      ((ball 0 (bex 1 ((subset 1 0).and (millerSplit 5 2 0)))).and
        (ball 0 (ball 4 (ball 5 ((eq 1 0).not.imp ((snoc_mem 3 2 1).imp
          ((snoc_mem 3 2 0).imp (millerSplit 6 3 2)))))))))

/-- Definability of the structural requirements on a Miller tree. -/
theorem definable_millerShape : Definable1 M MillerShape := by
  exact PureDelta0.millerShape.toDefinable1 [∅, finSeqs ZFSet.omega, ZFSet.omega] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro x (rfl | rfl | rfl)
    · exact empty_mem M
    · exact finSeqs_mem_of_mem omega_mem
    · exact omega_mem)

/-! ### Stems and splitting extensions of Miller trees

Starting from the root, the next entry is unique until a node
splits. Such a node must be reached because the root has a splitting
extension. -/

section

variable {T s t : ZFSet.{u}}

omit [TransitiveModel M]

/-- Starting at a node comparable with the tree, either it is the
stem or every child remains comparable with the tree. -/
private theorem trunk_child (hT : IsMillerTree M T) (ht : t ∈ T)
    (hc : ∀ v ∈ T, v ⊆ t ∨ t ⊆ v) (hn : ¬ MillerSplit T t)
    {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hm : snoc t i ∈ T) :
    ∀ v ∈ T, v ⊆ snoc t i ∨ snoc t i ⊆ v := by
  intro v hv
  by_cases hvt : v ⊆ t
  · exact .inl fun _ hx ↦ subset_snoc _ _ (hvt hx)
  have htv := (hc v hv).resolve_left hvt
  have hne : t ≠ v := fun he ↦ hvt (he ▸ fun _ hx ↦ hx)
  obtain ⟨hd, hs⟩ := exists_snoc_subset_of_ssubset (hT.2.1 ht) (hT.2.1 hv) htv hne
  have hj := finSeqs_apply_mem_omega (hT.2.1 hv) hd
  have hjm := hT.prefix_mem hv (snoc_mem_finSeqs (hT.2.1 ht) hj) hs
  have heq : i = apply v (dom t) := by
    by_contra h
    exact hn (hT.split_of_two ht hi hj h hm hjm)
  exact .inr (heq.symm ▸ hs)

/-- A Miller tree has a stem. -/
theorem IsMillerTree.exists_stem (hT : IsMillerTree M T) : ∃ s, IsMillerStem T s := by
  by_contra h
  have hc (n : ℕ) : ∀ t ∈ T, dom t = zfNat n → ∀ v ∈ T, v ⊆ t ∨ t ⊆ v := by
    induction n with
    | zero =>
      intro t ht hd v _
      refine .inr fun z hz ↦ ?_
      obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 ht)).1 _ hz
      exact (ZFSet.notMem_empty a (hd ▸ mem_dom.mpr ⟨b, hz⟩ : a ∈ zfNat 0)).elim
    | succ n ih =>
      intro t ht hd
      have hf := hT.2.1 ht
      have hn : zfNat n ∈ dom t := by rw [hd]; exact ZFSet.mem_insert _ _
      have hsub : zfNat n ⊆ dom t := (isOrdinal_omega.mem
        (finSeqs_dom_mem_omega hf)).isTransitive _ hn
      have hs := hT.prefix_mem ht (restrict_mem_finSeqs hf hsub (zfNat_mem_omega n))
        (fun _ hp ↦ (mem_restrict.mp hp).1)
      have hcs := ih _ hs (dom_restrict_of_subset hsub)
      have he : snoc (restrict t (zfNat n)) (apply t (zfNat n)) = t := by
        rw [← restrict_succ_eq_snoc hf hn, ← show dom t = insert (zfNat n) (zfNat n) from hd,
          finSeqs_restrict_self hf]
      have hns : ¬ MillerSplit T (restrict t (zfNat n)) :=
        fun hsp ↦ h ⟨_, hs, hcs, hsp⟩
      have hm := trunk_child hT hs hcs hns (finSeqs_apply_mem_omega hf hn) (he.symm ▸ ht)
      rwa [he] at hm
  obtain ⟨s, hs, -, hsp⟩ := hT.exists_split hT.2.2.1
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hT.2.1 hs))
  exact h ⟨s, hs, hc n s hs hn, hsp⟩

/-- Splitting extensions can be found above any prescribed length. -/
theorem IsMillerTree.long_split (hT : IsMillerTree M T) (ht : t ∈ T)
    {N : ZFSet.{u}} (hN : N ∈ ZFSet.omega) :
    ∃ u ∈ T, t ⊆ u ∧ MillerSplit T u ∧ N ⊆ dom u := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hN
  induction n with
  | zero =>
    obtain ⟨u, hu, hs, hsp⟩ := hT.exists_split ht
    exact ⟨u, hu, hs, hsp, ZFSet.empty_subset _⟩
  | succ n ih =>
    obtain ⟨u, hu, hs, hsp, hd⟩ := ih (zfNat_mem_omega n)
    obtain ⟨k, hk, -, hm⟩ := hsp _ ZFSet.omega_zero
    obtain ⟨v, hv, hvu, hvsp⟩ := hT.exists_split hm
    have hle : zfNat (n + 1) ⊆ dom (snoc u k) := by
      rw [dom_snoc (hT.2.1 hu) hk]
      obtain ⟨i, he⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hT.2.1 hu))
      rw [he] at hd ⊢
      exact zfNat_subset_iff.mpr (Nat.succ_le_succ (zfNat_subset_iff.mp hd))
    exact ⟨v, hv, fun _ hx ↦ hvu (subset_snoc _ _ (hs hx)), hvsp,
      fun _ hx ↦ finSeqs_subset_dom_of_subset hvu (hle hx)⟩

end

/-! ### Miller forcing inside a transitive model -/

/-- The set of Miller trees of the model. -/
def millerP (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep MillerShape (powersetIn M (finSeqs ZFSet.omega))

theorem millerP_mem : millerP M ∈ M :=
  sep_mem_of_definable definable_millerShape (powersetIn_mem (finSeqs_mem_of_mem omega_mem))

theorem mem_millerP {T : ZFSet.{u}} : T ∈ millerP M ↔ IsMillerTree M T := by
  rw [millerP, ZFSet.mem_sep, mem_powersetIn (finSeqs_mem_of_mem omega_mem)]
  exact and_assoc

/-- The Miller order is inclusion of trees. -/
def millerLe (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ S T, p = ZFSet.pair S T ∧ S ⊆ T) (ZFSet.prod (millerP M) (millerP M))

theorem millerLe_mem : millerLe M ∈ M :=
  sep_mem_of_definable
    ((PureDelta0.bex_pair 0 (PureDelta0.subset 1 0)).toDefinable1 [] (by simp))
    (prod_mem millerP_mem millerP_mem)

theorem mem_millerLe {S T : ZFSet.{u}} :
    ZFSet.pair S T ∈ millerLe M ↔ IsMillerTree M S ∧ IsMillerTree M T ∧ S ⊆ T := by
  rw [millerLe, ZFSet.mem_sep, ZFSet.pair_mem_prod, mem_millerP, mem_millerP]
  constructor
  · rintro ⟨⟨hS, hT⟩, U, V, hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨hS, hT, h⟩
  · rintro ⟨hS, hT, h⟩
    exact ⟨⟨hS, hT⟩, _, _, rfl, h⟩

theorem millerSplit_full {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) :
    MillerSplit (finSeqs ZFSet.omega) t :=
  fun n hn ↦ ⟨insert n n, ZFSet.omega_succ hn, ZFSet.mem_insert _ _,
    snoc_mem_finSeqs ht (ZFSet.omega_succ hn)⟩

theorem finSeqs_omega_isMillerTree : IsMillerTree M (finSeqs ZFSet.omega) :=
  ⟨finSeqs_mem_of_mem omega_mem, fun _ h ↦ h, empty_mem_finSeqs_omega, fun _ _ _ h _ ↦ h,
    fun t ht ↦ ⟨t, ht, fun _ h ↦ h, millerSplit_full ht⟩,
    fun _ ht _ _ _ _ _ _ _ ↦ millerSplit_full ht⟩

/-- Miller forcing, with the full tree as weakest condition. -/
def millerPoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := millerP M
  le := millerLe M
  one := finSeqs ZFSet.omega
  P_mem := millerP_mem
  le_mem := millerLe_mem
  one_mem := finSeqs_mem_of_mem omega_mem
  one_mem_P := mem_millerP.mpr finSeqs_omega_isMillerTree
  le_subset := ZFSet.sep_subset
  le_refl := fun _ h ↦ mem_millerLe.mpr ⟨mem_millerP.mp h, mem_millerP.mp h, fun _ hx ↦ hx⟩
  le_trans := fun _ _ _ h k ↦ by
    obtain ⟨hp, -, hpq⟩ := mem_millerLe.mp h
    obtain ⟨-, hr, hqr⟩ := mem_millerLe.mp k
    exact mem_millerLe.mpr ⟨hp, hr, fun _ hx ↦ hqr (hpq hx)⟩
  le_one := fun _ h ↦ mem_millerLe.mpr
    ⟨mem_millerP.mp h, finSeqs_omega_isMillerTree, (mem_millerP.mp h).2.1⟩

theorem millerPoset_le_iff {S T : ZFSet.{u}} :
    (millerPoset M).Le S T ↔ IsMillerTree M S ∧ IsMillerTree M T ∧ S ⊆ T :=
  mem_millerLe

theorem millerSubtree_le {t T : ZFSet.{u}} (hT : IsMillerTree M T) (ht : t ∈ T) :
    (millerPoset M).Le (millerSubtree T t) T :=
  mem_millerLe.mpr ⟨hT.subtree ht, hT, ZFSet.sep_subset⟩

end TopologyByExample.Forcing
