/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Example
public import TopologyByExample.Theorems.SparseTwin022

/-!
# Marking branches while preserving continuity points

Mark aleph one branches of Cantor space so that every nonempty compact family
of sequences of branches has a member at which every marked coordinate is
locally constant. The boundary of a coordinate coincidence is nowhere dense.
Mycielski's theorem thus gives continuum many candidates, each marked value
spoiling at most one candidate per coordinate. A recursion of length continuum
reserves the required coordinates of one candidate per compact family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Cardinal Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchMarking

open BernsteinRecursion

private abbrev C := ℕ → Bool
private abbrev P := ℕ → C

private theorem mk_C : #C = 𝔠 := by simp [C]

private theorem fresh {K : Set P} (hc : IsClosed K) (hne : K.Nonempty)
    (M : Set C) (hm : #M < 𝔠) :
    ∃ p : K, ∀ n, p.val n ∈ M → ∀ᶠ q : K in 𝓝 p, q.val n = p.val n := by
  classical
  have : Nonempty K := hne.to_subtype
  by_cases hi : ∃ p : K, IsOpen ({p} : Set K)
  · obtain ⟨p, hp⟩ := hi
    refine ⟨p, fun n _ ↦ ?_⟩
    filter_upwards [hp.mem_nhds (mem_singleton p)] with q hq
    rw [mem_singleton_iff.mp hq]
  have : PerfectSpace K := perfectSpace_iff_forall_not_isolated.mpr fun x ↦ by
    by_contra hh
    rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at hh
    exact hi ⟨x, hh⟩
  have : IsCompletelyMetrizableSpace K := hc.isCompletelyMetrizableSpace
  let v (n : ℕ) (p : K) := p.val n
  have cv (n) : Continuous (v n) := (continuous_apply n).comp continuous_subtypeVal
  let E (n : ℕ) : Set (Bool → K) := {f | v n (f true) = v n (f false)}
  have cE (n) : IsClosed (E n) :=
    isClosed_eq ((cv n).comp (continuous_apply _)) ((cv n).comp (continuous_apply _))
  obtain ⟨f, _, hf⟩ := BiconnectedGroups.mycielski (fun n ↦ frontier (E n))
    (fun _ ↦ isClosed_frontier) (fun n ↦ by
      rw [IsNowhereDense, isClosed_frontier.closure_eq, interior_frontier (cE n)])
  have loc (a b : C) (n : ℕ) (hne : a ≠ b) (he : v n (f a) = v n (f b)) :
      ∀ᶠ q : K in 𝓝 (f a), v n q = v n (f a) := by
    let t : Bool → C := fun i ↦ if i then a else b
    have ht : Injective t := by
      intro i j
      cases i <;> cases j <;> simp [t, hne, hne.symm]
    have hp := hf n t ht
    rw [(cE n).frontier_eq] at hp
    have hint : f ∘ t ∈ interior (E n) := by
      by_contra h
      exact hp ⟨he, h⟩
    let g : K → Bool → K := fun x i ↦ if i then x else f b
    have cg : Continuous g := continuous_pi fun i ↦ by
      cases i
      · exact continuous_const
      · exact continuous_id
    have hmem : E n ∈ 𝓝 (g (f a)) := by
      rw [show g (f a) = f ∘ t by funext i; cases i <;> rfl]
      exact mem_interior_iff_mem_nhds.mp hint
    filter_upwards [(cg.tendsto _).eventually_mem hmem] with q hq
    exact Eq.trans (show v n q = v n (f b) from hq) he.symm
  let excluded (i : ℕ × M) : C := invFun (fun a ↦ v i.1 (f a)) i.2.val
  have hsmall : #(range excluded) < 𝔠 := by
    refine mk_range_le.trans_lt ?_
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_lt_of_lt aleph0_lt_continuum.le aleph0_lt_continuum hm
  obtain ⟨a, -, ha⟩ := exists_outside (by rw [mk_univ, mk_C] : #(univ : Set C) = 𝔠) hsmall
  refine ⟨f a, fun n hn ↦ loc a (excluded (n, ⟨_, hn⟩)) n ?_ ?_⟩
  · exact fun he ↦ ha ⟨_, he.symm⟩
  · exact (invFun_eq (f := fun a ↦ v n (f a)) ⟨a, rfl⟩).symm

private def listing : Index ≃ (ℕ → P) :=
  Classical.choice (Cardinal.eq.mp (by
    rw [cardinal_index]
    simp [P, C, continuum_power_aleph0]))

private def target (a : Index) := closure (range (listing a))

private theorem stage (a : Index) (old : ∀ b, b < a → C × P) :
    ∃ z : C × P, (∃ p : target a, z.2 = p.val ∧ ∀ b (hb : b < a) n,
      p.val n = (old b hb).1 → ∀ᶠ q : target a in 𝓝 p, q.val n = p.val n) ∧
      (∀ b (hb : b < a), z.1 ≠ (old b hb).1 ∧ z.1 ∉ range (old b hb).2) ∧
      z.1 ∉ range z.2 := by
  let M := range fun b : Iio a ↦ (old b b.property).1
  have hm : #M < 𝔠 := mk_range_le.trans_lt (cardinal_initial a)
  obtain ⟨p, hp⟩ := fresh (K := target a) isClosed_closure
    (range_nonempty _).closure M hm
  let N := range fun i : Iio a × ℕ ↦ (old i.1 i.1.property).2 i.2
  have hn : #N < 𝔠 := by
    refine mk_range_le.trans_lt ?_
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_lt_of_lt aleph0_lt_continuum.le (cardinal_initial a) aleph0_lt_continuum
  have hs : #(M ∪ N ∪ range p.val : Set C) < 𝔠 :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le
      ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le hm hn))
      (mk_range_le.trans_lt (mk_nat.trans_lt aleph0_lt_continuum)))
  obtain ⟨x, -, hx⟩ := exists_outside (by rw [mk_univ, mk_C] : #(univ : Set C) = 𝔠) hs
  refine ⟨(x, p.val), ⟨p, rfl, fun b hb n he ↦ hp n ⟨⟨b, hb⟩, he.symm⟩⟩, ?_,
    fun h ↦ hx (Or.inr h)⟩
  intro b hb
  refine ⟨fun he ↦ hx (Or.inl (Or.inl ⟨⟨b, hb⟩, he.symm⟩)), ?_⟩
  rintro ⟨n, hn'⟩
  exact hx (Or.inl (Or.inr ⟨(⟨b, hb⟩, n), hn'⟩))

private def pairs : Index → C × P :=
  wellFounded_lt.fix fun a old ↦ (stage a old).choose

private theorem spec (a : Index) :
    (∃ p : target a, (pairs a).2 = p.val ∧ ∀ b < a, ∀ n,
      p.val n = (pairs b).1 → ∀ᶠ q : target a in 𝓝 p, q.val n = p.val n) ∧
      (∀ b < a, (pairs a).1 ≠ (pairs b).1 ∧ (pairs a).1 ∉ range (pairs b).2) ∧
      (pairs a).1 ∉ range (pairs a).2 := by
  rw [pairs, WellFounded.fix_eq]
  exact (stage a (fun b _ ↦ pairs b)).choose_spec

private def marked : Index ↪ C where
  toFun i := (pairs i).1
  inj' := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact (((spec j).2.1 i h).1 he.symm).elim
    · exact h
    · exact (((spec i).2.1 j h).1 he).elim

private theorem good (a : Index) : ∃ p : target a,
    ∀ n, p.val n ∈ range marked → ∀ᶠ q : target a in 𝓝 p, q.val n = p.val n := by
  obtain ⟨p, he, hp⟩ := (spec a).1
  refine ⟨p, ?_⟩
  rintro n ⟨b, hb⟩
  rcases lt_trichotomy b a with h | rfl | h
  · exact hp b h n hb.symm
  · exact ((spec b).2.2 ⟨n, by rw [he]; exact hb.symm⟩).elim
  · exact (((spec b).2.1 a h).2 ⟨n, by rw [he]; exact hb.symm⟩).elim

/-- A family of marked branches which permits a simultaneous choice of
local constancy points for any sequence of continuous branch maps. -/
def label : (ℵ₁ : Cardinal.{0}).out ↪ (ℕ → Bool) :=
  (Classical.choice (show #(ℵ₁ : Cardinal.{0}).out ≤ #Index by
    rw [mk_out, cardinal_index]
    exact aleph_one_le_continuum)).trans marked

/-- On every nonempty compact space a countable family of maps to Cantor
space has a common point where those taking marked values are locally constant. -/
theorem exists_good {X : Type} [TopologicalSpace X] [CompactSpace X] [Nonempty X]
    (v : ℕ → X → ℕ → Bool) (hv : ∀ i, Continuous (v i)) :
    ∃ x : X, ∀ i, v i x ∈ range label → ∀ᶠ y in 𝓝 x, v i y = v i x := by
  let g : X → P := fun x i ↦ v i x
  have cg : Continuous g := continuous_pi hv
  let K := range g
  have hk : IsClosed K := (isCompact_range cg).isClosed
  have : Nonempty K := (range_nonempty g).to_subtype
  obtain ⟨s, hs⟩ := exists_dense_seq K
  obtain ⟨a, ha⟩ := listing.surjective (Subtype.val ∘ s)
  have he : target a = K := by
    rw [target, ha, range_comp, hk.isClosedEmbedding_subtypeVal.closure_image_eq,
      hs.closure_range, image_univ, Subtype.range_val]
  have hex : ∃ p : K, ∀ n, p.val n ∈ range marked → ∀ᶠ q : K in 𝓝 p, q.val n = p.val n := by
    rw [← he]
    exact good a
  obtain ⟨p, hp⟩ := hex
  obtain ⟨x, hx⟩ := p.property
  let f : X → K := fun y ↦ ⟨g y, mem_range_self _⟩
  have hf : Continuous f := cg.subtype_mk _
  have hfx : f x = p := Subtype.ext hx
  refine ⟨x, ?_⟩
  rintro i ⟨j, hj⟩
  have hi : (f x).val i ∈ range marked := ⟨_, hj⟩
  rw [← hfx] at hp
  exact (hf.tendsto x).eventually (hp i hi)

end TopologyByExample.BranchMarking
