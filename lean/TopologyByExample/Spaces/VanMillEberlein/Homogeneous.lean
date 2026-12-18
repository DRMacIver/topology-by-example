/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SparseTwin017
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin006
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.VanMillEberlein.Homogeneous`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.VanMillEberlein.NotCcc
section _Consolidated_001

/-!
# Van Mill's space is not ccc, not perfectly normal and not metrizable

For each point `a` of the Cantor space, the set `slab a` of sequences `t` with `t 0 = a` and
`t 1 ≠ zero` is open and nonempty, and these sets are pairwise disjoint. There are uncountably many
of them, so van Mill's space does not satisfy the countable chain condition. A compact space with
an uncountable family of pairwise disjoint nonempty open sets is not perfectly normal (the
repository lemma `countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace`), and hence
not metrizable.

## Main declarations

* `VanMillEberlein.not_countableChainCondition`: the negated countable chain condition, in the
  form used by the catalogue.
* `VanMillEberlein.not_perfectlyNormalSpace`, `VanMillEberlein.not_metrizableSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.VanMillEberlein

/-- The Cantor space is uncountable. -/
theorem not_countable_cantor : ¬ Countable Cantor := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat Cantor
  obtain ⟨n, hn⟩ := hf fun m => !(f m m)
  have := congrFun hn n
  cases h' : f n n <;> simp [h'] at this

/-- The open set of sequences `t` with `t 0 = a` and `t 1 ≠ zero`. -/
def slab (a : Cantor) : Set Space := {t | t 0 = a ∧ t 1 ≠ zero}

/-- The clopen set of points whose `k`-th coordinate is `true` misses `zero`. -/
theorem punctured_coord (k : ℕ) : Punctured {c : Cantor | c k = true} := by
  refine ⟨?_, by simp [zero]⟩
  exact (isClopen_discrete {true}).preimage (continuous_apply k)

/-- `slab a` is a union of generators. -/
theorem slab_eq (a : Cantor) : slab a = ⋃ k, gen 1 (fun _ => a) {c | c k = true} := by
  ext t
  simp only [slab, mem_ofPred_eq, mem_iUnion, mem_gen, Nat.lt_one_iff, forall_eq]
  constructor
  · rintro ⟨h0, h1⟩
    obtain ⟨k, hk⟩ : ∃ k, t 1 k ≠ zero k := by
      by_contra h
      push Not at h
      exact h1 (funext h)
    exact ⟨k, h0, by simpa [zero] using hk⟩
  · rintro ⟨k, h0, hk⟩
    exact ⟨h0, fun h => by simp [h, zero] at hk⟩

theorem isOpen_slab (a : Cantor) : IsOpen (slab a) := by
  rw [slab_eq]
  exact isOpen_iUnion fun k => isOpen_gen (punctured_coord k)

theorem slab_nonempty (a : Cantor) : (slab a).Nonempty := by
  refine ⟨fun i => if i = 0 then a else fun _ => true, by simp, fun h => ?_⟩
  have := congrFun h 0
  simp [zero] at this

theorem slab_injective : Function.Injective slab := fun a b h => by
  obtain ⟨t, ht0, _⟩ := slab_nonempty a
  have : t ∈ slab b := h ▸ ⟨ht0, ‹_›⟩
  exact ht0.symm.trans this.1

/-- Van Mill's space does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬ ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hc := h (range slab) (by rintro _ ⟨a, rfl⟩; exact ⟨isOpen_slab a, slab_nonempty a⟩) (by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    refine Set.disjoint_left.2 fun t hta htb => hab ?_
    exact congrArg slab (hta.1.symm.trans htb.1))
  have : (univ : Set Cantor).Countable := by
    have := hc.preimage slab_injective
    simpa using this
  exact not_countable_cantor (countable_univ_iff.1 this)

/-- Van Mill's space is not perfectly normal: a perfectly normal countably compact space
satisfies the countable chain condition. -/
theorem not_perfectlyNormalSpace : ¬ PerfectlyNormalSpace Space := fun _ =>
  not_countableChainCondition fun _ hS hd =>
    countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace hS hd

/-- Van Mill's space is not metrizable. -/
theorem not_metrizableSpace : ¬ MetrizableSpace Space := fun _ =>
  not_perfectlyNormalSpace inferInstance

end TopologyByExample.VanMillEberlein

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.VanMillEberlein.Cantor
section _Consolidated_002

/-!
# Clopen subsets of the Cantor space

Facts about the Cantor space `ℕ → Bool` used for van Mill's homogeneous compactum:

* `VanMillEberlein.nonempty_homeomorph_sum_cantor`: `K ⊕ K ≃ₜ K`;
* `VanMillEberlein.nonempty_homeomorph_cantor_of_isClopen`: every nonempty clopen subset of `K` is
  homeomorphic to `K` (it is a finite disjoint union of cylinders of one length);
* `VanMillEberlein.exists_homeomorph_compl_punctured`: for a clopen set `S` missing `zero`, the
  complement of `S` is homeomorphic to `K` by a homeomorphism fixing `zero`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.VanMillEberlein

/-- Prepend a bit to a point of the Cantor space. -/
def cons (b : Bool) (c : Cantor) : Cantor := fun i => Nat.casesOn i b c

theorem continuous_cons (b : Bool) : Continuous (cons b) :=
  continuous_pi fun i => by
    cases i with
    | zero => exact continuous_const
    | succ i => exact continuous_apply i

theorem nonempty_homeomorph_sum_cantor : Nonempty (Cantor ⊕ Cantor ≃ₜ Cantor) := by
  let F : Cantor ⊕ Cantor → Cantor := Sum.elim (cons false) (cons true)
  have hF : Continuous F := (continuous_cons false).sumElim (continuous_cons true)
  have hinj : Function.Injective F := by
    rintro (a | a) (b | b) h <;> simp only [F, Sum.elim_inl, Sum.elim_inr] at h
    · exact congrArg Sum.inl (funext fun i => congrFun h (i + 1))
    · exact absurd (congrFun h 0) (by simp [cons])
    · exact absurd (congrFun h 0) (by simp [cons])
    · exact congrArg Sum.inr (funext fun i => congrFun h (i + 1))
  have hrange : range F = univ := by
    refine eq_univ_of_forall fun c => ?_
    have hc : c = cons (c 0) (fun i => c (i + 1)) := funext fun i => by cases i <;> rfl
    cases h0 : c 0
    · exact ⟨Sum.inl fun i => c (i + 1), by rw [hc, h0]; rfl⟩
    · exact ⟨Sum.inr fun i => c (i + 1), by rw [hc, h0]; rfl⟩
  obtain ⟨e⟩ := nonempty_homeomorph_of_range hF hinj hrange
  exact ⟨e.trans (Homeomorph.Set.univ Cantor)⟩

/-- A cylinder is homeomorphic to the Cantor space. -/
theorem nonempty_homeomorph_cylinder (c : Cantor) (k : ℕ) :
    Nonempty (Cantor ≃ₜ cylinder c k) := by
  classical
  let P : Cantor → Cantor := fun d i => if i < k then c i else d (i - k)
  have hP : Continuous P := continuous_pi fun i => by
    by_cases h : i < k
    · simp only [P, h, ite_true]
      exact continuous_const
    · simp only [P, h, ite_false]
      exact continuous_apply (i - k)
  have hinj : Function.Injective P := fun d d' h => funext fun j => by
    have := congrFun h (j + k)
    simpa [P] using this
  have hrange : range P = cylinder c k := by
    ext e
    constructor
    · rintro ⟨d, rfl⟩
      exact mem_cylinder_iff.2 fun i hi => by simp [P, hi]
    · intro he
      refine ⟨fun j => e (j + k), funext fun i => ?_⟩
      by_cases h : i < k
      · simp [P, h, (mem_cylinder_iff.1 he i h).symm]
      · simp only [P, h, ite_false]
        congr 1
        omega
  exact nonempty_homeomorph_of_range hP hinj hrange

/-- A clopen subset of the Cantor space is a union of cylinders of one length. -/
theorem exists_cylinder_length {U : Set Cantor} (hU : IsClopen U) :
    ∃ k, ∀ x ∈ U, cylinder x k ⊆ U := by
  classical
  have key : ∀ x : U, ∃ k, cylinder (x : Cantor) k ⊆ U :=
    fun x => exists_cylinder_subset hU.isOpen x.property
  choose k hk using key
  obtain ⟨T, hT⟩ := hU.isClosed.isCompact.elim_finite_subcover
    (fun x : U => cylinder (x : Cantor) (k x)) (fun x => isOpen_cylinder _ _ _)
    fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, self_mem_cylinder _ _⟩
  refine ⟨T.sup k, fun x hx => ?_⟩
  obtain ⟨y, hyT, hxy⟩ := mem_iUnion₂.1 (hT hx)
  refine (cylinder_anti x (Finset.le_sup hyT)).trans ?_
  rw [mem_cylinder_iff_eq.1 hxy]
  exact hk y

/-- Every nonempty clopen subset of the Cantor space is homeomorphic to it. -/
theorem nonempty_homeomorph_cantor_of_isClopen {U : Set Cantor} (hU : IsClopen U)
    (hne : U.Nonempty) : Nonempty (U ≃ₜ Cantor) := by
  classical
  obtain ⟨k, hk⟩ := exists_cylinder_length hU
  let ext : (Fin k → Bool) → Cantor := fun w i => if h : i < k then w ⟨i, h⟩ else false
  let I : Finset (Fin k → Bool) := Finset.univ.filter fun w => ext w ∈ U
  have hext : ∀ x : Cantor, ext (fun i : Fin k => x i) ∈ cylinder x k :=
    fun x => mem_cylinder_iff.2 fun i hi => by simp [ext, hi]
  have hUeq : U = ⋃ w ∈ I, cylinder (ext w) k := by
    ext x
    simp only [mem_iUnion, exists_prop, I, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro hx
      refine ⟨fun i => x i, ?_, ?_⟩
      · exact hk x hx (hext x)
      · exact (mem_cylinder_comm _ _ _).1 (hext x)
    · rintro ⟨w, hw, hxw⟩
      exact hk _ hw hxw
  obtain ⟨x, hx⟩ := hne
  have hI : I.Nonempty :=
    ⟨fun i => x i, by simpa [I] using hk x hx (hext x)⟩
  have hd : (I : Set (Fin k → Bool)).PairwiseDisjoint fun w => cylinder (ext w) k := by
    intro w _ w' _ hww'
    refine Set.disjoint_left.2 fun y hy hy' => hww' (funext fun i => ?_)
    have h1 := (mem_cylinder_iff.1 hy) i i.isLt
    have h2 := (mem_cylinder_iff.1 hy') i i.isLt
    simpa [ext] using h1.symm.trans h2
  obtain ⟨e⟩ := nonempty_homeomorph_biUnion nonempty_homeomorph_sum_cantor hI hd
    fun w _ => (nonempty_homeomorph_cylinder (ext w) k).map Homeomorph.symm
  exact ⟨(Homeomorph.setCongr hUeq).trans e⟩

/-- For a punctured clopen set `S`, its complement is homeomorphic to the Cantor space by a
homeomorphism fixing `zero`. -/
theorem exists_homeomorph_compl_punctured {S : Set Cantor} (hS : Punctured S) :
    ∃ h : ↥Sᶜ ≃ₜ Cantor, h ⟨zero, hS.2⟩ = zero := by
  classical
  obtain ⟨k, hk⟩ := exists_cylinder_subset hS.1.isClosed.isOpen_compl hS.2
  let N := cylinder zero (k + 1)
  have hNc : IsClopen N := isClopen_cylinder _ _
  have hNS : N ⊆ Sᶜ := (cylinder_anti zero (Nat.le_succ k)).trans hk
  let r : Cantor := fun i => decide (i = k)
  have hrk : r ∈ cylinder zero k :=
    mem_cylinder_iff.2 fun i hi => by simp [r, zero, Nat.ne_of_lt hi]
  have hrN : r ∉ N := fun h => by
    have := (mem_cylinder_iff.1 h) k (Nat.lt_succ_self k)
    simp [r, zero] at this
  let R := Sᶜ \ N
  have hRc : IsClopen R := hS.1.compl.diff hNc
  obtain ⟨φR⟩ := nonempty_homeomorph_cantor_of_isClopen hRc ⟨r, hk hrk, hrN⟩
  obtain ⟨φN⟩ := nonempty_homeomorph_cantor_of_isClopen hNc.compl ⟨r, hrN⟩
  let φ : ↥Nᶜ ≃ₜ ↥R := φN.trans φR.symm
  let G : Cantor → Cantor := fun c => if hc : c ∈ N then c else (φ ⟨c, hc⟩ : Cantor)
  have hG : Continuous G := by
    refine continuous_of_continuousOn_isClopen hNc ?_ ?_
    · refine continuousOn_id.congr fun c hc => ?_
      simp [G, hc]
    · rw [continuousOn_iff_continuous_domRestrict]
      have : Nᶜ.domRestrict G = fun c => (φ c : Cantor) := by
        funext c
        have hc : (c : Cantor) ∉ N := c.property
        simp [G, hc]
      rw [this]
      exact continuous_subtypeVal.comp φ.continuous
  have hinj : Function.Injective G := by
    intro a b hab
    by_cases ha : a ∈ N <;> by_cases hb : b ∈ N <;> simp only [G, ha, hb, dite_true,
      dite_false] at hab
    · exact hab
    · exact absurd (hab ▸ (φ ⟨b, hb⟩).property.2) (by simpa using ha)
    · exact absurd (hab ▸ (φ ⟨a, ha⟩).property.2) (by simpa using hb)
    · exact congrArg Subtype.val (φ.injective (Subtype.ext hab))
  have hrange : range G = Sᶜ := by
    ext c
    constructor
    · rintro ⟨a, rfl⟩
      by_cases ha : a ∈ N
      · simpa [G, ha] using hNS ha
      · simpa [G, ha] using (φ ⟨a, ha⟩).property.1
    · intro hc
      by_cases hcN : c ∈ N
      · exact ⟨c, by simp [G, hcN]⟩
      · refine ⟨φ.symm ⟨c, hc, hcN⟩, ?_⟩
        have hn : (φ.symm ⟨c, hc, hcN⟩ : Cantor) ∉ N := (φ.symm ⟨c, hc, hcN⟩).property
        simp [G, hn]
  let e : Cantor ≃ₜ ↥Sᶜ :=
    (hG.isClosedEmbedding hinj).isEmbedding.toHomeomorph.trans (Homeomorph.setCongr hrange)
  have hzN : zero ∈ N := self_mem_cylinder _ _
  have he : e zero = ⟨zero, hS.2⟩ := Subtype.ext (show G zero = zero by simp [G, hzN])
  exact ⟨e.symm, by rw [← he, Homeomorph.symm_apply_apply]⟩

end TopologyByExample.VanMillEberlein

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.VanMillEberlein.Clopen
section _Consolidated_003

/-!
# Every nonempty clopen subset of van Mill's space is homeomorphic to the whole space

This is the self-similarity behind the homogeneity of van Mill's compactum (his Theorem 3.2),
proved in the single-carrier model `Space = ℕ → K`.

* `shift n q` puts the prefix `q` in front of a sequence; `firstMap ψ` applies `ψ` to the first
  term; `headPoint c` is the sequence `c, zero, zero, …`; `trunc n` replaces every term after `n`
  by `zero`. All are continuous.
* `nonempty_homeomorph_gen`: `gen n q W ≃ₜ Space` for a nonempty clopen `W`.
* `nonempty_homeomorph_of_fibre`: a nonempty clopen set depending on the coordinates `≤ n + 1`
  whose points all have nonzero `(n + 1)`-st term is homeomorphic to `Space` (it is a finite
  disjoint union of sets `gen (n + 1) p W`).
* `nonempty_homeomorph_inter_trunc`: the "partial triangular map". If `A` depends on the
  coordinates `≤ n + 1` and `V` is the set of `t` whose truncation after `n` lies in `A`, then
  `A ∩ V ≃ₜ V`.
* `nonempty_homeomorph_of_isClopen`: every nonempty clopen subset is homeomorphic to `Space`,
  by induction on the number of coordinates it depends on.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.VanMillEberlein

/-! ### Continuity tools -/

theorem isClopen_setOf_const {Y : Type*} [TopologicalSpace Y] (P : Prop) :
    IsClopen {_y : Y | P} := by
  by_cases hP : P <;> simp [hP, isClopen_univ, isClopen_empty]

/-- A map into `Space` is continuous if preimages of generators are clopen. -/
theorem continuous_of_isClopen_preimage {Y : Type*} [TopologicalSpace Y] {f : Y → Space}
    (h : ∀ m q W, Punctured W → IsClopen (f ⁻¹' gen m q W)) : Continuous f :=
  continuous_to_space fun m q W hW =>
    ⟨(h m q W hW).isOpen, by rw [preimage_compl]; exact (h m q W hW).compl.isOpen⟩

theorem isClopen_coord0 {C : Set Cantor} (hC : IsClopen C) : IsClopen {t : Space | t 0 ∈ C} := by
  by_cases h : zero ∈ C
  · have : {t : Space | t 0 ∈ C} = (gen 0 (fun _ => zero) Cᶜ)ᶜ := by
      ext t
      simp [mem_gen]
    rw [this]
    exact (isClopen_gen ⟨hC.compl, fun h' => h' h⟩).compl
  · have : {t : Space | t 0 ∈ C} = gen 0 (fun _ => zero) C := by
      ext t
      simp [mem_gen]
    rw [this]
    exact isClopen_gen ⟨hC, h⟩

theorem continuous_coord0 : Continuous fun t : Space => t 0 := by
  refine (isTopologicalBasis_cylinders fun _ : ℕ => Bool).continuous_iff.2 ?_
  rintro _ ⟨c, k, rfl⟩
  exact (isClopen_coord0 (isClopen_cylinder c k)).isOpen

/-! ### The basic maps -/

/-- Put the prefix `q` (of length `n`) in front of `u`. -/
def shift (n : ℕ) (q : ℕ → Cantor) (u : Space) : Space :=
  fun i => if i < n then q i else u (i - n)

theorem shift_lt {n : ℕ} {q : ℕ → Cantor} {u : Space} {i : ℕ} (h : i < n) :
    shift n q u i = q i := by
  simp [shift, h]

theorem shift_add (n : ℕ) (q : ℕ → Cantor) (u : Space) (j : ℕ) : shift n q u (n + j) = u j := by
  simp [shift]

theorem isClopen_shift_preimage {n : ℕ} {q : ℕ → Cantor} {m : ℕ} {q' : ℕ → Cantor}
    {W : Set Cantor} (hW : Punctured W) : IsClopen (shift n q ⁻¹' gen m q' W) := by
  rcases lt_or_ge m n with hm | hm
  · have : shift n q ⁻¹' gen m q' W = {_u | (∀ i < m, q i = q' i) ∧ q m ∈ W} := by
      ext u
      simp only [mem_preimage, mem_gen, mem_ofPred_eq, shift_lt hm]
      refine and_congr_left' (forall₂_congr fun i hi => ?_)
      rw [shift_lt (hi.trans hm)]
    rw [this]
    exact isClopen_setOf_const _
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hm
    have : shift n q ⁻¹' gen (n + k) q' W =
        {_u | ∀ i < n, q i = q' i} ∩ gen k (fun j => q' (n + j)) W := by
      ext u
      simp only [mem_preimage, mem_gen, mem_inter_iff, mem_ofPred_eq, shift_add]
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨fun i hi => ?_, fun j hj => ?_, h2⟩
        · have := h1 i (by omega)
          rwa [shift_lt hi] at this
        · have := h1 (n + j) (by omega)
          rwa [shift_add] at this
      · rintro ⟨h1, h2, h3⟩
        refine ⟨fun i hi => ?_, h3⟩
        by_cases hin : i < n
        · rw [shift_lt hin]
          exact h1 i hin
        · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.1 hin)
          rw [shift_add]
          exact h2 j (by omega)
    rw [this]
    exact (isClopen_setOf_const _).inter (isClopen_gen hW)

theorem continuous_shift (n : ℕ) (q : ℕ → Cantor) : Continuous (shift n q) :=
  continuous_of_isClopen_preimage fun _ _ _ hW => isClopen_shift_preimage hW

theorem shift_injective (n : ℕ) (q : ℕ → Cantor) : Function.Injective (shift n q) :=
  fun u v h => funext fun j => by
    have := congrFun h (n + j)
    rwa [shift_add, shift_add] at this

/-- Apply `ψ` to the first term. -/
def firstMap (ψ : Cantor → Cantor) (u : Space) : Space :=
  fun i => if i = 0 then ψ (u 0) else u i

theorem continuous_firstMap {ψ : Cantor → Cantor} (hψ : Continuous ψ)
    (hinj : Function.Injective ψ) : Continuous (firstMap ψ) := by
  classical
  refine continuous_of_isClopen_preimage fun m q W hW => ?_
  cases m with
  | zero =>
    have : firstMap ψ ⁻¹' gen 0 q W = {u : Space | u 0 ∈ ψ ⁻¹' W} := by
      ext u
      simp [mem_gen, firstMap]
    rw [this]
    exact isClopen_coord0 (hW.1.preimage hψ)
  | succ k =>
    by_cases hc : ∃ c, ψ c = q 0
    · obtain ⟨c, hc⟩ := hc
      have : firstMap ψ ⁻¹' gen (k + 1) q W =
          gen (k + 1) (fun i => if i = 0 then c else q i) W := by
        ext u
        simp only [mem_preimage, mem_gen]
        constructor
        · rintro ⟨h1, h2⟩
          refine ⟨fun i hi => ?_, by simpa [firstMap] using h2⟩
          rcases Nat.eq_zero_or_pos i with rfl | hi0
          · have := h1 0 (Nat.succ_pos k)
            simp only [firstMap, ite_true] at this
            simpa using hinj (this.trans hc.symm)
          · have := h1 i hi
            simpa [firstMap, Nat.pos_iff_ne_zero.1 hi0] using this
        · rintro ⟨h1, h2⟩
          refine ⟨fun i hi => ?_, by simpa [firstMap] using h2⟩
          rcases Nat.eq_zero_or_pos i with rfl | hi0
          · have := h1 0 (Nat.succ_pos k)
            simp only [ite_true] at this
            simp [firstMap, this, hc]
          · have := h1 i hi
            simpa [firstMap, Nat.pos_iff_ne_zero.1 hi0] using this
      rw [this]
      exact isClopen_gen hW
    · have : firstMap ψ ⁻¹' gen (k + 1) q W = ∅ := by
        ext u
        simp only [mem_preimage, mem_gen, mem_empty_iff_false, iff_false, not_and]
        intro h1
        exact absurd ⟨u 0, by simpa [firstMap] using h1 0 (Nat.succ_pos k)⟩ hc
      rw [this]
      exact isClopen_empty

theorem firstMap_injective {ψ : Cantor → Cantor} (hinj : Function.Injective ψ) :
    Function.Injective (firstMap ψ) := fun u v h => funext fun i => by
  rcases Nat.eq_zero_or_pos i with rfl | hi
  · have := congrFun h 0
    simp only [firstMap, ite_true] at this
    exact hinj this
  · have := congrFun h i
    simpa [firstMap, Nat.pos_iff_ne_zero.1 hi] using this

/-- `gen n q W` is homeomorphic to `Space` for every nonempty clopen `W`. -/
theorem nonempty_homeomorph_gen (n : ℕ) (q : ℕ → Cantor) {W : Set Cantor} (hW : IsClopen W)
    (hne : W.Nonempty) : Nonempty (Space ≃ₜ gen n q W) := by
  obtain ⟨φ⟩ := nonempty_homeomorph_cantor_of_isClopen hW hne
  let ψ : Cantor → Cantor := fun c => (φ.symm c : Cantor)
  have hψ : Continuous ψ := continuous_subtypeVal.comp φ.symm.continuous
  have hinj : Function.Injective ψ := fun a b h => φ.symm.injective (Subtype.ext h)
  refine nonempty_homeomorph_of_range ((continuous_shift n q).comp (continuous_firstMap hψ hinj))
    ((shift_injective n q).comp (firstMap_injective hinj)) ?_
  ext t
  constructor
  · rintro ⟨u, rfl⟩
    refine ⟨fun i hi => shift_lt hi, ?_⟩
    have := shift_add n q (firstMap ψ u) 0
    rw [add_zero] at this
    simp only [Function.comp_apply, this, firstMap, ite_true]
    exact (φ.symm (u 0)).property
  · rintro ⟨h1, h2⟩
    let u : Space := fun j => if j = 0 then φ ⟨t n, h2⟩ else t (n + j)
    refine ⟨u, funext fun i => ?_⟩
    change shift n q (firstMap ψ u) i = t i
    by_cases hin : i < n
    · rw [shift_lt hin, h1 i hin]
    · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.1 hin)
      rw [shift_add]
      rcases Nat.eq_zero_or_pos j with rfl | hj
      · simp [firstMap, ψ, u]
      · simp [firstMap, Nat.pos_iff_ne_zero.1 hj, u]

/-- `Space ⊕ Space ≃ₜ Space`. -/
theorem nonempty_homeomorph_sum_space : Nonempty (Space ⊕ Space ≃ₜ Space) := by
  let F : Space ⊕ Space → Space := Sum.elim (firstMap (cons false)) (firstMap (cons true))
  have hcinj : ∀ b, Function.Injective (cons b) :=
    fun b c d h => funext fun i => congrFun h (i + 1)
  have hF : Continuous F := (continuous_firstMap (continuous_cons false) (hcinj false)).sumElim
    (continuous_firstMap (continuous_cons true) (hcinj true))
  have hinj : Function.Injective F := by
    rintro (a | a) (b | b) h <;> simp only [F, Sum.elim_inl, Sum.elim_inr] at h
    · exact congrArg Sum.inl (firstMap_injective (hcinj false) h)
    · exact absurd (congrFun (congrFun h 0) 0) (by simp [firstMap, cons])
    · exact absurd (congrFun (congrFun h 0) 0) (by simp [firstMap, cons])
    · exact congrArg Sum.inr (firstMap_injective (hcinj true) h)
  have hrange : range F = univ := by
    refine eq_univ_of_forall fun t => ?_
    let u : Space := fun i => if i = 0 then fun j => t 0 (j + 1) else t i
    have hc : ∀ b, t 0 0 = b → firstMap (cons b) u = t := by
      intro b hb
      funext i
      rcases Nat.eq_zero_or_pos i with rfl | hi
      · funext j
        cases j <;> simp [firstMap, cons, u, hb]
      · simp [firstMap, u, Nat.pos_iff_ne_zero.1 hi]
    cases h0 : t 0 0
    · exact ⟨Sum.inl u, hc false h0⟩
    · exact ⟨Sum.inr u, hc true h0⟩
  obtain ⟨e⟩ := nonempty_homeomorph_of_range hF hinj hrange
  exact ⟨e.trans (Homeomorph.Set.univ Space)⟩

/-- The sequence `c, zero, zero, …`. -/
def headPoint (c : Cantor) : Space := fun i => if i = 0 then c else zero

theorem continuous_headPoint : Continuous headPoint := by
  refine continuous_to_space fun m q W hW => ?_
  suffices h : IsClopen (headPoint ⁻¹' gen m q W) by
    exact ⟨h.isOpen, by rw [preimage_compl]; exact h.compl.isOpen⟩
  cases m with
  | zero =>
    have : headPoint ⁻¹' gen 0 q W = W := by
      ext c
      simp [mem_gen, headPoint]
    rw [this]
    exact hW.1
  | succ k =>
    have : headPoint ⁻¹' gen (k + 1) q W = ∅ := by
      ext c
      simp only [mem_preimage, mem_gen, mem_empty_iff_false, iff_false, not_and]
      intro _ h
      simp only [headPoint, Nat.succ_ne_zero, ite_false] at h
      exact hW.2 h
    rw [this]
    exact isClopen_empty

/-- Insert `c` after the prefix `q` of length `n`, followed by `zero`s. -/
def ins (n : ℕ) (q : ℕ → Cantor) (c : Cantor) : Space := shift n q (headPoint c)

theorem continuous_ins (n : ℕ) (q : ℕ → Cantor) : Continuous (ins n q) :=
  (continuous_shift n q).comp continuous_headPoint

theorem ins_lt {n : ℕ} {q : ℕ → Cantor} {c : Cantor} {i : ℕ} (h : i < n) : ins n q c i = q i :=
  shift_lt h

theorem ins_self (n : ℕ) (q : ℕ → Cantor) (c : Cantor) : ins n q c n = c := by
  have := shift_add n q (headPoint c) 0
  rw [add_zero] at this
  simp [ins, this, headPoint]

/-- Replace every term after the `n`-th by `zero`. -/
def trunc (n : ℕ) (t : Space) : Space := fun i => if i ≤ n then t i else zero

theorem trunc_of_le {n : ℕ} {t : Space} {i : ℕ} (h : i ≤ n) : trunc n t i = t i := by
  simp [trunc, h]

theorem continuous_trunc (n : ℕ) : Continuous (trunc n) := by
  refine continuous_of_isClopen_preimage fun m q W hW => ?_
  by_cases hm : m ≤ n
  · have : trunc n ⁻¹' gen m q W = gen m q W := by
      ext t
      simp only [mem_preimage, mem_gen, trunc_of_le hm]
      refine and_congr_left' (forall₂_congr fun i hi => ?_)
      rw [trunc_of_le (by omega)]
    rw [this]
    exact isClopen_gen hW
  · have : trunc n ⁻¹' gen m q W = ∅ := by
      ext t
      simp only [mem_preimage, mem_gen, mem_empty_iff_false, iff_false, not_and]
      intro _ h
      simp only [trunc, hm, ite_false] at h
      exact hW.2 h
    rw [this]
    exact isClopen_empty

theorem trunc_trunc (n : ℕ) (t : Space) : trunc n (trunc n t) = trunc n t := by
  funext i
  by_cases h : i ≤ n <;> simp [trunc, h]

theorem dependsBelow_preimage_trunc {A : Set Space} (n : ℕ) :
    DependsBelow (trunc n ⁻¹' A) (n + 1) := by
  intro x y hxy hx
  have : trunc n x = trunc n y := funext fun i => by
    by_cases h : i ≤ n
    · simp [trunc, h, hxy i (by omega)]
    · simp [trunc, h]
  simpa [this] using hx

/-- If `A` depends on the coordinates `≤ n + 1` and `t (n + 1) = zero`, then `t ∈ A` iff its
truncation after `n` is in `A`. -/
theorem mem_iff_trunc_mem {A : Set Space} {n : ℕ} (hA : DependsBelow A (n + 2)) {t : Space}
    (ht : t (n + 1) = zero) : t ∈ A ↔ trunc n t ∈ A :=
  hA.mem_iff fun i hi => by
    by_cases h : i ≤ n
    · simp [trunc, h]
    · have : i = n + 1 := by omega
      subst this
      simp [trunc, ht]

/-- `ins (n + 1) t (t (n + 1))` agrees with `t` below `n + 2`. -/
theorem ins_agree (n : ℕ) (p : ℕ → Cantor) (t : Space) (hp : ∀ i < n + 1, t i = p i) :
    ∀ i < n + 2, ins (n + 1) p (t (n + 1)) i = t i := by
  intro i hi
  by_cases h : i < n + 1
  · rw [ins_lt h, hp i h]
  · have : i = n + 1 := by omega
    subst this
    rw [ins_self]

/-! ### Fibre decomposition -/

/-- A nonempty clopen set depending on the coordinates `≤ n + 1`, all of whose points have nonzero
`(n + 1)`-st term, is homeomorphic to `Space`. -/
theorem nonempty_homeomorph_of_fibre {n : ℕ} {C : Set Space} (hC : IsClopen C)
    (hne : C.Nonempty) (hdep : DependsBelow C (n + 2)) (hz : ∀ t ∈ C, t (n + 1) ≠ zero) :
    Nonempty (C ≃ₜ Space) := by
  classical
  let P : Set Space := trunc n '' C
  let O : Space → Set Space := fun p => {t | (∀ i < n + 1, t i = p i) ∧ t (n + 1) ≠ zero}
  have hO : ∀ p, IsOpen (O p) := by
    intro p
    have : O p = ⋃ k, gen (n + 1) p {c | c k = true} := by
      ext t
      simp only [O, mem_ofPred_eq, mem_iUnion]
      constructor
      · rintro ⟨h1, h2⟩
        obtain ⟨k, hk⟩ : ∃ k, t (n + 1) k ≠ zero k := by
          by_contra h
          push Not at h
          exact h2 (funext h)
        exact ⟨k, h1, by simpa [zero] using hk⟩
      · rintro ⟨k, h1, hk⟩
        exact ⟨h1, fun h => by simp [h, zero] at hk⟩
    rw [this]
    exact isOpen_iUnion fun k => isOpen_gen (punctured_coord k)
  have htrunc : ∀ t, ∀ i < n + 1, t i = trunc n t i := fun t i hi => (trunc_of_le (by omega)).symm
  obtain ⟨F, hF⟩ := hC.isClosed.isCompact.elim_finite_subcover (fun p : P => O p)
    (fun p => hO p) fun t ht => mem_iUnion.2 ⟨⟨trunc n t, t, ht, rfl⟩, htrunc t, hz t ht⟩
  -- every truncation of a point of `C` is in `F`
  have hPF : P ⊆ (F.image Subtype.val : Set Space) := by
    rintro _ ⟨t, ht, rfl⟩
    obtain ⟨p, hpF, htp⟩ := mem_iUnion₂.1 (hF ht)
    obtain ⟨s, hs, hsp⟩ := p.property
    have : (p : Space) = trunc n t := by
      funext i
      by_cases h : i ≤ n
      · rw [trunc_of_le h]
        exact (htp.1 i (by omega)).symm
      · rw [← hsp]
        simp [trunc, h]
    exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨p, hpF, this⟩)
  have hPfin : P.Finite := (F.image Subtype.val).finite_toSet.subset hPF
  -- the pieces
  let S : Space → Set Cantor := fun p => {c | ins (n + 1) p c ∈ C}
  have hSc : ∀ p, IsClopen (S p) := fun p => hC.preimage (continuous_ins (n + 1) p)
  have hpiece : ∀ p ∈ P, C ∩ {t | ∀ i < n + 1, t i = p i} = gen (n + 1) p (S p) := by
    intro p _
    ext t
    simp only [mem_inter_iff, mem_ofPred_eq, S]
    constructor
    · rintro ⟨htC, h1⟩
      exact ⟨h1, hdep.mem_iff (ins_agree n p t h1) |>.2 htC⟩
    · rintro ⟨h1, h2⟩
      exact ⟨(hdep.mem_iff (ins_agree n p t h1)).1 h2, h1⟩
  have hCeq : C = ⋃ p ∈ hPfin.toFinset, gen (n + 1) p (S p) := by
    ext t
    simp only [mem_iUnion, exists_prop, Set.Finite.mem_toFinset]
    constructor
    · intro ht
      refine ⟨trunc n t, ⟨t, ht, rfl⟩, ?_⟩
      rw [← hpiece _ ⟨t, ht, rfl⟩]
      exact ⟨ht, htrunc t⟩
    · rintro ⟨p, hp, htp⟩
      rw [← hpiece p hp] at htp
      exact htp.1
  have hI : hPfin.toFinset.Nonempty := by
    obtain ⟨t, ht⟩ := hne
    exact ⟨trunc n t, by simpa using ⟨t, ht, rfl⟩⟩
  have hd : (hPfin.toFinset : Set Space).PairwiseDisjoint fun p => gen (n + 1) p (S p) := by
    intro p hp p' hp' hpp'
    simp only [Set.Finite.coe_toFinset] at hp hp'
    obtain ⟨s, -, rfl⟩ := hp
    obtain ⟨s', -, rfl⟩ := hp'
    refine Set.disjoint_left.2 fun t ht ht' => hpp' (funext fun i => ?_)
    by_cases h : i ≤ n
    · exact (ht.1 i (by omega)).symm.trans (ht'.1 i (by omega))
    · simp [trunc, h]
  have he : ∀ p ∈ hPfin.toFinset, Nonempty (↥(gen (n + 1) p (S p)) ≃ₜ Space) := by
    intro p hp
    simp only [Set.Finite.mem_toFinset] at hp
    obtain ⟨s, hs, rfl⟩ := hp
    refine (nonempty_homeomorph_gen (n + 1) (trunc n s) (hSc _) ⟨s (n + 1), ?_⟩).map
      Homeomorph.symm
    exact (hdep.mem_iff (ins_agree n (trunc n s) s (htrunc s))).2 hs
  obtain ⟨e⟩ := nonempty_homeomorph_biUnion nonempty_homeomorph_sum_space hI hd he
  exact ⟨(Homeomorph.setCongr hCeq).trans e⟩

/-! ### The partial triangular map -/

/-- If `A` depends on the coordinates `≤ n + 1` and `V` is the set of sequences whose truncation
after `n` lies in `A`, then `A ∩ V ≃ₜ V`: on each fibre over a prefix `p`, the `(n + 1)`-st term
is moved by a homeomorphism `(S p)ᶜ ≃ₜ K` fixing `zero`, where `S p` is the fibre of `V \ A`. -/
theorem nonempty_homeomorph_inter_trunc {n : ℕ} {A : Set Space} (hA : IsClopen A)
    (hdep : DependsBelow A (n + 2)) :
    Nonempty (↥(A ∩ trunc n ⁻¹' A) ≃ₜ ↥(trunc n ⁻¹' A)) := by
  classical
  set V := trunc n ⁻¹' A with hVdef
  have hVc : IsClopen V := hA.preimage (continuous_trunc n)
  have hVdep : DependsBelow V (n + 1) := dependsBelow_preimage_trunc n
  have htr : ∀ t : Space, ∀ i < n + 1, t i = trunc n t i :=
    fun t i hi => (trunc_of_le (by omega)).symm
  -- the fibres of `V \ A`
  let S : Space → Set Cantor := fun p => {c | ins (n + 1) p c ∈ V \ A}
  have hS : ∀ p, Punctured (S p) := by
    intro p
    refine ⟨(hVc.diff hA).preimage (continuous_ins (n + 1) p), fun h => ?_⟩
    have h0 : ins (n + 1) p zero (n + 1) = zero := ins_self _ _ _
    exact h.2 ((mem_iff_trunc_mem hdep h0).2 h.1)
  choose h hh using fun p => exists_homeomorph_compl_punctured (hS p)
  let H : Space → Cantor → Cantor := fun p c => if hc : c ∈ (S p)ᶜ then h p ⟨c, hc⟩ else c
  let HI : Space → Cantor → Cantor := fun p c => ((h p).symm c : Cantor)
  have hH_HI : ∀ p c, H p (HI p c) = c := fun p c => by
    have hm : HI p c ∈ (S p)ᶜ := ((h p).symm c).property
    simp only [H, hm, dite_true, HI, Subtype.coe_eta, Homeomorph.apply_symm_apply]
  have hHI_H : ∀ p c, c ∉ S p → HI p (H p c) = c := fun p c hc => by
    have hm : c ∈ (S p)ᶜ := hc
    simp only [H, hm, dite_true, HI, Homeomorph.symm_apply_apply]
  have hH0 : ∀ p, H p zero = zero := fun p => by
    have hm : zero ∈ (S p)ᶜ := (hS p).2
    simp only [H, hm, dite_true]
    exact hh p
  have hHcont : ∀ p, ContinuousOn (H p) (S p)ᶜ := fun p => by
    rw [continuousOn_iff_continuous_domRestrict]
    have : (S p)ᶜ.domRestrict (H p) = h p := by
      funext c
      have hm : (c : Cantor) ∉ S p := c.property
      simp [H, hm]
    rw [this]
    exact (h p).continuous
  let Φ : Space → Space := fun t i => if i = n + 1 then H (trunc n t) (t (n + 1)) else t i
  let Ψ : Space → Space := fun t i => if i = n + 1 then HI (trunc n t) (t (n + 1)) else t i
  have hΦne : ∀ t i, i ≠ n + 1 → Φ t i = t i := fun t i hi => by simp [Φ, hi]
  have hΨne : ∀ t i, i ≠ n + 1 → Ψ t i = t i := fun t i hi => by simp [Ψ, hi]
  have hΦ1 : ∀ t, Φ t (n + 1) = H (trunc n t) (t (n + 1)) := fun t => by simp [Φ]
  have hΨ1 : ∀ t, Ψ t (n + 1) = HI (trunc n t) (t (n + 1)) := fun t => by simp [Ψ]
  have hΦtr : ∀ t, trunc n (Φ t) = trunc n t := fun t => funext fun i => by
    by_cases hi : i ≤ n
    · exact (trunc_of_le hi).trans ((hΦne t i (by omega)).trans (trunc_of_le hi).symm)
    · simp [trunc, hi]
  have hΨtr : ∀ t, trunc n (Ψ t) = trunc n t := fun t => funext fun i => by
    by_cases hi : i ≤ n
    · exact (trunc_of_le hi).trans ((hΨne t i (by omega)).trans (trunc_of_le hi).symm)
    · simp [trunc, hi]
  -- points of `A` lie outside the fibre of `V \ A`
  have hfib : ∀ t ∈ A, t (n + 1) ∉ S (trunc n t) := by
    intro t ht hmem
    exact hmem.2 ((hdep.mem_iff (ins_agree n (trunc n t) t (htr t))).2 ht)
  have hΦV : ∀ t ∈ V, Φ t ∈ V := fun t ht =>
    hVdep t (Φ t) (fun i hi => (hΦne t i (by omega)).symm) ht
  have hΨV : ∀ t ∈ V, Ψ t ∈ A ∩ V := by
    intro t ht
    refine ⟨?_, hVdep t (Ψ t) (fun i hi => (hΨne t i (by omega)).symm) ht⟩
    have hc : HI (trunc n t) (t (n + 1)) ∉ S (trunc n t) :=
      ((h (trunc n t)).symm (t (n + 1))).property
    have hinsV : ins (n + 1) (trunc n t) (HI (trunc n t) (t (n + 1))) ∈ V :=
      hVdep t _ (fun i hi => (htr t i hi).trans (ins_lt hi).symm) ht
    have hinsA : ins (n + 1) (trunc n t) (HI (trunc n t) (t (n + 1))) ∈ A := by
      by_contra hn
      exact hc ⟨hinsV, hn⟩
    refine hdep _ _ (fun i hi => ?_) hinsA
    by_cases hi' : i < n + 1
    · exact (ins_lt hi').trans ((htr t i hi').symm.trans (hΨne t i (by omega)).symm)
    · have : i = n + 1 := by omega
      subst this
      exact (ins_self _ _ _).trans (hΨ1 t).symm
  have hΨΦ : ∀ t ∈ A, Ψ (Φ t) = t := by
    intro t ht
    funext i
    by_cases hi : i = n + 1
    · subst hi
      rw [hΨ1, hΦtr, hΦ1, hHI_H _ _ (hfib t ht)]
    · rw [hΨne _ i hi, hΦne t i hi]
  have hΦΨ : ∀ t, Φ (Ψ t) = t := by
    intro t
    funext i
    by_cases hi : i = n + 1
    · subst hi
      rw [hΦ1, hΨtr, hΨ1, hH_HI]
    · rw [hΦne _ i hi, hΨne t i hi]
  -- preimages of generators under `Φ`, restricted to `A`
  have key : ∀ m q W, Punctured W →
      ∃ g, IsClopen g ∧ ∀ t ∈ A, (Φ t ∈ gen m q W ↔ t ∈ g) := by
    intro m q W hW
    have hpre : ∀ t : Space, (∀ i < n + 1, t i = q i) → trunc n t = trunc n q := by
      intro t ht
      funext i
      by_cases hi : i ≤ n
      · exact (trunc_of_le hi).trans ((ht i (by omega)).trans (trunc_of_le hi).symm)
      · simp [trunc, hi]
    rcases lt_trichotomy m (n + 1) with hm | rfl | hm
    · refine ⟨gen m q W, isClopen_gen hW, fun t _ => ?_⟩
      exact ((dependsBelow_gen m q W).mem_iff fun i hi => hΦne t i (by omega))
    · let W' : Set Cantor := (S (trunc n q))ᶜ ∩ H (trunc n q) ⁻¹' W
      have hW' : Punctured W' := by
        refine ⟨⟨?_, ?_⟩, ?_⟩
        · exact (hHcont _).preimage_isClosed_of_isClosed (hS _).1.compl.isClosed hW.1.isClosed
        · exact (hHcont _).isOpen_inter_preimage (hS _).1.compl.isOpen hW.1.isOpen
        · rintro ⟨-, h0⟩
          exact hW.2 (by simpa [hH0] using h0)
      refine ⟨gen (n + 1) q W', isClopen_gen hW', fun t ht => ?_⟩
      simp only [mem_gen]
      constructor
      · rintro ⟨h1, h2⟩
        have h1' : ∀ i < n + 1, t i = q i :=
          fun i hi => (hΦne t i (by omega)).symm.trans (h1 i hi)
        have hp := hpre t h1'
        rw [hΦ1, hp] at h2
        exact ⟨h1', by rw [← hp]; exact hfib t ht, h2⟩
      · rintro ⟨h1, -, h3⟩
        refine ⟨fun i hi => (hΦne t i (by omega)).trans (h1 i hi), ?_⟩
        rw [hΦ1, hpre t h1]
        exact h3
    · let q' : ℕ → Cantor := fun i => if i = n + 1 then HI (trunc n q) (q (n + 1)) else q i
      refine ⟨gen m q' W, isClopen_gen hW, fun t ht => ?_⟩
      have hmne : m ≠ n + 1 := by omega
      simp only [mem_gen, hΦne t m hmne]
      refine and_congr_left' ⟨fun h1 i hi => ?_, fun h1 i hi => ?_⟩
      · by_cases hin : i = n + 1
        · subst hin
          have h1' : ∀ j < n + 1, t j = q j :=
            fun j hj => (hΦne t j (by omega)).symm.trans (h1 j (by omega))
          have hp := hpre t h1'
          have := h1 (n + 1) hi
          rw [hΦ1, hp] at this
          simp only [q', ite_true]
          rw [← this, hHI_H _ _ (by rw [← hp]; exact hfib t ht)]
        · simp only [q', hin, ite_false]
          exact (hΦne t i hin).symm.trans (h1 i hi)
      · by_cases hin : i = n + 1
        · subst hin
          have h1' : ∀ j < n + 1, t j = q j := fun j hj => by
            have := h1 j (by omega)
            simpa [q', Nat.ne_of_lt hj] using this
          have := h1 (n + 1) hi
          simp only [q', ite_true] at this
          rw [hΦ1, hpre t h1', this, hH_HI]
        · have := h1 i hi
          simp only [q', hin, ite_false] at this
          exact (hΦne t i hin).trans this
  -- assemble
  have : CompactSpace ↥(A ∩ V) := isCompact_iff_compactSpace.1 (hA.inter hVc).isClosed.isCompact
  have hcont : Continuous fun x : ↥(A ∩ V) => Φ x := by
    refine continuous_of_isClopen_preimage fun m q W hW => ?_
    obtain ⟨g, hg, hgA⟩ := key m q W hW
    have : (fun x : ↥(A ∩ V) => Φ x) ⁻¹' gen m q W = Subtype.val ⁻¹' g := by
      ext x
      exact hgA x x.property.1
    rw [this]
    exact hg.preimage continuous_subtypeVal
  let e : ↥(A ∩ V) ≃ ↥V :=
    { toFun := fun x => ⟨Φ x, hΦV x x.property.2⟩
      invFun := fun t => ⟨Ψ t, hΨV t t.property⟩
      left_inv := fun x => Subtype.ext (hΨΦ x x.property.1)
      right_inv := fun t => Subtype.ext (hΦΨ t) }
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := e) (hcont.subtype_mk _)⟩

/-! ### The induction -/

/-- Every nonempty clopen set depending on the coordinates `≤ n` is homeomorphic to `Space`. -/
theorem nonempty_homeomorph_of_dependsBelow (n : ℕ) :
    ∀ {A : Set Space}, IsClopen A → A.Nonempty → DependsBelow A (n + 1) →
      Nonempty (A ≃ₜ Space) := by
  induction n with
  | zero =>
    intro A hA hne hdep
    let U : Set Cantor := {c | headPoint c ∈ A}
    have hU : IsClopen U := hA.preimage continuous_headPoint
    have hAU : A = gen 0 (fun _ => zero) U := by
      ext t
      simp only [mem_gen, Nat.not_lt_zero, IsEmpty.forall_iff, implies_true, true_and, U,
        mem_ofPred_eq]
      exact hdep.mem_iff fun i hi => by
        have : i = 0 := by omega
        subst this
        simp [headPoint]
    obtain ⟨t, ht⟩ := hne
    obtain ⟨e⟩ := nonempty_homeomorph_gen 0 (fun _ => zero) hU ⟨t 0, by
      rw [hAU] at ht
      exact ht.2⟩
    exact ⟨(Homeomorph.setCongr hAU).trans e.symm⟩
  | succ n ih =>
    intro A hA hne hdep
    set V := trunc n ⁻¹' A with hVdef
    have hVc : IsClopen V := hA.preimage (continuous_trunc n)
    have hVdep : DependsBelow V (n + 1) := dependsBelow_preimage_trunc n
    have hAV : ∀ t : Space, t (n + 1) = zero → (t ∈ A ↔ t ∈ V) :=
      fun t h0 => mem_iff_trunc_mem hdep h0
    by_cases hV : V.Nonempty
    · obtain ⟨eV⟩ := ih hVc hV hVdep
      obtain ⟨eE⟩ := nonempty_homeomorph_inter_trunc hA hdep
      by_cases hG : (A \ V).Nonempty
      · have hGdep : DependsBelow (A \ V) (n + 2) := fun x y hxy hx =>
          ⟨hdep x y hxy hx.1, fun hy => hx.2 (hVdep y x (fun i hi => (hxy i (by omega)).symm) hy)⟩
        obtain ⟨eG⟩ := nonempty_homeomorph_of_fibre (hA.diff hVc) hG hGdep
          fun t ht h0 => ht.2 ((hAV t h0).1 ht.1)
        have hdisj : Disjoint (A ∩ V) (A \ V) :=
          Set.disjoint_left.2 fun t ht ht' => ht'.2 ht.2
        obtain ⟨e⟩ := nonempty_homeomorph_union nonempty_homeomorph_sum_space hdisj
          ⟨eE.trans eV⟩ ⟨eG⟩
        exact ⟨(Homeomorph.setCongr (Set.inter_union_sdiff A V).symm).trans e⟩
      · have hAV' : A = A ∩ V := by
          refine (Set.inter_eq_left.2 fun t ht => ?_).symm
          by_contra h
          exact hG ⟨t, ht, h⟩
        exact ⟨(Homeomorph.setCongr hAV').trans (eE.trans eV)⟩
    · exact nonempty_homeomorph_of_fibre hA hne hdep fun t ht h0 => hV ⟨t, (hAV t h0).1 ht⟩

/-- Every nonempty clopen subset of van Mill's space is homeomorphic to the whole space. -/
theorem nonempty_homeomorph_of_isClopen {A : Set Space} (hA : IsClopen A) (hne : A.Nonempty) :
    Nonempty (A ≃ₜ Space) := by
  obtain ⟨N, hN⟩ := exists_dependsBelow_of_isClopen hA
  exact nonempty_homeomorph_of_dependsBelow N hA hne (hN.mono (Nat.le_succ N))

end TopologyByExample.VanMillEberlein

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.VanMillEberlein.Homogeneous
section _Consolidated_004

/-!
# Van Mill's space is homogeneous

Every point `s` has a strictly decreasing sequence of clopen neighbourhoods `nbhdSeq s k`, starting
at the whole space and forming a neighbourhood base (first countability, zero-dimensionality and
the absence of isolated points). Each annulus `nbhdSeq s k \ nbhdSeq s (k + 1)` is a nonempty
clopen set, hence homeomorphic to the whole space. Gluing homeomorphisms between corresponding
annuli at two points gives an autohomeomorphism carrying one point to the other (van Mill's
argument for first-countable, zero-dimensional, strongly homogeneous spaces).

## Main declarations

* `VanMillEberlein.homogeneousSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.VanMillEberlein

/-- Finite intersections of the countable family of neighbourhoods `localNbhd s`. -/
noncomputable def basicNbhd (s : Space) (k : ℕ) : Set Space :=
  ⋂ j ∈ Finset.range k, localNbhd s (Nat.unpair j).1 (Nat.unpair j).2

theorem isClopen_basicNbhd (s : Space) (k : ℕ) : IsClopen (basicNbhd s k) :=
  isClopen_biInter_finset fun _ _ => isClopen_localNbhd _ _ _

theorem mem_basicNbhd (s : Space) (k : ℕ) : s ∈ basicNbhd s k :=
  mem_iInter₂.2 fun _ _ => mem_localNbhd _ _ _

theorem basicNbhd_zero (s : Space) : basicNbhd s 0 = univ := by
  simp [basicNbhd]

theorem basicNbhd_anti (s : Space) : Antitone (basicNbhd s) := fun _ _ hab =>
  biInter_subset_biInter_left (Finset.coe_subset.2 (Finset.range_subset_range.2 hab))

theorem exists_basicNbhd_subset {s : Space} {U : Set Space} (hU : U ∈ 𝓝 s) :
    ∃ k, basicNbhd s k ⊆ U := by
  rw [nhds_eq_iInf_localNbhd] at hU
  obtain ⟨I, hIfin, hIU⟩ := (hasBasis_iInf_principal_finite _).mem_iff.1 hU
  obtain ⟨M, hM⟩ := (hIfin.image fun p : ℕ × ℕ => Nat.pair p.1 p.2).bddAbove
  refine ⟨M + 1, fun t ht => hIU (mem_iInter₂.2 fun p hp => ?_)⟩
  have hlt : Nat.pair p.1 p.2 < M + 1 := Nat.lt_succ_of_le (hM ⟨p, hp, rfl⟩)
  have := mem_iInter₂.1 ht (Nat.pair p.1 p.2) (Finset.mem_range.2 hlt)
  simpa [Nat.unpair_pair] using this

theorem exists_gt_basicNbhd_diff_nonempty (s : Space) (j : ℕ) :
    ∃ j', j < j' ∧ basicNbhd s j' ⊆ basicNbhd s j ∧ (basicNbhd s j \ basicNbhd s j').Nonempty := by
  obtain ⟨z, hz, hzs⟩ :=
    exists_ne_mem_of_isOpen (isClopen_basicNbhd s j).isOpen (mem_basicNbhd s j)
  obtain ⟨k, hk⟩ := exists_basicNbhd_subset
    (isOpen_compl_singleton.mem_nhds (mem_compl_singleton_iff.2 hzs.symm) : {z}ᶜ ∈ 𝓝 s)
  refine ⟨max k (j + 1), by omega, basicNbhd_anti s (by omega), z, hz, fun h => ?_⟩
  exact hk (basicNbhd_anti s (le_max_left _ _) h) rfl

/-- A strictly increasing sequence of indices. -/
noncomputable def nbhdIdx (s : Space) : ℕ → ℕ
  | 0 => 0
  | k + 1 => Classical.choose (exists_gt_basicNbhd_diff_nonempty s (nbhdIdx s k))

theorem nbhdIdx_succ_spec (s : Space) (k : ℕ) :
    nbhdIdx s k < nbhdIdx s (k + 1) ∧ basicNbhd s (nbhdIdx s (k + 1)) ⊆ basicNbhd s (nbhdIdx s k) ∧
      (basicNbhd s (nbhdIdx s k) \ basicNbhd s (nbhdIdx s (k + 1))).Nonempty :=
  Classical.choose_spec (exists_gt_basicNbhd_diff_nonempty s (nbhdIdx s k))

theorem le_nbhdIdx (s : Space) (k : ℕ) : k ≤ nbhdIdx s k := by
  induction k with
  | zero => exact Nat.zero_le _
  | succ k ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (nbhdIdx_succ_spec s k).1)

/-- A strictly decreasing clopen neighbourhood base at `s`, starting at the whole space. -/
noncomputable def nbhdSeq (s : Space) (k : ℕ) : Set Space := basicNbhd s (nbhdIdx s k)

theorem nbhdSeq_zero (s : Space) : nbhdSeq s 0 = univ := basicNbhd_zero s

theorem nbhdSeq_anti (s : Space) : Antitone (nbhdSeq s) :=
  antitone_nat_of_succ_le fun k => (nbhdIdx_succ_spec s k).2.1

theorem isClopen_nbhdSeq (s : Space) (k : ℕ) : IsClopen (nbhdSeq s k) :=
  isClopen_basicNbhd s _

theorem mem_nbhdSeq (s : Space) (k : ℕ) : s ∈ nbhdSeq s k := mem_basicNbhd s _

theorem exists_nbhdSeq_subset {s : Space} {U : Set Space} (hU : U ∈ 𝓝 s) :
    ∃ k, nbhdSeq s k ⊆ U := by
  obtain ⟨k, hk⟩ := exists_basicNbhd_subset hU
  exact ⟨k, (basicNbhd_anti s (le_nbhdIdx s k)).trans hk⟩

theorem nonempty_homeomorph_annulus (s : Space) (k : ℕ) :
    Nonempty (↥(nbhdSeq s k \ nbhdSeq s (k + 1)) ≃ₜ Space) :=
  nonempty_homeomorph_of_isClopen ((isClopen_nbhdSeq s k).diff (isClopen_nbhdSeq s (k + 1)))
    (nbhdIdx_succ_spec s k).2.2

/-- Van Mill's space is homogeneous. -/
instance homogeneousSpace : HomogeneousSpace Space := by
  refine ⟨fun x y => ?_⟩
  have hf : ∀ k, Nonempty (↥(nbhdSeq x k \ nbhdSeq x (k + 1)) ≃ₜ
      ↥(nbhdSeq y k \ nbhdSeq y (k + 1))) := fun k => by
    obtain ⟨ex⟩ := nonempty_homeomorph_annulus x k
    obtain ⟨ey⟩ := nonempty_homeomorph_annulus y k
    exact ⟨ex.trans ey.symm⟩
  exact exists_homeomorph_of_annuli (nbhdSeq_zero x) (nbhdSeq_zero y) (nbhdSeq_anti x)
    (nbhdSeq_anti y) (isClopen_nbhdSeq x) (mem_nbhdSeq x) (mem_nbhdSeq y)
    (fun _ hU => exists_nbhdSeq_subset hU) (fun _ hU => exists_nbhdSeq_subset hU)
    fun k => (hf k).some

end TopologyByExample.VanMillEberlein

end
end _Consolidated_004
