/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.LocallyConstant.Basic
public import TopologyByExample.Theorems.LocalMeagre
import Mathlib.Tactic.Choose

/-!
# Choosing colourings continuously away from marked sets

If the range of a continuous family of colourings is nonmeagre, the witness parameter
can vary continuously with a point of a topological space. The chosen colouring avoids
a specified colour at the mark of that point, apart from finitely many indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace PiNat

namespace TopologyByExample.LiphamComplexity

variable {Y : Type*} [TopologicalSpace Y]

/-- Clopens can separate an initial segment of marks from any finite subset of
a sufficiently late tail. Empty marks are allowed. -/
def SplitMarks (d : ℕ → Set Y) : Prop :=
  ∀ m : ℕ, ∃ k ≥ m, ∀ l : ℕ, ∃ H : Set Y, IsClopen H ∧
    (∀ i < m, d i ⊆ H) ∧ (∀ i, k ≤ i → i < l → d i ⊆ Hᶜ)

namespace Fusion

/-- Every nonempty open subset of this cylinder meets the target in a nonmeagre set. -/
private def Rich (A : Set (ℕ → Bool)) (c : ℕ → Bool) (m : ℕ) : Prop :=
  ∀ U ⊆ cylinder c m, IsOpen U → U.Nonempty → ¬IsMeagre (U ∩ A)

private theorem rich_subcylinder {A : Set (ℕ → Bool)} (ha : ¬IsMeagre A)
    {c : ℕ → Bool} {m : ℕ} (hs : A ⊆ cylinder c m) :
    ∃ e n, m ≤ n ∧ e ∈ cylinder c m ∧ Rich A e n := by
  have h : ∃ O : Set (ℕ → Bool), IsOpen O ∧ O.Nonempty ∧
      ∀ U ⊆ O, IsOpen U → U.Nonempty → ¬IsMeagre (U ∩ A) := by
    by_contra! hn
    exact ha (isMeagre_of_locally hn)
  obtain ⟨O, ho, hne, hr⟩ := h
  have hne' := nonempty_of_not_isMeagre (hr O Subset.rfl ho hne)
  obtain ⟨e, he, heA⟩ := hne'
  obtain ⟨_, ⟨x, k, rfl⟩, hx, hxo⟩ :=
    (isTopologicalBasis_cylinders fun _ ↦ Bool).exists_subset_of_mem_open he ho
  rw [← mem_cylinder_iff_eq.mp hx] at hxo
  exact ⟨e, max m k, le_max_left _ _, hs heA, fun U hU ↦
    hr U ((hU.trans (cylinder_anti e (le_max_right m k))).trans hxo)⟩

/-- A pair of prefixes, one on parameters and the other on colours. -/
private structure Node (p : (ℕ → ℕ) → ℕ → Bool) where
  z : ℕ → ℕ
  k : ℕ
  c : ℕ → Bool
  m : ℕ
  rich : Rich (p '' cylinder z k) c m

variable {p : (ℕ → ℕ) → ℕ → Bool}

private theorem root (h : ¬IsMeagre (range p)) : Nonempty (Node p) := by
  obtain ⟨e, n, -, -, he⟩ := rich_subcylinder h
    (show range p ⊆ cylinder (fun _ ↦ false) 0 by rw [cylinder_zero]; exact subset_univ _)
  refine ⟨⟨fun _ ↦ 0, 0, e, n, ?_⟩⟩
  rwa [cylinder_zero, image_univ]

private def Extends (a b : Node p) : Prop :=
  a.k < b.k ∧ a.m < b.m ∧ b.z ∈ cylinder a.z a.k ∧
    b.c ∈ cylinder a.c a.m ∧ ∀ z ∈ cylinder b.z b.k, p z ∈ cylinder a.c a.m

private theorem extend (hp : Continuous p) (a : Node p) (v : Bool) (l : ℕ) :
    ∃ b : Node p, Extends a b ∧ (∀ i, a.m ≤ i → i < l → b.c i = v) := by
  let e := fun i ↦ if i < a.m then a.c i else v
  let n := max (a.m + 1) l
  have hsub : cylinder e n ⊆ cylinder a.c a.m := by
    intro x hx
    apply mem_cylinder_iff.mpr
    intro i hi
    rw [mem_cylinder_iff.mp hx i (show i < n by unfold n; omega)]
    exact ite_eq_left hi
  have hr := a.rich _ hsub (isOpen_cylinder _ e n) ⟨e, self_mem_cylinder _ _⟩
  let W := cylinder a.z a.k ∩ p ⁻¹' cylinder e n
  have hw : IsOpen W := (isOpen_cylinder _ _ _).inter ((isOpen_cylinder _ _ _).preimage hp)
  have hn : ¬IsMeagre (p '' W) := by
    intro hm
    apply hr (hm.mono ?_)
    rintro _ ⟨hy, x, hx, rfl⟩
    exact ⟨x, ⟨hx, hy⟩, rfl⟩
  have hchoose (x : W) : ∃ j : ℕ, a.k < j ∧ cylinder x.val j ⊆ W := by
    obtain ⟨_, ⟨y, j, rfl⟩, hy, hyw⟩ :=
      (isTopologicalBasis_cylinders fun _ ↦ ℕ).exists_subset_of_mem_open x.property hw
    rw [← mem_cylinder_iff_eq.mp hy] at hyw
    exact ⟨max (a.k + 1) j, by omega, (cylinder_anti _ (le_max_right _ _)).trans hyw⟩
  choose j hj hW using hchoose
  obtain ⟨I, hI, hi⟩ := TopologicalSpace.isOpen_iUnion_countable
    (fun x : W ↦ cylinder x.val (j x)) (fun _ ↦ isOpen_cylinder _ _ _)
  have hn' : ¬IsMeagre (⋃ x ∈ I, p '' cylinder x.val (j x)) := by
    intro hm
    apply hn (hm.mono ?_)
    rintro _ ⟨x, hx, rfl⟩
    have hx' : x ∈ ⋃ t ∈ I, cylinder t.val (j t) := by
      rw [hi]
      exact mem_iUnion.mpr ⟨⟨x, hx⟩, self_mem_cylinder _ _⟩
    obtain ⟨t, ht, ht'⟩ := mem_iUnion₂.mp hx'
    exact mem_iUnion₂.mpr ⟨t, ht, x, ht', rfl⟩
  obtain ⟨x, -, hx⟩ := exists_of_not_isMeagre_biUnion hI hn'
  obtain ⟨f, r, hr', hf, hfr⟩ := rich_subcylinder hx
    (show p '' cylinder x.val (j x) ⊆ cylinder e n from image_subset_iff.mpr
      fun _ hy ↦ (hW x hy).2)
  refine ⟨⟨x, j x, f, r, hfr⟩, ⟨hj x, ?_, x.property.1, hsub hf, ?_⟩, ?_⟩
  · change a.m < r
    unfold n at hr'
    omega
  · exact fun _ hy ↦ hsub (hW x hy).2
  · intro i him hil
    change f i = v
    rw [mem_cylinder_iff.mp hf i (hil.trans_le (le_max_right _ _))]
    exact ite_eq_right (not_lt.mpr him)

variable {d : ℕ → Set Y}

private theorem step (hp : Continuous p) (hd : SplitMarks d) (v : Bool) (a : Node p) :
    ∃ f : Y → Node p, IsLocallyConstant f ∧ (∀ y, Extends a (f y)) ∧
      ∀ y i, y ∈ d i → a.m ≤ i → i < (f y).m → (f y).c i = v := by
  classical
  obtain ⟨b, hb, -⟩ := extend hp a v 0
  obtain ⟨k, -, h⟩ := hd b.m
  obtain ⟨c, hc, hcv⟩ := extend hp a v k
  obtain ⟨H, ho, hleft, hright⟩ := h c.m
  refine ⟨fun y ↦ if y ∈ H then c else b, ?_, ?_, ?_⟩
  · apply (IsLocallyConstant.iff_eventually_eq _).mpr
    intro y
    by_cases hy : y ∈ H
    · filter_upwards [ho.isOpen.mem_nhds hy] with z hz
      rw [ite_eq_left hz, ite_eq_left hy]
    · filter_upwards [ho.isClosed.isOpen_compl.mem_nhds hy] with z hz
      rw [ite_eq_right hz, ite_eq_right hy]
  · intro y
    dsimp only
    split <;> assumption
  · intro y i hiy hi
    dsimp only
    by_cases hy : y ∈ H
    · rw [ite_eq_left hy]
      intro hlt
      exact hcv i hi (lt_of_not_ge fun hge ↦ hright i hge hlt hiy hy)
    · rw [ite_eq_right hy]
      intro hlt
      exact (hy (hleft i hlt hiy)).elim

private theorem chain_bound (a : ℕ → Node p) (ha : ∀ n, Extends (a n) (a (n + 1))) :
    (∀ n, n ≤ (a n).k ∧ n ≤ (a n).m) ∧
    (∀ n l, n ≤ l → (a l).z ∈ cylinder (a n).z (a n).k ∧
      (a l).c ∈ cylinder (a n).c (a n).m) := by
  have hk : StrictMono fun n ↦ (a n).k := strictMono_nat_of_lt_succ fun n ↦ (ha n).1
  have hm : StrictMono fun n ↦ (a n).m := strictMono_nat_of_lt_succ fun n ↦ (ha n).2.1
  refine ⟨fun n ↦ ⟨hk.id_le n, hm.id_le n⟩, ?_⟩
  intro n l hnl
  induction l, hnl using Nat.le_induction with
  | base => exact ⟨self_mem_cylinder _ _, self_mem_cylinder _ _⟩
  | succ l hl ih =>
    refine ⟨?_, ?_⟩
    · rw [← mem_cylinder_iff_eq.mp ih.1]
      exact cylinder_anti _ (hk.monotone hl) (ha l).2.2.1
    · rw [← mem_cylinder_iff_eq.mp ih.2]
      exact cylinder_anti _ (hm.monotone hl) (ha l).2.2.2.1

private theorem chain_limit (a : ℕ → Node p) (ha : ∀ n, Extends (a n) (a (n + 1)))
    (v : Bool) (i : ℕ) (hi : (a 0).m ≤ i)
    (hgood : ∀ n, (a n).m ≤ i → i < (a (n + 1)).m → (a (n + 1)).c i = v) :
    p (fun j ↦ (a (j + 1)).z j) i = v := by
  obtain ⟨hlen, hchain⟩ := chain_bound a ha
  have hin (n : ℕ) : (fun j ↦ (a (j + 1)).z j) ∈ cylinder (a n).z (a n).k := by
    apply mem_cylinder_iff.mpr
    intro j hj
    rcases le_total n (j + 1) with hn | hn
    · exact mem_cylinder_iff.mp (hchain n _ hn).1 j hj
    · exact (mem_cylinder_iff.mp (hchain _ n hn).1 j
        (lt_of_lt_of_le (Nat.lt_succ_self j) (hlen _).1)).symm
  have h (n : ℕ) : i < (a n).m → (a n).c i = v := by
    induction n with
    | zero => exact fun h ↦ (not_lt.mpr hi h).elim
    | succ n ih =>
      intro h
      rcases lt_or_ge i (a n).m with h' | h'
      · exact (mem_cylinder_iff.mp (ha n).2.2.2.1 _ h').trans (ih h')
      · exact hgood n h' h
  have hlt : i < (a (i + 1)).m := lt_of_lt_of_le (Nat.lt_succ_self _) (hlen _).2
  exact (mem_cylinder_iff.mp ((ha (i + 1)).2.2.2.2 _ (hin _)) _ hlt).trans (h _ hlt)

/-- Diagonal selection. A countable list of marks can be avoided in all sufficiently
late coordinates, while the chosen parameters vary continuously in the point. -/
theorem continuous_choice (hd : SplitMarks d) (hp : Continuous p)
    (hr : ¬IsMeagre (range p)) (v : Bool) :
    ∃ (f : Y → ℕ → ℕ) (m : ℕ), Continuous f ∧
      ∀ i ≥ m, ∀ y ∈ d i, p (f y) i = v := by
  obtain ⟨a⟩ := root hr
  choose f hf he hv using step hp hd v
  let path (y : Y) : ℕ → Node p := Nat.rec a (fun _ b ↦ f b y)
  have hc (n : ℕ) : IsLocallyConstant (fun y ↦ path y n) := by
    induction n with
    | zero => exact IsLocallyConstant.const _
    | succ n ih =>
      apply (IsLocallyConstant.iff_eventually_eq _).mpr
      intro y
      filter_upwards [ih.eventually_eq y, (hf (path y n)).eventually_eq y] with z hz hz'
      change f (path z n) z = f (path y n) y
      rw [show path z n = path y n from hz, hz']
  refine ⟨fun y j ↦ (path y (j + 1)).z j, a.m, continuous_pi fun j ↦ ?_, ?_⟩
  · exact ((hc (j + 1)).comp (fun b ↦ b.z j)).continuous
  · intro i hi y hy
    exact chain_limit (path y) (fun n ↦ he (path y n) y) v i hi
      (fun n ↦ hv (path y n) y i hy)

end Fusion
end TopologyByExample.LiphamComplexity
