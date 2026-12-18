/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.CodedCylinderSpace
import all TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Theorems.SeparationMore

/-!
# Connected neighbourhoods in the coded cylinder space

Project the support of a point to a sufficiently long finite prefix. Pulling
that image back to path space gives a clopen approximation to the support.
The words above each such prefix are linked by overlaps of supports.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public noncomputable section

open Set Topology TopologicalSpace PiNat

namespace TopologyByExample.CodedCylinderSpace

/-- Every open neighbourhood of the empty word is dense. -/
theorem not_semiHausdorffSpace : ¬ SemiHausdorffSpace Point := by
  intro h
  obtain ⟨y, hy⟩ := exists_ne root
  obtain ⟨U, hu, hr, hn⟩ := h.out hy.symm
  have ho : IsOpen U := by
    rw [← isRegularOpen_iff.mp hu]
    exact isOpen_interior
  have he : closure U = univ := eq_univ_of_forall fun z ↦
    mem_closure_iff.mpr fun V hv hz ↦ by
      rw [inter_comm]
      exact root_meets ho hr hv ⟨z, hz⟩
  apply hn
  rw [← isRegularOpen_iff.mp hu, he, interior_univ]
  trivial

private theorem nearby_overlap (p : Paths) {n m : ℕ} (h : n ≤ m) (h' : m ≤ n ^ 2) :
    (supp (word p n) ∩ supp (word p m)).Nonempty := by
  let q : Paths := fun i ↦ if i < m then p i else false
  have hs (k : ℕ) (h₁ : n ≤ k) (h₂ : k ≤ m) : q ∈ supp (word p k) := by
    have hpos : m ≤ pos (word p k) :=
      h'.trans ((Nat.pow_le_pow_left (h₁.trans (le_max_left k (idx (word p k)))) 2).trans
        ((Nat.le_add_right _ _).trans (Nat.max_sq_add_min_le_pair _ _)))
    exact ⟨fun i ↦ ite_eq_left (i.isLt.trans_le h₂), Or.inr (Or.inl (ite_eq_right hpos.not_gt))⟩
  exact ⟨q, hs n le_rfl h, hs m h le_rfl⟩

private theorem levels (a : ℚ) (d : ℕ) :
    ∃ f : ℕ → ℕ, d < f 0 ∧ StrictMono f ∧ (∀ j, j ≤ f j) ∧
      (∀ j, f (j + 1) ≤ f j ^ 2) ∧ ∀ j, (label (f j)).1 < a := by
  obtain ⟨i, hi⟩ := (exists_surjective_nat (ℚ × ℚ × ℕ)).choose_spec (a - 1, 0, 0)
  let l (j : ℕ) := d + 3 + j
  refine ⟨fun j ↦ Nat.pair i (l j), lt_of_lt_of_le (by unfold l; omega : d < l 0)
    (Nat.right_le_pair _ _), fun _ _ hj ↦ Nat.pair_lt_pair_right _ (by unfold l; omega),
    fun j ↦ le_trans (by unfold l; omega : j ≤ l j) (Nat.right_le_pair _ _), ?_, ?_⟩
  · intro j
    apply (Nat.pair_lt_max_add_one_sq _ _).le.trans
    apply Nat.pow_le_pow_left
    apply le_trans _ (Nat.max_sq_add_min_le_pair _ _)
    have hm : 3 ≤ max i (l j) := by unfold l; omega
    have hh : max i (l (j + 1)) + 1 ≤ max i (l j) + 2 := by unfold l; omega
    exact hh.trans (by nlinarith [Nat.zero_le (min i (l j))])
  · intro j
    change labels i = (a - 1, 0, 0) at hi
    simp only [label, Nat.unpair_pair, hi]
    exact sub_lt_self _ zero_lt_one

private theorem uniform_prefix (x : Point) (U : Clopens Paths) (h : supp x ⊆ U) :
    ∃ n, ∀ p ∈ supp x, cylinder p n ⊆ U := by
  let W (n : ℕ) : Set Paths := {p | cylinder p n ⊆ U}
  have ho (n : ℕ) : IsOpen (W n) := by
    refine isOpen_iff_mem_nhds.mpr fun p hp ↦ Filter.mem_of_superset
      ((clopen_cyl p n).2.mem_nhds (self_mem_cylinder p n)) ?_
    intro q hq
    change cylinder q n ⊆ U
    rwa [mem_cylinder_iff_eq.mp hq]
  have hc : supp x ⊆ ⋃ n, W n := fun p hp ↦ mem_iUnion.mpr (exists_cyl U.isOpen (h hp))
  exact (closed_supp x).isCompact.elim_directed_cover W ho hc
    (Monotone.directed_le (show Monotone W from fun _ _ hnm p hp ↦
      (cylinder_anti p hnm).trans hp))

private def shadow (x : Point) (n : ℕ) : Set Paths :=
  {q | ∃ p ∈ supp x, q ∈ cylinder p n}

private theorem shadow_cyl {x : Point} {n : ℕ} {p : Paths} (hp : p ∈ shadow x n) :
    cylinder p n ⊆ shadow x n := by
  obtain ⟨q, hq, h⟩ := hp
  intro r hr
  exact ⟨q, hq, mem_cylinder_iff_eq.mp h ▸ hr⟩

private theorem clopen_shadow (x : Point) (n : ℕ) : IsClopen (shadow x n) := by
  constructor
  · rw [← isOpen_compl_iff]
    refine isOpen_iff_mem_nhds.mpr fun p hp ↦ Filter.mem_of_superset
      ((clopen_cyl p n).2.mem_nhds (self_mem_cylinder p n)) ?_
    exact fun _ hq hs ↦ hp (shadow_cyl hs ((mem_cylinder_comm _ _ _).mp hq))
  · exact isOpen_iff_mem_nhds.mpr fun p hp ↦ Filter.mem_of_superset
      ((clopen_cyl p n).2.mem_nhds (self_mem_cylinder p n)) (shadow_cyl hp)

private def block (x : Point) (n : ℕ) (a : ℚ) : Set Point :=
  {y | supp y ⊆ shadow x n ∧ height y < a ∧ (y = x ∨ n ≤ y.depth)}

private theorem open_block (x : Point) (n : ℕ) (a : ℚ) : IsOpen (block x n a) := by
  classical
  have h : {y : Point | y ≠ x ∧ y.depth < n}.Finite :=
    (shallow_finite n).subset fun _ hy ↦ hy.2.le
  have he : block x n a = basic ⟨shadow x n, clopen_shadow x n⟩ a h.toFinset := by
    ext y
    simp [block, basic, or_iff_not_imp_left]
  rw [he]
  exact open_basic _ _ _

private theorem block_word {x : Point} {n m : ℕ} {p : Paths} {a : ℚ}
    (hp : p ∈ shadow x n) (hm : n ≤ m) (ha : (label m).1 < a) :
    word p m ∈ block x n a := by
  refine ⟨?_, ha, Or.inr hm⟩
  intro q hq
  exact shadow_cyl hp (mem_cylinder_iff.mpr fun i hi ↦ hq.1 ⟨i, hi.trans_le hm⟩)

private theorem block_preconnected (x : Point) (a : ℚ) (hx : height x < a)
    (f : ℕ → ℕ) (hf : StrictMono f) (hg : ∀ j, j ≤ f j)
    (hsq : ∀ j, f (j + 1) ≤ f j ^ 2) (ha : ∀ j, (label (f j)).1 < a) :
    IsPreconnected (block x (f 0) a) := by
  rw [isPreconnected_iff_subset_of_disjoint]
  intro U V hu hv hc hd
  let S := block x (f 0) a
  have hxs : x ∈ S := ⟨fun p hp ↦ ⟨p, hp, self_mem_cylinder _ _⟩, hx, Or.inl rfl⟩
  have pass {y z : Point} (hy : y ∈ S) (hz : z ∈ S)
      (h : (supp y ∩ supp z).Nonempty) (hyu : y ∈ U) : z ∈ U := by
    rcases hc hz with hzu | hzv
    · exact hzu
    obtain ⟨p, hpy, hpz⟩ := h
    obtain ⟨m, hm⟩ := deep_in_nhds hpy (hu.mem_nhds hyu)
    obtain ⟨n, hn⟩ := deep_in_nhds hpz (hv.mem_nhds hzv)
    obtain ⟨k, hk, _, hl, hsp⟩ := deep_word p
      (sub_lt_self (min (height y) (height z)) zero_lt_one) (max (f 0) (max m n))
    have hky := (lt_min_iff.mp hl).1
    have hks := block_word (hy.1 hpy) (by omega : f 0 ≤ k) (hky.trans hy.2.1)
    have he : word p k ∈ S ∩ (U ∩ V) :=
      ⟨hks, hm _ (by change m < k; omega) hsp hky.le,
        hn _ (by change n < k; omega) hsp (lt_min_iff.mp hl).2.le⟩
    exact (show word p k ∈ (∅ : Set Point) from hd ▸ he).elim
  have same {y z : Point} (hy : y ∈ S) (hz : z ∈ S)
      (h : (supp y ∩ supp z).Nonempty) : y ∈ U ↔ z ∈ U :=
    ⟨pass hy hz h, pass hz hy (by rwa [inter_comm])⟩
  have chain (p : Paths) (hp : p ∈ shadow x (f 0)) (m : ℕ) (hm : f 0 ≤ m)
      (h : (label m).1 < a) : word p (f 0) ∈ U ↔ word p m ∈ U := by
    suffices ∀ j k, f 0 ≤ k → k ≤ f j → (label k).1 < a →
        (word p (f 0) ∈ U ↔ word p k ∈ U) from this m m hm (hg m) h
    intro j
    induction j with
    | zero =>
      intro k h₁ h₂ _
      rw [le_antisymm h₁ h₂]
    | succ j ih =>
      intro k h₁ h₂ hk
      rcases le_total k (f j) with hj | hj
      · exact ih k h₁ hj hk
      have hfj := hf.monotone (Nat.zero_le j)
      exact (ih (f j) hfj le_rfl (ha j)).trans (same (block_word hp hfj (ha j))
        (block_word hp h₁ hk) (nearby_overlap p hj (h₂.trans (hsq j))))
  have allsame (y : Point) (hy : y ∈ S) : x ∈ U ↔ y ∈ U := by
    rcases hy.2.2 with rfl | hym
    · rfl
    obtain ⟨q, hq⟩ := supp_nonempty y
    have hqs : q ∈ shadow x (f 0) := hy.1 hq
    obtain ⟨p, hp, hqp⟩ := hqs
    have he : word q (f 0) = word p (f 0) :=
      congrArg (Point.mk (f 0)) (funext fun i ↦ mem_cylinder_iff.mp hqp i i.isLt)
    have hyq : word q y.depth = y := congrArg (Point.mk y.depth) (funext hq.1)
    obtain ⟨k, hk, _, hka, hkp⟩ := deep_word p (sub_lt_self a zero_lt_one) (f 0)
    have hps := hxs.1 hp
    calc
      x ∈ U ↔ word p k ∈ U :=
        same hxs (block_word hps hk.le hka) ⟨p, hp, hkp⟩
      _ ↔ word p (f 0) ∈ U := (chain p hps k hk.le hka).symm
      _ ↔ word q (f 0) ∈ U := by rw [he]
      _ ↔ word q y.depth ∈ U := chain q (hy.1 hq) y.depth hym hy.2.1
      _ ↔ y ∈ U := by rw [hyq]
  by_cases hxu : x ∈ U
  · exact Or.inl fun y hy ↦ (allsame y hy).mp hxu
  · exact Or.inr fun y hy ↦ (hc hy).resolve_left (mt (allsame y hy).mpr hxu)

/-- At each word, taking longer finite prefixes of its support and deleting
the other shallow words gives a connected neighbourhood basis. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Point := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x W hw
  obtain ⟨V, hvw, hvo, hxv⟩ := mem_nhds_iff.mp hw
  obtain ⟨_, ⟨U, a, F, rfl⟩, hx, hsub⟩ := basis.exists_subset_of_mem_open hxv hvo
  obtain ⟨d, hd⟩ := bound_depth F
  obtain ⟨n, hn⟩ := uniform_prefix x U hx.1
  obtain ⟨f, h₀, hf, hg, hsq, ha⟩ := levels a (max n d)
  have hxs : x ∈ block x (f 0) a :=
    ⟨fun p hp ↦ ⟨p, hp, self_mem_cylinder _ _⟩, hx.2.1, Or.inl rfl⟩
  refine ⟨_, ?_, open_block x (f 0) a, hxs,
    ⟨⟨x, hxs⟩, block_preconnected x a hx.2.1 f hf hg hsq ha⟩⟩
  intro y hy
  apply hvw
  apply hsub
  refine ⟨?_, hy.2.1, ?_⟩
  · intro q hq
    obtain ⟨p, hp, hqp⟩ := hy.1 hq
    exact hn p hp (cylinder_anti p (by omega : n ≤ f 0) hqp)
  · rcases hy.2.2 with rfl | hym
    · exact hx.2.2
    intro h
    have := hd y h
    omega

end TopologyByExample.CodedCylinderSpace
