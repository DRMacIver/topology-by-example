/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.Theorems.Consolidated.GeneralLayer012
public import TopologyByExample.Theorems.Consolidated.GeneralLayer030
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.Topology.Separation.Connected
public import Mathlib.Topology.Algebra.Group.OpenMapping
public import Mathlib.Topology.Metrizable.Basic

/-!
# Components of countably compact minimal nilpotent groups

TBE-OP-3298 (Dikranjan–Megrelishvili, Question 8.23): if `G` is a countably compact minimal
nilpotent topological group whose identity component `c(G)` has non-measurable cardinality,
then `c(G)` is compact. The answer is yes, in ZFC.

Embed `G` densely in a compact group `H`. Nilpotency passes to `H`, and the identity component
of a compact nilpotent group is central, so the closure `K` of `c(G)` in `H` is a compact
connected abelian group which is normal in `H`. Minimality of `G` implies that every nontrivial
closed subgroup of `K` meets `c(G)`. The dual of `K` is torsion-free, so `K` is a quotient of a
power `D ^ ι`, where `D` is the dual of the discrete rationals. The preimage `A` of `c(G)` is
sequentially closed, essential and maps onto every finite subproduct. The sets `S ⊆ ι` such that
`A` contains all of `D ^ S` form a `σ`-ideal; a closed essential subgroup of `D ^ ℕ` cannot miss
a point on every one of the coordinate axes; and non-measurability then shows that the complement
of some finite set belongs to the ideal. Hence `A = D ^ ι`.

The reductions (precompactness, centrality of the component, essentiality) are the standard
ones. The last step is proved directly here, instead of quoting the theorem of Dikranjan and
Megrelishvili on sequentially complete minimal abelian groups (Theorem 8.18 of their survey).

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Function Topology
open TopologyByExample.OpenProblems.RecentProgress3Part1
open TopologyByExample.OpenProblems.Solutions.CompactAbelian
open TopologyByExample.OpenProblems.Solutions.TbeOp0898

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3298

/-! ### The dual of the rationals -/

/-- The group of characters of the discrete additive group of rationals. -/
def Dual : Subgroup (ℚ → Circle) where
  carrier := {f | ∀ a b, f (a + b) = f a * f b}
  one_mem' := fun _ _ => by simp
  mul_mem' := fun hf hg a b => by
    simp only [Pi.mul_apply, hf a b, hg a b]
    exact mul_mul_mul_comm _ _ _ _
  inv_mem' := fun hf a b => by
    simp only [Pi.inv_apply, hf a b, mul_inv]

instance : CompactSpace Dual := by
  refine isCompact_iff_compactSpace.mp (IsClosed.isCompact ?_)
  change IsClosed {f : ℚ → Circle | ∀ a b, f (a + b) = f a * f b}
  simp only [ofPred_forall]
  exact isClosed_iInter fun a => isClosed_iInter fun b =>
    isClosed_eq (continuous_apply _) ((continuous_apply a).mul (continuous_apply b))

instance : TopologicalSpace.MetrizableSpace Dual :=
  IsEmbedding.subtypeVal.metrizableSpace

def hom (χ : Dual) : Multiplicative ℚ →* Circle :=
  MonoidHom.mk' (fun a => χ.val a.toAdd) fun _ _ => χ.property _ _

theorem apply_zero (χ : Dual) : χ.val 0 = 1 := (hom χ).map_one

theorem apply_sum {J : Type*} (χ : Dual) (s : Finset J) (f : J → ℚ) :
    χ.val (∑ j ∈ s, f j) = ∏ j ∈ s, χ.val (f j) :=
  map_prod (hom χ) (fun j => Multiplicative.ofAdd (f j)) s

theorem apply_intCast_mul (χ : Dual) (n : ℤ) (a : ℚ) : χ.val (n * a) = χ.val a ^ n := by
  have h := map_zpow (hom χ) (Multiplicative.ofAdd a) n
  rw [← ofAdd_zsmul, zsmul_eq_mul] at h
  exact h

def scale (c : ℚ) : Dual →* Dual where
  toFun χ := ⟨fun q => χ.val (c * q), fun a b => by
    change χ.val (c * (a + b)) = χ.val (c * a) * χ.val (c * b)
    rw [mul_add]
    exact χ.property _ _⟩
  map_one' := rfl
  map_mul' _ _ := rfl

theorem continuous_scale (c : ℚ) : Continuous (scale c) := by
  refine Continuous.subtype_mk (continuous_pi fun q => ?_) _
  exact (continuous_apply (c * q)).comp continuous_subtypeVal

theorem exists_ne_one : ∃ χ : Dual, ∃ q : ℚ, χ.val q ≠ 1 := by
  refine ⟨⟨fun q => Circle.exp q, fun a b => by
    change Circle.exp ((a + b : ℚ) : ℝ) = Circle.exp a * Circle.exp b
    rw [Rat.cast_add, Circle.exp_add]⟩, 1, ?_⟩
  change Circle.exp ((1 : ℚ) : ℝ) ≠ 1
  rw [Rat.cast_one, Ne, Circle.exp_eq_one]
  rintro ⟨n, hn⟩
  have hp := Real.two_le_pi
  rcases le_or_gt n 0 with h | h
  · have h' : (n : ℝ) ≤ 0 := by exact_mod_cast h
    nlinarith
  · have h' : (1 : ℝ) ≤ n := by exact_mod_cast h
    nlinarith

/-! ### Characters of powers of the dual -/

def pairing {J : Type*} (y : J →₀ ℚ) (w : J → Dual) : Circle :=
  y.prod fun j q => (w j).val q

theorem pairing_add {J : Type*} (y z : J →₀ ℚ) (w : J → Dual) :
    pairing (y + z) w = pairing y w * pairing z w :=
  Finsupp.prod_add_index' (fun j => apply_zero (w j)) fun j a b => (w j).property a b

theorem pairing_mul {J : Type*} (y : J →₀ ℚ) (v w : J → Dual) :
    pairing y (v * w) = pairing y v * pairing y w :=
  Finset.prod_mul_distrib

theorem pairing_one {J : Type*} (y : J →₀ ℚ) : pairing y (1 : J → Dual) = 1 :=
  Finset.prod_eq_one fun _ _ => rfl

theorem pairing_single {J : Type*} (j : J) (q : ℚ) (w : J → Dual) :
    pairing (Finsupp.single j q) w = (w j).val q :=
  Finsupp.prod_single_index (apply_zero (w j))

theorem continuous_pairing {J : Type*} (y : J →₀ ℚ) :
    Continuous (pairing y : (J → Dual) → Circle) :=
  continuous_finsetProd _ fun j _ =>
    (continuous_apply (y j)).comp (continuous_subtypeVal.comp (continuous_apply j))

def pairingChar {J : Type*} (y : J →₀ ℚ) : ContinuousMonoidHom (J → Dual) Circle :=
  ⟨⟨⟨pairing y, pairing_one y⟩, pairing_mul y⟩, continuous_pairing y⟩

theorem exists_pairing (C : Subgroup (ℕ → Dual)) (hC : IsClosed (C : Set (ℕ → Dual)))
    {w : ℕ → Dual} (hw : w ∉ C) :
    ∃ y : ℕ →₀ ℚ, (∀ c ∈ C, pairing y c = 1) ∧ pairing y w ≠ 1 := by
  obtain ⟨ψ, h1, h2⟩ := exists_char_of_notMem C hC hw
  let M : Subgroup (ContinuousMonoidHom (ℕ → Dual) Circle) :=
    { carrier := {χ | ∃ y : ℕ →₀ ℚ, ∀ v, χ v = pairing y v}
      one_mem' := ⟨0, fun _ => rfl⟩
      mul_mem' := by
        rintro a b ⟨y, hy⟩ ⟨z, hz⟩
        refine ⟨y + z, fun v => ?_⟩
        rw [pairing_add, ← hy, ← hz]
        rfl
      inv_mem' := by
        rintro a ⟨y, hy⟩
        refine ⟨-y, fun v => ?_⟩
        have h : pairing (-y) v * pairing y v = 1 := by
          rw [← pairing_add, neg_add_cancel]
          rfl
        rw [eq_inv_of_mul_eq_one_left h, ← hy]
        rfl }
  have hsep : ∀ x : ℕ → Dual, (∀ χ ∈ M, χ x = 1) → x = 1 := by
    intro x hx
    funext j
    apply Subtype.ext
    funext q
    have h := hx (pairingChar (Finsupp.single j q)) ⟨_, fun _ => rfl⟩
    exact (pairing_single j q x).symm.trans h
  obtain ⟨y, hy⟩ := mem_of_separating M hsep ψ
  exact ⟨y, fun c hc => (hy c).symm.trans (h1 c hc), fun h => h2 ((hy w).trans h)⟩

/-! ### Closed essential subgroups -/

def coeff (a : ℕ → ℕ → ℚ) : ℕ → ℚ
  | k => ((k.factorial : ℚ)⁻¹ - ∑ i : Fin k, a k i * coeff a i) / a k k
  decreasing_by exact i.isLt

theorem sum_coeff (a : ℕ → ℕ → ℚ) (k : ℕ) (h : a k k ≠ 0) :
    ∑ i ∈ Finset.range (k + 1), a k i * coeff a i = (k.factorial : ℚ)⁻¹ := by
  rw [Finset.sum_range_succ, ← Fin.sum_univ_eq_sum_range fun i => a k i * coeff a i]
  conv_lhs => arg 2; arg 2; rw [coeff]
  rw [mul_div_cancel₀ _ h]
  ring

theorem eq_one_of_factorial (χ : Dual) (h : ∀ k : ℕ, χ.val (k.factorial : ℚ)⁻¹ = 1) :
    χ = 1 := by
  apply Subtype.ext
  funext q
  obtain ⟨m, hm⟩ := Nat.dvd_factorial q.den_pos le_rfl
  have hm0 : (m : ℚ) ≠ 0 := by
    have : m ≠ 0 := by
      rintro rfl
      exact Nat.factorial_ne_zero q.den (by rw [hm, mul_zero])
    exact_mod_cast this
  have hd : (q.den : ℚ) ≠ 0 := by exact_mod_cast q.den_nz
  have hq : q = ((q.num * m : ℤ) : ℚ) * (q.den.factorial : ℚ)⁻¹ := by
    conv_lhs => rw [← Rat.num_div_den q]
    rw [hm]
    push_cast
    field_simp
  change χ.val q = 1
  rw [hq, apply_intCast_mul, h, one_zpow]

theorem not_forall_mulSingle_notMem (C : Subgroup (ℕ → Dual))
    (hC : IsClosed (C : Set (ℕ → Dual)))
    (hess : ∀ E : Subgroup (ℕ → Dual), IsClosed (E : Set (ℕ → Dual)) → E ⊓ C = ⊥ → E = ⊥)
    (t : ℕ → Dual) : ¬ ∀ n, Pi.mulSingle n (t n) ∉ C := by
  classical
  intro hbad
  choose y hyC hyt using fun n => exists_pairing C hC (hbad n)
  have hyn : ∀ n, y n n ≠ 0 := by
    intro n h0
    apply hyt n
    refine Finset.prod_eq_one fun j hj => ?_
    have hj' : j ≠ n := fun h => Finsupp.mem_support_iff.mp hj (h ▸ h0)
    simp only [Pi.mulSingle_eq_of_ne hj']
    rfl
  let next : ℕ → ℕ := fun m => max m ((y m).support.sup id) + 1
  let N : ℕ → ℕ := fun k => next^[k] 0
  have hN : ∀ k, N (k + 1) = next (N k) := fun k => iterate_succ_apply' next k 0
  have hNmono : StrictMono N := strictMono_nat_of_lt_succ fun k => by
    rw [hN]
    exact Nat.lt_succ_of_le (le_max_left _ _)
  have hsupp : ∀ k i, k < i → N i ∉ (y (N k)).support := by
    intro k i hki hmem
    have h1 : N i ≤ (y (N k)).support.sup id := Finset.le_sup (f := id) hmem
    have h2 : N (k + 1) ≤ N i := hNmono.monotone hki
    rw [hN] at h2
    have h3 : (y (N k)).support.sup id < next (N k) := Nat.lt_succ_of_le (le_max_right _ _)
    omega
  let a : ℕ → ℕ → ℚ := fun k i => y (N k) (N i)
  let c : ℕ → ℚ := Function.extend N (coeff a) 0
  have hc : ∀ i, c (N i) = coeff a i := fun i => hNmono.injective.extend_apply _ _ i
  have hsum : ∀ k, ∑ j ∈ (y (N k)).support, c j * y (N k) j = (k.factorial : ℚ)⁻¹ := by
    intro k
    have h1 : ∑ j ∈ (y (N k)).support, c j * y (N k) j =
        ∑ j ∈ (y (N k)).support ∪ (Finset.range (k + 1)).image N, c j * y (N k) j := by
      refine Finset.sum_subset Finset.subset_union_left fun j _ hj => ?_
      rw [Finsupp.notMem_support_iff.mp hj, mul_zero]
    have h2 : ∑ j ∈ (Finset.range (k + 1)).image N, c j * y (N k) j =
        ∑ j ∈ (y (N k)).support ∪ (Finset.range (k + 1)).image N, c j * y (N k) j := by
      refine Finset.sum_subset Finset.subset_union_right fun j hj hj' => ?_
      have hjs : j ∈ (y (N k)).support := (Finset.mem_union.mp hj).resolve_right hj'
      have hcj : c j = 0 := by
        refine extend_apply' _ _ _ fun ⟨i, hi⟩ => ?_
        subst hi
        rcases lt_or_ge k i with h | h
        · exact hsupp k i h hjs
        · exact hj' (Finset.mem_image_of_mem N (Finset.mem_range.mpr (Nat.lt_succ_of_le h)))
      rw [hcj, zero_mul]
    rw [h1, ← h2, Finset.sum_image hNmono.injective.injOn]
    rw [← sum_coeff a k (hyn (N k))]
    exact Finset.sum_congr rfl fun i _ => by rw [hc, mul_comm]
  let e : Dual →* (ℕ → Dual) := MonoidHom.pi fun j => scale (c j)
  have he : Continuous e := continuous_pi fun j => continuous_scale (c j)
  have hEc : IsClosed (e.range : Set (ℕ → Dual)) := by
    rw [MonoidHom.coe_range]
    exact (isCompact_range he).isClosed
  have hEC : e.range ⊓ C = ⊥ := by
    rw [eq_bot_iff]
    rintro w ⟨⟨χ, rfl⟩, hw⟩
    have hχ : χ = 1 := by
      refine eq_one_of_factorial χ fun k => ?_
      rw [← hsum k, apply_sum]
      exact hyC (N k) _ hw
    rw [Subgroup.mem_bot, hχ, map_one]
  have hbot := hess _ hEc hEC
  obtain ⟨χ, q, hq⟩ := exists_ne_one
  have h1 : e χ = 1 := by
    have : e χ ∈ e.range := ⟨χ, rfl⟩
    rwa [hbot, Subgroup.mem_bot] at this
  have hd : coeff a 0 ≠ 0 := by
    have h := sum_coeff a 0 (hyn (N 0))
    intro h0
    simp [h0] at h
  have h2 := congrArg (fun w : ℕ → Dual => (w (N 0)).val (q / coeff a 0)) h1
  apply hq
  change χ.val (c (N 0) * (q / coeff a 0)) = 1 at h2
  rwa [hc, mul_div_cancel₀ _ hd] at h2

/-! ### The ideal of full coordinate sets -/

theorem exists_approx : ∃ g : ℕ → Dual → Dual,
    (∀ n, (range (g n)).Finite) ∧ (∀ n, g n 1 = 1) ∧
      ∀ χ, Tendsto (fun n => g n χ) atTop (𝓝 χ) := by
  classical
  let _ := TopologicalSpace.metrizableSpaceMetric Dual
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq Dual
  let d : ℕ → Dual := fun k => Nat.casesOn k 1 u
  have hd : DenseRange d := hu.mono (range_subset_iff.mpr fun k => ⟨k + 1, rfl⟩)
  have hne : ∀ n, ((Finset.range (n + 1)).image d).Nonempty := fun n =>
    ⟨d 0, Finset.mem_image_of_mem d (Finset.mem_range.mpr n.succ_pos)⟩
  choose g hg hmin using fun n χ =>
    Finset.exists_min_image _ (fun z => dist χ z) (hne n)
  refine ⟨g, fun n => ?_, fun n => ?_, fun χ => ?_⟩
  · exact ((Finset.range (n + 1)).image d).finite_toSet.subset (range_subset_iff.mpr (hg n))
  · have h := hmin n 1 (d 0) (Finset.mem_image_of_mem d (Finset.mem_range.mpr n.succ_pos))
    change dist 1 (g n 1) ≤ dist (1 : Dual) 1 at h
    rw [dist_self] at h
    exact (dist_le_zero.mp h).symm
  · rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨k, hk⟩ := hd.exists_dist_lt χ hε
    refine ⟨k, fun n hn => ?_⟩
    rw [dist_comm]
    exact (hmin n χ (d k)
      (Finset.mem_image_of_mem d (Finset.mem_range.mpr (by omega)))).trans_lt hk

section Ideal

variable {ι : Type*} (A : Subgroup (ι → Dual))

def Full (S : Set ι) : Prop := ∀ x : ι → Dual, (∀ i ∉ S, x i = 1) → x ∈ A

theorem full_mono {S T : Set ι} (h : S ⊆ T) (hT : Full A T) : Full A S :=
  fun x hx => hT x fun i hi => hx i fun h' => hi (h h')

theorem full_union {S T : Set ι} (hS : Full A S) (hT : Full A T) : Full A (S ∪ T) := by
  classical
  intro x hx
  have h : x = S.piecewise x 1 * S.piecewise (1 : ι → Dual) x := by
    funext i
    by_cases hi : i ∈ S <;> simp [hi]
  rw [h]
  refine mul_mem (hS _ fun i hi => by simp [hi]) (hT _ fun i hi => ?_)
  by_cases h' : i ∈ S
  · simp [h']
  · simpa [h'] using hx i fun h => h.elim h' hi

theorem full_empty : Full A ∅ := fun x hx => by
  have : x = 1 := funext fun i => hx i (notMem_empty i)
  rw [this]
  exact one_mem A

variable (hseq : ∀ (u : ℕ → ι → Dual) (x), (∀ n, u n ∈ A) → Tendsto u atTop (𝓝 x) → x ∈ A)
include hseq

theorem full_iUnion {S : ℕ → Set ι} (hS : ∀ n, Full A (S n)) : Full A (⋃ n, S n) := by
  classical
  intro x hx
  have hfin : ∀ n, Full A (accumulate S n) := by
    intro n
    induction n with
    | zero => simpa [accumulate_zero_nat] using hS 0
    | succ n ih =>
      rw [accumulate_succ]
      exact full_union A ih (hS _)
  refine hseq (fun n => (accumulate S n).piecewise x 1) x
    (fun n => hfin n _ fun i hi => by simp [hi]) (tendsto_pi_nhds.mpr fun i => ?_)
  by_cases hi : i ∈ ⋃ n, S n
  · obtain ⟨m, hm⟩ := mem_iUnion.mp hi
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop m] with n hn
    have : i ∈ accumulate S n := mem_accumulate.mpr ⟨m, hn, hm⟩
    simp [this]
  · have h : ∀ n, i ∉ accumulate S n := fun n h => by
      obtain ⟨m, -, hm⟩ := mem_accumulate.mp h
      exact hi (mem_iUnion.mpr ⟨m, hm⟩)
    simp only [piecewise_eq_of_notMem _ _ _ (h _), hx i hi, Pi.one_apply]
    exact tendsto_const_nhds

theorem exists_of_not_full {S : Set ι} (hS : ¬ Full A S) :
    ∃ T ⊆ S, ∃ t : Dual, T.mulIndicator (fun _ => t) ∉ A := by
  classical
  by_contra! h
  apply hS
  intro x hx
  obtain ⟨g, hfin, hg1, hg⟩ := exists_approx
  refine hseq (fun n => g n ∘ x) x (fun n => ?_)
    (tendsto_pi_nhds.mpr fun i => hg (x i))
  have hR : (range (g n ∘ x)).Finite := (hfin n).subset (range_comp_subset_range _ _)
  have hprod : g n ∘ x =
      ∏ t ∈ hR.toFinset, (S ∩ (g n ∘ x) ⁻¹' {t}).mulIndicator fun _ => t := by
    funext i
    rw [Finset.prod_apply, Finset.prod_eq_single_of_mem (g n (x i))
      (hR.mem_toFinset.mpr ⟨i, rfl⟩)]
    · by_cases hi : i ∈ S
      · simp [hi]
      · simp [hi, hx i hi, hg1]
    · intro t _ ht
      exact mulIndicator_of_notMem (fun h' : i ∈ S ∩ (g n ∘ x) ⁻¹' {t} => ht h'.2.symm) _
  rw [hprod]
  exact prod_mem fun t _ => h _ inter_subset_left t

variable (hess : ∀ E : Subgroup (ι → Dual), IsClosed (E : Set (ι → Dual)) → E ⊓ A = ⊥ → E = ⊥)
include hess

theorem not_pairwise_disjoint (S : ℕ → Set ι) (hd : Pairwise (Disjoint on S)) :
    ¬ ∀ n, ¬ Full A (S n) := by
  classical
  intro hS
  choose T hTS t ht using fun n => exists_of_not_full A hseq (hS n)
  have huniq : ∀ i n m, i ∈ T n → i ∈ T m → n = m := by
    intro i n m hn hm
    by_contra h
    exact disjoint_left.mp (hd h) (hTS n hn) (hTS m hm)
  let m : (ℕ → Dual) →* (ι → Dual) :=
    { toFun := fun w i => if h : ∃ n, i ∈ T n then w h.choose else 1
      map_one' := by
        funext i
        split_ifs <;> rfl
      map_mul' := fun v w => by
        funext i
        by_cases h : ∃ n, i ∈ T n <;> simp [h] }
  have hm : Continuous m := by
    refine continuous_pi fun i => ?_
    change Continuous fun w : ℕ → Dual => if h : ∃ n, i ∈ T n then w h.choose else 1
    by_cases h : ∃ n, i ∈ T n
    · simp only [dite_eq_left h]
      exact continuous_apply _
    · simp only [dite_eq_right h]
      exact continuous_const
  have hsingle : ∀ n, m (Pi.mulSingle n (t n)) = (T n).mulIndicator fun _ => t n := by
    intro n
    funext i
    change (if h : ∃ k, i ∈ T k then (Pi.mulSingle n (t n) : ℕ → Dual) h.choose else 1) = _
    by_cases hi : i ∈ T n
    · have h : ∃ k, i ∈ T k := ⟨n, hi⟩
      rw [dite_eq_left h, huniq i _ _ h.choose_spec hi, Pi.mulSingle_eq_same,
        mulIndicator_of_mem hi]
    · rw [mulIndicator_of_notMem hi]
      split_ifs with h
      · have : h.choose ≠ n := fun e => hi (e ▸ h.choose_spec)
        rw [Pi.mulSingle_eq_of_ne this]
      · rfl
  have hC : IsClosed ((A.comap m : Subgroup (ℕ → Dual)) : Set (ℕ → Dual)) := by
    refine IsSeqClosed.isClosed fun u x hu hux => ?_
    exact hseq (fun n => m (u n)) (m x) hu ((hm.tendsto x).comp hux)
  refine not_forall_mulSingle_notMem (A.comap m) hC (fun E hE hEC => ?_) t
    fun n h => ht n (hsingle n ▸ h)
  have hmE : E.map m = ⊥ := by
    refine hess _ ?_ ?_
    · rw [Subgroup.coe_map]
      exact (hE.isCompact.image hm).isClosed
    · rw [eq_bot_iff]
      rintro _ ⟨⟨w, hw, rfl⟩, hwA⟩
      have : w ∈ E ⊓ A.comap m := ⟨hw, hwA⟩
      rw [hEC, Subgroup.mem_bot] at this
      rw [Subgroup.mem_bot, this, map_one]
  rw [eq_bot_iff, ← hEC]
  refine le_inf le_rfl fun w hw => ?_
  have : m w ∈ E.map m := ⟨w, hw, rfl⟩
  rw [hmE, Subgroup.mem_bot] at this
  change m w ∈ A
  rw [this]
  exact one_mem A

theorem eq_top_of_essential
    (hfin : ∀ (F : Finset ι) (z : ι → Dual), ∃ a ∈ A, ∀ i ∈ F, a i = z i)
    (hmeas : ∀ U : Ultrafilter ι,
      (∀ S : ℕ → Set ι, (∀ n, S n ∈ U) → (⋂ n, S n) ∈ U) → ∃ i, U = pure i) :
    A = ⊤ := by
  classical
  let F : Set ι := {i | ¬ Full A {i}}
  have hF : F.Finite := by
    by_contra h
    let f := Set.Infinite.natEmbedding F h
    refine not_pairwise_disjoint A hseq hess (fun n => {(f n).val}) (fun n m hnm => ?_)
      fun n => (f n).property
    exact disjoint_singleton.mpr fun e => hnm (f.injective (Subtype.ext e))
  have hsplit : ∀ S ⊆ Fᶜ, ¬ Full A S → ∃ T ⊆ S, ¬ Full A T ∧ ¬ Full A (S \ T) := by
    intro S hSF hS
    by_contra! h
    have hatom : ∀ T, Full A (S ∩ T) ∨ Full A (S \ T) := by
      intro T
      by_cases h' : Full A (S ∩ T)
      · exact .inl h'
      · have := h (S ∩ T) inter_subset_left h'
        rw [sdiff_self_inter] at this
        exact .inr this
    let f : Filter ι :=
      { sets := {T | Full A (S \ T)}
        univ_sets := by
          change Full A (S \ univ)
          rw [sdiff_univ]
          exact full_empty A
        sets_of_superset := fun hx hxy => full_mono A (sdiff_subset_sdiff_right hxy) hx
        inter_sets := fun {x y} hx hy => by
          change Full A (S \ (x ∩ y))
          rw [sdiff_inter]
          exact full_union A hx hy }
    have hf : ∀ T, Tᶜ ∉ f ↔ T ∈ f := by
      intro T
      change ¬ Full A (S \ Tᶜ) ↔ Full A (S \ T)
      rw [sdiff_compl]
      refine ⟨fun h' => (hatom T).resolve_left h', fun h1 h2 => hS ?_⟩
      have := full_union A h2 h1
      rwa [inter_union_sdiff] at this
    let U := Ultrafilter.ofComplNotMemIff f hf
    obtain ⟨i, hi⟩ := hmeas U fun T hT => by
      change Full A (S \ ⋂ n, T n)
      rw [sdiff_iInter]
      exact full_iUnion A hseq hT
    have hiU : ({i} : Set ι) ∈ U := by
      rw [hi]
      exact mem_singleton i
    change Full A (S \ {i}) at hiU
    have hiS : i ∈ S := by
      by_contra h'
      rw [sdiff_singleton_eq_self h'] at hiU
      exact hS hiU
    refine hSF hiS fun h' => hS ?_
    have := full_union A h' hiU
    rwa [union_sdiff_cancel (singleton_subset_iff.mpr hiS)] at this
  have hfull : Full A Fᶜ := by
    by_contra h
    have hstep : ∀ S : {S : Set ι // S ⊆ Fᶜ ∧ ¬ Full A S},
        ∃ T ⊆ S.val, ¬ Full A T ∧ ¬ Full A (S.val \ T) :=
      fun S => hsplit S.val S.property.left S.property.right
    choose T hTS hT hrest using hstep
    let R : ℕ → {S : Set ι // S ⊆ Fᶜ ∧ ¬ Full A S} := fun n =>
      Nat.rec ⟨Fᶜ, subset_rfl, h⟩
        (fun _ S => ⟨S.val \ T S, sdiff_subset.trans S.property.left, hrest S⟩) n
    have hR : Antitone fun n => (R n).val :=
      antitone_nat_of_succ_le fun n => sdiff_subset
    have hdis : ∀ n m, n < m → Disjoint (T (R n)) (T (R m)) := by
      intro n m hnm
      refine disjoint_left.mpr fun i hin him => ?_
      have : i ∈ (R (n + 1)).val := hR (show n + 1 ≤ m by omega) (hTS _ him)
      exact this.2 hin
    refine not_pairwise_disjoint A hseq hess (fun n => T (R n)) (fun n m hnm => ?_)
      fun n => hT _
    rcases lt_or_gt_of_ne hnm with h' | h'
    · exact hdis n m h'
    · exact (hdis m n h').symm
  rw [eq_top_iff]
  intro x _
  obtain ⟨a, ha, hax⟩ := hfin hF.toFinset x
  have : x * a⁻¹ ∈ A := by
    refine hfull _ fun i hi => ?_
    have hiF : i ∈ F := not_not.mp hi
    rw [Pi.mul_apply, Pi.inv_apply, hax i (hF.mem_toFinset.mpr hiF), mul_inv_cancel]
  simpa using mul_mem this ha

end Ideal

/-! ### Compact groups -/

theorem commute_of_mem_connectedComponent (H : Type) [Group H] [Group.IsNilpotent H] :
    ∀ [TopologicalSpace H] [IsTopologicalGroup H] [CompactSpace H] [T2Space H],
      ∀ x ∈ connectedComponent (1 : H), ∀ g : H, g * x * g⁻¹ * x⁻¹ = 1 := by
  refine Group.nilpotent_center_quotient_ind
    (P := fun H _ _ => ∀ [TopologicalSpace H] [IsTopologicalGroup H] [CompactSpace H] [T2Space H],
      ∀ x ∈ connectedComponent (1 : H), ∀ g : H, g * x * g⁻¹ * x⁻¹ = 1) H ?_ ?_
  · intro H _ _ _ _ _ _ x _ g
    exact Subsingleton.elim _ _
  · intro H _ _ ih _ _ _ _ x hx g
    have hZc : IsClosed (Subgroup.center H : Set H) := by
      rw [Subgroup.coe_center, ← Set.centralizer_univ]
      exact Set.isClosed_centralizer _
    let _ : CommGroup (Subgroup.center H) :=
      { (inferInstance : Group (Subgroup.center H)) with
        mul_comm := fun a b => Subtype.ext ((Subgroup.mem_center_iff.mp b.property a.val)) }
    have hmem : ∀ x ∈ connectedComponent (1 : H), ∀ g : H,
        g * x * g⁻¹ * x⁻¹ ∈ Subgroup.center H := by
      intro x hx g
      have hx' : (QuotientGroup.mk x : H ⧸ Subgroup.center H) ∈ connectedComponent 1 := by
        have hc : Continuous (QuotientGroup.mk : H → H ⧸ Subgroup.center H) :=
          continuous_quot_mk
        exact hc.image_connectedComponent_subset 1 (mem_image_of_mem _ hx)
      exact (QuotientGroup.eq_one_iff _).mp (ih _ hx' (QuotientGroup.mk g))
    let C := connectedComponent (1 : H)
    have : PreconnectedSpace C := Subtype.preconnectedSpace isPreconnected_connectedComponent
    have : CompactSpace (Subgroup.center H) :=
      isCompact_iff_compactSpace.mp hZc.isCompact
    let k : H → C → Subgroup.center H := fun g x =>
      ⟨g * x.val * g⁻¹ * x.val⁻¹, hmem x.val x.property g⟩
    have hk : Continuous fun p : H × C => k p.1 p.2 :=
      Continuous.subtype_mk (by fun_prop) _
    have key : ∀ (l : ContinuousMonoidHom (Subgroup.center H) Circle) (x : C) (g : H),
        l (k g x) = 1 := by
      intro l
      let W : Set C := {x | ∀ g, 0 < (l (k g x) : ℂ).re}
      have hre : Continuous fun p : H × C => (l (k p.1 p.2) : ℂ).re :=
        Complex.continuous_re.comp (continuous_subtypeVal.comp (l.continuous.comp hk))
      have hWo : IsOpen W := by
        have h : IsClosed (Prod.snd '' {p : H × C | (l (k p.1 p.2) : ℂ).re ≤ 0}) :=
          isClosedMap_snd_of_compactSpace _ (isClosed_le hre continuous_const)
        convert h.isOpen_compl using 1
        ext x
        simp [W, not_le]
      have hW : W = {x | ∀ g, l (k g x) = 1} := by
        ext x
        refine ⟨fun hx g => ?_, fun hx g => by simp [hx g]⟩
        have hpow : ∀ n : ℕ, l (k g x) ^ n = l (k (g ^ n) x) := by
          intro n
          induction n with
          | zero =>
            have : k 1 x = 1 := Subtype.ext (by simp [k])
            rw [pow_zero, pow_zero, this, map_one]
          | succ n ihn =>
            have : k (g ^ (n + 1)) x = k g x * k (g ^ n) x := by
              apply Subtype.ext
              have hc := (Subgroup.mem_center_iff.mp (hmem x.val x.property (g ^ n)) g)
              change g ^ (n + 1) * x.val * (g ^ (n + 1))⁻¹ * x.val⁻¹ =
                (g * x.val * g⁻¹ * x.val⁻¹) * (g ^ n * x.val * (g ^ n)⁻¹ * x.val⁻¹)
              calc g ^ (n + 1) * x.val * (g ^ (n + 1))⁻¹ * x.val⁻¹
                  = (g * (g ^ n * x.val * (g ^ n)⁻¹ * x.val⁻¹)) * (x.val * g⁻¹ * x.val⁻¹) := by
                    rw [pow_succ']
                    group
                _ = (g ^ n * x.val * (g ^ n)⁻¹ * x.val⁻¹) * (g * x.val * g⁻¹ * x.val⁻¹) := by
                    rw [hc]
                    group
                _ = _ := (Subgroup.mem_center_iff.mp (hmem x.val x.property g) _)
            rw [this, map_mul, ← ihn, pow_succ']
        exact eq_one_of_forall_re_pos _ fun n => by
          rw [← Circle.coe_pow, hpow]
          exact hx _
      have hWc : IsClosed W := by
        rw [hW, ofPred_forall]
        exact isClosed_iInter fun g => isClosed_eq
          (l.continuous.comp (hk.comp (Continuous.prodMk_right g))) continuous_const
      have huniv : W = univ := by
        refine IsClopen.eq_univ ⟨hWc, hWo⟩ ⟨⟨1, mem_connectedComponent⟩, ?_⟩
        rw [hW]
        intro g
        have : k g ⟨1, mem_connectedComponent⟩ = 1 := Subtype.ext (by simp [k])
        rw [this, map_one]
      intro x g
      have : x ∈ W := huniv ▸ mem_univ x
      rw [hW] at this
      exact this g
    have h1 : k g ⟨x, hx⟩ = 1 := by
      by_contra h
      obtain ⟨l, hl⟩ := charsSeparate_of_compact (Subgroup.center H) _ h
      exact hl (key l _ _)
    exact congrArg Subtype.val h1
where
  eq_one_of_forall_re_pos (z : Circle) (h : ∀ n : ℕ, 0 < ((z : ℂ) ^ n).re) : z = 1 := by
    have hz : Circle.exp (Complex.arg z) = z := Circle.exp_arg z
    set θ := Complex.arg z with hθ
    have hcos : ∀ n : ℕ, 0 < Real.cos (n * |θ|) := by
      intro n
      have h' := h n
      rw [← hz, Circle.coe_exp, ← Complex.exp_natCast_mul, ← mul_assoc, ← Complex.ofReal_natCast,
        ← Complex.ofReal_mul, Complex.exp_ofReal_mul_I_re] at h'
      rwa [← Nat.abs_cast (R := ℝ), ← abs_mul, Real.cos_abs]
    rcases eq_or_ne θ 0 with h0 | h0
    · rw [← hz, h0, Circle.exp_zero]
    exfalso
    have hpos : 0 < |θ| := abs_pos.mpr h0
    have hpi := Real.pi_pos
    have hlt : |θ| < Real.pi / 2 := by
      by_contra! hge
      have hle : |θ| ≤ Real.pi := Complex.abs_arg_le_pi _
      have := Real.cos_nonpos_of_pi_div_two_le_of_le hge (by linarith)
      have h1 := hcos 1
      rw [Nat.cast_one, one_mul] at h1
      linarith
    set n := ⌈Real.pi / 2 / |θ|⌉₊ with hn
    have h1 : Real.pi / 2 ≤ n * |θ| := (div_le_iff₀ hpos).mp (Nat.le_ceil _)
    have h2 : (n : ℝ) * |θ| < Real.pi / 2 + |θ| := by
      have := Nat.ceil_lt_add_one (a := Real.pi / 2 / |θ|) (by positivity)
      have := mul_lt_mul_of_pos_right this hpos
      rwa [add_mul, div_mul_cancel₀ _ hpos.ne', one_mul] at this
    have := Real.cos_nonpos_of_pi_div_two_le_of_le h1 (by linarith)
    exact (hcos n).not_ge this

/-! ### Non-measurability -/

theorem iInter_mem_of_nonMeasurable {α ι : Type*} [Nonempty α]
    (hα : IsNonMeasurableType α) (U : Ultrafilter ι)
    (hU : ∀ S : ℕ → Set ι, (∀ n, S n ∈ U) → (⋂ n, S n) ∈ U)
    (W : α → Set ι) (hW : ∀ a, W a ∈ U) : (⋂ a, W a) ∈ U := by
  classical
  by_contra h
  obtain ⟨a₁⟩ := ‹Nonempty α›
  let f : ι → α := fun i => if h : ∃ a, i ∉ W a then h.choose else a₁
  have hpure : ∃ a, U.map f = pure a := by
    by_contra! h'
    obtain ⟨S, hS, hS'⟩ := hα (U.map f) h'
    apply hS'
    change f ⁻¹' (⋂ n, S n) ∈ U
    rw [preimage_iInter]
    exact hU _ hS
  obtain ⟨a, ha⟩ := hpure
  have hfa : f ⁻¹' {a} ∈ U := by
    change {a} ∈ U.map f
    rw [ha]
    exact mem_singleton a
  obtain ⟨i, ⟨hi, hi'⟩, hiW⟩ := U.nonempty_of_mem
    (inter_mem (inter_mem (U.compl_mem_iff_notMem.mpr h) hfa) (hW a))
  have hex : ∃ a, i ∉ W a := by simpa using hi
  have hfi : f i = hex.choose := dite_eq_left hex
  apply hex.choose_spec
  rw [← hfi, show f i = a from hi']
  exact hiW

theorem preimage_mem_of_compact {ι T : Type*} [TopologicalSpace T] [CompactSpace T]
    [T1Space T] [SecondCountableTopology T] (U : Ultrafilter ι)
    (hU : ∀ S : ℕ → Set ι, (∀ n, S n ∈ U) → (⋂ n, S n) ∈ U) (f : ι → T) :
    ∃ c, f ⁻¹' {c} ∈ U := by
  obtain ⟨c, -, hc⟩ := isCompact_univ.ultrafilter_le_nhds (U.map f) (by simp)
  obtain ⟨V, hV⟩ := (𝓝 c).exists_antitone_basis
  refine ⟨c, ?_⟩
  have h : (⋂ n, f ⁻¹' V n) ∈ U := hU _ fun n => hc (hV.toHasBasis.mem_of_mem trivial)
  refine mem_of_superset h fun i hi => ?_
  have : f i ∈ (𝓝 c).ker := by
    rw [hV.toHasBasis.ker]
    exact mem_iInter₂.mpr fun n _ => mem_iInter.mp hi n
  rwa [ker_nhds] at this

/-! ### The theorem -/

def lcs (G : Type) [Group G] : ℕ → Subgroup G
  | 0 => ⊤
  | n + 1 => Subgroup.closure
      {g : G | ∃ a ∈ (univ : Set G), ∃ b ∈ lowerCentralSeries n G, g = a * b * a⁻¹ * b⁻¹}

theorem coe_lcs (G : Type) [Group G] (n : ℕ) :
    (lcs G n : Set G) = lowerCentralSeries n G := by
  cases n <;> rfl

theorem isNilpotent_of_dense {G H : Type} [Group G] [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] (j : G →* H) (hj : DenseRange j)
    (hG : IsNilpotentGroup G) : Group.IsNilpotent H := by
  obtain ⟨n, hn⟩ := hG
  have h : ∀ k, Subgroup.lowerCentralSeries (⊤ : Subgroup H) k ≤
      ((lcs G k).map j).topologicalClosure := by
    intro k
    induction k with
    | zero =>
      intro x _
      change x ∈ closure (((lcs G 0).map j : Subgroup H) : Set H)
      rw [Subgroup.coe_map, coe_lcs]
      change x ∈ closure (j '' univ)
      rw [image_univ, hj.closure_range]
      trivial
    | succ k ih =>
      rw [Subgroup.lowerCentralSeries_succ, Subgroup.commutator_le]
      intro p hp q _
      change p * q * p⁻¹ * q⁻¹ ∈ closure (((lcs G (k + 1)).map j : Subgroup H) : Set H)
      have hp' : p ∈ closure (j '' (lcs G k : Set G)) := ih hp
      have hq' : q ∈ closure (range j) := hj q
      refine map_mem_closure₂ (f := fun p q : H => p * q * p⁻¹ * q⁻¹) (by fun_prop) hp' hq' ?_
      rintro _ ⟨u, hu, rfl⟩ _ ⟨v, rfl⟩
      refine ⟨u * v * u⁻¹ * v⁻¹, ?_, by simp⟩
      have hgen : v * u * v⁻¹ * u⁻¹ ∈ lcs G (k + 1) := by
        refine Subgroup.subset_closure ⟨v, mem_univ v, u, ?_, rfl⟩
        rwa [← coe_lcs]
      have := inv_mem hgen
      simpa [mul_assoc] using this
  refine Subgroup.nilpotent_iff_lowerCentralSeries.mpr ⟨n, eq_bot_iff.mpr ((h n).trans ?_)⟩
  refine Subgroup.topologicalClosure_minimal _ ?_ (by
    rw [Subgroup.coe_bot]
    exact isClosed_singleton)
  rintro _ ⟨u, hu, rfl⟩
  have hu' : u ∈ ({1} : Set G) := by
    rw [← hn, ← coe_lcs]
    exact hu
  rw [mem_singleton_iff.mp hu', map_one]
  exact one_mem _

/-! ### A cover of a compact connected abelian group -/

/-- A compact connected abelian group is a quotient of a power of `Dual`, and the exponents can be
labelled by pairs consisting of a character and an integer. -/
theorem exists_cover (K : Type) [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K]
    [CompactSpace K] [T2Space K] [ConnectedSpace K] :
    ∃ (ι : Type) (p : ι → ContinuousMonoidHom K Circle × ℤ) (ρ : (ι → Dual) →* K),
      Injective p ∧ Continuous ρ ∧ Surjective ρ := by
  classical
  let X := ContinuousMonoidHom K Circle
  have htor : ∀ (χ : X) (n : ℕ), 0 < n → χ ^ n = 1 → χ = 1 := by
    intro χ n hn h
    have hfin : {z : Circle | z ^ n = 1}.Finite := by
      have h1 : {z : ℂ | z ^ n = 1}.Finite :=
        (Polynomial.nthRootsFinset n (1 : ℂ)).finite_toSet.subset fun z hz =>
          (Polynomial.mem_nthRootsFinset hn 1).mpr hz
      refine (h1.preimage (f := fun z : Circle => (z : ℂ)) Circle.coe_injective.injOn).subset
        fun z hz => ?_
      change (z : ℂ) ^ n = 1
      rw [← Circle.coe_pow, show z ^ n = 1 from hz, Circle.coe_one]
    have hrange : (range χ).Subsingleton := by
      have hsub : range χ ⊆ {z : Circle | z ^ n = 1} := by
        rintro _ ⟨k, rfl⟩
        have hp : ∀ m : ℕ, (χ ^ m) k = χ k ^ m := by
          intro m
          induction m with
          | zero => rfl
          | succ m ih =>
            rw [pow_succ, pow_succ, ← ih]
            rfl
        change χ k ^ n = 1
        rw [← hp, h]
        rfl
      by_contra hnt
      exact IsPreconnected.infinite_of_nontrivial (isPreconnected_range χ.continuous)
        (not_subsingleton_iff.mp hnt) (hfin.subset hsub)
    refine DFunLike.ext _ _ fun k => ?_
    exact hrange ⟨k, rfl⟩ ⟨1, map_one χ⟩
  let V := TensorProduct ℤ ℚ (Additive X)
  let e : Additive X →ₗ[ℤ] V := TensorProduct.mk ℤ ℚ (Additive X) 1
  have : IsLocalizedModule (nonZeroDivisors ℤ) e :=
    (isLocalizedModule_iff_isBaseChange (nonZeroDivisors ℤ) ℚ e).mpr
      (TensorProduct.isBaseChange ℤ (Additive X) ℚ)
  have he : Injective e := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨⟨s, hs⟩, hsx⟩ := (IsLocalizedModule.eq_zero_iff (nonZeroDivisors ℤ) e).mp hx
    have hs0 : s ≠ 0 := nonZeroDivisors.ne_zero hs
    have h1 : s.natAbs • x = 0 := by
      have h2 : (s.natAbs : ℤ) • x = 0 := by
        rcases Int.natAbs_eq s with h | h
        · rw [← h]
          exact hsx
        · have h3 : (s.natAbs : ℤ) = -s := by omega
          rw [h3, neg_smul]
          exact neg_eq_zero.mpr hsx
      rwa [natCast_zsmul] at h2
    exact htor x.toMul s.natAbs (Int.natAbs_pos.mpr hs0) h1
  let b := Module.Basis.ofVectorSpace ℚ V
  let ι := Module.Basis.ofVectorSpaceIndex ℚ V
  let y : X → (ι →₀ ℚ) := fun χ => b.repr (e (Additive.ofMul χ))
  have hymul : ∀ χ ξ, y (χ * ξ) = y χ + y ξ := fun χ ξ => by
    simp only [y, ofMul_mul, map_add]
  let Φ : (ι → Dual) →* (X → Circle) :=
    MonoidHom.pi fun χ => (pairingChar (y χ) : (ι → Dual) →* Circle)
  have hΦc : Continuous Φ := continuous_pi fun χ => continuous_pairing (y χ)
  let Ψ : K →* (X → Circle) := MonoidHom.pi fun χ : X => (χ : K →* Circle)
  have hΨc : Continuous Ψ := continuous_pi fun χ => χ.continuous
  have hΨi : Injective Ψ := by
    rw [injective_iff_map_eq_one]
    intro k hk
    by_contra h
    obtain ⟨χ, hχ⟩ := charsSeparate_of_compact K k h
    exact hχ (congrFun hk χ)
  have hΨe : IsClosedEmbedding Ψ := hΨc.isClosedEmbedding hΨi
  -- characters of the product of circles
  have hchar : ∀ (S : Subgroup (X → Circle)), IsClosed (S : Set (X → Circle)) → ∀ h ∉ S,
      ∃ ξ : X,
        ∃ θ : ContinuousMonoidHom (X → Circle) Circle, (∀ s ∈ S, θ s = 1) ∧ θ h ≠ 1 ∧
          (∀ k : K, θ (Ψ k) = ξ k) ∧
          ∀ w : ι → Dual, θ (Φ w) = pairing (y ξ) w := by
    intro S hS h hh
    obtain ⟨θ, hθS, hθh⟩ := exists_char_of_notMem S hS hh
    let M : Subgroup (ContinuousMonoidHom (X → Circle) Circle) :=
      { carrier := {θ | ∃ ξ : X, (∀ k : K, θ (Ψ k) = ξ k) ∧
          ∀ w : ι → Dual, θ (Φ w) = pairing (y ξ) w}
        one_mem' := by
          refine ⟨1, fun k => rfl, fun w => ?_⟩
          have : y 1 = 0 := by
            simp only [y, ofMul_one, map_zero]
          rw [this]
          rfl
        mul_mem' := by
          rintro a c ⟨ξ, h1, h2⟩ ⟨ζ, h3, h4⟩
          refine ⟨ξ * ζ, fun k => ?_, fun w => ?_⟩
          · change a (Ψ k) * c (Ψ k) = ξ k * ζ k
            rw [h1, h3]
          · change a (Φ w) * c (Φ w) = _
            rw [hymul, pairing_add, h2, h4]
        inv_mem' := by
          rintro a ⟨ξ, h1, h2⟩
          refine ⟨ξ⁻¹, fun k => ?_, fun w => ?_⟩
          · change (a (Ψ k))⁻¹ = (ξ k)⁻¹
            rw [h1]
          · change (a (Φ w))⁻¹ = _
            have : y ξ⁻¹ = -y ξ := by
              simp only [y, ofMul_inv, map_neg]
            have h' : pairing (-y ξ) w * pairing (y ξ) w = 1 := by
              rw [← pairing_add, neg_add_cancel]
              rfl
            rw [this, eq_inv_of_mul_eq_one_left h', h2] }
    have hsep : ∀ f : X → Circle, (∀ θ ∈ M, θ f = 1) → f = 1 := by
      intro f hf
      funext χ
      let ev : ContinuousMonoidHom (X → Circle) Circle :=
        ⟨Pi.evalMonoidHom (fun _ : X => Circle) χ, continuous_apply χ⟩
      refine hf ev ⟨χ, fun k => rfl, fun w => rfl⟩
    obtain ⟨ξ, h1, h2⟩ := mem_of_separating M hsep θ
    exact ⟨ξ, θ, hθS, hθh, h1, h2⟩
  have hΦΨ : ∀ w, Φ w ∈ Ψ.range := by
    intro w
    by_contra h
    obtain ⟨ξ, θ, hθS, hθh, h1, h2⟩ := hchar Ψ.range (by
      rw [MonoidHom.coe_range]
      exact hΨe.isClosed_range) _ h
    have hξ : ξ = 1 := by
      refine DFunLike.ext _ _ fun k => ?_
      rw [← h1]
      exact hθS _ ⟨k, rfl⟩
    apply hθh
    have : y 1 = 0 := by
      simp only [y, ofMul_one, map_zero]
    rw [h2, hξ, this]
    rfl
  have hΨΦ : ∀ k, Ψ k ∈ Φ.range := by
    intro k
    by_contra h
    obtain ⟨ξ, θ, hθS, hθh, h1, h2⟩ := hchar Φ.range (by
      rw [MonoidHom.coe_range]
      exact (isCompact_range hΦc).isClosed) _ h
    have hy : y ξ = 0 := by
      refine Finsupp.ext fun m => ?_
      by_contra hm
      obtain ⟨χ, q, hq⟩ := exists_ne_one
      have h3 := hθS _ ⟨Pi.mulSingle m (scale (q / y ξ m) χ), rfl⟩
      rw [h2] at h3
      have h4 : pairing (y ξ) (Pi.mulSingle m (scale (q / y ξ m) χ)) = χ.val q := by
        refine (Finset.prod_eq_single m (fun n _ hn => ?_) fun hn => ?_).trans ?_
        · change ((Pi.mulSingle m (scale (q / y ξ m) χ) : ι → Dual) n).val (y ξ n) = 1
          rw [Pi.mulSingle_eq_of_ne hn]
          rfl
        · exact absurd (Finsupp.mem_support_iff.mpr hm) hn
        · change ((Pi.mulSingle m (scale (q / y ξ m) χ) : ι → Dual) m).val (y ξ m) = χ.val q
          rw [Pi.mulSingle_eq_same]
          change χ.val (q / y ξ m * y ξ m) = χ.val q
          rw [div_mul_cancel₀ _ hm]
      exact hq (h4.symm.trans h3)
    have hξ : ξ = 1 := by
      have h3 : e (Additive.ofMul ξ) = 0 := b.repr.map_eq_zero_iff.mp hy
      exact he (h3.trans e.map_zero.symm)
    apply hθh
    rw [h1, hξ]
    rfl
  choose ρf hρf using hΦΨ
  let ρ : (ι → Dual) →* K := MonoidHom.mk' ρf fun v w => hΨi (by
    rw [map_mul, hρf, hρf, hρf, map_mul])
  have hρΨ : ∀ w, Ψ (ρ w) = Φ w := hρf
  have hρc : Continuous ρ := by
    rw [hΨe.isInducing.continuous_iff, show Ψ ∘ ρ = Φ from funext hρΨ]
    exact hΦc
  have hρs : Surjective ρ := by
    intro k
    obtain ⟨w, hw⟩ := hΨΦ k
    exact ⟨w, hΨi ((hρΨ w).trans hw)⟩
  have hsurj : ∀ m : ι, ∃ p : X × ℤ, p.2 ≠ 0 ∧ p.2 • b m = e (Additive.ofMul p.1) := by
    intro m
    obtain ⟨⟨x, s⟩, h⟩ := IsLocalizedModule.surj (nonZeroDivisors ℤ) e (b m)
    exact ⟨(x.toMul, s.val), nonZeroDivisors.ne_zero s.property, h⟩
  choose p hp0 hp using hsurj
  refine ⟨ι, p, ρ, fun n m hnm => ?_, hρc, hρs⟩
  have h4 : (p m).2 • b n = (p m).2 • b m := by
    have h := hp n
    rw [hnm] at h
    exact h.trans (hp m).symm
  have h5 : ((p m).2 : ℚ) ≠ 0 := Int.cast_ne_zero.mpr (hp0 m)
  rw [← Int.cast_smul_eq_zsmul ℚ, ← Int.cast_smul_eq_zsmul ℚ] at h4
  exact b.injective (smul_right_injective V h5 h4)

/-- If characters separate the labels and a non-measurable set is dense, then every countably
complete ultrafilter on the labels is principal. -/
theorem eq_pure_of_labels {α K ι : Type*} [Monoid K] [TopologicalSpace K] [Nonempty α]
    (hα : IsNonMeasurableType α) (i : α → K) (hi : DenseRange i)
    (p : ι → ContinuousMonoidHom K Circle × ℤ) (hp : Injective p) (U : Ultrafilter ι)
    (hU : ∀ S : ℕ → Set ι, (∀ n, S n ∈ U) → (⋂ n, S n) ∈ U) : ∃ m, U = pure m := by
  obtain ⟨s, hs⟩ : ∃ s : ℤ, (fun m => (p m).2) ⁻¹' {s} ∈ U := by
    by_contra! h
    obtain ⟨g, hg⟩ := exists_surjective_nat ℤ
    have : (⋂ n : ℕ, ((fun m => (p m).2) ⁻¹' {g n})ᶜ) ∈ U :=
      hU _ fun n => U.compl_mem_iff_notMem.mpr (h _)
    obtain ⟨m, hm⟩ := U.nonempty_of_mem this
    obtain ⟨n, hn⟩ := hg (p m).2
    exact mem_iInter.mp hm n hn.symm
  have hconst : ∀ a : α, ∃ c : Circle, (fun m => (p m).1 (i a)) ⁻¹' {c} ∈ U :=
    fun a => preimage_mem_of_compact U hU _
  choose c hc using hconst
  have hall : (⋂ a : α, (fun m => (p m).1 (i a)) ⁻¹' {c a}) ∈ U :=
    iInter_mem_of_nonMeasurable hα U hU _ hc
  obtain ⟨m, hms, hmc⟩ := U.nonempty_of_mem (inter_mem hs hall)
  refine ⟨m, ?_⟩
  have hsub : (fun m => (p m).2) ⁻¹' {s} ∩ (⋂ a : α, (fun m => (p m).1 (i a)) ⁻¹' {c a}) ⊆
      {m} := by
    rintro n ⟨hns, hnc⟩
    have h1 : (p n).1 = (p m).1 := by
      have h2 : EqOn (p n).1 (p m).1 (range i) := by
        rintro _ ⟨a, rfl⟩
        exact (mem_iInter.mp hnc a).trans (mem_iInter.mp hmc a).symm
      exact DFunLike.coe_injective
        (Continuous.ext_on hi (p n).1.continuous (p m).1.continuous h2)
    exact hp (Prod.ext h1 ((show (p n).2 = s from hns).trans (show (p m).2 = s from hms).symm))
  have hmU : ({m} : Set ι) ∈ U := mem_of_superset (inter_mem hs hall) hsub
  obtain ⟨n, hn, hn'⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton m) hmU
  rw [mem_singleton_iff.mp hn] at hn'
  exact hn'

/-- In a compact connected abelian group, a dense, essential, countably compact subgroup of
non-measurable cardinality is the whole group. -/
theorem eq_top_of_countablyCompact {K α : Type} [CommGroup K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] [T2Space K] [ConnectedSpace K] [Nonempty α]
    (B : Subgroup K) (hd : Dense (B : Set K))
    (hcc : ∀ a : ℕ → K, (∀ n, a n ∈ B) →
      ∃ b ∈ B, ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ atTop ∧ Tendsto a u (𝓝 b))
    (hess : ∀ E : Subgroup K, IsClosed (E : Set K) → E ⊓ B = ⊥ → E = ⊥)
    (hα : IsNonMeasurableType α) (i : α → K) (hi : range i = B) : B = ⊤ := by
  classical
  obtain ⟨ι, p, ρ, hp, hρc, hρs⟩ := exists_cover K
  have hρo : IsOpenMap ρ := MonoidHom.isOpenMap_of_sigmaCompact ρ hρs hρc
  let P : Subgroup (ι → Dual) := B.comap ρ
  have hPseq : ∀ (u : ℕ → ι → Dual) (x), (∀ n, u n ∈ P) → Tendsto u atTop (𝓝 x) → x ∈ P := by
    intro u x hu hux
    obtain ⟨a, ha, v, hv, hva⟩ := hcc (fun n => ρ (u n)) hu
    have h1 : Tendsto (fun n => ρ (u n)) atTop (𝓝 (ρ x)) := (hρc.tendsto x).comp hux
    change ρ x ∈ B
    rwa [tendsto_nhds_unique (h1.mono_left hv) hva]
  have hPess : ∀ E : Subgroup (ι → Dual), IsClosed (E : Set (ι → Dual)) → E ⊓ P = ⊥ → E = ⊥ := by
    intro E hE hEP
    have hρE : E.map ρ = ⊥ := by
      refine hess _ ?_ ?_
      · rw [Subgroup.coe_map]
        exact (hE.isCompact.image hρc).isClosed
      · rw [eq_bot_iff]
        rintro _ ⟨⟨w, hw, rfl⟩, hwA⟩
        have : w ∈ E ⊓ P := ⟨hw, hwA⟩
        rw [hEP, Subgroup.mem_bot] at this
        rw [Subgroup.mem_bot, this, map_one]
    rw [eq_bot_iff, ← hEP]
    refine le_inf le_rfl fun w hw => ?_
    have : ρ w ∈ E.map ρ := ⟨w, hw, rfl⟩
    rw [hρE, Subgroup.mem_bot] at this
    change ρ w ∈ B
    rw [this]
    exact one_mem B
  have hPdense : Dense (P : Set (ι → Dual)) := hd.preimage hρo
  have hPfin : ∀ (F : Finset ι) (z : ι → Dual), ∃ a ∈ P, ∀ i ∈ F, a i = z i := by
    intro F z
    let r : (ι → Dual) → (F → Dual) := fun w i => w i.val
    have hr : Continuous r := continuous_pi fun i => continuous_apply _
    have hrs : Surjective r := fun v => by
      refine ⟨fun i => if h : i ∈ F then v ⟨i, h⟩ else 1, funext fun i => ?_⟩
      exact dite_eq_left i.property
    have hZd : Dense (r '' P) := hrs.denseRange.dense_image hr hPdense
    have hZc : IsClosed (r '' (P : Set (ι → Dual))) := by
      refine IsSeqClosed.isClosed fun z x hz hzx => ?_
      choose w hw hwz using hz
      obtain ⟨a, ha, v, hv, hva⟩ := hcc (fun n => ρ (w n)) hw
      obtain ⟨x', -, hx'⟩ := isCompact_univ.ultrafilter_le_nhds (v.map w) (by simp)
      have hwx : Tendsto w v (𝓝 x') := hx'
      refine ⟨x', ?_, ?_⟩
      · have h1 : Tendsto (fun n => ρ (w n)) v (𝓝 (ρ x')) := (hρc.tendsto x').comp hwx
        change ρ x' ∈ B
        rwa [tendsto_nhds_unique h1 hva]
      · refine tendsto_nhds_unique ((hr.tendsto x').comp hwx) ?_
        exact (hzx.mono_left hv).congr fun n => (hwz n).symm
    have : (fun i : F => z i.val) ∈ r '' (P : Set (ι → Dual)) := by
      rw [← hZc.closure_eq, hZd.closure_eq]
      trivial
    obtain ⟨a, ha, haz⟩ := this
    exact ⟨a, ha, fun i hi => congrFun haz ⟨i, hi⟩⟩
  have hidense : DenseRange i := by
    change Dense (range i)
    rwa [hi]
  have htop : P = ⊤ := eq_top_of_essential P hPseq hPess hPfin fun U hU =>
    eq_pure_of_labels hα i hidense p hp U hU
  refine eq_top_iff.mpr fun k _ => ?_
  obtain ⟨w, rfl⟩ := hρs k
  exact (htop ▸ Subgroup.mem_top w : w ∈ P)

/-! ### Minimality and the theorem -/

/-- Minimality of `G` makes every nontrivial closed subgroup of a central closed subgroup `K` of a
compactification `H` meet `G`. -/
theorem essential_of_minimal {G H : Type*} [Group G] [t : TopologicalSpace G] [Group H]
    [TopologicalSpace H] [IsTopologicalGroup H] [CompactSpace H]
    (j : G →* H) (hj : IsEmbedding j) (hjd : DenseRange j)
    (hmin : ∀ t' : TopologicalSpace G, t ≤ t' → @IsTopologicalGroup G t' _ → @T2Space G t' → t' = t)
    (K : Subgroup H) [T2Space H] (hKc : IsClosed (K : Set H))
    (hcentral : ∀ k ∈ K, ∀ g : H, g * k = k * g) (B : Subgroup K) (A : Set G)
    (hKA : ∀ g : G, j g ∈ K → g ∈ A) (hB : ∀ (g : G) (k : K), g ∈ A → j g = k.val → k ∈ B)
    (E : Subgroup K) (hE : IsClosed (E : Set K)) (hEA : E ⊓ B = ⊥) : E = ⊥ := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hKc.isCompact
  let N : Subgroup H := E.map K.subtype
  have hNn : N.Normal := ⟨by
    rintro _ ⟨k, hk, rfl⟩ g
    have : g * k.val * g⁻¹ = k.val := by rw [hcentral k.val k.property g, mul_inv_cancel_right]
    change g * k.val * g⁻¹ ∈ N
    rw [this]
    exact ⟨k, hk, rfl⟩⟩
  have hNc : IsClosed (N : Set H) := by
    rw [Subgroup.coe_map]
    exact (hE.isCompact.image continuous_subtypeVal).isClosed
  let q : H →* H ⧸ N := QuotientGroup.mk' N
  have hq : Continuous q := continuous_quot_mk
  let f : G →* H ⧸ N := q.comp j
  have hfc : Continuous f := hq.comp hj.continuous
  have hf : Injective f := by
    rw [injective_iff_map_eq_one]
    intro g hg
    have hgN : j g ∈ N := (QuotientGroup.eq_one_iff _).mp hg
    obtain ⟨k, hk, hkg⟩ := hgN
    have hkg' : k.val = j g := hkg
    have hgA : g ∈ A := hKA g (hkg' ▸ k.property)
    have : k ∈ E ⊓ B := ⟨hk, hB g k hgA hkg'.symm⟩
    rw [hEA, Subgroup.mem_bot] at this
    apply hj.injective
    rw [← hkg', this, map_one]
    rfl
  have htg : @IsTopologicalGroup G (TopologicalSpace.induced f inferInstance) _ :=
    isTopologicalGroup_induced f
  have ht2 : @T2Space G (TopologicalSpace.induced f inferInstance) :=
    @T2Space.of_injective_continuous G _ (TopologicalSpace.induced f inferInstance) _ _ f hf
      continuous_induced_dom
  have htt := hmin (TopologicalSpace.induced f inferInstance)
    (continuous_iff_le_induced.mp hfc) htg ht2
  have hind : IsInducing f := ⟨htt.symm⟩
  rw [eq_bot_iff]
  intro k hk
  have hkN : k.val ∈ N := ⟨k, hk, rfl⟩
  let l : Filter G := comap j (𝓝 k.val)
  have : NeBot l := comap_neBot fun s hs => by
    obtain ⟨g, hg⟩ := hjd.mem_nhds hs
    exact ⟨g, hg⟩
  have h1 : Tendsto j l (𝓝 k.val) := tendsto_comap
  have h2 : Tendsto f l (𝓝 (f 1)) := by
    have h3 : q k.val = f 1 := by
      rw [map_one]
      exact (QuotientGroup.eq_one_iff _).mpr hkN
    rw [← h3]
    exact (hq.tendsto _).comp h1
  have h4 : Tendsto id l (𝓝 (1 : G)) := hind.tendsto_nhds_iff.mpr h2
  have h5 : Tendsto j l (𝓝 (j 1)) := (hj.continuous.tendsto 1).comp h4
  rw [map_one] at h5
  rw [Subgroup.mem_bot]
  exact Subtype.ext (tendsto_nhds_unique h1 h5)

/-- The identity component of a countably compact minimal nilpotent group is compact when its
cardinality is non-measurable. -/
public theorem proved : CountablyCompactMinimalNilpotentNonMeasurableComponentCompact := by
  intro G _ t _ hmin hnil hmeas
  classical
  obtain ⟨_, _, hmin⟩ := hmin
  obtain ⟨H, _, _, _, _, _, j, hj, hjd⟩ := exists_compact_completion G
  have : Group.IsNilpotent H := isNilpotent_of_dense j hjd hnil
  let A : Subgroup G := Subgroup.connectedComponentOfOne G
  have hAset : (A : Set G) = connectedComponent 1 := rfl
  have hAc : IsClosed (A : Set G) := isClosed_connectedComponent
  let K : Subgroup H := (A.map j).topologicalClosure
  have hKset : (K : Set H) = closure (j '' connectedComponent 1) := rfl
  have hKconn : IsConnected (K : Set H) :=
    (isConnected_connectedComponent.image j hj.continuous.continuousOn).closure
  have hKc : IsClosed (K : Set H) := isClosed_closure
  have hcentral : ∀ k ∈ K, ∀ g : H, g * k = k * g := by
    intro k hk g
    have h1 : k ∈ connectedComponent (1 : H) :=
      hKconn.subset_connectedComponent (one_mem K) hk
    have h2 := commute_of_mem_connectedComponent H k h1 g
    rwa [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at h2
  have hKG : ∀ g : G, j g ∈ K ↔ g ∈ A := by
    intro g
    change j g ∈ closure (j '' (A : Set G)) ↔ g ∈ (A : Set G)
    rw [← mem_preimage, ← hj.closure_eq_preimage_closure_image, hAc.closure_eq]
  let _ : CommGroup K :=
    { (inferInstance : Group K) with
      mul_comm := fun a b => Subtype.ext (hcentral b.val b.property a.val) }
  have : CompactSpace K := isCompact_iff_compactSpace.mp hKc.isCompact
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp hKconn
  let i : A → K := fun a => ⟨j a.val, (hKG a.val).mpr a.property⟩
  let AK : Subgroup K := (A.map j).subgroupOf K
  have hAK : ∀ k : K, k ∈ AK ↔ ∃ g ∈ A, j g = k.val := fun _ => Iff.rfl
  have hAKdense : Dense (AK : Set K) := by
    rw [Subtype.dense_iff]
    intro x hx
    refine closure_mono ?_ hx
    rintro _ ⟨g, hg, rfl⟩
    exact ⟨⟨j g, (hKG g).mpr hg⟩, ⟨g, hg, rfl⟩, rfl⟩
  have hcluster : ∀ (g : ℕ → G), (∀ n, g n ∈ A) →
      ∃ a ∈ A, ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ atTop ∧ Tendsto g (u : Filter ℕ) (𝓝 a) := by
    intro g hg
    obtain ⟨a, -, ha⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := G)).seq_clusterPt g
      (Eventually.of_forall fun _ => mem_univ _)
    obtain ⟨u, hu, hua⟩ := mapClusterPt_iff_ultrafilter.mp ha
    exact ⟨a, hAc.mem_of_tendsto hua (Eventually.of_forall hg), u, hu, hua⟩
  have hcc : ∀ a : ℕ → K, (∀ n, a n ∈ AK) →
      ∃ b ∈ AK, ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ atTop ∧ Tendsto a u (𝓝 b) := by
    intro a ha
    choose g hg hga using fun n => (hAK _).mp (ha n)
    obtain ⟨c, hc, u, hu, huc⟩ := hcluster g hg
    refine ⟨i ⟨c, hc⟩, (hAK _).mpr ⟨c, hc, rfl⟩, u, hu, tendsto_subtype_rng.mpr ?_⟩
    exact ((hj.continuous.tendsto c).comp huc).congr hga
  have hrange : range i = (AK : Set K) := by
    refine Subset.antisymm ?_ fun k hk => ?_
    · rintro _ ⟨a, rfl⟩
      exact (hAK _).mpr ⟨a.val, a.property, rfl⟩
    · obtain ⟨g, hg, hgk⟩ := (hAK k).mp hk
      exact ⟨⟨g, hg⟩, Subtype.ext hgk⟩
  have : Nonempty (connectedComponent (1 : G)) := ⟨⟨1, mem_connectedComponent⟩⟩
  have htop : AK = ⊤ :=
    eq_top_of_countablyCompact (α := connectedComponent (1 : G)) AK hAKdense hcc
      (essential_of_minimal j hj hjd hmin K hKc hcentral AK A (fun g h => (hKG g).mp h)
        fun g k hg h => (hAK k).mpr ⟨g, hg, h⟩)
      hmeas i hrange
  have hKA : (K : Set H) = j '' (A : Set G) := by
    refine Subset.antisymm (fun k hk => ?_) subset_closure
    have : (⟨k, hk⟩ : K) ∈ AK := htop ▸ Subgroup.mem_top _
    exact (hAK _).mp this
  rw [← hAset, hj.isCompact_iff, ← hKA]
  exact hKc.isCompact

end TopologyByExample.OpenProblems.Resolved.TbeOp3298
