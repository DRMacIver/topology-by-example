/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import Mathlib.NumberTheory.Padics.ProperSpace
import Mathlib.NumberTheory.Padics.RingHoms

/-!
# TBE-OP-2413: a least equivariant compactification of a space that is not locally compact

Let the group of integers act by translations on the space `X` of the integers with the `2`-adic
topology. The `2`-adic integers form a compactification of `X` to which the action extends. Let `Y`
be another equivariant compactification. Every nonempty closed invariant subset of `Y` meets `X`,
because a set of `2 ^ k` consecutive integers meets every residue class modulo `2 ^ k`. Applied to
the set of points of `Y` that correspond to two different `2`-adic integers in the closure of the
diagonal, this shows that this closure is the graph of a map. So the `2`-adic integers are the least
equivariant compactification, although `X` is not locally compact.

The question is a conjecture of Yu. M. Smirnov and L. Stoyanov as recorded in Chapter 66 of *Open
Problems in Topology II* (2007).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LeastExtension

private instance : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩

/-- The integers as a subspace of the `2`-adic integers. -/
private abbrev X : Type := range ((↑) : ℤ → ℤ_[2])

private noncomputable def pt (n : ℤ) : X := ⟨n, n, rfl⟩

private theorem exists_pt (x : X) : ∃ n, x = pt n := by
  obtain ⟨_, n, rfl⟩ := x
  exact ⟨n, rfl⟩

private abbrev G : Type := Multiplicative ℤ

/-- Translation on the `2`-adic integers. -/
private noncomputable def act₀ (p : G × ℤ_[2]) : ℤ_[2] := (p.1.toAdd : ℤ_[2]) + p.2

private theorem continuous_act₀ : Continuous act₀ :=
  (continuous_of_discreteTopology.comp continuous_fst).add continuous_snd

private theorem act_mem (p : G × X) : act₀ (p.1, p.2.val) ∈ range ((↑) : ℤ → ℤ_[2]) := by
  obtain ⟨g, _, n, rfl⟩ := p
  exact ⟨g.toAdd + n, by simp [act₀]⟩

/-- Translation on the integers. -/
private noncomputable def act (p : G × X) : X := ⟨_, act_mem p⟩

private theorem continuous_act : Continuous act :=
  (continuous_act₀.comp (continuous_fst.prodMk (continuous_subtypeVal.comp
    continuous_snd))).subtype_mk _

private theorem act_pt (g : G) (n : ℤ) : act (g, pt n) = pt (g.toAdd + n) :=
  Subtype.ext (by simp [act, act₀, pt])

private theorem tendsto_pow : Tendsto (fun k : ℕ ↦ ((2 ^ k : ℕ) : ℤ_[2])) atTop (𝓝 0) := by
  have : ‖(2 : ℤ_[2])‖ < 1 := by
    simpa using (PadicInt.norm_int_lt_one_iff_dvd (p := 2) 2).2 (by norm_num)
  simpa using tendsto_pow_atTop_nhds_zero_of_norm_lt_one this

private theorem denseRange_int : DenseRange ((↑) : ℤ → ℤ_[2]) :=
  PadicInt.denseRange_intCast

/-- Neighbourhoods of points contain residue classes. -/
private theorem exists_class {s : Set X} {n : ℤ} (hs : s ∈ 𝓝 (pt n)) :
    ∃ k : ℕ, ∀ m : ℤ, (2 ^ k : ℤ) ∣ m - n → pt m ∈ s := by
  obtain ⟨t, ht, hts⟩ := (mem_nhds_subtype _ _ _).1 hs
  obtain ⟨ε, hε, hεt⟩ := Metric.mem_nhds_iff.1 ht
  obtain ⟨k, hk⟩ := (Metric.tendsto_atTop.1 tendsto_pow) ε hε
  refine ⟨k, fun m hm ↦ hts (hεt ?_)⟩
  have h1 := hk k le_rfl
  rw [dist_zero_right] at h1
  rw [Metric.mem_ball, dist_eq_norm]
  obtain ⟨c, hc⟩ := hm
  have h2 : (pt m).val - (pt n).val = ((2 ^ k : ℕ) : ℤ_[2]) * (c : ℤ_[2]) := by
    change (m : ℤ_[2]) - (n : ℤ_[2]) = _
    rw [← Int.cast_sub, hc]
    push_cast
    rfl
  rw [h2, norm_mul]
  exact (mul_le_of_le_one_right (norm_nonneg _) (PadicInt.norm_le_one _)).trans_lt h1

private theorem not_locallyCompact : ¬ LocallyCompactSpace X := by
  intro h
  have : Countable X := (countable_range _).to_subtype
  have : Nonempty X := ⟨pt 0⟩
  obtain ⟨x, hx⟩ := nonempty_interior_of_iUnion_of_closed (f := fun x : X ↦ {x})
    (fun x ↦ isClosed_singleton) (iUnion_of_singleton X)
  obtain ⟨y, hy⟩ := hx
  obtain ⟨n, rfl⟩ := exists_pt y
  obtain ⟨k, hk⟩ := exists_class (mem_interior_iff_mem_nhds.1 hy)
  have h1 : pt n = x := mem_singleton_iff.1 (hk n (by simp))
  have h2 : pt (n + 2 ^ k) = x := mem_singleton_iff.1 (hk (n + 2 ^ k) (by simp))
  have h3 : ((n : ℤ) : ℤ_[2]) = ((n + 2 ^ k : ℤ) : ℤ_[2]) :=
    congrArg Subtype.val (h1.trans h2.symm)
  have h4 : n = n + 2 ^ k := by exact_mod_cast h3
  have : (0 : ℤ) < 2 ^ k := by positivity
  omega

section Extension

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {i : X → Y}
  {a : G × Y → Y}

/-- A nonempty closed invariant set meets the integers. -/
private theorem exists_mem (hi : IsEmbedding i) (hd : DenseRange i) (ha : Continuous a)
    (hia : ∀ g x, a (g, i x) = i (act (g, x))) {C : Set Y} (hC : IsClosed C) (hne : C.Nonempty)
    (hinv : ∀ g, ∀ y ∈ C, a (g, y) ∈ C) : ∃ x, i x ∈ C := by
  by_contra! hx
  obtain ⟨U, hU, hUC⟩ : ∃ U ∈ 𝓝 (i (pt 0)), closure U ⊆ Cᶜ := by
    obtain ⟨U, hU, hUc, h⟩ := exists_mem_nhds_isClosed_subset (hC.isOpen_compl.mem_nhds (hx (pt 0)))
    exact ⟨U, hU, by rwa [hUc.closure_eq]⟩
  obtain ⟨k, hk⟩ := exists_class (hi.continuous.continuousAt.preimage_mem_nhds hU)
  let W : Set Y := ⋂ n ∈ Finset.range (2 ^ k),
    (fun y ↦ a (Multiplicative.ofAdd (n : ℤ), y)) ⁻¹' (closure U)ᶜ
  have hW : IsOpen W := isOpen_biInter_finset fun n _ ↦
    isClosed_closure.isOpen_compl.preimage (ha.comp (continuous_const.prodMk continuous_id))
  obtain ⟨y, hy⟩ := hne
  have hyW : y ∈ W := mem_iInter₂.2 fun n _ h ↦ hUC h (hinv _ y hy)
  obtain ⟨_, hmW, x, rfl⟩ := hd.inter_open_nonempty W hW ⟨y, hyW⟩
  obtain ⟨m, rfl⟩ := exists_pt x
  have hpos : (0 : ℤ) < 2 ^ k := by positivity
  let r : ℤ := (-m) % 2 ^ k
  have hr0 : 0 ≤ r := Int.emod_nonneg _ hpos.ne'
  have hr1 : r < 2 ^ k := Int.emod_lt_of_pos _ hpos
  have hr2 : (2 ^ k : ℤ) ∣ r + m - 0 := by
    rw [sub_zero]
    have := Int.emod_add_mul_ediv (-m) (2 ^ k)
    exact ⟨-(-m / 2 ^ k), by linarith⟩
  have h1 := mem_iInter₂.1 hmW r.toNat (Finset.mem_range.2 (by
    have : (r.toNat : ℤ) < ((2 ^ k : ℕ) : ℤ) := by
      rw [Int.toNat_of_nonneg hr0]
      exact_mod_cast hr1
    exact_mod_cast this))
  refine h1 (subset_closure ?_)
  change a (Multiplicative.ofAdd ((r.toNat : ℕ) : ℤ), i (pt m)) ∈ U
  rw [Int.toNat_of_nonneg hr0, hia, act_pt]
  exact hk _ hr2

variable (i) in
/-- The closure of the diagonal. -/
private noncomputable def Z : Set (Y × ℤ_[2]) := closure (range fun x : X ↦ (i x, x.val))

omit [CompactSpace Y] [T2Space Y] in
private theorem mem_Z_pt (hi : IsEmbedding i) {x : X} {b : ℤ_[2]} (h : (i x, b) ∈ Z i) :
    b = x.val := by
  by_contra hne
  obtain ⟨A, B, hA, hB, hbA, hxB, hAB⟩ := t2_separation hne
  obtain ⟨T, hT, hTB⟩ := hi.isInducing.isOpen_iff.1 (hB.preimage continuous_subtypeVal)
  have hxT : i x ∈ T := by
    have : x ∈ i ⁻¹' T := by rw [hTB]; exact hxB
    exact this
  obtain ⟨_, ⟨h1, h2⟩, z, rfl⟩ := mem_closure_iff.1 h (T ×ˢ A) (hT.prod hA) ⟨hxT, hbA⟩
  have h3 : z ∈ i ⁻¹' T := h1
  rw [hTB] at h3
  exact disjoint_left.1 hAB h2 h3

omit [CompactSpace Y] [T2Space Y] in
private theorem Z_invariant (ha : Continuous a) (hia : ∀ g x, a (g, i x) = i (act (g, x))) (g : G)
    {y : Y} {b : ℤ_[2]} (h : (y, b) ∈ Z i) : (a (g, y), act₀ (g, b)) ∈ Z i := by
  have hc : Continuous fun p : Y × ℤ_[2] ↦ (a (g, p.1), act₀ (g, p.2)) :=
    (ha.comp (continuous_const.prodMk continuous_fst)).prodMk
      (continuous_act₀.comp (continuous_const.prodMk continuous_snd))
  refine map_mem_closure (f := fun p : Y × ℤ_[2] ↦ (a (g, p.1), act₀ (g, p.2))) hc h ?_
  rintro _ ⟨x, rfl⟩
  exact ⟨act (g, x), Prod.ext (hia g x).symm rfl⟩

private theorem exists_Z (hd : DenseRange i) (y : Y) : ∃ b, (y, b) ∈ Z i := by
  have hc : IsClosed (Prod.fst '' Z i) :=
    ((isClosed_closure.isCompact).image continuous_fst).isClosed
  have : y ∈ Prod.fst '' Z i := by
    have h1 : closure (range i) ⊆ Prod.fst '' Z i := hc.closure_subset_iff.2 (by
      rintro _ ⟨x, rfl⟩
      exact ⟨(i x, x.val), subset_closure ⟨x, rfl⟩, rfl⟩)
    exact h1 (hd y)
  obtain ⟨⟨_, b⟩, hb, rfl⟩ := this
  exact ⟨b, hb⟩

private theorem unique_Z (hi : IsEmbedding i) (hd : DenseRange i) (ha : Continuous a)
    (hia : ∀ g x, a (g, i x) = i (act (g, x))) {y : Y} {b c : ℤ_[2]} (hb : (y, b) ∈ Z i)
    (hc : (y, c) ∈ Z i) : b = c := by
  by_contra hne
  have hε : 0 < dist b c := dist_pos.2 hne
  let T : Set (Y × ℤ_[2] × ℤ_[2]) :=
    {p | (p.1, p.2.1) ∈ Z i ∧ (p.1, p.2.2) ∈ Z i ∧ dist b c ≤ dist p.2.1 p.2.2}
  have hT : IsClosed T := by
    have c1 : Continuous fun p : Y × ℤ_[2] × ℤ_[2] ↦ (p.1, p.2.1) :=
      continuous_fst.prodMk (continuous_fst.comp continuous_snd)
    have c2 : Continuous fun p : Y × ℤ_[2] × ℤ_[2] ↦ (p.1, p.2.2) :=
      continuous_fst.prodMk (continuous_snd.comp continuous_snd)
    have c3 : Continuous fun p : Y × ℤ_[2] × ℤ_[2] ↦ dist p.2.1 p.2.2 :=
      (continuous_fst.comp continuous_snd).dist (continuous_snd.comp continuous_snd)
    have hZ : IsClosed (Z i) := isClosed_closure
    exact (hZ.preimage c1).inter ((hZ.preimage c2).inter (isClosed_le continuous_const c3))
  have hC : IsClosed (Prod.fst '' T) := (hT.isCompact.image continuous_fst).isClosed
  obtain ⟨x, ⟨x', b', c'⟩, ⟨h1, h2, h3⟩, h4⟩ := exists_mem hi hd ha hia hC
    ⟨y, (y, b, c), ⟨hb, hc, le_rfl⟩, rfl⟩ (by
      rintro g _ ⟨⟨z, b', c'⟩, ⟨h1, h2, h3⟩, rfl⟩
      refine ⟨(a (g, z), act₀ (g, b'), act₀ (g, c')), ⟨Z_invariant ha hia g h1,
        Z_invariant ha hia g h2, ?_⟩, rfl⟩
      change dist b c ≤ dist (_ + b') (_ + c')
      rwa [dist_add_left])
  change x' = i x at h4
  subst h4
  rw [mem_Z_pt hi h1, mem_Z_pt hi h2, dist_self] at h3
  exact absurd hε (not_lt.2 h3)

end Extension

/-- **TBE-OP-2413** is refuted: the integers with the `2`-adic topology and the action of the
discrete group of integers by translations have a least equivariant compactification, but they are
not locally compact. -/
public theorem op2413 :
    ¬ Opit2Ch57To70.MoscowSmirnovStoyanovLocallyCompactGroupLatticeExtension := by
  intro h
  refine not_locallyCompact (h G X inferInstance inferInstance inferInstance inferInstance act
    continuous_act (fun x ↦ Subtype.ext (by simp [act, act₀])) (fun g k x ↦ Subtype.ext (by
      simp [act, act₀, add_assoc])) ⟨ℤ_[2], inferInstance, Subtype.val, act₀, inferInstance,
      inferInstance, IsEmbedding.subtypeVal, ?_, continuous_act₀, fun y ↦ by simp [act₀],
      fun g k y ↦ by simp [act₀, add_assoc], fun g x ↦ rfl, ?_⟩)
  · rw [Subtype.range_val]
    exact denseRange_int
  · intro Y _ i a _ _ hi hd ha _ _ hia
    have hd' : DenseRange i := hd
    choose φ hφ using exists_Z hd'
    have huniq {y : Y} {b : ℤ_[2]} (hb : (y, b) ∈ Z i) : φ y = b :=
      unique_Z hi hd' ha hia (hφ y) hb
    refine ⟨φ, ?_, fun x ↦ huniq (subset_closure ⟨x, rfl⟩), fun g y ↦
      huniq (Z_invariant ha hia g (hφ y))⟩
    refine continuous_of_isClosed_graph ?_
    have : φ.graph = Z i := by
      ext ⟨y, b⟩
      constructor
      · rintro h
        have h' : φ y = b := h
        rw [← h']
        exact hφ y
      · exact fun h ↦ huniq h
    rw [this]
    exact isClosed_closure

end TopologyByExample.OpenProblems.Resolved.LeastExtension
