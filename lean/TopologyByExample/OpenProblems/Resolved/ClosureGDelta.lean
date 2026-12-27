/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.Instances.ZMod
import TopologyByExample.Spaces.BranchLimits
import TopologyByExample.Spaces.OmegaOne

/-!
# A Fréchet–Urysohn group with a union of `G_δ` sets whose closure is not a `G_δ` set

We construct a subgroup `A` of a power of the group with two elements. All members of `A` have
countable supports, so `A` is a Fréchet–Urysohn space. The coordinates are the pairs `p = (n, s)` of
a natural number and a finite set of natural numbers, and two copies of `ω₁`. A set `v` of natural
numbers has the value `1` at `(n, s)` if `v` and `s` have the same members below `n`, and the value
`0` otherwise. The first two coordinates of the members of `A` are in the span of the values of the
finite sets, with zeros on the first copy of `ω₁`, and of the values of infinite sets `v d`, with a
single `1` on the first copy of `ω₁` at a coordinate `γ`. Here `d = (k, γ)`, where `k n q` is a
natural number for each `n` and each finite set `q`, and `v d` is such that for every `n` there is a
`q` with the same members below `k n q`. The sets `v d` can be chosen to be different, and then the
countably many coordinates `p` determine the first copy of `ω₁`.

Let `E` be the set of the members of `A` for which no `γ` is in the supports on both copies of `ω₁`.
It is closed and a union of `G_δ` sets. If open sets `U n` contain `E`, let `k n q` describe a basic
neighbourhood of the point of the finite set `q` in `U n`, and let `γ` be an index that is not used
by these neighbourhoods. The point of `(k, γ)` with a single `1` on the second copy of `ω₁` at `γ`
is in all sets `U n` and not in `E`. So `E` is not a `G_δ` set.

This refutes TBE-OP-3954, a question of Tkachenko (Problem L31 in *Problems from Topology
Proceedings*, edited by Pearl).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ClosureGDelta

/-! ### Countable supports -/

section Support

variable {I : Type}

/-- A point in the closure of a set of functions with countable supports is a limit of a sequence in
the set. -/
private theorem exists_seq {S : Set (I → ZMod 2)} (hS : ∀ f ∈ S, {i | f i ≠ 0}.Countable)
    {x : I → ZMod 2} (hx : x ∈ closure S) (hxc : {i | x i ≠ 0}.Countable) :
    ∃ s : ℕ → I → ZMod 2, (∀ n, s n ∈ S) ∧ Tendsto s atTop (𝓝 x) := by
  classical
  have h (F : Finset I) : ∃ a ∈ S, ∀ i ∈ F, a i = x i := by
    obtain ⟨a, ha, haS⟩ := mem_closure_iff.1 hx (⋂ i ∈ F, (fun z ↦ z i) ⁻¹' {x i})
      (isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (continuous_apply i))
      (mem_iInter₂.2 fun _ _ ↦ rfl)
    exact ⟨a, haS, fun i hi ↦ mem_iInter₂.1 ha i hi⟩
  choose a haS hax using h
  -- a countable set of coordinates that contains the supports of the chosen functions
  let T : ℕ → Set I := fun n ↦ Nat.rec (motive := fun _ ↦ Set I) {i | x i ≠ 0}
    (fun _ T ↦ T ∪ ⋃ F : Finset T, {i | a (F.map (Embedding.subtype (· ∈ T))) i ≠ 0}) n
  have hTs (n : ℕ) : T (n + 1) = T n ∪ ⋃ F : Finset {x // x ∈ T n},
    {i | a (F.map (Embedding.subtype (· ∈ T n))) i ≠ 0} := by rfl
  have hTm : Monotone T := monotone_nat_of_le_succ fun n ↦ (hTs n) ▸ subset_union_left
  have hTc (n) : (T n).Countable := by
    induction n with
    | zero => exact hxc
    | succ n ih =>
      have : Countable {x // x ∈ T n} := ih.to_subtype
      have h1 : (⋃ F : Finset {x // x ∈ T n},
          {i | a (F.map (Embedding.subtype (· ∈ T n))) i ≠ 0}).Countable :=
        countable_iUnion fun F ↦ hS _ (haS _)
      exact (hTs n) ▸ ih.union h1
  have hF (F : Finset I) (hF : ∀ i ∈ F, i ∈ ⋃ n, T n) : ∃ n, ∀ i ∈ F, i ∈ T n := by
    induction F using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | insert i F _ ih =>
      obtain ⟨n, hn⟩ := ih fun j hj ↦ hF j (Finset.mem_insert_of_mem hj)
      obtain ⟨m, hm⟩ := mem_iUnion.1 (hF i (Finset.mem_insert_self i F))
      refine ⟨max m n, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.1 hj with rfl | hj
      · exact hTm (le_max_left _ _) hm
      · exact hTm (le_max_right _ _) (hn j hj)
  have hsupp (F : Finset I) (hF' : ∀ i ∈ F, i ∈ ⋃ n, T n) (i) (hi : i ∉ ⋃ n, T n) :
      a F i = 0 := by
    by_contra h
    obtain ⟨n, hn⟩ := hF F hF'
    have := Classical.decPred (· ∈ T n)
    have h1 : (F.subtype (· ∈ T n)).map (Embedding.subtype (· ∈ T n)) = F :=
      Finset.subtype_map_of_mem (p := (· ∈ T n)) hn
    have h2 : i ∈ ⋃ F : Finset {x // x ∈ T n},
        {i | a (F.map (Embedding.subtype (· ∈ T n))) i ≠ 0} :=
      mem_iUnion.2 ⟨F.subtype (· ∈ T n), by rw [mem_ofPred_eq, h1]; exact h⟩
    exact hi (mem_iUnion.2 ⟨n + 1, (hTs n) ▸ .inr h2⟩)
  have hTc' : (⋃ n, T n).Countable := countable_iUnion hTc
  obtain ⟨g, hg⟩ := countable_iff_exists_injOn.1 hTc'
  have hfin (n : ℕ) : {i | i ∈ ⋃ n, T n ∧ g i < n}.Finite := by
    refine Finite.of_finite_image ((finite_Iio n).subset ?_) (hg.mono fun i hi ↦ hi.1)
    rintro _ ⟨i, hi, rfl⟩
    exact hi.2
  refine ⟨fun n ↦ a (hfin n).toFinset, fun n ↦ haS _, tendsto_pi_nhds.2 fun i ↦ ?_⟩
  by_cases hi : i ∈ ⋃ n, T n
  · refine tendsto_nhds_of_eventually_eq ?_
    filter_upwards [eventually_gt_atTop (g i)] with n hn
    exact hax _ i ((hfin n).mem_toFinset.2 ⟨hi, hn⟩)
  · have h0 : x i = 0 := by
      by_contra h
      exact hi (mem_iUnion.2 ⟨0, h⟩)
    rw [h0]
    exact tendsto_const_nhds.congr fun n ↦
      (hsupp _ (fun j hj ↦ ((hfin n).mem_toFinset.1 hj).1) i hi).symm

end Support

/-! ### The infinite sets -/

/-- The sets `v` that agree for every `n` with some finite set `q` below `k n q`. -/
private def Good (k : ℕ → Finset ℕ → ℕ) : Set (Set ℕ) :=
  {v | v.Infinite ∧ ∀ n, ∃ q : Finset ℕ, ∀ i < k n q, i ∈ v ↔ i ∈ q}

private theorem continuum_le (k : ℕ → Finset ℕ → ℕ) : 𝔠 ≤ #(Good k) := by
  classical
  let m : ℕ → ℕ := fun n ↦ Nat.rec 0
    (fun n a ↦ a + 1 + (Finset.range (a + 1)).powerset.sup (k n)) n
  have hms (n) : m (n + 1) = m n + 1 + (Finset.range (m n + 1)).powerset.sup (k n) := rfl
  have hm : StrictMono m := strictMono_nat_of_lt_succ fun n ↦ by rw [hms]; omega
  let c (e : ℕ → Bool) (j : ℕ) : ℕ := 2 * j + (e j).toNat
  have hc (e e' : ℕ → Bool) (i j : ℕ) (h : c e i = c e' j) : i = j ∧ e i = e' j := by
    have h1 := Bool.toNat_lt (e i)
    have h2 := Bool.toNat_lt (e' j)
    have h3 : 2 * i + (e i).toNat = 2 * j + (e' j).toNat := h
    have h4 : (e i).toNat = (e' j).toNat := by omega
    exact ⟨by omega, by cases h5 : e i <;> cases h6 : e' j <;> simp [h5, h6] at h4 ⊢⟩
  let v (e : ℕ → Bool) : Set ℕ := range fun j ↦ m (c e j)
  have hv (e) : v e ∈ Good k := by
    refine ⟨infinite_range_of_injective fun i j h ↦ (hc e e i j (hm.injective h)).1, fun n ↦ ?_⟩
    refine ⟨(Finset.range (m n + 1)).filter (· ∈ v e), fun i hi ↦ ?_⟩
    rw [Finset.mem_filter, Finset.mem_range]
    refine ⟨fun h ↦ ⟨?_, h⟩, fun h ↦ h.2⟩
    have h1 : i < m (n + 1) := by
      refine hi.trans_le ?_
      rw [hms]
      exact (Finset.le_sup (f := k n) (Finset.mem_powerset.2 (Finset.filter_subset _ _))).trans
        (Nat.le_add_left _ _)
    obtain ⟨j, rfl⟩ := h
    exact Nat.lt_succ_of_le (hm.monotone (Nat.lt_succ_iff.1 (hm.lt_iff_lt.1 h1)))
  have hinj : Injective fun e ↦ (⟨v e, hv e⟩ : Good k) := fun e e' h ↦ funext fun j ↦ by
    have h0 : v e = v e' := congrArg Subtype.val h
    have h1 : m (c e j) ∈ v e' := h0 ▸ mem_range_self j
    obtain ⟨i, hi⟩ := h1
    obtain ⟨rfl, h2⟩ := hc e' e i j (hm.injective hi)
    exact h2.symm
  calc 𝔠 = #(ℕ → Bool) := by simp
    _ ≤ _ := Cardinal.mk_le_of_injective hinj

/-- The indices of the infinite sets. -/
private abbrev D : Type := (ℕ → Finset ℕ → ℕ) × OmegaOne

private theorem mk_D_le : #D ≤ 𝔠 := by
  have h1 : #(ℕ → Finset ℕ → ℕ) = 𝔠 := by simp
  have h2 : #OmegaOne ≤ 𝔠 := by
    have : #OmegaOne = Cardinal.aleph 1 := by
      simp [OmegaOne]
    exact this.trans_le Cardinal.aleph_one_le_continuum
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, h1]
  exact (mul_le_mul_right h2 _).trans_eq Cardinal.continuum_mul_self

private theorem exists_choice : ∃ v : D → Set ℕ, Injective v ∧ ∀ d, v d ∈ Good d.1 :=
  exists_injective_mem_of_continuum mk_D_le _ fun d ↦ continuum_le d.1

/-- The chosen infinite sets. -/
private noncomputable def v : D → Set ℕ := exists_choice.choose

private theorem v_injective : Injective v := exists_choice.choose_spec.1

private theorem v_mem (d : D) : v d ∈ Good d.1 := exists_choice.choose_spec.2 d

/-! ### The generators -/

/-- The indices of the generators. -/
private abbrev T : Type := Finset ℕ ⊕ D

/-- The set of natural numbers that belongs to an index. -/
private noncomputable def val : T → Set ℕ := Sum.elim (fun q ↦ q) v

private theorem val_injective : Injective val := by
  refine Finset.coe_injective.sumElim v_injective fun q d h ↦ (v_mem d).1 ?_
  rw [← h]
  exact q.finite_toSet

open scoped Classical in
/-- The values of a set of natural numbers. -/
private noncomputable def ev (u : Set ℕ) (p : ℕ × Finset ℕ) : ZMod 2 :=
  if ∀ i < p.1, i ∈ u ↔ i ∈ p.2 then 1 else 0

open scoped Classical in
/-- The part of a generator on the first copy of `ω₁`. -/
private noncomputable def tag : T → OmegaOne → ZMod 2 :=
  Sum.elim (fun _ ↦ 0) fun d ↦ Pi.single d.2 1

/-- The generators. -/
private noncomputable def w (t : T) : (ℕ × Finset ℕ) ⊕ OmegaOne → ZMod 2 :=
  Sum.elim (ev (val t)) (tag t)

/-- The linear combinations of the generators. -/
private noncomputable def L : (T →₀ ZMod 2) →ₗ[ZMod 2] ((ℕ × Finset ℕ) ⊕ OmegaOne → ZMod 2) :=
  Finsupp.linearCombination (ZMod 2) w

private theorem L_apply (c : T →₀ ZMod 2) (i) : L c i = ∑ t ∈ c.support, c t * w t i := by
  simp [L, Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_apply]

private theorem L_single (t : T) : L (Finsupp.single t 1) = w t := by
  simp [L]

private theorem countable_L (c : T →₀ ZMod 2) : {γ | L c (.inr γ) ≠ 0}.Countable := by
  refine (c.support.countable_toSet.biUnion (t := fun t _ ↦ {γ | tag t γ ≠ 0})
    fun t _ ↦ ?_).mono fun γ hγ ↦ ?_
  · rcases t with q | d
    · simp [tag]
    · refine (countable_singleton d.2).mono fun γ hγ ↦ ?_
      by_contra h
      exact hγ (Pi.single_eq_of_ne h _)
  · rw [mem_ofPred_eq, L_apply] at hγ
    obtain ⟨t, ht, h⟩ := Finset.exists_ne_zero_of_sum_ne_zero hγ
    exact mem_iUnion₂.2 ⟨t, ht, fun h' ↦ h (mul_eq_zero_of_right _ h')⟩

private theorem eq_zero {c : T →₀ ZMod 2} (h : ∀ p, L c (.inl p) = 0) : c = 0 := by
  classical
  by_contra hc
  obtain ⟨t₀, ht₀⟩ := Finsupp.support_nonempty_iff.2 hc
  have h1 (t : T) : ∃ i, t ≠ t₀ → ¬ (i ∈ val t ↔ i ∈ val t₀) := by
    by_contra! h'
    exact (h' 0).1 (val_injective (Set.ext fun i ↦ (h' i).2))
  choose i hi using h1
  let n := c.support.sup i + 1
  have h2 := h (n, (Finset.range n).filter (· ∈ val t₀))
  rw [L_apply, Finset.sum_eq_single t₀] at h2
  · refine (Finsupp.mem_support_iff.1 ht₀) ?_
    rwa [w, Sum.elim_inl, ev, ite_eq_left fun j hj ↦ by simp [show j < n from hj], mul_one] at h2
  · intro t ht htt
    refine mul_eq_zero_of_right _ (ite_eq_right fun h' ↦ hi t htt ?_)
    have h3 : i t < n := Nat.lt_succ_of_le (Finset.le_sup ht)
    have := h' (i t) h3
    rwa [Finset.mem_filter, Finset.mem_range, and_iff_right h3] at this
  · exact fun h' ↦ absurd ht₀ h'

/-! ### The group -/

/-- The coordinates of the group. -/
private abbrev I : Type := ((ℕ × Finset ℕ) ⊕ OmegaOne) ⊕ OmegaOne

/-- The group. -/
private def A : AddSubgroup (I → ZMod 2) where
  carrier := {f | (∃ c, L c = f ∘ .inl) ∧ {γ | f (.inr γ) ≠ 0}.Countable}
  zero_mem' := ⟨⟨0, map_zero _⟩, by simp⟩
  add_mem' := by
    rintro f g ⟨⟨c, hc⟩, hf⟩ ⟨⟨d, hd⟩, hg⟩
    refine ⟨⟨c + d, by rw [map_add, hc, hd]; rfl⟩, (hf.union hg).mono fun γ hγ ↦ ?_⟩
    by_contra h
    rw [mem_union, not_or, mem_ofPred_eq, mem_ofPred_eq, not_not, not_not] at h
    exact hγ (by rw [Pi.add_apply, h.1, h.2, add_zero])
  neg_mem' := by
    rintro f ⟨⟨c, hc⟩, hf⟩
    exact ⟨⟨-c, by rw [map_neg, hc]; rfl⟩, by simpa using hf⟩

private theorem countable_support (f : A) : {i | f.val i ≠ 0}.Countable := by
  obtain ⟨f, ⟨c, hc⟩, hf⟩ := f
  have h1 := countable_L c
  rw [hc] at h1
  refine ((countable_range (.inl ∘ .inl)).union ((h1.image (.inl ∘ .inr)).union
    (hf.image .inr))).mono ?_
  rintro ((p | γ) | γ) hγ
  · exact .inl ⟨p, rfl⟩
  · exact .inr (.inl ⟨γ, hγ, rfl⟩)
  · exact .inr (.inr ⟨γ, hγ, rfl⟩)

private theorem isKSpace : IsKSpace A := by
  intro F hF
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  have hx' : x.val ∈ closure (Subtype.val '' F) :=
    image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem _ hx)
  obtain ⟨s, hs, hsx⟩ := exists_seq (by rintro _ ⟨f, -, rfl⟩; exact countable_support f) hx'
    (countable_support x)
  choose s' hs' hss using hs
  have hs'x : Tendsto s' atTop (𝓝 x) :=
    tendsto_subtype_rng.2 (hsx.congr fun n ↦ (hss n).symm)
  let K := insert x (range s')
  let u : ℕ → K := fun n ↦ ⟨s' n, mem_insert_of_mem _ (mem_range_self n)⟩
  have hu : Tendsto u atTop (𝓝 ⟨x, mem_insert _ _⟩) := tendsto_subtype_rng.2 hs'x
  exact (hF K hs'x.isCompact_insert_range).mem_of_tendsto hu (Eventually.of_forall hs')

/-- The countably many coordinates in the first part determine the coordinates in the second. -/
private theorem ext_tag {f g : A} (h : ∀ p, f.val (.inl (.inl p)) = g.val (.inl (.inl p))) (γ) :
    f.val (.inl (.inr γ)) = g.val (.inl (.inr γ)) := by
  obtain ⟨c, hc⟩ := f.property.1
  obtain ⟨d, hd⟩ := g.property.1
  have h1 : c - d = 0 := eq_zero fun p ↦ by
    rw [map_sub, hc, hd]
    exact sub_eq_zero.2 (h p)
  have h2 : f.val ∘ .inl = g.val ∘ .inl := by rw [← hc, ← hd, sub_eq_zero.1 h1]
  exact congrFun h2 (.inr γ)

/-- The elements whose supports on the copies of `ω₁` are disjoint. -/
private def E : Set A := {f | ∀ γ, f.val (.inl (.inr γ)) = 0 ∨ f.val (.inr γ) = 0}

private theorem isClosed_eq_apply (i : I) (a : ZMod 2) : IsClosed {f : A | f.val i = a} :=
  isClosed_singleton.preimage ((continuous_apply i).comp continuous_subtypeVal)

private theorem isOpen_eq_apply (i : I) (a : ZMod 2) : IsOpen {f : A | f.val i = a} := by
  have h : Continuous fun f : A ↦ f.val i := (continuous_apply i).comp continuous_subtypeVal
  exact (isOpen_discrete {a}).preimage h

private theorem isClosed_E : IsClosed E := by
  have : E = ⋂ γ, ({f : A | f.val (.inl (.inr γ)) = 0} ∪ {f : A | f.val (.inr γ) = 0}) := by
    ext f
    simp [E]
  rw [this]
  exact isClosed_iInter fun γ ↦ (isClosed_eq_apply _ _).union (isClosed_eq_apply _ _)

private theorem exists_isGδ {f : A} (hf : f ∈ E) : ∃ G : Set A, IsGδ G ∧ f ∈ G ∧ G ⊆ E := by
  let S : Set OmegaOne := {γ | f.val (.inl (.inr γ)) ≠ 0}
  have hS : S.Countable := (countable_support f).preimage (Sum.inl_injective.comp Sum.inr_injective)
  refine ⟨(⋂ p, {g : A | g.val (.inl (.inl p)) = f.val (.inl (.inl p))}) ∩
    ⋂ γ ∈ S, {g : A | g.val (.inr γ) = 0}, ?_, ⟨?_, ?_⟩, fun g hg γ ↦ ?_⟩
  · exact (IsGδ.iInter_of_isOpen fun p ↦ isOpen_eq_apply _ _).inter
      (IsGδ.biInter_of_isOpen hS fun γ _ ↦ isOpen_eq_apply _ _)
  · exact mem_iInter.2 fun _ ↦ rfl
  · exact mem_iInter₂.2 fun γ hγ ↦ (hf γ).resolve_left hγ
  · by_cases hγ : γ ∈ S
    · exact .inr (mem_iInter₂.1 hg.2 γ hγ)
    · exact .inl ((ext_tag (mem_iInter.1 hg.1) γ).trans (not_not.1 hγ))

/-- The point of an index with a given second part. -/
private noncomputable def pt (t : T) (s : OmegaOne → ZMod 2) (hs : {γ | s γ ≠ 0}.Countable) : A :=
  ⟨Sum.elim (w t) s, ⟨.single t 1, L_single t⟩, hs⟩

private theorem not_isGδ_E : ¬ IsGδ E := by
  classical
  intro h
  obtain ⟨U, hU, hEU⟩ := isGδ_iff_eq_iInter_nat.1 h
  have h1 (n : ℕ) (q : Finset ℕ) : ∃ J : Finset I, ∀ g : A,
      (∀ i ∈ J, g.val i = (pt (.inl q) 0 (by simp)).val i) → g ∈ U n := by
    have h2 : pt (.inl q) 0 (by simp) ∈ U n := by
      refine mem_iInter.1 (hEU ▸ ?_ : _ ∈ ⋂ n, U n) n
      exact fun γ ↦ .inr rfl
    obtain ⟨V, hV, hVU⟩ := isOpen_induced_iff.1 (hU n)
    rw [← hVU] at h2
    obtain ⟨J, u, hu, hJ⟩ := isOpen_pi_iff.1 hV _ h2
    refine ⟨J, fun g hg ↦ hVU ▸ hJ fun i hi ↦ ?_⟩
    rw [hg i hi]
    exact (hu i hi).2
  choose J hJ using h1
  let size : I → ℕ := Sum.elim (Sum.elim Prod.fst fun _ ↦ 0) fun _ ↦ 0
  let k (n : ℕ) (q : Finset ℕ) : ℕ := (J n q).sup size
  let ind : I → Option OmegaOne := Sum.elim (Sum.elim (fun _ ↦ none) some) some
  have hC : (⋃ n, ⋃ q, {γ | some γ ∈ (J n q).image ind}).Countable :=
    countable_iUnion fun n ↦ countable_iUnion fun q ↦
      ((J n q).image ind).countable_toSet.preimage (Option.some_injective _)
  obtain ⟨γ, hγ⟩ := (ne_univ_iff_exists_notMem _).1 fun h ↦
    not_countable_univ (α := OmegaOne) (h ▸ hC)
  have hγ' (n q) (i) (hi : i ∈ J n q) : ind i ≠ some γ := fun h ↦
    hγ (mem_iUnion₂.2 ⟨n, q, Finset.mem_image.2 ⟨i, hi, h⟩⟩)
  let x : A := pt (.inr (k, γ)) (Pi.single γ 1) ((countable_singleton γ).mono fun δ hδ ↦ by
    by_contra h
    exact hδ (Pi.single_eq_of_ne h _))
  have hx : x ∉ E := fun h ↦ by
    rcases h γ with h | h
    · change (Pi.single γ 1 : OmegaOne → ZMod 2) γ = 0 at h
      rw [Pi.single_eq_same] at h
      exact one_ne_zero h
    · change (Pi.single γ 1 : OmegaOne → ZMod 2) γ = 0 at h
      rw [Pi.single_eq_same] at h
      exact one_ne_zero h
  refine hx (hEU ▸ mem_iInter.2 fun n ↦ ?_)
  obtain ⟨q, hq⟩ := (v_mem (k, γ)).2 n
  refine hJ n q x ?_
  rintro ((p | δ) | δ) hi
  · change ev (v (k, γ)) p = ev q p
    have h2 : p.1 ≤ k n q := Finset.le_sup (f := size) hi
    simp only [ev]
    congr 1
    exact propext (forall₂_congr fun i hi ↦ by rw [hq i (hi.trans_le h2), Finset.mem_coe])
  · exact Pi.single_eq_of_ne (fun h ↦ hγ' n q _ hi (congrArg some h)) _
  · exact Pi.single_eq_of_ne (fun h ↦ hγ' n q _ hi (congrArg some h)) _

/-- TBE-OP-3954 is false: there is a Hausdorff topological group that is a `k`-space, and a closed
subset that is a union of `G_δ` sets and not a `G_δ` set. -/
public theorem op3954 : ¬ PearlTopologyProceedings1.PearlL31ClosureOfGDeltaSigmaInKGroupIsGDelta :=
  fun h ↦ not_isGδ_E <| by
    have := h (Multiplicative A) E inferInstance inferInstance isKSpace fun _ ↦ exists_isGδ
    exact isClosed_E.closure_eq ▸ this

end TopologyByExample.OpenProblems.Resolved.ClosureGDelta
