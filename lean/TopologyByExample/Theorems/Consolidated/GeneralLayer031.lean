/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Complex.OperatorNorm
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.MeasureTheory.MeasurableSpace.Card
public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer031`

DAG-level domain-clustered bundle of 11 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: FilippovPlane/ProjectedPaths.lean
section _Consolidated_001

/-!
# Countable images of maps with continuous approach directions

Suppose the direction of approach to each point of a planar image extends continuously
across its preimage. Near each parameter, one of the four signed Cartesian coordinates
has a strict minimum at the projected point. A countable basis bounds the number of
such distinct minimizers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FilippovPlane

private theorem countable_range_of_local_minima {T Y ι : Type*} [TopologicalSpace T]
    [SecondCountableTopology T] [Countable ι] (f : T → Y) (g : ι → Y → ℝ)
    (hm : ∀ t, ∃ i, ∀ᶠ u in 𝓝 t, f u ≠ f t → g i (f t) < g i (f u)) :
    (range f).Countable := by
  classical
  obtain ⟨B, hB⟩ := exists_seq_basis T
  have chooseMin (z : range f) : ∃ (i : ι) (n : ℕ),
      z.val ∈ f '' B n ∧ ∀ w ∈ f '' B n, w ≠ z.val → g i z.val < g i w := by
    obtain ⟨t, ht⟩ := z.property
    obtain ⟨i, hi⟩ := hm t
    obtain ⟨U, ⟨n, rfl⟩, htU, hU⟩ := hB.mem_nhds_iff.mp hi
    refine ⟨i, n, ⟨t, htU, ht⟩, ?_⟩
    rintro _ ⟨u, hu, rfl⟩
    simpa only [← ht, mem_ofPred_eq] using hU hu
  choose i n hmem hmin using chooseMin
  apply Set.countable_coe_iff.mp
  apply (show Function.Injective (fun z : range f ↦ (i z, n z)) from ?_).countable
  intro z w he
  have hi := congrArg Prod.fst he
  have hn := congrArg Prod.snd he
  change i z = i w at hi
  change n z = n w at hn
  apply Subtype.ext
  by_contra h
  have h₁ := hmin z w.val (hn.symm ▸ hmem w) (Ne.symm h)
  have h₂ := hmin w z.val (hn ▸ hmem z) h
  rw [hi] at h₁
  exact (lt_asymm h₁ h₂)

private noncomputable def axes : Fin 4 → ℂ →L[ℝ] ℝ :=
  ![Complex.reCLM, -Complex.reCLM, Complex.imCLM, -Complex.imCLM]

private theorem exists_positive_axis (d : Circle) : ∃ i, 0 < axes i d := by
  by_contra! h
  have h₀ := h 0
  have h₁ := h 1
  have h₂ := h 2
  have h₃ := h 3
  change (d : ℂ).re ≤ 0 at h₀
  change -(d : ℂ).re ≤ 0 at h₁
  change (d : ℂ).im ≤ 0 at h₂
  change -(d : ℂ).im ≤ 0 at h₃
  have hd : (d : ℂ) = 0 := Complex.ext (by simp; linarith) (by simp; linarith)
  exact d.coe_ne_zero hd

/-- A planar image of a second-countable space is countable if every direction map extends
continuously to parameters projecting onto its centre. -/
theorem countable_range_of_approach_directions {T : Type*} [TopologicalSpace T]
    [SecondCountableTopology T] (f : T → ℂ) (d : ℂ → T → Circle)
    (hc : ∀ a, Continuous (d a))
    (hd : ∀ a t, f t ≠ a → (d a t : ℂ) = (f t - a) / (‖f t - a‖ : ℂ)) :
    (range f).Countable := by
  apply countable_range_of_local_minima (g := fun i z ↦ axes i z)
  intro t
  obtain ⟨i, hi⟩ := exists_positive_axis (d (f t) t)
  refine ⟨i, ?_⟩
  have hc' := (axes i).continuous.comp (continuous_subtypeVal.comp (hc (f t)))
  filter_upwards [(hc'.tendsto t).eventually (Ioi_mem_nhds hi)] with u hu
  intro hn
  have hp := norm_pos_iff.mpr (sub_ne_zero.mpr hn)
  have he : f u - f t = ‖f u - f t‖ • (d (f t) u : ℂ) := by
    rw [hd _ _ hn, Complex.real_smul]
    field_simp [Complex.ofReal_ne_zero.mpr hp.ne']
  have hv := congrArg (axes i) he
  rw [map_sub, map_smul, smul_eq_mul] at hv
  exact sub_pos.mp (hv.symm ▸ mul_pos hp hu)

end TopologyByExample.FilippovPlane

end

end _Consolidated_001

-- Source: MarkovWitness/RowGroup.lean
section _Consolidated_002

/-!
# A group built from a grid of involutions

The first coordinate is a finitely supported vector on a countable grid. The second
assigns a finitely supported function to each row, with no bound on the number of rows
used. The final coordinate lies in the field with two elements. A bilinear form
defines the multiplication and makes two distinct basis elements in the same row
fail to commute by a fixed central element.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness

noncomputable section

/-- The central coordinate field. -/
abbrev K := ZMod 2
/-- The countable grid indexing the involutions. -/
abbrev I := ℕ × ℕ
/-- Finitely supported vectors on the grid. -/
abbrev V := I →₀ K
/-- Row functions with finite support in each row. -/
abbrev T := ℕ → (ℕ →₀ K)
/-- The additive base of the central extension. -/
abbrev P := V × T

/-- A strictly upper triangular form in each row of the grid. -/
def triangular (i j : I) : K := if i.1 = j.1 ∧ i.2 < j.2 then 1 else 0

/-- The linear functional on grid vectors associated with a base point. -/
def kernel (p : P) : I → K :=
  Finsupp.linearCombination K triangular p.1 + fun i => p.2 i.1 i.2

/-- The bilinear term in the central coordinate of the group law. -/
def coc (p q : P) : K := Finsupp.bilinearCombination K K (kernel p) q.1

@[simp] theorem kernel_zero : kernel 0 = 0 := by ext; simp [kernel]
@[simp] theorem kernel_add (p q : P) : kernel (p + q) = kernel p + kernel q := by
  ext; simp only [kernel, Prod.fst_add, map_add, Prod.snd_add, Pi.add_apply, Finsupp.coe_add]; abel

@[simp] theorem coc_zero_left (p : P) : coc 0 p = 0 := by simp [coc]
@[simp] theorem coc_zero_right (p : P) : coc p 0 = 0 := by simp [coc]
@[simp] theorem coc_add_left (p q r : P) : coc (p + q) r = coc p r + coc q r := by
  unfold coc
  rw [kernel_add, map_add]; rfl
@[simp] theorem coc_add_right (p q r : P) : coc p (q + r) = coc p q + coc p r := by
  simp only [coc, Finsupp.bilinearCombination_apply, Prod.fst_add, map_add]
@[simp] theorem coc_neg_left (p q : P) : coc (-p) q = -coc p q := by
  apply eq_neg_of_add_eq_zero_left
  rw [← coc_add_left, neg_add_cancel, coc_zero_left]

/-- The group carrier with its additive base and central coordinate. -/
@[ext] structure G where
  /-- The grid vector and the family of row functions. -/
  p : P
  /-- The central coordinate in the two-element field. -/
  z : K

/-- Multiplication twisted by the bilinear form. -/
def op (a b : G) : G := ⟨a.p + b.p, a.z + b.z + coc a.p b.p⟩
/-- The group identity. -/
def idG : G := ⟨0, 0⟩
/-- The group inverse. -/
def rev (a : G) : G := ⟨-a.p, -a.z + coc a.p a.p⟩

instance : Group G where
  mul := op
  one := idG
  inv := rev
  mul_assoc a b c := by
    change op (op a b) c = op a (op b c)
    apply G.ext <;> simp only [op, coc_add_left, coc_add_right] <;> abel
  one_mul a := by change op idG a = a; apply G.ext <;> simp [op, idG]
  mul_one a := by change op a idG = a; apply G.ext <;> simp [op, idG]
  inv_mul_cancel a := by
    change op (rev a) a = idG
    apply G.ext <;> simp only [op, rev, idG, coc_neg_left] <;> abel

@[simp] theorem mul_p (a b : G) : (a * b).p = a.p + b.p := rfl
@[simp] theorem mul_z (a b : G) : (a * b).z = a.z + b.z + coc a.p b.p := rfl
@[simp] theorem one_p : (1 : G).p = 0 := rfl
@[simp] theorem one_z : (1 : G).z = 0 := rfl

/-- The involution at a grid point. -/
def a (i : I) : G := ⟨(Finsupp.single i 1, 0), 0⟩
/-- The nonidentity central element with zero base coordinates. -/
def marker : G := ⟨0, 1⟩
/-- The group element encoding the chosen row functions. -/
def tester (t : T) : G := ⟨(0, t), 0⟩
/-- The set of grid involutions. -/
def A : Set G := Set.range a

theorem marker_ne : marker ≠ 1 := by
  intro h
  exact one_ne_zero (congrArg G.z h)

@[simp] theorem coc_a (i j : I) : coc (a i).p (a j).p = triangular i j := by
  simp only [coc, kernel, a, Finsupp.linearCombination_single, one_smul, Pi.zero_apply,
      Finsupp.coe_zero, Finsupp.bilinearCombination_apply, Pi.add_apply, add_zero, smul_eq_mul,
      one_mul]

theorem a_invol (i : I) : a i * a i = 1 := by
  apply G.ext
  · apply Prod.ext
    · change Finsupp.single i (1 : K) + Finsupp.single i 1 = 0
      rw [← Finsupp.single_add, show (1 : K)+1 = 0 by decide, Finsupp.single_zero]
    · simp only [a, mul_p, Prod.mk_add_mk, add_zero, one_p, Prod.snd_zero]
  · simp only [a, mul_z, add_zero, coc, kernel, Finsupp.linearCombination_single, one_smul,
      Pi.zero_apply, Finsupp.coe_zero, Finsupp.bilinearCombination_apply, Pi.add_apply, triangular,
      lt_self_iff_false, and_false, ↓reduceIte, smul_eq_mul, mul_zero, one_z]

theorem one_not_mem : 1 ∉ A := by
  rintro ⟨i, h⟩
  have e := congrArg (fun (x : G) => x.p.1 i) h
  simp only [a, Finsupp.single_eq_same, one_p, Prod.fst_zero, Finsupp.coe_zero, Pi.zero_apply,
      one_ne_zero] at e

theorem row_pair {n i j : ℕ} (h : i < j) :
    a (n, i) * a (n, j) = marker * (a (n, j) * a (n, i)) := by
  apply G.ext
  · simp [marker, add_comm]
  · simp [marker, triangular, h, Nat.not_lt_of_ge h.le, a, coc, kernel]

theorem tester_pair (t : T) (x : G) :
    tester t * x = marker * (x * tester t) ↔
      Finsupp.linearCombination K (fun i : I => t i.1 i.2) x.p.1 = 1 := by
  constructor
  · intro h
    have hz := congrArg G.z h
    simp [tester, marker, coc, kernel, show (fun _ : I => (0:K)) = 0 from rfl] at hz
    simpa [add_comm] using hz
  · intro h
    apply G.ext
    · simp [tester, marker, add_comm]
    · simp [tester, marker, coc, kernel, h, add_comm, show (fun _ : I => (0:K)) = 0 from rfl]
end
end TopologyByExample.OpenProblems.Solutions.MarkovWitness

end

end _Consolidated_002

-- Source: Prodanov/Avoid.lean
section _Consolidated_003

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
  | empty => simp only [mem_empty_iff_false, IsEmpty.forall_iff, implies_true, exists_const]
  | @insert i s hi hs ih =>
    obtain ⟨a, ha⟩ := h i (by simp only [mem_insert_iff, true_or]) F hF
    obtain ⟨x, hx⟩ := ih (fun j hj => h j (mem_insert_of_mem _ hj))
      (F ∪ ({a} + F)) (hF.union ((finite_singleton a).add hF))
    by_cases hx' : x ∈ F + B i
    · refine ⟨x - a, ?_⟩
      rintro j (rfl|hj)
      · exact ha x hx'
      · rintro ⟨u, hu, v, hv, he⟩
        exact hx j hj ⟨a + u, Or.inr ⟨a, rfl, u, hu, rfl⟩, v, hv,
          by dsimp only at he ⊢; rw [add_assoc, he]; abel⟩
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
  dsimp only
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
  · dsimp only
    split
    · exact hf i
    · simp only [abs_zero, zero_mul, Nat.ofNat_nonneg, pow_nonneg]
  · exact Finset.sum_congr rfl fun i hi => by simp only [Finset.mem_range.mp hi, ↓reduceIte]
  · simp only [ite_smul, zero_smul, ← Finset.sum_filter]
    congr 1
    ext i
    simp only [Finset.mem_range, Finset.mem_filter, iff_and_self]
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
      simpa only [↓reduceIte, abs_one, one_mul] using pow_le_pow_right₀ (by decide : (1 : ℤ) ≤ 2) hi
    · simp only [hj, ↓reduceIte, abs_zero, zero_mul, Nat.ofNat_nonneg, pow_nonneg]
  · simp only [ite_smul, one_smul, zero_smul, Finset.sum_ite_eq, Finset.mem_range,
      lt_add_iff_pos_right, Order.lt_one_iff, ↓reduceIte]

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
      exact hn (top_unique fun y _ => by simpa only [one_smul] using ha y)
    have he := hx m j₀ hm 1 (by simpa using one_le_pow₀ (n := m) (by decide : (1 : ℤ) ≤ 2))
      ho (fun i => if n = i then -1 else 0) (by
        intro i
        split
        · simpa only [Int.reduceNeg, abs_neg,
            abs_one] using one_le_pow₀ (n := i) (by decide : (1 : ℤ) ≤ 2)
        · simp only [abs_zero, Nat.ofNat_nonneg, pow_nonneg])
    simpa only [sub_eq_neg_add, Int.reduceNeg, ite_smul, neg_smul, one_smul, zero_smul,
        Finset.sum_ite_eq, Finset.mem_range, hnm, ↓reduceIte] using he
  · intro j m f hf
    have hbound (i : ℕ) : |f i| ≤ 2 ^ i := by
      have ho : (1 : ℤ) ≤ 2^j := one_le_pow₀ (by decide)
      exact (le_mul_of_one_le_right (abs_nonneg _) ho).trans (hf i)
    induction m with
    | zero => simp only [Finset.range_zero, Finset.sum_empty, nonpos_iff_eq_zero, forall_eq,
        zero_mem, implies_true]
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
        have hne : f m ≠ 0 := fun heq => hall fun y => by simp only [heq, zero_smul, zero_mem]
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
  simp only [short_zero hv ((Finset.mem_range.mp hi).trans_le (le_max_left _ _)), sub_zero]

private lemma box_add {x : ℕ → X} {r : ℕ} {y z : X}
    (hy : y ∈ box x (r + 2)) (hz : z ∈ box x (r + 2)) : y + z ∈ box x r := by
  have h := box_sub (box_anti x (Nat.le_succ _) hy) (box_sub (box_zero x _) hz)
  simpa only [zero_sub, sub_neg_eq_add] using h

private lemma t2_of_sep [TopologicalSpace X] [IsTopologicalAddGroup X]
    (h : ∀ x : X, (∀ U ∈ 𝓝 (0 : X), x ∈ U) → x = 0) : T2Space X := by
  apply IsTopologicalAddGroup.t2Space_iff_zero_closed.mpr
  rw [← closure_subset_iff_isClosed]
  intro x hx
  have hs : (0 : X) ⤳ x := specializes_iff_mem_closure.mpr hx
  have h' : (-x) ⤳ (0 : X) := by simpa only [zero_add,
      add_neg_cancel] using hs.add (specializes_refl (-x))
  have hh := h (-x) fun U hU => mem_of_mem_nhds (h' hU)
  simpa only [mem_singleton_iff, neg_eq_zero] using hh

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
    · dsimp only
      abel
  · rintro _ ⟨r, U, V, hU, hV, rfl⟩
    have hc (Y : Type) [AddCommGroup Y] [TopologicalSpace Y] [IsTopologicalAddGroup Y] :
        Tendsto (fun y : Y => -y) (𝓝 0) (𝓝 0) := by simpa using continuous_neg.tendsto (0 : Y)
    refine ⟨_, ⟨r+1, _, _, hc X hU, hc (B X) hV, rfl⟩, ?_⟩
    rintro _ ⟨u, hu, y, ⟨hy, hb⟩, rfl⟩
    refine ⟨-u, hu, -y, ⟨?_, ?_⟩, ?_⟩
    · simpa only [zero_sub] using box_sub (box_zero x _) hy
    · change b (-y) ∈ V
      rw [map_neg]
      exact hb
    · dsimp only
      abel

private lemma weaker (x : ℕ → X) : t ≤ (basis x).topology := by
  rw [le_iff_nhds]
  intro z S hS
  obtain ⟨_, ⟨r, U, V, hU, hV, rfl⟩, h⟩ := ((basis x).nhds_hasBasis z).mem_iff.mp hS
  have ht : (fun u => z + u) '' U ∈ 𝓝 z := by
    rw [← add_zero z, ← map_add_left_nhds]
    simpa only [map_add_left_nhds, add_zero,
        image_add_left] using image_mem_map (m := fun u => z + u) hU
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
    simpa only [id_eq,
        sub_zero] using (continuous_const (y := z) |>.tendsto (0 : X)).sub (tendsto_id (x := 𝓝 0))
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

end _Consolidated_003

-- Source: RFactorizable/Semiregularization.lean
section _Consolidated_004

/-!
# The semiregularization of a space, and of a paratopological group

For a topological space `X`, the sets `interior (closure U)` with `U` open (the regular open sets)
form a base for a coarser topology on `X`, the *semiregularization* of `X`. We realise it on the
type synonym `Semireg X`.

The semiregularization is coarser than the original topology, it keeps second countability, and
every continuous map from `X` to a regular space stays continuous on `Semireg X`. The main
result is a theorem of Ravsky: if `X` is a group whose multiplication is jointly continuous
(a *paratopological group*), then multiplication on `Semireg X` is again jointly continuous, and
`Semireg X` is a regular space.

## Main definitions

* `Semireg X`: the type `X` with the semiregularization of its topology.
* `Semireg.toSemireg`, `Semireg.ofSemireg`: the identity maps between `X` and `Semireg X`.

## Main results

* `Semireg.isTopologicalBasis`: the regular open sets of `X` form a base of `Semireg X`.
* `Semireg.continuous_toSemireg`: the identity `X → Semireg X` is continuous.
* `Semireg.continuous_comp_ofSemireg`: a continuous map from `X` to a regular space is
  continuous on `Semireg X`.
* `Semireg.instContinuousMul`, `Semireg.instRegularSpace`: Ravsky's theorem.

## References

* O. V. Ravsky, *Paratopological groups II*, Mat. Stud. 17 (2002), 93–101.

The statement is quoted from Xie and Yan (arXiv:1905.09577, Theorem 1.5); Ravsky's paper was not
consulted, and the proof here was written directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample

/-- The semiregularization of a topological space `X`: the type `X` with the topology generated
by the regular open sets `interior (closure U)`, `U` open in `X`. -/
def Semireg (X : Type*) : Type _ := X

namespace Semireg

variable {X : Type*} [TopologicalSpace X]

/-- The identity map from `X` to its semiregularization. -/
def toSemireg : X → Semireg X := id

/-- The identity map from the semiregularization of `X` back to `X`. -/
def ofSemireg : Semireg X → X := id

/-- The regular open sets of `X` (the sets `interior (closure U)` with `U` open), as subsets of
`Semireg X`. -/
def regularOpens (X : Type*) [TopologicalSpace X] : Set (Set (Semireg X)) :=
  {s | ∃ U : Set X, IsOpen U ∧ s = ofSemireg ⁻¹' interior (closure U)}

/-- The semiregularization topology, generated by the regular open sets of `X`. -/
instance instTopologicalSpace : TopologicalSpace (Semireg X) :=
  generateFrom (regularOpens X)

omit [TopologicalSpace X] in
/-- `ofSemireg` undoes `toSemireg`. -/
@[simp] theorem ofSemireg_toSemireg (x : X) : ofSemireg (toSemireg x) = x := rfl

omit [TopologicalSpace X] in
/-- `toSemireg` undoes `ofSemireg`. -/
@[simp] theorem toSemireg_ofSemireg (x : Semireg X) : toSemireg (ofSemireg x) = x := rfl

/-- The interiors of the closures of two open sets meet in the interior of the closure of their
intersection. -/
theorem interior_closure_inter_subset {U V : Set X} (hU : IsOpen U) :
    interior (closure U) ∩ interior (closure V) ⊆ interior (closure (U ∩ V)) := by
  set W := interior (closure U) ∩ interior (closure V)
  have hW : IsOpen W := isOpen_interior.inter isOpen_interior
  refine interior_maximal ?_ hW
  have h1 : W ⊆ closure (W ∩ U) := by
    intro x hx
    exact hW.inter_closure ⟨hx, interior_subset hx.1⟩
  have h2 : W ∩ U ⊆ closure (U ∩ V) := by
    intro x hx
    have := (hW.inter hU).inter_closure ⟨hx, interior_subset hx.1.2⟩
    exact closure_mono (s := W ∩ U ∩ V) (t := U ∩ V) (fun y hy => ⟨hy.1.2, hy.2⟩) this
  exact h1.trans (closure_minimal h2 isClosed_closure)

/-- The regular open sets of `X` form a base of the semiregularization. -/
theorem isTopologicalBasis : IsTopologicalBasis (regularOpens X) where
  exists_subset_inter := by
    rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ x hx
    exact ⟨_, ⟨U ∩ V, hU.inter hV, rfl⟩, interior_closure_inter_subset hU hx,
      fun y hy => ⟨interior_mono (X := X) (closure_mono inter_subset_left) hy,
        interior_mono (X := X) (closure_mono inter_subset_right) hy⟩⟩
  sUnion_eq := sUnion_eq_univ_iff.2 fun x =>
    ⟨univ, ⟨univ, isOpen_univ, by simp⟩, trivial⟩
  eq_generateFrom := rfl

/-- The interior of the closure of an open set of `X` is open in `Semireg X`. -/
theorem isOpen_interior_closure {U : Set X} (hU : IsOpen U) :
    IsOpen (ofSemireg ⁻¹' interior (closure U)) :=
  isTopologicalBasis.isOpen ⟨U, hU, rfl⟩

/-- A set is a neighbourhood of `x` in `Semireg X` if and only if it contains the interior of the
closure of an open set of `X` whose interior of closure contains `x`. -/
theorem mem_nhds_iff {x : Semireg X} {s : Set (Semireg X)} :
    s ∈ 𝓝 x ↔ ∃ U : Set X, IsOpen U ∧ ofSemireg x ∈ interior (closure U) ∧
      ofSemireg ⁻¹' interior (closure U) ⊆ s := by
  rw [isTopologicalBasis.mem_nhds_iff]
  constructor
  · rintro ⟨_, ⟨U, hU, rfl⟩, hx, hs⟩
    exact ⟨U, hU, hx, hs⟩
  · rintro ⟨U, hU, hx, hs⟩
    exact ⟨_, ⟨U, hU, rfl⟩, hx, hs⟩

/-- The neighbourhoods of a point of `Semireg X` have a basis of interiors of closures of open
sets of `X`. -/
theorem nhds_hasBasis (x : Semireg X) :
    (𝓝 x).HasBasis (fun U : Set X => IsOpen U ∧ ofSemireg x ∈ interior (closure U))
      (fun U => ofSemireg ⁻¹' interior (closure U)) :=
  ⟨fun _ => mem_nhds_iff.trans <| by simp only [and_assoc]⟩

/-- An open set of `X` around `x` gives a neighbourhood of `x` in `Semireg X`. -/
theorem interior_closure_mem_nhds {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ofSemireg ⁻¹' interior (closure U) ∈ 𝓝 (toSemireg x) :=
  (isOpen_interior_closure hU).mem_nhds (hU.subset_interior_closure hx)

/-- The identity map from `X` to its semiregularization is continuous. -/
theorem continuous_toSemireg : Continuous (toSemireg : X → Semireg X) :=
  continuous_generateFrom_iff.2 fun _ ⟨_, _, hs⟩ => hs ▸ isOpen_interior

/-- For an open set `A` of `X`, its closure in `Semireg X` lies in its closure in `X`. -/
theorem closure_subset_closure {A : Set X} (hA : IsOpen A) :
    closure (ofSemireg ⁻¹' A) ⊆ ofSemireg ⁻¹' closure A := by
  intro x hx
  by_contra hxA
  have hO : IsOpen (closure A)ᶜ := isClosed_closure.isOpen_compl
  have hdisj : Disjoint (interior (closure (closure A)ᶜ)) A :=
    ((disjoint_compl_left.mono_right subset_closure :
      Disjoint (closure A)ᶜ A).closure_left hA).mono_left interior_subset
  rw [mem_closure_iff_nhds] at hx
  obtain ⟨y, hy1, hy2⟩ := hx _ (interior_closure_mem_nhds hO hxA)
  exact Set.disjoint_left.1 hdisj hy1 hy2

/-- A continuous map from `X` to a regular space is continuous on the semiregularization. -/
theorem continuous_comp_ofSemireg {Y : Type*} [TopologicalSpace Y] [RegularSpace Y] {f : X → Y}
    (hf : Continuous f) : Continuous (fun x : Semireg X => f (ofSemireg x)) := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  refine (closed_nhds_basis (f (ofSemireg x))).tendsto_right_iff.2 fun C ⟨hC, hCc⟩ => ?_
  have hU : IsOpen (f ⁻¹' interior C) := isOpen_interior.preimage hf
  have hxU : ofSemireg x ∈ f ⁻¹' interior C := mem_interior_iff_mem_nhds.2 hC
  filter_upwards [interior_closure_mem_nhds hU hxU] with y hy
  have : closure (f ⁻¹' interior C) ⊆ f ⁻¹' C :=
    closure_minimal (preimage_mono interior_subset) (hCc.preimage hf)
  exact this (interior_subset hy)

/-- The semiregularization of a second-countable space is second countable. -/
instance instSecondCountableTopology [SecondCountableTopology X] :
    SecondCountableTopology (Semireg X) := by
  have hB := isBasis_countableBasis X
  have hbasis : IsTopologicalBasis
      ((fun U : Set X => ofSemireg ⁻¹' interior (closure U)) '' countableBasis X) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hU, rfl⟩
      exact isOpen_interior_closure (hB.isOpen hU)
    · intro x u hxu hu
      obtain ⟨U, hU, hxU, hUu⟩ := mem_nhds_iff.1 (hu.mem_nhds hxu)
      obtain ⟨V, hV, hxV, hVU⟩ := 
        hB.exists_subset_of_mem_open (a := ofSemireg x) hxU isOpen_interior
      have hxV' : ofSemireg x ∈ interior (closure V) := (hB.isOpen hV).subset_interior_closure hxV
      refine ⟨_, ⟨V, hV, rfl⟩, hxV', ?_⟩
      refine subset_trans ?_ hUu
      exact interior_mono (X := X) ((closure_mono hVU).trans
        ((closure_mono interior_subset).trans closure_closure.subset))
  exact hbasis.secondCountableTopology ((countable_countableBasis X).image _)

section Group

variable [Group X]

/-- The group structure of `X`, carried over to `Semireg X`. -/
instance instGroup : Group (Semireg X) := inferInstanceAs (Group X)

omit [TopologicalSpace X] in
/-- `toSemireg` is multiplicative. -/
@[simp] theorem toSemireg_mul (x y : X) : toSemireg (x * y) = toSemireg x * toSemireg y := rfl

omit [TopologicalSpace X] in
/-- `ofSemireg` is multiplicative. -/
@[simp] theorem ofSemireg_mul (x y : Semireg X) : ofSemireg (x * y) = ofSemireg x * ofSemireg y :=
  rfl

omit [TopologicalSpace X] in
/-- `toSemireg` preserves the identity. -/
@[simp] theorem toSemireg_one : toSemireg (1 : X) = 1 := rfl

/-- The identity map `X → Semireg X` as a group isomorphism. -/
def toSemiregMulEquiv : X ≃* Semireg X where
  toFun := toSemireg
  invFun := ofSemireg
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl

variable [ContinuousMul X]

/-- **Ravsky's theorem**, first half: the semiregularization of a paratopological group is a
paratopological group. -/
instance instContinuousMul : ContinuousMul (Semireg X) := by
  refine ⟨continuous_iff_continuousAt.2 fun ⟨x, y⟩ => ?_⟩
  refine (nhds_hasBasis _).tendsto_right_iff.2 ?_
  rintro O ⟨hO, hxy⟩
  set x' : X := ofSemireg x
  set y' : X := ofSemireg y
  have hxy' : x' * y' ∈ interior (closure O) := hxy
  have hpre : (fun p : X × X => p.1 * p.2) ⁻¹' interior (closure O) ∈ 𝓝 (x', y') :=
    continuous_mul.continuousAt.preimage_mem_nhds (isOpen_interior.mem_nhds hxy')
  obtain ⟨u, v, hu, hxu, hv, hyv, huv⟩ := mem_nhds_prod_iff'.1 hpre
  filter_upwards [prod_mem_nhds (interior_closure_mem_nhds hu hxu)
    (interior_closure_mem_nhds hv hyv)] with p hp
  have hopen : IsOpen (interior (closure u) * interior (closure v)) :=
    isOpen_interior.mul_left
  have hsub : interior (closure u) * interior (closure v) ⊆ closure O := by
    rintro _ ⟨a, ha, b, hb, rfl⟩
    have := map_mem_closure₂ (f := fun a b : X => a * b) continuous_mul
      (interior_subset ha) (interior_subset hb) (u := closure O)
      fun a ha b hb => interior_subset (huv (mk_mem_prod ha hb))
    simpa only [isClosed_closure, IsClosed.closure_eq] using this
  exact interior_maximal hsub hopen (mul_mem_mul hp.1 hp.2)

/-- **Ravsky's theorem**, second half: the semiregularization of a paratopological group is a
regular space. -/
instance instRegularSpace : RegularSpace (Semireg X) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨O, hO, hxO, hOs⟩ := mem_nhds_iff.1 hs
  set x' : X := ofSemireg x
  have hpre : (fun p : X × X => x' * p.1 * p.2) ⁻¹' interior (closure O) ∈
      𝓝 ((1, 1) : X × X) := by
    refine (by fun_prop : Continuous fun p : X × X => x' * p.1 * p.2).continuousAt.preimage_mem_nhds
      ?_
    simpa only [mul_one, interior_mem_nhds] using isOpen_interior.mem_nhds hxO
  obtain ⟨u, v, hu, h1u, hv, h1v, huv⟩ := mem_nhds_prod_iff'.1 hpre
  set V := u ∩ v
  have hV : IsOpen V := hu.inter hv
  have hxV : IsOpen ((x' * ·) '' V) := isOpenMap_mul_left x' V hV
  set A : Set X := interior (closure ((x' * ·) '' V))
  have hA : IsOpen (ofSemireg ⁻¹' A) := isOpen_interior_closure hxV
  have hxA : x' ∈ A := hxV.subset_interior_closure ⟨1, ⟨h1u, h1v⟩, mul_one x'⟩
  refine ⟨closure (ofSemireg ⁻¹' A), mem_of_superset (hA.mem_nhds hxA) subset_closure,
    isClosed_closure, fun z hz => hOs ?_⟩
  have hz' : ofSemireg z ∈ closure ((x' * ·) '' V) :=
    (closure_mono interior_subset).trans closure_closure.subset
      (closure_subset_closure isOpen_interior hz)
  have hsub : (ofSemireg z * ·) '' V ⊆ closure O := by
    rintro _ ⟨w, hw, rfl⟩
    have := map_mem_closure (continuous_mul_const w) hz'
      (t := closure O) (by
        rintro _ ⟨a, ha, rfl⟩
        exact interior_subset (huv (mk_mem_prod ha.1 hw.2)))
    simpa only [isClosed_closure, IsClosed.closure_eq] using this
  exact interior_maximal hsub (isOpenMap_mul_left _ V hV) ⟨1, ⟨h1u, h1v⟩, mul_one _⟩

end Group

end Semireg

end TopologyByExample

end

end _Consolidated_004

-- Source: SubsequentialSplit.lean
section _Consolidated_005

/-!
# Splitting infinite clopen sets under subsequential completeness

Inside any infinite clopen set, extract disjoint nonempty clopen sets. The subsequential
completeness property gives a clopen closure of infinitely many even-indexed members.
The odd-indexed members lie outside the closure, so the two pieces are both infinite.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.SubsequentialSplit

variable {K : Type*} [TopologicalSpace K] [T2Space K] [ZeroDimensionalSpace K]

private theorem exists_clopens (U : Set K) (ho : IsOpen U) (hi : U.Infinite) :
    ∃ C : ℕ → Set K, (∀ n, IsClopen (C n)) ∧ (∀ n, (C n).Nonempty) ∧
      (∀ n, C n ⊆ U) ∧ Pairwise (fun m n => Disjoint (C m) (C n)) := by
  let : Infinite U := hi.to_subtype
  obtain ⟨W, hWi, hWo, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint U
  choose x hx using fun n => (hWi n).nonempty
  choose C hC hxC hCW using fun n =>
    exists_isClopen_mem_of_isOpen (ho.isOpenMap_subtypeVal _ (hWo n))
      (mem_image_of_mem Subtype.val (hx n))
  refine ⟨C, hC, fun n => ⟨(x n).val, hxC n⟩, ?_, ?_⟩
  · intro n y hy
    obtain ⟨z, -, rfl⟩ := hCW n hy
    exact z.property
  · intro m n h
    exact (disjoint_image_of_injective Subtype.val_injective (hd h)).mono (hCW m) (hCW n)

/-- An infinite clopen set in a zero-dimensional Hausdorff space with subsequential
completeness splits into two infinite clopen pieces. -/
theorem exists_split
    (hscp : ∀ S : ℕ → Set K, (∀ n, IsClopen (S n)) →
      Pairwise (fun m n => Disjoint (S m) (S n)) →
      ∃ M : Set ℕ, M.Infinite ∧ IsOpen (closure (⋃ n ∈ M, S n)))
    (U : Set K) (hU : IsClopen U) (hUi : U.Infinite) :
    ∃ V : Set K, IsClopen V ∧ V ⊆ U ∧ V.Infinite ∧ (U \ V).Infinite := by
  obtain ⟨C, hC, hne, hCU, hd⟩ := exists_clopens U hU.isOpen hUi
  choose x hx using hne
  have hinj : Injective x := fun i j he => hd.eq (not_disjoint_iff.mpr ⟨x i, hx i, he ▸ hx j⟩)
  obtain ⟨M, hMi, hMo⟩ := hscp (fun n => C (2 * n)) (fun n => hC _) (by
    intro m n h
    exact hd (by omega))
  let E := ⋃ n ∈ M, C (2 * n)
  have hEU : E ⊆ U := iUnion₂_subset fun n _ => hCU _
  refine ⟨closure E, ⟨isClosed_closure, hMo⟩, closure_minimal hEU hU.isClosed, ?_, ?_⟩
  · have he : Injective (fun n : ℕ => x (2 * n)) := hinj.comp (fun i j h => by omega)
    apply (hMi.image he.injOn).mono
    rintro _ ⟨n, hn, rfl⟩
    exact subset_closure (mem_iUnion₂.mpr ⟨n, hn, hx _⟩)
  · have ho : Injective (fun n : ℕ => x (2 * n + 1)) :=
      hinj.comp (fun i j h => by omega)
    apply (infinite_range_of_injective ho).mono
    rintro _ ⟨n, rfl⟩
    refine ⟨hCU _ (hx _), fun hz => ?_⟩
    have hEO : E ⊆ (C (2 * n + 1))ᶜ := by
      apply iUnion₂_subset
      intro i _
      exact Set.disjoint_left.mp (hd (show 2 * i ≠ 2 * n + 1 by omega))
    exact closure_minimal hEO (hC _).isOpen.isClosed_compl hz (hx _)

end TopologyByExample.OpenProblems.Solutions.SubsequentialSplit

end

end _Consolidated_005

-- Source: TbeOp1059/Basic.lean
section _Consolidated_006

/-!
# Shared definitions for the condensation counterexample

The set of eventually-false binary sequences, and nowhere separability of a space. These are
shared by the files that build a locally compact space condensing onto a separable space but not
onto a separable compact space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- The binary sequences that are eventually `false`. -/
def evZero : Set (ℕ → Bool) := {s | ∃ N, ∀ i, N ≤ i → s i = false}

/-- A space is nowhere separable if no nonempty open subset of it is separable. -/
def NowhereSeparable (K : Type*) [TopologicalSpace K] : Prop :=
  ∀ V : Set K, IsOpen V → V.Nonempty → ¬ IsSeparable V

end TopologyByExample.OpenProblems.Solutions.TbeOp1059

end

end _Consolidated_006

-- Source: TbeOp2708/JSSSpace.lean
section _Consolidated_007

/-!
# A first countable space without a point-countable `π`-base

For `k : ℕ` let `W k` be the initial ordinal `ω_k`, a well-ordered set of cardinality `ℵ_k`.
The Juhász–Soukup–Szentmiklóssy space `JSSSpace` is the set `∏_k W k` with the topology
generated by the sets
`U_n(f) = {g | f ≤ g pointwise and g i = f i for i < n}`.

* If `g ∈ U_n(f)` and `n ≤ m` then `U_m(g) ⊆ U_n(f)`; so these sets form a basis and
  `U_0(f) ⊇ U_1(f) ⊇ ⋯` is a neighbourhood base at `f`: the space is first countable.
* Each `U_n(f)` is closed, and two points differing at `k` are separated by `U_{k+1}`; so the
  space is Hausdorff with a basis of clopen sets, hence Tychonoff.
* It has no point-countable `π`-base. Given one, `P`, choose for each `U ∈ P` a basic set
  `U_{n_U}(f_U) ⊆ U` with `n_U ≥ 2`. The members of `P` with the same `n_U` and the same
  restriction `f_U|n_U` form a countable family: from `ℵ₁` of them one builds a point lying in
  all of them, using strict upper bounds in the regular cardinals `ω_i`, `i ≥ 2`. Counting
  these classes, at most `ℵ_n` members of `P` have `n_U ≤ n`. Let `h (n+1)` be a strict upper
  bound of `{f_U (n+1) | n_U ≤ n}` in `ω_{n+1}`. Some `U ∈ P` lies in `U_0(h)`, so `h ≤ f_U`,
  contradicting `f_U (n_U+1) < h (n_U+1)`.

## Main statements

* `JSSSpace`: the space, with its `FirstCountableTopology`, `T2Space` and `T35Space` instances.
* `JSSSpace.not_hasPointCountablePiBase`: it has no point-countable `π`-base.

Both live in the namespace `TopologyByExample.OpenProblems.Solutions.TbeOp2708`.

## References and sources

* I. Juhász, L. Soukup and Z. Szentmiklóssy, "First countable spaces without point-countable
  π-bases", *Fundamenta Mathematicae* 196 (2007), 139–149, Theorem 2 (read, in the arXiv
  preprint math/0703728): a first countable, zero-dimensional Hausdorff space whose π-bases all
  have order at least `ℵ_ω`. The space is theirs; the proof that it has no point-countable
  π-base reorganizes their counting into a direct argument.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2708

/-- The `k`-th factor `ω_k` of the Juhász–Soukup–Szentmiklóssy space: the initial ordinal of
`ℵ_k`, as a well-ordered type. -/
abbrev JSSFactor (k : ℕ) : Type := (ℵ_ (k : Ordinal.{0})).ord.ToType

namespace JSSFactor

/-- Every `ℵ_k` with `k` finite is a regular cardinal. -/
theorem isRegular (k : ℕ) : (ℵ_ (k : Ordinal.{0})).IsRegular := by
  cases k with
  | zero => simpa only [CharP.cast_eq_zero, aleph_zero] using isRegular_aleph0
  | succ n => simpa only [Nat.cast_add, Nat.cast_one] using isRegular_aleph_add_one (n : Ordinal)

/-- The factor `ω_k` has cardinality `ℵ_k`. -/
theorem mk_eq (k : ℕ) : #(JSSFactor k) = ℵ_ (k : Ordinal.{0}) :=
  mk_ord_toType _

/-- A subset of `ω_k` of cardinality less than `ℵ_k` has a strict upper bound. -/
theorem exists_strict_upper_bound {k : ℕ} (S : Set (JSSFactor k))
    (hS : #S < ℵ_ (k : Ordinal.{0})) : ∃ b : JSSFactor k, ∀ a ∈ S, a < b := by
  by_contra! h
  have hcof : Order.cof (JSSFactor k) = ℵ_ (k : Ordinal.{0}) := by
    rw [Ordinal.cof_toType, (isRegular k).cof_ord]
  have hle : Order.cof (JSSFactor k) ≤ #S := Order.cof_le fun b => h b
  exact (hcof ▸ hle).not_gt hS

end JSSFactor

/-- The Juhász–Soukup–Szentmiklóssy space: the set `∏_k ω_k`, topologized by the sets
`JSSSpace.basic n f`. -/
def JSSSpace : Type := ∀ k : ℕ, JSSFactor k

namespace JSSSpace

/-- The basic set `U_n(f) = {g | f ≤ g pointwise and g i = f i for i < n}`. -/
def basic (n : ℕ) (f : JSSSpace) : Set JSSSpace :=
  {g | (∀ i, f i ≤ g i) ∧ ∀ i < n, g i = f i}

/-- Each point lies in its own basic sets. -/
theorem mem_basic_self (n : ℕ) (f : JSSSpace) : f ∈ basic n f :=
  ⟨fun _ => le_rfl, fun _ _ => rfl⟩

/-- If `g ∈ U_n(f)` and `n ≤ m` then `U_m(g) ⊆ U_n(f)`. -/
theorem basic_subset {n m : ℕ} {f g : JSSSpace} (hg : g ∈ basic n f) (hnm : n ≤ m) :
    basic m g ⊆ basic n f := fun _ hh =>
  ⟨fun i => (hg.1 i).trans (hh.1 i),
    fun i hi => (hh.2 i (hi.trans_le hnm)).trans (hg.2 i hi)⟩

/-- The basic sets at a point decrease with `n`. -/
theorem basic_anti {n m : ℕ} (f : JSSSpace) (hnm : n ≤ m) : basic m f ⊆ basic n f :=
  basic_subset (mem_basic_self n f) hnm

/-- The family of all basic sets `U_n(f)`. -/
def basis : Set (Set JSSSpace) := range fun p : ℕ × JSSSpace => basic p.1 p.2

instance : TopologicalSpace JSSSpace := generateFrom basis

/-- The sets `U_n(f)` form a basis of the topology. -/
theorem isTopologicalBasis : IsTopologicalBasis basis where
  exists_subset_inter := by
    rintro _ ⟨⟨n, f⟩, rfl⟩ _ ⟨⟨n', f'⟩, rfl⟩ g ⟨hg, hg'⟩
    exact ⟨basic (max n n') g, ⟨(max n n', g), rfl⟩, mem_basic_self _ _,
      subset_inter (basic_subset hg (le_max_left _ _)) (basic_subset hg' (le_max_right _ _))⟩
  sUnion_eq := eq_univ_of_forall fun f =>
    mem_sUnion.2 ⟨basic 0 f, ⟨(0, f), rfl⟩, mem_basic_self _ _⟩
  eq_generateFrom := rfl

/-- Each basic set is open. -/
theorem isOpen_basic (n : ℕ) (f : JSSSpace) : IsOpen (basic n f) :=
  isTopologicalBasis.isOpen ⟨(n, f), rfl⟩

/-- The sets `U_n(f)` form a neighbourhood base at `f`. -/
theorem hasBasis_nhds (f : JSSSpace) :
    (𝓝 f).HasBasis (fun _ : ℕ => True) (fun n => basic n f) := by
  refine ⟨fun s => ⟨fun hs => ?_, fun ⟨n, _, hn⟩ =>
    Filter.mem_of_superset ((isOpen_basic n f).mem_nhds (mem_basic_self n f)) hn⟩⟩
  obtain ⟨_, ⟨⟨n, g⟩, rfl⟩, hf, hs'⟩ := isTopologicalBasis.mem_nhds_iff.1 hs
  exact ⟨n, trivial, (basic_subset hf le_rfl).trans hs'⟩

instance : FirstCountableTopology JSSSpace :=
  ⟨fun f => (hasBasis_nhds f).isCountablyGenerated⟩

/-- A point outside `U_n(f)` has a basic neighbourhood disjoint from it. -/
theorem exists_disjoint_basic {n : ℕ} {f g : JSSSpace} (hg : g ∉ basic n f) :
    ∃ m, Disjoint (basic m g) (basic n f) := by
  by_cases h1 : ∀ i, f i ≤ g i
  · obtain ⟨i, hin, hi⟩ : ∃ i < n, g i ≠ f i := by
      by_contra! h2
      exact hg ⟨h1, h2⟩
    exact ⟨n, disjoint_left.2 fun h hh hh' => hi ((hh.2 i hin).symm.trans (hh'.2 i hin))⟩
  · push Not at h1
    obtain ⟨i, hi⟩ := h1
    refine ⟨i + 1, disjoint_left.2 fun h hh hh' => ?_⟩
    exact lt_irrefl _ (hi.trans_le ((hh'.1 i).trans (hh.2 i i.lt_succ_self).le))

/-- Each basic set is clopen. -/
theorem isClopen_basic (n : ℕ) (f : JSSSpace) : IsClopen (basic n f) := by
  refine ⟨⟨isOpen_iff_forall_mem_open.2 fun g hg => ?_⟩, isOpen_basic n f⟩
  obtain ⟨m, hm⟩ := exists_disjoint_basic hg
  exact ⟨basic m g, hm.subset_compl_right, isOpen_basic m g, mem_basic_self m g⟩

instance : T2Space JSSSpace := by
  refine ⟨fun f g hfg => ?_⟩
  obtain ⟨k, hk⟩ : ∃ k, f k ≠ g k := by
    by_contra! h
    exact hfg (funext h)
  refine ⟨basic (k + 1) f, basic (k + 1) g, isOpen_basic _ _, isOpen_basic _ _,
    mem_basic_self _ _, mem_basic_self _ _, disjoint_left.2 fun h h1 h2 => hk ?_⟩
  exact (h1.2 k k.lt_succ_self).symm.trans (h2.2 k k.lt_succ_self)

instance : ZeroDimensionalSpace JSSSpace :=
  zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2 <|
    isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) fun f s hf hs => by
      obtain ⟨_, ⟨⟨n, g⟩, rfl⟩, hfb, hb⟩ := isTopologicalBasis.mem_nhds_iff.1 (hs.mem_nhds hf)
      exact ⟨_, isClopen_basic n g, hfb, hb⟩

instance : T35Space JSSSpace where

instance : Nonempty JSSSpace :=
  ⟨fun k => Classical.choose (JSSFactor.exists_strict_upper_bound (∅ : Set (JSSFactor k))
    (by simpa only [mk_eq_zero] using aleph0_pos.trans_le (aleph0_le_aleph _)))⟩

/-- The Juhász–Soukup–Szentmiklóssy space has no point-countable `π`-base. -/
theorem not_hasPointCountablePiBase :
    ¬ ∃ P : Set (Set JSSSpace),
      (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
      (∀ V : Set JSSSpace, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧
      ∀ x : JSSSpace, {U ∈ P | x ∈ U}.Countable := by
  rintro ⟨P, hPo, hPb, hPc⟩
  have hex : ∀ U ∈ P, ∃ n : ℕ, ∃ f : JSSSpace, 2 ≤ n ∧ basic n f ⊆ U := by
    intro U hU
    obtain ⟨f, hf⟩ := (hPo U hU).2
    obtain ⟨n, -, hn⟩ := (hasBasis_nhds f).mem_iff.1 ((hPo U hU).1.mem_nhds hf)
    exact ⟨n + 2, f, by omega, (basic_anti f (by omega)).trans hn⟩
  choose! N F hN2 hNF using hex
  -- Members of `P` with the same `N U` and the same restriction of `F U` are countably many.
  have hclass : ∀ G ⊆ P, (∀ U ∈ G, ∀ V ∈ G, N U = N V ∧ ∀ i < N U, F U i = F V i) →
      G.Countable := by
    intro G hGP hG
    by_contra hGc
    obtain ⟨U₀, hU₀⟩ : G.Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty] at h
      exact hGc (h ▸ countable_empty)
    have h1 : ℵ₁ ≤ #G :=
      aleph_one_le_iff.2 (by rwa [← not_le, mk_le_aleph0_iff, countable_coe_iff])
    obtain ⟨H, hHG, hH⟩ := le_mk_iff_exists_subset.1 h1
    have hbound : ∀ i, ¬ i < N U₀ → #((fun U => F U i) '' H) < ℵ_ (i : Ordinal.{0}) :=
      fun i hi => mk_image_le.trans_lt <| by
        have := hN2 U₀ (hGP hU₀)
        rw [hH]
        exact aleph_lt_aleph.2 (by exact_mod_cast (by omega : 1 < i))
    let g : JSSSpace := fun i => if hi : i < N U₀ then F U₀ i else
      Classical.choose (JSSFactor.exists_strict_upper_bound _ (hbound i hi))
    have hgU : ∀ U ∈ H, g ∈ U := by
      intro U hU
      have hUG := hHG hU
      obtain ⟨hNU, hFU⟩ := hG U₀ hU₀ U hUG
      refine hNF U (hGP hUG) ⟨fun i => ?_, fun i hi => ?_⟩
      · by_cases hi : i < N U₀
        · simp only [g, hi, ↓reduceDIte]
          exact (hFU i hi).ge
        · simp only [g, hi, ↓reduceDIte]
          exact (Classical.choose_spec (JSSFactor.exists_strict_upper_bound
            ((fun U => F U i) '' H) (hbound i hi)) _ ⟨U, hU, rfl⟩).le
      · rw [← hNU] at hi
        simp only [g, hi, ↓reduceDIte]
        exact hFU i hi
    have hHc : H.Countable :=
      (hPc g).mono (show H ⊆ {U ∈ P | g ∈ U} from fun U hU => ⟨hGP (hHG hU), hgU U hU⟩)
    have := mk_le_aleph0_iff.2 hHc.to_subtype
    rw [hH] at this
    exact this.not_gt aleph0_lt_aleph_one
  -- At most `ℵ_n` members of `P` have `N U ≤ n`.
  have hcount : ∀ n : ℕ, #{U ∈ P | N U ≤ n} ≤ ℵ_ (n : Ordinal.{0}) := by
    intro n
    have hn0 := aleph0_le_aleph (n : Ordinal.{0})
    let G : ℕ × (∀ i : Fin n, JSSFactor i) → Set (Set JSSSpace) := fun b =>
      {U ∈ P | N U ≤ n ∧ N U = b.1 ∧ ∀ i : Fin n, F U i = b.2 i}
    have hsub : {U ∈ P | N U ≤ n} ⊆ ⋃ b, G b := fun U hU =>
      mem_iUnion.2 ⟨(N U, fun i => F U i), hU.1, hU.2, rfl, fun _ => rfl⟩
    have hG : ∀ b, (G b).Countable := fun b => hclass _ (fun U hU => hU.1) fun U hU V hV =>
      ⟨hU.2.2.1.trans hV.2.2.1.symm, fun i hi =>
        (hU.2.2.2 ⟨i, hi.trans_le hU.2.1⟩).trans
          (hV.2.2.2 ⟨i, hi.trans_le hU.2.1⟩).symm⟩
    have hpi : #(∀ i : Fin n, JSSFactor i) ≤ ℵ_ (n : Ordinal.{0}) := by
      rw [mk_pi]
      calc prod (fun i : Fin n => #(JSSFactor i))
          ≤ prod (fun _ : Fin n => ℵ_ (n : Ordinal.{0})) :=
            prod_le_prod _ _ fun i => by
              rw [JSSFactor.mk_eq]
              exact aleph_le_aleph.2 (by exact_mod_cast i.isLt.le)
        _ = ℵ_ (n : Ordinal.{0}) ^ (n : Cardinal) := by rw [prod_const', mk_fin]
        _ ≤ ℵ_ (n : Ordinal.{0}) := power_nat_le hn0
    have hidx : #(ℕ × ∀ i : Fin n, JSSFactor i) ≤ ℵ_ (n : Ordinal.{0}) := by
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact (mul_le_mul' hn0 hpi).trans (mul_eq_self hn0).le
    calc #{U ∈ P | N U ≤ n} ≤ #(⋃ b, G b) := mk_le_mk_of_subset hsub
      _ ≤ #(ℕ × ∀ i : Fin n, JSSFactor i) * ⨆ b, #(G b) := mk_iUnion_le _
      _ ≤ ℵ_ (n : Ordinal.{0}) * ℵ_ (n : Ordinal.{0}) :=
          mul_le_mul' hidx (ciSup_le' fun b => (mk_le_aleph0_iff.2 (hG b).to_subtype).trans hn0)
      _ = ℵ_ (n : Ordinal.{0}) := mul_eq_self hn0
  -- The diagonal point `h`.
  have hlt : ∀ k : ℕ, #((fun U => F U k) '' {U ∈ P | N U < k}) < ℵ_ (k : Ordinal.{0}) := by
    intro k
    refine mk_image_le.trans_lt ?_
    cases k with
    | zero => simpa only [not_lt_zero, and_false, ofPred_false, mk_eq_zero, CharP.cast_eq_zero,
        aleph_zero] using aleph0_pos
    | succ n =>
      have : {U ∈ P | N U < n + 1} = {U ∈ P | N U ≤ n} := by
        ext U
        simp only [Order.lt_add_one_iff, mem_ofPred_eq]
      rw [this]
      exact (hcount n).trans_lt (aleph_lt_aleph.2 (by exact_mod_cast n.lt_succ_self))
  let h : JSSSpace := fun k => Classical.choose (JSSFactor.exists_strict_upper_bound _ (hlt k))
  obtain ⟨U, hUP, hU⟩ := hPb (basic 0 h) (isOpen_basic 0 h) ⟨h, mem_basic_self 0 h⟩
  have hle := (hU (hNF U hUP (mem_basic_self _ _))).1 (N U + 1)
  have hlt' := Classical.choose_spec (JSSFactor.exists_strict_upper_bound _ (hlt (N U + 1)))
    (F U (N U + 1)) ⟨U, ⟨hUP, (N U).lt_succ_self⟩, rfl⟩
  exact lt_irrefl _ (hle.trans_lt hlt')

end JSSSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2708

end

end _Consolidated_007

-- Source: TbeOp2878/Split.lean
section _Consolidated_008

/-!
# Splitting a neighbourhood by a reflection

Let `G` be a countable Hausdorff topological group with no elements of order `2`. For `x : G`
the reflection `y ↦ x y⁻¹ x` is a continuous involution of `G` whose only fixed point is `x`.
This file proves that every open set `P ∋ x` contains a clopen set `U ∋ x`, invariant under the
reflection `t`, together with an open set `D` such that `U \ {x}` is the disjoint union of `D`
and `t '' D`.

The space `G` is completely regular and countable, hence zero-dimensional, so it has a sequence
of clopen sets separating its points. For a point `y ≠ x` of `U`, let `n` be the first index at
which the clopen sets of the sequence distinguish `y` from `t y`; the set `D` consists of those
`y` lying in the `n`-th clopen set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ResolvableSplit

/-- The data of a split of an open set `P` at `x`: a clopen set `U ∋ x` inside `P`, invariant
under the continuous involution `t` fixing `x`, and an open set `D` with
`U \ {x} = D ∪ t '' D`, the two pieces being disjoint. -/
structure IsSplit {X : Type*} [TopologicalSpace X] (P : Set X) (x : X) (t : C(X, X))
    (U D : Set X) : Prop where
  /-- `U` is clopen. -/
  isClopen_U : IsClopen U
  /-- `x ∈ U`. -/
  mem_U : x ∈ U
  /-- `U ⊆ P`. -/
  U_subset : U ⊆ P
  /-- `D` is open. -/
  isOpen_D : IsOpen D
  /-- `t` fixes `x`. -/
  t_x : t x = x
  /-- `t` is an involution. -/
  t_t : ∀ y, t (t y) = y
  /-- `U` is `t`-invariant. -/
  t_U : ∀ y ∈ U, t y ∈ U
  /-- `D ⊆ U \ {x}`. -/
  D_subset : ∀ d ∈ D, d ∈ U ∧ d ≠ x
  /-- `D` and `t '' D` are disjoint. -/
  t_D : ∀ d ∈ D, t d ∉ D
  /-- `U \ {x} ⊆ D ∪ t '' D`. -/
  cover : ∀ y ∈ U, y ≠ x → y ∈ D ∨ t y ∈ D

section Separating

variable {X : Type*} [TopologicalSpace X]

/-- A countable zero-dimensional `T₁` space has a sequence of clopen sets separating points. -/
theorem exists_clopen_separating [T1Space X] [ZeroDimensionalSpace X] [Countable X]
    [Nonempty X] :
    ∃ C : ℕ → Set X, (∀ n, IsClopen (C n)) ∧ ∀ a b, a ≠ b → ∃ n, a ∈ C n ∧ b ∉ C n := by
  classical
  have hsep : ∀ p : X × X, ∃ V : Set X, IsClopen V ∧ (p.1 ≠ p.2 → p.1 ∈ V ∧ p.2 ∉ V) := by
    intro p
    by_cases h : p.1 = p.2
    · exact ⟨univ, isClopen_univ, fun h' => (h' h).elim⟩
    · obtain ⟨V, hV, hpV, hVs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
        (show p.1 ∈ ({p.2}ᶜ : Set X) from h) isOpen_compl_singleton
      exact ⟨V, hV, fun _ => ⟨hpV, fun h2 => hVs h2 rfl⟩⟩
  choose V hV hVsep using hsep
  obtain ⟨e, he⟩ := exists_surjective_nat (X × X)
  refine ⟨fun n => V (e n), fun n => hV _, fun a b hab => ?_⟩
  obtain ⟨n, hn⟩ := he (a, b)
  refine ⟨n, ?_⟩
  simpa only [hn] using hVsep (a, b) hab

/-- Given clopen sets separating points and a continuous involution `t` without fixed points
on a `t`-invariant open set `O`, there is an open `D ⊆ O` containing exactly one point of each
pair `{y, t y}` with `y ∈ O`. -/
theorem exists_half {C : ℕ → Set X} (hC : ∀ n, IsClopen (C n))
    (hsep : ∀ a b, a ≠ b → ∃ n, a ∈ C n ∧ b ∉ C n) (t : C(X, X)) (htt : ∀ y, t (t y) = y)
    {O : Set X} (hO : IsOpen O) (htO : ∀ y ∈ O, t y ∈ O) (hfix : ∀ y ∈ O, t y ≠ y) :
    ∃ D : Set X, IsOpen D ∧ D ⊆ O ∧ ∀ y ∈ O, (y ∈ D ↔ t y ∉ D) := by
  classical
  -- `dif j y`: the `j`-th clopen set distinguishes `y` from `t y`.
  let dif : ℕ → X → Prop := fun j y => (y ∈ C j ↔ t y ∉ C j)
  have hdif_t : ∀ j y, dif j (t y) ↔ dif j y := by
    intro j y
    simp only [dif, htt]
    tauto
  have hdif_clopen : ∀ j, IsClopen {y | dif j y} := by
    intro j
    have : {y | dif j y} = (C j ∩ (t ⁻¹' C j)ᶜ) ∪ ((C j)ᶜ ∩ t ⁻¹' C j) := by
      ext y
      simp only [dif, mem_ofPred_eq, mem_union, mem_inter_iff, mem_compl_iff, mem_preimage]
      tauto
    rw [this]
    exact ((hC j).inter ((hC j).preimage t.continuous).compl).union
      ((hC j).compl.inter ((hC j).preimage t.continuous))
  have hex : ∀ y ∈ O, ∃ n, dif n y := by
    intro y hy
    obtain ⟨n, h1, h2⟩ := hsep y (t y) (hfix y hy).symm
    exact ⟨n, by simp only [dif]; tauto⟩
  -- least indices are unique
  have huniq : ∀ y k k', (∀ j < k, ¬ dif j y) → dif k y → (∀ j < k', ¬ dif j y) →
      dif k' y → k = k' := by
    intro y k k' h1 h2 h3 h4
    rcases lt_trichotomy k k' with h | h | h
    · exact (h3 k h h2).elim
    · exact h
    · exact (h1 k' h h4).elim
  let D : Set X := {y | y ∈ O ∧ ∃ k, (∀ j < k, ¬ dif j y) ∧ dif k y ∧ y ∈ C k}
  refine ⟨D, ?_, fun y hy => hy.1, ?_⟩
  · have hD : D = ⋃ k, O ∩ ((⋂ j ∈ Iio k, {y | ¬ dif j y}) ∩ ({y | dif k y} ∩ C k)) := by
      ext y
      simp only [mem_ofPred_eq, mem_Iio, mem_iUnion, mem_inter_iff, mem_iInter, exists_and_left, D]
    rw [hD]
    refine isOpen_iUnion fun k => hO.inter (IsOpen.inter ?_ ((hdif_clopen k).isOpen.inter
      (hC k).isOpen))
    exact (finite_Iio k).isOpen_biInter fun j _ => (hdif_clopen j).compl.isOpen
  · intro y hy
    have hty := htO y hy
    let k := Nat.find (hex y hy)
    have hk : dif k y := Nat.find_spec (hex y hy)
    have hkmin : ∀ j < k, ¬ dif j y := fun j hj => Nat.find_min (hex y hy) hj
    constructor
    · rintro ⟨-, k₁, hk₁min, hk₁, hyk₁⟩ ⟨-, k₂, hk₂min, hk₂, hyk₂⟩
      have e₁ := huniq y k₁ k hk₁min hk₁ hkmin hk
      have e₂ := huniq y k₂ k (fun j hj => (hdif_t j y).not.1 (hk₂min j hj))
        ((hdif_t k₂ y).1 hk₂) hkmin hk
      subst e₁
      rw [e₂] at hyk₂
      exact hk₁.1 hyk₁ hyk₂
    · intro hnot
      by_cases hyk : y ∈ C k
      · exact ⟨hy, k, hkmin, hk, hyk⟩
      · refine (hnot ⟨hty, k, fun j hj => (hdif_t j y).not.2 (hkmin j hj),
          (hdif_t k y).2 hk, ?_⟩).elim
        by_contra h
        exact hyk (hk.2 h)

end Separating

section Group

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The reflection `y ↦ x y⁻¹ x` of a topological group through `x`. -/
def reflection (x : G) : C(G, G) :=
  ⟨fun y => x * y⁻¹ * x, by fun_prop⟩

/-- The formula for the reflection. -/
@[simp] theorem reflection_apply (x y : G) : reflection x y = x * y⁻¹ * x := rfl

/-- The reflection is an involution. -/
theorem reflection_reflection (x y : G) : reflection x (reflection x y) = y := by
  simp only [reflection_apply, mul_assoc, mul_inv_rev, inv_inv, mul_inv_cancel_left,
      inv_mul_cancel, mul_one]

/-- The reflection through `x` fixes `x`. -/
theorem reflection_self (x : G) : reflection x x = x := by
  simp only [reflection_apply, mul_inv_cancel, one_mul]

/-- In a group without elements of order `2`, the reflection through `x` fixes only `x`. -/
theorem eq_of_reflection_eq (hG : ∀ g : G, g * g = 1 → g = 1) {x y : G}
    (h : reflection x y = y) : y = x := by
  have h' : x * y⁻¹ * x = y := h
  have h2 : x⁻¹ * y = y⁻¹ * x :=
    calc x⁻¹ * y = x⁻¹ * (x * y⁻¹ * x) := by rw [h']
      _ = y⁻¹ * x := by group
  have h1 : (x⁻¹ * y) * (x⁻¹ * y) = 1 := by
    nth_rewrite 2 [h2]
    group
  have := hG _ h1
  rw [inv_mul_eq_one] at this
  exact this.symm

/-- The split lemma: in a countable Hausdorff topological group with no elements of order `2`,
every open set `P ∋ x` has a split at `x` along the reflection through `x`. -/
theorem exists_isSplit [T2Space G] [Countable G] (hG : ∀ g : G, g * g = 1 → g = 1)
    {P : Set G} (hP : IsOpen P) {x : G} (hx : x ∈ P) :
    ∃ U D : Set G, IsSplit P x (reflection x) U D := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  obtain ⟨C, hC, hsep⟩ := exists_clopen_separating (X := G)
  set t := reflection x with ht_def
  have htt : ∀ y, t (t y) = y := reflection_reflection x
  have htx : t x = x := reflection_self x
  obtain ⟨B, hB, hxB, hBP⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx hP
  let U := B ∩ t ⁻¹' B
  have hU : IsClopen U := hB.inter (hB.preimage t.continuous)
  have htU : ∀ y ∈ U, t y ∈ U := fun y hy => ⟨hy.2, by simpa only [mem_preimage, htt] using hy.1⟩
  obtain ⟨D, hD, hDO, hDiff⟩ := exists_half hC hsep t htt (hU.isOpen.sdiff isClosed_singleton)
    (fun y hy => ⟨htU y hy.1, fun h => hy.2 (by
      rw [mem_singleton_iff] at h ⊢
      rw [← htt y, h, htx])⟩)
    (fun y hy h => hy.2 (eq_of_reflection_eq hG h))
  refine ⟨U, D, ⟨hU, ⟨hxB, by simpa [htx] using hxB⟩, fun y hy => hBP hy.1, hD, htx, htt, htU,
    fun d hd => ⟨(hDO hd).1, (hDO hd).2⟩, fun d hd => (hDiff d (hDO hd)).1 hd, ?_⟩⟩
  intro y hy hyx
  by_cases h : y ∈ D
  · exact Or.inl h
  · exact Or.inr (by
      by_contra h'
      exact h ((hDiff y ⟨hy, hyx⟩).2 h'))

end Group

end TopologyByExample.ResolvableSplit

end

end _Consolidated_008

-- Source: TbeOp3187/Kernel.lean
section _Consolidated_009

/-!
# Condensation points of an uncountable first-countable compactum

A point of a space `X` is a *condensation point* if none of its neighbourhoods is countable. For
an uncountable compact Hausdorff first-countable space `X` the set of condensation points is
nonempty (`condensationPoints_nonempty`, which needs only compactness) and has no isolated points
in itself (`exists_mem_condensationPoints_ne`): every neighbourhood of a condensation point `x`
contains a condensation point other than `x`.

For the second fact: if a closed neighbourhood `C` of `x` contained no condensation point but
`x`, then removing from `C` the members of a countable neighbourhood base at `x` would leave
compact sets of non-condensation points, each countable, and `C` would be countable. Mathlib's
perfect-kernel results assume second countability, which is not available here. The argument is
the agents' own write-up; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3187

variable {X : Type*} [TopologicalSpace X]

/-- The condensation points of `X`: the points none of whose neighbourhoods is countable. -/
def condensationPoints (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∀ U ∈ 𝓝 x, ¬ U.Countable}

/-- A compact set all of whose points have a countable neighbourhood is countable. -/
theorem countable_of_isCompact_of_forall_nhds {K : Set X} (hK : IsCompact K)
    (h : ∀ y ∈ K, ∃ N ∈ 𝓝 y, N.Countable) : K.Countable := by
  choose! N hN hNc using h
  obtain ⟨t, htK, hcov⟩ := hK.elim_nhds_subcover N hN
  exact (t.countable_toSet.biUnion fun y hy ↦ hNc y (htK y hy)).mono hcov

/-- An uncountable compact space has a condensation point. -/
theorem condensationPoints_nonempty [CompactSpace X] (hX : ¬ Countable X) :
    (condensationPoints X).Nonempty := by
  by_contra h
  apply hX
  rw [← Set.countable_univ_iff]
  refine countable_of_isCompact_of_forall_nhds isCompact_univ fun x _ ↦ ?_
  by_contra hx
  push Not at hx
  exact h ⟨x, fun U hU hUc ↦ hx U hU hUc⟩

/-- In a compact Hausdorff first-countable space, every neighbourhood of a condensation point `x`
contains a condensation point other than `x`. -/
theorem exists_mem_condensationPoints_ne [CompactSpace X] [T2Space X] [FirstCountableTopology X]
    {x : X} (hx : x ∈ condensationPoints X) {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ y ∈ U ∩ condensationPoints X, y ≠ x := by
  by_contra! h
  obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset hU
  obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
  have hcount : ∀ n, (C \ interior (V n)).Countable := by
    intro n
    refine countable_of_isCompact_of_forall_nhds (hCc.sdiff isOpen_interior).isCompact
      fun y hy ↦ ?_
    have hyx : y ≠ x := by
      rintro rfl
      exact hy.2 (mem_interior_iff_mem_nhds.2 (hV.mem n))
    have hyc : y ∉ condensationPoints X := fun hyc ↦ hyx (h y ⟨hCU hy.1, hyc⟩)
    simp only [condensationPoints, mem_ofPred_eq, not_forall, not_not] at hyc
    obtain ⟨N, hN, hNc⟩ := hyc
    exact ⟨N, hN, hNc⟩
  have hsub : C ⊆ insert x (⋃ n, C \ interior (V n)) := by
    intro y hy
    by_cases hyx : y = x
    · exact Or.inl hyx
    · right
      obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.1 (isOpen_compl_singleton.mem_nhds (Ne.symm hyx))
      exact mem_iUnion.2 ⟨n, hy, fun hy' ↦ hn (interior_subset hy') rfl⟩
  exact hx C hC (((countable_iUnion hcount).insert x).mono hsub)

end TopologyByExample.OpenProblems.Solutions.TbeOp3187

end

end _Consolidated_009

-- Source: TbeOp3190/Code.lean
section _Consolidated_010

/-!
# Codes for condensations of `C_p(X)`, `X ⊆ ℝ`

A *code* consists of a sequence `d` of reals, a sequence `W` of open subsets of `ℝ^ℕ` (each given
as a union of rational boxes), and a Borel subset `S` of the Cantor space `ℕ → Bool`. The code
encodes a point `z : ℕ → ℝ` by the sequence of truth values of `z ∈ W k`. For `A ⊆ ℝ`, the traces
of `A` are the sequences `h ∘ d` with `h` continuous on `A`; the code is *good* for `A` if the
encoding is injective on the traces of `A` and maps them onto `S`.

There are at most continuum many codes (`cardinal_code_le`). A condensation of `C_p(X)` onto a
Hausdorff `σ`-compact space yields a good code for `X`; the construction of `X` defeats every
code.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

/-- The open box of `ℝ^ℕ` cut out by finitely many rational constraints `p < z n < q`. -/
def ratBox (b : Finset (ℕ × ℚ × ℚ)) : Set (ℕ → ℝ) :=
  {z | ∀ t ∈ b, ((t.2.1 : ℚ) : ℝ) < z t.1 ∧ z t.1 < ((t.2.2 : ℚ) : ℝ)}

/-- A code: a sequence of reals, a sequence of unions of rational boxes, and a Borel subset of
the Cantor space. -/
structure Code where
  /-- The sequence of points at which functions are evaluated. -/
  d : ℕ → ℝ
  /-- The `k`-th open set, as a family of rational boxes. -/
  W : ℕ → Set (Finset (ℕ × ℚ × ℚ))
  /-- The target set in the Cantor space. -/
  S : Set (ℕ → Bool)
  /-- The target set is Borel. -/
  measurableSet_S : MeasurableSet S

namespace Code

/-- The `k`-th open set of a code, as a subset of `ℝ^ℕ`. -/
def set (c : Code) (k : ℕ) : Set (ℕ → ℝ) := ⋃ b ∈ c.W k, ratBox b

open Classical in
/-- The encoding of a point of `ℝ^ℕ` by the membership pattern in the sets of a code. -/
def enc (c : Code) (z : ℕ → ℝ) : ℕ → Bool := fun k ↦ decide (z ∈ c.set k)

end Code

/-- The traces on `d` of the functions continuous on `A`. -/
def traces (A : Set ℝ) (d : ℕ → ℝ) : Set (ℕ → ℝ) :=
  {z | ∃ h : ℝ → ℝ, ContinuousOn h A ∧ h ∘ d = z}

/-- A code is good for `A` if its encoding is injective on the traces of `A` and maps them onto
its target set. -/
def Good (c : Code) (A : Set ℝ) : Prop :=
  InjOn c.enc (traces A c.d) ∧ c.enc '' traces A c.d = c.S

/-- Traces are antitone in the domain. -/
theorem traces_anti {A B : Set ℝ} (h : A ⊆ B) (d : ℕ → ℝ) : traces B d ⊆ traces A d := by
  rintro z ⟨g, hg, rfl⟩
  exact ⟨g, hg.mono h, rfl⟩

/-- The Cantor space has at most continuum many Borel sets. -/
theorem cardinal_measurableSet_cantor_le :
    #{S : Set (ℕ → Bool) // MeasurableSet S} ≤ continuum := by
  obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis (ℕ → Bool)
  have hm : (inferInstance : MeasurableSpace (ℕ → Bool)) = MeasurableSpace.generateFrom b := by
    rw [← hb.borel_eq_generateFrom]; exact BorelSpace.measurable_eq
  have hle : #b ≤ continuum := (mk_le_aleph0_iff.mpr hbc.to_subtype).trans aleph0_le_continuum
  have h := MeasurableSpace.cardinal_measurableSet_le_continuum hle
  rw [← hm] at h
  exact h

/-- There are at most continuum many codes. -/
theorem cardinal_code_le : #Code ≤ continuum := by
  let F : Code → (ℕ → ℝ) × (ℕ → Set (Finset (ℕ × ℚ × ℚ))) ×
      {S : Set (ℕ → Bool) // MeasurableSet S} :=
    fun c ↦ (c.d, c.W, ⟨c.S, c.measurableSet_S⟩)
  have hF : Function.Injective F := by
    rintro ⟨d, W, S, hS⟩ ⟨d', W', S', hS'⟩ h
    simp only [F, Prod.mk.injEq, Subtype.mk.injEq] at h
    obtain ⟨rfl, rfl, rfl⟩ := h
    rfl
  have h1 : #(ℕ → ℝ) = continuum := by
    simp only [mk_pi, mk_real, prod_const, lift_eq_id, id_eq, mk_eq_aleph0, continuum_power_aleph0]
  have hfin : #(Finset (ℕ × ℚ × ℚ)) = ℵ₀ := by simp only [mk_eq_aleph0]
  have h2 : #(ℕ → Set (Finset (ℕ × ℚ × ℚ))) = continuum := by
    simp only [Cardinal.mk_pi, Cardinal.mk_set, hfin, Cardinal.prod_const, Cardinal.lift_id,
      Cardinal.mk_nat, Cardinal.two_power_aleph0, Cardinal.continuum_power_aleph0]
  calc #Code ≤ #((ℕ → ℝ) × (ℕ → Set (Finset (ℕ × ℚ × ℚ))) ×
        {S : Set (ℕ → Bool) // MeasurableSet S}) := mk_le_of_injective hF
    _ = #(ℕ → ℝ) * (#(ℕ → Set (Finset (ℕ × ℚ × ℚ))) *
        #{S : Set (ℕ → Bool) // MeasurableSet S}) := by simp only [Cardinal.mk_prod, lift_id]
    _ ≤ continuum * (continuum * continuum) := by
        rw [h1, h2]; gcongr; exact cardinal_measurableSet_cantor_le
    _ = continuum := by simp only [continuum_mul_self]

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

end

end _Consolidated_010

-- Source: TbeOp4004/Checker.lean
section _Consolidated_011

/-!
# A certified search for fixed-point-free monotone maps of a finite poset

A finite poset is coded by a list `es` of natural numbers and a Boolean relation `le` on `ℕ`. The
function `NoFpfExt le es order asg` runs a plain backtracking search: it assigns values to the
points of `order` one at a time, each value a point of `es` different from the point itself and
compatible with monotonicity against the assignments made so far (the list `asg`), and returns
`true` exactly when no complete assignment survives. `noFpfExt_sound` proves that a `true` answer
rules out every fixed-point-free monotone self-map extending `asg`, and `fixedPoint_of_noFpfExt`
transfers this to the subtype of a poset carved out by a coded subset. The search is meant to be
evaluated by the kernel (`decide +kernel`) on small concrete posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4004

/-- Assigning the value `v` to the point `x` is compatible with monotonicity against every
assignment `(y, w)` in `asg`: `y ≤ x` forces `w ≤ v`, and `x ≤ y` forces `v ≤ w`. -/
def Consistent (le : ℕ → ℕ → Bool) (asg : List (ℕ × ℕ)) (x v : ℕ) : Bool :=
  asg.all fun p => (!le p.1 x || le p.2 v) && (!le x p.1 || le v p.2)

/-- `NoFpfExt le es order asg = true` when no assignment of values in `es` to the points of
`order`, each value different from its point and compatible with monotonicity (relative to `le`)
against `asg` and against each other, exists. -/
def NoFpfExt (le : ℕ → ℕ → Bool) (es : List ℕ) : List ℕ → List (ℕ × ℕ) → Bool
  | [], _ => false
  | x :: rest, asg =>
    es.all fun v => v == x || !Consistent le asg x v || NoFpfExt le es rest ((x, v) :: asg)

/-- Soundness of the search: if it answers `true`, every map `f` sending `es` into itself,
monotone on `es` for `le`, and agreeing with `asg`, has a fixed point in `es`. -/
theorem noFpfExt_sound (le : ℕ → ℕ → Bool) (es : List ℕ) (f : ℕ → ℕ)
    (hmaps : ∀ x ∈ es, f x ∈ es)
    (hmono : ∀ x ∈ es, ∀ y ∈ es, le x y = true → le (f x) (f y) = true) :
    ∀ (order : List ℕ) (asg : List (ℕ × ℕ)), NoFpfExt le es order asg = true →
      (∀ x ∈ order, x ∈ es) → (∀ p ∈ asg, p.1 ∈ es ∧ f p.1 = p.2) → ∃ x ∈ es, f x = x
  | [], _, h, _, _ => by simp only [NoFpfExt, Bool.false_eq_true] at h
  | x :: rest, asg, h, hord, hasg => by
    have hx : x ∈ es := hord x List.mem_cons_self
    have hv := List.all_eq_true.mp h (f x) (hmaps x hx)
    simp only [Bool.or_eq_true, beq_iff_eq, Bool.not_eq_true'] at hv
    rcases hv with (hv | hv) | hv
    · exact ⟨x, hx, hv⟩
    · have hc : Consistent le asg x (f x) = true := by
        refine List.all_eq_true.mpr fun p hp => ?_
        obtain ⟨hp1, hp2⟩ := hasg p hp
        simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true']
        rw [← hp2]
        constructor
        · cases h1 : le p.1 x
          · exact Or.inl rfl
          · exact Or.inr (hmono _ hp1 _ hx h1)
        · cases h1 : le x p.1
          · exact Or.inl rfl
          · exact Or.inr (hmono _ hx _ hp1 h1)
      rw [hc] at hv
      exact absurd hv (by decide)
    · refine noFpfExt_sound le es f hmaps hmono rest ((x, f x) :: asg) hv
        (fun y hy => hord y (List.mem_cons_of_mem _ hy)) ?_
      intro p hp
      rcases List.mem_cons.mp hp with rfl | hp
      · exact ⟨hx, rfl⟩
      · exact hasg p hp

/-- Transfer of the search to a subset of a poset. Let `code : X → ℕ` be injective, with `le`
reflecting the order, and let the list `es` list exactly the codes of the points of `S`. If the
search over `es` (in the order `es`) answers `true`, then every monotone self-map of the subtype
`↥S` has a fixed point. -/
theorem fixedPoint_of_noFpfExt {X : Type*} [PartialOrder X] (code : X → ℕ)
    (hcode : Injective code) (le : ℕ → ℕ → Bool)
    (hle : ∀ a b : X, a ≤ b ↔ le (code a) (code b) = true) (S : Set X) (es : List ℕ)
    (hes : ∀ n ∈ es, ∃ x ∈ S, code x = n) (hS : ∀ x ∈ S, code x ∈ es)
    (hchk : NoFpfExt le es es [] = true) (f : ↥S → ↥S) (hf : Monotone f) :
    ∃ x, f x = x := by
  classical
  let F : ℕ → ℕ := fun n =>
    if h : ∃ x : ↥S, code x = n then code (f (Classical.choose h)) else 0
  have hF : ∀ x : ↥S, F (code x) = code (f x) := by
    intro x
    have h : ∃ y : ↥S, code y = code x := ⟨x, rfl⟩
    have hy : Classical.choose h = x := Subtype.ext (hcode (Classical.choose_spec h))
    simp only [F, h, ↓reduceDIte, hy]
  have hpt : ∀ n ∈ es, ∃ x : ↥S, code x = n := by
    intro n hn
    obtain ⟨x, hx, rfl⟩ := hes n hn
    exact ⟨⟨x, hx⟩, rfl⟩
  obtain ⟨n, hn, hfix⟩ := noFpfExt_sound le es F
    (by
      intro n hn
      obtain ⟨x, rfl⟩ := hpt n hn
      rw [hF]
      exact hS _ (f x).property)
    (by
      intro n hn m hm hnm
      obtain ⟨x, rfl⟩ := hpt n hn
      obtain ⟨y, rfl⟩ := hpt m hm
      rw [hF, hF, ← hle]
      exact hf ((hle x y).mpr hnm))
    es [] hchk (fun _ h => h) (by simp only [List.not_mem_nil, IsEmpty.forall_iff, implies_true])
  obtain ⟨x, rfl⟩ := hpt n hn
  rw [hF] at hfix
  exact ⟨x, Subtype.ext (hcode hfix)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4004

end

end _Consolidated_011
