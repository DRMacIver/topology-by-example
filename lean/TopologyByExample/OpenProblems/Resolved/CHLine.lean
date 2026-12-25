/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CHLineData
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Bases

/-!
# A refinement of the real line with hereditarily separable finite powers

The neighbourhoods chosen in the preceding file are the base of a zero-dimensional Hausdorff
topology on the real line, which is finer than the usual topology. Every finite power of this space
is hereditarily separable.

For the proof let `A` be a set of `n`-tuples. We split `A` according to the colours of the
coordinates, the equalities between them, and the values of those coordinates that are in a
countable set `N` of real numbers. In each part we choose a countable subset that is dense in the
part for the usual topology. The set `N` can be chosen so large that it contains all indices and
coordinates of these countable sets. Then their union is dense in `A` for the new topology. This is
shown by treating the coordinates outside `N` one after the other in the chosen well-order.

This is a variant of a construction of Juhász, Kunen and Rudin.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CHLine

variable {Sees : ℕ → ℕ → Prop} (d : Data Sees)

/-- The refined line. -/
@[nolint unusedArguments]
def Line (_ : Data Sees) : Type := ℝ

/-- The real number of a point. -/
def val : Line d → ℝ := id

/-- The point of a real number. -/
def pt : ℝ → Line d := id

instance : TopologicalSpace (Line d) where
  IsOpen U := ∀ x ∈ U, ∃ n, d.B x n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨n, hn⟩ := hU x hx.1
    obtain ⟨m, hm⟩ := hV x hx.2
    exact ⟨max n m, subset_inter ((d.anti x (le_max_left n m)).trans hn)
      ((d.anti x (le_max_right n m)).trans hm)⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    obtain ⟨n, hn⟩ := hS U hU x hxU
    exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

variable {d}

theorem isOpen_iff {U : Set (Line d)} : IsOpen U ↔ ∀ x ∈ U, ∃ n, d.B x n ⊆ U := Iff.rfl

theorem val_injective : Function.Injective (val d) := fun _ _ h ↦ h

theorem continuous_val : Continuous (val d) := by
  refine continuous_def.mpr fun U hU x hx ↦ ?_
  obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.mp hU _ hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨n, fun y hy ↦ h ((d.dist_lt x n y hy).trans hn)⟩

/-- The basic neighbourhoods. -/
def nbd (x : Line d) (n : ℕ) : Set (Line d) := d.B x n

theorem self_mem_nbd (x : Line d) (n : ℕ) : x ∈ nbd x n := d.self_mem x n

theorem isClopen_nbd (x : Line d) (n : ℕ) : IsClopen (nbd x n) :=
  ⟨(d.closed x n).preimage continuous_val, fun y hy ↦ d.nbhd x n y hy⟩

theorem t2Space : T2Space (Line d) := .of_injective_continuous val_injective continuous_val

theorem submetrizableSpace : SubmetrizableSpace (Line d) :=
  ⟨⟨(inferInstance : TopologicalSpace ℝ), continuous_id_iff_le.mp continuous_val,
    inferInstanceAs (TopologicalSpace.MetrizableSpace ℝ)⟩⟩

theorem zeroDimensionalSpace : ZeroDimensionalSpace (Line d) := by
  have hb : IsTopologicalBasis {s : Set (Line d) | IsClopen s} := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hx hU ↦ ?_
    obtain ⟨n, hn⟩ := isOpen_iff.mp hU x hx
    exact ⟨nbd x n, isClopen_nbd x n, self_mem_nbd x n, hn⟩
  exact ZeroDimensionalSpace.of_isTopologicalBasis (fun _ h ↦ h) hb

/-- A set of colours that contains with a colour all colours seen by it is open. -/
theorem isOpen_colour {T : Set ℕ} (h : ∀ k ∈ T, ∀ j, Sees k j → j ∈ T) :
    IsOpen {x : Line d | d.c x ∈ T} :=
  isOpen_iff.mpr fun x hx ↦ ⟨0, fun y hy ↦ h _ hx _ (d.sees x 0 y hy)⟩

/-! ### Hereditary separability -/

private theorem exists_closed_set {J : Type} (v T : J → Set ℝ) (hv : ∀ j, (v j).Finite)
    (hT : ∀ j, (T j).Countable) (hc : ∀ M : Set ℝ, M.Countable → {j | v j ⊆ M}.Countable) :
    ∃ N : Set ℝ, N.Countable ∧ ∀ j, v j ⊆ N → T j ⊆ N := by
  let M : ℕ → Set ℝ := fun i ↦ Nat.rec ∅ (fun _ L ↦ L ∪ ⋃ j ∈ {j | v j ⊆ L}, T j) i
  have hs (i : ℕ) : M (i + 1) = M i ∪ ⋃ j ∈ {j | v j ⊆ M i}, T j := rfl
  have hM (i : ℕ) : (M i).Countable := by
    induction i with
    | zero => exact countable_empty
    | succ i ih => exact hs i ▸ ih.union ((hc _ ih).biUnion fun j _ ↦ hT j)
  have hm : Monotone M := monotone_nat_of_le_succ fun i ↦ hs i ▸ subset_union_left
  refine ⟨⋃ i, M i, countable_iUnion hM, fun j hj ↦ ?_⟩
  have h1 : ∀ x ∈ v j, ∃ i, x ∈ M i := fun x hx ↦ mem_iUnion.mp (hj hx)
  choose! f hf using h1
  obtain ⟨m, hm'⟩ := ((hv j).image f).bddAbove
  have h2 : v j ⊆ M m := fun x hx ↦ hm (hm' (mem_image_of_mem f hx)) (hf x hx)
  refine subset_trans ?_ (subset_iUnion M (m + 1))
  rw [hs]
  exact (subset_biUnion_of_mem (u := T) (show j ∈ {j | v j ⊆ M m} from h2)).trans
    subset_union_right

variable (hr : ∀ k, Sees k k)

private theorem hit_of_eq {n : ℕ} {E : ℕ → Fin n → ℝ} {x y : ℝ} (hy : d.en y = ⟨n, E⟩)
    (hyx : d.lt y x) (r₀ : Fin n) (W : Fin n → Set ℝ) (hW : ∀ r, W r ∈ Used d.lt d.B x)
    (h1 : ∀ v ∈ trace E r₀ W, d.lt v x ∧ Sees (d.c x) (d.c v)) (h2 : x ∈ closure (trace E r₀ W))
    (m : ℕ) : ∃ v ∈ trace E r₀ W, v ∈ d.B x m := by
  have h := d.hit x y hyx
  rw [hy] at h
  exact h r₀ W hW h1 h2 m

include hr in
/-- The main step: a tuple is in the closure of a suitable sequence of tuples. -/
private theorem approximate {n : ℕ} {E : ℕ → Fin n → ℝ} {y : ℝ} (hy : d.en y = ⟨n, E⟩)
    {N : Set ℝ} (hN : ∀ x ∈ N, ∀ z, d.lt z x → z ∈ N) (hyN : y ∈ N) (hEN : ∀ i r, E i r ∈ N)
    {a : Fin n → ℝ} (h1 : ∀ i r, a r ∈ N → E i r = a r) (h2 : ∀ i r, d.c (E i r) = d.c (a r))
    (h3 : ∀ i r q, a r = a q → E i r = E i q) (h4 : a ∈ closure (range E)) (x : ℝ) :
    ∀ W : Fin n → Set ℝ, (∀ r, a r ∈ W r) → (∀ r, d.lt (a r) x → ∃ m, W r = d.B (a r) m) →
      (∀ r, ¬d.lt (a r) x → W r = univ ∨ ∃ p q : ℚ, W r = Ioo (p : ℝ) q) →
      ∃ i, ∀ r, E i r ∈ W r := by
  classical
  have hwo := d.wo
  have hlt : ∀ z ∈ N, ∀ x ∉ N, d.lt z x := fun z hz x hx ↦ by
    rcases trichotomous_of d.lt z x with h | h | h
    · exact h
    · exact absurd (h ▸ hz) hx
    · exact absurd (hN z hz x h) hx
  induction x using d.wo.wf.induction with
  | h x ih =>
    intro W hW hW1 hW2
    let T : Set (Fin n) := {r | d.lt (a r) x ∧ a r ∉ N}
    rcases T.eq_empty_or_nonempty with hT | hT
    · have h5 : {e : Fin n → ℝ | ∀ r, ¬d.lt (a r) x → e r ∈ W r} ∈ 𝓝 a := by
        have : {e : Fin n → ℝ | ∀ r, ¬d.lt (a r) x → e r ∈ W r} =
            ⋂ r, {e | ¬d.lt (a r) x → e r ∈ W r} := by ext e; simp
        rw [this]
        refine iInter_mem.mpr fun r ↦ ?_
        by_cases h : d.lt (a r) x
        · simp [h]
        · have h6 : W r ∈ 𝓝 (a r) := by
            have h7 := hW r
            rcases hW2 r h with h' | ⟨p, q, h'⟩
            · rw [h']; exact univ_mem
            · rw [h'] at h7 ⊢; exact Ioo_mem_nhds h7.1 h7.2
          filter_upwards [(continuous_apply r).continuousAt.preimage_mem_nhds h6] with e he _
          exact he
      obtain ⟨_, he, i, rfl⟩ := mem_closure_iff_nhds.mp h4 _ h5
      refine ⟨i, fun r ↦ ?_⟩
      by_cases h : d.lt (a r) x
      · have : a r ∈ N := by
          by_contra h'
          exact (hT ▸ (⟨h, h'⟩ : r ∈ T) : r ∈ (∅ : Set (Fin n)))
        rw [h1 i r this]
        exact hW r
      · exact he r h
    · have hwf : WellFounded fun r q : Fin n ↦ d.lt (a q) (a r) := by
        have i1 : IsTrans (Fin n) fun r q ↦ d.lt (a q) (a r) :=
          ⟨fun _ _ _ h h' ↦ IsTrans.trans _ _ _ h' h⟩
        have i2 : Std.Irrefl fun r q : Fin n ↦ d.lt (a q) (a r) :=
          ⟨fun r h ↦ irrefl_of d.lt _ h⟩
        exact Finite.wellFounded_of_trans_of_irrefl _
      obtain ⟨r₀, ⟨hx0, hN0⟩, hmax⟩ := hwf.has_min T hT
      have hlow (r : Fin n) (hr' : a r ≠ a r₀) (h : d.lt (a r) x) : d.lt (a r) (a r₀) := by
        rcases trichotomous_of d.lt (a r) (a r₀) with h' | h' | h'
        · exact h'
        · exact absurd h' hr'
        · by_cases h'' : a r ∈ N
          · exact absurd (hN _ h'' _ h') hN0
          · exact absurd h' (hmax r ⟨h, h''⟩)
      let W₁ (r : Fin n) : Set ℝ := if a r = a r₀ then univ else W r
      have hused (r : Fin n) : W₁ r ∈ Used d.lt d.B (a r₀) := by
        by_cases h : a r = a r₀
        · have : W₁ r = univ := ite_eq_left h
          exact Or.inl (Or.inl this)
        · have h' : W₁ r = W r := ite_eq_right h
          rw [h']
          by_cases h5 : d.lt (a r) x
          · obtain ⟨m, hm⟩ := hW1 r h5
            exact Or.inr (mem_iUnion₂.mpr ⟨a r, hlow r h h5, m, hm.symm⟩)
          · rcases hW2 r h5 with h6 | ⟨p, q, h6⟩
            · exact Or.inl (Or.inl h6)
            · exact Or.inl (Or.inr ⟨(p, q), h6.symm⟩)
      have hcl : a r₀ ∈ closure (trace E r₀ W₁) := by
        refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
        obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (sub_lt_self (a r₀) hε)
        obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (lt_add_of_pos_right (a r₀) hε)
        let W₂ (r : Fin n) : Set ℝ := if a r = a r₀ then Ioo (p : ℝ) q else W r
        suffices h7 : ∃ i, ∀ r, E i r ∈ W₂ r by
          obtain ⟨i, hi⟩ := h7
          have h5 := hi r₀
          have h6 : W₂ r₀ = Ioo (p : ℝ) q := ite_eq_left rfl
          rw [h6] at h5
          refine ⟨E i r₀, ⟨i, rfl, fun r ↦ ?_⟩, ?_⟩
          · by_cases h : a r = a r₀
            · have h' : W₁ r = univ := ite_eq_left h
              rw [h']; exact mem_univ _
            · have h' : W₁ r = W r := ite_eq_right h
              have h'' : W₂ r = W r := ite_eq_right h
              rw [h', ← h'']; exact hi r
          · rw [Real.dist_eq, abs_lt]
            constructor <;> linarith [h5.1, h5.2]
        refine ih (a r₀) hx0 W₂ (fun r ↦ ?_) (fun r h ↦ ?_) fun r h ↦ ?_
        · by_cases h : a r = a r₀
          · have h' : W₂ r = Ioo (p : ℝ) q := ite_eq_left h
            rw [h', h]; exact ⟨hp2, hq1⟩
          · have h' : W₂ r = W r := ite_eq_right h
            rw [h']; exact hW r
        · have h5 : a r ≠ a r₀ := fun h' ↦ irrefl_of d.lt _ (h' ▸ h)
          have h' : W₂ r = W r := ite_eq_right h5
          rw [h']; exact hW1 r (IsTrans.trans _ _ _ h hx0)
        · by_cases h5 : a r = a r₀
          · have h' : W₂ r = Ioo (p : ℝ) q := ite_eq_left h5
            exact Or.inr ⟨p, q, h'⟩
          · have h' : W₂ r = W r := ite_eq_right h5
            rw [h']; exact hW2 r fun h6 ↦ h (hlow r h5 h6)
      have hm (r : Fin n) : ∃ m, a r = a r₀ → W r = d.B (a r₀) m := by
        by_cases h : a r = a r₀
        · obtain ⟨m, hm⟩ := hW1 r (h ▸ hx0)
          exact ⟨m, fun _ ↦ h ▸ hm⟩
        · exact ⟨0, fun h' ↦ absurd h' h⟩
      choose m hm using hm
      obtain ⟨_, ⟨i, rfl, hi⟩, hB⟩ := hit_of_eq hy (hlt y hyN _ hN0) r₀ W₁ hused
        (by rintro _ ⟨i, rfl, -⟩; exact ⟨hlt _ (hEN i r₀) _ hN0, h2 i r₀ ▸ hr _⟩) hcl
        (Finset.univ.sup m)
      refine ⟨i, fun r ↦ ?_⟩
      by_cases h : a r = a r₀
      · rw [hm r h, h3 i r r₀ h]
        exact d.anti _ (Finset.le_sup (Finset.mem_univ r)) hB
      · have h' : W₁ r = W r := ite_eq_right h
        rw [← h']; exact hi r

/-- The data by which the tuples are classified. -/
private abbrev Key (n : ℕ) : Type := (Fin n → Option ℝ) × (Fin n → ℕ) × Set (Fin n × Fin n)

private def part {n : ℕ} (A : Set (Fin n → ℝ)) (j : Key n) : Set (Fin n → ℝ) :=
  {a ∈ A | (∀ r v, j.1 r = some v → a r = v) ∧ (∀ r, d.c (a r) = j.2.1 r) ∧
    ∀ p, p ∈ j.2.2 ↔ a p.1 = a p.2}

include hr in
/-- Every finite power of the refined line is hereditarily separable. -/
theorem separable_power (n : ℕ) (A : Set (Fin n → Line d)) : SeparableSpace A := by
  classical
  have hwo := d.wo
  let A' : Set (Fin n → ℝ) := A
  have hE (j : Key n) : ∃ E : ℕ → Fin n → ℝ, (part (d := d) A' j).Nonempty →
      (∀ i, E i ∈ part (d := d) A' j) ∧ part (d := d) A' j ⊆ closure (range E) := by
    by_cases hne : (part (d := d) A' j).Nonempty
    · obtain ⟨t, ht, htc, htd⟩ := (IsSeparable.of_separableSpace
        (part (d := d) A' j)).exists_countable_dense_subset
      have hne' : t.Nonempty := by
        refine ne_empty_iff_nonempty.mp ?_
        rintro rfl
        rw [closure_empty] at htd
        exact (htd hne.some_mem).elim
      obtain ⟨E, rfl⟩ := htc.exists_eq_range hne'
      exact ⟨E, fun _ ↦ ⟨fun i ↦ ht (mem_range_self i), htd⟩⟩
    · exact ⟨fun _ _ ↦ 0, fun h ↦ absurd h hne⟩
  choose E hE using hE
  have hY (j : Key n) : ∃ y, d.en y = ⟨n, E j⟩ := d.en_surjective _
  choose Y hY using hY
  let v : Key n ⊕ ℝ → Set ℝ := Sum.elim (fun j ↦ {x | ∃ r, j.1 r = some x}) fun x ↦ {x}
  let T : Key n ⊕ ℝ → Set ℝ := Sum.elim
    (fun j ↦ insert (Y j) (⋃ i, range (E j i))) fun x ↦ {z | d.lt z x}
  obtain ⟨N, hNc, hN⟩ := exists_closed_set v T
    (by
      rintro (j | x)
      · refine (finite_range fun r ↦ (j.1 r).getD 0).subset ?_
        rintro x ⟨r, hr⟩
        exact ⟨r, by simp [hr]⟩
      · exact finite_singleton x)
    (by
      rintro (j | x)
      · exact (countable_iUnion fun i ↦ countable_range _).insert _
      · exact d.countable_lt x)
    (fun M hM ↦ by
      have h1 : {f : Fin n → Option ℝ | ∀ r, f r ∈ insert none (some '' M)}.Countable :=
        countable_pi fun _ ↦ (hM.image _).insert _
      have h2 := h1.prod (to_countable (univ : Set ((Fin n → ℕ) × Set (Fin n × Fin n))))
      refine ((h2.image Sum.inl).union (hM.image Sum.inr)).mono ?_
      rintro (j | x) h
      · refine Or.inl (mem_image_of_mem _ (mem_prod.mpr ⟨fun r ↦ ?_, mem_univ _⟩))
        rcases hj : j.1 r with _ | x
        · exact mem_insert _ _
        · exact Or.inr ⟨x, h ⟨r, hj⟩, rfl⟩
      · exact Or.inr ⟨x, h rfl, rfl⟩)
  let J : Set (Key n) := {j | (∀ r x, j.1 r = some x → x ∈ N) ∧ (part (d := d) A' j).Nonempty}
  have hJ : J.Countable := by
    have h1 : {f : Fin n → Option ℝ | ∀ r, f r ∈ insert none (some '' N)}.Countable :=
      countable_pi fun _ ↦ (hNc.image _).insert _
    refine (h1.prod (to_countable (univ : Set ((Fin n → ℕ) × Set (Fin n × Fin n))))).mono ?_
    intro j hj
    refine mem_prod.mpr ⟨fun r ↦ ?_, mem_univ _⟩
    rcases h : j.1 r with _ | x
    · exact mem_insert _ _
    · exact Or.inr ⟨x, hj.1 r x h, rfl⟩
  let Q : Set (Fin n → Line d) := ⋃ j ∈ J, range (E j)
  have hQ : Q.Countable := hJ.biUnion fun j _ ↦ countable_range _
  refine ⟨⟨Subtype.val ⁻¹' Q, hQ.preimage Subtype.val_injective, ?_⟩⟩
  rintro ⟨a, ha⟩
  refine mem_closure_iff.mpr fun O hO haO ↦ ?_
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨U, hU, hUO⟩ := isOpen_pi_iff'.mp hO' a haO
  choose m hm using fun r ↦ isOpen_iff.mp (hU r).1 (a r) (hU r).2
  let j : Key n := (fun r ↦ if (a r : ℝ) ∈ N then some (a r) else none, fun r ↦ d.c (a r),
    {p | a p.1 = a p.2})
  have hj1 {r : Fin n} {x : ℝ} (h : j.1 r = some x) : (a r : ℝ) ∈ N ∧ a r = x := by
    by_cases h' : (a r : ℝ) ∈ N
    · have h5 : j.1 r = some (a r) := ite_eq_left h'
      exact ⟨h', Option.some_injective _ (h5.symm.trans h)⟩
    · have h5 : j.1 r = none := ite_eq_right h'
      rw [h5] at h
      cases h
  have hjp : a ∈ part (d := d) A' j :=
    ⟨ha, fun r x h ↦ (hj1 h).2, fun r ↦ rfl, fun p ↦ Iff.rfl⟩
  have hjN (r x) (h : j.1 r = some x) : x ∈ N := (hj1 h).2 ▸ (hj1 h).1
  have hjJ : j ∈ J := ⟨hjN, a, hjp⟩
  obtain ⟨hE1, hE2⟩ := hE j ⟨a, hjp⟩
  have hTN : insert (Y j) (⋃ i, range (E j i)) ⊆ N :=
    hN (.inl j) (by rintro x ⟨r, h⟩; exact hjN r x h)
  obtain ⟨x, hx⟩ : ∃ x, ∀ r, d.lt (a r) x := by
    have h5 : (⋃ r, insert (a r : ℝ) {z | d.lt z (a r)}).Countable :=
      countable_iUnion fun r ↦ (d.countable_lt _).insert _
    obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).mp fun h ↦
      Cardinal.not_countable_real (h ▸ h5)
    refine ⟨x, fun r ↦ ?_⟩
    simp only [mem_iUnion, not_exists] at hx
    rcases trichotomous_of d.lt (a r) x with h | h | h
    · exact h
    · exact absurd (Or.inl h.symm) (hx r)
    · exact absurd (Or.inr h) (hx r)
  obtain ⟨i, hi⟩ := approximate hr (hY j)
    (fun x hx z hz ↦ hN (.inr x) (singleton_subset_iff.mpr hx) hz) (hTN (mem_insert _ _))
    (fun i r ↦ hTN (Or.inr (mem_iUnion.mpr ⟨i, r, rfl⟩))) (a := a)
    (fun i r h ↦ (hE1 i).2.1 r _ (ite_eq_left h)) (fun i r ↦ (hE1 i).2.2.1 r)
    (fun i r q h ↦ ((hE1 i).2.2.2 (r, q)).mp h) (hE2 hjp) x (fun r ↦ d.B (a r) (m r))
    (fun r ↦ d.self_mem _ _) (fun r _ ↦ ⟨m r, rfl⟩) (fun r h ↦ absurd (hx r) h)
  refine ⟨⟨E j i, (hE1 i).1⟩, hUO fun r _ ↦ hm r (hi r), ?_⟩
  exact mem_biUnion hjJ (mem_range_self i)

include hr in
/-- The refined line is hereditarily separable. -/
theorem hereditarilySeparable : HereditarilySeparableSpace (Line d) := by
  constructor
  intro S
  let f : Line d ≃ₜ (Fin 1 → Line d) := (Homeomorph.funUnique (Fin 1) (Line d)).symm
  have := separable_power (d := d) hr 1 (f '' S)
  exact (f.image S).symm.surjective.denseRange.separableSpace (f.image S).symm.continuous

/-- A continuous image of a hereditarily separable space is hereditarily separable. -/
theorem hereditarilySeparable_range {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hs : ∀ A : Set X, SeparableSpace A) :
    HereditarilySeparableSpace (range f) := by
  constructor
  intro A
  let h : ((rangeFactorization f) ⁻¹' A) → A := fun x ↦ ⟨rangeFactorization f x, x.property⟩
  have hh : Continuous h := (hf.rangeFactorization.comp continuous_subtypeVal).subtype_mk _
  have onto : Function.Surjective h := by
    rintro ⟨⟨y, ⟨x, rfl⟩⟩, hy⟩
    exact ⟨⟨x, hy⟩, rfl⟩
  have := hs ((rangeFactorization f) ⁻¹' A)
  exact onto.denseRange.separableSpace hh

/-- For every countable set of points of colours seen by a colour `k`, all but countably many of
its limit points of colour `k` in the real line are limit points in the refined line. -/
theorem exists_countable_exception (S : ℕ → Line d) : ∃ N : Set ℝ, N.Countable ∧
    ∀ x : Line d, val d x ∉ N → (∀ i, Sees (d.c x) (d.c (S i))) →
      val d x ∈ closure (range fun i ↦ val d (S i)) → x ∈ closure (range S) := by
  have hwo := d.wo
  obtain ⟨y, hy⟩ := d.en_surjective ⟨1, fun i _ ↦ S i⟩
  refine ⟨insert y {z | d.lt z y} ∪ ⋃ i, insert (S i) {z | d.lt z (S i)},
    ((d.countable_lt y).insert _).union (countable_iUnion fun i ↦ (d.countable_lt _).insert _),
    fun x hx hs hcl ↦ ?_⟩
  simp only [mem_union, mem_insert_iff, mem_ofPred_eq, mem_iUnion, not_or, not_exists] at hx
  have key {z : ℝ} (h1 : val d x ≠ z) (h2 : ¬d.lt (val d x) z) : d.lt z (val d x) := by
    rcases trichotomous_of d.lt z (val d x) with h | h | h
    · exact h
    · exact absurd h.symm h1
    · exact absurd h h2
  have ht : trace (fun i (_ : Fin 1) ↦ (S i : ℝ)) 0 (fun _ ↦ univ) =
      range fun i ↦ val d (S i) := by
    ext v
    constructor
    · rintro ⟨i, rfl, -⟩
      exact ⟨i, rfl⟩
    · rintro ⟨i, rfl⟩
      exact ⟨i, rfl, fun _ ↦ mem_univ _⟩
  refine mem_closure_iff.mpr fun U hU hxU ↦ ?_
  obtain ⟨n, hn⟩ := isOpen_iff.mp hU x hxU
  obtain ⟨_, ⟨i, rfl, -⟩, hi⟩ := hit_of_eq hy (key hx.1.1 hx.1.2) 0 (fun _ ↦ univ)
    (fun _ ↦ Or.inl (Or.inl rfl))
    (by rintro _ ⟨i, rfl, -⟩; exact ⟨key (fun h ↦ hx.2 i (Or.inl h))
      fun h ↦ hx.2 i (Or.inr h), hs i⟩)
    (by rw [ht]; exact hcl) n
  exact ⟨S i, hn hi, mem_range_self i⟩

/-- A nonempty set has a countable subset with the same closure in the real line. -/
theorem exists_dense_seq {A : Set (Line d)} (hA : A.Nonempty) :
    ∃ t : ℕ → Line d, (∀ n, t n ∈ A) ∧ val d '' A ⊆ closure (range fun n ↦ val d (t n)) := by
  obtain ⟨t, htA, htc, htd⟩ := (TopologicalSpace.IsSeparable.of_separableSpace
    (val d '' A)).exists_countable_dense_subset
  have hne : t.Nonempty := by
    refine ne_empty_iff_nonempty.mp ?_
    rintro rfl
    obtain ⟨a, ha⟩ := hA
    simpa using htd ⟨a, ha, rfl⟩
  obtain ⟨u, rfl⟩ := htc.exists_eq_range hne
  exact ⟨u, fun n ↦ by obtain ⟨a, ha, h⟩ := htA (mem_range_self n); exact h ▸ ha, htd⟩

end TopologyByExample.OpenProblems.Resolved.CHLine
