/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Hyperreal
public import Mathlib.SetTheory.Cardinal.SchroederBernstein
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# Raĭkov completeness is not a topological invariant of Hausdorff groups

This file answers Open Problem 3.6.3 of Arhangel'skii and Tkachenko, *Topological Groups and
Related Structures* (2008), in the negative, in the form recorded in the catalogue as TBE-OP-0160
(the printed text of the problem was not consulted): there are homeomorphic Hausdorff topological
groups `G` and `K` with `G` Raĭkov-complete and `K` not.

Let `P` be the set of positive hyperreals. It is a linear order without largest element in which
every countable subset is bounded above, and translations of the hyperreal field identify every
final segment `(a, ∞)` with `P`. On finitely supported functions `P → M` we use the *tail topology*,
in which the basic neighbourhoods of `x` are the sets of functions agreeing with `x` below `β`.

* `G` is the group of finitely supported functions `P → ℝ*`. A coherent family of restrictions to
  initial segments has finite support because countable subsets of `P` are bounded, so `G` is closed
  in every Hausdorff group containing it (`tail_isClosed_range`).
* `K` is the subgroup of finitely supported `P → ZMod 2` with an even number of nonzero values. It
  is not closed in the Hausdorff group of all finitely supported `P → ZMod 2` (its closure contains
  functions of odd parity), hence not Raĭkov-complete (`evenSubgroup_not_raikov`).
* Both spaces are coded by finite lists of pairs of positive hyperreals: a list of gaps and
  labels for `G`, and a list of consecutive gaps for `K`. A neighbourhood of a point corresponds on
  both sides to the lists extending its code by an entry whose first gap is large, so the two
  codings compose to a homeomorphism (`homeo`).

The problem is Open Problem 3.6.3 of A. V. Arhangel'skii and M. G. Tkachenko (2008, Section 3.6,
p. 193). The completeness argument is the usual description of the completion of a group whose
topology is given by a long chain of subgroups. We did not locate a published resolution of the
problem and make no claim of novelty for the example.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0160

open Set Filter Function Topology
open TopologyByExample.OpenProblems
open scoped Hyperreal

section TailTopology

variable {ι M : Type*} [LinearOrder ι] [Nonempty ι] [AddCommGroup M]

/-- The tail topology on finitely supported functions: a set is open when with each point `x` it
contains all functions agreeing with `x` below some index `β`. -/
@[reducible] def tailTopology (ι M : Type*) [LinearOrder ι] [Nonempty ι] [AddCommGroup M] :
    TopologicalSpace (ι →₀ M) where
  IsOpen s := ∀ x ∈ s, ∃ β : ι, ∀ y : ι →₀ M, (∀ a < β, y a = x a) → y ∈ s
  isOpen_univ := fun _ _ => ⟨Classical.arbitrary ι, fun _ _ => trivial⟩
  isOpen_inter := by
    intro s t hs ht x hx
    obtain ⟨β, hβ⟩ := hs x hx.1
    obtain ⟨β', hβ'⟩ := ht x hx.2
    exact ⟨max β β', fun y hy => ⟨hβ y fun a ha => hy a (lt_max_of_lt_left ha),
      hβ' y fun a ha => hy a (lt_max_of_lt_right ha)⟩⟩
  isOpen_sUnion := by
    intro S hS x hx
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨β, hβ⟩ := hS s hs x hxs
    exact ⟨β, fun y hy => ⟨s, hs, hβ y hy⟩⟩

attribute [local instance] tailTopology

/-- Basic neighbourhoods of `x` in the tail topology: the functions agreeing with `x` below `β`. -/
theorem tail_nhds_basis (x : ι →₀ M) :
    (𝓝 x).HasBasis (fun _ : ι => True) fun β => {y | ∀ a < β, y a = x a} := by
  refine ⟨fun s => ⟨fun hs => ?_, fun ⟨β, _, hβ⟩ => ?_⟩⟩
  · obtain ⟨t, hts, ht, hxt⟩ := mem_nhds_iff.1 hs
    obtain ⟨β, hβ⟩ := ht x hxt
    exact ⟨β, trivial, fun y hy => hts (hβ y hy)⟩
  · exact mem_nhds_iff.2 ⟨_, hβ, fun y hy => ⟨β, fun z hz a ha => (hz a ha).trans (hy a ha)⟩,
      fun _ _ => rfl⟩

/-- The tail topology is a group topology. -/
theorem tail_isTopologicalAddGroup : IsTopologicalAddGroup (ι →₀ M) where
  continuous_add := by
    refine continuous_iff_continuousAt.2 fun p => ?_
    rw [ContinuousAt, nhds_prod_eq]
    refine (((tail_nhds_basis p.1).prod (tail_nhds_basis p.2)).tendsto_iff
      (tail_nhds_basis (p.1 + p.2))).2 fun β _ => ⟨(β, β), ⟨trivial, trivial⟩, fun q hq a ha => ?_⟩
    change (q.1 + q.2) a = (p.1 + p.2) a
    rw [Finsupp.add_apply, Finsupp.add_apply, hq.1 a ha, hq.2 a ha]
  continuous_neg := by
    refine continuous_iff_continuousAt.2 fun x => ?_
    refine ((tail_nhds_basis x).tendsto_iff (tail_nhds_basis (-x))).2
      fun β _ => ⟨β, trivial, fun y hy a ha => ?_⟩
    change (-y) a = (-x) a
    rw [Finsupp.neg_apply, Finsupp.neg_apply, hy a ha]

/-- The tail topology is `T₁` when the index order has no largest element. -/
theorem tail_t1Space [NoMaxOrder ι] : T1Space (ι →₀ M) := by
  refine ⟨fun x => isOpen_compl_iff.1 fun y hy => ?_⟩
  obtain ⟨a, ha⟩ := DFunLike.ne_iff.1 (show y ≠ x from hy)
  obtain ⟨β, hβ⟩ := exists_gt a
  exact ⟨β, fun z hz hzx => ha (by rw [← hz a hβ, Set.mem_singleton_iff.1 hzx])⟩

attribute [local instance] tail_isTopologicalAddGroup tail_t1Space

/-- If every countable set of indices is bounded above, then the group of finitely supported
functions with the tail topology is closed in every Hausdorff topological group into which it
embeds homomorphically. -/
theorem tail_isClosed_range [NoMaxOrder ι] (hbd : ∀ f : ℕ → ι, ∃ b, ∀ n, f n < b)
    {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
    (φ : Multiplicative (ι →₀ M) →* H) (hφ : IsEmbedding φ) : IsClosed (range φ) := by
  let ψ : (ι →₀ M) → H := fun g => φ (Multiplicative.ofAdd g)
  have hψsub : ∀ g g', ψ (g - g') = ψ g / ψ g' := fun g g' => by
    simp only [ψ, ofAdd_sub, map_div]
  have hψadd : ∀ g g', ψ (g + g') = ψ g * ψ g' := fun g g' => by
    simp only [ψ, ofAdd_add, map_mul]
  have hψ : IsEmbedding ψ := hφ
  have hψ0 : ψ 0 = 1 := map_one φ
  refine isClosed_of_closure_subset fun z hz => ?_
  have hz' : ∀ N ∈ 𝓝 z, ∃ g, ψ g ∈ N := fun N hN => by
    obtain ⟨_, hy, ⟨g, rfl⟩⟩ := mem_closure_iff_nhds.1 hz N hN
    exact ⟨Multiplicative.toAdd g, hy⟩
  have hA : ∀ β : ι, ∃ N ∈ 𝓝 z, ∀ g g', ψ g ∈ N → ψ g' ∈ N → ∀ a < β, g a = g' a := by
    intro β
    have hU : {y : ι →₀ M | ∀ a < β, y a = (0 : ι →₀ M) a} ∈ 𝓝 (0 : ι →₀ M) :=
      (tail_nhds_basis 0).mem_of_mem trivial
    rw [hψ.nhds_eq_comap, hψ0] at hU
    obtain ⟨W, hW, hWU⟩ := hU
    have hdiv : Tendsto (fun p : H × H => p.1 / p.2) (𝓝 z ×ˢ 𝓝 z) (𝓝 1) := by
      have h := (tendsto_fst (f := 𝓝 z) (g := 𝓝 z)).div' tendsto_snd
      rwa [div_self'] at h
    obtain ⟨N, hN, hNW⟩ := mem_prod_self_iff.1 (hdiv hW)
    refine ⟨N, hN, fun g g' hg hg' a ha => ?_⟩
    have h1 : ψ (g - g') ∈ W := by
      rw [hψsub]
      exact hNW (mk_mem_prod hg hg')
    have h2 := hWU h1 a ha
    simpa [sub_eq_zero] using h2
  choose N hN hNag using hA
  choose g hg using fun β => hz' (N β) (hN β)
  choose b hb using fun a : ι => exists_gt a
  let c : ι → M := fun a => g (b a) a
  have hc : ∀ β, ∀ a < β, g β a = c a := by
    intro β a ha
    obtain ⟨g', hg'⟩ := hz' (N β ∩ N (b a)) (inter_mem (hN β) (hN (b a)))
    change g β a = g (b a) a
    rw [hNag β (g β) g' (hg β) hg'.1 a ha, hNag (b a) (g (b a)) g' (hg (b a)) hg'.2 a (hb a)]
  have hfin : (Function.support c).Finite := by
    by_contra hinf
    obtain ⟨β, hβ⟩ := hbd fun n => ((Set.Infinite.natEmbedding _ hinf) n : ι)
    have hsub : range (fun n => ((Set.Infinite.natEmbedding _ hinf) n : ι)) ⊆ (g β).support := by
      rintro _ ⟨n, rfl⟩
      rw [Finset.mem_coe, Finsupp.mem_support_iff, hc β _ (hβ n)]
      exact ((Set.Infinite.natEmbedding _ hinf) n).property
    exact (infinite_range_of_injective
      (Subtype.val_injective.comp (Set.Infinite.natEmbedding _ hinf).injective))
      ((g β).support.finite_toSet.subset hsub)
  let c' : ι →₀ M := Finsupp.ofSupportFinite c hfin
  have hc' : ∀ a, c' a = c a := fun a => rfl
  refine ⟨Multiplicative.ofAdd c', ?_⟩
  change ψ c' = z
  by_contra hne
  have hopen : {ψ c'}ᶜ ∈ 𝓝 z := isOpen_compl_singleton.mem_nhds (Ne.symm hne)
  have hmul : Tendsto (fun p : H × H => p.1 * p.2) (𝓝 1 ×ˢ 𝓝 z) (𝓝 z) := by
    have := (continuous_mul : Continuous fun p : H × H => p.1 * p.2).tendsto (1, z)
    simpa [nhds_prod_eq] using this
  obtain ⟨N₁, hN₁, N₂, hN₂, hsub⟩ := mem_prod_iff.1 (hmul hopen)
  have hpre : ψ ⁻¹' N₁ ∈ 𝓝 (0 : ι →₀ M) :=
    hψ.continuous.continuousAt.preimage_mem_nhds (by rwa [hψ0])
  obtain ⟨β, -, hβ⟩ := (tail_nhds_basis 0).mem_iff.1 hpre
  obtain ⟨g', hg'⟩ := hz' (N₂ ∩ N β) (inter_mem hN₂ (hN β))
  have h1 : ψ (c' - g') ∈ N₁ := hβ fun a ha => by
    rw [Finsupp.sub_apply, hc', ← hc β a ha, hNag β (g β) g' (hg β) hg'.2 a ha, sub_self]
    rfl
  have h2 : ψ (c' - g') * ψ g' ∈ {ψ c'}ᶜ := mem_preimage.1 (hsub (mk_mem_prod h1 hg'.1))
  rw [← hψadd, sub_add_cancel] at h2
  exact h2 rfl

/-- The sum of the values of a finitely supported `ZMod 2`-valued function. -/
def paritySum (ι : Type*) : (ι →₀ ZMod 2) →+ ZMod 2 :=
  Finsupp.liftAddHom fun _ => AddMonoidHom.id (ZMod 2)

omit [LinearOrder ι] [Nonempty ι] in
/-- The parity sum of a single value is that value. -/
theorem paritySum_single (a : ι) (d : ZMod 2) : paritySum ι (Finsupp.single a d) = d := by
  simp [paritySum]

/-- The subgroup of finitely supported `ZMod 2`-valued functions with an even number of nonzero
values, as a multiplicative group. -/
def evenSubgroup (ι : Type*) : Subgroup (Multiplicative (ι →₀ ZMod 2)) :=
  AddSubgroup.toSubgroup (paritySum ι).ker

/-- The even subgroup is not closed in the Hausdorff group of all finitely supported functions, so
it is not Raĭkov-complete. -/
theorem evenSubgroup_not_raikov {ι : Type} [LinearOrder ι] [Nonempty ι] [NoMaxOrder ι] :
    ¬ IsRaikovCompleteGroup (evenSubgroup ι) := by
  rintro ⟨-, -, h⟩
  have hT2 : T2Space (ι →₀ ZMod 2) := inferInstance
  have hcl := h (Multiplicative (ι →₀ ZMod 2)) (evenSubgroup ι).subtype inferInstance hT2
    IsEmbedding.subtypeVal
  rw [Subgroup.coe_subtype, Subtype.range_coe] at hcl
  have hcl' : IsClosed {x : ι →₀ ZMod 2 | paritySum ι x = 0} := hcl
  let a₀ : ι := Classical.arbitrary ι
  have hmem : Finsupp.single a₀ (1 : ZMod 2) ∈ closure {x : ι →₀ ZMod 2 | paritySum ι x = 0} := by
    refine (mem_closure_iff_nhds_basis (tail_nhds_basis _)).2 fun β _ => ?_
    obtain ⟨b, hb⟩ := exists_gt β
    refine ⟨Finsupp.single a₀ 1 + Finsupp.single b 1, ?_, fun a ha => ?_⟩
    · change paritySum ι _ = 0
      rw [map_add, paritySum_single, paritySum_single]
      decide
    · rw [Finsupp.add_apply, Finsupp.single_eq_of_ne' (ha.trans hb).ne', add_zero]
  have h0 : paritySum ι (Finsupp.single a₀ (1 : ZMod 2)) = 0 := hcl'.closure_subset hmem
  rw [paritySum_single] at h0
  exact one_ne_zero h0

end TailTopology

/-! ### The index order -/

/-- The positive hyperreals. -/
abbrev Pos : Type := {a : ℝ* // 0 < a}

local instance : Nonempty Pos := ⟨⟨1, one_pos⟩⟩

local instance : NoMaxOrder Pos :=
  ⟨fun a => ⟨⟨a.val + 1, by linarith [a.property]⟩, show a.val < a.val + 1 by linarith⟩⟩

/-- Every sequence of hyperreals is bounded above. -/
theorem hyperreal_exists_gt (f : ℕ → ℝ*) : ∃ b, ∀ n, f n < b := by
  choose g hg using fun n => Hyperreal.ofSeq_surjective (f n)
  refine ⟨Hyperreal.ofSeq fun k => ∑ i ∈ Finset.range (k + 1), |g i k| + 1, fun n => ?_⟩
  rw [← hg n, Hyperreal.ofSeq_lt_ofSeq]
  refine ((eventually_ge_atTop n).filter_mono Nat.hyperfilter_le_atTop).mono fun k hk => ?_
  calc g n k ≤ |g n k| := le_abs_self _
    _ ≤ ∑ i ∈ Finset.range (k + 1), |g i k| :=
      Finset.single_le_sum (f := fun i => |g i k|) (fun i _ => abs_nonneg _)
        (Finset.mem_range.2 (by omega))
    _ < _ := lt_add_one _

/-- Every sequence of positive hyperreals is bounded above. -/
theorem pos_exists_gt (f : ℕ → Pos) : ∃ b, ∀ n, f n < b := by
  obtain ⟨b, hb⟩ := hyperreal_exists_gt fun n => (f n).val
  exact ⟨⟨|b| + 1, by positivity⟩, fun n => show (f n).val < |b| + 1 by
    linarith [hb n, le_abs_self b]⟩

/-- A bijection from the positive hyperreals onto the nonzero hyperreals. -/
theorem exists_label : ∃ e : Pos → ℝ*, Injective e ∧ (∀ t, e t ≠ 0) ∧
    ∀ d : ℝ*, d ≠ 0 → ∃ t, e t = d := by
  let f0 : ℝ* → ℝ* := fun d => if 0 < d then d + 1 else (1 - d)⁻¹
  have hf0 : ∀ d, 0 < f0 d := fun d => by
    simp only [f0]
    split_ifs with h
    · linarith
    · exact inv_pos.2 (by linarith [not_lt.1 h])
  have hf0inj : Injective f0 := by
    intro d d' h
    simp only [f0] at h
    split_ifs at h with h1 h2 h2
    · linarith
    · have := inv_le_one_of_one_le₀ (show (1 : ℝ*) ≤ 1 - d' by linarith [not_lt.1 h2])
      linarith
    · have := inv_le_one_of_one_le₀ (show (1 : ℝ*) ≤ 1 - d by linarith [not_lt.1 h1])
      linarith
    · have := inv_injective h
      linarith
  let f : {d : ℝ* // d ≠ 0} → Pos := fun d => ⟨f0 d.val, hf0 d.val⟩
  have hf : Injective f := fun d d' h => Subtype.ext (hf0inj (Subtype.ext_iff.1 h))
  let g : Pos → {d : ℝ* // d ≠ 0} := fun a => ⟨a.val, a.property.ne'⟩
  have hg : Injective g := fun a b h =>
    Subtype.ext (show a.val = b.val from congrArg (fun x : {d : ℝ* // d ≠ 0} => x.val) h)
  obtain ⟨σ, hσ⟩ := Function.Embedding.schroeder_bernstein hg hf
  refine ⟨fun t => (σ t).val, fun a b h => hσ.1 (Subtype.ext h), fun t => (σ t).property,
    fun d hd => ?_⟩
  obtain ⟨t, ht⟩ := hσ.2 ⟨d, hd⟩
  exact ⟨t, congrArg Subtype.val ht⟩

/-! ### Coding finitely supported functions by lists of gaps -/

section Coding

variable {T D : Type} [AddCommGroup D] (e : T → D)

/-- The decoder: starting from the offset `o`, each entry `(ρ, t)` of the list places the value
`e t` at the position `ρ` beyond the previous position. -/
def dec : ℝ* → List (Pos × T) → (ℝ* →₀ D)
  | _, [] => 0
  | o, p :: t => Finsupp.single (o + p.1) (e p.2) + dec (o + p.1) t

/-- The total length of the gaps of a list. -/
def len : List (Pos × T) → ℝ*
  | [] => 0
  | p :: t => p.1 + len t

/-- `u` is empty or its first gap is at least `b`. -/
def Ext (b : ℝ*) (u : List (Pos × T)) : Prop := ∀ p t, u = p :: t → b ≤ (p.1 : ℝ*)

/-- The total length of the gaps is nonnegative. -/
theorem len_nonneg : ∀ s : List (Pos × T), 0 ≤ len s
  | [] => le_rfl
  | p :: t => add_nonneg p.1.property.le (len_nonneg t)

/-- The decoded function vanishes at and below the offset. -/
theorem dec_apply_of_le : ∀ (s : List (Pos × T)) (o a : ℝ*), a ≤ o → dec e o s a = 0
  | [], _, _, _ => rfl
  | p :: t, o, a, h => by
    have h1 : a < o + p.1 := lt_of_le_of_lt h (lt_add_of_pos_right o p.1.property)
    rw [dec, Finsupp.add_apply, Finsupp.single_eq_of_ne' h1.ne',
      dec_apply_of_le t _ _ h1.le, add_zero]

/-- The decoded function vanishes below its first position. -/
theorem dec_cons_apply_of_lt (p : Pos × T) (t : List (Pos × T)) (o a : ℝ*) (h : a < o + p.1) :
    dec e o (p :: t) a = 0 := by
  rw [dec, Finsupp.add_apply, Finsupp.single_eq_of_ne' h.ne',
    dec_apply_of_le e t _ _ h.le, add_zero]

/-- The value of the decoded function at its first position is the first label. -/
theorem dec_cons_apply_self (p : Pos × T) (t : List (Pos × T)) (o : ℝ*) :
    dec e o (p :: t) (o + p.1) = e p.2 := by
  rw [dec, Finsupp.add_apply, Finsupp.single_eq_same, dec_apply_of_le e t _ _ le_rfl, add_zero]

/-- Decoding a concatenation: the second list is decoded beyond the first. -/
theorem dec_append : ∀ (s u : List (Pos × T)) (o : ℝ*),
    dec e o (s ++ u) = dec e o s + dec e (o + len s) u
  | [], u, o => by simp [dec, len]
  | p :: t, u, o => by
    simp only [List.cons_append, dec, len, dec_append t u, add_assoc]

/-- Appending a list whose first gap is at least `b` does not change the values below
`o + len s + b`. -/
theorem dec_append_apply (s u : List (Pos × T)) (o b a : ℝ*) (hu : Ext b u)
    (ha : a < o + len s + b) : dec e o (s ++ u) a = dec e o s a := by
  rw [dec_append, Finsupp.add_apply]
  cases u with
  | nil => simp [dec]
  | cons p t =>
    rw [dec_cons_apply_of_lt e p t _ _ (by linarith [hu p t rfl]), add_zero]

/-- If `dec e o s'` agrees with `dec e o s` below `β`, where `β` lies beyond the support of
`dec e o s`, then `s'` extends `s` by a list whose first gap reaches `β`. -/
theorem exists_append_of_agree (he0 : ∀ t, e t ≠ 0) (hinj : Injective e) :
    ∀ (s s' : List (Pos × T)) (o β : ℝ*), o + len s < β →
      (∀ a < β, dec e o s' a = dec e o s a) → ∃ u, s' = s ++ u ∧ Ext (β - (o + len s)) u
  | [], s', o, β, _, h => by
    refine ⟨s', rfl, fun p t hpt => ?_⟩
    subst hpt
    by_contra hlt
    have hlt' : o + p.1 < β := by
      simp only [len] at hlt
      linarith [not_le.1 hlt]
    have h1 := h _ hlt'
    rw [dec_cons_apply_self] at h1
    exact he0 _ h1
  | q :: s₁, [], o, β, hβ, h => by
    exfalso
    have hq : o + q.1 < β := by
      simp only [len] at hβ
      linarith [len_nonneg s₁]
    have h1 := h _ hq
    rw [dec_cons_apply_self] at h1
    exact he0 _ h1.symm
  | q :: s₁, p :: t, o, β, hβ, h => by
    have hq : o + q.1 < β := by
      simp only [len] at hβ
      linarith [len_nonneg s₁]
    have hpq : (p.1 : ℝ*) = q.1 := by
      rcases lt_trichotomy (p.1 : ℝ*) q.1 with hlt | heq | hgt
      · exfalso
        have h1 := h (o + p.1) (by linarith)
        rw [dec_cons_apply_self, dec_cons_apply_of_lt e q s₁ o (o + p.1) (by linarith)] at h1
        exact he0 _ h1
      · exact heq
      · exfalso
        have h1 := h (o + q.1) hq
        rw [dec_cons_apply_self, dec_cons_apply_of_lt e p t o (o + q.1) (by linarith)] at h1
        exact he0 _ h1.symm
    have hp2 : p.2 = q.2 := by
      have h1 := h (o + q.1) hq
      rw [dec_cons_apply_self, ← hpq, dec_cons_apply_self] at h1
      exact hinj h1
    have hpq' : p = q := Prod.ext (Subtype.ext hpq) hp2
    subst hpq'
    obtain ⟨u, hu, hext⟩ := exists_append_of_agree he0 hinj s₁ t (o + p.1) β
      (by simp only [len] at hβ; linarith) (fun a ha => by
        have h1 := h a ha
        rw [dec, dec, Finsupp.add_apply, Finsupp.add_apply] at h1
        exact add_left_cancel h1)
    refine ⟨u, by rw [hu, List.cons_append], ?_⟩
    simpa only [len, add_assoc] using hext

/-- The decoder is injective when the labels are nonzero and distinct. -/
theorem dec_injective (he0 : ∀ t, e t ≠ 0) (hinj : Injective e) (o : ℝ*) :
    Injective (dec e o) := by
  intro s s' h
  obtain ⟨u, hu, -⟩ := exists_append_of_agree e he0 hinj s s' o (o + len s + 1) (by linarith)
    (fun a _ => by rw [h])
  obtain ⟨u', hu', -⟩ := exists_append_of_agree e he0 hinj s' s o (o + len s' + 1) (by linarith)
    (fun a _ => by rw [h])
  have h1 := congrArg List.length hu
  have h2 := congrArg List.length hu'
  rw [List.length_append] at h1 h2
  have hu0 : u = [] := List.eq_nil_of_length_eq_zero (by omega)
  rw [hu, hu0, List.append_nil]

/-- Every finitely supported function supported beyond the offset is decoded from a list. -/
theorem exists_dec_eq (hsurj : ∀ d : D, d ≠ 0 → ∃ t, e t = d) (f : ℝ* →₀ D) :
    ∀ o : ℝ*, (∀ c ∈ f.support, o < c) → ∃ s, dec e o s = f := by
  induction f using Finsupp.induction_on_min with
  | zero => exact fun o _ => ⟨[], rfl⟩
  | single_add a b f hf hb ih =>
    intro o ho
    have hfa : f a = 0 := by
      by_contra h
      exact lt_irrefl a (hf a (Finsupp.mem_support_iff.2 h))
    have hoa : o < a := ho a (by
      rw [Finsupp.mem_support_iff, Finsupp.add_apply, Finsupp.single_eq_same, hfa, add_zero]
      exact hb)
    obtain ⟨ξ, hξ⟩ := hsurj b hb
    obtain ⟨s, hs⟩ := ih a hf
    exact ⟨(⟨a - o, sub_pos.2 hoa⟩, ξ) :: s, by simp only [dec, add_sub_cancel, hξ, hs]⟩

/-- The decoder with values restricted to the positive hyperreals. -/
def decP (s : List (Pos × T)) : Pos →₀ D := (dec e 0 s).subtypeDomain fun a => 0 < a

/-- The restricted decoder agrees pointwise with the decoder. -/
theorem decP_apply (s : List (Pos × T)) (a : Pos) : decP e s a = dec e 0 s a := rfl

/-- Every finitely supported function on the positive hyperreals is decoded from a list. -/
theorem decP_surjective (hsurj : ∀ d : D, d ≠ 0 → ∃ t, e t = d) : Surjective (decP e) := by
  classical
  intro f
  obtain ⟨s, hs⟩ := exists_dec_eq e hsurj f.extendDomain 0 fun c hc =>
    Finsupp.support_extendDomain_subset f (Finset.mem_coe.2 hc)
  exact ⟨s, by rw [decP, hs, Finsupp.subtypeDomain_extendDomain]⟩

/-- The restricted decoder is injective. -/
theorem decP_injective (he0 : ∀ t, e t ≠ 0) (hinj : Injective e) : Injective (decP e) := by
  intro s s' h
  refine dec_injective e he0 hinj 0 (Finsupp.ext fun a => ?_)
  rcases le_or_gt a 0 with ha | ha
  · rw [dec_apply_of_le e s 0 a ha, dec_apply_of_le e s' 0 a ha]
  · exact DFunLike.congr_fun h (⟨a, ha⟩ : Pos)

attribute [local instance] tailTopology

/-- Extensions of a list by a list with a large first gap decode into any given neighbourhood. -/
theorem decP_ext_mem_nhds (s : List (Pos × T)) {M : Set (Pos →₀ D)} (hM : M ∈ 𝓝 (decP e s)) :
    ∃ b : ℝ*, ∀ u, Ext b u → decP e (s ++ u) ∈ M := by
  obtain ⟨β, -, hβ⟩ := (tail_nhds_basis (decP e s)).mem_iff.1 hM
  refine ⟨β.val - len s, fun u hu => hβ fun a ha => ?_⟩
  have ha' : (a : ℝ*) < β := ha
  exact dec_append_apply e s u 0 _ a hu (by linarith)

/-- Some neighbourhood of a decoded point only contains points decoded from extensions with a
large first gap. -/
theorem decP_nhds_ext (he0 : ∀ t, e t ≠ 0) (hinj : Injective e) (s : List (Pos × T)) (b : ℝ*) :
    ∃ N ∈ 𝓝 (decP e s), ∀ s', decP e s' ∈ N → ∃ u, s' = s ++ u ∧ Ext b u := by
  have hβpos : (0 : ℝ*) < len s + |b| + 1 := by linarith [len_nonneg s, abs_nonneg b]
  refine ⟨_, (tail_nhds_basis (decP e s)).mem_of_mem (i := ⟨len s + |b| + 1, hβpos⟩) trivial,
    fun s' hs' => ?_⟩
  obtain ⟨u, hu, hext⟩ := exists_append_of_agree e he0 hinj s s' 0 (len s + |b| + 1)
    (by linarith [abs_nonneg b]) (fun a ha => by
      rcases le_or_gt a 0 with ha0 | ha0
      · rw [dec_apply_of_le e s 0 a ha0, dec_apply_of_le e s' 0 a ha0]
      · exact hs' ⟨a, ha0⟩ ha)
  exact ⟨u, hu, fun p t hpt => le_trans (by linarith [le_abs_self b]) (hext p t hpt)⟩

end Coding

/-- A map between two spaces coded by lists is continuous as soon as neighbourhoods in the source
force extensions with a large first gap, and such extensions stay in neighbourhoods in the
target. -/
theorem tree_continuous {T X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (dX : List (Pos × T) → X) (dY : List (Pos × T) → Y) (f : X → Y)
    (hsurj : Surjective dX) (hf : ∀ s, f (dX s) = dY s)
    (hN : ∀ s (b : ℝ*), ∃ N ∈ 𝓝 (dX s), ∀ s', dX s' ∈ N → ∃ u, s' = s ++ u ∧ Ext b u)
    (hE : ∀ s, ∀ M ∈ 𝓝 (dY s), ∃ b : ℝ*, ∀ u, Ext b u → dY (s ++ u) ∈ M) : Continuous f := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  obtain ⟨s, rfl⟩ := hsurj x
  intro M hM
  rw [hf] at hM
  obtain ⟨b, hb⟩ := hE s M hM
  obtain ⟨N, hN', hNs⟩ := hN s b
  refine mem_map.2 (mem_of_superset hN' fun x' hx' => ?_)
  obtain ⟨s', rfl⟩ := hsurj x'
  obtain ⟨u, rfl, hu⟩ := hNs s' hx'
  change f (dX (s ++ u)) ∈ M
  rw [hf]
  exact hb u hu

/-! ### The two groups and the homeomorphism -/

section Homeo

attribute [local instance] tailTopology tail_isTopologicalAddGroup tail_t1Space

/-- The constant label used to code `ZMod 2`-valued functions. -/
def one2 : Unit → ZMod 2 := fun _ => 1

/-- The constant label is nonzero. -/
theorem one2_ne_zero (t : Unit) : one2 t ≠ 0 := one_ne_zero

/-- The constant label is injective, its domain being a singleton. -/
theorem one2_injective : Injective one2 := fun _ _ _ => rfl

/-- The constant label attains the only nonzero element of `ZMod 2`. -/
theorem one2_surjective (d : ZMod 2) (hd : d ≠ 0) : ∃ t, one2 t = d := by
  refine ⟨(), ?_⟩
  revert d
  decide

/-- Split every pair of gaps into two consecutive unlabelled entries. -/
def flat : List (Pos × Pos) → List (Pos × Unit)
  | [] => []
  | p :: t => (p.1, ()) :: (p.2, ()) :: flat t

/-- Splitting pairs commutes with concatenation. -/
theorem flat_append : ∀ s u : List (Pos × Pos), flat (s ++ u) = flat s ++ flat u
  | [], _ => rfl
  | p :: t, u => by simp only [List.cons_append, flat, flat_append t u]

/-- Splitting pairs doubles the length. -/
theorem length_flat : ∀ s : List (Pos × Pos), (flat s).length = 2 * s.length
  | [] => rfl
  | p :: t => by simp only [flat, List.length_cons, length_flat t]; omega

/-- Splitting pairs does not change the first gap. -/
theorem ext_flat {b : ℝ*} {u : List (Pos × Pos)} : Ext b (flat u) ↔ Ext b u := by
  cases u with
  | nil => exact ⟨fun _ _ _ h => (by cases h), fun _ _ _ h => (by cases h)⟩
  | cons q u =>
    refine ⟨fun h p t hpt => ?_, fun h p t hpt => ?_⟩
    · rw [← (List.cons.inj hpt).1]
      exact h (q.1, ()) ((q.2, ()) :: flat u) rfl
    · rw [← (List.cons.inj (hpt : (q.1, ()) :: (q.2, ()) :: flat u = p :: t)).1]
      exact h q u rfl

/-- If the splitting of `s'` begins with the splitting of `s`, then `s'` begins with `s`. -/
theorem flat_prefix : ∀ (s s' : List (Pos × Pos)) (v : List (Pos × Unit)),
    flat s' = flat s ++ v → ∃ u, s' = s ++ u ∧ v = flat u
  | [], s', v, h => ⟨s', rfl, h.symm⟩
  | q :: s₁, [], v, h => by simp [flat] at h
  | q :: s₁, p :: t, v, h => by
    simp only [flat, List.cons_append, List.cons.injEq, Prod.mk.injEq, and_true] at h
    obtain ⟨h1, h2, h3⟩ := h
    obtain ⟨u, rfl, rfl⟩ := flat_prefix s₁ t v h3
    exact ⟨u, by rw [show p = q from Prod.ext h1 h2, List.cons_append], rfl⟩

/-- Splitting pairs is injective. -/
theorem flat_injective : Injective flat := by
  intro s s' h
  obtain ⟨u, hu, hv⟩ := flat_prefix s s' [] (by rw [List.append_nil, h])
  cases u with
  | nil => rw [hu, List.append_nil]
  | cons p t => cases hv

/-- Every list of even length is the splitting of a list of pairs. -/
theorem exists_flat_of_even : ∀ l : List (Pos × Unit), Even l.length → ∃ s, l = flat s
  | [], _ => ⟨[], rfl⟩
  | [x], h => by simp at h
  | x :: y :: l, h => by
    obtain ⟨s, rfl⟩ := exists_flat_of_even l (by
      rw [List.length_cons, List.length_cons] at h
      obtain ⟨k, hk⟩ := h
      exact ⟨k - 1, by omega⟩)
    exact ⟨(x.1, y.1) :: s, rfl⟩

/-- Restricting a single value at a positive position. -/
theorem subtypeDomain_single_pos (a : ℝ*) (ha : 0 < a) (d : ZMod 2) :
    (Finsupp.single a d).subtypeDomain (fun a : ℝ* => 0 < a) =
      Finsupp.single (⟨a, ha⟩ : Pos) d := by
  classical
  rw [← Finsupp.extendDomain_single (⟨a, ha⟩ : Pos) d, Finsupp.subtypeDomain_extendDomain]

/-- The parity sum of a decoded function is the parity of the length of the list. -/
theorem paritySum_dec : ∀ (l : List (Pos × Unit)) (o : ℝ*), 0 ≤ o →
    paritySum Pos ((dec one2 o l).subtypeDomain fun a => 0 < a) = (l.length : ZMod 2)
  | [], _, _ => by simp [dec]
  | p :: t, o, ho => by
    have hpos : 0 < o + p.1 := add_pos_of_nonneg_of_pos ho p.1.property
    rw [dec, Finsupp.subtypeDomain_add, map_add, paritySum_dec t _ hpos.le,
      subtypeDomain_single_pos _ hpos, paritySum_single, List.length_cons, Nat.cast_succ,
      add_comm]
    rfl

/-- The parity sum of a decoded function is the parity of the length of the list. -/
theorem paritySum_decP (l : List (Pos × Unit)) :
    paritySum Pos (decP one2 l) = (l.length : ZMod 2) :=
  paritySum_dec l 0 le_rfl

/-- The coding of the even subgroup by lists of pairs of gaps. -/
def decK (s : List (Pos × Pos)) : evenSubgroup Pos :=
  ⟨Multiplicative.ofAdd (decP one2 (flat s)), show paritySum Pos (decP one2 (flat s)) = 0 by
    rw [paritySum_decP, length_flat, ZMod.natCast_eq_zero_iff_even]
    exact even_two_mul _⟩

/-- The coding of the even subgroup is injective. -/
theorem decK_injective : Injective decK := fun _ _ h =>
  flat_injective (decP_injective one2 one2_ne_zero one2_injective (congrArg Subtype.val h))

/-- The coding of the even subgroup is surjective. -/
theorem decK_surjective : Surjective decK := by
  intro y
  obtain ⟨l, hl⟩ := decP_surjective one2 one2_surjective (Multiplicative.toAdd y.val)
  have hy : paritySum Pos (Multiplicative.toAdd y.val) = 0 := y.property
  rw [← hl, paritySum_decP, ZMod.natCast_eq_zero_iff_even] at hy
  obtain ⟨s, rfl⟩ := exists_flat_of_even l hy
  exact ⟨s, Subtype.ext hl⟩

/-- Some neighbourhood of a point of the even subgroup only contains points coded by extensions
with a large first gap. -/
theorem decK_nhds_ext (s : List (Pos × Pos)) (b : ℝ*) :
    ∃ N ∈ 𝓝 (decK s), ∀ s', decK s' ∈ N → ∃ u, s' = s ++ u ∧ Ext b u := by
  obtain ⟨N, hN, hNs⟩ := decP_nhds_ext one2 one2_ne_zero one2_injective (flat s) b
  refine ⟨Subtype.val ⁻¹' N, continuous_subtypeVal.continuousAt.preimage_mem_nhds hN,
    fun s' hs' => ?_⟩
  obtain ⟨v, hv, hext⟩ := hNs (flat s') hs'
  obtain ⟨u, rfl, rfl⟩ := flat_prefix s s' v hv
  exact ⟨u, rfl, ext_flat.1 hext⟩

/-- Extensions of a code by a list with a large first gap stay in any given neighbourhood in the
even subgroup. -/
theorem decK_ext_mem_nhds (s : List (Pos × Pos)) (M : Set (evenSubgroup Pos))
    (hM : M ∈ 𝓝 (decK s)) : ∃ b : ℝ*, ∀ u, Ext b u → decK (s ++ u) ∈ M := by
  obtain ⟨N, hN, hNM⟩ := mem_nhds_subtype _ _ _ |>.1 hM
  obtain ⟨b, hb⟩ := decP_ext_mem_nhds one2 (flat s) hN
  refine ⟨b, fun u hu => hNM ?_⟩
  change decP one2 (flat (s ++ u)) ∈ N
  rw [flat_append]
  exact hb _ (ext_flat.2 hu)

/-- The complete group and the even subgroup are homeomorphic. -/
def homeo (e : Pos → ℝ*) (hinj : Injective e) (he0 : ∀ t, e t ≠ 0)
    (hsurj : ∀ d : ℝ*, d ≠ 0 → ∃ t, e t = d) : (Pos →₀ ℝ*) ≃ₜ evenSubgroup Pos where
  toEquiv := (Equiv.ofBijective (decP e)
    ⟨decP_injective e he0 hinj, decP_surjective e hsurj⟩).symm.trans
      (Equiv.ofBijective decK ⟨decK_injective, decK_surjective⟩)
  continuous_toFun := tree_continuous (decP e) decK _ (decP_surjective e hsurj)
    (fun s => congrArg decK ((Equiv.ofBijective (decP e)
      ⟨decP_injective e he0 hinj, decP_surjective e hsurj⟩).symm_apply_apply s))
    (decP_nhds_ext e he0 hinj) decK_ext_mem_nhds
  continuous_invFun := tree_continuous decK (decP e) _ decK_surjective
    (fun s => congrArg (decP e) ((Equiv.ofBijective decK
      ⟨decK_injective, decK_surjective⟩).symm_apply_apply s))
    decK_nhds_ext (fun s _ hM => decP_ext_mem_nhds e s hM)

/-- **TBE-OP-0160.** Raĭkov completeness is not preserved by homeomorphisms between Hausdorff
topological groups: the catalogue statement of Open Problem 3.6.3 of Arhangel'skii and Tkachenko
is false. -/
theorem not_at363RaikovCompletePreservedByHomeoGroups :
    ¬ ArhangelskiiTkachenkoGroups1.At363RaikovCompletePreservedByHomeoGroups := by
  intro h
  obtain ⟨e, hinj, he0, hsurj⟩ := exists_label
  have hT2 : T2Space (Pos →₀ ℝ*) := inferInstance
  have hT2' : T2Space (Pos →₀ ZMod 2) := inferInstance
  have : T2Space (Multiplicative (Pos →₀ ZMod 2)) := hT2'
  have hG : IsRaikovCompleteGroup (Multiplicative (Pos →₀ ℝ*)) :=
    ⟨inferInstance, hT2, fun H _ _ φ _ _ hφ => tail_isClosed_range pos_exists_gt φ hφ⟩
  exact evenSubgroup_not_raikov (h (Multiplicative (Pos →₀ ℝ*)) (evenSubgroup Pos) hG
    inferInstance inferInstance ⟨homeo e hinj he0 hsurj⟩)

end Homeo

end TopologyByExample.OpenProblems.Solutions.TbeOp0160
