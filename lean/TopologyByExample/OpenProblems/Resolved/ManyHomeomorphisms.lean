/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Theorems.TinyBundle004

/-!
# A first countable ccc Hausdorff space with `2^𝔠` autohomeomorphisms

The points of the space are the finite partial functions from a set `K` of size `𝔠` to `{0, 1}`. Let
`r` be an injective map from the finite subsets of `K` to the Cantor set such that every finite set
has a finite superset whose image lies in a prescribed nonempty open set. A neighbourhood of a
partial function `s` consists of the extensions `t` of `s` whose domain is mapped by `r` to a given
neighbourhood of the image of the domain of `s`. This space is first countable and Hausdorff, and a
delta-system argument shows that it satisfies the countable chain condition. Exchanging `0` and `1`
on an arbitrary subset of `K` gives `2^𝔠` homeomorphisms. So the number of autohomeomorphisms of a
Hausdorff space is not bounded by `2^{c(X)·πχ(X)}`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ManyHomeomorphisms

/-- The Cantor set, used both as an index set and as a set of codes. -/
abbrev K : Type := ℕ → Bool

section Codes

theorem mk_K : #K = 𝔠 := by
  rw [← two_power_aleph0, ← mk_nat, ← mk_bool, power_def]

/-- An injective coding of finite subsets by points of the Cantor set. -/
theorem exists_code : ∃ c : Finset K → K, Function.Injective c := by
  have h : #(Finset K) ≤ #K := by rw [mk_finset_of_infinite]
  obtain ⟨c⟩ := h
  exact ⟨c, c.injective⟩

/-- A list of the finite initial data `(F, m)` in which every entry occurs infinitely often. -/
def list (j : ℕ) : Finset ℕ × ℕ := (Encodable.decode j.unpair.1).getD (∅, 0)

theorem exists_list (p : Finset ℕ × ℕ) (N : ℕ) : ∃ j, N ≤ j ∧ list j = p :=
  ⟨Nat.pair (Encodable.encode p) N, Nat.right_le_pair _ _, by simp [list]⟩

/-- The map from finite sets to the Cantor set. -/
noncomputable def r (a : Finset K) : K := fun n ↦
  if n < (list a.card).2 then decide (n ∈ (list a.card).1)
  else exists_code.choose a n.unpair.1

theorem r_injective : Function.Injective r := by
  intro a b h
  refine exists_code.choose_spec (funext fun k ↦ ?_)
  let n := Nat.pair k (max (list a.card).2 (list b.card).2)
  have hn : max (list a.card).2 (list b.card).2 ≤ n := Nat.right_le_pair _ _
  have := congrFun h n
  simpa only [r, not_lt.2 ((le_max_left _ _).trans hn), not_lt.2 ((le_max_right _ _).trans hn),
    ite_false, n, Nat.unpair_pair] using this

/-- Points agreeing with `y` below `m`. -/
def cyl (y : K) (m : ℕ) : Set K := {z | ∀ n < m, z n = y n}

theorem mem_cyl_self (y : K) (m : ℕ) : y ∈ cyl y m := fun _ _ ↦ rfl

theorem isOpen_cyl (y : K) (m : ℕ) : IsOpen (cyl y m) := by
  have : cyl y m = ⋂ n ∈ Finset.range m, (fun z : K ↦ z n) ⁻¹' {y n} := by
    ext z
    simp [cyl]
  rw [this]
  exact isOpen_biInter_finset fun n _ ↦ (isOpen_discrete _).preimage (continuous_apply n)

theorem exists_cyl_subset {U : Set K} (hU : IsOpen U) {y : K} (hy : y ∈ U) :
    ∃ m, cyl y m ⊆ U := by
  obtain ⟨I, V, hV, hVU⟩ := isOpen_pi_iff.1 hU y hy
  refine ⟨I.sup id + 1, fun z hz ↦ hVU fun n hn ↦ ?_⟩
  rw [hz n (Nat.lt_succ_of_le (Finset.le_sup (f := id) hn))]
  exact (hV n hn).2

theorem exists_superset (a : Finset K) (y : K) (m : ℕ) : ∃ a', a ⊆ a' ∧ r a' ∈ cyl y m := by
  obtain ⟨j, hj, hjp⟩ := exists_list ((Finset.range m).filter fun n ↦ y n = true, m) a.card
  obtain ⟨a', ha, hc⟩ := Infinite.exists_superset_card_eq a j hj
  refine ⟨a', ha, fun n hn ↦ ?_⟩
  simp only [r, hc, hjp, hn, ite_true]
  simp [hn]

end Codes

/-- Finite partial functions to `{0, 1}`: the domain and the set where the value is one. -/
@[ext]
structure Pt where
  /-- The domain. -/
  dom : Finset K
  /-- The set where the value is one. -/
  one : Finset K
  /-- The function takes the value one on a subset of the domain. -/
  sub : one ⊆ dom

namespace Pt

/-- Extension of partial functions. -/
def Ext (s t : Pt) : Prop := s.dom ⊆ t.dom ∧ ∀ x ∈ s.dom, x ∈ t.one ↔ x ∈ s.one

theorem Ext.refl (s : Pt) : Ext s s := ⟨Subset.rfl, fun _ _ ↦ Iff.rfl⟩

theorem Ext.trans {s t u : Pt} (h : Ext s t) (h' : Ext t u) : Ext s u :=
  ⟨h.1.trans h'.1, fun x hx ↦ (h'.2 x (h.1 hx)).trans (h.2 x hx)⟩

/-- Basic neighbourhoods. -/
def nbd (s : Pt) (m : ℕ) : Set Pt := {t | Ext s t ∧ r t.dom ∈ cyl (r s.dom) m}

theorem mem_nbd_self (s : Pt) (m : ℕ) : s ∈ s.nbd m := ⟨Ext.refl s, mem_cyl_self _ _⟩

theorem nbd_anti (s : Pt) {m n : ℕ} (h : m ≤ n) : s.nbd n ⊆ s.nbd m :=
  fun _ ht ↦ ⟨ht.1, fun k hk ↦ ht.2 k (hk.trans_le h)⟩

theorem nbd_subset {s t : Pt} {m : ℕ} (h : t ∈ s.nbd m) : t.nbd m ⊆ s.nbd m :=
  fun _ hu ↦ ⟨h.1.trans hu.1, fun k hk ↦ (hu.2 k hk).trans (h.2 k hk)⟩

instance : TopologicalSpace Pt where
  IsOpen S := ∀ s ∈ S, ∃ m, s.nbd m ⊆ S
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter S T hS hT s hs := by
    obtain ⟨m, hm⟩ := hS s hs.1
    obtain ⟨n, hn⟩ := hT s hs.2
    exact ⟨max m n, subset_inter ((nbd_anti s (le_max_left _ _)).trans hm)
      ((nbd_anti s (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion 𝒮 h𝒮 s := by
    rintro ⟨S, hS, hs⟩
    obtain ⟨m, hm⟩ := h𝒮 S hS s hs
    exact ⟨m, hm.trans (subset_sUnion_of_mem hS)⟩

theorem isOpen_nbd (s : Pt) (m : ℕ) : IsOpen (s.nbd m) := fun _ ht ↦ ⟨m, nbd_subset ht⟩

instance : T2Space Pt := by
  refine ⟨fun s t hst ↦ ?_⟩
  by_cases h : ∃ u, Ext s u ∧ Ext t u
  · obtain ⟨u, hs, ht⟩ := h
    have hd : r s.dom ≠ r t.dom := fun h ↦ by
      have hd := r_injective h
      refine hst (Pt.ext hd (Finset.ext fun x ↦ ?_))
      by_cases hx : x ∈ s.dom
      · exact (hs.2 x hx).symm.trans (ht.2 x (hd ▸ hx))
      · exact iff_of_false (fun h ↦ hx (s.sub h)) fun h ↦ hx (hd ▸ t.sub h)
    obtain ⟨n, hn⟩ := Function.ne_iff.1 hd
    refine ⟨s.nbd (n + 1), t.nbd (n + 1), isOpen_nbd _ _, isOpen_nbd _ _, mem_nbd_self _ _,
      mem_nbd_self _ _, disjoint_left.2 fun v hv hv' ↦ hn ?_⟩
    exact (hv.2 n (lt_add_one n)).symm.trans (hv'.2 n (lt_add_one n))
  · exact ⟨s.nbd 0, t.nbd 0, isOpen_nbd _ _, isOpen_nbd _ _, mem_nbd_self _ _, mem_nbd_self _ _,
      disjoint_left.2 fun v hv hv' ↦ h ⟨v, hv.1, hv'.1⟩⟩

theorem topPiCharacter_le : topPiCharacter Pt ≤ ℵ₀ := by
  refine ciSup_le' fun s ↦ ?_
  refine le_trans (csInf_le' (a := #(range s.nbd)) ⟨range s.nbd, ?_, ?_, rfl⟩)
    (le_aleph0_iff_set_countable.2 (countable_range _))
  · rintro _ ⟨m, rfl⟩
    exact ⟨isOpen_nbd _ _, s, mem_nbd_self _ _⟩
  · intro V hV hs
    obtain ⟨m, hm⟩ := hV s hs
    exact ⟨_, ⟨m, rfl⟩, hm⟩

/-- The countable chain condition. -/
theorem countable_of_disjoint {𝒰 : Set (Set Pt)} (hU : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty)
    (hd : 𝒰.PairwiseDisjoint id) : 𝒰.Countable := by
  classical
  by_contra hc
  have : Nonempty Pt := ⟨⟨∅, ∅, subset_rfl⟩⟩
  choose! s hs using fun U (hU' : U ∈ 𝒰) ↦ (hU U hU').2
  choose! m hm using fun U (hU' : U ∈ 𝒰) ↦ (hU U hU').1 (s U) (hs U hU')
  have hcard : ℵ₁ ≤ #𝒰 := by
    rw [aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]
    exact hc
  obtain ⟨T, hT𝒰, hT, R, hR, hdis⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hcard fun U ↦ (s U).dom
  have hTc : ¬ T.Countable := by
    rw [← le_aleph0_iff_set_countable, not_le]
    exact aleph0_lt_aleph_one.trans_le hT
  let φ : Set Pt → ℕ × Finset ℕ × Finset R := fun U ↦
    (m U, (Finset.range (m U)).filter fun n ↦ r (s U).dom n = true,
      Finset.univ.filter fun x : R ↦ (x : K) ∈ (s U).one)
  obtain ⟨y, hy⟩ : ∃ y, ¬ {U ∈ T | φ U = y}.Countable := by
    by_contra hall
    push Not at hall
    refine hTc ((countable_iUnion (t := fun y ↦ {U ∈ T | φ U = y}) hall).mono fun U hU ↦ ?_)
    exact mem_iUnion.2 ⟨φ U, hU, rfl⟩
  obtain ⟨U, ⟨hU1, hU2⟩, V, ⟨hV1, hV2⟩, hUV⟩ : ({U ∈ T | φ U = y}).Nontrivial := by
    by_contra h
    exact hy (not_nontrivial_iff.1 h).countable
  have hφ : φ U = φ V := hU2.trans hV2.symm
  have hmm : m U = m V := congrArg Prod.fst hφ
  have hrr : ∀ n < m U, r (s U).dom n = r (s V).dom n := fun n hn ↦ by
    have h1 := Finset.ext_iff.1 (congrArg (fun z ↦ z.2.1) hφ) n
    have h1 : (n < m U ∧ r (s U).dom n = true) ↔ (n < m V ∧ r (s V).dom n = true) := by
      simpa [φ] using h1
    rw [← hmm] at h1
    simpa only [hn, true_and, Bool.coe_iff_coe] using h1
  have hoo : ∀ x ∈ R, x ∈ (s U).one ↔ x ∈ (s V).one := fun x hx ↦ by
    have h1 := Finset.ext_iff.1 (congrArg (fun z ↦ z.2.2) hφ) ⟨x, hx⟩
    simpa [φ] using h1
  have hroot : ∀ x ∈ (s U).dom, x ∈ (s V).dom → x ∈ R := fun x hx hx' ↦ by
    by_contra hxR
    exact Finset.disjoint_left.1 (hdis hU1 hV1 hUV) (Finset.mem_sdiff.2 ⟨hx, hxR⟩)
      (Finset.mem_sdiff.2 ⟨hx', hxR⟩)
  obtain ⟨a, ha, har⟩ := exists_superset ((s U).dom ∪ (s V).dom) (r (s U).dom) (m U)
  let t : Pt := ⟨a, (s U).one ∪ (s V).one,
    (Finset.union_subset_union (s U).sub (s V).sub).trans ha⟩
  have htU : t ∈ U := by
    refine hm U (hT𝒰 hU1) ⟨⟨Finset.subset_union_left.trans ha, fun x hx ↦ ?_⟩, har⟩
    refine Finset.mem_union.trans ⟨fun h ↦ h.elim id fun h ↦ ?_, Or.inl⟩
    exact (hoo x (hroot x hx ((s V).sub h))).2 h
  have htV : t ∈ V := by
    refine hm V (hT𝒰 hV1) ⟨⟨Finset.subset_union_right.trans ha, fun x hx ↦ ?_⟩, fun n hn ↦ ?_⟩
    · refine Finset.mem_union.trans ⟨fun h ↦ h.elim (fun h ↦ ?_) id, Or.inr⟩
      exact (hoo x (hroot x ((s U).sub h) hx)).1 h
    · rw [← hmm] at hn
      exact (har n hn).trans (hrr n hn)
  exact disjoint_left.1 (hd (hT𝒰 hU1) (hT𝒰 hV1) hUV) htU htV

theorem topCellularity_le : topCellularity Pt ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro _ ⟨𝒰, hU, hd, rfl⟩
  exact (le_aleph0_iff_set_countable).2 (countable_of_disjoint hU hd)

open Classical in
/-- Exchange the two values on the set `A`. -/
noncomputable def flip (A : Set K) (s : Pt) : Pt :=
  ⟨s.dom, s.dom.filter fun x ↦ ¬ (x ∈ s.one ↔ x ∈ A), Finset.filter_subset _ _⟩

theorem mem_flip {A : Set K} {s : Pt} {x : K} :
    x ∈ (flip A s).one ↔ x ∈ s.dom ∧ ¬ (x ∈ s.one ↔ x ∈ A) := by
  classical
  simp [flip]

theorem flip_flip (A : Set K) (s : Pt) : flip A (flip A s) = s := by
  refine Pt.ext rfl (Finset.ext fun x ↦ ?_)
  rw [mem_flip, mem_flip]
  have : x ∈ s.one → x ∈ s.dom := fun h ↦ s.sub h
  change x ∈ s.dom ∧ _ ↔ _
  tauto

theorem Ext.flip {s t : Pt} (h : Ext s t) (A : Set K) : Ext (flip A s) (flip A t) := by
  refine ⟨h.1, fun x hx ↦ ?_⟩
  have h1 : x ∈ s.dom := hx
  have h2 := h.2 x h1
  have h3 := h.1 h1
  rw [mem_flip, mem_flip]
  tauto

theorem continuous_flip (A : Set K) : Continuous (flip A) := by
  refine continuous_def.2 fun S hS s hs ↦ ?_
  obtain ⟨m, hm⟩ := hS _ hs
  exact ⟨m, fun t ht ↦ hm ⟨ht.1.flip A, ht.2⟩⟩

/-- The homeomorphism exchanging the two values on `A`. -/
noncomputable def flipHomeo (A : Set K) : Pt ≃ₜ Pt where
  toFun := flip A
  invFun := flip A
  left_inv := flip_flip A
  right_inv := flip_flip A
  continuous_toFun := continuous_flip A
  continuous_invFun := continuous_flip A

theorem flipHomeo_injective : Function.Injective flipHomeo := by
  classical
  intro A B h
  ext x
  have h1 := congrArg Pt.one (congrArg (fun e : Pt ≃ₜ Pt ↦ e ⟨{x}, ∅, Finset.empty_subset _⟩) h)
  have h2 : x ∈ (flip A ⟨{x}, ∅, Finset.empty_subset _⟩).one ↔
      x ∈ (flip B ⟨{x}, ∅, Finset.empty_subset _⟩).one := Finset.ext_iff.1 h1 x
  rw [mem_flip, mem_flip] at h2
  simpa using h2

end Pt

/-- TBE-OP-1369: the number of autohomeomorphisms of a Hausdorff space is not bounded by
`2^{c(X)·πχ(X)}`. -/
theorem op1369 : ¬ SpmAndArxivSurveys.CarlsonRidderbosAutohomeoCardBoundCellularityPiCharacter := by
  intro h
  have h1 := h Pt
  have h2 : max ℵ₀ (topCellularity Pt * topPiCharacter Pt) = ℵ₀ :=
    max_eq_left ((mul_le_mul' Pt.topCellularity_le Pt.topPiCharacter_le).trans aleph0_mul_aleph0.le)
  rw [h2, two_power_aleph0] at h1
  have h3 : #(Set K) ≤ #(Pt ≃ₜ Pt) := mk_le_of_injective Pt.flipHomeo_injective
  rw [mk_set, mk_K] at h3
  exact absurd (h3.trans h1) (not_le.2 (cantor 𝔠))

end TopologyByExample.OpenProblems.Resolved.ManyHomeomorphisms
