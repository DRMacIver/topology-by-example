/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ENat.Lattice
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# The compact space of finite and infinite binary words

A finite word is coded by the infinite word obtained by adding zeros, together with its length.
With the topology of the product of the Cantor space and `ℕ∞`, the set of all words is a compact
Hausdorff space in which the finite words are isolated and dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The finite and infinite binary words: an infinite word with a length after which it is zero. -/
def PrefixTree := {p : (ℕ → Bool) × ℕ∞ // ∀ i : ℕ, p.2 ≤ i → p.1 i = false}

namespace PrefixTree

instance : TopologicalSpace PrefixTree := instTopologicalSpaceSubtype

/-- The first `k` letters of an infinite word. -/
def pt (e : ℕ → Bool) (k : ℕ∞) : PrefixTree :=
  ⟨(fun i ↦ e i && decide ((i : ℕ∞) < k), k), fun i hi ↦ by simp [not_lt.mpr hi]⟩

/-- An infinite word as a point of the space. -/
def branch (e : ℕ → Bool) : PrefixTree := pt e ⊤

theorem pt_surjective : Function.Surjective fun q : (ℕ → Bool) × ℕ∞ ↦ pt q.1 q.2 := by
  rintro ⟨⟨e, k⟩, h⟩
  refine ⟨(e, k), Subtype.ext (Prod.ext (funext fun i ↦ ?_) rfl)⟩
  rcases lt_or_ge (i : ℕ∞) k with hi | hi
  · simp [pt, hi]
  · simp only [pt, not_lt.mpr hi, decide_false, Bool.and_false]
    exact (h i hi).symm

theorem continuous_pt : Continuous fun q : (ℕ → Bool) × ℕ∞ ↦ pt q.1 q.2 := by
  refine Continuous.subtype_mk (Continuous.prodMk (continuous_pi fun i ↦ ?_) continuous_snd) _
  have h : Continuous fun k : ℕ∞ ↦ decide ((i : ℕ∞) < k) := by
    refine continuous_iff_continuousAt.mpr fun k ↦ ?_
    induction k using ENat.recTopCoe with
    | top =>
      exact (tendsto_const_nhds (x := decide ((i : ℕ∞) < ⊤))).congr'
        ((lt_mem_nhds (ENat.natCast_lt_top i)).mono fun k hk ↦ by simp [hk])
    | coe n => rw [ContinuousAt, ENat.nhds_natCast]; exact tendsto_pure_nhds _ _
  have h' : Continuous fun b : Bool × Bool ↦ b.1 && b.2 := continuous_of_discreteTopology
  have h₁ : Continuous fun q : (ℕ → Bool) × ℕ∞ ↦ q.1 i := (continuous_apply i).comp continuous_fst
  exact h'.comp (h₁.prodMk (h.comp continuous_snd))

instance : CompactSpace PrefixTree :=
  ⟨by
    rw [← pt_surjective.range_eq]
    exact isCompact_range continuous_pt⟩

instance : T2Space PrefixTree := inferInstanceAs (T2Space (Subtype _))

private theorem firstCountable_enat : FirstCountableTopology ℕ∞ := by
  have : SecondCountableTopology ℕ∞ := ⟨⟨_, ?_, OrderTopology.topology_eq_generate_intervals⟩⟩
  · infer_instance
  · refine ((countable_range (Ioi : ℕ∞ → Set ℕ∞)).union (countable_range Iio)).mono ?_
    rintro _ ⟨a, rfl | rfl⟩
    exacts [.inl (mem_range_self a), .inr (mem_range_self a)]

instance : FirstCountableTopology PrefixTree :=
  have := firstCountable_enat
  IsInducing.firstCountableTopology (f := fun p : PrefixTree ↦ p.val) ⟨rfl⟩

theorem continuous_branch : Continuous branch :=
  continuous_pt.comp (continuous_id.prodMk continuous_const)

theorem branch_injective : Function.Injective branch := fun e f h ↦ funext fun i ↦ by
  simpa [branch, pt] using congrFun (congrArg (fun p : PrefixTree ↦ p.val.1) h) i

theorem pt_ne_branch (e f : ℕ → Bool) (n : ℕ) : pt e n ≠ branch f := fun h ↦
  ENat.natCast_ne_top n (congrArg (fun p : PrefixTree ↦ p.val.2) h)

/-- Every point is a finite or an infinite word. -/
theorem cases (p : PrefixTree) : (∃ e, p = branch e) ∨ ∃ e, ∃ n : ℕ, p = pt e n := by
  obtain ⟨⟨e, k⟩, rfl⟩ := pt_surjective p
  induction k using ENat.recTopCoe with
  | top => exact .inl ⟨e, rfl⟩
  | coe n => exact .inr ⟨e, n, rfl⟩

theorem isOpen_word (e : ℕ → Bool) (n : ℕ) : IsOpen ({pt e n} : Set PrefixTree) := by
  have h : ({pt e n} : Set PrefixTree) = {p | p.val.2 = (n : ℕ∞)} ∩ ⋂ i ∈ Iio n,
      {p | p.val.1 i = (pt e n).val.1 i} := by
    ext p
    simp only [mem_singleton_iff, mem_inter_iff, mem_ofPred_eq, mem_iInter, mem_Iio]
    refine ⟨fun h ↦ by rw [h]; exact ⟨rfl, fun _ _ ↦ rfl⟩, fun ⟨h, h'⟩ ↦ Subtype.ext
      (Prod.ext (funext fun i ↦ ?_) h)⟩
    rcases lt_or_ge i n with hi | hi
    · exact h' i hi
    · rw [p.property i (h.trans_le (by exact_mod_cast hi)),
        (pt e n).property i (by exact_mod_cast hi : (n : ℕ∞) ≤ i)]
  rw [h]
  refine IsOpen.inter ?_ ((finite_Iio n).isOpen_biInter fun i _ ↦ ?_)
  · exact (ENat.isOpen_singleton (ENat.natCast_ne_top n)).preimage
      (continuous_snd.comp continuous_subtypeVal)
  · have h : Continuous fun p : PrefixTree ↦ p.val.1 i :=
      (continuous_apply i).comp (continuous_fst.comp continuous_subtypeVal)
    exact (isOpen_discrete {(pt e n).val.1 i}).preimage h

theorem countable_words : (range branch)ᶜ.Countable := by
  have h (n : ℕ) : {p : PrefixTree | p.val.2 = (n : ℕ∞)}.Countable := by
    refine MapsTo.countable_of_injOn (t := univ)
      (f := fun p : PrefixTree ↦ fun i : Fin n ↦ p.val.1 i) (mapsTo_univ _ _)
      (fun p hp q hq he ↦ ?_) (to_countable _)
    have hp' : p.val.2 = n := hp
    have hq' : q.val.2 = n := hq
    refine Subtype.ext (Prod.ext (funext fun i ↦ ?_) (hp'.trans hq'.symm))
    rcases lt_or_ge i n with hi | hi
    · exact congrFun he ⟨i, hi⟩
    · rw [p.property i (hp'.trans_le (by exact_mod_cast hi)),
        q.property i (hq'.trans_le (by exact_mod_cast hi))]
  refine (countable_iUnion h).mono fun p hp ↦ ?_
  obtain ⟨e, rfl⟩ | ⟨e, n, rfl⟩ := cases p
  · exact (hp (mem_range_self e)).elim
  · exact mem_iUnion.mpr ⟨n, rfl⟩

theorem tendsto_pt (e : ℕ → Bool) : Tendsto (fun n : ℕ ↦ pt e n) atTop (𝓝 (branch e)) :=
  (continuous_pt.tendsto (e, ⊤)).comp (tendsto_const_nhds.prodMk_nhds
    ENat.tendsto_natCast_nhds_top)

/-- The infinite words in a set together with all their beginnings. -/
def prefixes (T : Set (ℕ → Bool)) : Set PrefixTree :=
  (fun q : (ℕ → Bool) × ℕ∞ ↦ pt q.1 q.2) '' T ×ˢ univ

theorem isClosed_prefixes {T : Set (ℕ → Bool)} (hT : IsClosed T) : IsClosed (prefixes T) :=
  ((hT.isCompact.prod isCompact_univ).image continuous_pt).isClosed

theorem pt_mem_prefixes {T : Set (ℕ → Bool)} {e : ℕ → Bool} (h : e ∈ T) (k : ℕ∞) :
    pt e k ∈ prefixes T := ⟨(e, k), ⟨h, mem_univ _⟩, rfl⟩

theorem branch_mem_prefixes {T : Set (ℕ → Bool)} {e : ℕ → Bool} :
    branch e ∈ prefixes T ↔ e ∈ T := by
  refine ⟨?_, fun h ↦ pt_mem_prefixes h ⊤⟩
  rintro ⟨⟨f, k⟩, ⟨hf, -⟩, h⟩
  have hk : k = ⊤ := congrArg (fun p : PrefixTree ↦ p.val.2) h
  subst hk
  exact branch_injective h ▸ hf

/-- A nonempty open set of infinite words is uncountable. -/
theorem not_countable_of_isOpen {O : Set (ℕ → Bool)} (hO : IsOpen O) (hn : O.Nonempty) :
    ¬O.Countable := by
  intro h
  obtain ⟨e, he⟩ := hn
  let f (n : ℕ) (x : ℕ → Bool) (i : ℕ) : Bool := if i < n then e i else x (i - n)
  have hf (x : ℕ → Bool) : Tendsto (fun p : ℕ × (ℕ → Bool) ↦ f p.1 p.2) (atTop ×ˢ ⊤) (𝓝 e) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [(eventually_gt_atTop i).prod_inl ⊤] with p hp using by simp [f, hp]
  obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.mp ((hf e) (hO.mem_nhds he))
  obtain ⟨n, hn⟩ := (mem_atTop_sets.mp hs)
  have hi : Function.Injective (f n) := fun x y hxy ↦ funext fun i ↦ by
    simpa [f] using congrFun hxy (n + i)
  have hc : (univ : Set (ℕ → Bool)).Countable :=
    MapsTo.countable_of_injOn (t := O) (f := f n)
      (fun x _ ↦ hst (mk_mem_prod (hn n le_rfl) (mem_top.mp ht ▸ mem_univ x))) hi.injOn h
  have : Uncountable (ℕ → Bool) := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    simpa using Cardinal.cantor Cardinal.aleph0
  exact not_countable_univ hc

end PrefixTree

end TopologyByExample
