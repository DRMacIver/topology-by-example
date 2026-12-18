/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Combinatorics.SimpleGraph.Acyclic
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
public import Mathlib.Topology.Algebra.ProperAction.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.MetricSpace.Completion
public import TopologyByExample.Spaces.OmegaOne

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer028`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CpBetaOmegaOne/Thinning.lean
section _Consolidated_001

/-!
# A thinning lemma for finite sets of countable ordinals

Given a finite set `L α` of countable ordinals for every countable ordinal `α`, there is a
threshold `γ` such that above any countable ordinal there are arbitrarily large `α` whose set
`L α` has no element in the interval `(γ, b]`, for any prescribed `b`.

If not, iterating the failure along `ℕ` gives an increasing sequence `γ₀ < γ₁ < ⋯` and, for an
`α` beyond countably many thresholds, an element of `L α` in each interval `(γₘ, γₘ₊₁]`, so
`L α` would be infinite. This is a standard argument, written up here by the agents.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

/-- For every assignment of finite sets `L α` of countable ordinals there is a threshold `γ`
such that for every `b` and `c` some `α > c` has no element of `L α` in `(γ, b]`. -/
theorem exists_thinning (L : OmegaOne → Finset OmegaOne) :
    ∃ γ, ∀ b c : OmegaOne, ∃ α, c < α ∧ ∀ x ∈ L α, γ < x → b < x := by
  by_contra! h
  choose B C hBC using h
  obtain ⟨γ₀⟩ : Nonempty OmegaOne := inferInstance
  let γ : ℕ → OmegaOne := fun m ↦ B^[m] γ₀
  obtain ⟨α, -, hα⟩ := OmegaOne.exists_gt_and_forall_gt γ₀ fun m ↦ C (γ m)
  have hx : ∀ m, ∃ x ∈ L α, γ m < x ∧ x ≤ γ (m + 1) := fun m ↦ by
    obtain ⟨x, hx, h1, h2⟩ := hBC (γ m) α (hα m)
    exact ⟨x, hx, h1, by simpa only [Function.iterate_succ_apply', γ] using h2⟩
  choose x hxL hx1 hx2 using hx
  have hmono : StrictMono x := strictMono_nat_of_lt_succ fun m ↦ (hx2 m).trans_lt (hx1 (m + 1))
  exact (Set.infinite_range_of_injective hmono.injective).not_finite
    ((L α).finite_toSet.subset (range_subset_iff.2 hxL))

end TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

end

end _Consolidated_001

-- Source: IngramStar.lean
section _Consolidated_002

/-!
# The star obstruction for combinatorial n-od covers

In the initial marked star of Hoehn and Maldonado-Garcia, *Combinatorial n-od covers
of graphs*, Lemma 7.4, distinct endpoints have different leg labels. An admissible cover
must send them to distinct neighbors of the image of the hub.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Function
namespace TopologyByExample.OpenProblems.Solutions.IngramStar

/-- The hub and the vertices at successive positive distances along each ray. -/
abbrev Vertex (n : ℕ) := Option (Fin n × ℕ)

/-- Edges of the combinatorial n-od with infinitely subdivided rays. -/
def Adj {n : ℕ} : Vertex n → Vertex n → Prop
  | none, none => False
  | none, some (_, k) | some (_, k), none => k = 0
  | some (i, k), some (j, l) => i = j ∧ (k + 1 = l ∨ l + 1 = k)

/-- Enumerate the neighbors with possible repetitions at vertices of degree two. -/
private def neighbor {n : ℕ} (v : Vertex n) (a : Fin n) : Vertex n :=
  match v with
  | none => some (a, 0)
  | some (j, k) =>
    if a.val = 0 then some (j, k + 1) else
      match k with
      | 0 => none
      | k + 1 => some (j, k)

private theorem exists_neighbor {n : ℕ} (hn : 2 ≤ n) (v w : Vertex n) (hw : Adj v w) :
    ∃ a, neighbor v a = w := by
  cases v with
  | none =>
    cases w with
    | none => exact False.elim hw
    | some w =>
      obtain ⟨i, l⟩ := w
      exact ⟨i, by simpa [neighbor] using (show 0 = l from hw.symm)⟩
  | some v =>
    obtain ⟨j, k⟩ := v
    cases w with
    | none =>
      have hk : k = 0 := hw
      exact ⟨⟨1, by omega⟩, by simp only [neighbor, one_ne_zero, ↓reduceIte, hk]⟩
    | some w =>
      obtain ⟨i, l⟩ := w
      obtain ⟨rfl, h | h⟩ := hw
      · exact ⟨⟨0, by omega⟩, by simp only [neighbor, ↓reduceIte, h]⟩
      · exact ⟨⟨1, by omega⟩, by simp only [neighbor, one_ne_zero, ↓reduceIte, ← h]⟩

/-- The differently marked endpoints of an (n + 1)-star cannot all map to distinct neighbors
of the image of its hub in the n-od. This is the initial obstruction in Lemma 7.4. -/
theorem no_star_cover {n : ℕ} (hn : 2 ≤ n) (hub : Vertex n) (ends : Fin (n + 1) → Vertex n)
    (edges : ∀ i, Adj hub (ends i)) : ¬ Injective ends := by
  classical
  intro hinj
  choose slot h using fun i ↦ exists_neighbor hn hub (ends i) (edges i)
  have hi : Injective slot := fun i j he ↦ hinj ((h i).symm.trans ((congrArg _ he).trans (h j)))
  have hcard := Fintype.card_le_of_injective _ hi
  simp only [Fintype.card_fin, add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero] at hcard

end TopologyByExample.OpenProblems.Solutions.IngramStar

end

end _Consolidated_002

-- Source: TbeOp0532/Tower.lean
section _Consolidated_003

/-!
# Eventually extending rows of finite words

For each countable ordinal α, form a sequence of finite words ending in α. Every earlier row is
eventually a prefix of the α-row. At each coordinate take a common extension for the largest
compatible initial segment of an enumeration of the predecessors, then append α.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter TopologyByExample
open scoped Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Tower

/-- A finite list of countable ordinals. -/
abbrev Word := List OmegaOne
/-- A sequence of words, one at each finite stage. -/
abbrev Row := ℕ → Word

/-- An initial segment of rows admits a common word at this coordinate. -/
def Compat (s : ℕ → Row) (k n : ℕ) : Prop := ∃ w : Word, ∀ j ≤ k, s j n <+: w

/-- The first row extends itself. -/
theorem compat_zero (s : ℕ → Row) (n : ℕ) : Compat s 0 n := by
  refine ⟨s 0 n, ?_⟩
  rintro j hj
  simp only [Nat.eq_zero_of_le_zero hj, List.prefix_rfl]

/-- Choose the extension of the longest compatible initial segment tested at this coordinate. -/
noncomputable def diag (s : ℕ → Row) (n : ℕ) : Word := by
  classical
  let k := Nat.findGreatest (fun j ↦ Compat s j n) n
  exact (Nat.findGreatest_spec (P := fun j ↦ Compat s j n) (Nat.zero_le n) (compat_zero s n)).choose

/-- The chosen diagonal word extends every earlier row in the compatible segment. -/
theorem diag_spec (s : ℕ → Row) (j n : ℕ) (hjn : j ≤ n) (h : Compat s j n) :
    s j n <+: diag s n := by
  classical
  exact (Nat.findGreatest_spec (P := fun k ↦ Compat s k n) (Nat.zero_le n)
    (compat_zero s n)).choose_spec _ (Nat.le_findGreatest hjn h)

/-- Enumerate the predecessors of a nonzero countable ordinal. -/
noncomputable def enumerate (a : OmegaOne) [Nonempty (Iio a)] : ℕ → Iio a := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact (exists_surjective_nat (Iio a)).choose

/-- Every predecessor occurs in the enumeration. -/
theorem enumerate_surjective (a : OmegaOne) [Nonempty (Iio a)] :
    Function.Surjective (enumerate a) := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact (exists_surjective_nat (Iio a)).choose_spec

/-- Take a diagonal extension of the earlier rows and append the current marker. -/
noncomputable def step (a : OmegaOne) (prev : (b : OmegaOne) → b < a → Row) : Row := by
  classical
  exact fun n ↦ (if h : Nonempty (Iio a) then
    diag (fun j ↦ prev (@enumerate a h j).val (@enumerate a h j).property) n else []) ++ [a]

/-- The rows constructed by well-founded recursion on the countable ordinals. -/
noncomputable def row : OmegaOne → Row := wellFounded_lt.fix step

/-- The recursion equation for a row. -/
theorem row_eq (a : OmegaOne) : row a = step a (fun b _ ↦ row b) :=
  wellFounded_lt.fix_eq _ _

/-- The ordinal indexing a row occurs in each of its words. -/
theorem mem_row (a : OmegaOne) (n : ℕ) : a ∈ row a n := by
  rw [row_eq]
  simp only [step, nonempty_subtype, mem_Iio, List.mem_append, List.mem_dite_nil_right,
      List.mem_cons, List.not_mem_nil, or_false, or_true]

/-- Earlier rows eventually give prefixes of every later row. -/
theorem eventually_prefix (b : OmegaOne) : ∀ a < b, ∀ᶠ n in atTop, row a n <+: row b n := by
  classical
  induction b using (wellFounded_lt (α := OmegaOne)).induction with
  | h b ih =>
    intro a ab
    let : Nonempty (Iio b) := ⟨⟨a, ab⟩⟩
    obtain ⟨j,hj⟩ := enumerate_surjective b ⟨a,ab⟩
    let s (j : ℕ) := row (enumerate b j).val
    let L := (Finset.range (j+1)).image (fun i ↦ enumerate b i)
    have hn : L.Nonempty := ⟨enumerate b j, Finset.mem_image.mpr
      ⟨j,Finset.mem_range.mpr (Nat.lt_succ_self j),rfl⟩⟩
    let top := L.max' hn
    have hit (i : Fin (j+1)) : ∀ᶠ n in atTop, s i n <+: row top.val n := by
      have hi : enumerate b i ≤ top := Finset.le_max' L _
        (Finset.mem_image.mpr ⟨(i : ℕ),Finset.mem_range.mpr i.isLt,rfl⟩)
      rcases hi.lt_or_eq with h|h
      · exact ih top.val top.property _ h
      · exact Filter.Eventually.of_forall (fun _ ↦ by simp only [h, List.prefix_rfl, s])
    filter_upwards [eventually_ge_atTop j, (Filter.eventually_all).mpr hit] with n jn h
    have ok : Compat s j n := ⟨row top.val n,fun i hi ↦ h ⟨i,Nat.lt_succ_of_le hi⟩⟩
    have hh := (diag_spec s j n jn ok).trans (List.prefix_append _ [b])
    change row (enumerate b j).val n <+: _ at hh
    rw [hj] at hh
    conv_rhs => rw [row_eq b]
    simpa only [step, show Nonempty (Iio b) from inferInstance, ↓reduceDIte] using hh

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Tower

end

end _Consolidated_003

-- Source: TbeOp0920/Realization.lean
section _Consolidated_004

/-!
# Prescribing the diametrical pairs of a compatible metric

A nonempty compact relation disjoint from the diagonal of a compact metric space can prescribe
the pairs at maximum distance, up to reversal. A family of continuous real-valued functions
indexed by the relation supplies the metric.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0920

variable {X : Type} [MetricSpace X]

/-- Give a compact metrizable space a compatible metric whose diametrical pairs are exactly the
members of a prescribed compact relation and their reversals. -/
theorem realize_relation [CompactSpace X] (K : Set (X × X)) (hK : IsCompact K)
    (hne : K.Nonempty) (hdiag : ∀ p ∈ K, p.1 ≠ p.2) :
    ∃ (Y : Type) (_ : MetricSpace Y) (e : X ≃ₜ Y) (r : ℝ), 0 < r ∧
      ∀ x y : X, r ≤ dist (e x) (e y) ↔ (x, y) ∈ K ∨ (y, x) ∈ K := by
  classical
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : Nonempty K := hne.to_subtype
  have : Nonempty (X × X) := hne.to_subtype.map Subtype.val
  obtain ⟨p, -, hmax⟩ := isCompact_univ.exists_isMaxOn
    (s := (univ : Set (X × X))) univ_nonempty
    (continuous_fst.dist continuous_snd).continuousOn
  let r := dist p.1 p.2 + 1
  have hr : 0 < r := by dsimp only [r]; positivity
  have hbound (x y : X) : dist x y < r :=
    ((show dist x y ≤ dist p.1 p.2 from hmax (mem_univ (x, y)))).trans_lt (by dsimp [r]; linarith)
  have hden (x : X) (k : K) : 0 < dist x k.val.1 + dist x k.val.2 := by
    rcases eq_or_ne x k.val.1 with eq | ne
    · simpa only [eq, dist_self, zero_add, dist_pos,
        ne_eq] using dist_pos.mpr (hdiag k.val k.property)
    · exact add_pos_of_pos_of_nonneg (dist_pos.mpr ne) dist_nonneg
  let u : C(X × K, ℝ) := {
    toFun := fun q =>
      r * (dist q.1 q.2.val.1 / (dist q.1 q.2.val.1 + dist q.1 q.2.val.2))
    continuous_toFun := by
      have h₁ : Continuous fun q : X × K => dist q.1 q.2.val.1 := by fun_prop
      have h₂ : Continuous fun q : X × K => dist q.1 q.2.val.2 := by fun_prop
      exact continuous_const.mul (h₁.div (h₁.add h₂) (fun q => (hden q.1 q.2).ne')) }
  have ub (x : X) (k : K) : 0 ≤ u (x, k) ∧ u (x, k) ≤ r := by
    refine ⟨mul_nonneg hr.le (div_nonneg dist_nonneg (hden x k).le), ?_⟩
    exact mul_le_of_le_one_right hr.le 
      ((div_le_one (hden x k)).2 (le_add_of_nonneg_right dist_nonneg))
  have uz (x : X) (k : K) : u (x, k) = 0 ↔ x = k.val.1 := by
    change r * (dist x k.val.1 / _) = 0 ↔ _
    simp only [mul_eq_zero, hr.ne', div_eq_zero_iff, dist_eq_zero, (hden x k).ne', or_false,
        false_or]
  have ur (x : X) (k : K) : u (x, k) = r ↔ x = k.val.2 := by
    change r * (dist x k.val.1 / _) = r ↔ _
    rw [mul_eq_left₀ hr.ne', div_eq_one_iff_eq (hden x k).ne']
    simp only [left_eq_add, dist_eq_zero]
  let g (x : X) := (x, u.curry x)
  let e : X ≃ₜ range g := (isEmbedding_graph u.curry.continuous).toHomeomorph
  refine ⟨range g, inferInstance, e, r, hr, fun x y => ?_⟩
  change r ≤ max (dist x y) (dist (u.curry x) (u.curry y)) ↔ _
  rw [le_max_iff, or_iff_right (hbound x y).not_ge]
  constructor
  · intro h
    have hex : ∃ k : K, r ≤ dist (u (x, k)) (u (y, k)) := by
      by_contra! hlt
      exact h.not_gt ((ContinuousMap.dist_lt_iff hr).2 hlt)
    obtain ⟨k, hk⟩ := hex
    rw [Real.dist_eq, le_abs] at hk
    obtain ⟨hx₀, hx₁⟩ := ub x k
    obtain ⟨hy₀, hy₁⟩ := ub y k
    rcases hk with hxy | hyx
    · right
      rw [(ur x k).mp (by linarith), (uz y k).mp (by linarith)]
      exact k.property
    · left
      rw [(uz x k).mp (by linarith), (ur y k).mp (by linarith)]
      exact k.property
  · have step (a b : X) (h : (a, b) ∈ K) : r ≤ dist (u.curry a) (u.curry b) := by
      let k : K := ⟨(a, b), h⟩
      have hle := ContinuousMap.dist_apply_le_dist (f := u.curry a) (g := u.curry b) k
      simpa only [ContinuousMap.curry_apply, (uz a k).mpr rfl, (ur b k).mpr rfl,
        Real.dist_eq, zero_sub, abs_neg, abs_of_pos hr] using hle
    rintro (h | h)
    · exact step x y h
    · simpa only [dist_comm (u.curry y)] using step y x h

/-- If a compact relation misses its transpose and a point in the first coordinate, then every
connected set of pairs sufficiently near maximum separation misses that point in one projection. -/
theorem orientation_threshold [CompactSpace X] (K : Set (X × X)) (hK : IsCompact K) (o : X)
    (hmiss : ∀ p ∈ K, p.1 ≠ o) (hrev : ∀ p ∈ K, p.swap ∉ K) (g : X × X → ℝ)
    (hg : Continuous g) {r : ℝ} (hr : 0 < r)
    (hfar : ∀ p, r ≤ g p → p ∈ K ∨ p.swap ∈ K) :
    ∃ δ : ℝ, 0 < δ ∧ δ < r ∧ ∀ Z : Set (X × X), IsPreconnected Z →
      (∀ p ∈ Z, δ ≤ g p) → (∀ p ∈ Z, p.1 ≠ o) ∨ (∀ p ∈ Z, p.2 ≠ o) := by
  let L := Prod.swap '' K
  have hL : IsCompact L := hK.image continuous_swap
  have hd : Disjoint K L := by
    refine disjoint_left.mpr ?_
    rintro _ hp ⟨q, hq, rfl⟩
    exact hrev q hq hp
  obtain ⟨U, T, hoU, hoT, hKU, hLT, hdUT⟩ := normal_separation hK.isClosed hL.isClosed hd
  let V := U ∩ {p : X × X | p.1 ≠ o}
  let W := T ∩ {p : X × X | p.2 ≠ o}
  have hoV : IsOpen V := hoU.inter (isOpen_ne_fun continuous_fst continuous_const)
  have hoW : IsOpen W := hoT.inter (isOpen_ne_fun continuous_snd continuous_const)
  have hs : IsCompact (V ∪ W)ᶜ := (hoV.union hoW).isClosed_compl.isCompact
  have hne : (V ∪ W)ᶜ.Nonempty := ⟨(o, o), fun h => h.elim (fun v => v.2 rfl)
    (fun w => w.2 rfl)⟩
  obtain ⟨p, hp, hmax⟩ := hs.exists_isMaxOn hne hg.continuousOn
  have hlt : g p < r := by
    by_contra! h
    rcases hfar p h with hk | hk
    · exact hp (Or.inl ⟨hKU hk, hmiss p hk⟩)
    · exact hp (Or.inr ⟨hLT ⟨p.swap, hk, rfl⟩, hmiss p.swap hk⟩)
  obtain ⟨δ, hd₁, hd₂⟩ := exists_between (max_lt hr hlt)
  refine ⟨δ, (le_max_left _ _).trans_lt hd₁, hd₂, fun Z hZ hsep => ?_⟩
  have hc : Z ⊆ V ∪ W := by
    intro q hq
    by_contra hbad
    have hle : g q ≤ g p := hmax hbad
    exact (not_lt_of_ge (hsep q hq)) (hle.trans_lt ((le_max_right _ _).trans_lt hd₁))
  have hdisj : Disjoint V W := hdUT.mono inter_subset_left inter_subset_left
  exact (hZ.subset_or_subset hoV hoW hdisj hc).imp (fun h p hp => (h hp).2)
    (fun h p hp => (h hp).2)

end TopologyByExample.OpenProblems.Solutions.TbeOp0920

end

end _Consolidated_004

-- Source: TbeOp1153/Circle.lean
section _Consolidated_005

/-!
# Elements of prime order in closed subgroups of tori

Every nontrivial closed subgroup of a finite power `Fin n → AddCircle 1` of the circle contains a
nonzero element killed by some prime (`exists_prime_nsmul_eq_zero_pi`). For the circle itself
(`exists_prime_nsmul_eq_zero_circle`), the preimage in `ℝ` of a closed subgroup is either dense,
hence everything, or cyclic, generated by `1 / k` with `|k| ≥ 2`; the general case follows by
induction on `n`, projecting away the first coordinate. This is the step of TBE-OP-1153 that
replaces Grant and Comfort's use of the minimality of powers of the torsion of the circle; the
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1153

open Topology Set Function

/-- The circle `ℝ / ℤ`. -/
abbrev Circ : Type := AddCircle (1 : ℝ)

/-- If `p * z = ±1` for a prime `p`, then the class of `z` in the circle is a nonzero element
killed by `p`. -/
theorem nsmul_coe_eq_zero_and_ne {z : ℝ} {p : ℕ} (hp : p.Prime)
    (hz : (p : ℝ) * z = 1 ∨ (p : ℝ) * z = -1) :
    p • (z : Circ) = 0 ∧ (z : Circ) ≠ 0 := by
  constructor
  · rw [← AddCircle.coe_nsmul, nsmul_eq_mul, AddCircle.coe_eq_zero_iff]
    rcases hz with hz | hz
    · exact ⟨1, by simp only [one_smul, hz]⟩
    · exact ⟨-1, by simp only [Int.reduceNeg, neg_smul, one_smul, hz]⟩
  · intro h0
    obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp h0
    simp only [zsmul_eq_mul, mul_one] at hn
    subst hn
    have hint : ((p : ℤ) * n) = 1 ∨ ((p : ℤ) * n) = -1 := by
      rcases hz with hz | hz
      · left; exact_mod_cast hz
      · right; exact_mod_cast hz
    have habs : p * n.natAbs = 1 := by
      have h' : ((p : ℤ) * n).natAbs = 1 := by rcases hint with h | h <;> simp [h]
      simpa only [mul_eq_one, Int.natAbs_mul, Int.natAbs_natCast] using h'
    exact hp.one_lt.ne' (Nat.eq_one_of_mul_eq_one_right habs)

/-- Every nontrivial closed subgroup of the circle contains a nonzero element killed by a
prime. -/
theorem exists_prime_nsmul_eq_zero_circle (H : AddSubgroup Circ) (hc : IsClosed (H : Set Circ))
    (hne : H ≠ ⊥) : ∃ h ∈ H, h ≠ 0 ∧ ∃ p : ℕ, p.Prime ∧ p • h = 0 := by
  let π := QuotientAddGroup.mk' (AddSubgroup.zmultiples (1 : ℝ))
  let P : AddSubgroup ℝ := H.comap π
  have hπ : ∀ x : ℝ, π x = (x : Circ) := fun _ => rfl
  have hPc : IsClosed (P : Set ℝ) := hc.preimage (AddCircle.continuous_mk' 1)
  -- it suffices to find a real `z ∈ P` and a prime `p` with `p * z = ±1`
  suffices hs : ∃ z ∈ P, ∃ p : ℕ, p.Prime ∧ ((p : ℝ) * z = 1 ∨ (p : ℝ) * z = -1) by
    obtain ⟨z, hzP, p, hp, hz⟩ := hs
    obtain ⟨h1, h2⟩ := nsmul_coe_eq_zero_and_ne hp hz
    exact ⟨z, hzP, h2, p, hp, h1⟩
  have h1P : (1 : ℝ) ∈ P := by
    change π 1 ∈ H
    rw [hπ, AddCircle.coe_period]; exact H.zero_mem
  rcases P.dense_or_isCyclic with hd | ⟨⟨⟨a, haP⟩, ha⟩⟩
  · have : (P : Set ℝ) = univ := by rw [← hPc.closure_eq, hd.closure_eq]
    refine ⟨1 / 2, by rw [← SetLike.mem_coe, this]; trivial, 2, Nat.prime_two, Or.inl ?_⟩
    norm_num
  · -- `P` is generated by `a`
    have hgen : ∀ x ∈ P, ∃ m : ℤ, x = m * a := by
      intro x hx
      obtain ⟨m, hm⟩ := ha ⟨x, hx⟩
      exact ⟨m, by simpa [zsmul_eq_mul] using (congrArg Subtype.val hm).symm⟩
    obtain ⟨k, hk⟩ := hgen 1 h1P
    -- a nonzero element of `H`, lifted to `ℝ`
    obtain ⟨⟨y, hyH⟩, hy0⟩ := AddSubgroup.ne_bot_iff_exists_ne_zero.mp hne
    obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective y
    have hxP : x ∈ P := hyH
    obtain ⟨m, hm⟩ := hgen x hxP
    have hk2 : 2 ≤ k.natAbs := by
      by_contra hlt
      push Not at hlt
      have hk0 : k ≠ 0 := by rintro rfl; simp only [Int.cast_zero, zero_mul, one_ne_zero] at hk
      have hk1 : k.natAbs = 1 := by omega
      rcases Int.natAbs_eq_iff.mp hk1 with h | h <;> subst h
      · apply hy0; apply Subtype.ext
        change ((x : ℝ) : Circ) = 0
        rw [AddCircle.coe_eq_zero_iff]
        exact ⟨m, by simp at hk; simp [hm, ← hk]⟩
      · apply hy0; apply Subtype.ext
        change ((x : ℝ) : Circ) = 0
        rw [AddCircle.coe_eq_zero_iff]
        exact ⟨-m, by
          have : a = -1 := by push_cast at hk; linarith
          simp only [neg_smul, zsmul_eq_mul, mul_one, hm, this, mul_neg]⟩
    set p := k.natAbs.minFac
    have hp : p.Prime := Nat.minFac_prime (by omega)
    obtain ⟨q, hq⟩ := Nat.minFac_dvd k.natAbs
    refine ⟨(q : ℤ) * a, ?_, p, hp, ?_⟩
    · have : ((q : ℤ) • a) ∈ P := P.zsmul_mem haP q
      simpa only [Int.cast_natCast, zsmul_eq_mul] using this
    · have hkq : (k.natAbs : ℝ) = p * q := by exact_mod_cast hq
      rcases Int.natAbs_eq k with h | h
      · left
        have : (k : ℝ) = (k.natAbs : ℝ) := by
          rw [h]; simp only [Nat.cast_natAbs, Int.cast_abs, Int.cast_eq, abs_abs]
        calc (p : ℝ) * ((q : ℤ) * a) = (p * q) * a := by push_cast; ring
          _ = 1 := by rw [← hkq, ← this]; linarith
      · right
        have : (k : ℝ) = -(k.natAbs : ℝ) := by
          rw [h]; simp only [Nat.cast_natAbs, Int.cast_abs, Int.cast_eq, Int.cast_neg,
              Int.natAbs_neg, abs_abs]
        calc (p : ℝ) * ((q : ℤ) * a) = (p * q) * a := by push_cast; ring
          _ = -1 := by rw [← hkq, show (k.natAbs : ℝ) = -k by linarith, neg_mul, ← hk]

/-- **Prime-order elements.** Every nontrivial closed subgroup of `Fin n → AddCircle 1` contains
a nonzero element killed by a prime. -/
theorem exists_prime_nsmul_eq_zero_pi : ∀ (n : ℕ) (H : AddSubgroup (Fin n → Circ)),
    IsClosed (H : Set (Fin n → Circ)) → H ≠ ⊥ →
      ∃ h ∈ H, h ≠ 0 ∧ ∃ p : ℕ, p.Prime ∧ p • h = 0
  | 0, H, _, hne => by
    obtain ⟨a, ha⟩ := AddSubgroup.ne_bot_iff_exists_ne_zero.mp hne
    exact (ha (Subsingleton.elim _ _)).elim
  | n + 1, H, hc, hne => by
    by_cases hk : ∃ h ∈ H, Fin.tail h = 0 ∧ h ≠ 0
    · obtain ⟨h, hH, ht, h0⟩ := hk
      let ι : Circ →+ (Fin (n + 1) → Circ) := AddMonoidHom.single (fun _ : Fin (n + 1) => Circ) 0
      have hι : ∀ t, ι t = Pi.single 0 t := fun _ => rfl
      let H₀ : AddSubgroup Circ := H.comap ι
      have hH₀c : IsClosed (H₀ : Set Circ) := hc.preimage (continuous_single 0)
      have hsingle : Pi.single 0 (h 0) = h := by
        funext i
        refine Fin.cases ?_ (fun j => ?_) i
        · simp only [Pi.single_eq_same]
        · rw [Pi.single_eq_of_ne (Fin.succ_ne_zero j)]
          exact (congrFun ht j).symm
      have hH₀ : H₀ ≠ ⊥ := by
        rw [AddSubgroup.ne_bot_iff_exists_ne_zero]
        refine ⟨⟨h 0, show ι (h 0) ∈ H by rw [hι, hsingle]; exact hH⟩, ?_⟩
        intro h00
        apply h0
        rw [← hsingle, show h 0 = 0 from congrArg Subtype.val h00, Pi.single_zero]
      obtain ⟨t, htH, ht0, p, hp, hpt⟩ := exists_prime_nsmul_eq_zero_circle H₀ hH₀c hH₀
      refine ⟨ι t, htH, ?_, p, hp, ?_⟩
      · rw [hι, Ne, Pi.single_eq_zero_iff]; exact ht0
      · rw [← map_nsmul, hpt, map_zero]
    · push Not at hk
      let T : (Fin (n + 1) → Circ) →+ (Fin n → Circ) :=
        { toFun := Fin.tail, map_zero' := rfl, map_add' := fun _ _ => rfl }
      have hTc : Continuous T := continuous_pi fun i => continuous_apply i.succ
      let H' : AddSubgroup (Fin n → Circ) := H.map T
      have hH'c : IsClosed (H' : Set (Fin n → Circ)) := by
        have : IsCompact (H : Set (Fin (n + 1) → Circ)) := hc.isCompact
        exact (this.image hTc).isClosed
      have hH' : H' ≠ ⊥ := by
        obtain ⟨⟨x, hxH⟩, hx0⟩ := AddSubgroup.ne_bot_iff_exists_ne_zero.mp hne
        rw [AddSubgroup.ne_bot_iff_exists_ne_zero]
        refine ⟨⟨T x, x, hxH, rfl⟩, fun hT => ?_⟩
        exact hx0 (Subtype.ext (hk x hxH (congrArg Subtype.val hT)))
      obtain ⟨y, ⟨h, hH, rfl⟩, hy0, p, hp, hpy⟩ :=
        exists_prime_nsmul_eq_zero_pi n H' hH'c hH'
      refine ⟨h, hH, fun h0 => hy0 (by rw [h0, map_zero]), p, hp, ?_⟩
      exact hk (p • h) (H.nsmul_mem hH p) (by rw [← map_nsmul] at hpy; exact hpy)

end TopologyByExample.OpenProblems.Solutions.TbeOp1153

end

end _Consolidated_005

-- Source: TbeOp2446/Norm.lean
section _Consolidated_006

/-!
# Norm facts on the additive unit circle

On `UnitAddCircle = ℝ / ℤ` the norm `‖x‖` is the distance from a representative to the nearest
integer. We record that `‖n • x‖ = |n| * ‖x‖` as soon as `|n| * ‖x‖ ≤ 1 / 2`, that the
`c`-torsion of the circle is countable for `c ≠ 0`, and that a sequence of multiples `u n • x`
tending to `0` forces `c • x = 0` when `u n = c` infinitely often.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CharacterizedFSigma

/-- The period `1` of `UnitAddCircle` is positive (scoped to this development). -/
scoped instance fact_zero_lt_one_real : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩

/-- Every point of the unit circle has a representative of absolute value its norm. -/
theorem exists_coe_eq_abs_eq_norm (x : UnitAddCircle) :
    ∃ t : ℝ, (t : UnitAddCircle) = x ∧ |t| = ‖x‖ := by
  obtain ⟨s, rfl⟩ := QuotientAddGroup.mk_surjective x
  refine ⟨s - round s, ?_, ?_⟩
  · have h : ((round s : ℝ) : UnitAddCircle) = 0 :=
      (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨round s, by simp only [zsmul_eq_mul, mul_one]⟩
    change ((s - round s : ℝ) : UnitAddCircle) = (s : UnitAddCircle)
    rw [AddCircle.coe_sub, h, sub_zero]
  · change |s - round s| = ‖((s : ℝ) : UnitAddCircle)‖
    rw [UnitAddCircle.norm_eq]

/-- On the unit circle, `‖n • x‖ = |n| * ‖x‖` when `|n| * ‖x‖ ≤ 1 / 2`. -/
theorem norm_zsmul_eq_of_le {n : ℤ} {x : UnitAddCircle} (h : |(n : ℝ)| * ‖x‖ ≤ 1 / 2) :
    ‖n • x‖ = |(n : ℝ)| * ‖x‖ := by
  obtain ⟨t, rfl, ht⟩ := exists_coe_eq_abs_eq_norm x
  rw [← ht] at h ⊢
  rw [← AddCircle.coe_zsmul, zsmul_eq_mul, ← abs_mul]
  refine (AddCircle.norm_coe_eq_abs_iff (p := (1 : ℝ)) one_ne_zero).2 ?_
  rw [abs_mul]; simpa only [abs_one, one_div] using h

/-- On the unit circle, `‖k • x‖ = k * ‖x‖` when `k * ‖x‖ ≤ 1 / 2`. -/
theorem norm_nsmul_eq_of_le {k : ℕ} {x : UnitAddCircle} (h : (k : ℝ) * ‖x‖ ≤ 1 / 2) :
    ‖k • x‖ = k * ‖x‖ := by
  have h' : |((k : ℤ) : ℝ)| * ‖x‖ ≤ 1 / 2 := by simpa only [Int.cast_natCast, Nat.abs_cast,
      one_div] using h
  simpa only [natCast_zsmul, Int.cast_natCast, Nat.abs_cast] using norm_zsmul_eq_of_le h'

/-- The upper bound `‖n • x‖ ≤ |n| * ‖x‖`. -/
theorem norm_zsmul_le_abs (n : ℤ) (x : UnitAddCircle) : ‖n • x‖ ≤ |(n : ℝ)| * ‖x‖ := by
  simpa only [Int.norm_eq_abs] using norm_zsmul_le n x

/-- For `c ≠ 0`, the `c`-torsion of the unit circle is countable. -/
theorem countable_zsmul_eq_zero {c : ℤ} (hc : c ≠ 0) :
    {x : UnitAddCircle | c • x = 0}.Countable := by
  refine (countable_range fun k : ℤ => (((k : ℝ) / c : ℝ) : UnitAddCircle)).mono ?_
  intro x hx
  obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective x
  change c • ((t : ℝ) : UnitAddCircle) = 0 at hx
  rw [← AddCircle.coe_zsmul, AddCircle.coe_eq_zero_iff] at hx
  obtain ⟨k, hk⟩ := hx
  refine ⟨k, ?_⟩
  have hc' : (c : ℝ) ≠ 0 := by exact_mod_cast hc
  simp only [zsmul_eq_mul, mul_one] at hk
  change (((k : ℝ) / c : ℝ) : UnitAddCircle) = ((t : ℝ) : UnitAddCircle)
  rw [hk, mul_div_cancel_left₀ _ hc']

/-- If `u n • x → 0` and `u n = c` for infinitely many `n`, then `c • x = 0`. -/
theorem zsmul_eq_zero_of_tendsto {u : ℕ → ℤ} {c : ℤ} {x : UnitAddCircle}
    (hx : Tendsto (fun n => u n • x) atTop (𝓝 0)) (hc : {n | u n = c}.Infinite) :
    c • x = 0 := by
  refine norm_le_zero_iff.1 (le_of_forall_pos_le_add fun ε hε => ?_)
  have hev : ∀ᶠ n in atTop, ‖u n • x‖ < ε := by
    simpa only [eventually_atTop, dist_zero_right] using (Metric.tendsto_nhds.1 hx) ε hε
  obtain ⟨n, hn, hn'⟩ := ((Nat.frequently_atTop_iff_infinite.2 hc).and_eventually hev).exists
  rw [zero_add, ← hn]
  exact hn'.le

end TopologyByExample.CharacterizedFSigma

end

end _Consolidated_006

-- Source: TbeOp2456/Pinch.lean
section _Consolidated_007

/-!
# A separately continuous collapse of the torus onto its coordinate circles

In one coordinate, a loop of degree one travels along a short interval whose
position depends on the other coordinate. The interval collapses from one side
of its limiting point, so every individual section is continuous.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2456

/-- The circle with period one. -/
abbrev C₁ := AddCircle (1 : ℝ)

/-- The two coordinate circles with their common origin. -/
abbrev W := {p : C₁ × C₁ // p.1 = 0 ∨ p.2 = 0}

private def radius (t : ℝ) := min t (1 - t)

private theorem radius_le (t : ℝ) : radius t ≤ 1 / 2 := by
  have := min_le_left t (1 - t)
  have := min_le_right t (1 - t)
  dsimp only [radius]
  linarith

private theorem continuous_radius : Continuous radius := by unfold radius; fun_prop

private def leftEnd (a : ℝ) := 1 - a - (1 - 2 * a) ^ 2

private def clipped (s a : ℝ) := max 0 (min 1 ((s - leftEnd a) / (1 - 2 * a) ^ 2))

private def arc (s a : ℝ) : C₁ := if a = 1 / 2 then 0 else ↑(clipped s a)

private theorem arc_left {s a : ℝ} (h : s ≤ leftEnd a) : arc s a = 0 := by
  have hr : (s - leftEnd a) / (1 - 2 * a) ^ 2 ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h) (sq_nonneg _)
  simp only [arc, one_div, clipped, max_eq_left ((min_le_right _ _).trans hr),
      QuotientAddGroup.mk_zero, ite_self]

private theorem arc_right {s a : ℝ} (h : 1 - a ≤ s) : arc s a = 0 := by
  by_cases ha : a = 1 / 2
  · simp only [arc, ha, one_div, ↓reduceIte]
  have hp := sq_pos_of_ne_zero (show 1 - 2 * a ≠ 0 by intro H; apply ha; linarith)
  have hr : 1 ≤ (s - leftEnd a) / (1 - 2 * a) ^ 2 := by
    apply (le_div_iff₀ hp).2
    dsimp only [leftEnd]
    linarith
  rw [arc, ite_eq_right ha, clipped, min_eq_left hr, max_eq_right zero_le_one]
  exact AddCircle.coe_period 1

private theorem continuous_arc_left (a : ℝ) : Continuous (arc · a) := by
  by_cases h : a = 1 / 2
  · simpa only [arc, h, one_div,
      ↓reduceIte] using (continuous_const : Continuous fun _ : ℝ ↦ (0 : C₁))
  simp only [arc, ite_eq_right h, clipped]
  apply (AddCircle.continuous_mk' 1).comp
  fun_prop

private theorem arc_center (s : ℝ) :
    ∀ᶠ a in 𝓝[Set.Iic (1 / 2 : ℝ)] (1 / 2), arc s a = 0 := by
  rcases le_or_gt s (1 / 2) with hs | hs
  · have h₁ : ∀ᶠ a in 𝓝[Set.Iic (1 / 2 : ℝ)] (1 / 2), 1 / 4 < a :=
      eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds (by norm_num))
    filter_upwards [h₁, self_mem_nhdsWithin] with a ha hb
    apply arc_left
    have hm := mul_nonneg (sub_nonneg.mpr (show (1 / 4 : ℝ) ≤ a from ha.le))
      (sub_nonneg.mpr (show a ≤ (1 / 2 : ℝ) from hb))
    dsimp only [leftEnd]
    nlinarith
  · have h₁ : 1 - s < 1 / 2 := by linarith
    filter_upwards [eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds h₁)] with a ha
    exact arc_right (by linarith)

private theorem continuous_arc_radius (s : ℝ) : Continuous (fun t ↦ arc s (radius t)) := by
  apply continuous_iff_continuousAt.mpr
  intro t
  by_cases h : radius t = 1 / 2
  · have ht : Tendsto radius (𝓝 t) (𝓝[Set.Iic (1 / 2 : ℝ)] (1 / 2)) := by
      rw [tendsto_nhdsWithin_iff]
      exact ⟨h ▸ continuous_radius.continuousAt, Eventually.of_forall radius_le⟩
    apply ContinuousAt.congr_of_eventuallyEq (f := fun _ : ℝ ↦ (0 : C₁)) continuousAt_const
    exact ht.eventually (arc_center s)
  · have ht := continuous_radius.continuousAt (x := t)
    have hn : 1 - 2 * radius t ≠ 0 := by intro he; apply h; linarith
    have he : (fun u ↦ arc s (radius u)) =ᶠ[𝓝 t]
        (fun u ↦ ((clipped s (radius u) : ℝ) : C₁)) := by
      filter_upwards [ht.eventually_ne h] with u hu
      simp only [arc, ite_eq_right hu]
    apply ContinuousAt.congr_of_eventuallyEq _ he
    apply (AddCircle.continuous_mk' 1).continuousAt.comp
    unfold clipped leftEnd
    fun_prop (disch := positivity)

private theorem arc_base (s : ℝ) (hs : s ∈ Icc 0 1) : arc s 0 = ↑s := by
  simp only [arc, one_div, zero_eq_inv, OfNat.zero_ne_ofNat, ↓reduceIte, clipped, leftEnd,
      sub_zero, mul_zero, one_pow, sub_self, div_one, min_eq_right hs.2, max_eq_right hs.1]

private theorem arc_outside {s t : ℝ} (ht : t ∈ Icc 0 1)
    (h : radius s ≤ radius t) : arc s (radius t) = 0 := by
  let a := radius t
  have ha : 0 ≤ a := le_min ht.1 (sub_nonneg.mpr ht.2)
  have hb : a ≤ 1 / 2 := radius_le _
  have hleft : a ≤ leftEnd a := by
    dsimp only [leftEnd]
    nlinarith [mul_nonneg ha (sub_nonneg.mpr hb)]
  rcases le_or_gt s (1 - s) with hs | hs
  · change min s (1 - s) ≤ a at h
    rw [min_eq_left hs] at h
    exact arc_left (h.trans hleft)
  · apply arc_right
    have : 1 - s ≤ a := by change min s (1 - s) ≤ a at h; rwa [min_eq_right hs.le] at h
    linarith

private def rep (x : C₁) : ℝ := AddCircle.equivIco (1 : ℝ) 0 x

private theorem rep_mem (x : C₁) : rep x ∈ Icc 0 1 := by
  exact Ico_subset_Icc_self (by simpa [rep] using
    (AddCircle.equivIco (1 : ℝ) 0 x).property)

private theorem rep_zero : rep 0 = 0 := by
  exact AddCircle.equivIco_coe_of_mem (by norm_num)

private theorem rep_coe (x : C₁) : (rep x : C₁) = x := AddCircle.coe_equivIco

private def coord (x y : C₁) := arc (rep x) (radius (rep y))

private theorem cont_coord_first (y : C₁) : Continuous (coord · y) := by
  let a := radius (rep y)
  apply AddCircle.liftIco_zero_continuous (p := (1 : ℝ)) (f := fun s ↦ arc s a)
  · have h₀ : radius 0 = 0 := by norm_num [radius]
    have h₁ : radius 1 = 0 := by norm_num [radius]
    have h : 0 ≤ a := le_min (rep_mem y).1 (sub_nonneg.mpr (rep_mem y).2)
    exact (arc_outside (s := 0) (rep_mem y) (h₀.symm ▸ h)).trans
      (arc_outside (s := 1) (rep_mem y) (h₁.symm ▸ h)).symm
  · exact (continuous_arc_left a).continuousOn

private theorem cont_coord_second (x : C₁) : Continuous (coord x) := by
  apply AddCircle.liftIco_zero_continuous (p := (1 : ℝ))
    (f := fun t ↦ arc (rep x) (radius t))
  · norm_num [radius]
  · exact (continuous_arc_radius _).continuousOn

/-- A retraction of the torus onto the figure eight which is continuous on horizontal and
vertical circles separately. -/
private def pinch (x y : C₁) : W := by
  exact ⟨(coord x y, coord y x), (le_total (radius (rep x)) (radius (rep y))).elim
    (fun h ↦ Or.inl (arc_outside (rep_mem y) h))
    (fun h ↦ Or.inr (arc_outside (rep_mem x) h))⟩

/-- Continuity of a horizontal section of the retraction. -/
private theorem continuous_pinch_first (y : C₁) : Continuous (pinch · y) :=
  ((cont_coord_first y).prodMk (cont_coord_second y)).subtype_mk _

/-- Continuity of a vertical section of the retraction. -/
private theorem continuous_pinch_second (x : C₁) : Continuous (pinch x) :=
  ((cont_coord_second x).prodMk (cont_coord_first x)).subtype_mk _

/-- The retraction fixes the two circle axes. -/
private theorem pinch_fix (p : W) : pinch p.val.1 p.val.2 = p := by
  have h (x : C₁) : coord x 0 = x := by
    simp only [coord, rep_zero, show radius 0 = 0 by norm_num [radius], arc_base _ (rep_mem x),
      rep_coe]
  have k (x : C₁) : coord 0 x = 0 := by
    apply arc_outside (rep_mem x)
    rw [rep_zero, show radius 0 = 0 by norm_num [radius]]
    exact le_min (rep_mem x).1 (sub_nonneg.mpr (rep_mem x).2)
  rcases p with ⟨⟨x,y⟩, hx | hy⟩ <;> apply Subtype.ext
  · change x = 0 at hx
    subst x
    exact Prod.ext (k _) (h _)
  · change y = 0 at hy
    subst y
    exact Prod.ext (h _) (k _)

/-- The figure eight is a retract of the torus by a map with continuous coordinate sections. -/
theorem exists_pinch : ∃ r : C₁ → C₁ → W,
    (∀ y, Continuous (r · y)) ∧ (∀ x, Continuous (r x)) ∧ ∀ p : W, r p.val.1 p.val.2 = p :=
  ⟨pinch, continuous_pinch_first, continuous_pinch_second, pinch_fix⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2456

end

end _Consolidated_007

-- Source: TbeOp3576/Construction.lean
section _Consolidated_008

/-!
# A Urysohn sphere: a complete separable space with the extension property

We build a countable metric space `QU` with rational distances at most `1` in which every finite
rational Katětov request with positive values is realised, by a diagonal construction over an
enumeration of all requests. Its completion `UU` is complete, separable, of diameter at most `1`,
and every Katětov function on a finite subset of `UU` with values in `[0, 1]` is realised by a
point of `UU` (`hasExt_UU`); the point is obtained as a limit of approximate realisations from
`QU`, each step halving the error. This is Urysohn's construction of the universal space, in the
form of Katětov's extension property.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3576

open Finset TopologicalSpace

/-! ### Part A: a countable rational metric space of diameter `≤ 1` realising every rational
Katětov request with positive values. -/


/-- The `n`-th request: a list of (point, value) pairs. -/
noncomputable def req (n : ℕ) : List (ℕ × ℚ) :=
  (Encodable.decode (α := List (ℕ × ℚ)) n.unpair.1).getD []

/-- `min 1 (min over the list of value + M point j)`. -/
def extVal (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) (j : ℕ) : ℚ :=
  L.foldr (fun p acc ↦ min acc (p.2 + M p.1 j)) 1

lemma extVal_le_one (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) (j : ℕ) : extVal M L j ≤ 1 := by
  induction L with
  | nil => simp only [extVal, List.foldr_nil, Std.le_refl]
  | cons p L ih => simp only [extVal, List.foldr_cons] at *; exact (min_le_left _ _).trans ih

lemma extVal_le (M : ℕ → ℕ → ℚ) {L : List (ℕ × ℚ)} {p : ℕ × ℚ} (hp : p ∈ L) (j : ℕ) :
    extVal M L j ≤ p.2 + M p.1 j := by
  induction L with
  | nil => simp only [List.not_mem_nil] at hp
  | cons r L ih =>
    simp only [extVal, List.foldr_cons] at *
    rcases List.mem_cons.1 hp with rfl | hp
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (ih hp)

lemma extVal_cases (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) (j : ℕ) :
    extVal M L j = 1 ∨ ∃ p ∈ L, extVal M L j = p.2 + M p.1 j := by
  induction L with
  | nil => simp only [extVal, List.foldr_nil, List.not_mem_nil, false_and, exists_const, or_false]
  | cons r L ih =>
    simp only [extVal, List.foldr_cons] at *
    rcases min_choice (List.foldr (fun p acc ↦ min acc (p.2 + M p.1 j)) 1 L)
      (r.2 + M r.1 j) with h | h <;> rw [h]
    · rcases ih with h' | ⟨p, hp, h'⟩
      · exact Or.inl h'
      · exact Or.inr ⟨p, List.mem_cons_of_mem _ hp, h'⟩
    · exact Or.inr ⟨r, List.mem_cons_self .., rfl⟩

/-- A request is valid at stage `n` for the matrix `M`. -/
def Valid (n : ℕ) (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) : Prop :=
  L ≠ [] ∧ (∀ p ∈ L, p.1 < n ∧ 0 < p.2 ∧ p.2 ≤ 1) ∧
    ∀ p ∈ L, ∀ p' ∈ L, |p.2 - p'.2| ≤ M p.1 p'.1 ∧ M p.1 p'.1 ≤ p.2 + p'.2

open Classical in
/-- Distances from the new point `n` to the earlier points. -/
noncomputable def newRow (n : ℕ) (M : ℕ → ℕ → ℚ) (j : ℕ) : ℚ :=
  if Valid n M (req n) then extVal M (req n) j else 1

/-- The distance matrix after `n` points. -/
noncomputable def mat : ℕ → ℕ → ℕ → ℚ
  | 0 => fun _ _ ↦ 0
  | n + 1 => fun i j ↦
      if i < n ∧ j < n then mat n i j
      else if i = j then 0
      else if i = n then newRow n (mat n) j
      else newRow n (mat n) i

/-- Good finite rational metric on `[0, n)`, of diameter at most `1`. -/
def IsGood (n : ℕ) (M : ℕ → ℕ → ℚ) : Prop :=
  (∀ i < n, M i i = 0) ∧ (∀ i < n, ∀ j < n, M i j = M j i) ∧
  (∀ i < n, ∀ j < n, ∀ k < n, M i k ≤ M i j + M j k) ∧
  (∀ i < n, ∀ j < n, i ≠ j → 0 < M i j) ∧ (∀ i < n, ∀ j < n, M i j ≤ 1)

lemma IsGood.nonneg {n : ℕ} {M : ℕ → ℕ → ℚ} (h : IsGood n M) {i j : ℕ} (hi : i < n)
    (hj : j < n) : 0 ≤ M i j := by
  have := h.2.2.1 i hi j hj i hi
  rw [h.1 i hi, h.2.1 j hj i hi] at this
  linarith

/-- The new row is a Katětov function on `[0, n)`. -/
lemma newRow_katetov {n : ℕ} {M : ℕ → ℕ → ℚ} (h : IsGood n M) {i j : ℕ} (hi : i < n)
    (hj : j < n) :
    newRow n M i ≤ newRow n M j + M j i ∧ M i j ≤ newRow n M i + newRow n M j ∧
      0 < newRow n M i ∧ newRow n M i ≤ 1 := by
  unfold newRow
  split_ifs with hv
  · obtain ⟨-, hL, hK⟩ := hv
    refine ⟨?_, ?_, ?_, extVal_le_one _ _ _⟩
    · rcases extVal_cases M (req n) j with h1 | ⟨p, hp, h1⟩
      · rw [h1]; linarith [extVal_le_one M (req n) i, h.nonneg hj hi]
      · rw [h1]
        have := extVal_le M hp i
        have := h.2.2.1 p.1 (hL p hp).1 j hj i hi
        linarith
    · rcases extVal_cases M (req n) i with h1 | ⟨p, hp, h1⟩
      · rw [h1]
        have : 0 ≤ extVal M (req n) j := by
          rcases extVal_cases M (req n) j with h2 | ⟨p', hp', h2⟩
          · rw [h2]; norm_num
          · rw [h2]; linarith [(hL p' hp').2.1, h.nonneg (hL p' hp').1 hj]
        linarith [h.2.2.2.2 i hi j hj]
      · rcases extVal_cases M (req n) j with h2 | ⟨p', hp', h2⟩
        · rw [h1, h2]
          linarith [h.2.2.2.2 i hi j hj, (hL p hp).2.1, h.nonneg (hL p hp).1 hi]
        · rw [h1, h2]
          have h3 := (hK p hp p' hp').2
          have h4 := h.2.2.1 i hi p.1 (hL p hp).1 p'.1 (hL p' hp').1
          have h5 := h.2.2.1 i hi p'.1 (hL p' hp').1 j hj
          rw [h.2.1 i hi p.1 (hL p hp).1] at h4
          linarith
    · rcases extVal_cases M (req n) i with h1 | ⟨p, hp, h1⟩
      · rw [h1]; norm_num
      · rw [h1]; linarith [(hL p hp).2.1, h.nonneg (hL p hp).1 hi]
  · refine ⟨by linarith [h.nonneg hj hi], by linarith [h.2.2.2.2 i hi j hj], by norm_num, le_rfl⟩

lemma mat_succ_of_lt {n i j : ℕ} (hi : i < n) (hj : j < n) : mat (n + 1) i j = mat n i j := by
  simp only [mat, hi, hj, and_self, ↓reduceIte]

lemma mat_succ_self (n : ℕ) : mat (n + 1) n n = 0 := by simp only [mat, lt_self_iff_false,
    and_self, ↓reduceIte]

lemma mat_succ_left {n j : ℕ} (hj : j < n) : mat (n + 1) n j = newRow n (mat n) j := by
  simp only [mat, lt_self_iff_false, false_and, ↓reduceIte, hj.ne']

lemma mat_succ_right {n i : ℕ} (hi : i < n) : mat (n + 1) i n = newRow n (mat n) i := by
  simp only [mat, lt_self_iff_false, and_false, ↓reduceIte, hi.ne]

lemma isGood_mat (n : ℕ) : IsGood n (mat n) := by
  induction n with
  | zero => exact ⟨by simp, by simp, by simp, by simp, by simp⟩
  | succ n ih =>
    -- value table
    have V : ∀ i ≤ n, ∀ j ≤ n, mat (n + 1) i j =
        if i < n ∧ j < n then mat n i j else if i = j then 0
        else if i = n then newRow n (mat n) j else newRow n (mat n) i := fun _ _ _ _ ↦ rfl
    have hK := fun {i j : ℕ} (hi : i < n) (hj : j < n) ↦ newRow_katetov ih hi hj
    refine ⟨fun i hi ↦ ?_, fun i hi j hj ↦ ?_, fun i hi j hj k hk ↦ ?_, fun i hi j hj hij ↦ ?_,
      fun i hi j hj ↦ ?_⟩
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl
      · rw [mat_succ_of_lt hi hi, ih.1 i hi]
      · exact mat_succ_self _
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl
      · rw [mat_succ_of_lt hi hj, mat_succ_of_lt hj hi, ih.2.1 i hi j hj]
      · rw [mat_succ_right hi, mat_succ_left hi]
      · rw [mat_succ_right hj, mat_succ_left hj]
      · rfl
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl <;>
      rcases (Nat.lt_succ_iff.1 hk).lt_or_eq with hk | rfl
      · rw [mat_succ_of_lt hi hk, mat_succ_of_lt hi hj, mat_succ_of_lt hj hk]
        exact ih.2.2.1 i hi j hj k hk
      · rw [mat_succ_right hi, mat_succ_of_lt hi hj, mat_succ_right hj]
        have := (hK hi hj).1; rw [ih.2.1 j hj i hi] at this; linarith
      · rw [mat_succ_of_lt hi hk, mat_succ_right hi, mat_succ_left hk]
        exact (hK hi hk).2.1
      · rw [mat_succ_right hi, mat_succ_self]; linarith
      · rw [mat_succ_left hk, mat_succ_left hj, mat_succ_of_lt hj hk]
        exact (hK hk hj).1
      · rw [mat_succ_self, mat_succ_left hj, mat_succ_right hj]
        linarith [(hK hj hj).2.2.1]
      · rw [mat_succ_self, mat_succ_left hk]; linarith
      · rw [mat_succ_self]; norm_num
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl
      · rw [mat_succ_of_lt hi hj]; exact ih.2.2.2.1 i hi j hj hij
      · rw [mat_succ_right hi]; exact (hK hi hi).2.2.1
      · rw [mat_succ_left hj]; exact (hK hj hj).2.2.1
      · exact absurd rfl hij
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl
      · rw [mat_succ_of_lt hi hj]; exact ih.2.2.2.2 i hi j hj
      · rw [mat_succ_right hi]; exact (hK hi hi).2.2.2
      · rw [mat_succ_left hj]; exact (hK hj hj).2.2.2
      · rw [mat_succ_self]; norm_num

/-- The final rational distance. -/
noncomputable def dQ (i j : ℕ) : ℚ := mat (max i j + 1) i j

lemma mat_eq_dQ {n i j : ℕ} (hi : i < n) (hj : j < n) : mat n i j = dQ i j := by
  induction n, (show max i j + 1 ≤ n by omega) using Nat.le_induction with
  | base => rfl
  | succ n hn ih => rw [mat_succ_of_lt (by omega) (by omega), ih (by omega) (by omega)]

attribute [irreducible] dQ mat

lemma dQ_good : (∀ i, dQ i i = 0) ∧ (∀ i j, dQ i j = dQ j i) ∧
    (∀ i j k, dQ i k ≤ dQ i j + dQ j k) ∧ (∀ i j, i ≠ j → 0 < dQ i j) ∧ (∀ i j, dQ i j ≤ 1) := by
  have key : ∀ i j k, ∀ n, i < n → j < n → k < n →
      mat n i j = dQ i j ∧ mat n i k = dQ i k ∧ mat n j k = dQ j k ∧ mat n j i = dQ j i :=
    fun i j k n hi hj hk ↦ ⟨mat_eq_dQ hi hj, mat_eq_dQ hi hk, mat_eq_dQ hj hk, mat_eq_dQ hj hi⟩
  refine ⟨fun i ↦ ?_, fun i j ↦ ?_, fun i j k ↦ ?_, fun i j hij ↦ ?_, fun i j ↦ ?_⟩
  · rw [← mat_eq_dQ (n := i + 1) (by omega) (by omega)]; exact (isGood_mat _).1 i (by omega)
  · obtain ⟨h1, -, -, h2⟩ := key i j 0 (i + j + 1) (by omega) (by omega) (by omega)
    rw [← h1, ← h2]; exact (isGood_mat _).2.1 i (by omega) j (by omega)
  · obtain ⟨h1, h2, h3, -⟩ := key i j k (i + j + k + 1) (by omega) (by omega) (by omega)
    rw [← h1, ← h2, ← h3]; exact (isGood_mat _).2.2.1 i (by omega) j (by omega) k (by omega)
  · obtain ⟨h1, -, -, -⟩ := key i j 0 (i + j + 1) (by omega) (by omega) (by omega)
    rw [← h1]; exact (isGood_mat _).2.2.2.1 i (by omega) j (by omega) hij
  · obtain ⟨h1, -, -, -⟩ := key i j 0 (i + j + 1) (by omega) (by omega) (by omega)
    rw [← h1]; exact (isGood_mat _).2.2.2.2 i (by omega) j (by omega)

/-- A valid request is realised at its stage. -/
lemma realise {n : ℕ} (hv : Valid n (mat n) (req n)) {p : ℕ × ℚ} (hp : p ∈ req n) :
    dQ n p.1 = p.2 := by
  obtain ⟨-, hL, hK⟩ := hv
  have hv' : Valid n (mat n) (req n) := ⟨by rintro h; simp only [h, List.not_mem_nil] at hp, hL, hK⟩
  rw [← mat_eq_dQ (n := n + 1) (by omega) (by have := (hL p hp).1; omega),
    mat_succ_left (hL p hp).1, newRow]
  simp only [hv', ↓reduceIte]
  apply le_antisymm
  · have := extVal_le (mat n) hp p.1
    rw [(isGood_mat n).1 _ (hL p hp).1] at this
    simpa only [ge_iff_le, add_zero] using this
  · rcases extVal_cases (mat n) (req n) p.1 with h | ⟨p', hp', h⟩
    · rw [h]; exact (hL p hp).2.2
    · rw [h]
      have := (hK p' hp' p hp).1
      rw [abs_le] at this
      linarith [this.1]

/-- Every rational Katětov request with positive values at most `1` is realised. -/
theorem exists_realise (L : List (ℕ × ℚ)) (hne : L ≠ []) (hval : ∀ p ∈ L, 0 < p.2 ∧ p.2 ≤ 1)
    (hK : ∀ p ∈ L, ∀ p' ∈ L, |p.2 - p'.2| ≤ dQ p.1 p'.1 ∧ dQ p.1 p'.1 ≤ p.2 + p'.2) :
    ∃ n, ∀ p ∈ L, dQ n p.1 = p.2 := by
  set B := L.foldr (fun p acc ↦ max acc (p.1 + 1)) 0
  have hB : ∀ p ∈ L, p.1 < B := by
    intro p hp
    simp only [B]
    clear hK hval hne
    induction L with
    | nil => simp only [List.not_mem_nil] at hp
    | cons r L ih =>
      simp only [List.foldr_cons]
      rcases List.mem_cons.1 hp with rfl | hp
      · exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
      · exact lt_of_lt_of_le (ih hp) (le_max_left _ _)
  set n := Nat.pair (Encodable.encode L) B
  have hreq : req n = L := by simp only [req, Nat.unpair_pair, Encodable.encodek, Option.getD_some,
      n]
  have hBn : B ≤ n := Nat.right_le_pair _ _
  refine ⟨n, fun p hp ↦ ?_⟩
  have hv : Valid n (mat n) (req n) := by
    rw [hreq]
    refine ⟨hne, fun p hp ↦ ⟨by have := hB p hp; omega, hval p hp⟩, fun p hp p' hp' ↦ ?_⟩
    rw [mat_eq_dQ (by have := hB p hp; omega) (by have := hB p' hp'; omega)]
    exact hK p hp p' hp'
  have := realise hv (p := p) (by rw [hreq]; exact hp)
  exact this


/-! ### Part B: the countable metric space and its completion. -/

/-- The countable rational space. -/
def QU : Type := ℕ

noncomputable instance : MetricSpace QU where
  dist i j := (dQ i j : ℝ)
  dist_self i :=
    (congrArg (fun x : ℚ ↦ (x : ℝ)) (dQ_good.1 (show ℕ from i))).trans Rat.cast_zero
  dist_comm i j := congrArg (fun x : ℚ ↦ (x : ℝ)) (dQ_good.2.1 (show ℕ from i) j)
  dist_triangle i j k := by
    exact_mod_cast dQ_good.2.2.1 i j k
  eq_of_dist_eq_zero {i j} h := by
    change ((dQ (i : ℕ) j : ℚ) : ℝ) = 0 at h
    by_contra hij
    have := dQ_good.2.2.2.1 (i : ℕ) j hij
    exact absurd h (by exact_mod_cast this.ne')

instance : Countable QU := inferInstanceAs (Countable ℕ)

lemma dist_QU (i j : QU) : dist i j = (dQ i j : ℝ) := rfl

/-- Real Katětov functions on finite subsets of `QU` are approximately realised. -/
lemma approx_realise (G : Finset ℕ) (g : ℕ → ℝ)
    (hg : ∀ a ∈ G, ∀ b ∈ G, |g a - g b| ≤ dQ a b ∧ (dQ a b : ℝ) ≤ g a + g b)
    (h01 : ∀ a ∈ G, 0 ≤ g a ∧ g a ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ n, ∀ a ∈ G, |(dQ n a : ℝ) - g a| ≤ ε := by
  obtain ⟨m, hm0, hm⟩ : ∃ m : ℝ, 0 < m ∧ ∀ a ∈ G, ∀ b ∈ G, a ≠ b → m ≤ dQ a b := by
    obtain ⟨m, hm0, hm⟩ : ∃ m : ℚ, 0 < m ∧ ∀ p ∈ G.offDiag, m ≤ dQ p.1 p.2 := by
      by_cases h : G.offDiag.Nonempty
      · obtain ⟨p, hp, hpmin⟩ := G.offDiag.exists_min_image (fun p ↦ dQ p.1 p.2) h
        exact ⟨dQ p.1 p.2, dQ_good.2.2.2.1 _ _ (mem_offDiag.1 hp).2.2, hpmin⟩
      · exact ⟨1, one_pos, fun p hp ↦ absurd ⟨p, hp⟩ h⟩
    exact ⟨m, by exact_mod_cast hm0, fun a ha b hb hab ↦ by
      exact_mod_cast hm (a, b) (mem_offDiag.2 ⟨ha, hb, hab⟩)⟩
  set l := min (ε / 2) 1 with hl
  have hl0 : 0 < l := lt_min (by linarith) one_pos
  have hl1 : l ≤ 1 := min_le_right _ _
  have hlε : l ≤ ε / 2 := min_le_left _ _
  set η := l * min m (1 / 2) / 8 with hη
  have hmin0 : 0 < min m (1 / 2) := lt_min hm0 (by norm_num)
  have hη0 : 0 < η := by positivity
  have hηm : η ≤ l * m / 8 := by
    rw [hη]; gcongr; exact min_le_left _ _
  have hηl : η ≤ l / 16 := by
    rw [hη]; have := min_le_right m (1 / 2 : ℝ); nlinarith
  set gl : ℕ → ℝ := fun a ↦ (1 - l) * g a + l * (3 / 4)
  have hr : ∀ a, ∃ r : ℚ, gl a - η < r ∧ (r : ℝ) < gl a := fun a ↦
    exists_rat_btwn (by linarith)
  choose r hr using hr
  set L : List (ℕ × ℚ) := G.toList.map fun a ↦ (a, r a)
  have hrpos : ∀ a ∈ G, (0 : ℝ) < r a := by
    intro a ha
    have h1 := hr a
    have h2 := h01 a ha
    have : gl a - η > 0 := by simp only [gl]; nlinarith
    linarith [h1.1]
  by_cases hG : G = ∅
  · exact ⟨0, by simp only [hG, notMem_empty, IsEmpty.forall_iff, implies_true]⟩
  have hd1 : ∀ a b, (dQ a b : ℝ) ≤ 1 := fun a b ↦ by exact_mod_cast dQ_good.2.2.2.2 a b
  have hd0 : ∀ a b, (0 : ℝ) ≤ dQ a b := fun a b ↦ by
    have := dQ_good.2.2.1 a b a; rw [dQ_good.1, dQ_good.2.1 b a] at this
    exact_mod_cast (by linarith : (0 : ℚ) ≤ dQ a b)
  have hmemL : ∀ p ∈ L, p.1 ∈ G ∧ p.2 = r p.1 := by
    intro p hp
    obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hp
    exact ⟨Finset.mem_toList.1 ha, rfl⟩
  obtain ⟨n, hn⟩ := exists_realise L (by
      intro h
      apply hG
      simpa only [List.map_eq_nil_iff, toList_eq_nil, L] using h)
    (fun p hp ↦ by
      obtain ⟨ha, hpr⟩ := hmemL p hp
      rw [hpr]
      have h1 := hr p.1
      have h2 := h01 p.1 ha
      constructor
      · have : (0 : ℝ) < r p.1 := by
          have : gl p.1 - η > 0 := by simp only [gl]; nlinarith
          linarith [h1.1]
        exact_mod_cast this
      · have : (r p.1 : ℝ) ≤ 1 := by
          have : gl p.1 ≤ 1 := by simp only [gl]; nlinarith
          linarith [h1.2]
        exact_mod_cast this)
    (fun p hp p' hp' ↦ by
      obtain ⟨ha, hpr⟩ := hmemL p hp
      obtain ⟨hb, hpr'⟩ := hmemL p' hp'
      rw [hpr, hpr']
      have h1 := hr p.1
      have h2 := hr p'.1
      have hk := hg p.1 ha p'.1 hb
      have hga := h01 p.1 ha
      have hgb := h01 p'.1 hb
      by_cases hab : p.1 = p'.1
      · rw [hab, dQ_good.1]
        refine ⟨by simp only [sub_self, abs_zero, Std.le_refl], ?_⟩
        exact_mod_cast (by linarith [hrpos _ hb] : (0 : ℝ) ≤ r p'.1 + r p'.1)
      have hmab := hm p.1 ha p'.1 hb hab
      constructor
      · have : |(r p.1 : ℝ) - r p'.1| ≤ dQ p.1 p'.1 := by
          rw [abs_le] at hk ⊢
          simp only [gl] at h1 h2
          constructor <;> nlinarith [hk.1.1, hk.1.2]
        exact_mod_cast this
      · have : (dQ p.1 p'.1 : ℝ) ≤ r p.1 + r p'.1 := by
          simp only [gl] at h1 h2
          nlinarith [hk.2, hd1 p.1 p'.1]
        exact_mod_cast this)
  refine ⟨n, fun a ha ↦ ?_⟩
  have hp : (a, r a) ∈ L := List.mem_map.2 ⟨a, Finset.mem_toList.2 ha, rfl⟩
  have := hn _ hp
  simp only at this
  rw [this]
  have h1 := hr a
  have h2 := h01 a ha
  simp only [gl] at h1
  rw [abs_le]
  constructor <;> nlinarith

/-- The completion: a candidate bounded Urysohn space. -/
abbrev UU : Type := UniformSpace.Completion QU

lemma dist_coe (i j : QU) : dist (i : UU) (j : UU) = (dQ i j : ℝ) :=
  UniformSpace.Completion.dist_eq i j

/-- The point of `UU` with index `n`. -/
noncomputable abbrev cU (n : ℕ) : UU := UniformSpace.Completion.coe' (show QU from n)

lemma dist_cU (i j : ℕ) : dist (cU i) (cU j) = (dQ i j : ℝ) :=
  UniformSpace.Completion.dist_eq (show QU from i) (show QU from j)

lemma dist_le_one_UU (x y : UU) : dist x y ≤ 1 := by
  induction x, y using UniformSpace.Completion.induction_on₂ with
  | hp => exact isClosed_le (continuous_fst.dist continuous_snd) continuous_const
  | ih i j => rw [dist_coe]; exact_mod_cast dQ_good.2.2.2.2 i j


/-! ### Part C: Katětov extensions and the extension property of the completion. -/

section Kext

variable {X : Type*} [MetricSpace X]

/-- Katětov data on a finite set. -/
def IsKat (F : Finset X) (h : X → ℝ) : Prop :=
  (∀ a ∈ F, ∀ b ∈ F, |h a - h b| ≤ dist a b ∧ dist a b ≤ h a + h b) ∧ ∀ a ∈ F, 0 ≤ h a ∧ h a ≤ 1

/-- The largest Katětov extension, capped at `1`. -/
noncomputable def kext (F : Finset X) (hF : F.Nonempty) (h : X → ℝ) (x : X) : ℝ :=
  min 1 (F.inf' hF fun a ↦ h a + dist a x)

variable {F : Finset X} {hF : F.Nonempty} {h : X → ℝ}

lemma kext_eq (hK : IsKat F h) {a : X} (ha : a ∈ F) : kext F hF h a = h a := by
  unfold kext
  apply le_antisymm
  · refine min_le_of_right_le ?_
    refine (inf'_le _ ha).trans ?_
    simp only [dist_self, add_zero, Std.le_refl]
  · refine le_min (hK.2 a ha).2 (le_inf' _ _ fun b hb ↦ ?_)
    have := (hK.1 a ha b hb).1
    rw [abs_le] at this
    rw [dist_comm]
    linarith [this.2]

lemma kext_nonneg (hK : IsKat F h) (x : X) : 0 ≤ kext F hF h x := by
  unfold kext
  refine le_min zero_le_one (le_inf' _ _ fun b hb ↦ ?_)
  linarith [(hK.2 b hb).1, dist_nonneg (x := b) (y := x)]

lemma kext_le_one (x : X) : kext F hF h x ≤ 1 := min_le_left _ _

lemma kext_lip (x y : X) : kext F hF h x ≤ kext F hF h y + dist x y := by
  unfold kext
  have : (F.inf' hF fun a ↦ h a + dist a x) ≤ (F.inf' hF fun a ↦ h a + dist a y) + dist x y := by
    rw [← sub_le_iff_le_add]
    refine le_inf' _ _ fun b hb ↦ ?_
    rw [sub_le_iff_le_add]
    refine (inf'_le _ hb).trans ?_
    linarith [dist_triangle b y x, dist_comm x y]
  rcases min_choice 1 (F.inf' hF fun a ↦ h a + dist a y) with e | e <;> rw [e]
  · linarith [min_le_left 1 (F.inf' hF fun a ↦ h a + dist a x), dist_nonneg (x := x) (y := y)]
  · exact (min_le_right _ _).trans this

lemma kext_sum (hK : IsKat F h) (hdiam : ∀ x y : X, dist x y ≤ 1) (x y : X) :
    dist x y ≤ kext F hF h x + kext F hF h y := by
  have hx0 := kext_nonneg (hF := hF) hK x
  have hy0 := kext_nonneg (hF := hF) hK y
  unfold kext at *
  rcases min_choice 1 (F.inf' hF fun a ↦ h a + dist a x) with e | e
  · rw [e]; linarith [hdiam x y]
  rcases min_choice 1 (F.inf' hF fun a ↦ h a + dist a y) with e' | e'
  · rw [e']; linarith [hdiam x y]
  rw [e, e']
  obtain ⟨a, ha, hae⟩ := F.exists_mem_eq_inf' hF fun a ↦ h a + dist a x
  obtain ⟨b, hb, hbe⟩ := F.exists_mem_eq_inf' hF fun a ↦ h a + dist a y
  rw [hae, hbe]
  have := (hK.1 a ha b hb).2
  linarith [dist_triangle x a y, dist_triangle a b y, dist_comm a x]

end Kext

/-- The extension property for real Katětov data on finite subsets. -/
def HasExt (X : Type*) [MetricSpace X] : Prop :=
  ∀ (F : Finset X) (f : X → ℝ), IsKat F f → ∃ z : X, ∀ a ∈ F, dist z a = f a

lemma step_UU {F : Finset UU} (hF : F.Nonempty) {f : UU → ℝ} (hK : IsKat F f) {ε : ℝ}
    (hε : 0 < ε) (z : ℕ) (hz : ∀ a ∈ F, |dist (cU z) a - f a| ≤ ε) :
    ∃ z' : ℕ, (∀ a ∈ F, |dist (cU z') a - f a| ≤ ε / 2) ∧ dist (cU z) (cU z') ≤ 2 * ε := by
  classical
  set zU : UU := cU z with hzU
  set ε' := F.sup' hF fun a ↦ |f a - dist zU a| with hε'
  have hε'le : ε' ≤ ε := sup'_le _ _ fun a ha ↦ by rw [abs_sub_comm]; exact hz a ha
  have hε'0 : 0 ≤ ε' := (abs_nonneg _).trans (le_sup' (fun a ↦ |f a - dist zU a|) hF.choose_spec)
  have hε'1 : ε' ≤ 1 := sup'_le _ _ fun a ha ↦ by
    rw [abs_le]; constructor <;> linarith [(hK.2 a ha).1, (hK.2 a ha).2, dist_le_one_UU zU a,
      dist_nonneg (x := zU) (y := a)]
  -- the pair conditions between `zU` and points of `F`
  have hpair : ∀ a ∈ F, |ε' - f a| ≤ dist zU a ∧ dist zU a ≤ ε' + f a := by
    intro a ha
    have hle : |f a - dist zU a| ≤ ε' := le_sup' (fun a ↦ |f a - dist zU a|) ha
    rw [abs_le] at hle
    obtain ⟨b, hb, hbe⟩ := F.exists_mem_eq_sup' hF fun a ↦ |f a - dist zU a|
    have hkb := hK.1 a ha b hb
    rw [abs_le] at hkb
    refine ⟨abs_le.2 ⟨by linarith, ?_⟩, by linarith⟩
    rw [hε', hbe]
    rcases abs_cases (f b - dist zU b) with ⟨e, -⟩ | ⟨e, -⟩ <;> rw [e]
    · linarith [dist_triangle a zU b, dist_comm a zU, hkb.1.2]
    · linarith [dist_triangle zU a b, hkb.2]
  set H : Finset UU := insert zU F
  have hH : H.Nonempty := insert_nonempty _ _
  set h : UU → ℝ := fun x ↦ if x = zU then ε' else f x
  have hmemF : ∀ x ∈ H, x ≠ zU → x ∈ F := fun x hx hxz ↦ (mem_insert.1 hx).resolve_left hxz
  have hKH : IsKat H h := by
    refine ⟨fun a ha b hb ↦ ?_, fun a ha ↦ ?_⟩
    · by_cases haz : a = zU <;> by_cases hbz : b = zU
      · subst haz; subst hbz; simp only [↓reduceIte, sub_self, abs_zero, dist_self, Std.le_refl,
          nonneg_add_self_iff, hε'0, and_self, h]
      · subst haz; simp only [h, hbz, ↓reduceIte]; exact hpair b (hmemF b hb hbz)
      · subst hbz; simp only [h, haz, ↓reduceIte]
        rw [abs_sub_comm, dist_comm, add_comm]; exact hpair a (hmemF a ha haz)
      · simp only [h, haz, hbz, ↓reduceIte]; exact hK.1 a (hmemF a ha haz) b (hmemF b hb hbz)
    · by_cases haz : a = zU
      · simp only [h, haz, ↓reduceIte]; exact ⟨hε'0, hε'1⟩
      · simp only [h, haz, ↓reduceIte]; exact hK.2 a (hmemF a ha haz)
  set k := kext H hH h with hk
  have hkF : ∀ a ∈ F, k a = f a := by
    intro a ha
    rw [hk, kext_eq hKH (mem_insert_of_mem ha)]
    by_cases haz : a = zU
    · rw [haz] at ha ⊢
      simp only [h, ↓reduceIte]
      have := (hpair zU ha).1
      rw [dist_self] at this
      exact le_antisymm (by linarith [abs_le.1 this]) (by linarith [abs_le.1 this])
    · simp only [haz, ↓reduceIte, h]
  have hkz : k zU = ε' := by rw [hk, kext_eq hKH (mem_insert_self _ _)]; simp only [↓reduceIte, h]
  -- approximants
  set δ := ε / 8 with hδe
  have hδ : 0 < δ := by positivity
  have happ : ∀ x : UU, ∃ y : ℕ, dist x (cU y) < δ := fun x ↦ by
    obtain ⟨y, hy⟩ := UniformSpace.Completion.denseRange_coe.exists_dist_lt x hδ
    exact ⟨y, hy⟩
  choose ap hap using happ
  set G : Finset ℕ := insert z (F.image ap)
  have hKG : ∀ a b : ℕ, |k (cU a) - k (cU b)| ≤ dQ a b ∧ (dQ a b : ℝ) ≤ k (cU a) + k (cU b) := by
    intro a b
    rw [← dist_cU]
    have l1 := kext_lip (hF := hH) (h := h) (cU b) (cU a)
    have l2 := kext_lip (hF := hH) (h := h) (cU a) (cU b)
    have l3 := dist_comm (cU a) (cU b)
    exact ⟨abs_le.2 ⟨by linarith, by linarith⟩, kext_sum hKH dist_le_one_UU _ _⟩
  obtain ⟨n, hn⟩ := approx_realise G (fun b ↦ k (cU b)) (fun a _ b _ ↦ hKG a b)
    (fun a _ ↦ ⟨kext_nonneg hKH _, kext_le_one _⟩) hδ
  refine ⟨n, fun a ha ↦ ?_, ?_⟩
  · have h1 : |dist (cU n) (cU (ap a)) - k (cU (ap a))| ≤ δ := by
      rw [dist_cU]; exact hn (ap a) (mem_insert_of_mem (mem_image_of_mem _ ha))
    have h2 := kext_lip (hF := hH) (h := h) a (cU (ap a))
    have h3 := kext_lip (hF := hH) (h := h) (cU (ap a)) a
    have h4' : dist a (cU (ap a)) < δ := hap a
    rw [← hk, hkF a ha] at h2 h3
    have h5 := dist_triangle (cU n) (cU (ap a)) a
    have h6 := dist_triangle (cU n) a (cU (ap a))
    have h7 := dist_comm a (cU (ap a))
    rw [abs_le] at h1 ⊢
    constructor <;> linarith
  · have hkz' : k (cU z) = ε' := hkz
    have h1 : |dist (cU n) (cU z) - k (cU z)| ≤ δ := by
      rw [dist_cU]; exact hn z (mem_insert_self _ _)
    rw [hkz'] at h1
    rw [dist_comm]
    linarith [(abs_le.1 h1).2]

/-- The completion has the extension property. -/
theorem hasExt_UU : HasExt UU := by
  intro F f hK
  rcases F.eq_empty_or_nonempty with rfl | hF
  · exact ⟨cU 0, by simp only [notMem_empty, IsEmpty.forall_iff, implies_true]⟩
  have P0 : ∀ a ∈ F, |dist (cU 0) a - f a| ≤ (1 / 2) ^ 0 := by
    intro a ha
    rw [pow_zero, abs_le]
    constructor <;> linarith [(hK.2 a ha).1, (hK.2 a ha).2, dist_le_one_UU (cU 0) a,
      dist_nonneg (x := cU 0) (y := a)]
  let s : (k : ℕ) → {z : ℕ // ∀ a ∈ F, |dist (cU z) a - f a| ≤ (1 / 2) ^ k} :=
    fun k ↦ Nat.rec ⟨0, P0⟩ (fun k zk ↦ ⟨(step_UU hF hK (by positivity) zk.val zk.property).choose,
      fun a ha ↦ by
        have := (step_UU hF hK (by positivity) zk.val zk.property).choose_spec.1 a ha
        rw [pow_succ]; linarith⟩) k
  have hstep : ∀ k, dist (cU (s k).val) (cU (s (k + 1)).val) ≤ 4 / 2 / 2 ^ k := by
    intro k
    have := (step_UU hF hK (by positivity) (s k).val (s k).property).choose_spec.2
    calc dist (cU (s k).val) (cU (s (k + 1)).val) ≤ 2 * (1 / 2) ^ k := this
      _ = 4 / 2 / 2 ^ k := by rw [one_div_pow]; ring
  have hc : CauchySeq fun k ↦ (cU (s k).val) := cauchySeq_of_le_geometric_two hstep
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hc
  refine ⟨x, fun a ha ↦ ?_⟩
  have h1 : Filter.Tendsto (fun k ↦ dist (cU (s k).val) a) Filter.atTop (nhds (dist x a)) :=
    hx.dist tendsto_const_nhds
  have h2 : Filter.Tendsto (fun k ↦ dist (cU (s k).val) a) Filter.atTop (nhds (f a)) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun k ↦ norm_nonneg _) (fun k ↦ ?_)
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1))
    rw [Real.norm_eq_abs]
    exact (s k).property a ha
  exact tendsto_nhds_unique h1 h2

end TopologyByExample.OpenProblems.Solutions.TbeOp3576

end

end _Consolidated_008

-- Source: TbeOp4041/Wedge.lean
section _Consolidated_009

/-!
# A tree cover on three copies of a continuum attached at a point

The finite wedge of three copies of a tree is again a tree. Its edges are the
three disjoint copies of the old edges, and the three root vertices become one.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

/-- Three pointed sets with their base points identified. -/
abbrev Nodes {V : Type} (p : V) := Option (Fin 3 × {v : V // v ≠ p})

/-- Place a point on one of the three branches. -/
def put {V : Type} (p : V) (i : Fin 3) (a : V) : Nodes p := by
  classical
  exact if h : a = p then none else some (i, ⟨a, h⟩)

@[simp] theorem put_root {V : Type} (p : V) (i : Fin 3) : put p i p = none := by
  simp only [put, ↓reduceDIte, ne_eq]

/-- Forget the branch. -/
def fold {V : Type} (p : V) : Nodes p → V
  | none => p
  | some z => z.2.val

@[simp] theorem fold_put {V : Type} (p : V) (i : Fin 3) (a : V) : fold p (put p i a) = a := by
  classical
  by_cases h : a = p <;> simp [put, fold, h]

theorem put_eq {V : Type} {p a b : V} {i j : Fin 3} :
    put p i a = put p j b ↔ a = b ∧ (i = j ∨ a = p) := by
  classical
  constructor
  · intro h
    have he : a = b := by simpa only [fold_put] using congrArg (fold p) h
    subst b
    refine ⟨rfl, ?_⟩
    by_cases ha : a = p
    · exact Or.inr ha
    · exact Or.inl (by simpa [put, ha] using h)
  · rintro ⟨rfl, h | h⟩ <;> simp [h]

theorem exists_put {V : Type} {p : V} (z : Nodes p) : ∃ i a, put p i a = z := by
  cases z with
  | none => exact ⟨0, p, put_root _ _⟩
  | some z => exact ⟨z.1, z.2.val, by simp [put, z.2.property]⟩

/-- The graph whose edges lie in one branch and are old graph edges there. -/
def graph {V : Type} (G : SimpleGraph V) (p : V) : SimpleGraph (Nodes p) where
  Adj z w := ∃ i a b, put p i a = z ∧ put p i b = w ∧ G.Adj a b
  symm := by constructor; rintro _ _ ⟨i, a, b, rfl, rfl, hab⟩; exact ⟨i, b, a, rfl, rfl, hab.symm⟩
  loopless := by
    constructor
    intro z
    rintro ⟨i, a, b, ha, hb, hab⟩
    exact hab.ne (put_eq.mp (ha.trans hb.symm)).1

/-- Inclusion of each of the three copies into the graph. -/
def putHom {V : Type} (G : SimpleGraph V) (p : V) (i : Fin 3) : G →g graph G p where
  toFun := put p i
  map_rel' := fun {a b} hab => ⟨i, a, b, rfl, rfl, hab⟩

theorem graph_connected {V : Type} {G : SimpleGraph V} (hG : G.Connected) (p : V) :
    (graph G p).Connected := by
  have h (z : Nodes p) : (graph G p).Reachable none z := by
    obtain ⟨i, a, rfl⟩ := exists_put z
    rw [← put_root p i]
    exact (hG.preconnected p a).map (putHom G p i)
  exact ⟨fun z w => (h z).symm.trans (h w)⟩

/-- Every edge comes from one of the three copies. -/
def edge {V : Type} (G : SimpleGraph V) (p : V) (e : Fin 3 × G.edgeSet) :
    (graph G p).edgeSet := (putHom G p e.1).mapEdgeSet e.2

theorem edge_bijective {V : Type} (G : SimpleGraph V) (p : V) : Bijective (edge G p) := by
  constructor
  · rintro ⟨i, ⟨e, he⟩⟩ ⟨j, ⟨f, hf⟩⟩ h
    have hu := congrArg Subtype.val h
    change Sym2.map (put p i) e = Sym2.map (put p j) f at hu
    have hef := congrArg (Sym2.map (fold p)) hu
    simp only [Sym2.map_map, Function.comp_def, fold_put, Sym2.map_id', id_eq] at hef
    subst f
    suffices i = j by subst j; rfl
    clear h
    induction e using Sym2.ind with
    | _ a b =>
      change G.Adj a b at he
      rw [Sym2.map_mk, Sym2.map_mk, Sym2.eq_iff] at hu
      obtain ⟨h1, h2⟩ | ⟨h1, _⟩ := hu
      · rcases (put_eq.mp h1).2 with h | h <;> obtain ht | ht := (put_eq.mp h2).2
        · exact h
        · exact h
        · exact ht
        · exact (he.ne (h.trans ht.symm)).elim
      · exact (he.ne (put_eq.mp h1).1).elim
  · rintro ⟨e, he⟩
    induction e using Sym2.ind with
    | _ z w =>
      change (graph G p).Adj z w at he
      obtain ⟨i, a, b, rfl, rfl, hab⟩ := he
      exact ⟨(i, ⟨s(a, b), hab⟩), rfl⟩

theorem graph_isTree {V : Type} [Finite V] {G : SimpleGraph V} (hG : G.IsTree) (p : V) :
    (graph G p).IsTree := by
  classical
  let _ := Fintype.ofFinite V
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨graph_connected hG.connected p, ?_⟩
  have old := hG.ncard_edgeSet_add_one
  rw [← Nat.card_coe_set_eq] at old
  rw [← Nat.card_congr (Equiv.ofBijective _ (edge_bijective G p)), Nat.card_prod, Nat.card_fin]
  have hv : Nat.card (Nodes p) = 3 * (Fintype.card V - 1) + 1 := by
    simp [Nodes, Nat.card_eq_fintype_card, Fintype.card_subtype_compl]
  rw [hv]
  rw [Nat.card_eq_fintype_card (α := V)] at old
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

end
end

end _Consolidated_009

-- Source: TbeOp4508/Construction.lean
section _Consolidated_010

/-!
# A family of pairwise complementary Alexandrov topologies indexed by `ℚ`

The carrier is `X = (ℚ × ℚ) ⊕ Set (Set (ℚ × ℚ))`, with the projection `proj : X → ℚ × ℚ` that is
the identity on the left summand and `0` on the right one. For `s : ℚ` let `φ s (u, v) = v - s * u`.
Each point gets a level in `{0, 1, 2}` from the sign of the first coordinate of its projection.
The preorder `rel s` relates `x` to `y` when `φ s` agrees on their projections and, if that common
value is `0`, the levels compare: a lower level is below a higher one, two points of level `0` or of
level `2` are related, and a point of level `1` is related only to itself among level-`1` points.
The topology `topS s` has as open sets the `rel s`-upper sets.

For `s ≠ r` the topologies `topS s` and `topS r` are complementary. In Mathlib's order on
topologies (finer is smaller), `topS s ⊓ topS r` is discrete: two distinct linear functionals of
the family agreeing on two points of `ℚ²` force the points to coincide. And `topS s ⊔ topS r` is
indiscrete: an `s`-step fixes `φ s` and moves `φ r` freely off the axis, and the axes feed into
the points over `0`. In the inclusion order on topologies these say that the join of the two
topologies is discrete and their meet is indiscrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4508

/-- The carrier: the rational plane together with a large set of extra points over the origin. -/
abbrev Carrier : Type := (ℚ × ℚ) ⊕ Set (Set (ℚ × ℚ))

/-- The projection of the carrier to the rational plane. -/
def proj : Carrier → ℚ × ℚ
  | Sum.inl p => p
  | Sum.inr _ => 0

/-- The linear functional `(u, v) ↦ v - s * u`. -/
def phi (s : ℚ) (p : ℚ × ℚ) : ℚ := p.2 - s * p.1

/-- The level of a point, from the sign of the first coordinate of its projection. -/
noncomputable def lev (x : Carrier) : ℕ :=
  if (proj x).1 < 0 then 0 else if 0 < (proj x).1 then 2 else 1

/-- The level relation used on an axis. -/
def LevRel (x y : Carrier) : Prop :=
  lev x < lev y ∨ (lev x = lev y ∧ lev x ≠ 1) ∨ x = y

/-- The preorder defining the topology `topS s`. -/
def rel (s : ℚ) (x y : Carrier) : Prop :=
  phi s (proj x) = phi s (proj y) ∧ (phi s (proj x) ≠ 0 ∨ LevRel x y)

/-- The Alexandrov topology of `rel s`: the open sets are the `rel s`-upper sets. -/
@[instance_reducible]
def topS (s : ℚ) : TopologicalSpace Carrier where
  IsOpen U := ∀ ⦃x y⦄, rel s x y → x ∈ U → y ∈ U
  isOpen_univ := fun _ _ _ _ => trivial
  isOpen_inter := fun _ _ hU hV _ _ h hx => ⟨hU h hx.1, hV h hx.2⟩
  isOpen_sUnion := fun _ hS _ _ h hx => by
    obtain ⟨U, hU, hxU⟩ := hx
    exact ⟨U, hU, hS U hU h hxU⟩

/-- The level relation is transitive. -/
theorem levRel_trans {x y z : Carrier} (h₁ : LevRel x y) (h₂ : LevRel y z) : LevRel x z := by
  unfold LevRel at *
  rcases h₁ with h₁ | ⟨h₁, h₁'⟩ | rfl
  · rcases h₂ with h₂ | ⟨h₂, -⟩ | rfl
    · exact Or.inl (h₁.trans h₂)
    · exact Or.inl (h₂ ▸ h₁)
    · exact Or.inl h₁
  · rcases h₂ with h₂ | ⟨h₂, -⟩ | rfl
    · exact Or.inl (h₁ ▸ h₂)
    · exact Or.inr (Or.inl ⟨h₁.trans h₂, h₁'⟩)
    · exact Or.inr (Or.inl ⟨h₁, h₁'⟩)
  · exact h₂

/-- The relation `rel s` is reflexive. -/
theorem rel_refl (s : ℚ) (x : Carrier) : rel s x x :=
  ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩

/-- The relation `rel s` is transitive. -/
theorem rel_trans {s : ℚ} {x y z : Carrier} (h₁ : rel s x y) (h₂ : rel s y z) : rel s x z := by
  refine ⟨h₁.1.trans h₂.1, ?_⟩
  by_cases h : phi s (proj x) = 0
  · rcases h₁.2 with h₁' | h₁'
    · exact absurd h h₁'
    · rcases h₂.2 with h₂' | h₂'
      · exact absurd (h₁.1 ▸ h) h₂'
      · exact Or.inr (levRel_trans h₁' h₂')
  · exact Or.inl h

/-- The open sets of `topS s` are the `rel s`-upper sets. -/
theorem isOpen_topS_iff {s : ℚ} {U : Set Carrier} :
    IsOpen[topS s] U ↔ ∀ ⦃x y⦄, rel s x y → x ∈ U → y ∈ U :=
  Iff.rfl

/-- The upper cone of a point is open. -/
theorem isOpen_cone (s : ℚ) (x : Carrier) : IsOpen[topS s] {y | rel s x y} :=
  fun _ _ h hy => rel_trans hy h

/-- Points over the origin have level `1`. -/
theorem lev_of_proj_eq_zero {x : Carrier} (h : proj x = 0) : lev x = 1 := by
  simp only [lev, h, Prod.fst_zero, lt_self_iff_false, ↓reduceIte]

/-- Two distinct functionals of the family agreeing on two points force the points to coincide. -/
theorem proj_eq_of_phi_eq {s r : ℚ} (hsr : s ≠ r) {p q : ℚ × ℚ} (hs : phi s p = phi s q)
    (hr : phi r p = phi r q) : p = q := by
  unfold phi at hs hr
  have h1 : p.1 = q.1 := by
    have h : (r - s) * (p.1 - q.1) = 0 := by linear_combination hs - hr
    rcases mul_eq_zero.1 h with h | h
    · exact absurd (sub_eq_zero.1 h).symm hsr
    · exact sub_eq_zero.1 h
  have h2 : p.2 = q.2 := by linear_combination hs + s * h1
  exact Prod.ext h1 h2

/-- Two distinct preorders of the family relate a point only to itself. -/
theorem eq_of_rel_rel {s r : ℚ} (hsr : s ≠ r) {x y : Carrier} (hs : rel s x y) (hr : rel r x y) :
    x = y := by
  have hp : proj x = proj y := proj_eq_of_phi_eq hsr hs.1 hr.1
  by_cases h0 : proj x = 0
  · have hφ : phi s (proj x) = 0 := by simp only [phi, h0, Prod.snd_zero, Prod.fst_zero, mul_zero,
      sub_self]
    rcases hs.2 with h | h | h | h
    · exact absurd hφ h
    · rw [lev_of_proj_eq_zero h0, lev_of_proj_eq_zero (hp ▸ h0)] at h
      exact absurd h (lt_irrefl 1)
    · exact absurd (lev_of_proj_eq_zero h0) h.2
    · exact h
  · cases x with
    | inr _ => exact absurd rfl h0
    | inl p =>
      cases y with
      | inl q => exact congrArg Sum.inl hp
      | inr _ => exact absurd hp h0

/-- The meet of two distinct topologies of the family is discrete. -/
theorem topS_inf_eq_bot {s r : ℚ} (hsr : s ≠ r) : topS s ⊓ topS r = ⊥ := by
  refine eq_bot_of_singletons_open fun x => ?_
  have hs : {y | rel s x y} ∈ @nhds Carrier (topS s) x :=
    @IsOpen.mem_nhds _ (topS s) _ _ (isOpen_cone s x) (rel_refl s x)
  have hr : {y | rel r x y} ∈ @nhds Carrier (topS r) x :=
    @IsOpen.mem_nhds _ (topS r) _ _ (isOpen_cone r x) (rel_refl r x)
  have hmem : {x} ∈ @nhds Carrier (topS s ⊓ topS r) x := by
    rw [nhds_inf]
    refine Filter.mem_of_superset (Filter.inter_mem_inf hs hr) ?_
    rintro y ⟨h₁, h₂⟩
    exact (eq_of_rel_rel hsr h₁ h₂).symm
  rw [@isOpen_iff_mem_nhds _ (topS s ⊓ topS r)]
  rintro y rfl
  exact hmem

/-- The point with prescribed values `a = φ r` and `b = φ s`. -/
noncomputable def pt (s r a b : ℚ) : Carrier :=
  Sum.inl ((a - b) / (s - r), a + r * ((a - b) / (s - r)))

/-- The value of `phi r` at `pt s r a b` is `a`. -/
theorem phi_r_pt {s r : ℚ} (a b : ℚ) : phi r (proj (pt s r a b)) = a := by
  simp only [phi, proj, pt, add_sub_cancel_right]

/-- The value of `phi s` at `pt s r a b` is `b`. -/
theorem phi_s_pt {s r : ℚ} (hsr : s ≠ r) (a b : ℚ) : phi s (proj (pt s r a b)) = b := by
  have h : s - r ≠ 0 := sub_ne_zero.2 hsr
  simp only [pt, proj, phi]
  field_simp
  ring

/-- A point on both axes lies over the origin. -/
theorem proj_eq_zero_of_phi {s r : ℚ} (hsr : s ≠ r) {x : Carrier} (hs : phi s (proj x) = 0)
    (hr : phi r (proj x) = 0) : proj x = 0 :=
  proj_eq_of_phi_eq hsr (hs.trans (by simp [phi])) (hr.trans (by simp [phi]))

/-- A set that is upper for two distinct preorders and contains a point off both axes contains a
fixed point off both axes. -/
theorem pt_mem_of_mem {s r : ℚ} (hsr : s ≠ r) {U : Set Carrier} (hUs : IsOpen[topS s] U)
    (hUr : IsOpen[topS r] U) {x : Carrier} (hx : x ∈ U) : pt s r 1 1 ∈ U := by
  have key : ∀ y ∈ U, phi s (proj y) ≠ 0 ∨ phi r (proj y) ≠ 0 → pt s r 1 1 ∈ U := by
    intro y hy hy'
    rcases hy' with h | h
    · have h1 : pt s r 1 (phi s (proj y)) ∈ U :=
        hUs ⟨(phi_s_pt hsr _ _).symm, Or.inl h⟩ hy
      exact hUr ⟨by rw [phi_r_pt, phi_r_pt], Or.inl (by rw [phi_r_pt]; exact one_ne_zero)⟩ h1
    · have h1 : pt s r (phi r (proj y)) 1 ∈ U :=
        hUr ⟨(phi_r_pt _ _).symm, Or.inl h⟩ hy
      exact hUs ⟨by rw [phi_s_pt hsr, phi_s_pt hsr],
        Or.inl (by rw [phi_s_pt hsr]; exact one_ne_zero)⟩ h1
  by_cases h : phi s (proj x) ≠ 0 ∨ phi r (proj x) ≠ 0
  · exact key x hx h
  · rw [not_or, not_not, not_not] at h
    have h0 := proj_eq_zero_of_phi hsr h.1 h.2
    let w : Carrier := Sum.inl (1, s)
    have hw : w ∈ U := by
      refine hUs ⟨by rw [h.1]; simp only [phi, proj, mul_one, sub_self, w], Or.inr (Or.inl ?_)⟩ hx
      rw [lev_of_proj_eq_zero h0]
      norm_num [lev, w, proj]
    refine key w hw (Or.inr ?_)
    simp only [phi, w, proj]
    intro h'
    exact hsr (by linear_combination h')

/-- The join of two distinct topologies of the family is indiscrete. -/
theorem topS_sup_eq_top {s r : ℚ} (hsr : s ≠ r) : topS s ⊔ topS r = ⊤ := by
  refine le_antisymm le_top (TopologicalSpace.le_def.2 fun U hU => ?_)
  have hU' : IsOpen[topS s ⊔ topS r] U := hU
  obtain ⟨hUs, hUr⟩ := isOpen_sup.1 hU'
  rw [TopologicalSpace.isOpen_top_iff]
  rcases U.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact Or.inl h
  right
  have hp := pt_mem_of_mem hsr hUs hUr hx
  have key : ∀ z : Carrier, phi s (proj z) ≠ 0 ∨ phi r (proj z) ≠ 0 → z ∈ U := by
    intro z hz
    rcases hz with h | h
    · have h1 : pt s r 1 (phi s (proj z)) ∈ U :=
        hUr ⟨by rw [phi_r_pt, phi_r_pt], Or.inl (by rw [phi_r_pt]; exact one_ne_zero)⟩ hp
      exact hUs ⟨by rw [phi_s_pt hsr], Or.inl (by rw [phi_s_pt hsr]; exact h)⟩ h1
    · have h1 : pt s r (phi r (proj z)) 1 ∈ U :=
        hUs ⟨by rw [phi_s_pt hsr, phi_s_pt hsr],
          Or.inl (by rw [phi_s_pt hsr]; exact one_ne_zero)⟩ hp
      exact hUr ⟨by rw [phi_r_pt], Or.inl (by rw [phi_r_pt]; exact h)⟩ h1
  refine eq_univ_of_forall fun z => ?_
  by_cases h : phi s (proj z) ≠ 0 ∨ phi r (proj z) ≠ 0
  · exact key z h
  · rw [not_or, not_not, not_not] at h
    have h0 := proj_eq_zero_of_phi hsr h.1 h.2
    let c : Carrier := Sum.inl (-1, -s)
    have hc : c ∈ U := by
      refine key c (Or.inr ?_)
      simp only [phi, c, proj]
      intro h'
      exact hsr (by linear_combination -h')
    refine hUs ⟨by rw [h.1]; simp [phi, c, proj], Or.inr (Or.inl ?_)⟩ hc
    rw [lev_of_proj_eq_zero h0]
    norm_num [lev, c, proj]

/-- Distinct topologies of the family are complementary. -/
theorem topS_compl {s r : ℚ} (hsr : s ≠ r) : topS s ⊓ topS r = ⊥ ∧ topS s ⊔ topS r = ⊤ :=
  ⟨topS_inf_eq_bot hsr, topS_sup_eq_top hsr⟩

/-- The base point `(-1, 0)` of the plane. -/
def basePt : Carrier := Sum.inl (-1, 0)

/-- Every `topS 0`-open set containing the base point contains all the extra points. -/
theorem inr_mem_of_basePt_mem {U : Set Carrier} (hU : IsOpen[topS 0] U) (hb : basePt ∈ U)
    (k : Set (Set (ℚ × ℚ))) : Sum.inr k ∈ U :=
  hU ⟨by simp [phi, basePt, proj], Or.inr (Or.inl (by simp [lev, basePt, proj]))⟩ hb

end TopologyByExample.OpenProblems.Solutions.TbeOp4508

end

end _Consolidated_010
