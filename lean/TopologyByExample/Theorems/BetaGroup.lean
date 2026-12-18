/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Algebra.Indicator
public import Mathlib.Topology.Compactification.StoneCech

/-!
# A sequentially discrete group containing βℕ

Represent ultrafilters by their integer-valued membership functions, with the topology of
pointwise convergence. We use an additive subgroup given by finite additivity and a thinning
property for disjoint sequences. To rule out a null sequence that is frequently nonzero,
construct a single coordinate on which the sequence is frequently nonzero.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BetaGroup

variable {X : Type*}

/-- Every disjoint family can be thinned to an infinite subfamily whose union and all
its subsets have measure zero. -/
def Thin (f : Set X → ℤ) : Prop :=
  ∀ a : ℕ → Set X, Pairwise (fun i j ↦ Disjoint (a i) (a j)) →
    ∃ φ : ℕ → ℕ, Function.Injective φ ∧ ∀ s ⊆ ⋃ i, a (φ i), f s = 0

/-- The additive subgroup used in the construction. -/
def measures (X : Type*) : AddSubgroup (Set X → ℤ) where
  carrier := {f | (∀ s t, Disjoint s t → f (s ∪ t) = f s + f t) ∧ Thin f}
  zero_mem' := ⟨by simp, fun _ _ ↦ ⟨id, Function.injective_id, fun _ _ ↦ rfl⟩⟩
  neg_mem' := by
    rintro f ⟨hf, ht⟩
    refine ⟨fun s t hd ↦ ?_, fun a ha ↦ ?_⟩
    · simp [hf s t hd, add_comm]
    · obtain ⟨φ, hφ, h⟩ := ht a ha
      exact ⟨φ, hφ, fun s hs ↦ by simp [h s hs]⟩
  add_mem' := by
    rintro f g ⟨hf, ht⟩ ⟨hg, hu⟩
    refine ⟨fun s t hd ↦ ?_, fun a ha ↦ ?_⟩
    · simp only [Pi.add_apply, hf s t hd, hg s t hd]
      ac_rfl
    · obtain ⟨φ, hφ, h⟩ := ht a ha
      obtain ⟨ψ, hψ, k⟩ := hu (fun i ↦ a (φ i)) fun _ _ hij ↦ ha (hφ.ne hij)
      refine ⟨φ ∘ ψ, hφ.comp hψ, fun s hs ↦ ?_⟩
      have hsub : s ⊆ ⋃ i, a (φ i) :=
        hs.trans (iUnion_subset fun i ↦ subset_iUnion (fun j ↦ a (φ j)) (ψ i))
      exact (congrArg₂ (· + ·) (h s hsub) (k s hs)).trans (zero_add _)

open scoped Classical in
/-- A point mass, evaluated on the clopen sets of the ultrafilter space. -/
noncomputable def dirac (u : Ultrafilter X) : measures X := by
  refine ⟨fun s ↦ if s ∈ u then 1 else 0, fun s t d ↦ ?_, fun a ha ↦ ?_⟩
  · have h : s ∈ u → t ∉ u := fun hs ht ↦ by
      have h' : (⊥ : Set X) ∈ u := d.eq_bot ▸ inter_mem hs ht
      exact u.empty_notMem h'
    by_cases hs : s ∈ u
    · simp [Ultrafilter.union_mem_iff, hs, h hs]
    · simp [Ultrafilter.union_mem_iff, hs]
  · have aux (φ : ℕ → ℕ) (hn : (⋃ i, a (φ i)) ∉ u) :
        ∀ s ⊆ ⋃ i, a (φ i), (if s ∈ u then (1 : ℤ) else 0) = 0 :=
      fun _ hs ↦ ite_eq_right (fun h ↦ hn (mem_of_superset h hs))
    by_cases h : (⋃ i, a (2 * i)) ∈ u
    · have hn : (⋃ i, a (2 * i + 1)) ∉ u := by
        have d : Disjoint (⋃ i, a (2 * i)) (⋃ i, a (2 * i + 1)) :=
          disjoint_iUnion_left.2 fun i ↦ disjoint_iUnion_right.2 fun j ↦ ha (by omega)
        intro hh
        have h' : (⊥ : Set X) ∈ u := d.eq_bot ▸ inter_mem h hh
        exact u.empty_notMem h'
      exact ⟨fun i ↦ 2 * i + 1, by intro i j hij; dsimp at hij; omega, aux _ hn⟩
    · exact ⟨fun i ↦ 2 * i, by intro i j hij; dsimp at hij; omega, aux _ h⟩

/-- The point masses form a copy of the ultrafilter space. -/
theorem dirac_embedding : IsEmbedding (dirac (X := X)) := by
  classical
  refine (Continuous.isClosedEmbedding ?_ ?_).isEmbedding
  · apply Continuous.subtype_mk
    apply continuous_pi
    intro s
    have h : IsClopen {u : Ultrafilter X | s ∈ u} :=
      ⟨ultrafilter_isClosed_basic s, ultrafilter_isOpen_basic s⟩
    exact h.continuous_indicator (continuous_const (y := (1 : ℤ)))
  · intro u v h
    apply Ultrafilter.ext
    intro s
    have e := congrFun (congrArg Subtype.val h) s
    change (if s ∈ u then (1 : ℤ) else 0) = (if s ∈ v then 1 else 0) at e
    split_ifs at e <;> simp_all

variable {Y Z : Type*}

/-- Pushforward by an arbitrary function on discrete spaces. -/
def push (p : X → Y) : measures X →+ measures Y where
  toFun μ := by
    refine ⟨fun s ↦ μ.val (p ⁻¹' s), fun s t d ↦ μ.property.1 _ _ (d.preimage p), ?_⟩
    intro a ha
    obtain ⟨φ, hφ, h⟩ := μ.property.2 (fun i ↦ p ⁻¹' a i)
      fun _ _ hij ↦ (ha hij).preimage p
    refine ⟨φ, hφ, fun s hs ↦ h _ ?_⟩
    rw [← preimage_iUnion]
    exact preimage_mono hs
  map_zero' := rfl
  map_add' _ _ := rfl

/-- Coordinate evaluation commutes with pushforward by taking preimages. -/
theorem continuous_push (p : X → Y) : Continuous (push p) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro s
  exact (continuous_apply (p ⁻¹' s)).comp continuous_subtypeVal

/-- Pushforward respects identity maps. -/
theorem push_id (μ : measures X) : push id μ = μ := rfl

/-- Pushforward respects composition. -/
theorem push_comp (p : X → Y) (q : Y → Z) (μ : measures X) :
    push (q ∘ p) μ = push q (push p μ) := rfl

/-- Point masses give a natural embedding of the ultrafilter space. -/
theorem push_dirac (p : X → Y) (u : Ultrafilter X) :
    push p (dirac u) = dirac (u.map p) := by
  classical
  apply Subtype.ext
  ext s
  change (if p ⁻¹' s ∈ u then (1 : ℤ) else 0) = (if s ∈ u.map p then 1 else 0)
  simp only [Ultrafilter.mem_map]

private theorem chain {Y : Type*} (R : ℕ → Y → Y → Prop)
    (step : ∀ n x, ∃ y, R n x y) (x : Y) :
    ∃ f : ℕ → Y, f 0 = x ∧ ∀ n, R n (f n) (f (n + 1)) := by
  choose g hg using step
  exact ⟨fun n ↦ Nat.rec x g n, rfl, fun n ↦ hg n _⟩

variable (f : ℕ → measures X)

private def Live (S : Set X) : Prop :=
  ∀ k : ℕ, ∃ n ≥ k, ∃ A ⊆ S, (f n).val A ≠ 0

private theorem live_mono {S T : Set X} (h : Live f S) (hst : S ⊆ T) : Live f T := by
  intro k
  obtain ⟨n, hn, a, ha, e⟩ := h k
  exact ⟨n, hn, a, ha.trans hst, e⟩

private theorem split_live {S A : Set X} (h : Live f S) : Live f A ∨ Live f (S \ A) := by
  by_contra! h'
  unfold Live at h'
  push Not at h'
  obtain ⟨⟨i, hi⟩, j, hj⟩ := h'
  obtain ⟨n, hn, B, hb, hnz⟩ := h (max i j)
  apply hnz
  have d : Disjoint (B ∩ A) (B \ A) := disjoint_left.2 fun _ ha hh ↦ hh.2 ha.2
  conv_lhs => rw [← inter_union_sdiff B A]
  rw [(f n).property.1 _ _ d, hi n ((le_max_left _ _).trans hn) _ inter_subset_right,
    hj n ((le_max_right _ _).trans hn) _ (sdiff_subset_sdiff_left hb), add_zero]

variable (hf : ∀ A : Set X, ∀ᶠ n in atTop, (f n).val A = 0)

include hf in
private theorem peel {S : Set X} (h : Live f S) (k : ℕ) :
    ∃ n ≥ k, ∃ A ⊆ S, (f n).val A ≠ 0 ∧ Live f (S \ A) := by
  obtain ⟨i, hi⟩ := eventually_atTop.1 (hf S)
  obtain ⟨n, hn, a, ha, hen⟩ := h (max k i)
  refine ⟨n, (le_max_left _ _).trans hn, ?_⟩
  rcases split_live f (A := a) h with h' | h'
  · refine ⟨S \ a, sdiff_subset, fun he ↦ hen ?_, live_mono f h' ?_⟩
    · have eq := (f n).property.1 a (S \ a) disjoint_sdiff_right
      rwa [union_sdiff_cancel ha, hi n ((le_max_right _ _).trans hn), he, add_zero, eq_comm] at eq
    · exact fun x hx ↦ ⟨ha hx, fun hs ↦ hs.2 hx⟩
  · exact ⟨a, ha, hen, h'⟩

include hf in
private theorem thin_live {S : Set X} (h : Live f S) (g : measures X) :
    ∃ T ⊆ S, Live f T ∧ ∀ A ⊆ T, g.val A = 0 := by
  let Y := {s : Set X // Live f s}
  let R (i : ℕ) (s t : Y) := t.val ⊆ s.val ∧ ∃ n ≥ i, (f n).val (s.val \ t.val) ≠ 0
  have step : ∀ i s, ∃ t, R i s t := by
    intro i s
    obtain ⟨n, hn, a, ha, e, hl⟩ := peel f hf s.property i
    exact ⟨⟨_, hl⟩, sdiff_subset, n, hn, by simpa [ha, sdiff_sdiff_right_self] using e⟩
  obtain ⟨u, hu, hs⟩ := chain R step ⟨S, h⟩
  have hu' : Antitone (fun n ↦ (u n).val) := antitone_nat_of_succ_le fun i ↦ (hs i).1
  let a (i : ℕ) := (u i).val \ (u (i + 1)).val
  have hd {i j : ℕ} (hij : i < j) : Disjoint (a i) (a j) :=
    disjoint_left.2 fun _ hi hj ↦ hi.2 (hu' hij hj.1)
  obtain ⟨φ, hφ, hg⟩ := g.property.2 a fun i j hij ↦
    (lt_or_gt_of_ne hij).elim hd (fun hji ↦ (hd hji).symm)
  refine ⟨_, iUnion_subset (fun i ↦ ?_), ?_, hg⟩
  · have hsub : (u (φ i)).val ⊆ (u 0).val := hu' (Nat.zero_le _)
    rw [hu] at hsub
    exact sdiff_subset.trans hsub
  · intro k
    obtain ⟨i, hi⟩ := (Set.infinite_range_of_injective hφ).exists_gt k
    obtain ⟨j, rfl⟩ := hi.1
    obtain ⟨n, hn, hne⟩ := (hs (φ j)).2
    exact ⟨n, hi.2.le.trans hn, a (φ j), subset_iUnion (fun m ↦ a (φ m)) j, hne⟩

include hf in
/-- A pointwise null sequence eventually vanishes. Build nested intervals of subsets
with a live difference. At each step fix a late nonzero value throughout the new interval.
The union of all lower endpoints lies in all intervals. -/
theorem eventually_zero : ∀ᶠ n in atTop, f n = 0 := by
  by_contra hn
  have hl : Live f univ := by
    rw [eventually_atTop] at hn
    push Not at hn
    intro k
    obtain ⟨n, hnk, he⟩ := hn k
    refine ⟨n, hnk, ?_⟩
    by_contra! h
    exact he (Subtype.ext (funext fun a ↦ h a (subset_univ _)))
  let Y := {p : Set X × Set X // p.1 ⊆ p.2 ∧ Live f (p.2 \ p.1)}
  let R (i : ℕ) (s t : Y) :=
    s.val.1 ⊆ t.val.1 ∧ t.val.2 ⊆ s.val.2 ∧
      ∃ n ≥ i, ∀ a : Set X, t.val.1 ⊆ a → a ⊆ t.val.2 → (f n).val a ≠ 0
  have step : ∀ i s, ∃ t, R i s t := by
    intro i s
    obtain ⟨k, hk⟩ := eventually_atTop.1 (hf s.val.1)
    obtain ⟨n, hn, a, ha, hne, hj⟩ := peel f hf s.property.2 (max i k)
    obtain ⟨b, hb, hbl, hzero⟩ := thin_live f hf hj (f n)
    let l := s.val.1 ∪ a
    have hll : l ⊆ s.val.2 := union_subset s.property.1 (ha.trans sdiff_subset)
    have hbr : b ⊆ (l ∪ b) \ l := by
      intro x hx
      exact ⟨Or.inr hx, fun h ↦ h.elim (hb hx).1.2 (hb hx).2⟩
    refine ⟨⟨(l, l ∪ b), subset_union_left, live_mono f hbl hbr⟩, subset_union_left,
      union_subset hll (hb.trans (sdiff_subset.trans sdiff_subset)),
      n, (le_max_left _ _).trans hn, ?_⟩
    intro t ht hsub
    have hs : t \ l ⊆ b := fun _ h ↦ (hsub h.1).resolve_left h.2
    have d : Disjoint s.val.1 a := disjoint_left.2 fun _ hx hy ↦ (ha hy).2 hx
    have e : (f n).val l ≠ 0 := by
      unfold l
      rw [(f n).property.1 _ _ d, hk n ((le_max_right _ _).trans hn),
        zero_add]
      exact hne
    intro he
    have eq := (f n).property.1 l (t \ l) disjoint_sdiff_right
    rw [union_sdiff_cancel ht, he, hzero _ hs, add_zero] at eq
    exact e eq.symm
  obtain ⟨u, -, hs⟩ := chain R step ⟨(∅, univ), empty_subset _, by simpa using hl⟩
  have hm : Monotone (fun i ↦ (u i).val.1) := monotone_nat_of_le_succ fun i ↦ (hs i).1
  have ha : Antitone (fun i ↦ (u i).val.2) := antitone_nat_of_succ_le fun i ↦ (hs i).2.1
  let A := ⋃ i, (u i).val.1
  obtain ⟨k, hk⟩ := eventually_atTop.1 (hf A)
  obtain ⟨n, hn, he⟩ := (hs k).2.2
  apply he A (subset_iUnion (fun i ↦ (u i).val.1) (k + 1)) _ (hk n hn)
  refine iUnion_subset fun i ↦ ?_
  rcases le_total i (k + 1) with h | h
  · exact (hm h).trans (u _).property.1
  · exact (u i).property.1.trans (ha h)

/-- Membership on each fixed coordinate takes values in a discrete group. -/
theorem seqDiscrete : SequentiallyDiscreteSpace (measures X) := by
  constructor
  intro u x hu
  let v := fun n ↦ u n - x
  have hv : Tendsto v atTop (𝓝 0) := by simpa [v] using hu.sub (tendsto_const_nhds (x := x))
  have h : ∀ A, ∀ᶠ n in atTop, (v n).val A = 0 := by
    intro A
    have ht := ((continuous_apply A).comp continuous_subtypeVal).continuousAt.tendsto.comp hv
    rwa [nhds_discrete, tendsto_pure] at ht
  exact (eventually_zero v h).mono fun _ he ↦ sub_eq_zero.mp he

/-- The topology comes from a topological group. -/
theorem groupStructure : AdmitsTopologicalGroupStructure (measures X) :=
  ⟨inferInstanceAs (Group (Multiplicative (measures X))),
    inferInstanceAs (IsTopologicalGroup (Multiplicative (measures X)))⟩

end TopologyByExample.BetaGroup
