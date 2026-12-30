/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PushoutI
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Pigeonhole
import Mathlib.Tactic.Group
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin011`

Sparse DAG bundle of 13 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BaloghCatalogue
section _Consolidated_001

/-!
# Countable patterns in Balogh's construction

A finite root records a collection of predicates and their values at an index.
Maximal families with disjoint petals yield a countable collection of representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

namespace TopologyByExample.Balogh
open Set Function
variable {ι : Type*}

private abbrev Key (ι : Type*) := Finset (Set ι) × Finset (Set ι) × ℕ

private def fitsRoot (f : ι → ℕ) (g : ι → Finset (Set ι)) (k : Key ι) (a : ι) : Prop :=
  f a = k.2.2 ∧ k.1 ⊆ g a ∧ ∀ c ∈ k.1, (a ∈ c ↔ c ∈ k.2.1)

private def petal (g : ι → Finset (Set ι)) (k : Key ι) (a : ι) : Set (Set ι) :=
  (g a : Set (Set ι)) \ k.1

private theorem maximalFamily (f : ι → ℕ) (g : ι → Finset (Set ι)) (k : Key ι) :
    ∃ K : Set ι, Maximal (fun S ↦ (∀ a ∈ S, fitsRoot f g k a) ∧
      S.PairwiseDisjoint (petal g k)) K := by
  apply zorn_subset {S : Set ι | (∀ a ∈ S, fitsRoot f g k a) ∧ S.PairwiseDisjoint (petal g k)}
  intro chain hc hchain
  refine ⟨⋃₀ chain, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
  · rintro a ⟨S, hS, ha⟩
    exact (hc hS).1 a ha
  · rintro a ⟨S, hS, ha⟩ b ⟨T, hT, hb⟩ hne
    rcases hchain.total hS hT with h | h
    · exact (hc hT).2 (h ha) hb hne
    · exact (hc hS).2 ha (h hb) hne

private def keys (M : Set (Set ι)) : Set (Key ι) :=
  {k | (k.1 : Set (Set ι)) ⊆ M ∧ (k.2.1 : Set (Set ι)) ⊆ M}

private theorem keys_countable {M : Set (Set ι)} (hM : M.Countable) :
    (keys M).Countable := by
  let E : Set (Finset (Set ι)) := {t | (t : Set (Set ι)) ⊆ M}
  have hE : E.Countable := by
    apply Set.MapsTo.countable_of_injOn (f := fun t : Finset (Set ι) ↦ (t : Set (Set ι)))
      (t := {s | s.Finite ∧ s ⊆ M}) _ Finset.coe_injective.injOn
    · exact countable_ofPred_finite_subset hM
    · exact fun t ht ↦ ⟨t.finite_toSet, ht⟩
  apply (hE.prod (hE.prod (countable_univ (α := ℕ)))).mono
  rintro k ⟨h₁, h₂⟩
  exact ⟨h₁, h₂, trivial⟩

private def small (K : Key ι → Set ι) (M : Set (Set ι)) : Set ι :=
  ⋃ k ∈ {k ∈ keys M | (K k).Countable}, K k

private theorem small_countable (K : Key ι → Set ι) {M : Set (Set ι)} (hM : M.Countable) :
    (small K M).Countable :=
  ((keys_countable hM).mono (sep_subset _ _)).biUnion fun _ hk ↦ hk.2

private def step (g : ι → Finset (Set ι)) (K : Key ι → Set ι) (M : Set (Set ι)) :
    Set (Set ι) := M ∪ ⋃ a ∈ small K M, (g a : Set (Set ι))

private theorem step_countable (g : ι → Finset (Set ι)) (K : Key ι → Set ι)
    {M : Set (Set ι)} (hM : M.Countable) : (step g K M).Countable :=
  hM.union ((small_countable K hM).biUnion fun a _ ↦ (g a).countable_toSet)

private theorem finite_at_stage {α : Type*} (S : ℕ → Set α) (hS : Monotone S)
    (t : Finset α) (ht : (t : Set α) ⊆ ⋃ n, S n) : ∃ n, (t : Set α) ⊆ S n := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨0, by simp only [Finset.coe_empty, empty_subset]⟩
  | @insert a t ha ih =>
    obtain ⟨i, hi⟩ := mem_iUnion.mp (ht (Finset.mem_insert_self a t))
    obtain ⟨j, hj⟩ := ih (fun _ hx ↦ ht (Finset.mem_insert_of_mem hx))
    refine ⟨max i j, fun b hb ↦ ?_⟩
    rcases Finset.mem_insert.mp hb with rfl | hb
    · exact hS (le_max_left _ _) hi
    · exact hS (le_max_right _ _) (hj hb)

private theorem closedCountable (g : ι → Finset (Set ι)) (K : Key ι → Set ι) :
    ∃ M : Set (Set ι), M.Countable ∧ ∀ k ∈ keys M, (K k).Countable →
      ∀ a ∈ K k, (g a : Set (Set ι)) ⊆ M := by
  let S (n : ℕ) : Set (Set ι) := (step g K)^[n] ∅
  have hs (n : ℕ) : S (n + 1) = step g K (S n) := Function.iterate_succ_apply' ..
  have hm : Monotone S := monotone_nat_of_le_succ fun n ↦ by
    rw [hs]; exact subset_union_left
  have hcount (n : ℕ) : (S n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => rw [hs]; exact step_countable g K ih
  refine ⟨⋃ n, S n, countable_iUnion hcount, ?_⟩
  intro k hk hK a ha c hc
  obtain ⟨i, hi⟩ := finite_at_stage S hm k.1 hk.1
  obtain ⟨j, hj⟩ := finite_at_stage S hm k.2.1 hk.2
  let n := max i j
  have hk' : k ∈ keys (S n) := ⟨hi.trans (hm (le_max_left _ _)), hj.trans (hm (le_max_right _ _))⟩
  apply mem_iUnion.mpr ⟨n + 1, ?_⟩
  rw [hs]
  exact Or.inr (mem_iUnion₂.mpr ⟨a, mem_iUnion₂.mpr ⟨k, ⟨hk', hK⟩, ha⟩, hc⟩)

private theorem freshPetal {g : ι → Finset (Set ι)} {k : Key ι} {K : Set ι}
    (hu : ¬ K.Countable) (hp : K.PairwiseDisjoint (petal g k))
    {M : Set (Set ι)} (hm : M.Countable) :
    ∃ a ∈ K, Disjoint (petal g k a) M := by
  classical
  by_contra! h
  have witness (a : K) : ∃ c : M, c.val ∈ petal g k a.val := by
    obtain ⟨c, hc, hcM⟩ := not_disjoint_iff_nonempty_inter.mp (h a a.property)
    exact ⟨⟨c, hcM⟩, hc⟩
  choose w hw using witness
  have inj : Injective w := by
    intro a b hab
    by_contra hne
    exact disjoint_left.mp (hp a.property b.property (Subtype.coe_injective.ne hne))
      (hw a) (hab.symm ▸ hw b)
  let : Countable M := hm.to_subtype
  exact hu (countable_coe_iff.mp (inj.countable : Countable K))

private theorem chooseDisjoint {κ : Type*} [Countable κ]
    {P : κ → ι → Prop} {D : ι → Set (Set ι)}
    (hfresh : ∀ i (t : Set ι), t.Countable → ∃ a, P i a ∧ ∀ b ∈ t, Disjoint (D a) (D b)) :
    ∃ s : κ → ι, (∀ i, P i (s i)) ∧ ∀ i j, i ≠ j → Disjoint (D (s i)) (D (s j)) := by
  classical
  let _ := Encodable.ofCountable κ
  let r (j i : κ) := Encodable.encode j < Encodable.encode i
  have wf : WellFounded r := (measure (Encodable.encode (α := κ))).wf
  let prev (i : κ) (v : ∀ j, r j i → ι) : Set ι := range (fun j : {j // r j i} ↦ v j j.property)
  let chooseOne (i : κ) (v : ∀ j, r j i → ι) : ι :=
    (hfresh i (prev i v) (countable_range _)).choose
  let s : κ → ι := wf.fix chooseOne
  have eqn (i : κ) : s i = chooseOne i (fun j _ ↦ s j) := WellFounded.fix_eq ..
  have hs (i : κ) : P i (s i) ∧ ∀ j, r j i → Disjoint (D (s i)) (D (s j)) := by
    have h := (hfresh i (prev i (fun j _ ↦ s j)) (countable_range _)).choose_spec
    refine ⟨?_, ?_⟩
    · rw [eqn i]; exact h.1
    intro j hji
    rw [eqn i]
    exact h.2 (s j) (mem_range.mpr ⟨⟨j, hji⟩, rfl⟩)
  refine ⟨s, fun i ↦ (hs i).1, fun i j hij ↦ ?_⟩
  rcases lt_or_gt_of_ne (Encodable.encode_injective.ne hij) with h | h
  · exact ((hs j).2 i h).symm
  · exact (hs i).2 j h

/-- Countably many representatives suffice for the colour, the finite predicate root, and
disjoint petals outside a countable collection of predicates. -/
theorem exists_rawCatalogue (f : ι → ℕ) (g : ι → Finset (Set ι)) (h : ι → Finset ι) :
    ∃ (X : Set ι) (M : Set (Set ι)) (A : Set ι),
      X.Countable ∧ M.Countable ∧ A.Countable ∧ A ⊆ X ∧
      (∀ a ∈ A, (h a : Set ι) ⊆ X) ∧
      (∀ ⦃a⦄, a ∈ A → ∀ ⦃a'⦄, a' ∈ A → a ≠ a' →
        Disjoint ((g a : Set (Set ι)) \ M) ((g a' : Set (Set ι)) \ M)) ∧
      ∀ b ∉ X, ∃ a ∈ A, f a = f b ∧ ∀ c ∈ g a, c ∈ M → (b ∈ c ↔ a ∈ c) := by
  classical
  choose K hK using maximalFamily f g
  obtain ⟨M, hm, hM⟩ := closedCountable g K
  let G := {k ∈ keys M | ¬ (K k).Countable}
  have hG : G.Countable := (keys_countable hm).mono (sep_subset _ _)
  let : Countable G := hG.to_subtype
  let D (a : ι) := (g a : Set (Set ι)) \ M
  let P (i : G) (a : ι) := a ∈ K i.val ∧ Disjoint (petal g i.val a) M
  have hfresh (i : G) (t : Set ι) (ht : t.Countable) :
      ∃ a, P i a ∧ ∀ b ∈ t, Disjoint (D a) (D b) := by
    let N := M ∪ ⋃ b ∈ t, (g b : Set (Set ι))
    have hn : N.Countable := hm.union (ht.biUnion fun b _ ↦ (g b).countable_toSet)
    obtain ⟨a, ha, had⟩ := freshPetal i.property.2 (hK i.val).prop.2 hn
    refine ⟨a, ⟨ha, had.mono_right subset_union_left⟩, fun b hb ↦ ?_⟩
    apply had.mono
    · exact fun c hc ↦ ⟨hc.1, fun hh ↦ hc.2 (i.property.1.1 hh)⟩
    · exact fun c hc ↦ Or.inr (mem_iUnion₂.mpr ⟨b, hb, hc.1⟩)
  obtain ⟨s, hs, hpair⟩ := chooseDisjoint hfresh
  let A := range s
  let X := small K M ∪ A ∪ ⋃ a ∈ A, (h a : Set ι)
  have ha : A.Countable := countable_range _
  refine ⟨X, M, A, ((small_countable K hm).union ha).union
    (ha.biUnion fun a _ ↦ (h a).countable_toSet), hm, ha,
    fun _ hx ↦ Or.inl (Or.inr hx), fun a hab b hb ↦ Or.inr (mem_iUnion₂.mpr ⟨a, hab, hb⟩),
    ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact hpair i j (fun he ↦ hij (congrArg s he))
  · intro b hb
    let E := (g b).filter (· ∈ M)
    let k : Key ι := (E, E.filter (b ∈ ·), f b)
    have he {c : Set ι} : c ∈ E ↔ c ∈ g b ∧ c ∈ M := Finset.mem_filter
    have hkey : k ∈ keys M := ⟨fun _ hc ↦ (he.mp hc).2,
      fun _ hc ↦ (he.mp (Finset.mem_filter.mp hc).1).2⟩
    have hfits : fitsRoot f g k b := ⟨rfl, fun _ hc ↦ (he.mp hc).1,
      fun _ hc ↦ ⟨fun hy ↦ Finset.mem_filter.mpr ⟨hc, hy⟩, fun hy ↦ (Finset.mem_filter.mp hy).2⟩⟩
    have hbig : ¬(K k).Countable := by
      intro hcnt
      have hdis (a : ι) (ha : a ∈ K k) : Disjoint (petal g k b) (petal g k a) := by
        apply disjoint_left.mpr
        intro c hcb hca
        exact hcb.2 (he.mpr ⟨hcb.1, hM k hkey hcnt a ha hca.1⟩)
      have hgood : (∀ a ∈ insert b (K k), fitsRoot f g k a) ∧
          (insert b (K k)).PairwiseDisjoint (petal g k) := by
        refine ⟨?_, (hK k).prop.2.insert (fun a ha _ ↦ hdis a ha)⟩
        rintro a (rfl | ha)
        · exact hfits
        · exact (hK k).prop.1 a ha
      have hbK := (hK k).le_of_ge hgood (subset_insert b _) (mem_insert b _)
      exact hb (Or.inl (Or.inl (mem_iUnion₂.mpr ⟨k, ⟨hkey, hcnt⟩, hbK⟩)))
    let i : G := ⟨k, hkey, hbig⟩
    obtain ⟨hkA, havoid⟩ := hs i
    have hfit := (hK k).prop.1 (s i) hkA
    refine ⟨s i, mem_range_self _, hfit.1, fun c hca hcM ↦ ?_⟩
    have hcE : c ∈ E := by
      by_contra hn
      exact disjoint_left.mp havoid ⟨hca, hn⟩ hcM
    exact (hfits.2.2 c hcE).trans (hfit.2.2 c hcE).symm

end TopologyByExample.Balogh

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.BaloghDiagonal
section _Consolidated_002

/-!
# Coding countable catalogues for the diagonal construction

An index codes a countable family of trace-owner pairs and a further freely chosen real.
Consequently a prescribed countable set of exceptions cannot exhaust the indices coding any
one catalogue. Only countably many coordinates are needed to distinguish the predicates
in a countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Balogh

/-- The index set has cardinality continuum. -/
abbrev Index := Set ℕ

private abbrev CountableSet (α : Type) := {s : Set α // s.Countable}

private abbrev Catalogue := CountableSet Index × CountableSet (CountableSet Index × Index)

private def trace (d : CountableSet Index) (c : Set Index) : CountableSet Index :=
  ⟨d.val ∩ c, d.property.mono inter_subset_left⟩

private def value (k : Catalogue) (b : Index) (c : Set Index) : Prop :=
  (∃ a, (trace k.1 c, a) ∈ k.2.val ∧ a ∈ c) ∨
    (¬ ∃ a, (trace k.1 c, a) ∈ k.2.val) ∧ b ∈ c

private theorem mk_countableSet_le {α : Type} (hα : #α ≤ 𝔠) : #(CountableSet α) ≤ 𝔠 := by
  have hh := Cardinal.mk_bounded_set_le α ℵ₀
  trans #{s : Set α // #s ≤ ℵ₀}
  · exact mk_subtype_le_of_subset fun _ hs ↦ mk_le_aleph0_iff.mpr hs.to_subtype
  · calc _ ≤ max #α ℵ₀ ^ ℵ₀ := hh
         _ ≤ 𝔠 ^ ℵ₀ := power_le_power_right (max_le hα aleph0_le_continuum)
         _ = 𝔠 := continuum_power_aleph0

private theorem mk_prod_le_continuum {α β : Type} (ha : #α ≤ 𝔠) (hb : #β ≤ 𝔠) :
    #(α × β) ≤ 𝔠 := by
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' ha hb).trans_eq continuum_mul_self

private theorem exists_code : Nonempty ((Catalogue × Index) ↪ Index) := by
  change #(Catalogue × Index) ≤ #Index
  rw [mk_set_nat]
  have hI : #Index ≤ 𝔠 := mk_set_nat.le
  exact mk_prod_le_continuum
    (mk_prod_le_continuum (mk_countableSet_le hI)
      (mk_countableSet_le (mk_prod_le_continuum (mk_countableSet_le hI) hI))) hI

private theorem exists_outside (code : (Catalogue × Index) ↪ Index) (k : Catalogue)
    {X : Set Index} (hc : X.Countable) : ∃ t, code (k, t) ∉ X := by
  by_contra! h
  let f (t : Index) : X := ⟨code (k, t), h t⟩
  have hi : Function.Injective f := fun s t he ↦
    congrArg Prod.snd (code.injective (congrArg Subtype.val he))
  have : Countable X := hc.to_subtype
  exact (not_le_of_gt aleph0_lt_continuum) <| mk_set_nat ▸
    ((mk_le_of_injective hi).trans mk_le_aleph0)

private theorem separating_coords {F : Set (Set Index)} (hc : F.Countable) :
    ∃ d : CountableSet Index, InjOn (trace d) F := by
  classical
  have choose_x (s t : F) (hne : s ≠ t) : ∃ x : Index, ¬(x ∈ s.val ↔ x ∈ t.val) := by
    by_contra! hall
    exact hne (Subtype.ext (Set.ext hall))
  let cut (p : F × F) : Index :=
    if h : p.1 ≠ p.2 then (choose_x p.1 p.2 h).choose else ∅
  have : Countable F := hc.to_subtype
  let d : CountableSet Index := ⟨range cut, countable_range _⟩
  refine ⟨d, fun s hs t ht he ↦ ?_⟩
  by_contra hne
  let p : F × F := (⟨s, hs⟩, ⟨t, ht⟩)
  have hp : p.1 ≠ p.2 := fun eq ↦ hne (congrArg Subtype.val eq)
  have hd : cut p ∈ d.val := mem_range_self _
  have hh : cut p ∈ s ↔ cut p ∈ t := by
    have hm := Set.ext_iff.mp (congrArg Subtype.val he) (cut p)
    change (cut p ∈ d.val ∧ cut p ∈ s) ↔ (cut p ∈ d.val ∧ cut p ∈ t) at hm
    simpa only [hd, true_and] using hm
  have hbad := (choose_x p.1 p.2 hp).choose_spec
  exact hbad (by simpa only [cut, dite_eq_left hp] using hh)

private theorem local_catalogue {f : Index → ℕ} {g : Index → Finset (Set Index)}
    {X A : Set Index} {M : Set (Set Index)} (hM : M.Countable) (hA : A.Countable)
    (hd : ∀ ⦃a⦄, a ∈ A → ∀ ⦃a'⦄, a' ∈ A → a ≠ a' →
      Disjoint ((g a : Set (Set Index)) \ M) ((g a' : Set (Set Index)) \ M))
    (hcover : ∀ b ∉ X, ∃ a ∈ A, f a = f b ∧ ∀ c ∈ g a, c ∈ M → (b ∈ c ↔ a ∈ c)) :
    ∃ k : Catalogue, ∀ b ∉ X, ∃ a ∈ A, f a = f b ∧ ∀ c ∈ g a, (value k b c ↔ a ∈ c) := by
  classical
  let F := M ∪ ⋃ a ∈ A, (g a : Set (Set Index))
  have hF : F.Countable := hM.union (hA.biUnion fun a _ ↦ (g a).finite_toSet.countable)
  obtain ⟨d, htrace⟩ := separating_coords hF
  let owners : Set (CountableSet Index × Index) :=
    ⋃ a ∈ A, (fun c ↦ (trace d c, a)) '' ((g a : Set (Set Index)) \ M)
  have ho : owners.Countable := hA.biUnion fun a _ ↦
    (((g a).finite_toSet.subset sdiff_subset).image _).countable
  let k : Catalogue := (d, ⟨owners, ho⟩)
  have toF {a : Index} (ha : a ∈ A) {c : Set Index} (hc : c ∈ g a) : c ∈ F :=
    Or.inr (mem_iUnion₂.mpr ⟨a, ha, hc⟩)
  have howner {z : Index} {c : Set Index} (hc : c ∈ F) :
      (trace d c, z) ∈ owners ↔ z ∈ A ∧ c ∈ g z ∧ c ∉ M := by
    constructor
    · intro hh
      obtain ⟨a, ha, t, ht, he⟩ := mem_iUnion₂.mp hh
      have htc : t = c := htrace (toF ha ht.1) hc (congrArg Prod.fst he)
      have haz : a = z := congrArg Prod.snd he
      subst t
      subst z
      exact ⟨ha, ht⟩
    · rintro ⟨ha, ht⟩
      exact mem_iUnion₂.mpr ⟨z, ha, c, ht, rfl⟩
  refine ⟨k, fun b hb ↦ ?_⟩
  obtain ⟨a, ha, hf, hroot⟩ := hcover b hb
  refine ⟨a, ha, hf, fun c hc ↦ ?_⟩
  have ho' := fun z ↦ @howner z c (toF ha hc)
  change ((∃ z, (trace d c, z) ∈ owners ∧ z ∈ c) ∨
    (¬ ∃ z, (trace d c, z) ∈ owners) ∧ b ∈ c) ↔ a ∈ c
  by_cases hr : c ∈ M
  · simp only [ho', hr, not_true_eq_false, and_false, false_and, exists_const, not_false_eq_true,
      hroot c hc hr, true_and, false_or]
  · have hh := (ho' a).mpr ⟨ha, hc, hr⟩
    have hunique {z} (hz : (trace d c, z) ∈ owners) : z = a := by
      obtain ⟨hza, hzc, _⟩ := (ho' z).mp hz
      by_contra hne
      exact disjoint_left.mp (hd hza ha hne) ⟨hzc, hr⟩ ⟨hc, hr⟩
    constructor
    · rintro (⟨z, hz, hzc⟩ | ⟨hne, _⟩)
      · exact hunique hz ▸ hzc
      · exact (hne ⟨a, hh⟩).elim
    · exact fun h ↦ Or.inl ⟨a, hh, h⟩

/-- A countable family of partial catalogues at each colouring yields a single transformer. -/
theorem exists_diagonal_of_rawCatalogue
    (raw : ∀ (f : Index → ℕ) (g : Index → Finset (Set Index)) (h : Index → Finset Index),
      ∃ (X : Set Index) (M : Set (Set Index)) (A : Set Index),
        X.Countable ∧ M.Countable ∧ A.Countable ∧ A ⊆ X ∧
        (∀ a ∈ A, (h a : Set Index) ⊆ X) ∧
        (∀ ⦃a⦄, a ∈ A → ∀ ⦃a'⦄, a' ∈ A → a ≠ a' →
          Disjoint ((g a : Set (Set Index)) \ M) ((g a' : Set (Set Index)) \ M)) ∧
        ∀ b ∉ X, ∃ a ∈ A, f a = f b ∧ ∀ c ∈ g a, c ∈ M → (b ∈ c ↔ a ∈ c)) :
    ∃ (d : Set Index → Set Index), ∀ (f : Index → ℕ) (g : Index → Finset (Set Index))
      (h : Index → Finset Index), ∃ a b, a ≠ b ∧ f a = f b ∧ b ∉ h a ∧
      ∀ c ∈ g a, (b ∈ d c ↔ a ∈ c) := by
  classical
  let code := exists_code.some
  let d (c : Set Index) : Set Index := {b | ∃ k t, code (k, t) = b ∧ value k b c}
  refine ⟨d, fun f g h ↦ ?_⟩
  obtain ⟨X, M, A, hX, hM, hA, haX, hhX, hpair, hcover⟩ := raw f g h
  obtain ⟨k, hk⟩ := local_catalogue hM hA hpair hcover
  obtain ⟨t, ht⟩ := exists_outside code k hX
  obtain ⟨a, ha, hfa, htest⟩ := hk _ ht
  refine ⟨a, code (k, t), fun he ↦ ht (he ▸ haX ha), hfa, fun hh ↦ ht (hhX a ha hh), ?_⟩
  intro c hc
  refine Iff.trans ?_ (htest c hc)
  constructor
  · rintro ⟨k', t', he, hv⟩
    simpa only [show k' = k from congrArg Prod.fst (code.injective he)] using hv
  · exact fun hv ↦ ⟨k, t, rfl, hv⟩

/-- A single transformer meets every countable colouring and finite set of constraints. -/
theorem exists_diagonal :
    ∃ (d : Set Index → Set Index), ∀ (f : Index → ℕ) (g : Index → Finset (Set Index))
      (h : Index → Finset Index), ∃ a b, a ≠ b ∧ f a = f b ∧ b ∉ h a ∧
      ∀ c ∈ g a, (b ∈ d c ↔ a ∈ c) :=
  exists_diagonal_of_rawCatalogue exists_rawCatalogue

end TopologyByExample.Balogh

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.ContinuumArcs
section _Consolidated_003

/-!
# Continua injected into the real line

A compact nondegenerate connected space admitting a continuous injection into
the real line is homeomorphic to the closed unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample

/-- A nondegenerate continuum continuously injected into the line is an arc. -/
theorem exists_homeomorph_unitInterval_of_injective_real
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]
    {f : X → ℝ} (hf : Continuous f) (hinj : Function.Injective f) :
    Nonempty (X ≃ₜ unitInterval) := by
  have hc : IsCompact (range f) := isCompact_range hf
  have hconn : IsConnected (range f) := isConnected_range hf
  have heq := eq_Icc_of_connected_compact hconn hc
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have hfx : f x ∈ Icc (sInf (range f)) (sSup (range f)) :=
    heq ▸ mem_range_self x
  have hfy : f y ∈ Icc (sInf (range f)) (sSup (range f)) :=
    heq ▸ mem_range_self y
  have hlt : sInf (range f) < sSup (range f) := by
    apply lt_of_le_of_ne (hfx.1.trans hfx.2)
    intro he
    apply hxy
    apply hinj
    exact (le_antisymm (hfx.2.trans he.ge) hfx.1).trans
      (le_antisymm (hfy.2.trans he.ge) hfy.1).symm
  let e : X ≃ range f := Equiv.ofBijective (fun x ↦ ⟨f x, mem_range_self x⟩)
    ⟨fun _ _ h ↦ hinj (congrArg Subtype.val h), by
      rintro ⟨_, x, rfl⟩
      exact ⟨x, rfl⟩⟩
  have he : Continuous e := hf.subtype_mk _
  exact ⟨he.homeoOfEquivCompactToT2 |>.trans
    ((Homeomorph.setCongr heq).trans (iccHomeoI _ _ hlt))⟩

end TopologyByExample

end
end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CountableOrderAtTop
section _Consolidated_004

/-!
# The filter of final segments of a countable linear order is not an ultrafilter

In a countable nonempty linear order without a largest element, some set and its complement both
fail to contain a final segment.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample

/-- In a countable nonempty linear order without a largest element, some set and its complement
both fail to contain a final segment: take the union of the intervals `[v (2 n), v (2 n + 1))`
along a strictly increasing cofinal sequence `v`. -/
theorem not_ultra_atTop {S : Type*} [LinearOrder S] [Countable S] [Nonempty S] [NoMaxOrder S] :
    ∃ B : Set S, B ∉ (atTop : Filter S) ∧ Bᶜ ∉ (atTop : Filter S) := by
  obtain ⟨u, hu⟩ := exists_seq_tendsto (atTop : Filter S)
  obtain ⟨φ, hφ, hv⟩ := strictMono_subseq_of_tendsto_atTop hu
  set v := u ∘ φ
  have hvt : Tendsto v atTop atTop := hu.comp hφ.tendsto_atTop
  set B : Set S := ⋃ n, Ico (v (2 * n)) (v (2 * n + 1))
  have hev (n : ℕ) : v (2 * n) ∈ B := mem_iUnion.2 ⟨n, le_rfl, hv (by omega)⟩
  have hodd (n : ℕ) : v (2 * n + 1) ∉ B := by
    intro h
    obtain ⟨m, h1, h2⟩ := mem_iUnion.1 h
    have h3 : 2 * m ≤ 2 * n + 1 := hv.le_iff_le.1 h1
    have h4 : 2 * n + 1 < 2 * m + 1 := hv.lt_iff_lt.1 h2
    omega
  refine ⟨B, fun hB ↦ ?_, fun hB ↦ ?_⟩
  · obtain ⟨a, ha⟩ := mem_atTop_sets.1 hB
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hvt.eventually (eventually_ge_atTop a))
    exact hodd N (ha _ (hN _ (by omega)))
  · obtain ⟨a, ha⟩ := mem_atTop_sets.1 hB
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hvt.eventually (eventually_ge_atTop a))
    exact ha _ (hN _ (by omega)) (hev N)

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CountableShrinkingRefinement
section _Consolidated_005

/-!
# A countable refinement on a clopen piece

A countable open cover whose closures refine prescribed open sets gives a
locally finite refinement on a clopen subset. Removing the preceding closures
provides local finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample

/-- A countable shrinking cover gives a locally finite refinement on a clopen set. -/
theorem clopen_countable_shrinking_refinement {X : Type*} [TopologicalSpace X]
    {C : Set X} (hC : IsClopen C) (A B : ℕ → Set X)
    (hA : ∀ n, IsOpen (A n)) (hB : ∀ n, IsOpen (B n))
    (hAB : ∀ n, closure (A n) ⊆ B n) (hcover : C ⊆ ⋃ n, A n) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (⋃ n, V n = C) ∧
      LocallyFinite V ∧ ∀ n, V n ⊆ C ∩ B n := by
  classical
  let V : ℕ → Set X := fun n ↦ C ∩ (B n \ ⋃ k : Fin n, closure (A k))
  have hV : ∀ n, IsOpen (V n) := fun n ↦ hC.isOpen.inter
    ((hB n).sdiff (isClosed_iUnion_of_finite fun _ ↦ isClosed_closure))
  have hVC : ∀ n, V n ⊆ C ∩ B n := fun _ _ hx ↦ ⟨hx.1, hx.2.1⟩
  have hcov : ⋃ n, V n = C := by
    apply Subset.antisymm
    · exact iUnion_subset fun n ↦ (hVC n).trans inter_subset_left
    · intro x hx
      obtain ⟨m, hm⟩ := mem_iUnion.mp (hcover hx)
      have hex : ∃ n, x ∈ closure (A n) := ⟨m, subset_closure hm⟩
      let n := Nat.find hex
      refine mem_iUnion.mpr ⟨n, hx, hAB n (Nat.find_spec hex), ?_⟩
      rintro hprev
      obtain ⟨k, hk⟩ := mem_iUnion.mp hprev
      exact Nat.find_min hex k.isLt hk
  refine ⟨V, hV, hcov, ?_, hVC⟩
  intro x
  by_cases hx : x ∈ C
  · obtain ⟨m, hm⟩ := mem_iUnion.mp (hcover hx)
    refine ⟨A m, (hA m).mem_nhds hm, (finite_Iic m).subset ?_⟩
    rintro n ⟨y, hyV, hyA⟩
    change n ≤ m
    by_contra hn
    exact hyV.2.2 (mem_iUnion.mpr ⟨⟨m, Nat.lt_of_not_ge hn⟩, subset_closure hyA⟩)
  · refine ⟨Cᶜ, hC.isClosed.isOpen_compl.mem_nhds hx, (finite_empty).subset ?_⟩
    rintro n ⟨y, hyV, hyC⟩
    exact (hyC hyV.1).elim

/-- Refinements on pairwise disjoint clopen pieces combine into a locally finite family. -/
theorem locallyFinite_of_disjoint_pieces {X ι : Type*} [TopologicalSpace X]
    (C : ι → Set X) (hC : ∀ a, IsOpen (C a)) (hcover : ⋃ a, C a = univ)
    (hd : Pairwise fun a b ↦ Disjoint (C a) (C b)) (V : ι → ℕ → Set X)
    (hV : ∀ a, LocallyFinite (V a)) (hVC : ∀ a n, V a n ⊆ C a) :
    LocallyFinite (fun p : ι × ℕ ↦ V p.1 p.2) := by
  intro x
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ x)
  obtain ⟨T, hT, hf⟩ := hV a x
  refine ⟨C a ∩ T, Filter.inter_mem ((hC a).mem_nhds ha) hT,
    (hf.image (fun n ↦ (a, n))).subset ?_⟩
  rintro ⟨b, n⟩ ⟨y, hyV, hyC, hyT⟩
  have hba : b = a := by
    by_contra hne
    exact disjoint_left.mp (hd hne) (hVC b n hyV) hyC
  subst b
  exact ⟨n, ⟨y, hyV, hyT⟩, rfl⟩

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.ExtremallyDisconnectedLocallyConnected
section _Consolidated_006

/-!
# Sequentially compact extremally disconnected spaces are locally connected

In an extremally disconnected space disjoint open sets have disjoint closures. In a sequentially
compact such space there is no strictly decreasing sequence `C₀ ⊋ C₁ ⊋ ⋯` of clopen sets: pick
`xₙ ∈ Cₙ \ Cₙ₊₁`, take a convergent subsequence, and separate the even-indexed and odd-indexed
differences `Cₙ \ Cₙ₊₁` into two disjoint open sets whose closures both contain the limit.
Hence every point `x` lies in a smallest clopen set `M`. Any two nonempty open subsets of `M`
meet, since otherwise the closure of one of them would be a clopen set whose removal from `M`
leaves a smaller clopen set containing `x`. So `U ∩ M` is a connected open neighbourhood of `x`
inside any open `U ∋ x`. No separation axiom is used.

Main result: `TopologyByExample.locallyConnectedSpace_of_extremallyDisconnected_seqCompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a sequentially compact extremally disconnected space, there is no strictly decreasing
sequence of clopen sets. -/
theorem false_of_strictAnti_isClopen [ExtremallyDisconnected X] [SeqCompactSpace X]
    (C : ℕ → Set X) (hC : ∀ n, IsClopen (C n)) (hsub : ∀ n, C (n + 1) ⊆ C n)
    (hne : ∀ n, (C n \ C (n + 1)).Nonempty) : False := by
  choose u hu using hne
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq u
  let D : ℕ → Set X := fun n ↦ C n \ C (n + 1)
  have hDo : ∀ n, IsOpen (D n) := fun n ↦ (hC n).isOpen.sdiff (hC (n + 1)).isClosed
  have hanti : Antitone C := antitone_nat_of_succ_le hsub
  have hdisj : ∀ n m, n < m → Disjoint (D n) (D m) := fun n m h ↦
    disjoint_left.2 fun z hz hz' ↦ hz.2 (hanti (Nat.succ_le_of_lt h) hz'.1)
  have hEO : Disjoint (⋃ k, D (φ (2 * k))) (⋃ k, D (φ (2 * k + 1))) := by
    refine disjoint_iUnion_left.2 fun k ↦ disjoint_iUnion_right.2 fun j ↦ ?_
    have hne : φ (2 * k) ≠ φ (2 * j + 1) := fun h ↦ by have := hφ.injective h; omega
    rcases lt_or_gt_of_ne hne with h | h
    · exact hdisj _ _ h
    · exact (hdisj _ _ h).symm
  have h2 : Tendsto (fun k : ℕ ↦ 2 * k) atTop atTop :=
    tendsto_atTop_mono (fun k ↦ by simp only [id]; omega) tendsto_id
  have h2' : Tendsto (fun k : ℕ ↦ 2 * k + 1) atTop atTop :=
    tendsto_atTop_mono (fun k ↦ by simp only [id]; omega) tendsto_id
  have hyE : y ∈ closure (⋃ k, D (φ (2 * k))) :=
    mem_closure_of_tendsto (hy.comp h2) (Eventually.of_forall fun k ↦ mem_iUnion.2 ⟨k, hu _⟩)
  have hyO : y ∈ closure (⋃ k, D (φ (2 * k + 1))) :=
    mem_closure_of_tendsto (hy.comp h2') (Eventually.of_forall fun k ↦ mem_iUnion.2 ⟨k, hu _⟩)
  exact disjoint_left.1 (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hEO
    (isOpen_iUnion fun _ ↦ hDo _) (isOpen_iUnion fun _ ↦ hDo _)) hyE hyO

/-- In a sequentially compact extremally disconnected space, every point lies in a smallest
clopen set. -/
theorem exists_minimal_isClopen [ExtremallyDisconnected X] [SeqCompactSpace X] (x : X) :
    ∃ M : Set X, IsClopen M ∧ x ∈ M ∧ ∀ D : Set X, IsClopen D → x ∈ D → M ⊆ D := by
  by_contra h
  push Not at h
  let S := {M : Set X // IsClopen M ∧ x ∈ M}
  have step : ∀ M : S, ∃ N : S, N.val ⊆ M.val ∧ (M.val \ N.val).Nonempty := by
    intro M
    obtain ⟨D, hD, hxD, hMD⟩ := h M.val M.property.1 M.property.2
    refine ⟨⟨M.val ∩ D, M.property.1.inter hD, M.property.2, hxD⟩, inter_subset_left, ?_⟩
    obtain ⟨z, hzM, hzD⟩ := not_subset.1 hMD
    exact ⟨z, hzM, fun hz ↦ hzD hz.2⟩
  choose g hg₁ hg₂ using step
  let seq : ℕ → S := fun n ↦ g^[n] ⟨univ, isClopen_univ, mem_univ x⟩
  refine false_of_strictAnti_isClopen (fun n ↦ (seq n).val) (fun n ↦ (seq n).property.1)
    (fun n ↦ ?_) (fun n ↦ ?_)
  · simp only [seq, Function.iterate_succ_apply']
    exact hg₁ _
  · simp only [seq, Function.iterate_succ_apply']
    exact hg₂ _

/-- A sequentially compact extremally disconnected space is locally connected. -/
theorem locallyConnectedSpace_of_extremallyDisconnected_seqCompact [ExtremallyDisconnected X]
    [SeqCompactSpace X] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x N hN
  obtain ⟨U, hUN, hUo, hxU⟩ := mem_nhds_iff.1 hN
  obtain ⟨M, hM, hxM, hmin⟩ := exists_minimal_isClopen x
  have hcl : ∀ Z : Set X, IsOpen Z → IsClopen (closure Z) := fun Z hZ ↦
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure Z hZ⟩
  have hyper : ∀ V W : Set X, IsOpen V → IsOpen W → V ⊆ M → W ⊆ M → V.Nonempty →
      W.Nonempty → (V ∩ W).Nonempty := by
    intro V W hV hW hVM hWM ⟨v, hv⟩ ⟨w, hw⟩
    by_contra hVW
    rw [not_nonempty_iff_eq_empty] at hVW
    have hdisj : Disjoint (closure V) (closure W) :=
      ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
        (disjoint_iff_inter_eq_empty.2 hVW) hV hW
    by_cases hxV : x ∈ closure V
    · have hxW : x ∉ closure W := fun h ↦ disjoint_left.1 hdisj hxV h
      exact (hmin _ (hM.diff (hcl W hW)) ⟨hxM, hxW⟩ (hWM hw)).2 (subset_closure hw)
    · exact (hmin _ (hM.diff (hcl V hV)) ⟨hxM, hxV⟩ (hVM hv)).2 (subset_closure hv)
  have hUMo : IsOpen (U ∩ M) := hUo.inter hM.isOpen
  refine ⟨U ∩ M, inter_subset_left.trans hUN, hUMo, ⟨hxU, hxM⟩, ⟨x, hxU, hxM⟩, ?_⟩
  intro P Q hP hQ _ hUP hUQ
  obtain ⟨z, ⟨hz, hzP⟩, -, hzQ⟩ := hyper _ _ (hUMo.inter hP) (hUMo.inter hQ)
    (fun z hz ↦ hz.1.2) (fun z hz ↦ hz.1.2) hUP hUQ
  exact ⟨z, hz, hzP, hzQ⟩

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.FiniteSupportKernel
section _Consolidated_007

/-!
# A finite-support kernel lemma

An uncountable family of finite supports has a finite kernel from which petals
can be chosen outside any prescribed countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

/-- A bounded-size uncountable family has a kernel whose petals avoid any countable set. -/
theorem finiteSupportKernel_bounded {ι α : Type*} (A : Set ι) (hA : ¬A.Countable)
    (f : ι → Finset α) (n : ℕ) (hn : ∀ i ∈ A, (f i).card ≤ n) :
    ∃ r : Finset α, ∀ (B : Set ι), B.Countable → ∀ (C : Set α), C.Countable →
      ∃ i ∈ A, i ∉ B ∧ r ⊆ f i ∧ ∀ x ∈ f i, x ∈ C → x ∈ r := by
  classical
  induction n generalizing A f with
  | zero =>
      refine ⟨∅, fun B hB C _ ↦ ?_⟩
      obtain ⟨i, hi, hiB⟩ : ∃ i ∈ A, i ∉ B := by
        by_contra! h
        exact hA (hB.mono h)
      have he : f i = ∅ := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero (hn i hi))
      exact ⟨i, hi, hiB, Finset.empty_subset _, by simp [he]⟩
  | succ n ih =>
      by_cases hex : ∃ a : α, ¬{i ∈ A | a ∈ f i}.Countable
      · obtain ⟨a, ha⟩ := hex
        obtain ⟨r, hr⟩ := ih {i ∈ A | a ∈ f i} ha (fun i ↦ (f i).erase a) (by
          intro i hi
          have he := Finset.card_erase_add_one hi.2
          have hb := hn i hi.1
          omega)
        refine ⟨insert a r, fun B hB C hC ↦ ?_⟩
        obtain ⟨i, hi, hiB, hri, hCi⟩ := hr B hB C hC
        refine ⟨i, hi.1, hiB, ?_, ?_⟩
        · exact Finset.insert_subset hi.2 (hri.trans (Finset.erase_subset _ _))
        · intro x hx hxC
          by_cases hxa : x = a
          · simp only [hxa, Finset.mem_insert, true_or]
          · exact Finset.mem_insert_of_mem (hCi x (Finset.mem_erase.mpr ⟨hxa, hx⟩) hxC)
      · push Not at hex
        refine ⟨∅, fun B hB C hC ↦ ?_⟩
        have hbad : (B ∪ ⋃ a ∈ C, {i ∈ A | a ∈ f i}).Countable :=
          hB.union (hC.biUnion fun a _ ↦ hex a)
        obtain ⟨i, hi, hiB⟩ : ∃ i ∈ A, i ∉ B ∪ ⋃ a ∈ C, {i ∈ A | a ∈ f i} := by
          by_contra! h
          exact hA (hbad.mono h)
        refine ⟨i, hi, fun hb ↦ hiB (Or.inl hb), Finset.empty_subset _, ?_⟩
        intro x hx hxC
        exact (hiB (Or.inr (mem_iUnion.mpr ⟨x, mem_iUnion.mpr ⟨hxC, hi, hx⟩⟩))).elim

/-- Every uncountable family of finite supports has a countably avoidable kernel. -/
theorem finiteSupportKernel {ι α : Type*} (A : Set ι) (hA : ¬A.Countable)
    (f : ι → Finset α) :
    ∃ r : Finset α, ∀ (B : Set ι), B.Countable → ∀ (C : Set α), C.Countable →
      ∃ i ∈ A, i ∉ B ∧ r ⊆ f i ∧ ∀ x ∈ f i, x ∈ C → x ∈ r := by
  classical
  have hex : ∃ n, ¬{i ∈ A | (f i).card ≤ n}.Countable := by
    by_contra! h
    apply hA
    have he : A = ⋃ n : ℕ, {i ∈ A | (f i).card ≤ n} := by
      ext i
      simp only [mem_iUnion, mem_ofPred_eq]
      exact ⟨fun hi ↦ ⟨(f i).card, hi, le_rfl⟩, fun ⟨_, hi, _⟩ ↦ hi⟩
    rw [he]
    exact countable_iUnion h
  obtain ⟨n, hn⟩ := hex
  obtain ⟨r, hr⟩ := finiteSupportKernel_bounded _ hn f n (fun _ hi ↦ hi.2)
  exact ⟨r, fun B hB C hC ↦ by
    obtain ⟨i, hi, h⟩ := hr B hB C hC
    exact ⟨i, hi.1, h⟩⟩

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.HajnalFreeSet
section _Consolidated_008

/-!
# Hajnal’s free-set argument at countable cofinality

A maximal partial coloring produces regular free sets. A common column in countably
many such sets supplies a free set at their singular limit. The common-column
argument also works for well-ordered families of at most κ rows.
The extension was written by Codex under the direction of David R. MacIver.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Function
namespace TopologyByExample.Hajnal

private theorem exists_outside.{u} {X : Type u} {s : Set X} (h : #s < #X) :
    ∃ x, x ∉ s := by
  by_contra! hall
  have : s = Set.univ := Set.eq_univ_of_forall hall
  simp only [this, mk_univ, lt_self_iff_false] at h

/-- Allow a palette equal in size to the bound if each individual
forbidden set is strictly smaller than the palette. -/
theorem large_partial_coloring_of_bounds.{u} {X I : Type u} [Nonempty I]
    (F : X → Set X) (κ : Cardinal)
    (hκ : ℵ₀ ≤ κ) (hX : κ < #X) (hF : ∀ x, #(F x) ≤ κ) (hI : ∀ x, #(F x) < #I) :
    ∃ (D : Set X) (c : D → I), #D = #X ∧
      ∀ x y : D, x ≠ y → c x = c y → y.val ∉ F x.val := by
  classical
  let R (p q : X × I) := p.1 ≠ q.1 ∧ (p.2 = q.2 → q.1 ∉ F p.1)
  obtain ⟨s,hs⟩ := zorn_subset {s : Set (X × I) | s.Pairwise R} fun t ht hd =>
    ⟨⋃₀ t,(pairwise_sUnion hd.directedOn).2 ht,fun _ hu => subset_sUnion_of_mem hu⟩
  let D := Prod.fst '' s
  have pick (d : D) : ∃ i : I, (d.val,i) ∈ s := by
    obtain ⟨⟨a,i⟩,hs',e⟩ := d.property
    exact ⟨i, e ▸ hs'⟩
  choose c hc using pick
  have unique {x : D} {i : I} (hp : (x.val,i) ∈ s) : c x = i := by
    by_contra h
    exact (hs.1 (hc x) hp (fun he => h (congrArg Prod.snd he))).1 rfl
  refine ⟨D,c,le_antisymm (mk_set_le _) ?_,?_⟩
  · by_contra! h
    let L := ⋃ y ∈ D, F y
    have hL : #L < #X := (mk_biUnion_le F D).trans_lt
      ((mul_le_mul (le_refl (#D)) (ciSup_le' (fun y : D => hF y.val)) zero_le zero_le).trans_lt
        (mul_lt_of_lt (hκ.trans hX.le) h hX))
    obtain ⟨x,hx⟩ := exists_outside ((mk_union_le D L).trans_lt
      (add_lt_of_lt (hκ.trans hX.le) h hL))
    let c' (y : X) := if hy : y ∈ D then c ⟨y,hy⟩ else Classical.choice ‹Nonempty I›
    obtain ⟨i,hi⟩ := exists_outside (show #(c' '' F x) < #I from
        mk_image_le.trans_lt (hI x))
    have hxD : x ∉ D := fun hh => hx (Or.inl hh)
    have good : (insert (x,i) s).Pairwise R := by
      rintro p (rfl|hp) q (rfl|hq) hne
      · exact (hne rfl).elim
      · have hqD : q.1 ∈ D := mem_image_of_mem _ hq
        refine ⟨fun he => hxD ((show x = q.1 from he) ▸ hqD),?_⟩
        intro he hy
        apply hi
        refine ⟨q.1,hy,?_⟩
        simpa [c',hqD] using (unique (x := ⟨q.1,hqD⟩) hq).trans he.symm
      · have hpD : p.1 ∈ D := mem_image_of_mem _ hp
        exact ⟨fun he => hxD ((show x = p.1 from he.symm) ▸ hpD),
            fun _ hy => hx (Or.inr (mem_iUnion₂.mpr ⟨p.1,hpD,hy⟩))⟩
      · exact hs.1 hp hq hne
    have hxs : (x,i) ∈ s := hs.2 good (subset_insert ..) (mem_insert ..)
    exact hxD (mem_image_of_mem _ hxs)
  · intro x y hne
    exact (hs.1 (hc x) (hc y) (fun he => hne (Subtype.ext (congrArg Prod.fst he)))).2

/-- A partial proper coloring of full cardinality, using any palette larger than
each point's set of forbidden neighbors. -/
theorem large_partial_coloring.{u} {X I : Type u} [Nonempty I]
    (F : X → Set X) (κ : Cardinal)
    (hκ : ℵ₀ ≤ κ) (hI : κ < #I) (hX : κ < #X) (hF : ∀ x, #(F x) ≤ κ) :
    ∃ (D : Set X) (c : D → I), #D = #X ∧
      ∀ x y : D, x ≠ y → c x = c y → y.val ∉ F x.val :=
  large_partial_coloring_of_bounds F κ hκ hX hF fun x => (hF x).trans_lt hI

/-- A regular cardinal above the palette size can be realized as the size
of a free set even if the whole ambient space has singular cardinality. -/
theorem regular_free_subset.{u} {X I : Type u} [Nonempty I]
    (F : X → Set X) (κ ρ : Cardinal)
    (hκ : ℵ₀ ≤ κ) (hI : κ < #I) (hρ : #I < ρ) (hr : ρ.IsRegular)
    (hX : ρ ≤ #X) (hF : ∀ x, #(F x) ≤ κ) :
    ∃ B : Set X, #B = ρ ∧ B.Pairwise (fun x y => y ∉ F x) := by
  classical
  obtain ⟨D,c,hD,hc⟩ := large_partial_coloring (I := I) F κ hκ hI (hI.trans (hρ.trans_le hX)) hF
  obtain ⟨i,hi⟩ := infinite_pigeonhole_card c ρ (hX.trans_eq hD.symm) hr.aleph0_le
    (by rwa [hr.cof_ord])
  obtain ⟨u,hu⟩ := le_mk_iff_exists_set.mp hi
  let f (a : u) : X := a.val.val.val
  have hf : Injective f := fun _ _ e => Subtype.ext (Subtype.ext (Subtype.ext e))
  refine ⟨range f,(mk_range_eq f hf).trans ?_,?_⟩
  · exact hu
  · rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩ hne
    exact hc a.val.val b.val.val (fun he => hne (congrArg Subtype.val he))
      (a.val.property.trans b.val.property.symm)

private theorem bound_small_colors.{u} {I : Type u} [LinearOrder I] {s : Set I}
    (hs : #s < Order.cof I) : ∃ i : I, ∀ j ∈ s, j < i :=
  not_isCofinal_iff.mp (fun h => hs.not_ge (Order.cof_le h))

/-- Delete all earlier rows and all their outgoing neighbors, so that later
choices can only create edges pointing backwards. -/
theorem separated_rows {X : Type} (F : X → Set X) (κ : Cardinal) (hF : ∀ x, #(F x) ≤ κ)
    (r : ℕ → Cardinal) (hr : StrictMono r) (hκ : ∀ n, κ ≤ r n) (hω : ℵ₀ ≤ κ)
    (B : ℕ → Set X) (hB : ∀ n, #(B n) = r n) :
    ∃ G : ℕ → Set X, (∀ n, G n ⊆ B n) ∧ (∀ n, #(G n) = r n) ∧
      ∀ m n, m < n → ∀ x ∈ G m, ∀ y ∈ G n, y ≠ x ∧ y ∉ F x := by
  classical
  let T (i : ℕ) := B i ∪ ⋃ x ∈ B i, F x
  have hT (i : ℕ) : #(T i) ≤ r i := by
    have hbig := hω.trans (hκ i)
    calc
      _ ≤ _ := mk_union_le ..
      _ ≤ r i + (r i * r i) := add_le_add (hB i).le ((mk_biUnion_le _ _).trans
        (mul_le_mul (hB i).le (ciSup_le' fun x : B i => (hF x.val).trans (hκ i)) zero_le zero_le))
      _ = _ := by rw [mul_eq_self hbig,add_eq_self hbig]
  let H : ℕ → Set X := Nat.rec ∅ fun i s => s ∪ T i
  have hH (n : ℕ) : #(↥(H n)) < r n := by
    induction n with
    | zero => simpa only [Nat.rec_zero, mk_eq_zero, H] using (aleph0_pos.trans_le (hω.trans (hκ 0)))
    | succ n ih =>
      exact (mk_union_le (H n) (T n)).trans_lt
        (add_lt_of_lt (hω.trans (hκ _)) (ih.trans (hr (Nat.lt_succ_self n)))
          ((hT n).trans_lt (hr (Nat.lt_succ_self n))))
  have hinc : Monotone H := monotone_nat_of_le_succ fun _ => subset_union_left
  refine ⟨fun n => B n \ H n,fun _ => sdiff_subset,fun n => ?_,?_⟩
  · rw [mk_sdiff_eq_left _ ((hH n).trans_eq (hB n).symm),hB]
    exact aleph0_le_mk_set.mp ((hω.trans (hκ n)).trans_eq (hB n).symm)
  · intro m n hmn x hx y hy
    have avoid : y ∉ T m := fun he => hy.2 ((hinc hmn) (show y ∈ H (m+1) from Or.inr he))
    exact ⟨fun he => avoid (Or.inl (he ▸ hx.1)),
        fun he => avoid (Or.inr (mem_iUnion₂.mpr ⟨x,hx.1,he⟩))⟩

private structure Row.{u} (X I : Type u) (B : Set X) (ρ : Cardinal.{u}) where
  cutoff : I
  point : I × ρ.out ↪ X
  mem : ∀ p, point p ∈ B
  color : X → I
  recover : ∀ p, color (point p) = p.1

private theorem next_row.{u} {X I J : Type u} [LinearOrder J] [LinearOrder I] [Nonempty I]
    (F : X → Set X)
    (κ : Cardinal) (hω : ℵ₀ ≤ κ) (hcof : κ < Order.cof I) (hF : ∀ x, #(F x) ≤ κ)
    (hJ : #J ≤ κ) {G : J → Set X} {r : J → Cardinal.{u}} (n : J)
    (hg : r n ≤ #(G n))
    (hreg : (r n).IsRegular) (hi : #I < r n)
    (old : ∀ j, j < n → Row X I (G j) (r j)) :
    ∃ a : Row X I (G n) (r n), ∀ p j (hj : j < n) y, y ∈ F (a.point p) →
      (old j hj).color y < a.cutoff := by
  classical
  let Bad (x : X) := ⋃ j : Iio n, (old j.val j.property).color '' F x
  have bound (x : X) : ∃ i : I, ∀ j ∈ Bad x, j < i := by
    apply bound_small_colors
    apply lt_of_le_of_lt _ hcof
    calc
      _ ≤ _ := mk_iUnion_le_sum_mk
      _ ≤ sum (fun _ : Iio n => κ) := sum_le_sum _ _ (fun _ => mk_image_le.trans (hF x))
      _ ≤ κ := by
        rw [sum_const']
        calc
          _ ≤ κ * κ := mul_le_mul ((mk_set_le _).trans hJ) le_rfl zero_le zero_le
          _ = _ := mul_eq_self hω
  choose cut hcut using bound
  obtain ⟨i,T,ht,hsize,htcut⟩ := infinite_pigeonhole_set (fun x : G n => cut x.val)
    (r n) hg hreg.aleph0_le (by rwa [hreg.cof_ord])
  have hmul : #(I × (r n).out) ≤ #T := by
    rw [mk_prod,mk_out,lift_id,lift_id]
    exact (mul_eq_right hreg.aleph0_le hi.le (mk_ne_zero I)).le.trans hsize
  obtain ⟨e⟩ := (le_def _ _).mp hmul
  let f := e.trans (Function.Embedding.subtype (· ∈ T))
  have : Nonempty (r n).out := nonempty_out (aleph0_pos.trans_le hreg.aleph0_le).ne'
  let c (x : X) := (invFun f x).1
  let a : Row X I (G n) (r n) := ⟨i,f,fun p => ht (e p).property,c,
    fun p => congrArg Prod.fst (leftInverse_invFun f.injective p)⟩
  refine ⟨a,?_⟩
  intro p j hj y hy
  have hb : (old j hj).color y ∈ Bad (a.point p) :=
    mem_iUnion.mpr ⟨⟨j,hj⟩,mem_image_of_mem _ hy⟩
  exact (hcut _ _ hb).trans_eq (htcut (e p).property)

/-- Choose the same column in all rows, above all their cutoffs. -/
theorem free_of_regular_rows_indexed.{u} {X I J : Type u} [LinearOrder I] [Nonempty I]
    [LinearOrder J] [WellFoundedLT J] (F : X → Set X)
    (κ : Cardinal) (hω : ℵ₀ ≤ κ) (hcof : κ < Order.cof I) (hF : ∀ x, #(F x) ≤ κ)
    (hJ : #J ≤ κ) (G : J → Set X) (r : J → Cardinal.{u})
    (hg : ∀ n, r n ≤ #(G n))
    (hreg : ∀ n, (r n).IsRegular) (hi : ∀ n, #I < r n)
    (hsep : ∀ m n, m < n → ∀ x ∈ G m, ∀ y ∈ G n, y ≠ x ∧ y ∉ F x)
    (hfree : ∀ n, (G n).Pairwise (fun x y => y ∉ F x)) :
    ∃ D : Set X, (∀ n, r n ≤ #D) ∧ D.Pairwise (fun x y => y ∉ F x) := by
  classical
  let R (n : J) := Row X I (G n) (r n)
  have next (n : J) (old : ∀ j, j < n → R j) :=
    next_row F κ hω hcof hF hJ n (hg n)
      (hreg n) (hi n) old
  let A (n : J) : R n := wellFounded_lt.fix (C := R) (fun n prev => (next n prev).choose) n
  have rule (n : J) : A n = (next n (fun j _ => A j)).choose :=
    WellFounded.fix_eq ..
  have step (n : J) (p) (j : J) (hj : j < n) (y : X) (hy : y ∈ F ((A n).point p)) :
      (A j).color y < (A n).cutoff := by
    have hh := (next n (fun j _ => A j)).choose_spec
    rw [← rule n] at hh
    exact hh p j hj y hy
  obtain ⟨i,hcut⟩ := bound_small_colors (I := I) (s := range (fun n => (A n).cutoff))
    (mk_range_le.trans_lt (hJ.trans_lt hcof))
  let pts (n : J) (p : (r n).out) := (A n).point (i,p)
  have hp (n p) : pts n p ∈ G n := (A n).mem _
  have back (m n : J) (hmn : m < n) (p : (r m).out) (q : (r n).out) :
      pts m p ∉ F (pts n q) := by
    intro he
    have hl := step n (i,q) m hmn (pts m p) he
    rw [show (A m).color (pts m p) = i from (A m).recover _] at hl
    exact hl.not_gt (hcut _ (mem_range_self n))
  refine ⟨⋃ n,range (pts n),?_,?_⟩
  · intro n
    have inj : Injective (pts n) := fun _ _ h => congrArg Prod.snd ((A n).point.injective h)
    calc
      r n = #(range (pts n)) := by rw [mk_range_eq _ inj,mk_out]
      _ ≤ _ := mk_le_mk_of_subset (subset_iUnion (fun k => range (pts k)) n)
  · intro x hx y hy hne
    obtain ⟨m,p,rfl⟩ := mem_iUnion.mp hx
    obtain ⟨n,q,rfl⟩ := mem_iUnion.mp hy
    rcases lt_trichotomy m n with h|rfl|h
    · exact (hsep m n h _ (hp ..) _ (hp ..)).2
    · exact hfree _ (hp ..) (hp ..) hne
    · exact back n m h q p

/-- Choose the same column in all rows, above their countably many cutoffs. -/
theorem free_of_regular_rows {X I : Type} [LinearOrder I] [Nonempty I] (F : X → Set X)
    (κ : Cardinal) (hω : ℵ₀ ≤ κ) (hcof : κ < Order.cof I) (hF : ∀ x, #(F x) ≤ κ)
    (G : ℕ → Set X) (r : ℕ → Cardinal.{0}) (hg : ∀ n, r n ≤ #(G n))
    (hreg : ∀ n, (r n).IsRegular) (hi : ∀ n, #I < r n)
    (hsep : ∀ m n, m < n → ∀ x ∈ G m, ∀ y ∈ G n, y ≠ x ∧ y ∉ F x)
    (hfree : ∀ n, (G n).Pairwise (fun x y => y ∉ F x)) :
    ∃ D : Set X, (∀ n, r n ≤ #D) ∧ D.Pairwise (fun x y => y ∉ F x) :=
  free_of_regular_rows_indexed F κ hω hcof hF (mk_nat.le.trans hω)
    G r hg hreg hi hsep hfree

/-- Hajnal's free-set theorem in the countable-cofinality case of Juhász's
discrete-set argument. Each point forbids at most κ neighbors. -/
theorem countable_cofinal_free_set (X : Type) (F : X → Set X) (κ : Cardinal.{0})
    (hω : ℵ₀ ≤ κ) (hF : ∀ x, #(F x) ≤ κ) (r : ℕ → Cardinal.{0}) (hr : StrictMono r)
    (reg : ∀ n, (r n).IsRegular) (bounds : ∀ n, κ < r n ∧ r n < #X)
    (sup_eq : (⨆ n, r n) = #X) :
    ∃ D : Set X, #D = #X ∧ ∀ x ∈ D, ∀ y ∈ D, x ≠ y → y ∉ F x := by
  classical
  let I := (Order.succ κ).ord.ToType
  have hI : #I = Order.succ κ := by simp only [mk_toType, card_ord, I]
  have hκI : κ < #I := (Order.lt_succ κ).trans_eq hI.symm
  have : Nonempty I := (mk_ne_zero_iff).mp (aleph0_pos.trans (hω.trans_lt hκI)).ne'
  have hcof : κ < Order.cof I := by
    change κ < Order.cof (Order.succ κ).ord.ToType
    rw [Ordinal.cof_toType,(isRegular_succ hω).cof_ord]
    exact Order.lt_succ _
  let s n := r (n+1)
  have hs (n) : #I < s n := hI.trans_lt
      ((Order.succ_le_of_lt (bounds n).1).trans_lt (hr (Nat.lt_succ_self n)))
  choose B hB hfree using fun n => regular_free_subset (I := I) F κ (s n) hω hκI (hs n)
    (reg (n+1)) (bounds (n+1)).2.le hF
  obtain ⟨G,hGB,hG,hsep⟩ := separated_rows F κ hF s (fun _ _ hij => hr (Nat.succ_lt_succ hij))
    (fun n => (bounds (n+1)).1.le) hω B hB
  obtain ⟨D,hD,hd⟩ := free_of_regular_rows (I := I) F κ hω hcof hF G s (fun n => (hG n).ge)
    (fun n => reg (n+1)) hs hsep (fun n => (hfree n).mono (hGB n))
  refine ⟨D,le_antisymm (mk_set_le _) ?_,fun _ hx _ hy => hd hx hy⟩
  rw [← sup_eq]
  exact ciSup_le' fun n => (hr (Nat.lt_succ_self n)).le.trans (hD n)

end TopologyByExample.Hajnal

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.LexicographicSum
section _Consolidated_009

/-!
# Lexicographic sums of linear orders

Two order-theoretic facts about the lexicographic sum `α ⊕ₗ β` of linear orders (every element of
`α` below every element of `β`), used to build the long line from two copies of the long ray.

* If `α` is a conditionally complete linear order and `β` a conditionally complete linear order
  with a least element, every nonempty set of `α ⊕ₗ β` with an upper bound has a least upper bound:
  the least element of `β` fills the gap between the two parts.
* If `α` has no greatest element, every ray `[a, →)` of `α` and every ray `(←, b]` of `β` has a
  countable order-dense subset, then so does every closed interval of `α ⊕ₗ β`.

## Main statements

* `TopologyByExample.SumLex.exists_isLUB`: least upper bounds in `α ⊕ₗ β`.
* `TopologyByExample.SumLex.exists_countable_dense`: countable order-dense subsets of the closed
  intervals of `α ⊕ₗ β`.

## Tags

lexicographic sum, linear order, least upper bound, conditionally complete, countable dense set

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

namespace SumLex

variable {α β : Type*} [ConditionallyCompleteLinearOrder α] [ConditionallyCompleteLinearOrderBot β]

/-- In the lexicographic sum `α ⊕ₗ β` of a conditionally complete linear order and a conditionally
complete linear order with a least element, every nonempty set with an upper bound has a least upper
bound. -/
theorem exists_isLUB (s : Set (α ⊕ₗ β)) (hs : s.Nonempty) (hb : BddAbove s) :
    ∃ x, IsLUB s x := by
  open Sum.Lex in
  set A : Set α := {a | toLex (Sum.inl a) ∈ s}
  set B : Set β := {b | toLex (Sum.inr b) ∈ s}
  by_cases hB : B.Nonempty
  · -- the supremum of the right-hand part
    obtain ⟨u, hu⟩ := hb
    obtain ⟨b₀, hb₀⟩ := hB
    have hu' : ∃ c, u = toLex (Sum.inr c) := by
      obtain ⟨u | c, rfl⟩ := toLex.surjective u
      · exact absurd (hu hb₀) not_inr_le_inl
      · exact ⟨c, rfl⟩
    obtain ⟨c, rfl⟩ := hu'
    have hBb : BddAbove B := ⟨c, fun b hb ↦ inr_le_inr_iff.1 (hu hb)⟩
    refine ⟨toLex (Sum.inr (sSup B)), fun x hx ↦ ?_, fun v hv ↦ ?_⟩
    · obtain ⟨x | x, rfl⟩ := toLex.surjective x
      · exact inl_le_inr _ _
      · exact inr_le_inr_iff.2 (le_csSup hBb hx)
    · obtain ⟨v | v, rfl⟩ := toLex.surjective v
      · exact absurd (hv hb₀) not_inr_le_inl
      · exact inr_le_inr_iff.2 (csSup_le ⟨b₀, hb₀⟩ fun b hb ↦ inr_le_inr_iff.1 (hv hb))
  · have hA : A.Nonempty := by
      obtain ⟨x, hx⟩ := hs
      obtain ⟨x | x, rfl⟩ := toLex.surjective x
      · exact ⟨x, hx⟩
      · exact absurd ⟨x, hx⟩ hB
    have hsA (x) (hx : x ∈ s) : ∃ a ∈ A, x = toLex (Sum.inl a) := by
      obtain ⟨x | x, rfl⟩ := toLex.surjective x
      · exact ⟨x, hx, rfl⟩
      · exact absurd ⟨x, hx⟩ hB
    by_cases hAb : BddAbove A
    · refine ⟨toLex (Sum.inl (sSup A)), fun x hx ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨a, ha, rfl⟩ := hsA x hx
        exact inl_le_inl_iff.2 (le_csSup hAb ha)
      · obtain ⟨v | v, rfl⟩ := toLex.surjective v
        · exact inl_le_inl_iff.2 (csSup_le hA fun a ha ↦ inl_le_inl_iff.1 (hv ha))
        · exact inl_le_inr _ _
    · refine ⟨toLex (Sum.inr ⊥), fun x hx ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨a, -, rfl⟩ := hsA x hx
        exact inl_le_inr _ _
      · obtain ⟨v | v, rfl⟩ := toLex.surjective v
        · exact absurd ⟨v, fun a ha ↦ inl_le_inl_iff.1 (hv ha)⟩ hAb
        · exact inr_le_inr_iff.2 bot_le

end SumLex

namespace SumLex

open Sum.Lex

/-- In the lexicographic sum `α ⊕ₗ β` of two nonempty linear orders, the first without a greatest
element, if every ray `[a, →)` of `α` and every ray `(←, b]` of `β` has a countable order-dense
subset, then so does every closed interval of `α ⊕ₗ β`. -/
theorem exists_countable_dense {α β : Type*} [LinearOrder α] [LinearOrder β] [Nonempty α]
    [Nonempty β] [NoMaxOrder α]
    (hα : ∀ a : α, ∃ D : Set α, D.Countable ∧ ∀ x y, a ≤ x → x < y → ∃ d ∈ D, x < d ∧ d < y)
    (hβ : ∀ b : β, ∃ D : Set β, D.Countable ∧ ∀ x y, x < y → y ≤ b → ∃ d ∈ D, x < d ∧ d < y)
    (a b : α ⊕ₗ β) : ∃ D : Set (α ⊕ₗ β), D.Countable ∧
      ∀ x y, a ≤ x → x < y → y ≤ b → ∃ d ∈ D, x < d ∧ d < y := by
  obtain ⟨a₀, ha₀⟩ : ∃ a₀ : α, toLex (Sum.inl a₀) ≤ a := by
    obtain ⟨a | a, rfl⟩ := toLex.surjective a
    · exact ⟨a, le_rfl⟩
    · exact ⟨Classical.arbitrary α, inl_le_inr _ _⟩
  obtain ⟨b₀, hb₀⟩ : ∃ b₀ : β, b ≤ toLex (Sum.inr b₀) := by
    obtain ⟨b | b, rfl⟩ := toLex.surjective b
    · exact ⟨Classical.arbitrary β, inl_le_inr _ _⟩
    · exact ⟨b, le_rfl⟩
  obtain ⟨A, hAc, hA⟩ := hα a₀
  obtain ⟨B, hBc, hB⟩ := hβ b₀
  refine ⟨(fun d ↦ toLex (Sum.inl d)) '' A ∪ (fun d ↦ toLex (Sum.inr d)) '' B,
    (hAc.image _).union (hBc.image _), fun x y hx hxy hy ↦ ?_⟩
  have hx' := ha₀.trans hx
  have hy' := hy.trans hb₀
  obtain ⟨x | x, rfl⟩ := toLex.surjective x <;> obtain ⟨y | y, rfl⟩ := toLex.surjective y
  · obtain ⟨d, hd, h₁, h₂⟩ := hA x y (inl_le_inl_iff.1 hx') (inl_lt_inl_iff.1 hxy)
    exact ⟨_, .inl ⟨d, hd, rfl⟩, inl_lt_inl_iff.2 h₁, inl_lt_inl_iff.2 h₂⟩
  · obtain ⟨x', hx''⟩ := exists_gt x
    obtain ⟨d, hd, h₁, -⟩ := hA x x' (inl_le_inl_iff.1 hx') hx''
    exact ⟨_, .inl ⟨d, hd, rfl⟩, inl_lt_inl_iff.2 h₁, inl_lt_inr _ _⟩
  · exact absurd hxy not_inr_lt_inl
  · obtain ⟨d, hd, h₁, h₂⟩ := hB x y (inr_lt_inr_iff.1 hxy) (inr_le_inr_iff.1 hy')
    exact ⟨_, .inr ⟨d, hd, rfl⟩, inr_lt_inr_iff.2 h₁, inr_lt_inr_iff.2 h₂⟩

end SumLex

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.OrderTopologyZeroDimensional
section _Consolidated_010

/-!
# Totally disconnected linearly ordered spaces are zero-dimensional

Let `X` carry the order topology of a linear order. If `a ≤ w` and `[a, w]` is split by open sets
`u ∋ a` and `v ∋ w` that cover it and are disjoint on it, then the points `z ≥ a` such that
`[a, z] ⊄ u` or `z > w` form a clopen up-set containing `w` but not `a`. When `X` is totally
disconnected, every interval `[a, p]` with `a < p` is split in this way, so every point `p > a`
has a clopen neighbourhood inside `(a, →)`; dually below. Finite intersections of these give a
clopen base, so a totally disconnected linearly ordered space is zero-dimensional.

The declarations are in the namespace `TopologyByExample.OrderTopologyZeroDimensional`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OrderDual TopologicalSpace

namespace TopologyByExample.OrderTopologyZeroDimensional

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- A separation of `[a, w]` with `a` and `w` on different sides yields a clopen up-set
containing `w` but not `a`. -/
theorem exists_isClopen_isUpperSet {a w : X} {u v : Set X} (haw : a ≤ w) (hu : IsOpen u)
    (hv : IsOpen v) (hcov : Icc a w ⊆ u ∪ v) (hdisj : ∀ z ∈ Icc a w, z ∈ u → z ∉ v)
    (ha : a ∈ u) (hw : w ∈ v) :
    ∃ E : Set X, IsClopen E ∧ IsUpperSet E ∧ a ∉ E ∧ w ∈ E := by
  have hwu : w ∉ u := fun h ↦ hdisj w ⟨haw, le_rfl⟩ h hw
  let D : Set X := Iio a ∪ {z | a ≤ z ∧ z ≤ w ∧ Icc a z ⊆ u}
  have hDlow : ∀ ⦃y z⦄, z ≤ y → y ∈ D → z ∈ D := by
    rintro y z hzy (hy | ⟨hay, hyw, hyu⟩)
    · exact Or.inl (lt_of_le_of_lt hzy hy)
    · rcases lt_or_ge z a with h | h
      · exact Or.inl h
      · exact Or.inr ⟨h, hzy.trans hyw, (Icc_subset_Icc_right hzy).trans hyu⟩
  have hup : ∀ r, a ≤ r → r ∉ u → Ici r ⊆ Dᶜ := by
    rintro r har hru y hy (hya | ⟨-, -, hyu⟩)
    · exact absurd (har.trans hy) (not_le.2 hya)
    · exact hru (hyu ⟨har, hy⟩)
  have hDopen : IsOpen D := by
    refine isOpen_iff_mem_nhds.2 fun z hz ↦ ?_
    rcases hz with hz | ⟨haz, hzw, hzu⟩
    · exact mem_of_superset (isOpen_Iio.mem_nhds hz) fun y hy ↦ Or.inl hy
    · have hzu' : z ∈ u := hzu ⟨haz, le_rfl⟩
      have hzw' : z < w := lt_of_le_of_ne hzw fun h ↦ hwu (h ▸ hzu')
      obtain ⟨d, hzd, hd⟩ := exists_Ico_subset_of_mem_nhds (hu.mem_nhds hzu') ⟨w, hzw'⟩
      have hdw : d ≤ w := by
        by_contra h
        exact hwu (hd ⟨hzw'.le, not_le.1 h⟩)
      refine mem_of_superset (isOpen_Iio.mem_nhds hzd) fun y hy ↦ ?_
      rcases lt_or_ge y a with hya | hya
      · exact Or.inl hya
      · refine Or.inr ⟨hya, (le_of_lt hy).trans hdw, fun r hr ↦ ?_⟩
        rcases le_or_gt r z with hrz | hrz
        · exact hzu ⟨hr.1, hrz⟩
        · exact hd ⟨hrz.le, lt_of_le_of_lt hr.2 hy⟩
  have hEopen : IsOpen Dᶜ := by
    refine isOpen_iff_mem_nhds.2 fun z hz ↦ ?_
    have haz : a ≤ z := not_lt.1 fun h ↦ hz (Or.inl h)
    rcases lt_or_ge w z with hwz | hzw
    · refine mem_of_superset (isOpen_Ioi.mem_nhds hwz) ?_
      rintro y hy (hya | ⟨-, hyw, -⟩)
      · exact absurd (lt_of_le_of_lt (haw.trans hy.le) hya) (lt_irrefl _)
      · exact absurd hyw (not_le.2 hy)
    · have : ¬Icc a z ⊆ u := fun h ↦ hz (Or.inr ⟨haz, hzw, h⟩)
      obtain ⟨r, hr, hru⟩ := not_subset.1 this
      rcases lt_or_eq_of_le hr.2 with hrz | rfl
      · exact mem_of_superset (isOpen_Ioi.mem_nhds hrz)
          ((Ioi_subset_Ici_self).trans (hup r hr.1 hru))
      · have hrv : r ∈ v := (hcov ⟨hr.1, hzw⟩).resolve_left hru
        have har : a < r := lt_of_le_of_ne hr.1 fun h ↦ hru (h ▸ ha)
        obtain ⟨c, hcr, hc⟩ := exists_Ioc_subset_of_mem_nhds (hv.mem_nhds hrv) ⟨a, har⟩
        refine mem_of_superset (isOpen_Ioi.mem_nhds (max_lt hcr har)) fun y hy ↦ ?_
        rcases le_or_gt r y with hry | hyr
        · exact hup r hr.1 hru hry
        · have hy' : max c a < y := hy
          have hyv : y ∈ v := hc ⟨(le_max_left c a).trans_lt hy', hyr.le⟩
          have hyaw : y ∈ Icc a w := ⟨((le_max_right c a).trans_lt hy').le, hyr.le.trans hzw⟩
          have hyu : y ∉ u := fun h ↦ hdisj y hyaw h hyv
          exact hup y hyaw.1 hyu le_rfl
  refine ⟨Dᶜ, ⟨hDopen.isClosed_compl, hEopen⟩, fun y z hyz hy hz ↦ hy (hDlow hyz hz),
    fun h ↦ h (Or.inr ⟨le_rfl, haw, by simpa using ha⟩), hup w haw hwu le_rfl⟩

variable [TotallyDisconnectedSpace X]

/-- In a totally disconnected linearly ordered space, a point `p > a` has a clopen neighbourhood
inside `(a, →)`. -/
theorem exists_isClopen_subset_Ioi {a p : X} (hap : a < p) :
    ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ Ioi a := by
  have key : ∀ u v : Set X, IsOpen u → IsOpen v → Icc a p ⊆ u ∪ v → a ∈ u →
      (Icc a p ∩ v).Nonempty → Icc a p ∩ (u ∩ v) = ∅ →
      ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ Ioi a := by
    rintro u v hu hv hcov ha ⟨w, hw, hwv⟩ hdisj
    obtain ⟨E, hE, hEup, haE, hwE⟩ := exists_isClopen_isUpperSet hw.1 hu hv
      ((Icc_subset_Icc_right hw.2).trans hcov)
      (fun z hz hzu hzv ↦ (eq_empty_iff_forall_notMem.1 hdisj) z
        ⟨Icc_subset_Icc_right hw.2 hz, hzu, hzv⟩) ha hwv
    refine ⟨E, hE, hEup hw.2 hwE, fun z hz ↦ ?_⟩
    by_contra h
    exact haE (hEup (not_lt.1 h) hz)
  have hnc : ¬IsPreconnected (Icc a p) := fun h ↦ hap.ne
    (isTotallyDisconnected_of_totallyDisconnectedSpace (Icc a p) _ subset_rfl h
      (left_mem_Icc.2 hap.le) (right_mem_Icc.2 hap.le))
  by_contra hno
  apply hnc
  intro u v hu hv hcov hu' hv'
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  rcases hcov (left_mem_Icc.2 hap.le) with ha | ha
  · exact hno (key u v hu hv hcov ha hv' hempty)
  · exact hno (key v u hv hu (by rwa [union_comm]) ha hu' (by rwa [inter_comm v u]))

/-- In a totally disconnected linearly ordered space, a point `p < b` has a clopen neighbourhood
inside `(←, b)`. -/
theorem exists_isClopen_subset_Iio {b p : X} (hpb : p < b) :
    ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ Iio b := by
  have : TotallyDisconnectedSpace Xᵒᵈ := ‹TotallyDisconnectedSpace X›
  obtain ⟨C, hC, hpC, hCs⟩ :=
    exists_isClopen_subset_Ioi (X := Xᵒᵈ) (a := toDual b) (p := toDual p) (toDual_lt_toDual.2 hpb)
  exact ⟨toDual ⁻¹' C, hC.preimage continuous_toDual, hpC,
    fun z hz ↦ toDual_lt_toDual.1 (hCs hz)⟩

/-- A totally disconnected linearly ordered space is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hB := isTopologicalBasis_of_subbasis (OrderTopology.topology_eq_generate_intervals (α := X))
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun p U hpU hU ↦ ?_
  obtain ⟨_, ⟨F, ⟨hFfin, hFsub⟩, rfl⟩, hpF, hFU⟩ := hB.exists_subset_of_mem_open hpU hU
  have hC : ∀ s ∈ F, ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ s := by
    intro s hs
    obtain ⟨c, rfl | rfl⟩ := hFsub hs
    · exact exists_isClopen_subset_Ioi (mem_sInter.1 hpF _ hs)
    · exact exists_isClopen_subset_Iio (mem_sInter.1 hpF _ hs)
  choose! C hC using hC
  refine ⟨⋂ s ∈ F, C s, ⟨isClosed_biInter fun s hs ↦ (hC s hs).1.1,
    hFfin.isOpen_biInter fun s hs ↦ (hC s hs).1.2⟩, mem_iInter₂.2 fun s hs ↦ (hC s hs).2.1, ?_⟩
  exact (subset_sInter fun s hs ↦ (biInter_subset_of_mem hs).trans (hC s hs).2.2).trans hFU

end TopologyByExample.OrderTopologyZeroDimensional

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.PlaneChains
section _Consolidated_011

/-!
# Finite open chains and their nested limits

This is preliminary infrastructure for the crooked-chain construction of a
pseudo-arc. It does not assert that a sequence of crooked refinements exists.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.PseudoArcChains

variable {X : Type*} [TopologicalSpace X]

/-- A nonempty finite chain of open sets. Links need not be connected. -/
structure OpenChain (X : Type*) [TopologicalSpace X] where
  /-- The number of links. -/
  length : ℕ
  /-- A chain has at least one link. -/
  length_pos : 0 < length
  /-- The ordered links. -/
  link : Fin length → Set X
  /-- Each link is open. -/
  isOpen_link : ∀ i, IsOpen (link i)
  /-- Exactly equal or adjacent links meet. -/
  inter_nonempty : ∀ i j, (link i ∩ link j).Nonempty ↔
    i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1

/-- The union of a chain's links. -/
def OpenChain.support (C : OpenChain X) : Set X := ⋃ i, C.link i

/-- The union of a chain is open, without any connectedness assumption. -/
theorem OpenChain.isOpen_support (C : OpenChain X) : IsOpen C.support :=
  isOpen_iUnion C.isOpen_link

/-- Closure refinement requires every fine link's closure to fit in a coarse link. -/
def OpenChain.ClosureRefines (D C : OpenChain X) : Prop :=
  ∀ j, ∃ i, closure (D.link j) ⊆ C.link i

/-- Finiteness upgrades linkwise closure refinement to refinement of the whole union. -/
theorem OpenChain.ClosureRefines.closure_support_subset {D C : OpenChain X}
    (h : D.ClosureRefines C) : closure D.support ⊆ C.support := by
  rw [OpenChain.support, closure_iUnion_of_finite]
  refine iUnion_subset fun j ↦ ?_
  obtain ⟨i, hi⟩ := h j
  exact hi.trans (subset_iUnion C.link i)

/-- The intersection of the unions of a sequence of chains. -/
def limitSet (C : ℕ → OpenChain X) : Set X := ⋂ n, (C n).support

/-- Closure refinement identifies the open-union intersection with a closed-set intersection. -/
theorem limitSet_eq_iInter_closure (C : ℕ → OpenChain X)
    (h : ∀ n, (C (n + 1)).ClosureRefines (C n)) :
    limitSet C = ⋂ n, closure (C n).support := by
  apply Subset.antisymm
  · exact iInter_mono fun _ ↦ subset_closure
  · intro x hx
    exact mem_iInter.mpr fun n ↦ (h n).closure_support_subset (mem_iInter.mp hx (n + 1))

/-- The limit of closure-refining finite chains is closed. -/
theorem isClosed_limitSet (C : ℕ → OpenChain X)
    (h : ∀ n, (C (n + 1)).ClosureRefines (C n)) : IsClosed (limitSet C) := by
  rw [limitSet_eq_iInter_closure C h]
  exact isClosed_iInter fun _ ↦ isClosed_closure

variable {Y : Type*} [MetricSpace Y]

/-- A strict mesh bound stated directly in terms of distances within each link. -/
def OpenChain.HasMesh (C : OpenChain Y) (ε : ℝ) : Prop :=
  ∀ i, ∀ x ∈ C.link i, ∀ y ∈ C.link i, dist x y < ε

/-- A finite chain with bounded mesh has bounded union. -/
theorem OpenChain.HasMesh.isBounded_support {C : OpenChain Y} {ε : ℝ}
    (h : C.HasMesh ε) : Bornology.IsBounded C.support := by
  apply Bornology.isBounded_iUnion.mpr
  intro i
  exact Metric.isBounded_iff.mpr ⟨ε, fun x hx y hy ↦ (h i x hx y hy).le⟩

/-- In a proper metric space, closure refinement and a bounded first mesh give compactness. -/
theorem isCompact_limitSet [ProperSpace Y] (C : ℕ → OpenChain Y) {ε : ℝ}
    (h : ∀ n, (C (n + 1)).ClosureRefines (C n)) (hmesh : (C 0).HasMesh ε) :
    IsCompact (limitSet C) := by
  exact Metric.isCompact_iff_isClosed_bounded.mpr
    ⟨isClosed_limitSet C h, hmesh.isBounded_support.subset (iInter_subset _ 0)⟩

/-- A point retained by every stage lies in the limit. -/
theorem mem_limitSet {C : ℕ → OpenChain X} {x : X}
    (h : ∀ n, x ∈ (C n).support) : x ∈ limitSet C :=
  mem_iInter.mpr h

/-- Each link of a chain is nonempty. -/
theorem OpenChain.nonempty_link (C : OpenChain X) (i : Fin C.length) :
    (C.link i).Nonempty := by
  simpa only [Std.le_refl, inf_of_le_left] using (C.inter_nonempty i i).mpr ⟨by omega, by omega⟩

/-- Small links cannot cross two sets separated by more than the mesh. -/
theorem OpenChain.subset_or_subset_of_small_mesh (C : OpenChain Y) {U V : Set Y}
    {ε : ℝ} (hε : 0 < ε) (hmesh : C.HasMesh ε) (hcover : C.support ⊆ U ∪ V)
    (hsep : ∀ x ∈ U, ∀ y ∈ V, ε ≤ dist x y) : C.support ⊆ U ∨ C.support ⊆ V := by
  have hdisjoint : Disjoint U V := by
    refine disjoint_left.mpr fun x hxU hxV ↦ ?_
    have hle : ε ≤ 0 := by simpa only [dist_self] using hsep x hxU x hxV
    exact hε.not_ge hle
  have hsides (i : Fin C.length) : C.link i ⊆ U ∨ C.link i ⊆ V := by
    obtain ⟨x, hx⟩ := C.nonempty_link i
    rcases hcover (mem_iUnion.mpr ⟨i, hx⟩) with hxU | hxV
    · left
      intro y hy
      rcases hcover (mem_iUnion.mpr ⟨i, hy⟩) with hyU | hyV
      · exact hyU
      · exact ((hmesh i x hx y hy).not_ge (hsep x hxU y hyV)).elim
    · right
      intro y hy
      rcases hcover (mem_iUnion.mpr ⟨i, hy⟩) with hyU | hyV
      · exact ((hmesh i y hy x hx).not_ge (hsep y hyU x hxV)).elim
      · exact hyV
  have propagate (S T : Set Y) (hST : Disjoint S T)
      (hs : ∀ i, C.link i ⊆ S ∨ C.link i ⊆ T)
      (hzero : C.link ⟨0, C.length_pos⟩ ⊆ S) : C.support ⊆ S := by
    have hall (n : ℕ) (hn : n < C.length) : C.link ⟨n, hn⟩ ⊆ S := by
      induction n with
      | zero => exact hzero
      | succ n hi =>
        have hn' : n < C.length := by omega
        rcases hs ⟨n + 1, hn⟩ with hS | hT
        · exact hS
        · obtain ⟨x, hxi, hxj⟩ := (C.inter_nonempty ⟨n, hn'⟩ ⟨n + 1, hn⟩).mpr
            ⟨by simp only; omega, by simp only [Std.le_refl]⟩
          exact (hST.notMem_of_mem_left (hi hn' hxi) (hT hxj)).elim
    exact iUnion_subset fun i ↦ hall i.val i.isLt
  rcases hsides ⟨0, C.length_pos⟩ with hU | hV
  · exact Or.inl (propagate U V hdisjoint hsides hU)
  · exact Or.inr (propagate V U hdisjoint.symm (fun i ↦ (hsides i).symm) hV)

/-- Shrinking closure-refining chains have preconnected limit, even with disconnected links. -/
theorem isPreconnected_limitSet [ProperSpace Y] (C : ℕ → OpenChain Y) {ε₀ : ℝ}
    (hrefine : ∀ n, (C (n + 1)).ClosureRefines (C n))
    (hbound : (C 0).HasMesh ε₀)
    (hfine : ∀ ε > 0, ∃ N, ∀ n, N ≤ n → (C n).HasMesh ε) :
    IsPreconnected (limitSet C) := by
  classical
  have hclosed := isClosed_limitSet C hrefine
  have hcompact := isCompact_limitSet C hrefine hbound
  have hmono : Antitone (fun n ↦ closure (C n).support) := by
    apply antitone_nat_of_succ_le
    intro n
    exact (hrefine n).closure_support_subset.trans subset_closure
  have hcompact' (n : ℕ) : IsCompact (closure (C n).support) :=
    hbound.isBounded_support.isCompact_closure.of_isClosed_subset isClosed_closure
      (hmono (Nat.zero_le n))
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed hclosed).mpr
  intro A B hA hB hcover hAB
  let KA := limitSet C ∩ A
  let KB := limitSet C ∩ B
  have hdisjoint : Disjoint KA KB := hAB.mono inter_subset_right inter_subset_right
  obtain ⟨r, hr, hdis⟩ := hdisjoint.exists_thickenings
    (hcompact.inter_right hA) (hclosed.inter hB)
  let U := Metric.thickening (r / 3) KA
  let V := Metric.thickening (r / 3) KB
  have hthird : 0 < r / 3 := by positivity
  have hthird_le : r / 3 ≤ r := by linarith
  have hU : IsOpen U := Metric.isOpen_thickening
  have hV : IsOpen V := Metric.isOpen_thickening
  have hKA : KA ⊆ U := Metric.self_subset_thickening hthird _
  have hKB : KB ⊆ V := Metric.self_subset_thickening hthird _
  have hUV : Disjoint U V := hdis.mono
    (Metric.thickening_mono hthird_le KA) (Metric.thickening_mono hthird_le KB)
  have hsep : ∀ x ∈ U, ∀ y ∈ V, r / 3 ≤ dist x y := by
    intro x hx y hy
    by_contra! hxy
    obtain ⟨a, ha, hxa⟩ := Metric.mem_thickening_iff.mp hx
    have hya : dist y a < r := by
      have htri := dist_triangle y x a
      rw [dist_comm y x] at htri
      linarith
    exact hdis.notMem_of_mem_left (Metric.mem_thickening_iff.mpr ⟨a, ha, hya⟩)
      (Metric.thickening_mono hthird_le KB hy)
  have hKU : limitSet C ⊆ U ∪ V := by
    intro x hx
    rcases hcover hx with hxA | hxB
    · exact Or.inl (hKA ⟨hx, hxA⟩)
    · exact Or.inr (hKB ⟨hx, hxB⟩)
  obtain ⟨N, hN⟩ := exists_subset_nhds_of_isCompact' hmono.directed_ge hcompact'
    (fun _ ↦ isClosed_closure) ((hU.union hV).mem_nhdsSet.mpr
      (by rwa [← limitSet_eq_iInter_closure C hrefine]))
  obtain ⟨M, hM⟩ := hfine (r / 3) hthird
  let n := max N M
  have hCn : (C n).support ⊆ U ∪ V :=
    subset_closure.trans ((hmono (le_max_left N M)).trans hN)
  rcases (C n).subset_or_subset_of_small_mesh hthird
    (hM n (le_max_right N M)) hCn hsep with hside | hside
  · left
    intro x hx
    rcases hcover hx with hxA | hxB
    · exact hxA
    · exact (hUV.notMem_of_mem_left (hside (mem_iInter.mp hx n)) (hKB ⟨hx, hxB⟩)).elim
  · right
    intro x hx
    rcases hcover hx with hxA | hxB
    · exact (hUV.notMem_of_mem_left (hKA ⟨hx, hxA⟩) (hside (mem_iInter.mp hx n))).elim
    · exact hxB

/-- A retained point makes a shrinking closure-refining chain limit connected. -/
theorem isConnected_limitSet [ProperSpace Y] (C : ℕ → OpenChain Y) {ε₀ : ℝ}
    (hrefine : ∀ n, (C (n + 1)).ClosureRefines (C n))
    (hbound : (C 0).HasMesh ε₀)
    (hfine : ∀ ε > 0, ∃ N, ∀ n, N ≤ n → (C n).HasMesh ε)
    {p : Y} (hp : ∀ n, p ∈ (C n).support) : IsConnected (limitSet C) :=
  ⟨⟨p, mem_limitSet hp⟩, isPreconnected_limitSet C hrefine hbound hfine⟩

end TopologyByExample.PseudoArcChains

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.RelativeOpenEmbedding
section _Consolidated_012

/-!
# Extending a relative open embedding by the identity

An open embedding of an open subspace extends to an open embedding of the ambient
space when it is locally the identity at every boundary point. The embedding need
not be onto: its omitted set is exactly the omitted set inside the subspace.
This is the gluing step for inserting a slit in a retained strip chart.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.RelativeOpenEmbedding

variable {Y : Type*} {U : Set Y}

/-- Extend a self-map of a subspace by the identity on its complement. -/
def extend (g : U → U) (x : Y) : Y := by
  classical
  exact if hx : x ∈ U then (g ⟨x, hx⟩ : Y) else x

/-- On the subspace the extended map agrees with the given map. -/
@[simp] theorem extend_apply_mem (g : U → U) (x : U) :
    extend g x = (g x : Y) := by
  classical
  simp only [extend, x.property, ↓reduceDIte, Subtype.coe_eta]

/-- Every point outside the subspace is fixed. -/
theorem extend_apply_notMem (g : U → U) {x : Y} (hx : x ∉ U) :
    extend g x = x := by
  classical
  simp only [extend, hx, ↓reduceDIte]

/-- The extension preserves membership of the subspace. -/
@[simp] theorem extend_mem_iff (g : U → U) (x : Y) : extend g x ∈ U ↔ x ∈ U := by
  by_cases hx : x ∈ U
  · rw [show extend g x = (g ⟨x, hx⟩ : Y) from extend_apply_mem g ⟨x, hx⟩]
    exact iff_of_true (g ⟨x, hx⟩).property hx
  · rw [extend_apply_notMem g hx]

/-- Injectivity on the open piece implies injectivity of the identity extension. -/
theorem injective_extend {g : U → U} (hg : Function.Injective g) :
    Function.Injective (extend g) := by
  intro x y hxy
  have hmem : x ∈ U ↔ y ∈ U := by
    rw [← extend_mem_iff g x, ← extend_mem_iff g y, hxy]
  by_cases hx : x ∈ U
  · have hy := hmem.mp hx
    have he : g ⟨x, hx⟩ = g ⟨y, hy⟩ := Subtype.ext (by
      rw [← extend_apply_mem g ⟨x, hx⟩, ← extend_apply_mem g ⟨y, hy⟩]
      exact hxy)
    exact congrArg Subtype.val (hg he)
  · have hy : y ∉ U := fun hy ↦ hx (hmem.mpr hy)
    simpa only [extend_apply_notMem g hx, extend_apply_notMem g hy] using hxy

variable [TopologicalSpace Y]

/-- Local identity near the boundary is stated in the ambient topology. -/
def BoundaryIdentity (g : U → U) : Prop :=
  ∀ x ∉ U, ∃ W ∈ 𝓝 x, ∀ p : U, p.val ∈ W → (g p : Y) = p.val

omit [TopologicalSpace Y] in
/-- The extension is the identity on every supplied boundary neighborhood. -/
theorem extend_eqOn {g : U → U} {W : Set Y}
    (hW : ∀ p : U, p.val ∈ W → (g p : Y) = p.val) : EqOn (extend g) id W := by
  intro y hy
  by_cases hyU : y ∈ U
  · exact (extend_apply_mem g ⟨y, hyU⟩).trans (hW ⟨y, hyU⟩ hy)
  · exact extend_apply_notMem g hyU

/-- Local identity at the boundary makes the extension continuous. -/
theorem continuous_extend (hU : IsOpen U) {g : U → U} (hg : Continuous g)
    (hfix : BoundaryIdentity g) : Continuous (extend g) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : x ∈ U
  · have hc : ContinuousOn (extend g) U := by
      rw [continuousOn_iff_continuous_domRestrict]
      change Continuous (fun x : U ↦ extend g x)
      simp_rw [extend_apply_mem]
      exact continuous_subtypeVal.comp hg
    exact (hc x hx).continuousAt (hU.mem_nhds hx)
  · obtain ⟨W, hW, hfixed⟩ := hfix x hx
    apply continuousAt_id.congr_of_eventuallyEq
    filter_upwards [hW] with y hy
    exact extend_eqOn hfixed hy

/-- The extension is open, including at points outside the open piece. -/
theorem isOpenMap_extend (hU : IsOpen U) {g : U → U} (hg : IsOpenMap g)
    (hfix : BoundaryIdentity g) : IsOpenMap (extend g) := by
  intro V hV
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨x, hxV, rfl⟩
  by_cases hxU : x ∈ U
  · let W : Set U := Subtype.val ⁻¹' V
    have hW : IsOpen W := hV.preimage continuous_subtypeVal
    refine ⟨Subtype.val '' (g '' W), ?_, hU.isOpenMap_subtypeVal _ (hg _ hW), ?_⟩
    · rintro _ ⟨_, ⟨p, hp, rfl⟩, rfl⟩
      exact ⟨p.val, hp, extend_apply_mem g p⟩
    · exact ⟨g ⟨x, hxU⟩, ⟨⟨x, hxU⟩, hxV, rfl⟩,
        (extend_apply_mem g ⟨x, hxU⟩).symm⟩
  · obtain ⟨W, hW, hfixed⟩ := hfix x hxU
    obtain ⟨O, hOW, hO, hxO⟩ := mem_nhds_iff.mp hW
    refine ⟨O ∩ V, ?_, hO.inter hV, ?_⟩
    · intro y hy
      exact ⟨y, hy.2, extend_eqOn hfixed (hOW hy.1)⟩
    · rw [extend_apply_notMem g hxU]
      exact ⟨hxO, hxV⟩

/-- A relative open embedding with boundary identity extends to an ambient open embedding. -/
theorem isOpenEmbedding_extend (hU : IsOpen U) {g : U → U} (hg : IsOpenEmbedding g)
    (hfix : BoundaryIdentity g) : IsOpenEmbedding (extend g) :=
  .of_continuous_injective_isOpenMap (continuous_extend hU hg.continuous hfix)
    (injective_extend hg.injective) (isOpenMap_extend hU hg.isOpenMap hfix)

omit [TopologicalSpace Y] in
/-- The range consists exactly of the fixed complement and the range inside the open piece. -/
theorem range_extend (g : U → U) :
    range (extend g) = Uᶜ ∪ range (fun p : U ↦ (g p : Y)) := by
  ext y
  constructor
  · rintro ⟨x, rfl⟩
    by_cases hx : x ∈ U
    · exact Or.inr ⟨⟨x, hx⟩, (extend_apply_mem g ⟨x, hx⟩).symm⟩
    · apply Or.inl
      rw [extend_apply_notMem g hx]
      exact hx
  · rintro (hy | ⟨x, rfl⟩)
    · exact ⟨y, extend_apply_notMem g hy⟩
    · exact ⟨x.val, extend_apply_mem g x⟩

omit [TopologicalSpace Y] in
/-- A parametrized complement inside the open piece remains the exact complement after
identity extension to the ambient space. -/
theorem complementary_range_extend {T : Type*} (g : U → U) (r : T → U)
    (hcomp : range r = (range g)ᶜ) :
    range (fun t ↦ (r t : Y)) = (range (extend g))ᶜ := by
  ext y
  constructor
  · rintro ⟨t, rfl⟩ ⟨x, hx⟩
    have hxU : x ∈ U := (extend_mem_iff g x).mp (hx.symm ▸ (r t).property)
    have htr : r t ∉ range g := show r t ∈ (range g)ᶜ from hcomp ▸ mem_range_self t
    apply htr
    refine ⟨⟨x, hxU⟩, Subtype.ext ?_⟩
    exact (extend_apply_mem g ⟨x, hxU⟩).symm.trans hx
  · intro hy
    have hyU : y ∈ U := by
      by_contra h
      exact hy ⟨y, extend_apply_notMem g h⟩
    have hng : (⟨y, hyU⟩ : U) ∉ range g := by
      rintro ⟨p, hp⟩
      exact hy ⟨p.val, (extend_apply_mem g p).trans (congrArg Subtype.val hp)⟩
    obtain ⟨t, ht⟩ := (show (⟨y, hyU⟩ : U) ∈ range r from hcomp.symm ▸ hng)
    exact ⟨t, congrArg Subtype.val ht⟩

end TopologyByExample.RelativeOpenEmbedding

end
end _Consolidated_012

-- Source: TopologyByExample.Wip.GroupTheoryPushoutI
section _Consolidated_013

/-!
# Free subgroups and torsion in amalgamated products

Let `P = Monoid.PushoutI φ` be the amalgamated product of groups `G i` over a group `H`, with
every `φ i : H →* G i` injective. Building on Mathlib's normal form for `P`
(`Monoid.PushoutI.Reduced.eq_empty_of_mem_range`), this file proves two standard facts.

* `PushoutI.lift_comp_injective`: if `f i : M i →* G i` are injective homomorphisms whose ranges
  meet the range of `φ i` trivially, then the induced map from the free product of the `M i` into
  `P` is injective: the images generate their free product.
* `PushoutI.isMulTorsionFree`: if every factor is torsion-free (and there is at least one factor),
  so is `P`. The proof is the usual cyclic-reduction argument: every element of `P` is conjugate
  either into a factor or to the product of a reduced word whose first and last letters lie in
  different factors, and the powers of such a word are again reduced and nonempty. This is the
  argument for the torsion theorem for free products with amalgamation (Lyndon–Schupp,
  *Combinatorial Group Theory*, Ch. IV, §2, Theorem 2.7): every element of finite order is
  conjugate into a factor.

Words are handled as lists of letters `Σ i, G i`, with `IsReducedList φ l` saying that no letter
lies in the image of `H` and that adjacent letters come from different factors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupTheory.PushoutI

open Monoid Monoid.PushoutI Function

variable {ι : Type*} {G : ι → Type*} {H : Type*} [∀ i, Group (G i)] [Group H]
  {φ : ∀ i, H →* G i}

variable (φ) in
/-- A list of letters is *reduced* when no letter lies in the image of the base group and
adjacent letters come from different factors. -/
structure IsReducedList (l : List (Σ i, G i)) : Prop where
  not_mem_range : ∀ p ∈ l, p.2 ∉ (φ p.1).range
  isChain : (l.map Sigma.fst).IsChain (· ≠ ·)

/-- The product in the amalgamated product of a list of letters. -/
def listProd (l : List (Σ i, G i)) : PushoutI φ :=
  (l.map fun p => of p.1 p.2).prod

@[simp]
theorem listProd_nil : listProd (φ := φ) [] = 1 := rfl

@[simp]
theorem listProd_cons (p : Σ i, G i) (l : List (Σ i, G i)) :
    listProd (φ := φ) (p :: l) = of p.1 p.2 * listProd l := by
  simp only [listProd, List.map_cons, List.prod_cons]

@[simp]
theorem listProd_append (l l' : List (Σ i, G i)) :
    listProd (φ := φ) (l ++ l') = listProd l * listProd l' := by
  simp only [listProd, List.map_append, List.prod_append]

/-- A nonempty reduced list does not multiply out to an element of the base group. -/
theorem IsReducedList.listProd_not_mem_range (hφ : ∀ i, Injective (φ i))
    {l : List (Σ i, G i)} (hl : IsReducedList φ l) (hne : l ≠ []) :
    listProd (φ := φ) l ∉ (base φ).range := by
  intro hmem
  let w : CoprodI.Word G :=
    ⟨l, fun p hp h1 => hl.not_mem_range p hp (by rw [h1]; exact one_mem _),
      (List.isChain_map _).1 hl.isChain⟩
  have hw : Reduced φ w := hl.not_mem_range
  have hprod : ofCoprodI w.prod = listProd (φ := φ) l := by
    simp only [CoprodI.Word.prod, map_list_prod, List.map_map, comp_def, ofCoprodI_of, listProd, w]
  have := hw.eq_empty_of_mem_range hφ (hprod ▸ hmem)
  exact hne (congrArg CoprodI.Word.toList this)

theorem IsReducedList.listProd_ne_one (hφ : ∀ i, Injective (φ i))
    {l : List (Σ i, G i)} (hl : IsReducedList φ l) (hne : l ≠ []) :
    listProd (φ := φ) l ≠ 1 := fun h =>
  hl.listProd_not_mem_range hφ hne ⟨1, by rw [map_one, h]⟩

/-! ### Free subgroups -/

/-- If `f i : M i →* G i` are injective and the range of each `f i` meets the range of `φ i`
trivially, then the free product of the `M i` embeds in the amalgamated product. -/
theorem lift_comp_injective {M : ι → Type*} [∀ i, Group (M i)] (f : ∀ i, M i →* G i)
    (hφ : ∀ i, Injective (φ i)) (hf : ∀ i, Injective (f i))
    (hdisj : ∀ i, (f i).range ⊓ (φ i).range = ⊥) :
    Injective (CoprodI.lift fun i => (of (φ := φ) i).comp (f i)) := by
  classical
  rw [injective_iff_map_eq_one]
  intro x hx
  set w := CoprodI.Word.equiv x
  have hxw : x = w.prod := (CoprodI.Word.equiv.symm_apply_apply x).symm
  let l : List (Σ i, G i) := w.toList.map fun p => ⟨p.1, f p.1 p.2⟩
  have hl : IsReducedList φ l := by
    refine ⟨?_, ?_⟩
    · simp only [l, List.mem_map]
      rintro _ ⟨p, hp, rfl⟩ hmem
      have : f p.1 p.2 ∈ (f p.1).range ⊓ (φ p.1).range := ⟨⟨_, rfl⟩, hmem⟩
      rw [hdisj, Subgroup.mem_bot, ← map_one (f p.1)] at this
      exact w.ne_one p hp (hf _ this)
    · simpa [l, Function.comp_def] using (List.isChain_map Sigma.fst).2 w.chain_ne
  have hprod : CoprodI.lift (fun i => (of (φ := φ) i).comp (f i)) w.prod = listProd l := by
    simp only [CoprodI.Word.prod, map_list_prod, List.map_map, comp_def, CoprodI.lift_of,
        MonoidHom.coe_comp, comp_apply, listProd, l]
  by_contra hne
  have hlne : l ≠ [] := by
    intro hl0
    simp only [l, List.map_eq_nil_iff] at hl0
    apply hne
    rw [hxw, CoprodI.Word.prod, hl0, List.map_nil, List.prod_nil]
  exact hl.listProd_ne_one hφ hlne (by rw [← hprod, ← hxw, hx])

/-! ### Torsion -/

/-- The powers of a cyclically reduced list are reduced and nonempty, so it has infinite order. -/
theorem listProd_pow_ne_one (hφ : ∀ i, Injective (φ i)) {p q : Σ i, G i}
    {m : List (Σ i, G i)} (hl : IsReducedList φ (p :: (m ++ [q]))) (hpq : p.1 ≠ q.1) {N : ℕ}
    (hN : N ≠ 0) : listProd (φ := φ) (p :: (m ++ [q])) ^ N ≠ 1 := by
  set l := p :: (m ++ [q]) with hl_def
  let L := (List.replicate N l).flatten
  have hprod : ∀ N, listProd (φ := φ) (List.replicate N l).flatten = listProd l ^ N := by
    intro N
    induction N with
    | zero => simp only [List.replicate_zero, List.flatten_nil, listProd_nil, pow_zero]
    | succ N ih => rw [List.replicate_succ, List.flatten_cons, listProd_append, ih, pow_succ']
  have hfst : ∀ N, ((List.replicate (N + 1) l).flatten.map Sigma.fst).IsChain (· ≠ ·) := by
    intro N
    induction N with
    | zero => simpa only [ne_eq, zero_add, List.replicate_one, List.flatten_cons, List.flatten_nil,
        List.append_nil] using hl.isChain
    | succ N ih =>
      rw [List.replicate_succ, List.flatten_cons, List.map_append, List.isChain_append]
      refine ⟨hl.isChain, ih, ?_⟩
      intro x hx y hy
      rw [List.replicate_succ, List.flatten_cons, List.map_append, List.head?_append] at hy
      simp only [hl_def, List.map_cons, List.head?_cons, Option.some_or, Option.mem_def,
        Option.some.injEq] at hy
      simp only [hl_def, List.map_cons, List.map_append, List.map_nil, ← List.cons_append,
        List.getLast?_append, List.getLast?_singleton, Option.some_or, Option.mem_def,
        Option.some.injEq] at hx
      rw [← hx, ← hy]
      exact hpq.symm
  obtain ⟨N, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hN
  rw [← hprod]
  refine IsReducedList.listProd_ne_one hφ ⟨?_, hfst N⟩ ?_
  · intro r hr
    simp only [List.mem_flatten, List.mem_replicate] at hr
    obtain ⟨_, ⟨-, rfl⟩, hr⟩ := hr
    exact hl.not_mem_range r hr
  · simp only [Nat.succ_eq_add_one, hl_def, List.replicate_succ, List.flatten_cons,
      List.cons_append, List.append_assoc, List.nil_append, ne_eq, reduceCtorEq, not_false_eq_true]

theorem not_mem_range_of_mul_mem {i : ι} {x : G i} (hx : x ∉ (φ i).range) (h : H) :
    φ i h * x ∉ (φ i).range ∧ x * φ i h ∉ (φ i).range := by
  refine ⟨fun hm => hx ?_, fun hm => hx ?_⟩
  · have := mul_mem (inv_mem (⟨h, rfl⟩ : φ i h ∈ (φ i).range)) hm
    rwa [inv_mul_cancel_left] at this
  · have := mul_mem hm (inv_mem (⟨h, rfl⟩ : φ i h ∈ (φ i).range))
    rwa [mul_inv_cancel_right] at this

/-- Every element of the amalgamated product lies in a factor or is the product of a reduced list
of length at least two. -/
theorem mem_factor_or_exists_reducedList [Nonempty ι] (hφ : ∀ i, Injective (φ i))
    (g : PushoutI φ) :
    (∃ i x, g = of i x) ∨
      ∃ l : List (Σ i, G i), IsReducedList φ l ∧ 2 ≤ l.length ∧ g = listProd l := by
  classical
  obtain ⟨d⟩ := NormalWord.transversal_nonempty φ hφ
  set w := NormalWord.equiv (d := d) g
  have hg : g = base φ w.head * listProd w.toList := by
    have : (NormalWord.equiv (d := d)).symm w = g := (NormalWord.equiv (d := d)).symm_apply_apply g
    rw [← this]
    change w.prod = _
    simp only [NormalWord.prod, CoprodI.Word.prod, map_list_prod, List.map_map, comp_def,
        ofCoprodI_of, listProd]
  have hnot : ∀ p ∈ w.toList, p.2 ∉ (φ p.1).range := by
    intro p hp hmem
    apply w.ne_one p hp
    have hset : p.2 ∈ d.set p.1 := w.normalized p.1 p.2 hp
    have hc := (d.compl p.1).1 (a₁ := (⟨p.2, hmem⟩, ⟨1, d.one_mem p.1⟩))
      (a₂ := (⟨1, one_mem _⟩, ⟨p.2, hset⟩)) (by simp only [mul_one, one_mul])
    simpa only using congrArg (fun z => (z.1 : G p.1)) hc
  have hchain : (w.toList.map Sigma.fst).IsChain (· ≠ ·) :=
    (List.isChain_map Sigma.fst).2 w.chain_ne
  rcases hw : w.toList with _ | ⟨p, _ | ⟨q, r⟩⟩
  · left
    obtain ⟨i⟩ := ‹Nonempty ι›
    exact ⟨i, φ i w.head, by rw [hg, hw, listProd_nil, mul_one, of_apply_eq_base]⟩
  · left
    refine ⟨p.1, φ p.1 w.head * p.2, ?_⟩
    rw [hg, hw, listProd_cons, listProd_nil, mul_one, map_mul, of_apply_eq_base]
  · right
    refine ⟨⟨p.1, φ p.1 w.head * p.2⟩ :: q :: r, ⟨?_, ?_⟩, by simp, ?_⟩
    · rintro x (_ | ⟨_, hx⟩)
      · exact (not_mem_range_of_mul_mem (hnot p (by simp only [hw, List.mem_cons, true_or])) _).1
      · exact hnot x (by rw [hw]; exact List.mem_cons_of_mem _ hx)
    · simpa only [ne_eq, List.map_cons, List.isChain_cons_cons, hw] using hchain
    · rw [hg, hw]
      simp only [listProd_cons, map_mul, of_apply_eq_base, mul_assoc]

/-- Cyclic reduction: every product of a reduced list of length at least two is conjugate into a
factor or to the product of a reduced list whose first and last letters lie in different
factors. -/
theorem exists_conj_cyclicallyReduced :
    ∀ n, ∀ l : List (Σ i, G i), l.length = n → IsReducedList φ l → 2 ≤ n →
      ∃ c : PushoutI φ, (∃ i x, c * listProd l * c⁻¹ = of i x) ∨
        ∃ p q m, IsReducedList φ (p :: (m ++ [q])) ∧ p.1 ≠ q.1 ∧
          c * listProd l * c⁻¹ = listProd (p :: (m ++ [q])) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro l hlen hl hn
  rcases l with _ | ⟨p, t⟩
  · simp only [List.length_nil] at hlen; omega
  rcases List.eq_nil_or_concat t with rfl | ⟨m, q, rfl⟩
  · simp only [List.length_cons, List.length_nil, zero_add] at hlen; omega
  rw [List.concat_eq_append] at hl hlen ⊢
  by_cases hpq : p.1 ≠ q.1
  · exact ⟨1, Or.inr ⟨p, q, m, hl, hpq, by simp only [one_mul, inv_one, mul_one]⟩⟩
  push Not at hpq
  obtain ⟨i, x⟩ := p
  obtain ⟨j, y⟩ := q
  simp only at hpq
  subst hpq
  have hchain := hl.isChain
  simp only [List.map_cons, List.map_append, List.map_nil] at hchain
  have hnot := hl.not_mem_range
  rcases m with _ | ⟨r0, m1⟩
  · simp only [ne_eq, List.map_nil, List.nil_append, List.isChain_cons_cons, not_true_eq_false,
      List.IsChain.singleton, and_true] at hchain
  have hr0 : i ≠ r0.1 := by
    simp only [List.cons_append, List.map_cons, List.isChain_cons_cons] at hchain
    exact hchain.1
  have htail := hchain.tail
  simp only [List.tail_cons] at htail
  have hconj : (of (φ := φ) i x)⁻¹ * listProd (⟨i, x⟩ :: (r0 :: m1 ++ [⟨i, y⟩])) *
      (of (φ := φ) i x)⁻¹⁻¹ = listProd (r0 :: m1) * of i (y * x) := by
    simp only [listProd_cons, listProd_append, listProd_nil, map_mul, inv_inv]
    group
  by_cases hz : y * x ∈ (φ i).range
  · obtain ⟨h, hh⟩ := hz
    -- absorb the base element into the last letter of `r0 :: m1`
    obtain ⟨m', ⟨k, z⟩, hm'⟩ : ∃ m' r, r0 :: m1 = m' ++ [r] := by
      rcases List.eq_nil_or_concat (r0 :: m1) with h0 | ⟨m', r, h1⟩
      · simp only [reduceCtorEq] at h0
      · exact ⟨m', r, by simpa only [List.concat_eq_append] using h1⟩
    have hnotm : ∀ r ∈ m' ++ [⟨k, z⟩], r.2 ∉ (φ r.1).range := by
      rw [← hm']
      exact fun r hr => hnot r (List.mem_cons_of_mem _ (List.mem_append_left _ hr))
    have hz' : z ∉ (φ k).range := hnotm ⟨k, z⟩ (by simp)
    set l' : List (Σ i, G i) := m' ++ [⟨k, z * φ k h⟩] with hl'
    have hl'red : IsReducedList φ l' := by
      refine ⟨?_, ?_⟩
      · intro r hr
        rcases List.mem_append.1 hr with hr | hr
        · exact hnotm r (List.mem_append_left _ hr)
        · simp only [List.mem_singleton] at hr
          subst hr
          exact (not_mem_range_of_mul_mem hz' h).2
      · have : (l'.map Sigma.fst) = ((r0 :: m1).map Sigma.fst) := by simp only [hl',
          List.map_append, List.map_cons, List.map_nil, hm']
        rw [this]
        exact (List.isChain_append.1 htail).1
    have hprod : (of (φ := φ) i x)⁻¹ * listProd (⟨i, x⟩ :: (r0 :: m1 ++ [⟨i, y⟩])) *
        (of (φ := φ) i x)⁻¹⁻¹ = listProd l' := by
      rw [hconj, hm', ← hh, of_apply_eq_base, hl']
      simp only [listProd_append, listProd_cons, listProd_nil, mul_one, map_mul,
        of_apply_eq_base, mul_assoc]
    have hlen' : l'.length + 2 = n := by
      rw [← hlen]
      have := congrArg List.length hm'
      simp only [List.length_cons, List.length_append, List.length_nil, zero_add,
          Nat.add_right_cancel_iff, hl', List.cons_append] at this ⊢
      omega
    rcases m' with _ | ⟨r1, m''⟩
    · exact ⟨_, Or.inl ⟨k, z * φ k h, by rw [hprod, hl']; simp⟩⟩
    · obtain ⟨c, hc⟩ := ih l'.length (by omega) l' rfl hl'red (by simp [hl'])
      refine ⟨c * (of (φ := φ) i x)⁻¹, ?_⟩
      have : c * (of (φ := φ) i x)⁻¹ * listProd (⟨i, x⟩ :: (r0 :: m1 ++ [⟨i, y⟩])) *
          (c * (of (φ := φ) i x)⁻¹)⁻¹ = c * listProd l' * c⁻¹ := by
        rw [← hprod]; group
      rw [this]
      exact hc
  · refine ⟨(of (φ := φ) i x)⁻¹, Or.inr ⟨r0, ⟨i, y * x⟩, m1, ⟨?_, ?_⟩, hr0.symm, ?_⟩⟩
    · intro r hr
      simp only [List.mem_cons, List.mem_append, List.not_mem_nil, or_false] at hr
      rcases hr with rfl | hr | rfl
      · exact hnot _ (by simp)
      · exact hnot _ (by simp [hr])
      · exact hz
    · simpa only [ne_eq, List.map_cons, List.map_append, List.map_nil, List.cons_append] using htail
    · rw [hconj]; simp only [listProd_cons, map_mul, mul_assoc, listProd_append, listProd_nil,
        mul_one]

/-- An amalgamated product of torsion-free groups along injective maps is torsion-free. -/
theorem isMulTorsionFree [Nonempty ι] (hφ : ∀ i, Injective (φ i))
    [∀ i, IsMulTorsionFree (G i)] : IsMulTorsionFree (PushoutI φ) := by
  rw [isMulTorsionFree_iff_not_isOfFinOrder]
  intro g hg hfin
  obtain ⟨N, hNpos, hN⟩ := isOfFinOrder_iff_pow_eq_one.1 hfin
  have hfactor : ∀ i (x : G i), of (φ := φ) i x ^ N = 1 → of (φ := φ) i x = 1 := by
    intro i x hx
    rw [← map_pow, ← map_one (of (φ := φ) i)] at hx
    rw [(pow_eq_one_iff_left hNpos.ne').1 (of_injective hφ i hx), map_one]
  rcases mem_factor_or_exists_reducedList hφ g with ⟨i, x, rfl⟩ | ⟨l, hl, hlen, rfl⟩
  · exact hg (hfactor i x hN)
  obtain ⟨c, hc⟩ := exists_conj_cyclicallyReduced l.length l rfl hl hlen
  have hconj : (c * listProd (φ := φ) l * c⁻¹) ^ N = 1 := by
    rw [conj_pow, hN, mul_one, mul_inv_cancel]
  rcases hc with ⟨i, x, hx⟩ | ⟨p, q, m, hred, hpq, hx⟩
  · rw [hx] at hconj
    have := hfactor i x hconj
    rw [← hx, mul_inv_eq_one, mul_eq_left] at this
    exact hg this
  · rw [hx] at hconj
    exact listProd_pow_ne_one hφ hred hpq hNpos.ne' hconj

end TopologyByExample.GroupTheory.PushoutI

end
end _Consolidated_013
