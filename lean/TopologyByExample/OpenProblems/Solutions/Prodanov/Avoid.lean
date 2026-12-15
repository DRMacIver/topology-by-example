/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Algebra.Group.Pointwise.Set.Finite
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# A coarser Hausdorff group topology

We adapt the construction in Section 3 of Taras Banakh,
*A quantitative generalization of Prodanov-Stoyanov Theorem on minimal
Abelian topological groups*, arXiv:1706.05411.

The disjoint-translate argument in `avoid` replaces the use of an invariant mean
to select the next point of the sequence. At stage m we avoid neighborhoods
of finitely many combinations of earlier points, modulo designated subgroups.

The new neighborhoods of zero are sums of an original neighborhood and a set
of combinations whose i-th coefficient is bounded by 2^(i-r), for some fixed r.
We further require the combinations to be small under finitely many abstract
characters. Compactness of the product of the character targets makes some
differences of distinct late terms small in this topology. Their separation
in the original topology ensures that the new one is strictly coarser.

To see why the new topology is Hausdorff, suppose z belongs to every new
neighborhood of zero. Approximate z twice by combinations of the sequence,
using disjoint sets of indices. Their difference is small, hence its initial
sums belong to the designated subgroup. The first approximation is such
an initial sum. Thus z belongs to every designated subgroup, where the local
character hypothesis finally separates it from zero.

This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Function Filter Topology
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.Prodanov
noncomputable section

variable {X : Type} [AddCommGroup X]

private theorem avoid {I : Type} (B : I → Set X) (s : Set I) (hs : s.Finite)
    (h : ∀ i ∈ s, ∀ F : Set X, F.Finite → ∃ a : X, ∀ y ∈ F + B i, y - a ∉ F + B i)
    (F : Set X) (hF : F.Finite) : ∃ x : X, ∀ i ∈ s, x ∉ F + B i := by
  classical
  induction s, hs using Set.Finite.induction_on generalizing F with
  | empty => simp
  | @insert i s hi hs ih =>
    obtain ⟨a, ha⟩ := h i (by simp) F hF
    obtain ⟨x, hx⟩ := ih (fun j hj => h j (mem_insert_of_mem _ hj))
      (F ∪ ({a} + F)) (hF.union ((finite_singleton a).add hF))
    by_cases hx' : x ∈ F + B i
    · refine ⟨x - a, ?_⟩
      rintro j (rfl|hj)
      · exact ha x hx'
      · rintro ⟨u, hu, v, hv, he⟩
        exact hx j hj ⟨a + u, Or.inr ⟨a, rfl, u, hu, rfl⟩, v, hv,
          by dsimp at he ⊢; rw [add_assoc, he]; abel⟩
    · refine ⟨x, ?_⟩
      rintro j (rfl|hj)
      · exact hx'
      · rintro ⟨u, hu, v, hv, rfl⟩
        exact hx j hj ⟨u, Or.inl hu, v, hv, rfl⟩

/-- A region with sparse differences in the direction of a given multiple
cannot cover the group by finitely many translates. -/
private lemma sparse (W : Set X) (k : ℤ)
    (h : ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W - W))
    (A F : Set X) (hA : A.Finite) (hF : F.Finite) :
    ∃ a : X, ∀ y ∈ F + {x | ∃ t ∈ A, t + k • x ∈ W},
      y - a ∉ F + {x | ∃ t ∈ A, t + k • x ∈ W} := by
  have hd := hA.sub (hF.image fun x => k • x)
  obtain ⟨a, ha⟩ := h _ (hd.sub hd)
  refine ⟨a, ?_⟩
  rintro _ ⟨u, hu, v, ⟨t, ht, hv⟩, rfl⟩ ⟨u', hu', v', ⟨t', ht', hv'⟩, he⟩
  change u' + v' = u + v - a at he
  apply ha
  refine ⟨_, ⟨_, ⟨t', ht', _, ⟨u', hu', rfl⟩, rfl⟩, _, ⟨t, ht, _, ⟨u, hu, rfl⟩, rfl⟩, rfl⟩,
    _, ⟨_, hv, _, hv', rfl⟩, ?_⟩
  dsimp
  rw [show a = u + v - (u' + v') by rw [he]; abel, smul_sub, smul_add, smul_add]
  abel

/-- At the mth step, suppress all bounded combinations of earlier terms. -/
private lemma step (W : ℕ → Set X) (H : ℕ → AddSubgroup X)
    (h : ∀ j (k : ℤ), (∀ x : X, k • x ∈ H j) ∨
      ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W j - W j))
    (m : ℕ) (u : Fin m → X) :
    ∃ x : X, ∀ j ≤ m, ∀ k : ℤ, |k| ≤ 2 ^ m → ¬ (∀ y : X, k • y ∈ H j) →
      ∀ f : Fin m → ℤ, (∀ i, |f i| ≤ 2 ^ (i : ℕ)) →
        (∑ i, f i • u i) + k • x ∉ W j := by
  let s : Set (ℕ × ℤ) :=
    {p | p.1 ≤ m ∧ |p.2| ≤ 2 ^ m ∧ ¬ (∀ y : X, p.2 • y ∈ H p.1)}
  have hs : s.Finite := by
    apply ((finite_Iic m).prod (finite_Icc (-(2 : ℤ)^m) (2^m))).subset
    exact fun p hp => ⟨hp.1, abs_le.mp hp.2.1⟩
  let A := (fun f : Fin m → ℤ => ∑ i, f i • u i) ''
    {f | ∀ i : Fin m, f i ∈ Icc (-(2 : ℤ)^(i : ℕ)) (2^(i : ℕ))}
  have hA : A.Finite :=
    (Set.Finite.pi' fun i : Fin m => finite_Icc (-(2 : ℤ)^(i : ℕ)) (2^(i : ℕ))).image _
  let B := fun p : ℕ × ℤ => {x : X | ∃ t ∈ A, t + p.2 • x ∈ W p.1}
  obtain ⟨x, hx⟩ := avoid B s hs (fun p hp F hF =>
    sparse _ p.2 ((h p.1 p.2).resolve_left hp.2.2) A F hA hF) {0} (finite_singleton _)
  refine ⟨x, fun j hj k hk hn f hf hmem => hx (j, k) ⟨hj, hk, hn⟩ ?_⟩
  exact ⟨0, rfl, x, ⟨_, ⟨f, fun i => abs_le.mp (hf i), rfl⟩, hmem⟩, zero_add _⟩

private theorem sequence (W : ℕ → Set X) (H : ℕ → AddSubgroup X)
    (h : ∀ j (k : ℤ), (∀ x : X, k • x ∈ H j) ∨
      ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W j - W j)) :
    ∃ x : ℕ → X, ∀ m j, j ≤ m → ∀ k : ℤ, |k| ≤ 2 ^ m → ¬ (∀ y : X, k • y ∈ H j) →
      ∀ f : ℕ → ℤ, (∀ i, |f i| ≤ 2 ^ i) →
        (∑ i ∈ Finset.range m, f i • x i) + k • x m ∉ W j := by
  let pick (m : ℕ) (g : (i : ℕ) → i < m → X) :=
    (step W H h m fun i => g i.val i.isLt).choose
  let x (m : ℕ) : X := Nat.strongRecOn m pick
  refine ⟨x, fun m j hj k hk hn f hf => ?_⟩
  have he : x m = pick m (fun i _ => x i) := Nat.strongRecOn_eq pick m
  rw [he, ← Fin.sum_univ_eq_sum_range]
  exact (step W H h m (fun i => x i)).choose_spec j hj k hk hn (fun i => f i)
    (fun i => hf i)

private def short (r : ℕ) (f : ℕ → ℤ) := ∀ i : ℕ, |f i| * 2^r ≤ 2^i

private def box (x : ℕ → X) (r : ℕ) : Set X :=
  {y | ∃ (m : ℕ) (f : ℕ → ℤ), short r f ∧ y = ∑ i ∈ Finset.range m, f i • x i}

private lemma box_anti (x : ℕ → X) : Antitone (box x) := by
  rintro r s hrs _ ⟨m, f, hf, rfl⟩
  exact ⟨m, f, fun i => (mul_le_mul_of_nonneg_left
    (pow_le_pow_right₀ (by decide : (1 : ℤ) ≤ 2) hrs) (abs_nonneg _)).trans (hf i), rfl⟩

private lemma box_padding {x : ℕ → X} {r n m : ℕ} {f : ℕ → ℤ} (hf : short r f) (hn : n ≤ m) :
    ∃ g, short r g ∧ (∑ i ∈ Finset.range n, g i • x i) = (∑ i ∈ Finset.range n, f i • x i) ∧
      (∑ i ∈ Finset.range n, f i • x i) =
      ∑ i ∈ Finset.range m, g i • x i := by
  refine ⟨fun i => if i < n then f i else 0, fun i => ?_, ?_, ?_⟩
  · dsimp
    split
    · exact hf i
    · simp
  · exact Finset.sum_congr rfl fun i hi => by simp [Finset.mem_range.mp hi]
  · simp only [ite_smul, zero_smul, ← Finset.sum_filter]
    congr 1
    ext i
    simp
    omega

private lemma box_sub {x : ℕ → X} {r : ℕ} {y z : X}
    (hy : y ∈ box x (r + 1)) (hz : z ∈ box x (r + 1)) : y - z ∈ box x r := by
  obtain ⟨m, f, hf, rfl⟩ := hy
  obtain ⟨n, g, hg, rfl⟩ := hz
  obtain ⟨u, hu, _, heu⟩ := box_padding (x := x) hf (le_max_left m n)
  obtain ⟨v, hv, _, hev⟩ := box_padding (x := x) hg (le_max_right m n)
  refine ⟨max m n, fun i => u i - v i, fun i => ?_, ?_⟩
  · refine (mul_le_mul_of_nonneg_right (abs_sub _ _) (by positivity : (0 : ℤ) ≤ 2^r)).trans ?_
    have ha := hu i
    have hb := hv i
    rw [pow_succ] at ha hb
    linarith
  · simp only [heu, hev, sub_smul, Finset.sum_sub_distrib]

private lemma box_mem (x : ℕ → X) {r i : ℕ} (hi : r ≤ i) : x i ∈ box x r := by
  refine ⟨i+1, fun j => if i = j then 1 else 0, fun j => ?_, ?_⟩
  · by_cases hj : i = j
    · subst j
      simpa using pow_le_pow_right₀ (by decide : (1 : ℤ) ≤ 2) hi
    · simp [hj]
  · simp [ite_smul]

private lemma box_zero (x : ℕ → X) (r : ℕ) : 0 ∈ box x r :=
  ⟨0, fun _ => 0, fun _ => by simp, by simp⟩

private lemma box_escape (W : ℕ → Set X) (H : ℕ → AddSubgroup X)
    (h : ∀ j (k : ℤ), (∀ x : X, k • x ∈ H j) ∨
      ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W j - W j))
    (hW : ∀ j, ∀ y ∈ W j, ∀ z ∈ H j, y - z ∈ W j) (j₀ : ℕ) (hn : H j₀ ≠ ⊤) :
    ∃ x : ℕ → X, (∀ n m, j₀ ≤ m → n < m → x m - x n ∉ W j₀) ∧
      ∀ j m f, short j f → (∑ i ∈ Finset.range m, f i • x i) ∈ W j →
        ∀ n ≤ m, (∑ i ∈ Finset.range n, f i • x i) ∈ H j := by
  obtain ⟨x, hx⟩ := sequence W H h
  refine ⟨x, ?_, ?_⟩
  · intro n m hm hnm
    have ho : ¬ (∀ y : X, (1 : ℤ) • y ∈ H j₀) := by
      intro ha
      exact hn (top_unique fun y _ => by simpa using ha y)
    have he := hx m j₀ hm 1 (by simpa using one_le_pow₀ (n := m) (by decide : (1 : ℤ) ≤ 2))
      ho (fun i => if n = i then -1 else 0) (by
        intro i
        split
        · simpa using one_le_pow₀ (n := i) (by decide : (1 : ℤ) ≤ 2)
        · simp)
    simpa [ite_smul, hnm, sub_eq_neg_add] using he
  · intro j m f hf
    have hbound (i : ℕ) : |f i| ≤ 2 ^ i := by
      have ho : (1 : ℤ) ≤ 2^j := one_le_pow₀ (by decide)
      exact (le_mul_of_one_le_right (abs_nonneg _) ho).trans (hf i)
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Finset.sum_range_succ]
      intro he
      by_cases hall : ∀ y : X, f m • y ∈ H j
      · have hh := hW j _ he _ (hall (x m))
        rw [add_sub_cancel_right] at hh
        intro n hn
        rcases Nat.eq_or_lt_of_le hn with rfl|hlt
        · rw [Finset.sum_range_succ]
          exact (H j).add_mem (ih hh m le_rfl) (hall (x m))
        · exact ih hh n (Nat.le_of_lt_succ hlt)
      · exfalso
        have hne : f m ≠ 0 := fun heq => hall fun y => by simp [heq]
        have hn1 : 1 ≤ |f m| := by have := abs_pos.mpr hne; omega
        have hj : j ≤ m := by
          by_contra! hlt
          exact (pow_lt_pow_right₀ (by decide : (1 : ℤ) < 2) hlt).not_ge
            ((le_mul_of_one_le_left (by positivity) hn1).trans (hf m))
        exact hx m j hj _ (hbound m) hall f hbound he


private lemma short_zero {r : ℕ} {f : ℕ → ℤ} (hf : short r f) {i : ℕ} (hi : i < r) :
    f i = 0 := by
  by_contra hh
  have hn1 : 1 ≤ |f i| := by have := abs_pos.mpr hh; omega
  exact (pow_lt_pow_right₀ (by decide : (1 : ℤ) < 2) hi).not_ge
    ((le_mul_of_one_le_left (by positivity) hn1).trans (hf i))

private lemma box_prefix {x : ℕ → X} {j : ℕ} {W : Set X} {H : AddSubgroup X}
    (he : ∀ m f, short j f → (∑ i ∈ Finset.range m, f i • x i) ∈ W →
      ∀ n ≤ m, (∑ i ∈ Finset.range n, f i • x i) ∈ H)
    {y : X} (hy : y ∈ box x (j + 1)) :
    ∃ r, ∀ z ∈ box x r, y - z ∈ W → y ∈ H := by
  obtain ⟨m, f, hf, rfl⟩ := hy
  refine ⟨max m (j + 1), ?_⟩
  rintro _ ⟨n, g, hg, rfl⟩ hmem
  obtain ⟨u, hu, huu, heu⟩ := box_padding (x := x) hf (le_max_left m n)
  obtain ⟨v, hv, _, hev⟩ := box_padding (x := x) hg (le_max_right m n)
  have hv' : short (j + 1) v := fun i => (mul_le_mul_of_nonneg_left
    (pow_le_pow_right₀ (by decide : (1 : ℤ) ≤ 2) (le_max_right m (j + 1))) (abs_nonneg _)).trans
    (hv i)
  have hs : short j (fun i => u i - v i) := by
    intro i
    refine (mul_le_mul_of_nonneg_right (abs_sub _ _) (by positivity : (0 : ℤ) ≤ 2^j)).trans ?_
    have ha := hu i
    have hb := hv' i
    rw [pow_succ] at ha hb
    linarith
  rw [← huu]
  convert he (max m n) _ hs (by simpa only [heu, hev, sub_smul, Finset.sum_sub_distrib]
    using hmem) m (le_max_left m n) using 1
  apply Finset.sum_congr rfl
  intro i hi
  simp [short_zero hv ((Finset.mem_range.mp hi).trans_le (le_max_left _ _))]

private lemma box_add {x : ℕ → X} {r : ℕ} {y z : X}
    (hy : y ∈ box x (r + 2)) (hz : z ∈ box x (r + 2)) : y + z ∈ box x r := by
  have h := box_sub (box_anti x (Nat.le_succ _) hy) (box_sub (box_zero x _) hz)
  simpa using h

private lemma t2_of_sep [TopologicalSpace X] [IsTopologicalAddGroup X]
    (h : ∀ x : X, (∀ U ∈ 𝓝 (0 : X), x ∈ U) → x = 0) : T2Space X := by
  apply IsTopologicalAddGroup.t2Space_iff_zero_closed.mpr
  rw [← closure_subset_iff_isClosed]
  intro x hx
  have hs : (0 : X) ⤳ x := specializes_iff_mem_closure.mpr hx
  have h' : (-x) ⤳ (0 : X) := by simpa using hs.add (specializes_refl (-x))
  have hh := h (-x) fun U hU => mem_of_mem_nhds (h' hU)
  simpa using hh

private lemma near_sub [TopologicalSpace X] [IsTopologicalAddGroup X] (x : X)
    {W : Set X} (hW : W ∈ 𝓝 (0 : X)) :
    ∃ U ∈ 𝓝 x, ∀ u ∈ U, ∀ v ∈ U, u - v ∈ W := by
  have ht := (continuous_fst.sub continuous_snd).tendsto (x, x)
  change Tendsto (fun p : X × X => p.1 - p.2) (𝓝 (x, x)) (𝓝 (x - x)) at ht
  rw [sub_self, nhds_prod_eq] at ht
  obtain ⟨U, hU, V, hV, h⟩ := mem_prod_iff.mp (ht hW)
  exact ⟨U ∩ V, inter_mem hU hV, fun u hu v hv => h (a := (u, v)) ⟨hu.1, hv.2⟩⟩

variable [t : TopologicalSpace X] [IsTopologicalAddGroup X]

private abbrev T := AddCircle (1 : ℝ)
private abbrev B (X : Type) [AddCommGroup X] := (X →+ T) → T
private def b : X →+ B X := AddMonoidHom.pi id

private def basic (x : ℕ → X) (r : ℕ) (U : Set X) (V : Set (B X)) :=
  U + (box x r ∩ b ⁻¹' V)

@[instance_reducible] private def basis (x : ℕ → X) : AddGroupFilterBasis X := by
  refine addGroupFilterBasisOfComm
    {S | ∃ (r : ℕ) (U : Set X) (V : Set (B X)), U ∈ 𝓝 0 ∧ V ∈ 𝓝 0 ∧ S = basic x r U V}
    ⟨_, 0, univ, univ, univ_mem, univ_mem, rfl⟩ ?_ ?_ ?_ ?_
  · rintro _ _ ⟨r, U, V, hU, hV, rfl⟩ ⟨s, U', V', hU', hV', rfl⟩
    refine ⟨_, ⟨max r s, U ∩ U', V ∩ V', inter_mem hU hU', inter_mem hV hV', rfl⟩, ?_⟩
    rintro _ ⟨u, hu, y, ⟨hy, hb⟩, rfl⟩
    exact ⟨add_mem_add hu.1 ⟨box_anti x (le_max_left r s) hy, hb.1⟩,
      add_mem_add hu.2 ⟨box_anti x (le_max_right r s) hy, hb.2⟩⟩
  · rintro _ ⟨r, U, V, hU, hV, rfl⟩
    exact ⟨0, mem_of_mem_nhds hU, 0, ⟨box_zero x r, by
      change b (0 : X) ∈ V
      rw [map_zero]
      exact mem_of_mem_nhds hV⟩, zero_add _⟩
  · rintro _ ⟨r, U, V, hU, hV, rfl⟩
    obtain ⟨A, hA, ha⟩ := exists_nhds_zero_half hU
    obtain ⟨C, hC, hc⟩ := exists_nhds_zero_half hV
    refine ⟨_, ⟨r+2, A, C, hA, hC, rfl⟩, ?_⟩
    rintro _ ⟨_, ⟨u, hu, y, ⟨hy, hb⟩, rfl⟩, _, ⟨u', hu', y', ⟨hy', hb'⟩, rfl⟩, rfl⟩
    refine ⟨_, ha _ hu _ hu', _, ⟨box_add hy hy', ?_⟩, ?_⟩
    · change b (y + y') ∈ V
      rw [map_add]
      exact hc _ hb _ hb'
    · dsimp
      abel
  · rintro _ ⟨r, U, V, hU, hV, rfl⟩
    have hc (Y : Type) [AddCommGroup Y] [TopologicalSpace Y] [IsTopologicalAddGroup Y] :
        Tendsto (fun y : Y => -y) (𝓝 0) (𝓝 0) := by simpa using continuous_neg.tendsto (0 : Y)
    refine ⟨_, ⟨r+1, _, _, hc X hU, hc (B X) hV, rfl⟩, ?_⟩
    rintro _ ⟨u, hu, y, ⟨hy, hb⟩, rfl⟩
    refine ⟨-u, hu, -y, ⟨?_, ?_⟩, ?_⟩
    · simpa using box_sub (box_zero x _) hy
    · change b (-y) ∈ V
      rw [map_neg]
      exact hb
    · dsimp
      abel

private lemma weaker (x : ℕ → X) : t ≤ (basis x).topology := by
  rw [le_iff_nhds]
  intro z S hS
  obtain ⟨_, ⟨r, U, V, hU, hV, rfl⟩, h⟩ := ((basis x).nhds_hasBasis z).mem_iff.mp hS
  have ht : (fun u => z + u) '' U ∈ 𝓝 z := by
    rw [← add_zero z, ← map_add_left_nhds]
    simpa using image_mem_map (m := fun u => z + u) hU
  refine mem_of_superset ht ((image_mono ?_).trans h)
  intro u hu
  refine ⟨u, hu, 0, ⟨box_zero x r, ?_⟩, add_zero _⟩
  change b (0 : X) ∈ V
  rw [map_zero]
  exact mem_of_mem_nhds hV

private lemma strict (x : ℕ → X) (W : Set X) (hW : W ∈ 𝓝 (0 : X))
    (j₀ : ℕ) (h : ∀ n m, j₀ ≤ m → n < m → x m - x n ∉ W) :
    (basis x).topology ≠ t := by
  intro he
  have hW' : W ∈ @nhds X (basis x).topology 0 := he.symm ▸ hW
  obtain ⟨_, ⟨r, U, V, hU, hV, rfl⟩, hsub⟩ :=
    (basis x).nhds_zero_hasBasis.mem_iff.mp hW'
  have ht : ∃ y, MapClusterPt y atTop (fun n => b (x n)) :=
    exists_clusterPt_of_compactSpace _
  obtain ⟨y, hy⟩ := ht
  obtain ⟨A, hA, ha⟩ := near_sub y hV
  have hf := mapClusterPt_iff_frequently.mp hy A hA
  obtain ⟨n, hn, hnr⟩ := (hf.and_eventually (eventually_ge_atTop (r + 1))).exists
  obtain ⟨m, hm, hmn, hj⟩ := (hf.and_eventually
    ((eventually_gt_atTop n).and (eventually_ge_atTop j₀))).exists
  apply h n m hj hmn
  refine hsub ⟨0, mem_of_mem_nhds hU, x m - x n,
    ⟨box_sub (box_mem x (hnr.trans hmn.le)) (box_mem x hnr), ?_⟩, zero_add _⟩
  change b (x m - x n) ∈ V
  rw [map_sub]
  exact ha _ hm _ hn

private lemma nearby (x : ℕ → X) (z : X)
    (hz : ∀ S ∈ @nhds X (basis x).topology 0, z ∈ S) (r : ℕ)
    {U : Set X} (hU : U ∈ 𝓝 z) {V : Set (B X)} (hV : V ∈ 𝓝 0) :
    ∃ y ∈ U, y ∈ box x r ∧ b y ∈ V := by
  have ht : Tendsto (fun u : X => z - u) (𝓝 0) (𝓝 z) := by
    simpa using (continuous_const (y := z) |>.tendsto (0 : X)).sub (tendsto_id (x := 𝓝 0))
  have h : basic x r ((fun u => z - u) ⁻¹' U) V ∈ basis x := ⟨r, _, _, ht hU, hV, rfl⟩
  obtain ⟨u, hu, y, ⟨hy, hb⟩, he⟩ := hz _ ((basis x).mem_nhds_zero h)
  change z - u ∈ U at hu
  change u + y = z at he
  rw [← he, add_sub_cancel_left] at hu
  exact ⟨y, hu, hy, hb⟩

private lemma hausdorff (x : ℕ → X) (H : ℕ → AddSubgroup X)
    (hc : ∀ j, IsClosed (H j : Set X)) (W : ℕ → Set X) (hw : ∀ j, W j ∈ 𝓝 0)
    (he : ∀ j m f, short j f → (∑ i ∈ Finset.range m, f i • x i) ∈ W j →
      ∀ n ≤ m, (∑ i ∈ Finset.range n, f i • x i) ∈ H j)
    (hchar : ∀ z : X, (∀ i, z ∈ H i) → z ≠ 0 →
      ∃ (j : ℕ) (U : Set X) (χ : X →+ T) (V : Set T),
        U ∈ 𝓝 z ∧ V ∈ 𝓝 0 ∧ ∀ y ∈ H j, y ∈ U → χ y ∉ V) :
    @T2Space X (basis x).topology := by
  refine @t2_of_sep X _ (basis x).topology (basis x).isTopologicalAddGroup ?_
  intro z hz
  have hin (j : ℕ) : z ∈ H j := by
    apply (hc j).closure_subset
    rw [mem_closure_iff_nhds]
    intro A hA
    obtain ⟨C, hC, hcc⟩ := near_sub z (hw j)
    obtain ⟨y, hy, hbox, _⟩ := nearby x z hz (j + 1) (inter_mem hA hC) univ_mem
    obtain ⟨r, hr⟩ := box_prefix (he j) hbox
    obtain ⟨w, hw', hwbox, _⟩ := nearby x z hz r hC univ_mem
    exact ⟨y, hy.1, hr w hwbox (hcc _ hy.2 _ hw')⟩
  by_contra hne
  obtain ⟨j, U, χ, V, hU, hV, hsep⟩ := hchar z hin hne
  obtain ⟨C, hC, hcc⟩ := near_sub z (hw j)
  have hv := (continuous_apply (A := fun _ : X →+ T => T) χ).tendsto (0 : B X) hV
  obtain ⟨y, hy, hbox, hb⟩ := nearby x z hz (j + 1) (inter_mem hU hC) hv
  obtain ⟨r, hr⟩ := box_prefix (he j) hbox
  obtain ⟨w, hw', hwbox, _⟩ := nearby x z hz r hC univ_mem
  exact hsep y (hr w hwbox (hcc _ hy.2 _ hw')) hy.1 hb

/-- An abelian group admits a strictly coarser Hausdorff topology if a sequence of
subgroups and identity neighborhoods separates multiples as below, provided characters
of the abstract group distinguish the points in the intersection locally. -/
public theorem coarser (H : ℕ → AddSubgroup X)
    (hc : ∀ j, IsClosed (H j : Set X)) (W : ℕ → Set X) (hw : ∀ j, W j ∈ 𝓝 0)
    (h : ∀ j (k : ℤ), (∀ x : X, k • x ∈ H j) ∨
      ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W j - W j))
    (hW : ∀ j, ∀ y ∈ W j, ∀ z ∈ H j, y - z ∈ W j) (j₀ : ℕ) (hn : H j₀ ≠ ⊤)
    (hchar : ∀ z : X, (∀ i, z ∈ H i) → z ≠ 0 →
      ∃ (j : ℕ) (U : Set X) (χ : X →+ AddCircle (1 : ℝ)) (V : Set (AddCircle (1 : ℝ))),
        U ∈ 𝓝 z ∧ V ∈ 𝓝 0 ∧ ∀ y ∈ H j, y ∈ U → χ y ∉ V) :
    ∃ t' : TopologicalSpace X, t ≤ t' ∧ @IsTopologicalAddGroup X t' _ ∧ @T2Space X t' ∧ t' ≠ t := by
  obtain ⟨x, hx, he⟩ := box_escape W H h hW j₀ hn
  exact ⟨(basis x).topology, weaker x, (basis x).isTopologicalAddGroup,
    hausdorff x H hc W hw he hchar, strict x _ (hw j₀) j₀ hx⟩

end
end TopologyByExample.OpenProblems.Solutions.Prodanov
